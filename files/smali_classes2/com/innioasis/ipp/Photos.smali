.class public final Lcom/innioasis/ipp/Photos;
.super Ljava/lang/Object;
.source "Photos.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/innioasis/ipp/Photos$Rule;,
    Lcom/innioasis/ipp/Photos$Repaint;,
    Lcom/innioasis/ipp/Photos$Ends;
  }
.end annotation

.field private final static HAIR_ALPHA:I = 520093696

.field private final static MENU_BG:I = -7564110

.field private final static PAD:I = 6

.field private final static PLATE_IDLE:F = 0.8F

.field private final static POPUP_ENTRY_DIP:I = 10

.field private final static POPUP_RADIUS_DIP:I = 10

.field private final static RULE_PX:I = 2

.field private final static SEE_THROUGH:F = 0.9F

.field private final static WHITE:I = -1

.field private static folder:Landroid/graphics/Bitmap;

.field private static folderBg:I

.field private static folderFg:I

.field private static folderFocus:Landroid/graphics/Bitmap;

.field private final static windows:Ljava/util/WeakHashMap;

.method static constructor <clinit>()V
  .registers 1
  .line 570
    new-instance v0, Ljava/util/WeakHashMap;
    invoke-direct { v0 }, Ljava/util/WeakHashMap;-><init>()V
    sput-object v0, Lcom/innioasis/ipp/Photos;->windows:Ljava/util/WeakHashMap;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 46
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$000(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 1
  .line 44
    invoke-static { p0 }, Lcom/innioasis/ipp/Photos;->paintBar(Landroidx/recyclerview/widget/RecyclerView;)V
    return-void
.end method

.method public static back(Landroidx/recyclerview/widget/RecyclerView;I)V
  .catchall { :L0 .. :L5 } :L6
  .catchall { :L7 .. :L8 } :L9
  .registers 8
  .line 603
    if-nez p0, :L0
    return-void
  :L0
  .line 604
    sget-object v0, Lcom/innioasis/ipp/Photos;->windows:Ljava/util/WeakHashMap;
    invoke-virtual { v0, p0 }, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/ArrayList;
  .line 605
    const/4 v1, 1
    if-eqz v0, :L2
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v2
    if-eqz v2, :L1
    goto :L2
  :L1
  .line 606
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v2
    sub-int/2addr v2, v1
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [I
    goto :L3
  :L2
  .line 605
    const/4 v0, 0
  :L3
  .line 607
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v2
  .line 608
    if-eqz v0, :L4
    instance-of v3, v2, Landroidx/recyclerview/widget/LinearLayoutManager;
    if-eqz v3, :L4
    const/4 v3, 0
    aget v4, v0, v3
    if-gt v4, p1, :L4
  .line 609
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v5
    invoke-virtual { v5 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v5
    if-ge v4, v5, :L4
  .line 610
    check-cast v2, Landroidx/recyclerview/widget/LinearLayoutManager;
    aget v3, v0, v3
    aget v0, v0, v1
    invoke-virtual { v2, v3, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V
    goto :L5
  :L4
  .line 612
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V
  :L5
  .line 619
    goto :L10
  :L6
  .line 614
    move-exception v0
  :L7
  .line 616
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V
  :L8
  .line 618
    goto :L10
  :L9
  .line 617
    move-exception p0
  :L10
  .line 620
    return-void
.end method

.method public static bar(Landroidx/recyclerview/widget/RecyclerView;)V
  .catchall { :L0 .. :L1 } :L7
  .catchall { :L2 .. :L3 } :L4
  .catchall { :L5 .. :L6 } :L7
  .registers 3
  .line 165
    if-nez p0, :L0
    return-void
  :L0
  .line 167
    new-instance v0, Lcom/innioasis/ipp/Photos$Rule;
    invoke-direct { v0 }, Lcom/innioasis/ipp/Photos$Rule;-><init>()V
  .line 168
    new-instance v1, Lcom/innioasis/ipp/Slide$Strip;
    invoke-direct { v1, p0 }, Lcom/innioasis/ipp/Slide$Strip;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V
    iput-object v1, v0, Lcom/innioasis/ipp/Photos$Rule;->slide:Lcom/innioasis/ipp/Slide;
  .line 169
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->setTag(Ljava/lang/Object;)V
  .line 170
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V
  .line 171
    invoke-static { p0 }, Lcom/innioasis/ipp/Photos;->paintBar(Landroidx/recyclerview/widget/RecyclerView;)V
  .line 172
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 173
    instance-of v1, v0, Landroid/view/View;
  :L1
    if-eqz v1, :L5
  :L2
  .line 175
    check-cast v0, Landroid/view/View;
    invoke-static { v0 }, Lcom/innioasis/ipp/Photos;->shapePopup(Landroid/view/View;)V
  :L3
  .line 177
    goto :L5
  :L4
  .line 176
    move-exception v0
  :L5
  .line 179
    new-instance v0, Lcom/innioasis/ipp/Photos$Repaint;
    invoke-direct { v0, p0 }, Lcom/innioasis/ipp/Photos$Repaint;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V
  .line 180
    invoke-static { v0 }, Lcom/innioasis/ipp/Rows;->watchFlat(Ljava/lang/Runnable;)V
  .line 181
    invoke-static { v0 }, Lcom/innioasis/ipp/Theme;->watchMenuRows(Ljava/lang/Runnable;)V
  :L6
  .line 183
    goto :L8
  :L7
  .line 182
    move-exception p0
  :L8
  .line 184
    return-void
.end method

.method private static barColor()I
  .registers 3
  .line 424
    invoke-static { }, Lcom/innioasis/ipp/Photos;->menuBg()I
    move-result v0
  .line 425
    invoke-static { }, Lcom/innioasis/ipp/Theme;->menuRowsPainted()Z
    move-result v1
    if-eqz v1, :L0
    return v0
  :L0
  .line 426
    invoke-static { v0 }, Landroid/graphics/Color;->alpha(I)I
    move-result v1
    int-to-float v1, v1
    const v2, 1063675494
    mul-float v1, v1, v2
    float-to-int v1, v1
    shl-int/lit8 v1, v1, 24
    const v2, 16777215
    and-int/2addr v0, v2
    or-int/2addr v0, v1
    return v0
.end method

.method public static enter(Landroidx/recyclerview/widget/RecyclerView;)V
  .catchall { :L0 .. :L7 } :L8
  .registers 8
  .line 575
    if-nez p0, :L0
    return-void
  :L0
  .line 576
    sget-object v0, Lcom/innioasis/ipp/Photos;->windows:Ljava/util/WeakHashMap;
    invoke-virtual { v0, p0 }, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/ArrayList;
  .line 577
    if-nez v1, :L1
  .line 578
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 579
    invoke-virtual { v0, p0, v1 }, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
  .line 581
    nop
  .line 582
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v0
  .line 583
    instance-of v2, v0, Landroidx/recyclerview/widget/LinearLayoutManager;
    const/4 v3, 0
    if-eqz v2, :L6
  .line 584
    check-cast v0, Landroidx/recyclerview/widget/LinearLayoutManager;
  .line 585
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I
    move-result v2
  .line 586
    if-gez v2, :L2
    move-object v4, v3
    goto :L3
  :L2
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findViewByPosition(I)Landroid/view/View;
    move-result-object v4
  :L3
  .line 587
    if-eqz v4, :L6
  .line 589
    invoke-virtual { v4 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
  .line 590
    instance-of v5, v3, Landroid/view/ViewGroup$MarginLayoutParams;
    const/4 v6, 0
    if-eqz v5, :L4
  .line 591
    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;
    iget v3, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    goto :L5
  :L4
    const/4 v3, 0
  :L5
  .line 592
    const/4 v5, 2
    new-array v5, v5, [I
    aput v2, v5, v6
    invoke-virtual { v0, v4 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getDecoratedTop(Landroid/view/View;)I
    move-result v0
    sub-int/2addr v0, v3
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingTop()I
    move-result p0
    sub-int/2addr v0, p0
    const/4 p0, 1
    aput v0, v5, p0
    move-object v3, v5
  :L6
  .line 595
    invoke-virtual { v1, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L7
  .line 597
    goto :L9
  :L8
  .line 596
    move-exception p0
  :L9
  .line 598
    return-void
.end method

.method private static entryWidth(Landroid/widget/TextView;)I
  .registers 3
  .line 403
    invoke-virtual { p0 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v0
  .line 404
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    invoke-virtual { p0 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v1
    invoke-interface { v0 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F
    move-result v0
  :L1
  .line 405
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v0
    double-to-int v0, v0
    invoke-virtual { p0 }, Landroid/widget/TextView;->getPaddingLeft()I
    move-result v1
    add-int/2addr v0, v1
    invoke-virtual { p0 }, Landroid/widget/TextView;->getPaddingRight()I
    move-result p0
    add-int/2addr v0, p0
    return v0
.end method

.method private static fit(Ljava/lang/Object;Landroid/view/View;Landroid/widget/TextView;)V
  .registers 7
  .line 547
    instance-of v0, p0, Lcom/chad/library/adapter/base/BaseQuickAdapter;
    if-nez v0, :L0
    return-void
  :L0
  .line 548
    check-cast p0, Lcom/chad/library/adapter/base/BaseQuickAdapter;
    invoke-virtual { p0 }, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;
    move-result-object p0
  .line 549
    if-eqz p0, :L8
    invoke-interface { p0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
    goto :L8
  :L1
  .line 550
    nop
  .line 551
    const/4 v0, 0
    const/4 v1, 0
  :L2
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v2
    if-ge v1, v2, :L5
  .line 552
    invoke-interface { p0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    invoke-static { v2 }, Lcom/innioasis/ipp/Photos;->textOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
  .line 553
    if-nez v2, :L3
    goto :L4
  :L3
  .line 554
    invoke-virtual { p2 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v3
    invoke-virtual { v3, v2 }, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F
    move-result v2
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v0
  :L4
  .line 551
    add-int/lit8 v1, v1, 1
    goto :L2
  :L5
  .line 556
    invoke-virtual { p1 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p2
    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result p0
    div-int/2addr p2, p0
  .line 557
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v0
    double-to-int p0, v0
    add-int/lit8 p0, p0, 12
    invoke-static { p2, p0 }, Ljava/lang/Math;->min(II)I
    move-result p0
  .line 558
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 559
    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;
    if-nez v1, :L6
    return-void
  :L6
  .line 560
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 561
    sub-int/2addr p2, p0
    div-int/lit8 p2, p2, 2
  .line 562
    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I
    if-ne v1, p0, :L7
    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    if-ne v1, p2, :L7
    return-void
  :L7
  .line 563
    iput p0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I
  .line 564
    iput p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
  .line 565
    invoke-virtual { v0, p2 }, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V
  .line 566
    invoke-virtual { p1, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 567
    return-void
  :L8
  .line 549
    return-void
.end method

.method public static focus(Landroid/content/Context;)I
  .registers 3
  .line 66
    invoke-static { p0 }, Lcom/innioasis/ipp/Theme;->focusColor(Landroid/content/Context;)I
    move-result p0
  .line 67
    invoke-static { }, Lcom/innioasis/ipp/Photos;->menuBg()I
    move-result v0
    xor-int/2addr v0, p0
    const v1, 16777215
    and-int/2addr v0, v1
    if-nez v0, :L0
    invoke-static { }, Lcom/innioasis/ipp/Theme;->tileFrame()I
    move-result p0
  :L0
    return p0
.end method

.method public static folder(Landroid/widget/ImageView;)V
  .catchall { :L0 .. :L9 } :L11
  .registers 6
  .line 89
    if-nez p0, :L0
    return-void
  :L0
  .line 91
    invoke-static { }, Lcom/innioasis/ipp/Photos;->menuBg()I
    move-result v0
  .line 92
    invoke-static { }, Lcom/innioasis/ipp/Icons;->progressColor()I
    move-result v1
  .line 93
    if-nez v1, :L1
    return-void
  :L1
  .line 94
    sget-object v2, Lcom/innioasis/ipp/Photos;->folder:Landroid/graphics/Bitmap;
    if-eqz v2, :L2
    sget v2, Lcom/innioasis/ipp/Photos;->folderBg:I
    if-ne v0, v2, :L2
    sget v2, Lcom/innioasis/ipp/Photos;->folderFg:I
    if-eq v1, v2, :L4
  :L2
  .line 95
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    const v3, 1061997773
    invoke-static { v2, v0, v1, v3 }, Lcom/innioasis/ipp/Photos;->recolour(Landroid/content/res/Resources;IIF)Landroid/graphics/Bitmap;
    move-result-object v2
  .line 96
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    const/high16 v4, 0x3F800000
    invoke-static { v3, v0, v1, v4 }, Lcom/innioasis/ipp/Photos;->recolour(Landroid/content/res/Resources;IIF)Landroid/graphics/Bitmap;
    move-result-object v3
  .line 97
    if-eqz v2, :L10
    if-nez v3, :L3
    goto :L10
  :L3
  .line 98
    sput-object v2, Lcom/innioasis/ipp/Photos;->folder:Landroid/graphics/Bitmap;
  .line 99
    sput-object v3, Lcom/innioasis/ipp/Photos;->folderFocus:Landroid/graphics/Bitmap;
  .line 100
    sput v0, Lcom/innioasis/ipp/Photos;->folderBg:I
  .line 101
    sput v1, Lcom/innioasis/ipp/Photos;->folderFg:I
  :L4
  .line 103
    nop
  .line 104
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 105
    instance-of v1, v0, Landroidx/cardview/widget/CardView;
    const/4 v2, 0
    if-eqz v1, :L6
  .line 106
    check-cast v0, Landroidx/cardview/widget/CardView;
  .line 107
    const v1, 2131361934
    invoke-virtual { v0, v1 }, Landroidx/cardview/widget/CardView;->getTag(I)Ljava/lang/Object;
    move-result-object v1
    if-nez v1, :L5
  .line 108
    invoke-virtual { v0 }, Landroidx/cardview/widget/CardView;->getCardBackgroundColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v0
    if-eqz v0, :L6
  :L5
    const/4 v0, 1
    const/4 v2, 1
  :L6
  .line 110
    if-eqz v2, :L7
    sget-object v0, Lcom/innioasis/ipp/Photos;->folderFocus:Landroid/graphics/Bitmap;
    goto :L8
  :L7
    sget-object v0, Lcom/innioasis/ipp/Photos;->folder:Landroid/graphics/Bitmap;
  :L8
    invoke-virtual { p0, v0 }, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
  :L9
  .line 112
    goto :L12
  :L10
  .line 97
    return-void
  :L11
  .line 111
    move-exception p0
  :L12
  .line 113
    return-void
.end method

.method private static hairline(Landroid/view/View;I)V
  .registers 3
  .line 283
    const v0, 16777215
    and-int/2addr p1, v0
    const/high16 v0, 0x1F000000
    or-int/2addr p1, v0
    invoke-virtual { p0, p1 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 284
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
  .line 285
    if-eqz p1, :L0
  .line 286
    const/4 v0, 1
    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 287
    invoke-virtual { p0, p1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L0
  .line 289
    const/4 p1, 0
    const/4 v0, 0
    invoke-virtual { p0, p1, v0 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
  .line 290
    return-void
.end method

.method public static highlight(Landroid/view/View;Z)V
  .registers 5
  .line 520
    const-string v0, "ipp_flat"
    invoke-virtual { p0, v0 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  .line 521
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 522
    sget-object v0, Lcom/innioasis/y1/theme/ThemeManager;->INSTANCE:Lcom/innioasis/y1/theme/ThemeManager;
  .line 523
    const v1, 2131231051
    if-eqz p1, :L0
    const v2, 2131231051
    goto :L1
  :L0
    const/4 v2, 0
  :L1
  .line 522
    invoke-virtual { v0, p0, v2, p1 }, Lcom/innioasis/y1/theme/ThemeManager;->menuItemSetBackground(Landroid/view/View;IZ)V
  .line 524
    if-eqz p1, :L2
    invoke-virtual { p0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    if-nez p1, :L2
  .line 525
    invoke-virtual { p0, v1 }, Landroid/view/View;->setBackgroundResource(I)V
  :L2
  .line 527
    invoke-virtual { p0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
  .line 528
    instance-of v0, p1, Landroid/graphics/drawable/BitmapDrawable;
    if-eqz v0, :L3
  .line 529
    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p1 }, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object p1
  .line 530
    if-eqz p1, :L3
    new-instance v0, Lcom/innioasis/ipp/Photos$Ends;
    invoke-direct { v0, p1 }, Lcom/innioasis/ipp/Photos$Ends;-><init>(Landroid/graphics/Bitmap;)V
    invoke-virtual { p0, v0 }, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  :L3
  .line 532
    invoke-static { p0 }, Lcom/innioasis/ipp/Rows;->noSize(Landroid/view/View;)V
  .line 533
    return-void
.end method

.method private static lum(I)I
  .registers 3
  .line 150
    shr-int/lit8 v0, p0, 16
    and-int/lit16 v0, v0, 255
    mul-int/lit16 v0, v0, 299
    shr-int/lit8 v1, p0, 8
    and-int/lit16 v1, v1, 255
    mul-int/lit16 v1, v1, 587
    add-int/2addr v0, v1
    and-int/lit16 p0, p0, 255
    mul-int/lit8 p0, p0, 114
    add-int/2addr v0, p0
    div-int/lit16 v0, v0, 1000
    return v0
.end method

.method public static mark(Landroid/app/Activity;Ljava/lang/Object;I)V
  .registers 3
  .line 627
    invoke-static { p0, p1, p2 }, Lcom/innioasis/ipp/Photos;->rebind(Landroid/app/Activity;Ljava/lang/Object;I)Z
    move-result p0
    if-nez p0, :L0
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemChanged(I)V
  :L0
  .line 628
    return-void
.end method

.method public static menuBg()I
  .registers 1
  .line 57
    sget-object v0, Lcom/innioasis/y1/theme/ThemeManager;->INSTANCE:Lcom/innioasis/y1/theme/ThemeManager;
    invoke-virtual { v0 }, Lcom/innioasis/y1/theme/ThemeManager;->menuBGColor()Ljava/lang/Integer;
    move-result-object v0
  .line 58
    if-nez v0, :L0
    const v0, -7564110
    goto :L1
  :L0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  :L1
    return v0
.end method

.method public static menuItem(Ljava/lang/Object;Landroid/widget/ImageView;Landroid/widget/TextView;Z)V
  .catchall { :L0 .. :L6 } :L7
  .registers 6
  .line 497
    if-eqz p1, :L9
    if-nez p2, :L0
    goto :L9
  :L0
  .line 499
    sget-object v0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 500
    invoke-virtual { p2 }, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 501
    if-eqz p3, :L1
    const v1, 2131100253
    goto :L2
  :L1
    const v1, 2131100267
  :L2
  .line 500
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
  .line 502
    sget-object v1, Lcom/innioasis/y1/theme/ThemeManager;->INSTANCE:Lcom/innioasis/y1/theme/ThemeManager;
    invoke-virtual { v1, p2, v0, p3 }, Lcom/innioasis/y1/theme/ThemeManager;->menuItemSetTextColor(Landroid/widget/TextView;IZ)V
  .line 503
    invoke-virtual { p2 }, Landroid/widget/TextView;->getCurrentTextColor()I
    move-result v0
    invoke-static { p1, v0 }, Lcom/innioasis/ipp/Icons;->menu(Landroid/widget/ImageView;I)V
  .line 505
    invoke-virtual { p2 }, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;
    move-result-object p1
  .line 506
    instance-of v0, p1, Landroid/view/View;
    if-nez v0, :L3
    return-void
  :L3
  .line 507
    check-cast p1, Landroid/view/View;
  .line 508
    invoke-static { }, Lcom/innioasis/ipp/Slide;->on()Z
    move-result v0
    if-eqz v0, :L4
    invoke-static { p1, p3 }, Lcom/innioasis/ipp/Slide;->entry(Landroid/view/View;Z)V
    goto :L5
  :L4
  .line 509
    invoke-static { p1, p3 }, Lcom/innioasis/ipp/Photos;->highlight(Landroid/view/View;Z)V
  :L5
  .line 510
    invoke-static { p0, p1, p2 }, Lcom/innioasis/ipp/Photos;->fit(Ljava/lang/Object;Landroid/view/View;Landroid/widget/TextView;)V
  :L6
  .line 512
    goto :L8
  :L7
  .line 511
    move-exception p0
  :L8
  .line 513
    return-void
  :L9
  .line 497
    return-void
.end method

.method private static mix(IIF)I
  .registers 7
  .line 154
    shr-int/lit8 v0, p0, 16
    and-int/lit16 v0, v0, 255
    int-to-float v0, v0
    const/high16 v1, 0x3F800000
    sub-float/2addr v1, p2
    mul-float v0, v0, v1
    shr-int/lit8 v2, p1, 16
    and-int/lit16 v2, v2, 255
    int-to-float v2, v2
    mul-float v2, v2, p2
    add-float/2addr v0, v2
    float-to-int v0, v0
  .line 155
    shr-int/lit8 v2, p0, 8
    and-int/lit16 v2, v2, 255
    int-to-float v2, v2
    mul-float v2, v2, v1
    shr-int/lit8 v3, p1, 8
    and-int/lit16 v3, v3, 255
    int-to-float v3, v3
    mul-float v3, v3, p2
    add-float/2addr v2, v3
    float-to-int v2, v2
  .line 156
    and-int/lit16 p0, p0, 255
    int-to-float p0, p0
    mul-float p0, p0, v1
    and-int/lit16 p1, p1, 255
    int-to-float p1, p1
    mul-float p1, p1, p2
    add-float/2addr p0, p1
    float-to-int p0, p0
  .line 157
    shl-int/lit8 p1, v0, 16
    shl-int/lit8 p2, v2, 8
    or-int/2addr p1, p2
    or-int/2addr p0, p1
    return p0
.end method

.method public static name(Landroid/widget/TextView;)V
  .catchall { :L0 .. :L1 } :L2
  .registers 4
  .line 72
    if-nez p0, :L0
    return-void
  :L0
  .line 74
    sget-object v0, Lcom/innioasis/y1/theme/ThemeManager;->INSTANCE:Lcom/innioasis/y1/theme/ThemeManager;
    const/4 v1, -1
    const/4 v2, 0
    invoke-virtual { v0, p0, v1, v2 }, Lcom/innioasis/y1/theme/ThemeManager;->itemSetTextColor(Landroid/widget/TextView;IZ)V
  :L1
  .line 76
    goto :L3
  :L2
  .line 75
    move-exception p0
  :L3
  .line 77
    return-void
.end method

.method private static paintBar(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 3
  .line 192
    invoke-static { }, Lcom/innioasis/ipp/Photos;->barColor()I
    move-result v0
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->setBackgroundColor(I)V
  .line 193
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getTag()Ljava/lang/Object;
    move-result-object v0
  .line 194
    instance-of v1, v0, Lcom/innioasis/ipp/Photos$Rule;
    if-eqz v1, :L0
  .line 195
    check-cast v0, Lcom/innioasis/ipp/Photos$Rule;
    iget-object v0, v0, Lcom/innioasis/ipp/Photos$Rule;->paint:Landroid/graphics/Paint;
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/innioasis/ipp/Photos;->ruleColor(Landroid/content/Context;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 196
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->invalidate()V
  :L0
  .line 198
    return-void
.end method

.method private static popupBump(Landroidx/cardview/widget/CardView;I)V
  .catchall { :L1 .. :L6 } :L8
  .registers 4
  .line 308
    const/4 v0, 0
    if-nez p0, :L0
    move-object p0, v0
    goto :L2
  :L0
    const v1, 2131362001
  :L1
    invoke-virtual { p0, v1 }, Landroidx/cardview/widget/CardView;->findViewById(I)Landroid/view/View;
    move-result-object p0
  :L2
  .line 309
    if-nez p0, :L3
    goto :L4
  :L3
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  :L4
  .line 310
    invoke-static { }, Lcom/innioasis/ipp/Slide;->on()Z
    move-result p0
    if-eqz p0, :L7
    instance-of p0, v0, Landroid/view/View;
    if-nez p0, :L5
    goto :L7
  :L5
  .line 311
    check-cast v0, Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p0
  .line 312
    instance-of v0, p0, Lcom/innioasis/ipp/Slide$Popup$Bg;
    if-eqz v0, :L6
    move-object v0, p0
    check-cast v0, Lcom/innioasis/ipp/Slide$Popup$Bg;
    iget-object v0, v0, Lcom/innioasis/ipp/Slide$Popup$Bg;->slide:Lcom/innioasis/ipp/Slide$Popup;
    if-eqz v0, :L6
  .line 313
    check-cast p0, Lcom/innioasis/ipp/Slide$Popup$Bg;
    iget-object p0, p0, Lcom/innioasis/ipp/Slide$Popup$Bg;->slide:Lcom/innioasis/ipp/Slide$Popup;
    invoke-virtual { p0, p1 }, Lcom/innioasis/ipp/Slide$Popup;->bump(I)V
  :L6
  .line 316
    goto :L9
  :L7
  .line 310
    return-void
  :L8
  .line 315
    move-exception p0
  :L9
  .line 317
    return-void
.end method

.method private static popupEntry(Landroid/widget/TextView;Z)V
  .registers 4
  .line 391
    invoke-virtual { p0 }, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 392
    if-eqz p1, :L0
    const v1, 2131100253
    goto :L1
  :L0
    const v1, 2131100267
  :L1
  .line 391
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
  .line 393
    sget-object v1, Lcom/innioasis/y1/theme/ThemeManager;->INSTANCE:Lcom/innioasis/y1/theme/ThemeManager;
    invoke-virtual { v1, p0, v0, p1 }, Lcom/innioasis/y1/theme/ThemeManager;->menuItemSetTextColor(Landroid/widget/TextView;IZ)V
  .line 394
    invoke-static { }, Lcom/innioasis/ipp/Slide;->on()Z
    move-result v0
    if-eqz v0, :L2
  .line 395
    const-string p1, "ipp_flat"
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V
  .line 396
    const/4 p1, 0
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    goto :L3
  :L2
  .line 398
    invoke-static { p0, p1 }, Lcom/innioasis/ipp/Photos;->highlight(Landroid/view/View;Z)V
  :L3
  .line 400
    return-void
.end method

.method public static popupNext(Landroidx/cardview/widget/CardView;I)I
  .registers 4
  .line 294
    invoke-static { p0 }, Lcom/innioasis/ipp/Photos;->saverPos(Landroidx/cardview/widget/CardView;)I
    move-result v0
  .line 295
    const/4 v1, 1
    if-lt p1, v0, :L0
    invoke-static { p0, v1 }, Lcom/innioasis/ipp/Photos;->popupBump(Landroidx/cardview/widget/CardView;I)V
  :L0
  .line 296
    add-int/2addr p1, v1
    invoke-static { p1, v0 }, Ljava/lang/Math;->min(II)I
    move-result p0
    return p0
.end method

.method public static popupPrev(Landroidx/cardview/widget/CardView;I)I
  .registers 3
  .line 301
    if-gtz p1, :L0
    const/4 v0, -1
    invoke-static { p0, v0 }, Lcom/innioasis/ipp/Photos;->popupBump(Landroidx/cardview/widget/CardView;I)V
  :L0
  .line 302
    add-int/lit8 p1, p1, -1
    const/4 p0, 0
    invoke-static { p0, p1 }, Ljava/lang/Math;->max(II)I
    move-result p0
    return p0
.end method

.method public static popupSaver(Landroidx/cardview/widget/CardView;ILjava/lang/String;)Z
  .catchall { :L0 .. :L1 } :L2
  .registers 5
  .line 339
    invoke-static { p0 }, Lcom/innioasis/ipp/Photos;->saverPos(Landroidx/cardview/widget/CardView;)I
    move-result v0
    const/4 v1, 0
    if-eq p1, v0, :L0
    return v1
  :L0
  .line 341
    invoke-virtual { p0 }, Landroidx/cardview/widget/CardView;->getContext()Landroid/content/Context;
    move-result-object p1
    const-string v0, "ss_image"
    invoke-static { p1, v0, p2 }, Lcom/innioasis/ipp/Prefs;->setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
  .line 342
    invoke-virtual { p0 }, Landroidx/cardview/widget/CardView;->getContext()Landroid/content/Context;
    move-result-object p1
    const-string p2, "ss_background"
    const/4 v0, 2
    invoke-static { p1, p2, v0 }, Lcom/innioasis/ipp/Prefs;->setInt(Landroid/content/Context;Ljava/lang/String;I)V
  .line 343
    invoke-virtual { p0 }, Landroidx/cardview/widget/CardView;->getContext()Landroid/content/Context;
    move-result-object p1
    const/4 p2, 0
    invoke-static { p1, p2 }, Lcom/innioasis/ipp/Saver;->prefetchWall(Landroid/content/Context;Landroid/widget/ImageView;)V
  .line 344
    invoke-virtual { p0 }, Landroidx/cardview/widget/CardView;->getContext()Landroid/content/Context;
    move-result-object p0
    const p1, 2131821180
    invoke-static { p0, p1, v1 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/widget/Toast;->show()V
  :L1
  .line 346
    goto :L3
  :L2
  .line 345
    move-exception p0
  :L3
  .line 347
    const/4 p0, 1
    return p0
.end method

.method private static rebind(Landroid/app/Activity;Ljava/lang/Object;I)Z
  .catchall { :L0 .. :L3 } :L5
  .registers 6
  .line 641
    const/4 v0, 0
  :L0
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .line 642
    const/4 v1, 1
    if-ltz p2, :L4
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v2
    if-lt p2, v2, :L1
    goto :L4
  :L1
  .line 643
    check-cast p0, Lcom/innioasis/y1/activity/PhotosActivity;
  .line 644
    invoke-virtual { p0 }, Lcom/innioasis/y1/activity/PhotosActivity;->getVb()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/innioasis/y1/databinding/ActivityPhotosBinding;
    iget-object p0, p0, Lcom/innioasis/y1/databinding/ActivityPhotosBinding;->recycler:Landroidx/recyclerview/widget/RecyclerView;
  .line 645
    invoke-virtual { p0, p2 }, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p0
  .line 646
    if-nez p0, :L2
    return v0
  :L2
  .line 647
    invoke-virtual { p1, p0, p2 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->bindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  :L3
  .line 648
    return v1
  :L4
  .line 642
    return v1
  :L5
  .line 649
    move-exception p0
  .line 650
    return v0
.end method

.method private static recolour(Landroid/content/res/Resources;IIF)Landroid/graphics/Bitmap;
  .registers 18
  .line 121
    const v0, 2131230932
    move-object v1, p0
    invoke-static { p0, v0 }, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 122
    const/4 v9, 0
    if-nez v0, :L0
    return-object v9
  :L0
  .line 123
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v10
  .line 124
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v11
  .line 125
    mul-int v12, v10, v11
    new-array v13, v12, [I
  .line 126
    const/4 v3, 0
    const/4 v5, 0
    const/4 v6, 0
    move-object v1, v0
    move-object v2, v13
    move v4, v10
    move v7, v10
    move v8, v11
    invoke-virtual/range { v1 .. v8 }, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
  .line 127
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->recycle()V
  .line 128
    nop
  .line 129
    nop
  .line 130
    const/4 v0, 0
    const/16 v1, 255
    const/4 v2, 0
    const/4 v3, 0
  :L1
    if-ge v2, v12, :L5
  .line 131
    aget v4, v13, v2
    ushr-int/lit8 v5, v4, 24
    const/16 v6, 128
    if-ge v5, v6, :L2
    goto :L4
  :L2
  .line 132
    invoke-static { v4 }, Lcom/innioasis/ipp/Photos;->lum(I)I
    move-result v4
  .line 133
    if-ge v4, v1, :L3
    move v1, v4
  :L3
  .line 134
    if-le v4, v3, :L4
    move v3, v4
  :L4
  .line 130
    add-int/lit8 v2, v2, 1
    goto :L1
  :L5
  .line 136
    if-gt v3, v1, :L6
    return-object v9
  :L6
  .line 137
    nop
  :L7
    if-ge v0, v12, :L12
  .line 138
    aget v2, v13, v0
    ushr-int/lit8 v4, v2, 24
  .line 139
    if-nez v4, :L8
    move v5, p1
    move/from16 v6, p2
    goto :L11
  :L8
  .line 140
    invoke-static { v2 }, Lcom/innioasis/ipp/Photos;->lum(I)I
    move-result v2
    sub-int/2addr v2, v1
    int-to-float v2, v2
    sub-int v5, v3, v1
    int-to-float v5, v5
    div-float/2addr v2, v5
  .line 141
    const/4 v5, 0
    cmpg-float v6, v2, v5
    if-gez v6, :L9
    const/4 v2, 0
  :L9
  .line 142
    const/high16 v5, 0x3F800000
    cmpl-float v6, v2, v5
    if-lez v6, :L10
    const/high16 v2, 0x3F800000
  :L10
  .line 143
    int-to-float v4, v4
    sub-float v5, v5, p3
    mul-float v5, v5, v2
    add-float v5, p3, v5
    mul-float v4, v4, v5
    float-to-int v4, v4
  .line 144
    shl-int/lit8 v4, v4, 24
    move v5, p1
    move/from16 v6, p2
    invoke-static { p1, v6, v2 }, Lcom/innioasis/ipp/Photos;->mix(IIF)I
    move-result v2
    or-int/2addr v2, v4
    aput v2, v13, v0
  :L11
  .line 137
    add-int/lit8 v0, v0, 1
    goto :L7
  :L12
  .line 146
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v13, v10, v11, v0 }, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
    return-object v0
.end method

.method private static ruleColor(Landroid/content/Context;)I
  .registers 4
  .line 202
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 203
    sget-object p0, Lcom/innioasis/y1/theme/ThemeManager;->INSTANCE:Lcom/innioasis/y1/theme/ThemeManager;
    const/4 v1, -1
    const/4 v2, 0
    invoke-virtual { p0, v0, v1, v2 }, Lcom/innioasis/y1/theme/ThemeManager;->itemSetTextColor(Landroid/widget/TextView;IZ)V
  .line 204
    invoke-virtual { v0 }, Landroid/widget/TextView;->getCurrentTextColor()I
    move-result p0
    return p0
.end method

.method private static saverPos(Landroidx/cardview/widget/CardView;)I
  .catchall { :L1 .. :L3 } :L5
  .registers 2
  .line 322
    if-nez p0, :L0
    const/4 p0, 0
    goto :L2
  :L0
    const v0, 2131362561
  :L1
    invoke-virtual { p0, v0 }, Landroidx/cardview/widget/CardView;->findViewById(I)Landroid/view/View;
    move-result-object p0
  :L2
  .line 323
    if-eqz p0, :L4
    invoke-virtual { p0 }, Landroid/view/View;->getVisibility()I
    move-result p0
  :L3
    if-nez p0, :L4
    const/4 p0, 3
    return p0
  :L4
  .line 325
    goto :L6
  :L5
  .line 324
    move-exception p0
  :L6
  .line 326
    const/4 p0, 2
    return p0
.end method

.method private static shapeEntry(Landroid/widget/TextView;I)V
  .registers 4
  .line 351
    invoke-virtual { p0 }, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 352
    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v1, :L0
  .line 353
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 354
    const/4 v1, 0
    invoke-virtual { v0, v1, v1, v1, v1 }, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
  .line 355
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V
  .line 356
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V
  .line 357
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L0
  .line 359
    invoke-virtual { p0, p1, p1, p1, p1 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 360
    const/16 p1, 17
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 361
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 362
    return-void
.end method

.method private static shapePopup(Landroid/view/View;)V
  .registers 15
  .line 220
    const v0, 2131362364
    invoke-virtual { p0, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 221
    const v1, 2131362001
    invoke-virtual { p0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
  .line 222
    const v2, 2131362063
    invoke-virtual { p0, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
  .line 223
    instance-of v3, v0, Landroidx/cardview/widget/CardView;
    if-eqz v3, :L18
    instance-of v3, v1, Landroid/widget/TextView;
    if-eqz v3, :L18
    instance-of v3, v2, Landroid/widget/TextView;
    if-nez v3, :L0
    goto/16 :L18
  :L0
  .line 224
    check-cast v0, Landroidx/cardview/widget/CardView;
  .line 225
    check-cast v1, Landroid/widget/TextView;
  .line 226
    check-cast v2, Landroid/widget/TextView;
  .line 227
    const v3, 2131362561
    invoke-virtual { p0, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
  .line 228
    instance-of v4, v3, Landroid/widget/TextView;
    const/4 v5, 0
    if-eqz v4, :L1
    check-cast v3, Landroid/widget/TextView;
    goto :L2
  :L1
    move-object v3, v5
  :L2
  .line 229
    const v4, 2131362562
    invoke-virtual { p0, v4 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v4
  .line 230
    const/4 v6, 1
    const/4 v7, 0
    if-eqz v3, :L3
    const/4 v8, 1
    goto :L4
  :L3
    const/4 v8, 0
  :L4
  .line 231
    const/16 v9, 8
    if-eqz v3, :L7
    if-eqz v8, :L5
    const/4 v10, 0
    goto :L6
  :L5
    const/16 v10, 8
  :L6
    invoke-virtual { v3, v10 }, Landroid/widget/TextView;->setVisibility(I)V
  :L7
  .line 232
    if-eqz v4, :L9
    if-eqz v8, :L8
    const/4 v9, 0
  :L8
    invoke-virtual { v4, v9 }, Landroid/view/View;->setVisibility(I)V
  :L9
  .line 233
    const v9, 2131362563
    invoke-virtual { p0, v9 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v9
  .line 234
    instance-of v10, v9, Landroid/widget/TextView;
    if-eqz v10, :L10
    check-cast v9, Landroid/widget/TextView;
    goto :L11
  :L10
    move-object v9, v5
  :L11
  .line 235
    const v10, 2131362564
    invoke-virtual { p0, v10 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p0
  .line 236
    invoke-virtual { v0 }, Landroidx/cardview/widget/CardView;->getResources()Landroid/content/res/Resources;
    move-result-object v10
    invoke-virtual { v10 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v10
    iget v10, v10, Landroid/util/DisplayMetrics;->density:F
  .line 237
    const/high16 v11, 0x41200000
    mul-float v10, v10, v11
    float-to-int v11, v10
  .line 238
    invoke-static { v1, v11 }, Lcom/innioasis/ipp/Photos;->shapeEntry(Landroid/widget/TextView;I)V
  .line 239
    invoke-static { v2, v11 }, Lcom/innioasis/ipp/Photos;->shapeEntry(Landroid/widget/TextView;I)V
  .line 240
    invoke-static { v1 }, Lcom/innioasis/ipp/Photos;->entryWidth(Landroid/widget/TextView;)I
    move-result v12
    invoke-static { v2 }, Lcom/innioasis/ipp/Photos;->entryWidth(Landroid/widget/TextView;)I
    move-result v13
    invoke-static { v12, v13 }, Ljava/lang/Math;->max(II)I
    move-result v12
  .line 241
    if-eqz v8, :L12
  .line 242
    invoke-static { v3, v11 }, Lcom/innioasis/ipp/Photos;->shapeEntry(Landroid/widget/TextView;I)V
  .line 243
    invoke-static { v3 }, Lcom/innioasis/ipp/Photos;->entryWidth(Landroid/widget/TextView;)I
    move-result v13
    invoke-static { v12, v13 }, Ljava/lang/Math;->max(II)I
    move-result v12
  .line 244
    invoke-virtual { v3, v12 }, Landroid/widget/TextView;->setMinWidth(I)V
  :L12
  .line 246
    if-eqz v9, :L13
  .line 247
    invoke-static { v9, v11 }, Lcom/innioasis/ipp/Photos;->shapeEntry(Landroid/widget/TextView;I)V
  .line 248
    invoke-static { v9 }, Lcom/innioasis/ipp/Photos;->entryWidth(Landroid/widget/TextView;)I
    move-result v11
    invoke-static { v12, v11 }, Ljava/lang/Math;->max(II)I
    move-result v12
  .line 249
    invoke-virtual { v9, v12 }, Landroid/widget/TextView;->setMinWidth(I)V
  .line 250
    if-eqz v8, :L13
    invoke-virtual { v3, v12 }, Landroid/widget/TextView;->setMinWidth(I)V
  :L13
  .line 252
    invoke-virtual { v1, v12 }, Landroid/widget/TextView;->setMinWidth(I)V
  .line 253
    invoke-virtual { v2, v12 }, Landroid/widget/TextView;->setMinWidth(I)V
  .line 255
    invoke-virtual { v1 }, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;
    move-result-object v2
  .line 256
    instance-of v3, v2, Landroid/view/ViewGroup;
    if-eqz v3, :L17
  .line 257
    check-cast v2, Landroid/view/ViewGroup;
  .line 258
    invoke-virtual { v0 }, Landroidx/cardview/widget/CardView;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-static { v3 }, Lcom/innioasis/ipp/Photos;->ruleColor(Landroid/content/Context;)I
    move-result v3
  .line 259
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { v8 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
  .line 260
    invoke-static { }, Lcom/innioasis/ipp/Photos;->barColor()I
    move-result v9
    invoke-virtual { v8, v9 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 261
    invoke-virtual { v8, v10 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
  .line 262
    const/4 v9, 2
    invoke-virtual { v8, v9, v3 }, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V
  .line 263
    new-instance v11, Lcom/innioasis/ipp/Slide$Popup$Bg;
    invoke-direct { v11, v8 }, Lcom/innioasis/ipp/Slide$Popup$Bg;-><init>(Landroid/graphics/drawable/Drawable;)V
  .line 264
    new-instance v8, Lcom/innioasis/ipp/Slide$Popup;
    invoke-direct { v8, v2 }, Lcom/innioasis/ipp/Slide$Popup;-><init>(Landroid/view/ViewGroup;)V
    iput-object v8, v11, Lcom/innioasis/ipp/Slide$Popup$Bg;->slide:Lcom/innioasis/ipp/Slide$Popup;
  .line 265
    invoke-virtual { v2, v11 }, Landroid/view/ViewGroup;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 266
    const v8, 1050253722
    mul-float v8, v8, v10
    float-to-double v11, v8
    invoke-static { v11, v12 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v11
    double-to-int v8, v11
    add-int/2addr v8, v9
  .line 267
    invoke-virtual { v2, v8, v8, v8, v8 }, Landroid/view/ViewGroup;->setPadding(IIII)V
  .line 268
    invoke-virtual { v2, v1 }, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I
    move-result v1
    add-int/2addr v1, v6
  .line 269
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v6
    if-ge v1, v6, :L14
    invoke-virtual { v2, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v5
  :L14
  .line 270
    if-eqz v5, :L15
    instance-of v1, v5, Landroid/widget/TextView;
    if-nez v1, :L15
    invoke-static { v5, v3 }, Lcom/innioasis/ipp/Photos;->hairline(Landroid/view/View;I)V
  :L15
  .line 271
    if-eqz v4, :L16
    invoke-static { v4, v3 }, Lcom/innioasis/ipp/Photos;->hairline(Landroid/view/View;I)V
  :L16
  .line 272
    if-eqz p0, :L17
    invoke-static { p0, v3 }, Lcom/innioasis/ipp/Photos;->hairline(Landroid/view/View;I)V
  :L17
  .line 274
    invoke-virtual { v0, v7 }, Landroidx/cardview/widget/CardView;->setCardBackgroundColor(I)V
  .line 275
    const/4 p0, 0
    invoke-virtual { v0, p0 }, Landroidx/cardview/widget/CardView;->setCardElevation(F)V
  .line 276
    invoke-virtual { v0, p0 }, Landroidx/cardview/widget/CardView;->setMaxCardElevation(F)V
  .line 277
    invoke-virtual { v0, v7 }, Landroidx/cardview/widget/CardView;->setUseCompatPadding(Z)V
  .line 278
    invoke-virtual { v0, v7 }, Landroidx/cardview/widget/CardView;->setPreventCornerOverlap(Z)V
  .line 279
    invoke-virtual { v0, v10 }, Landroidx/cardview/widget/CardView;->setRadius(F)V
  .line 280
    return-void
  :L18
  .line 223
    return-void
.end method

.method private static textOf(Ljava/lang/Object;)Ljava/lang/String;
  .registers 2
  .line 537
    instance-of v0, p0, Lcom/innioasis/y1/utils/PhotosDialog$SubItem;
    if-eqz v0, :L0
    check-cast p0, Lcom/innioasis/y1/utils/PhotosDialog$SubItem;
    invoke-virtual { p0 }, Lcom/innioasis/y1/utils/PhotosDialog$SubItem;->getText()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
  .line 538
    instance-of v0, p0, Lcom/innioasis/y1/view/ThemeOptionsDialog$SubItem;
    if-eqz v0, :L1
    check-cast p0, Lcom/innioasis/y1/view/ThemeOptionsDialog$SubItem;
    invoke-virtual { p0 }, Lcom/innioasis/y1/view/ThemeOptionsDialog$SubItem;->getText()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
  .line 539
    const/4 p0, 0
    return-object p0
.end method

.method public static unmark(Landroid/app/Activity;Ljava/lang/Object;Ljava/util/List;)V
  .registers 6
  .line 632
    invoke-interface { p2 }, Ljava/util/List;->toArray()[Ljava/lang/Object;
    move-result-object v0
  .line 633
    invoke-interface { p2 }, Ljava/util/List;->clear()V
  .line 634
    const/4 p2, 0
  :L0
    array-length v1, v0
    if-ge p2, v1, :L2
  .line 635
    aget-object v1, v0, p2
    instance-of v2, v1, Ljava/lang/Integer;
    if-eqz v2, :L1
    check-cast v1, Ljava/lang/Integer;
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    invoke-static { p0, p1, v1 }, Lcom/innioasis/ipp/Photos;->mark(Landroid/app/Activity;Ljava/lang/Object;I)V
  :L1
  .line 634
    add-int/lit8 p2, p2, 1
    goto :L0
  :L2
  .line 637
    return-void
.end method

.method public static wallpaperPopup(Landroidx/cardview/widget/CardView;Landroid/widget/TextView;Landroid/widget/TextView;I)V
  .catchall { :L2 .. :L14 } :L15
  .registers 8
  .line 369
    if-eqz p1, :L17
    if-nez p2, :L0
    goto/16 :L17
  :L0
  .line 371
    const/4 v0, 0
    const/4 v1, 1
    if-nez p3, :L1
    const/4 v2, 1
    goto :L2
  :L1
    const/4 v2, 0
  :L2
    invoke-static { p1, v2 }, Lcom/innioasis/ipp/Photos;->popupEntry(Landroid/widget/TextView;Z)V
  .line 372
    if-ne p3, v1, :L3
    const/4 v2, 1
    goto :L4
  :L3
    const/4 v2, 0
  :L4
    invoke-static { p2, v2 }, Lcom/innioasis/ipp/Photos;->popupEntry(Landroid/widget/TextView;Z)V
  .line 373
    const/4 p2, 0
    if-nez p0, :L5
    move-object v2, p2
    goto :L6
  :L5
    const v2, 2131362561
    invoke-virtual { p0, v2 }, Landroidx/cardview/widget/CardView;->findViewById(I)Landroid/view/View;
    move-result-object v2
  :L6
  .line 374
    instance-of v3, v2, Landroid/widget/TextView;
    if-eqz v3, :L9
    invoke-virtual { v2 }, Landroid/view/View;->getVisibility()I
    move-result v3
    if-nez v3, :L9
  .line 375
    check-cast v2, Landroid/widget/TextView;
    const/4 v3, 2
    if-ne p3, v3, :L7
    const/4 v3, 1
    goto :L8
  :L7
    const/4 v3, 0
  :L8
    invoke-static { v2, v3 }, Lcom/innioasis/ipp/Photos;->popupEntry(Landroid/widget/TextView;Z)V
  :L9
  .line 377
    if-nez p0, :L10
    goto :L11
  :L10
    const p2, 2131362563
    invoke-virtual { p0, p2 }, Landroidx/cardview/widget/CardView;->findViewById(I)Landroid/view/View;
    move-result-object p2
  :L11
  .line 378
    instance-of v2, p2, Landroid/widget/TextView;
    if-eqz v2, :L13
    check-cast p2, Landroid/widget/TextView;
    invoke-static { p0 }, Lcom/innioasis/ipp/Photos;->saverPos(Landroidx/cardview/widget/CardView;)I
    move-result p0
    if-ne p3, p0, :L12
    const/4 v0, 1
  :L12
    invoke-static { p2, v0 }, Lcom/innioasis/ipp/Photos;->popupEntry(Landroid/widget/TextView;Z)V
  :L13
  .line 380
    invoke-virtual { p1 }, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;
    move-result-object p0
  .line 381
    invoke-static { }, Lcom/innioasis/ipp/Slide;->on()Z
    move-result p1
    if-eqz p1, :L14
    instance-of p1, p0, Landroid/view/View;
    if-eqz p1, :L14
    move-object p1, p0
    check-cast p1, Landroid/view/View;
  .line 382
    invoke-virtual { p1 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    instance-of p1, p1, Lcom/innioasis/ipp/Slide$Popup$Bg;
    if-eqz p1, :L14
  .line 383
    check-cast p0, Landroid/view/View;
    invoke-virtual { p0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p0
    check-cast p0, Lcom/innioasis/ipp/Slide$Popup$Bg;
    iget-object p0, p0, Lcom/innioasis/ipp/Slide$Popup$Bg;->slide:Lcom/innioasis/ipp/Slide$Popup;
  .line 384
    if-eqz p0, :L14
    invoke-virtual { p0, p3 }, Lcom/innioasis/ipp/Slide$Popup;->to(I)V
  :L14
  .line 387
    goto :L16
  :L15
  .line 386
    move-exception p0
  :L16
  .line 388
    return-void
  :L17
  .line 369
    return-void
.end method

.method public static wallpaperSet(Landroid/content/Context;)V
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  .line 332
    const v0, 2131821179
    const/4 v1, 0
  :L0
    invoke-static { p0, v0, v1 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/widget/Toast;->show()V
  :L1
  .line 334
    goto :L3
  :L2
  .line 333
    move-exception p0
  :L3
  .line 335
    return-void
.end method
