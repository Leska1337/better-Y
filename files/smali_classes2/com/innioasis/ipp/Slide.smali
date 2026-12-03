.class public abstract Lcom/innioasis/ipp/Slide;
.super Ljava/lang/Object;
.implements Landroid/view/Choreographer$FrameCallback;
.implements Lcom/innioasis/ipp/Loop$Bumper;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.implements Landroid/view/View$OnAttachStateChangeListener;
.source "Slide.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/innioasis/ipp/Slide$Popup;,
    Lcom/innioasis/ipp/Slide$Strip;
  }
.end annotation

.field private final static BLIND_FRAMES:I = 30

.field private final static FOCUS:Ljava/util/WeakHashMap;

.field private final static OMEGA:F = 30.0F

.field private final static WHITE:I = -1

.field private static binds:I

.field private final across:Z

.field private at:I

.field private blind:I

.field private bouncing:Z

.field private final host:Ljava/lang/ref/WeakReference;

.field private final idle:Landroid/view/View;

.field private jump:Z

.field private last:J

.field private looked:I

.field private normal:I

.field private placed:Z

.field private pos:F

.field private final q:Landroid/graphics/Rect;

.field private final r:Landroid/graphics/Rect;

.field private running:Z

.field private final sel:Landroid/view/View;

.field private selected:I

.field private vel:F

.field private wraps:I

.method static constructor <clinit>()V
  .registers 1
  .line 285
    new-instance v0, Ljava/util/WeakHashMap;
    invoke-direct { v0 }, Ljava/util/WeakHashMap;-><init>()V
    sput-object v0, Lcom/innioasis/ipp/Slide;->FOCUS:Ljava/util/WeakHashMap;
    return-void
.end method

.method constructor <init>(Landroid/view/View;Z)V
  .registers 4
  .line 51
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 41
    const/4 v0, -1
    iput v0, p0, Lcom/innioasis/ipp/Slide;->looked:I
  .line 43
    iput v0, p0, Lcom/innioasis/ipp/Slide;->at:I
  .line 47
    sget v0, Lcom/innioasis/ipp/Loop;->wraps:I
    iput v0, p0, Lcom/innioasis/ipp/Slide;->wraps:I
  .line 48
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/innioasis/ipp/Slide;->r:Landroid/graphics/Rect;
  .line 49
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/innioasis/ipp/Slide;->q:Landroid/graphics/Rect;
  .line 52
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/innioasis/ipp/Slide;->host:Ljava/lang/ref/WeakReference;
  .line 53
    iput-boolean p2, p0, Lcom/innioasis/ipp/Slide;->across:Z
  .line 54
    new-instance p2, Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p2, v0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object p2, p0, Lcom/innioasis/ipp/Slide;->sel:Landroid/view/View;
  .line 55
    new-instance p2, Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p2, v0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object p2, p0, Lcom/innioasis/ipp/Slide;->idle:Landroid/view/View;
  .line 56
    invoke-virtual { p1, p0 }, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V
  .line 57
    invoke-virtual { p1 }, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object p2
    if-eqz p2, :L0
    invoke-virtual { p0, p1 }, Lcom/innioasis/ipp/Slide;->onViewAttachedToWindow(Landroid/view/View;)V
  :L0
  .line 58
    return-void
.end method

.method static synthetic access$000()Ljava/util/WeakHashMap;
  .registers 1
  .line 30
    sget-object v0, Lcom/innioasis/ipp/Slide;->FOCUS:Ljava/util/WeakHashMap;
    return-object v0
.end method

.method private cover(ILandroid/graphics/Rect;)F
  .registers 8
  .line 148
    iget-boolean v0, p0, Lcom/innioasis/ipp/Slide;->placed:Z
    const/4 v1, 0
    if-eqz v0, :L11
    iget v0, p0, Lcom/innioasis/ipp/Slide;->at:I
    if-gez v0, :L0
    goto :L11
  :L0
  .line 149
    iget-boolean v2, p0, Lcom/innioasis/ipp/Slide;->bouncing:Z
    if-eqz v2, :L2
    if-ne p1, v0, :L1
    const/high16 v1, 0x3F800000
  :L1
    return v1
  :L2
  .line 150
    iget-object p1, p0, Lcom/innioasis/ipp/Slide;->r:Landroid/graphics/Rect;
    invoke-virtual { p0, v0, p1 }, Lcom/innioasis/ipp/Slide;->bounds(ILandroid/graphics/Rect;)Z
    move-result p1
    if-nez p1, :L3
    return v1
  :L3
  .line 151
    iget p1, p0, Lcom/innioasis/ipp/Slide;->pos:F
    iget-boolean v0, p0, Lcom/innioasis/ipp/Slide;->across:Z
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/innioasis/ipp/Slide;->r:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    goto :L5
  :L4
    iget-object v0, p0, Lcom/innioasis/ipp/Slide;->r:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/graphics/Rect;->height()I
    move-result v0
  :L5
    int-to-float v0, v0
    add-float/2addr v0, p1
  .line 152
    iget-boolean v2, p0, Lcom/innioasis/ipp/Slide;->across:Z
    if-eqz v2, :L6
    iget v2, p2, Landroid/graphics/Rect;->left:I
    goto :L7
  :L6
    iget v2, p2, Landroid/graphics/Rect;->top:I
  :L7
    int-to-float v2, v2
    iget-boolean v3, p0, Lcom/innioasis/ipp/Slide;->across:Z
    if-eqz v3, :L8
    iget p2, p2, Landroid/graphics/Rect;->right:I
    goto :L9
  :L8
    iget p2, p2, Landroid/graphics/Rect;->bottom:I
  :L9
    int-to-float p2, p2
  .line 153
    sub-float v3, p2, v2
  .line 154
    cmpg-float v4, v3, v1
    if-gtz v4, :L10
    return v1
  :L10
  .line 155
    invoke-static { p2, v0 }, Ljava/lang/Math;->min(FF)F
    move-result p2
    invoke-static { v2, p1 }, Ljava/lang/Math;->max(FF)F
    move-result p1
    sub-float/2addr p2, p1
    invoke-static { v1, p2 }, Ljava/lang/Math;->max(FF)F
    move-result p1
    div-float/2addr p1, v3
    return p1
  :L11
  .line 148
    return v1
.end method

.method static entry(Landroid/view/View;Z)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
  .line 292
    const-string v0, "ipp_flat"
    invoke-virtual { p0, v0 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  .line 293
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 294
    sget-object v0, Lcom/innioasis/ipp/Slide;->FOCUS:Ljava/util/WeakHashMap;
    monitor-enter v0
  :L0
  .line 295
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    invoke-virtual { v0, p0, p1 }, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 296
    monitor-exit v0
  :L1
  .line 297
    sget p0, Lcom/innioasis/ipp/Slide;->binds:I
    add-int/lit8 p0, p0, 1
    sput p0, Lcom/innioasis/ipp/Slide;->binds:I
  .line 298
    return-void
  :L2
  .line 296
    move-exception p0
  :L3
    monitor-exit v0
  :L4
    throw p0
.end method

.method private look()V
  .catchall { :L1 .. :L2 } :L3
  .registers 6
  .line 101
    iget v0, p0, Lcom/innioasis/ipp/Slide;->looked:I
    sget v1, Lcom/innioasis/ipp/Slide;->binds:I
    if-ne v0, v1, :L0
    return-void
  :L0
  .line 102
    iput v1, p0, Lcom/innioasis/ipp/Slide;->looked:I
  :L1
  .line 104
    iget-object v0, p0, Lcom/innioasis/ipp/Slide;->sel:Landroid/view/View;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/innioasis/ipp/Photos;->highlight(Landroid/view/View;Z)V
  .line 105
    iget-object v0, p0, Lcom/innioasis/ipp/Slide;->idle:Landroid/view/View;
    const/4 v2, 0
    invoke-static { v0, v2 }, Lcom/innioasis/ipp/Photos;->highlight(Landroid/view/View;Z)V
  .line 106
    new-instance v0, Landroid/widget/TextView;
    iget-object v3, p0, Lcom/innioasis/ipp/Slide;->sel:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-direct { v0, v3 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 107
    sget-object v3, Lcom/innioasis/y1/theme/ThemeManager;->INSTANCE:Lcom/innioasis/y1/theme/ThemeManager;
  .line 108
    const/4 v4, -1
    invoke-virtual { v3, v0, v4, v2 }, Lcom/innioasis/y1/theme/ThemeManager;->menuItemSetTextColor(Landroid/widget/TextView;IZ)V
  .line 109
    invoke-virtual { v0 }, Landroid/widget/TextView;->getCurrentTextColor()I
    move-result v2
    iput v2, p0, Lcom/innioasis/ipp/Slide;->normal:I
  .line 110
    invoke-virtual { v0 }, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const v4, 2131100253
    invoke-virtual { v2, v4 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v2
    invoke-virtual { v3, v0, v2, v1 }, Lcom/innioasis/y1/theme/ThemeManager;->menuItemSetTextColor(Landroid/widget/TextView;IZ)V
  .line 111
    invoke-virtual { v0 }, Landroid/widget/TextView;->getCurrentTextColor()I
    move-result v0
    iput v0, p0, Lcom/innioasis/ipp/Slide;->selected:I
  :L2
  .line 113
    goto :L4
  :L3
  .line 112
    move-exception v0
  :L4
  .line 114
    return-void
.end method

.method private static mix(IIF)I
  .registers 8
  .line 159
    const/4 v0, 0
    cmpg-float v0, p2, v0
    if-gtz v0, :L0
    return p0
  :L0
  .line 160
    const/high16 v0, 0x3F800000
    cmpl-float v0, p2, v0
    if-ltz v0, :L1
    return p1
  :L1
  .line 161
    nop
  .line 162
    const/4 v0, 0
    const/4 v1, 0
  :L2
    const/16 v2, 32
    if-ge v0, v2, :L3
  .line 163
    ushr-int v2, p0, v0
    and-int/lit16 v2, v2, 255
    ushr-int v3, p1, v0
    and-int/lit16 v3, v3, 255
  .line 164
    int-to-float v4, v2
    sub-int/2addr v3, v2
    int-to-float v2, v3
    mul-float v2, v2, p2
    add-float/2addr v4, v2
    invoke-static { v4 }, Ljava/lang/Math;->round(F)I
    move-result v2
    and-int/lit16 v2, v2, 255
    shl-int/2addr v2, v0
    or-int/2addr v1, v2
  .line 162
    add-int/lit8 v0, v0, 8
    goto :L2
  :L3
  .line 166
    return v1
.end method

.method static on()Z
  .registers 1
  .line 77
    invoke-static { }, Lcom/innioasis/ipp/Anim;->on()Z
    move-result v0
    return v0
.end method

.method private start()V
  .registers 3
  .line 214
    iget-boolean v0, p0, Lcom/innioasis/ipp/Slide;->running:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 215
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/innioasis/ipp/Slide;->running:Z
  .line 216
    const-wide/16 v0, 0
    iput-wide v0, p0, Lcom/innioasis/ipp/Slide;->last:J
  .line 217
    const/4 v0, 0
    iput v0, p0, Lcom/innioasis/ipp/Slide;->blind:I
  .line 218
    invoke-static { }, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
  .line 219
    return-void
.end method

.method private stop()V
  .registers 2
  .line 222
    iget-boolean v0, p0, Lcom/innioasis/ipp/Slide;->running:Z
    if-eqz v0, :L0
    invoke-static { }, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
  :L0
  .line 223
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/innioasis/ipp/Slide;->running:Z
  .line 224
    return-void
.end method

.method public at()I
  .registers 2
  .line 206
    iget v0, p0, Lcom/innioasis/ipp/Slide;->at:I
    return v0
.end method

.method abstract bounds(ILandroid/graphics/Rect;)Z
.end method

.method public bump(I)V
  .registers 4
  .line 199
    iget-boolean v0, p0, Lcom/innioasis/ipp/Slide;->placed:Z
    if-nez v0, :L0
    return-void
  :L0
  .line 200
    iget v0, p0, Lcom/innioasis/ipp/Slide;->vel:F
    int-to-float p1, p1
    const/high16 v1, 0x43700000
    mul-float p1, p1, v1
    add-float/2addr v0, p1
    iput v0, p0, Lcom/innioasis/ipp/Slide;->vel:F
  .line 201
    const/4 p1, 1
    iput-boolean p1, p0, Lcom/innioasis/ipp/Slide;->bouncing:Z
  .line 202
    invoke-direct { p0 }, Lcom/innioasis/ipp/Slide;->start()V
  .line 203
    return-void
.end method

.method bumps()Z
  .registers 2
  .line 73
    const/4 v0, 1
    return v0
.end method

.method public abstract count()I
.end method

.method cursor()V
  .registers 1
  .line 145
    return-void
.end method

.method public doFrame(J)V
  .registers 12
  .line 227
    invoke-virtual { p0 }, Lcom/innioasis/ipp/Slide;->host()Landroid/view/View;
    move-result-object v0
  .line 228
    const/4 v1, 0
    if-eqz v0, :L16
    invoke-virtual { v0 }, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object v2
    if-eqz v2, :L16
    invoke-static { }, Lcom/innioasis/ipp/Slide;->on()Z
    move-result v2
    if-nez v2, :L0
    goto/16 :L16
  :L0
  .line 232
    const-wide/32 v2, 1000000
    div-long/2addr p1, v2
  .line 233
    iget-wide v2, p0, Lcom/innioasis/ipp/Slide;->last:J
    const-wide/16 v4, 0
    cmp-long v6, v2, v4
    if-nez v6, :L1
    const v2, 1015222895
    goto :L2
  :L1
    sub-long v2, p1, v2
    long-to-float v2, v2
    const/high16 v3, 0x447A0000
    div-float/2addr v2, v3
    const v3, 1028443341
    invoke-static { v3, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v2
  :L2
  .line 234
    iput-wide p1, p0, Lcom/innioasis/ipp/Slide;->last:J
  .line 235
    iget-boolean p1, p0, Lcom/innioasis/ipp/Slide;->placed:Z
  .line 236
    const/4 p2, 1
    xor-int/2addr p1, p2
    iget v3, p0, Lcom/innioasis/ipp/Slide;->at:I
    if-ltz v3, :L3
    iget-object v4, p0, Lcom/innioasis/ipp/Slide;->r:Landroid/graphics/Rect;
    invoke-virtual { p0, v3, v4 }, Lcom/innioasis/ipp/Slide;->bounds(ILandroid/graphics/Rect;)Z
    move-result v3
    if-eqz v3, :L3
    const/4 v3, 1
    goto :L4
  :L3
    const/4 v3, 0
  :L4
  .line 239
    iget-boolean v4, p0, Lcom/innioasis/ipp/Slide;->placed:Z
    if-eqz v4, :L5
    iget v5, p0, Lcom/innioasis/ipp/Slide;->at:I
    if-ltz v5, :L5
    if-nez v3, :L5
    iget v5, p0, Lcom/innioasis/ipp/Slide;->blind:I
    add-int/2addr v5, p2
    iput v5, p0, Lcom/innioasis/ipp/Slide;->blind:I
    const/16 v6, 30
    if-ge v5, v6, :L5
    const/4 p1, 1
  :L5
  .line 240
    if-eqz v3, :L6
    iput v1, p0, Lcom/innioasis/ipp/Slide;->blind:I
  :L6
  .line 241
    if-eqz v4, :L13
    if-eqz v3, :L13
  .line 242
    iget-boolean p1, p0, Lcom/innioasis/ipp/Slide;->across:Z
    if-eqz p1, :L7
    iget-object p1, p0, Lcom/innioasis/ipp/Slide;->r:Landroid/graphics/Rect;
    iget p1, p1, Landroid/graphics/Rect;->left:I
    goto :L8
  :L7
    iget-object p1, p0, Lcom/innioasis/ipp/Slide;->r:Landroid/graphics/Rect;
    iget p1, p1, Landroid/graphics/Rect;->top:I
  :L8
    int-to-float p1, p1
  .line 243
    iget-boolean v3, p0, Lcom/innioasis/ipp/Slide;->jump:Z
    const/4 v4, 0
    if-eqz v3, :L9
  .line 244
    iput p1, p0, Lcom/innioasis/ipp/Slide;->pos:F
  .line 245
    iput v4, p0, Lcom/innioasis/ipp/Slide;->vel:F
  .line 246
    iput-boolean v1, p0, Lcom/innioasis/ipp/Slide;->jump:Z
  :L9
  .line 248
    iget v3, p0, Lcom/innioasis/ipp/Slide;->pos:F
    sub-float/2addr v3, p1
  .line 249
    iget v5, p0, Lcom/innioasis/ipp/Slide;->vel:F
    const/high16 v6, 0x41F00000
    mul-float v7, v3, v6
    add-float/2addr v5, v7
  .line 250
    const/high16 v7, 0xC1F00000
    mul-float v7, v7, v2
    float-to-double v7, v7
    invoke-static { v7, v8 }, Ljava/lang/Math;->exp(D)D
    move-result-wide v7
    double-to-float v7, v7
  .line 251
    mul-float v8, v5, v2
    add-float/2addr v3, v8
    mul-float v3, v3, v7
  .line 252
    iget v8, p0, Lcom/innioasis/ipp/Slide;->vel:F
    mul-float v5, v5, v6
    mul-float v5, v5, v2
    sub-float/2addr v8, v5
    mul-float v8, v8, v7
    iput v8, p0, Lcom/innioasis/ipp/Slide;->vel:F
  .line 253
    add-float v2, p1, v3
    iput v2, p0, Lcom/innioasis/ipp/Slide;->pos:F
  .line 254
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    const/high16 v3, 0x3F000000
    cmpg-float v2, v2, v3
    if-gez v2, :L10
    iget v2, p0, Lcom/innioasis/ipp/Slide;->vel:F
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    const/high16 v3, 0x41700000
    cmpg-float v2, v2, v3
    if-gez v2, :L10
  .line 255
    iput p1, p0, Lcom/innioasis/ipp/Slide;->pos:F
  .line 256
    iput v4, p0, Lcom/innioasis/ipp/Slide;->vel:F
  :L10
  .line 258
    iget v2, p0, Lcom/innioasis/ipp/Slide;->pos:F
    cmpl-float p1, v2, p1
    if-nez p1, :L12
    iget p1, p0, Lcom/innioasis/ipp/Slide;->vel:F
    cmpl-float p1, p1, v4
    if-eqz p1, :L11
    goto :L12
  :L11
    const/4 p2, 0
  :L12
    move p1, p2
  :L13
  .line 260
    invoke-virtual { v0 }, Landroid/view/View;->invalidate()V
  .line 261
    if-eqz p1, :L14
  .line 263
    invoke-static { }, Lcom/innioasis/ipp/Loop;->animating()V
  .line 264
    invoke-static { }, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;
    move-result-object p1
    invoke-virtual { p1, p0 }, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    goto :L15
  :L14
  .line 266
    iput-boolean v1, p0, Lcom/innioasis/ipp/Slide;->running:Z
  .line 267
    iput-boolean v1, p0, Lcom/innioasis/ipp/Slide;->bouncing:Z
  :L15
  .line 269
    return-void
  :L16
  .line 229
    iput-boolean v1, p0, Lcom/innioasis/ipp/Slide;->running:Z
  .line 230
    return-void
.end method

.method final draw(Landroid/graphics/Canvas;)V
  .catchall { :L0 .. :L10 } :L13
  .registers 6
  :L0
  .line 172
    invoke-virtual { p0 }, Lcom/innioasis/ipp/Slide;->host()Landroid/view/View;
    move-result-object v0
  .line 173
    if-eqz v0, :L12
    invoke-static { }, Lcom/innioasis/ipp/Slide;->on()Z
    move-result v1
    if-nez v1, :L1
    goto/16 :L12
  :L1
  .line 174
    invoke-virtual { p0 }, Lcom/innioasis/ipp/Slide;->bumps()Z
    move-result v1
    if-eqz v1, :L2
    invoke-virtual { v0 }, Landroid/view/View;->hasWindowFocus()Z
    move-result v0
    if-eqz v0, :L2
    invoke-static { p0 }, Lcom/innioasis/ipp/Loop;->bumper(Lcom/innioasis/ipp/Loop$Bumper;)V
  :L2
  .line 175
    invoke-direct { p0 }, Lcom/innioasis/ipp/Slide;->look()V
  .line 176
    iget-object v0, p0, Lcom/innioasis/ipp/Slide;->idle:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 177
    invoke-virtual { p0 }, Lcom/innioasis/ipp/Slide;->count()I
    move-result v1
  .line 178
    if-eqz v0, :L6
  .line 179
    const/4 v2, 0
  :L3
    if-ge v2, v1, :L6
  .line 180
    iget-object v3, p0, Lcom/innioasis/ipp/Slide;->q:Landroid/graphics/Rect;
    invoke-virtual { p0, v2, v3 }, Lcom/innioasis/ipp/Slide;->bounds(ILandroid/graphics/Rect;)Z
    move-result v3
    if-nez v3, :L4
    goto :L5
  :L4
  .line 181
    iget-object v3, p0, Lcom/innioasis/ipp/Slide;->q:Landroid/graphics/Rect;
    invoke-virtual { v0, v3 }, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V
  .line 182
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L5
  .line 179
    add-int/lit8 v2, v2, 1
    goto :L3
  :L6
  .line 185
    iget-object v0, p0, Lcom/innioasis/ipp/Slide;->sel:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 186
    if-eqz v0, :L11
    iget-boolean v2, p0, Lcom/innioasis/ipp/Slide;->placed:Z
    if-eqz v2, :L11
    iget v2, p0, Lcom/innioasis/ipp/Slide;->at:I
    if-ltz v2, :L11
    if-ge v2, v1, :L11
    iget-object v1, p0, Lcom/innioasis/ipp/Slide;->r:Landroid/graphics/Rect;
    invoke-virtual { p0, v2, v1 }, Lcom/innioasis/ipp/Slide;->bounds(ILandroid/graphics/Rect;)Z
    move-result v1
    if-nez v1, :L7
    goto :L11
  :L7
  .line 187
    iget v1, p0, Lcom/innioasis/ipp/Slide;->pos:F
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
  .line 188
    iget-boolean v2, p0, Lcom/innioasis/ipp/Slide;->across:Z
    if-eqz v2, :L8
    iget-object v2, p0, Lcom/innioasis/ipp/Slide;->r:Landroid/graphics/Rect;
    iget v3, v2, Landroid/graphics/Rect;->top:I
    invoke-virtual { v2, v1, v3 }, Landroid/graphics/Rect;->offsetTo(II)V
    goto :L9
  :L8
  .line 189
    iget-object v2, p0, Lcom/innioasis/ipp/Slide;->r:Landroid/graphics/Rect;
    iget v3, v2, Landroid/graphics/Rect;->left:I
    invoke-virtual { v2, v3, v1 }, Landroid/graphics/Rect;->offsetTo(II)V
  :L9
  .line 190
    iget-object v1, p0, Lcom/innioasis/ipp/Slide;->r:Landroid/graphics/Rect;
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V
  .line 191
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L10
  .line 193
    goto :L14
  :L11
  .line 186
    return-void
  :L12
  .line 173
    return-void
  :L13
  .line 192
    move-exception p1
  :L14
  .line 194
    return-void
.end method

.method final host()Landroid/view/View;
  .registers 2
  .line 81
    iget-object v0, p0, Lcom/innioasis/ipp/Slide;->host:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    return-object v0
.end method

.method public onPreDraw()Z
  .catchall { :L0 .. :L9 } :L11
  .registers 7
  .line 119
    const/4 v0, 1
  :L0
    invoke-virtual { p0 }, Lcom/innioasis/ipp/Slide;->host()Landroid/view/View;
    move-result-object v1
  .line 120
    if-nez v1, :L1
    return v0
  :L1
  .line 121
    invoke-virtual { v1 }, Landroid/view/View;->isShown()Z
    move-result v1
    const/4 v2, 0
    if-nez v1, :L2
  .line 122
    iput-boolean v2, p0, Lcom/innioasis/ipp/Slide;->placed:Z
  .line 123
    return v0
  :L2
  .line 125
    invoke-static { }, Lcom/innioasis/ipp/Slide;->on()Z
    move-result v1
    if-nez v1, :L3
    return v0
  :L3
  .line 126
    invoke-direct { p0 }, Lcom/innioasis/ipp/Slide;->look()V
  .line 127
    invoke-virtual { p0 }, Lcom/innioasis/ipp/Slide;->cursor()V
  .line 128
    iget v1, p0, Lcom/innioasis/ipp/Slide;->at:I
    if-ltz v1, :L7
    iget-object v3, p0, Lcom/innioasis/ipp/Slide;->r:Landroid/graphics/Rect;
    invoke-virtual { p0, v1, v3 }, Lcom/innioasis/ipp/Slide;->bounds(ILandroid/graphics/Rect;)Z
    move-result v1
    if-eqz v1, :L7
    iget-boolean v1, p0, Lcom/innioasis/ipp/Slide;->placed:Z
    if-eqz v1, :L4
    iget-boolean v1, p0, Lcom/innioasis/ipp/Slide;->jump:Z
    if-eqz v1, :L7
  :L4
  .line 129
    iget-boolean v1, p0, Lcom/innioasis/ipp/Slide;->across:Z
    if-eqz v1, :L5
    iget-object v1, p0, Lcom/innioasis/ipp/Slide;->r:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->left:I
    int-to-float v1, v1
    goto :L6
  :L5
    iget-object v1, p0, Lcom/innioasis/ipp/Slide;->r:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    int-to-float v1, v1
  :L6
    iput v1, p0, Lcom/innioasis/ipp/Slide;->pos:F
  .line 130
    const/4 v1, 0
    iput v1, p0, Lcom/innioasis/ipp/Slide;->vel:F
  .line 131
    iput-boolean v0, p0, Lcom/innioasis/ipp/Slide;->placed:Z
  .line 132
    iput-boolean v2, p0, Lcom/innioasis/ipp/Slide;->jump:Z
  :L7
  .line 134
    invoke-virtual { p0 }, Lcom/innioasis/ipp/Slide;->count()I
    move-result v1
  .line 135
    nop
  :L8
    if-ge v2, v1, :L10
  .line 136
    iget-object v3, p0, Lcom/innioasis/ipp/Slide;->q:Landroid/graphics/Rect;
    invoke-virtual { p0, v2, v3 }, Lcom/innioasis/ipp/Slide;->bounds(ILandroid/graphics/Rect;)Z
    move-result v3
    if-eqz v3, :L9
    iget v3, p0, Lcom/innioasis/ipp/Slide;->normal:I
    iget v4, p0, Lcom/innioasis/ipp/Slide;->selected:I
    iget-object v5, p0, Lcom/innioasis/ipp/Slide;->q:Landroid/graphics/Rect;
    invoke-direct { p0, v2, v5 }, Lcom/innioasis/ipp/Slide;->cover(ILandroid/graphics/Rect;)F
    move-result v5
    invoke-static { v3, v4, v5 }, Lcom/innioasis/ipp/Slide;->mix(IIF)I
    move-result v3
    invoke-virtual { p0, v2, v3 }, Lcom/innioasis/ipp/Slide;->tint(II)V
  :L9
  .line 135
    add-int/lit8 v2, v2, 1
    goto :L8
  :L10
  .line 139
    goto :L12
  :L11
  .line 138
    move-exception v1
  :L12
  .line 140
    return v0
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
  .registers 3
  .line 272
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/innioasis/ipp/Slide;->placed:Z
  .line 273
    invoke-virtual { p1 }, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object p1
    invoke-virtual { p1, p0 }, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  .line 274
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
  .registers 3
  .line 277
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/innioasis/ipp/Slide;->placed:Z
  .line 278
    invoke-direct { p0 }, Lcom/innioasis/ipp/Slide;->stop()V
  .line 279
    invoke-virtual { p1 }, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object p1
    invoke-virtual { p1, p0 }, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  .line 280
    return-void
.end method

.method abstract tint(II)V
.end method

.method final to(I)V
  .registers 3
  .line 89
    iget v0, p0, Lcom/innioasis/ipp/Slide;->at:I
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 90
    nop
  .line 91
    iput p1, p0, Lcom/innioasis/ipp/Slide;->at:I
  .line 92
    const/4 p1, 0
    iput-boolean p1, p0, Lcom/innioasis/ipp/Slide;->bouncing:Z
  .line 93
    if-ltz v0, :L1
    sget p1, Lcom/innioasis/ipp/Loop;->wraps:I
    iget v0, p0, Lcom/innioasis/ipp/Slide;->wraps:I
    if-eq p1, v0, :L2
  :L1
    const/4 p1, 1
    iput-boolean p1, p0, Lcom/innioasis/ipp/Slide;->jump:Z
  :L2
  .line 94
    sget p1, Lcom/innioasis/ipp/Loop;->wraps:I
    iput p1, p0, Lcom/innioasis/ipp/Slide;->wraps:I
  .line 95
    invoke-direct { p0 }, Lcom/innioasis/ipp/Slide;->start()V
  .line 96
    invoke-virtual { p0 }, Lcom/innioasis/ipp/Slide;->host()Landroid/view/View;
    move-result-object p1
  .line 97
    if-eqz p1, :L3
    invoke-virtual { p1 }, Landroid/view/View;->invalidate()V
  :L3
  .line 98
    return-void
.end method
