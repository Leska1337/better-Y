package com.innioasis.ipp;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.Choreographer;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.ImageView;
import android.widget.TextView;

import androidx.recyclerview.widget.RecyclerView;

import com.innioasis.y1.R;
import com.innioasis.y1.theme.ThemeManager;

import java.lang.ref.WeakReference;
import java.util.WeakHashMap;

/**
 * The menu highlight that slides from entry to entry while Enable animations is on: along the
 * icon strip of Photos and Themes, down the "Set as" popup. Same spring as the travelling bar of
 * the lists, a wrap jumps, each entry's text takes the share of the highlight covering it. The
 * entries carry no background meanwhile: the host draws the plain one under each and the
 * highlight over them.
 */
public abstract class Slide implements Choreographer.FrameCallback, Loop.Bumper,
        ViewTreeObserver.OnPreDrawListener, View.OnAttachStateChangeListener {

    private static final float OMEGA = 30f;
    private static final int WHITE = 0xFFFFFFFF;

    private final WeakReference host;
    private final boolean across;
    /** Probes painted as the menu's row with and without the cursor; a late theme bitmap lands on them. */
    private final View sel, idle;
    private int normal, selected;
    private int looked = -1;

    private int at = -1;
    private float pos, vel;
    private boolean placed, jump, running, bouncing;
    private long last;
    private int wraps = Loop.wraps;
    private final Rect r = new Rect();
    private final Rect q = new Rect();

    Slide(View host, boolean across) {
        this.host = new WeakReference(host);
        this.across = across;
        sel = new View(host.getContext());
        idle = new View(host.getContext());
        host.addOnAttachStateChangeListener(this);
        if (host.getWindowToken() != null) onViewAttachedToWindow(host);
    }

    /** Bumped by every entry bind: the probes are painted again, a theme bitmap may be cached now. */
    private static int binds;

    public abstract int count();

    /** Entry {@code i}'s box in the host's coordinates; false while it is not laid out. */
    abstract boolean bounds(int i, Rect out);

    /** The entry's text (and icon) to {@code color}; only when it is not that already. */
    abstract void tint(int i, int color);

    /** Whether a click against the end bounces this one. */
    boolean bumps() {
        return true;
    }

    static boolean on() {
        return Anim.on();
    }

    final View host() {
        return (View) host.get();
    }

    /**
     * The cursor moved to {@code i}. Only a wrap jumps: two clicks of a fast wheel land in one
     * frame, and taken for a jump they skipped the entry between.
     */
    final void to(int i) {
        if (i == at) return;
        int prev = at;
        at = i;
        bouncing = false;
        if (prev < 0 || Loop.wraps != wraps) jump = true;
        wraps = Loop.wraps;
        start();
        View h = host();
        if (h != null) h.invalidate();
    }

    private void look() {
        if (looked == binds) return;
        looked = binds;
        try {
            Photos.highlight(sel, true);
            Photos.highlight(idle, false);
            TextView probe = new TextView(sel.getContext());
            ThemeManager tm = ThemeManager.INSTANCE;
            tm.menuItemSetTextColor(probe, WHITE, false);
            normal = probe.getCurrentTextColor();
            tm.menuItemSetTextColor(probe, probe.getResources().getColor(R.color.selected_text_color_submenu), true);
            selected = probe.getCurrentTextColor();
        } catch (Throwable t) {
        }
    }

    /** Before the host draws; the cursor's place, then the text by cover. */
    public boolean onPreDraw() {
        try {
            View h = host();
            if (h == null) return true;
            if (!h.isShown()) {
                placed = false;
                return true;
            }
            if (!on()) return true;
            look();
            cursor();
            if (at >= 0 && bounds(at, r) && (!placed || jump)) {
                pos = across ? r.left : r.top;
                vel = 0f;
                placed = true;
                jump = false;
            }
            int n = count();
            for (int i = 0; i < n; i++) {
                if (bounds(i, q)) tint(i, mix(normal, selected, cover(i, q)));
            }
        } catch (Throwable t) {
        }
        return true;
    }

    /** For a host that finds its cursor among its entries rather than being told. */
    void cursor() {
    }

    private float cover(int i, Rect e) {
        if (!placed || at < 0) return 0f;
        if (bouncing) return i == at ? 1f : 0f;
        if (!bounds(at, r)) return 0f;
        float a = pos, b = pos + (across ? r.width() : r.height());
        float s = across ? e.left : e.top, t = across ? e.right : e.bottom;
        float size = t - s;
        if (size <= 0) return 0f;
        return Math.max(0f, Math.min(t, b) - Math.max(s, a)) / size;
    }

    private static int mix(int a, int b, float t) {
        if (t <= 0f) return a;
        if (t >= 1f) return b;
        int out = 0;
        for (int sh = 0; sh < 32; sh += 8) {
            int x = (a >>> sh) & 0xFF, y = (b >>> sh) & 0xFF;
            out |= (Math.round(x + (y - x) * t) & 0xFF) << sh;
        }
        return out;
    }

    /** In the host's own draw, under the entries. */
    final void draw(Canvas c) {
        try {
            View h = host();
            if (h == null || !on()) return;
            if (bumps() && h.hasWindowFocus()) Loop.bumper(this);
            look();
            Drawable plain = idle.getBackground();
            int n = count();
            if (plain != null) {
                for (int i = 0; i < n; i++) {
                    if (!bounds(i, q)) continue;
                    plain.setBounds(q);
                    plain.draw(c);
                }
            }
            Drawable d = sel.getBackground();
            if (d == null || !placed || at < 0 || at >= n || !bounds(at, r)) return;
            int p = Math.round(pos);
            if (across) r.offsetTo(p, r.top);
            else r.offsetTo(r.left, p);
            d.setBounds(r);
            d.draw(c);
        } catch (Throwable t) {
        }
    }

    // ---- motion --------------------------------------------------------------------------------

    public void bump(int dir) {
        if (!placed) return;
        vel += dir * Loop.BUMP_V;
        bouncing = true;
        start();
    }

    public int at() {
        return at;
    }

    /** Frames in a row without the cursor's entry; past the limit the motion gives up. */
    private int blind;
    private static final int BLIND_FRAMES = 30;

    private void start() {
        if (running) return;
        running = true;
        last = 0;
        blind = 0;
        Choreographer.getInstance().postFrameCallback(this);
    }

    private void stop() {
        if (running) Choreographer.getInstance().removeFrameCallback(this);
        running = false;
    }

    public void doFrame(long nanos) {
        View h = host();
        if (h == null || h.getWindowToken() == null || !on()) {
            running = false;
            return;
        }
        long now = nanos / 1000000L;
        float dt = last == 0 ? 0.016f : Math.min(0.05f, (now - last) / 1000f);
        last = now;
        boolean moving = !placed;
        boolean laid = at >= 0 && bounds(at, r);
        // the entry not laid out this frame (a rebind waits for its layout): ask again next frame,
        // a stopped frame would leave the highlight halfway
        if (placed && at >= 0 && !laid && ++blind < BLIND_FRAMES) moving = true;
        if (laid) blind = 0;
        if (placed && laid) {
            float g = across ? r.left : r.top;
            if (jump) {
                pos = g;
                vel = 0f;
                jump = false;
            }
            float e = pos - g;
            float cv = vel + OMEGA * e;
            float ex = (float) Math.exp(-OMEGA * dt);
            float ne = (e + cv * dt) * ex;
            vel = (vel - OMEGA * cv * dt) * ex;
            pos = g + ne;
            if (Math.abs(ne) < 0.5f && Math.abs(vel) < 15f) {
                pos = g;
                vel = 0f;
            }
            moving = pos != g || vel != 0f;
        }
        h.invalidate();
        if (moving) {
            // going round waits for this (Loop.swallow), a bounce included
            Loop.animating();
            Choreographer.getInstance().postFrameCallback(this);
        } else {
            running = false;
            bouncing = false;
        }
    }

    public void onViewAttachedToWindow(View v) {
        placed = false;
        v.getViewTreeObserver().addOnPreDrawListener(this);
    }

    public void onViewDetachedFromWindow(View v) {
        placed = false;
        stop();
        v.getViewTreeObserver().removeOnPreDrawListener(this);
    }

    // ---- the entries ---------------------------------------------------------------------------

    /** Entries bound with and without the cursor; weak, gone with their strip. */
    private static final WeakHashMap FOCUS = new WeakHashMap();

    /**
     * From an entry's bind with animations on: no background of its own, and whether it holds the
     * cursor, which the strip reads before it draws.
     */
    static void entry(View cell, boolean focus) {
        cell.setTag(Rows.FLAT);
        cell.setBackgroundDrawable(null);
        synchronized (FOCUS) {
            FOCUS.put(cell, Boolean.valueOf(focus));
        }
        binds++;
    }

    /** The icon strip of Photos and Themes: one entry per column of a RecyclerView. */
    static final class Strip extends Slide {

        Strip(RecyclerView rv) {
            super(rv, true);
        }

        private RecyclerView rv() {
            return (RecyclerView) host();
        }

        public int count() {
            RecyclerView v = rv();
            RecyclerView.Adapter a = v == null ? null : v.getAdapter();
            return a == null ? 0 : a.getItemCount();
        }

        private View child(int i) {
            RecyclerView v = rv();
            if (v == null) return null;
            // the layout position: after notifyDataSetChanged (Themes, every click) the adapter
            // position is unknown until the next layout
            for (int k = 0; k < v.getChildCount(); k++) {
                View c = v.getChildAt(k);
                if (v.getChildLayoutPosition(c) == i) return c;
            }
            return null;
        }

        boolean bounds(int i, Rect out) {
            View c = child(i);
            if (c == null || c.getWidth() == 0) return false;
            out.set(c.getLeft(), c.getTop(), c.getRight(), c.getBottom());
            return true;
        }

        void tint(int i, int color) {
            View c = child(i);
            if (c == null) return;
            View l = c.findViewById(R.id.content);
            if (!(l instanceof TextView) || ((TextView) l).getCurrentTextColor() == color) return;
            ((TextView) l).setTextColor(color);
            View ic = c.findViewById(R.id.icon);
            if (ic instanceof ImageView) Icons.menu((ImageView) ic, color);
        }

        void cursor() {
            RecyclerView v = rv();
            if (v == null) return;
            synchronized (FOCUS) {
                for (int k = 0; k < v.getChildCount(); k++) {
                    View c = v.getChildAt(k);
                    if (Boolean.TRUE.equals(FOCUS.get(c))) {
                        int p = v.getChildLayoutPosition(c);
                        if (p >= 0) to(p);
                        return;
                    }
                }
            }
        }
    }

    /** The "Set as" popup: its shown entries, top to bottom; the cursor is told by the dialog. */
    static final class Popup extends Slide {

        Popup(ViewGroup box) {
            super(box, false);
        }

        boolean bumps() {
            return false;
        }

        private TextView entry(int i) {
            View h = host();
            if (!(h instanceof ViewGroup)) return null;
            ViewGroup g = (ViewGroup) h;
            int k = 0;
            for (int j = 0; j < g.getChildCount(); j++) {
                View c = g.getChildAt(j);
                if (!(c instanceof TextView) || c.getVisibility() != View.VISIBLE) continue;
                if (k++ == i) return (TextView) c;
            }
            return null;
        }

        public int count() {
            int n = 0;
            while (entry(n) != null) n++;
            return n;
        }

        boolean bounds(int i, Rect out) {
            TextView t = entry(i);
            if (t == null || t.getWidth() == 0) return false;
            out.set(t.getLeft(), t.getTop(), t.getRight(), t.getBottom());
            return true;
        }

        void tint(int i, int color) {
            TextView t = entry(i);
            if (t != null && t.getCurrentTextColor() != color) t.setTextColor(color);
        }

        /** The popup box's background: its fill, then the plain entries and the highlight. */
        static final class Bg extends Drawable {
            private final Drawable fill;
            Popup slide;

            Bg(Drawable fill) {
                this.fill = fill;
            }

            public void draw(Canvas c) {
                fill.setBounds(getBounds());
                fill.draw(c);
                if (slide != null) slide.draw(c);
            }

            public void setAlpha(int a) {
                fill.setAlpha(a);
            }

            public void setColorFilter(ColorFilter f) {
                fill.setColorFilter(f);
            }

            public int getOpacity() {
                return PixelFormat.TRANSLUCENT;
            }

            public boolean getPadding(Rect p) {
                return fill.getPadding(p);
            }
        }
    }
}
