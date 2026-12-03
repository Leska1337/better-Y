.class final Lcom/innioasis/ipp/PlGrid$Mover;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.implements Lcom/innioasis/ipp/Loop$Bumper;
.source "PlGrid.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/innioasis/ipp/PlGrid;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Mover"
.end annotation

.field private final static FADE_MS:J = 45L

.field private final static OMEGA:F = 30.0F

.field private final static PHOTO_RING:F = 4.0F

.field private final draw:Landroid/graphics/RectF;

.field private drawn:J

.field private edge:F

.field private edgePos:I

.field private fa:F

.field private final fade:Landroid/graphics/Paint;

.field private focus:I

.field private h:F

.field private has:Z

.field private inner:F

.field private l:F

.field private last:J

.field private leg:Z

.field private legAt:J

.field private legDown:Z

.field private list:Ljava/lang/ref/WeakReference;

.field private lv:F

.field private lx:F

.field private ly:F

.field private off:I

.field private pIn:F

.field private pRad:F

.field private final paint:Landroid/graphics/Paint;

.field private pc:I

.field private pe:F

.field private pendAt:J

.field private ph:F

.field private final photos:Z

.field private pic:Landroid/graphics/Bitmap;

.field private pitch:I

.field private placed:Z

.field private pr:F

.field private pw:F

.field private radius:F

.field private rim:F

.field private final ring:Landroid/graphics/Path;

.field private seenWraps:I

.field private span:I

.field private sy:F

.field private t:F

.field private tx:F

.field private txPos:I

.field private w:F

.field private was:Z

.field private watched:Ljava/lang/ref/WeakReference;

.method constructor <init>(Z)V
  .registers 4
  .line 444
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V
  .line 374
    new-instance v0, Ljava/lang/ref/WeakReference;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->list:Ljava/lang/ref/WeakReference;
  .line 395
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->paint:Landroid/graphics/Paint;
  .line 397
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->draw:Landroid/graphics/RectF;
  .line 398
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->ring:Landroid/graphics/Path;
  .line 407
    iput v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->span:I
  .line 409
    const/high16 v0, 0x3F800000
    iput v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->fa:F
  .line 415
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->fade:Landroid/graphics/Paint;
  .line 506
    sget v0, Lcom/innioasis/ipp/Loop;->wraps:I
    iput v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->seenWraps:I
  .line 445
    iput-boolean p1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->photos:Z
  .line 446
    return-void
.end method

.method static synthetic access$300(Lcom/innioasis/ipp/PlGrid$Mover;)Z
  .registers 1
  .line 369
    iget-boolean p0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->has:Z
    return p0
.end method

.method static synthetic access$400(Lcom/innioasis/ipp/PlGrid$Mover;)Z
  .registers 1
  .line 369
    iget-boolean p0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->leg:Z
    return p0
.end method

.method static synthetic access$500(Lcom/innioasis/ipp/PlGrid$Mover;)J
  .registers 3
  .line 369
    iget-wide v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->legAt:J
    return-wide v0
.end method

.method static synthetic access$600(Lcom/innioasis/ipp/PlGrid$Mover;)I
  .registers 1
  .line 369
    iget p0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->span:I
    return p0
.end method

.method static synthetic access$700(Lcom/innioasis/ipp/PlGrid$Mover;)I
  .registers 1
  .line 369
    iget p0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->txPos:I
    return p0
.end method

.method static synthetic access$800(Lcom/innioasis/ipp/PlGrid$Mover;)J
  .registers 3
  .line 369
    iget-wide v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pendAt:J
    return-wide v0
.end method

.method static synthetic access$802(Lcom/innioasis/ipp/PlGrid$Mover;J)J
  .registers 3
  .line 369
    iput-wide p1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pendAt:J
    return-wide p1
.end method

.method private static box(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;IZ)[F
  .registers 6
  .line 577
    if-eqz p3, :L0
    invoke-virtual { p0 }, Landroid/view/View;->getPaddingLeft()I
    move-result v0
    int-to-float v0, v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    const/4 v1, 0
    if-eqz p3, :L2
    invoke-virtual { p0 }, Landroid/view/View;->getPaddingTop()I
    move-result p3
    goto :L3
  :L2
    const/4 p3, 0
  :L3
    add-int/2addr p3, p2
    int-to-float p2, p3
  .line 578
    nop
  :L4
    if-eqz p0, :L6
    if-eq p0, p1, :L6
  .line 579
    invoke-virtual { p0 }, Landroid/view/View;->getLeft()I
    move-result p3
    int-to-float p3, p3
    add-float/2addr v0, p3
  .line 580
    invoke-virtual { p0 }, Landroid/view/View;->getTop()I
    move-result p3
    int-to-float p3, p3
    add-float/2addr p2, p3
  .line 581
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p3
    instance-of p3, p3, Landroid/view/View;
    if-nez p3, :L5
    goto :L6
  :L5
  .line 578
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p0
    check-cast p0, Landroid/view/View;
    goto :L4
  :L6
  .line 583
    const/4 p0, 2
    new-array p0, p0, [F
    aput v0, p0, v1
    const/4 p1, 1
    aput p2, p0, p1
    return-object p0
.end method

.method private edgeBox(Landroidx/recyclerview/widget/RecyclerView;II)[F
  .registers 7
  .line 511
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->span:I
    const/4 v1, 1
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 512
    div-int/2addr p2, v0
    mul-int p2, p2, v0
  .line 513
    iget-boolean v2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->legDown:Z
    if-eqz v2, :L0
    goto :L1
  :L0
    sub-int/2addr p3, v1
    add-int/2addr p2, v0
    sub-int/2addr p2, v1
    invoke-static { p3, p2 }, Ljava/lang/Math;->min(II)I
    move-result p2
  :L1
    iput p2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->edgePos:I
  .line 514
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object p2
    if-nez p2, :L2
    const/4 p2, 0
    goto :L3
  :L2
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object p2
    iget p3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->edgePos:I
    invoke-virtual { p2, p3 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;
    move-result-object p2
  :L3
  .line 515
    if-eqz p2, :L4
    invoke-direct { p0, p2, p1 }, Lcom/innioasis/ipp/PlGrid$Mover;->shape(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;)[F
    move-result-object p1
    goto :L5
  :L4
    iget p2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->edgePos:I
    invoke-direct { p0, p1, p2 }, Lcom/innioasis/ipp/PlGrid$Mover;->project(Landroidx/recyclerview/widget/RecyclerView;I)[F
    move-result-object p1
  :L5
    return-object p1
.end method

.method private frame(Landroid/graphics/Canvas;FFI)V
  .registers 13
  .line 538
    iget-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pic:Landroid/graphics/Bitmap;
    if-eqz v0, :L0
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pw:F
    iget v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->w:F
    cmpl-float v0, v0, v1
    if-nez v0, :L0
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->ph:F
    iget v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->h:F
    cmpl-float v0, v0, v1
    if-nez v0, :L0
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pe:F
    iget v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->edge:F
    cmpl-float v0, v0, v1
    if-nez v0, :L0
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pr:F
    iget v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->rim:F
    cmpl-float v0, v0, v1
    if-nez v0, :L0
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pc:I
    if-ne v0, p4, :L0
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pRad:F
    iget v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->radius:F
    cmpl-float v0, v0, v1
    if-nez v0, :L0
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pIn:F
    iget v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->inner:F
    cmpl-float v0, v0, v1
    if-eqz v0, :L6
  :L0
  .line 540
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->w:F
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v0
    double-to-int v0, v0
    iget v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->h:F
    float-to-double v1, v1
    invoke-static { v1, v2 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v1
    double-to-int v1, v1
  .line 541
    if-lez v0, :L9
    if-gtz v1, :L1
    goto/16 :L9
  :L1
  .line 542
    iget-object v2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pic:Landroid/graphics/Bitmap;
    if-eqz v2, :L3
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v2
    if-ne v2, v0, :L3
    iget-object v2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pic:Landroid/graphics/Bitmap;
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v2
    if-eq v2, v1, :L2
    goto :L3
  :L2
  .line 545
    iget-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pic:Landroid/graphics/Bitmap;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/graphics/Bitmap;->eraseColor(I)V
    goto :L4
  :L3
  .line 543
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v0, v1, v2 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pic:Landroid/graphics/Bitmap;
  :L4
  .line 547
    new-instance v0, Landroid/graphics/Canvas;
    iget-object v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pic:Landroid/graphics/Bitmap;
    invoke-direct { v0, v1 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 548
    iget-object v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->draw:Landroid/graphics/RectF;
    iget v2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->w:F
    iget v3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->h:F
    const/4 v7, 0
    invoke-virtual { v1, v7, v7, v2, v3 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 549
    iget v3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->edge:F
    iget v4, p0, Lcom/innioasis/ipp/PlGrid$Mover;->radius:F
    iget v5, p0, Lcom/innioasis/ipp/PlGrid$Mover;->inner:F
    move-object v1, p0
    move-object v2, v0
    move v6, p4
    invoke-direct/range { v1 .. v6 }, Lcom/innioasis/ipp/PlGrid$Mover;->ring(Landroid/graphics/Canvas;FFFI)V
  .line 550
    iget v3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->rim:F
    cmpl-float v1, v3, v7
    if-lez v1, :L5
    iget v4, p0, Lcom/innioasis/ipp/PlGrid$Mover;->inner:F
    sub-float v1, v4, v3
    invoke-static { v7, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v5
    invoke-static { p4 }, Lcom/innioasis/ipp/PlGrid;->access$900(I)I
    move-result v6
    move-object v1, p0
    move-object v2, v0
    invoke-direct/range { v1 .. v6 }, Lcom/innioasis/ipp/PlGrid$Mover;->ring(Landroid/graphics/Canvas;FFFI)V
  :L5
  .line 551
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->w:F
    iput v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pw:F
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->h:F
    iput v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->ph:F
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->edge:F
    iput v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pe:F
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->rim:F
    iput v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pr:F
    iput p4, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pc:I
    iget p4, p0, Lcom/innioasis/ipp/PlGrid$Mover;->radius:F
    iput p4, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pRad:F
    iget p4, p0, Lcom/innioasis/ipp/PlGrid$Mover;->inner:F
    iput p4, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pIn:F
  :L6
  .line 553
    iget-object p4, p0, Lcom/innioasis/ipp/PlGrid$Mover;->fade:Landroid/graphics/Paint;
    const/high16 v0, 0x437F0000
    iget v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->fa:F
    mul-float v1, v1, v0
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v0
    invoke-virtual { p4, v0 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 554
    iget-object p4, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pic:Landroid/graphics/Bitmap;
    invoke-static { p2 }, Ljava/lang/Math;->round(F)I
    move-result p2
    int-to-float p2, p2
    invoke-static { p3 }, Ljava/lang/Math;->round(F)I
    move-result p3
    int-to-float p3, p3
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->fa:F
    const/high16 v1, 0x3F800000
    cmpg-float v0, v0, v1
    if-gez v0, :L7
    iget-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->fade:Landroid/graphics/Paint;
    goto :L8
  :L7
    const/4 v0, 0
  :L8
    invoke-virtual { p1, p4, p2, p3, v0 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  .line 555
    return-void
  :L9
  .line 541
    return-void
.end method

.method private glide(FFF)F
  .registers 8
  .line 588
    sub-float/2addr p1, p2
  .line 589
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->lv:F
    const/high16 v1, 0x41F00000
    mul-float v2, p1, v1
    add-float/2addr v0, v2
  .line 590
    const/high16 v2, 0xC1F00000
    mul-float v2, v2, p3
    float-to-double v2, v2
    invoke-static { v2, v3 }, Ljava/lang/Math;->exp(D)D
    move-result-wide v2
    double-to-float v2, v2
  .line 591
    mul-float v3, v0, p3
    add-float/2addr p1, v3
    mul-float p1, p1, v2
  .line 592
    iget v3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->lv:F
    mul-float v0, v0, v1
    mul-float v0, v0, p3
    sub-float/2addr v3, v0
    mul-float v3, v3, v2
    iput v3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->lv:F
  .line 593
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p3
    const/high16 v0, 0x3F000000
    cmpg-float p3, p3, v0
    if-gez p3, :L0
    iget p3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->lv:F
    invoke-static { p3 }, Ljava/lang/Math;->abs(F)F
    move-result p3
    const/high16 v0, 0x41700000
    cmpg-float p3, p3, v0
    if-gez p3, :L0
  .line 594
    const/4 p1, 0
    iput p1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->lv:F
  .line 595
    return p2
  :L0
  .line 597
    add-float/2addr p2, p1
    return p2
.end method

.method private measure(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 7
  .line 423
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v0
  .line 424
    instance-of v1, v0, Landroidx/recyclerview/widget/GridLayoutManager;
    if-eqz v1, :L0
    move-object v1, v0
    check-cast v1, Landroidx/recyclerview/widget/GridLayoutManager;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/GridLayoutManager;->getSpanCount()I
    move-result v1
    goto :L1
  :L0
    const/4 v1, 1
  :L1
    iput v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->span:I
  .line 425
    const/4 v1, 0
  :L2
    if-eqz v0, :L4
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I
    move-result v2
    if-ge v1, v2, :L4
  .line 426
    invoke-virtual { p1, v1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 427
    invoke-virtual { p1, v2 }, Landroidx/recyclerview/widget/RecyclerView;->getChildLayoutPosition(Landroid/view/View;)I
    move-result v3
  .line 428
    const/4 v4, -1
    if-ne v3, v4, :L3
  .line 425
    add-int/lit8 v1, v1, 1
    goto :L2
  :L3
  .line 429
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 430
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I
    move-result v1
    iget v4, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    add-int/2addr v1, v4
    iget v4, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v1, v4
    iput v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pitch:I
  .line 431
    iget v4, p0, Lcom/innioasis/ipp/PlGrid$Mover;->span:I
    div-int/2addr v3, v4
    mul-int v3, v3, v1
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getDecoratedTop(Landroid/view/View;)I
    move-result v0
    iget p1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    sub-int/2addr v0, p1
    sub-int/2addr v3, v0
    iput v3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->off:I
  .line 432
    return-void
  :L4
  .line 434
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollOffset()I
    move-result p1
    iput p1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->off:I
  .line 435
    return-void
.end method

.method private project(Landroidx/recyclerview/widget/RecyclerView;I)[F
  .registers 8
  .line 519
    const/4 v0, 0
  :L0
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L4
  .line 520
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 521
    invoke-virtual { p1, v1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildLayoutPosition(Landroid/view/View;)I
    move-result v2
  .line 522
    const/4 v3, -1
    if-eq v2, v3, :L3
    iget v3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->span:I
    rem-int v4, v2, v3
    rem-int v3, p2, v3
    if-eq v4, v3, :L1
    goto :L3
  :L1
  .line 523
    invoke-direct { p0, v1, p1 }, Lcom/innioasis/ipp/PlGrid$Mover;->shape(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;)[F
    move-result-object v1
  .line 524
    if-nez v1, :L2
    goto :L3
  :L2
  .line 525
    const/4 p1, 1
    aget v0, v1, p1
    iget v3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->span:I
    div-int/2addr p2, v3
    div-int/2addr v2, v3
    sub-int/2addr p2, v2
    iget v2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->pitch:I
    mul-int p2, p2, v2
    int-to-float p2, p2
    add-float/2addr v0, p2
    aput v0, v1, p1
  .line 526
    return-object v1
  :L3
  .line 519
    add-int/lit8 v0, v0, 1
    goto :L0
  :L4
  .line 528
    const/4 p1, 0
    return-object p1
.end method

.method private rested(Z)Z
  .registers 3
  .line 561
    iget-boolean v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->was:Z
    if-eqz v0, :L0
    if-nez p1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 562
    iput-boolean p1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->was:Z
  .line 563
    return v0
.end method

.method private ring(Landroid/graphics/Canvas;FFFI)V
  .registers 9
  .line 602
    iget-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->ring:Landroid/graphics/Path;
    invoke-virtual { v0 }, Landroid/graphics/Path;->reset()V
  .line 603
    iget-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->ring:Landroid/graphics/Path;
    sget-object v1, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;
    invoke-virtual { v0, v1 }, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V
  .line 604
    iget-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->ring:Landroid/graphics/Path;
    iget-object v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->draw:Landroid/graphics/RectF;
    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;
    invoke-virtual { v0, v1, p3, p3, v2 }, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V
  .line 605
    iget-object p3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->draw:Landroid/graphics/RectF;
    invoke-virtual { p3, p2, p2 }, Landroid/graphics/RectF;->inset(FF)V
  .line 606
    iget-object p2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->ring:Landroid/graphics/Path;
    iget-object p3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->draw:Landroid/graphics/RectF;
    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;
    invoke-virtual { p2, p3, p4, p4, v0 }, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V
  .line 607
    iget-object p2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->paint:Landroid/graphics/Paint;
    invoke-virtual { p2, p5 }, Landroid/graphics/Paint;->setColor(I)V
  .line 608
    iget-object p2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->ring:Landroid/graphics/Path;
    iget-object p3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, p2, p3 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  .line 609
    return-void
.end method

.method private shape(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;)[F
  .registers 11
  .line 469
    const v0, 2131362091
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 470
    const v1, 2131361934
    invoke-virtual { p1, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
  .line 471
    const v2, 2131362087
    invoke-virtual { p1, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
  .line 472
    instance-of v3, v1, Landroidx/cardview/widget/CardView;
    const/4 v4, 0
    if-eqz v3, :L5
    if-nez v2, :L0
    goto/16 :L5
  :L0
  .line 473
    iget-boolean v3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->photos:Z
    const/4 v5, 1
    const/4 v6, 0
    const/4 v7, 0
    if-eqz v3, :L1
  .line 474
    invoke-virtual { p1 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    iget p1, p1, Landroid/util/DisplayMetrics;->density:F
    const/high16 v0, 0x40800000
    mul-float p1, p1, v0
  .line 475
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->off:I
    invoke-static { v2, p2, v0, v7 }, Lcom/innioasis/ipp/PlGrid$Mover;->box(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;IZ)[F
    move-result-object p2
  .line 476
    invoke-virtual { v2 }, Landroid/view/View;->getWidth()I
    move-result v0
    int-to-float v0, v0
    const/high16 v3, 0x40000000
    mul-float v3, v3, p1
    add-float/2addr v0, v3
    iput v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->w:F
  .line 477
    invoke-virtual { v2 }, Landroid/view/View;->getHeight()I
    move-result v0
    int-to-float v0, v0
    add-float/2addr v0, v3
    iput v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->h:F
  .line 478
    iput p1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->edge:F
  .line 479
    iput v6, p0, Lcom/innioasis/ipp/PlGrid$Mover;->rim:F
  .line 480
    check-cast v1, Landroidx/cardview/widget/CardView;
    invoke-virtual { v1 }, Landroidx/cardview/widget/CardView;->getRadius()F
    move-result v0
    iput v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->radius:F
  .line 481
    iput v6, p0, Lcom/innioasis/ipp/PlGrid$Mover;->inner:F
  .line 482
    const/4 v0, 2
    new-array v0, v0, [F
    aget v1, p2, v7
    sub-float/2addr v1, p1
    aput v1, v0, v7
    aget p2, p2, v5
    sub-float/2addr p2, p1
    aput p2, v0, v5
    return-object v0
  :L1
  .line 484
    instance-of p1, v0, Landroidx/cardview/widget/CardView;
    if-nez p1, :L2
    return-object v4
  :L2
  .line 487
    iget p1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->off:I
    invoke-static { v0, p2, p1, v5 }, Lcom/innioasis/ipp/PlGrid$Mover;->box(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;IZ)[F
    move-result-object p1
  .line 488
    iget v3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->off:I
    invoke-static { v1, p2, v3, v5 }, Lcom/innioasis/ipp/PlGrid$Mover;->box(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;IZ)[F
    move-result-object v3
    iget v4, p0, Lcom/innioasis/ipp/PlGrid$Mover;->off:I
    invoke-static { v2, p2, v4, v7 }, Lcom/innioasis/ipp/PlGrid$Mover;->box(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;IZ)[F
    move-result-object p2
  .line 489
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v2
    invoke-virtual { v0 }, Landroid/view/View;->getPaddingLeft()I
    move-result v4
    sub-int/2addr v2, v4
    invoke-virtual { v0 }, Landroid/view/View;->getPaddingRight()I
    move-result v4
    sub-int/2addr v2, v4
    int-to-float v2, v2
    iput v2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->w:F
  .line 490
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v2
    invoke-virtual { v0 }, Landroid/view/View;->getPaddingTop()I
    move-result v4
    sub-int/2addr v2, v4
    invoke-virtual { v0 }, Landroid/view/View;->getPaddingBottom()I
    move-result v4
    sub-int/2addr v2, v4
    int-to-float v2, v2
    iput v2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->h:F
  .line 491
    aget v2, v3, v7
    aget v4, p1, v7
    sub-float/2addr v2, v4
    const/high16 v4, 0x3F800000
    invoke-static { v4, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    iput v2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->edge:F
  .line 493
    const v2, 2131362561
    invoke-virtual { v1, v2 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v2
    if-nez v2, :L3
    goto :L4
  :L3
    aget p2, p2, v7
    aget v2, v3, v7
    sub-float/2addr p2, v2
    invoke-static { v6, p2 }, Ljava/lang/Math;->max(FF)F
    move-result v6
  :L4
    iput v6, p0, Lcom/innioasis/ipp/PlGrid$Mover;->rim:F
  .line 494
    check-cast v0, Landroidx/cardview/widget/CardView;
    invoke-virtual { v0 }, Landroidx/cardview/widget/CardView;->getRadius()F
    move-result p2
    iput p2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->radius:F
  .line 495
    check-cast v1, Landroidx/cardview/widget/CardView;
    invoke-virtual { v1 }, Landroidx/cardview/widget/CardView;->getRadius()F
    move-result p2
    iput p2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->inner:F
  .line 496
    return-object p1
  :L5
  .line 472
    return-object v4
.end method

.method private watch(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .registers 3
  .line 450
    iget-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->watched:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 451
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->watched:Ljava/lang/ref/WeakReference;
  .line 452
    new-instance v0, Lcom/innioasis/ipp/PlGrid$Snap;
    invoke-direct { v0, p0 }, Lcom/innioasis/ipp/PlGrid$Snap;-><init>(Lcom/innioasis/ipp/PlGrid$Mover;)V
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->registerAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V
  .line 453
    return-void
.end method

.method along(I)Z
  .registers 4
  .line 568
    iget-boolean v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->has:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->leg:Z
    if-nez v0, :L0
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->span:I
    if-lez v0, :L0
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->l:F
    iget v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->tx:F
    sub-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    const/high16 v1, 0x3F800000
    cmpl-float v0, v0, v1
    if-ltz v0, :L0
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->span:I
    div-int/2addr p1, v0
    iget v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->txPos:I
    div-int/2addr v1, v0
    if-eq p1, v1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public at()I
  .registers 2
  .line 385
    iget-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->list:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;
  .line 386
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    invoke-static { v0 }, Lcom/innioasis/ipp/PlGrid;->cursorAt(Landroidx/recyclerview/widget/RecyclerView;)I
    move-result v0
  :L1
    return v0
.end method

.method public bump(I)V
  .registers 5
  .line 378
    iget-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->list:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;
  .line 379
    if-eqz v0, :L1
    iget-boolean v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->has:Z
    if-eqz v1, :L1
    iget-boolean v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->leg:Z
    if-nez v1, :L1
    invoke-static { }, Lcom/innioasis/ipp/Anim;->on()Z
    move-result v1
    if-nez v1, :L0
    goto :L1
  :L0
  .line 380
    iget v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->lv:F
    int-to-float p1, p1
    const/high16 v2, 0x43700000
    mul-float p1, p1, v2
    add-float/2addr v1, p1
    iput v1, p0, Lcom/innioasis/ipp/PlGrid$Mover;->lv:F
  .line 381
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->postInvalidateOnAnimation()V
  .line 382
    return-void
  :L1
  .line 379
    return-void
.end method

.method public count()I
  .registers 2
  .line 390
    iget-object v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->list:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;
  .line 391
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v0
  :L1
  .line 392
    if-nez v0, :L2
    const/4 v0, 0
    goto :L3
  :L2
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v0
  :L3
    return v0
.end method

.method public onDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .catchall { :L0 .. :L42 } :L43
  .registers 22
  .line 614
    move-object/from16 v1, p0
    move-object/from16 v0, p2
  :L0
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    iput-wide v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->drawn:J
  .line 615
    invoke-virtual/range { p2 .. p2 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object v2
  .line 616
    invoke-virtual/range { p2 .. p2 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v3
  .line 617
    const/high16 v4, 0x3F800000
    const/4 v5, 0
    if-eqz v3, :L40
    invoke-static { v2 }, Lcom/innioasis/ipp/PlGrid;->access$1000(Landroid/content/Context;)Z
    move-result v2
    if-nez v2, :L40
    instance-of v2, v3, Lcom/innioasis/music/adapter/rv/RVBaseAdapter;
    if-eqz v2, :L1
    invoke-static { }, Lcom/innioasis/ipp/PlGrid;->access$1100()Z
    move-result v2
    if-eqz v2, :L1
    goto/16 :L40
  :L1
  .line 624
    invoke-static/range { p2 .. p2 }, Lcom/innioasis/ipp/Theme;->tilesAhead(Landroidx/recyclerview/widget/RecyclerView;)V
  .line 625
    invoke-direct { v1, v0 }, Lcom/innioasis/ipp/PlGrid$Mover;->measure(Landroidx/recyclerview/widget/RecyclerView;)V
  .line 626
    invoke-static/range { p2 .. p2 }, Lcom/innioasis/ipp/PlGrid;->cursorAt(Landroidx/recyclerview/widget/RecyclerView;)I
    move-result v2
  .line 627
    iget-boolean v6, v1, Lcom/innioasis/ipp/PlGrid$Mover;->photos:Z
    if-eqz v6, :L2
    invoke-direct { v1, v3 }, Lcom/innioasis/ipp/PlGrid$Mover;->watch(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  :L2
  .line 629
    iget-boolean v6, v1, Lcom/innioasis/ipp/PlGrid$Mover;->photos:Z
    if-eqz v6, :L3
    invoke-static { }, Lcom/innioasis/ipp/Anim;->on()Z
    move-result v6
    if-nez v6, :L3
    invoke-virtual/range { p0 .. p0 }, Lcom/innioasis/ipp/PlGrid$Mover;->snap()V
  :L3
  .line 630
    invoke-virtual/range { p2 .. p2 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v6
    const/4 v7, 0
    if-nez v6, :L4
    move-object v6, v7
    goto :L5
  :L4
  .line 631
    invoke-virtual/range { p2 .. p2 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v6
    invoke-virtual { v6, v2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;
    move-result-object v6
  :L5
  .line 632
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v8
  .line 633
    nop
  .line 634
    if-nez v6, :L6
    goto :L7
  :L6
    invoke-direct { v1, v6, v0 }, Lcom/innioasis/ipp/PlGrid$Mover;->shape(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;)[F
    move-result-object v7
  :L7
  .line 635
    if-nez v7, :L8
    iget-boolean v6, v1, Lcom/innioasis/ipp/PlGrid$Mover;->has:Z
    if-eqz v6, :L8
  .line 637
    invoke-direct { v1, v0, v2 }, Lcom/innioasis/ipp/PlGrid$Mover;->project(Landroidx/recyclerview/widget/RecyclerView;I)[F
    move-result-object v7
  :L8
  .line 639
    const-wide/16 v10, 0
    const/4 v6, 0
    const/4 v12, 1
    if-eqz v7, :L9
    iget-boolean v13, v1, Lcom/innioasis/ipp/PlGrid$Mover;->has:Z
    if-nez v13, :L9
  .line 640
    aget v3, v7, v5
    iput v3, v1, Lcom/innioasis/ipp/PlGrid$Mover;->l:F
    aget v4, v7, v12
    iput v4, v1, Lcom/innioasis/ipp/PlGrid$Mover;->t:F
  .line 641
    iput v6, v1, Lcom/innioasis/ipp/PlGrid$Mover;->lv:F
  .line 642
    iput v3, v1, Lcom/innioasis/ipp/PlGrid$Mover;->tx:F
  .line 643
    iput v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->txPos:I
  .line 644
    iput-boolean v12, v1, Lcom/innioasis/ipp/PlGrid$Mover;->has:Z
    goto/16 :L31
  :L9
  .line 645
    if-eqz v7, :L31
  .line 646
    iget-wide v13, v1, Lcom/innioasis/ipp/PlGrid$Mover;->last:J
    const/high16 v15, 0x447A0000
    cmp-long v16, v13, v10
    if-nez v16, :L10
    const v13, 1015222895
    goto :L11
  :L10
    sub-long v13, v8, v13
    long-to-float v13, v13
    div-float/2addr v13, v15
    const v14, 1028443341
    invoke-static { v14, v13 }, Ljava/lang/Math;->min(FF)F
    move-result v13
  :L11
  .line 647
    invoke-static/range { p2 .. p2 }, Lcom/innioasis/ipp/Wheel$Glider;->left(Landroidx/recyclerview/widget/RecyclerView;)F
    move-result v14
  .line 648
    invoke-static/range { p2 .. p2 }, Lcom/innioasis/ipp/Wheel;->held(Landroidx/recyclerview/widget/RecyclerView;)Z
    move-result v16
  .line 651
    iget-boolean v10, v1, Lcom/innioasis/ipp/PlGrid$Mover;->leg:Z
    if-nez v10, :L12
    aget v10, v7, v12
    iget v11, v1, Lcom/innioasis/ipp/PlGrid$Mover;->t:F
    cmpl-float v10, v10, v11
    if-eqz v10, :L12
    iget v10, v1, Lcom/innioasis/ipp/PlGrid$Mover;->l:F
    iget v11, v1, Lcom/innioasis/ipp/PlGrid$Mover;->tx:F
    sub-float/2addr v10, v11
    invoke-static { v10 }, Ljava/lang/Math;->abs(F)F
    move-result v10
    cmpl-float v10, v10, v4
    if-ltz v10, :L12
    const/4 v10, 1
    goto :L13
  :L12
    const/4 v10, 0
  :L13
  .line 652
    iget-boolean v11, v1, Lcom/innioasis/ipp/PlGrid$Mover;->leg:Z
    if-nez v11, :L22
    aget v11, v7, v12
    iget v15, v1, Lcom/innioasis/ipp/PlGrid$Mover;->t:F
    cmpl-float v11, v11, v15
    if-eqz v11, :L22
    if-nez v10, :L22
  .line 653
    if-eqz v16, :L14
    invoke-static/range { p2 .. p2 }, Lcom/innioasis/ipp/Wheel;->releaseSoon(Landroidx/recyclerview/widget/RecyclerView;)V
  :L14
  .line 655
    sget v11, Lcom/innioasis/ipp/Loop;->wraps:I
    iget v15, v1, Lcom/innioasis/ipp/PlGrid$Mover;->seenWraps:I
    if-eq v11, v15, :L15
    const/4 v11, 1
    goto :L16
  :L15
    const/4 v11, 0
  :L16
  .line 656
    sget v15, Lcom/innioasis/ipp/Loop;->wraps:I
    iput v15, v1, Lcom/innioasis/ipp/PlGrid$Mover;->seenWraps:I
  .line 657
    if-nez v11, :L20
    aget v11, v7, v12
    iget v15, v1, Lcom/innioasis/ipp/PlGrid$Mover;->t:F
    sub-float/2addr v11, v15
    invoke-static { v11 }, Ljava/lang/Math;->abs(F)F
    move-result v11
    iget v15, v1, Lcom/innioasis/ipp/PlGrid$Mover;->pitch:I
    int-to-float v15, v15
    const/high16 v17, 0x3FC00000
    mul-float v15, v15, v17
    cmpg-float v11, v11, v15
    if-lez v11, :L17
    cmpl-float v11, v14, v6
    if-nez v11, :L17
    if-eqz v16, :L20
  :L17
  .line 661
    iput-boolean v12, v1, Lcom/innioasis/ipp/PlGrid$Mover;->leg:Z
  .line 662
    iget v11, v1, Lcom/innioasis/ipp/PlGrid$Mover;->t:F
    iget v15, v1, Lcom/innioasis/ipp/PlGrid$Mover;->off:I
    int-to-float v15, v15
    sub-float v15, v11, v15
    iput v15, v1, Lcom/innioasis/ipp/PlGrid$Mover;->sy:F
  .line 663
    iput-wide v8, v1, Lcom/innioasis/ipp/PlGrid$Mover;->legAt:J
  .line 664
    aget v15, v7, v12
    cmpl-float v11, v15, v11
    if-lez v11, :L18
    const/4 v11, 1
    goto :L19
  :L18
    const/4 v11, 0
  :L19
    iput-boolean v11, v1, Lcom/innioasis/ipp/PlGrid$Mover;->legDown:Z
  .line 665
    iput v4, v1, Lcom/innioasis/ipp/PlGrid$Mover;->fa:F
  .line 666
    iput-boolean v5, v1, Lcom/innioasis/ipp/PlGrid$Mover;->placed:Z
    goto :L21
  :L20
  .line 668
    aget v11, v7, v5
    iput v11, v1, Lcom/innioasis/ipp/PlGrid$Mover;->l:F
  .line 669
    aget v11, v7, v12
    iput v11, v1, Lcom/innioasis/ipp/PlGrid$Mover;->t:F
  .line 670
    iput v6, v1, Lcom/innioasis/ipp/PlGrid$Mover;->lv:F
  :L21
  .line 672
    aget v11, v7, v5
    iput v11, v1, Lcom/innioasis/ipp/PlGrid$Mover;->lx:F
  .line 673
    aget v11, v7, v12
    iput v11, v1, Lcom/innioasis/ipp/PlGrid$Mover;->ly:F
  :L22
  .line 675
    iget-boolean v11, v1, Lcom/innioasis/ipp/PlGrid$Mover;->leg:Z
    if-eqz v11, :L27
  .line 678
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v3
    invoke-direct { v1, v0, v2, v3 }, Lcom/innioasis/ipp/PlGrid$Mover;->edgeBox(Landroidx/recyclerview/widget/RecyclerView;II)[F
    move-result-object v2
  .line 679
    if-eqz v2, :L23
  .line 680
    aget v3, v2, v5
    iput v3, v1, Lcom/innioasis/ipp/PlGrid$Mover;->lx:F
  .line 681
    aget v2, v2, v12
    iput v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->ly:F
  :L23
  .line 684
    iget-boolean v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->placed:Z
    if-nez v2, :L24
    invoke-static { v14 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    iget v3, v1, Lcom/innioasis/ipp/PlGrid$Mover;->pitch:I
    int-to-float v3, v3
    const/high16 v10, 0x40000000
    div-float/2addr v3, v10
    cmpg-float v2, v2, v3
    if-gez v2, :L24
    iget v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->fa:F
    cmpl-float v2, v2, v6
    if-nez v2, :L24
    iput-boolean v12, v1, Lcom/innioasis/ipp/PlGrid$Mover;->placed:Z
  :L24
  .line 685
    iget-boolean v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->placed:Z
    const/high16 v3, 0x42340000
    if-nez v2, :L25
  .line 686
    iget v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->fa:F
    const/high16 v4, 0x447A0000
    mul-float v13, v13, v4
    div-float/2addr v13, v3
    sub-float/2addr v2, v13
    invoke-static { v6, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    iput v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->fa:F
  .line 687
    iget v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->sy:F
    iget v3, v1, Lcom/innioasis/ipp/PlGrid$Mover;->off:I
    int-to-float v3, v3
    add-float/2addr v2, v3
    iput v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->t:F
    goto :L26
  :L25
  .line 689
    iget v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->lx:F
    iput v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->l:F
  .line 690
    iget v10, v1, Lcom/innioasis/ipp/PlGrid$Mover;->ly:F
    iput v10, v1, Lcom/innioasis/ipp/PlGrid$Mover;->t:F
  .line 691
    iput v6, v1, Lcom/innioasis/ipp/PlGrid$Mover;->lv:F
  .line 692
    iput v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->tx:F
  .line 693
    iget v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->edgePos:I
    iput v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->txPos:I
  .line 694
    iget v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->fa:F
    const/high16 v10, 0x447A0000
    mul-float v13, v13, v10
    div-float/2addr v13, v3
    add-float/2addr v2, v13
    invoke-static { v4, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    iput v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->fa:F
  .line 695
    cmpl-float v2, v2, v4
    if-ltz v2, :L26
    iput-boolean v5, v1, Lcom/innioasis/ipp/PlGrid$Mover;->leg:Z
  :L26
  .line 697
    goto :L29
  :L27
    if-eqz v10, :L28
  .line 698
    iget v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->l:F
    iget v3, v1, Lcom/innioasis/ipp/PlGrid$Mover;->tx:F
    invoke-direct { v1, v2, v3, v13 }, Lcom/innioasis/ipp/PlGrid$Mover;->glide(FFF)F
    move-result v2
    iput v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->l:F
    goto :L29
  :L28
  .line 700
    iget v3, v1, Lcom/innioasis/ipp/PlGrid$Mover;->l:F
    aget v4, v7, v5
    invoke-direct { v1, v3, v4, v13 }, Lcom/innioasis/ipp/PlGrid$Mover;->glide(FFF)F
    move-result v3
    iput v3, v1, Lcom/innioasis/ipp/PlGrid$Mover;->l:F
  .line 701
    aget v3, v7, v5
    iput v3, v1, Lcom/innioasis/ipp/PlGrid$Mover;->tx:F
  .line 702
    iput v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->txPos:I
  :L29
  .line 704
    iget-boolean v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->leg:Z
    if-nez v2, :L30
    iget v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->l:F
    aget v3, v7, v5
    cmpl-float v2, v2, v3
    if-nez v2, :L30
    iget v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->t:F
    aget v3, v7, v12
    cmpl-float v2, v2, v3
    if-nez v2, :L30
    iget v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->lv:F
    cmpl-float v2, v2, v6
    if-eqz v2, :L31
  :L30
    const/4 v5, 1
  :L31
  .line 706
    invoke-direct { v1, v5 }, Lcom/innioasis/ipp/PlGrid$Mover;->rested(Z)Z
    move-result v2
    if-eqz v2, :L32
    invoke-static/range { p2 .. p2 }, Lcom/innioasis/ipp/PlGrid$Tidy;->at(Landroidx/recyclerview/widget/RecyclerView;)V
  :L32
  .line 708
    if-eqz v5, :L33
    invoke-static { }, Lcom/innioasis/ipp/Loop;->animating()V
  :L33
  .line 709
    iget-boolean v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->has:Z
    if-eqz v2, :L35
    invoke-virtual/range { p2 .. p2 }, Landroidx/recyclerview/widget/RecyclerView;->hasWindowFocus()Z
    move-result v2
    if-eqz v2, :L35
  .line 710
    iget-object v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->list:Ljava/lang/ref/WeakReference;
    invoke-virtual { v2 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v2
    if-eq v2, v0, :L34
    new-instance v2, Ljava/lang/ref/WeakReference;
    invoke-direct { v2, v0 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->list:Ljava/lang/ref/WeakReference;
  :L34
  .line 711
    invoke-static/range { p0 .. p0 }, Lcom/innioasis/ipp/Loop;->bumper(Lcom/innioasis/ipp/Loop$Bumper;)V
  :L35
  .line 713
    if-eqz v5, :L36
    goto :L37
  :L36
    const-wide/16 v8, 0
  :L37
    iput-wide v8, v1, Lcom/innioasis/ipp/PlGrid$Mover;->last:J
  .line 714
    iget-boolean v2, v1, Lcom/innioasis/ipp/PlGrid$Mover;->has:Z
    if-nez v2, :L38
    return-void
  :L38
  .line 715
    if-eqz v5, :L39
    invoke-virtual/range { p2 .. p2 }, Landroidx/recyclerview/widget/RecyclerView;->postInvalidateOnAnimation()V
  :L39
  .line 717
    goto :L44
  :L40
  .line 618
    invoke-static/range { p2 .. p2 }, Lcom/innioasis/ipp/Wheel;->held(Landroidx/recyclerview/widget/RecyclerView;)Z
    move-result v2
    if-eqz v2, :L41
    invoke-static/range { p2 .. p2 }, Lcom/innioasis/ipp/Wheel;->releaseSoon(Landroidx/recyclerview/widget/RecyclerView;)V
  :L41
  .line 619
    iput-boolean v5, v1, Lcom/innioasis/ipp/PlGrid$Mover;->has:Z
  .line 620
    iput-boolean v5, v1, Lcom/innioasis/ipp/PlGrid$Mover;->leg:Z
  .line 621
    iput v4, v1, Lcom/innioasis/ipp/PlGrid$Mover;->fa:F
  :L42
  .line 622
    return-void
  :L43
  .line 716
    move-exception v0
  :L44
  .line 718
    return-void
.end method

.method public onDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .catchall { :L0 .. :L6 } :L7
  .registers 10
  :L0
  .line 723
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->drawn:J
    sub-long/2addr v0, v2
    const-wide/16 v4, 8
    cmp-long p3, v0, v4
    if-ltz p3, :L1
    const-string p3, "tiles drawn"
    invoke-static { p3, v2, v3 }, Lcom/innioasis/ipp/Frames;->part(Ljava/lang/String;J)V
  :L1
  .line 724
    iget-boolean p3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->has:Z
    if-nez p3, :L2
    return-void
  :L2
  .line 725
    iget-boolean p3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->photos:Z
    if-eqz p3, :L3
    iget p3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->focus:I
    if-nez p3, :L3
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object p2
    invoke-static { p2 }, Lcom/innioasis/ipp/Photos;->focus(Landroid/content/Context;)I
    move-result p2
    iput p2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->focus:I
  :L3
  .line 726
    iget p2, p0, Lcom/innioasis/ipp/PlGrid$Mover;->l:F
    iget p3, p0, Lcom/innioasis/ipp/PlGrid$Mover;->t:F
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->off:I
    int-to-float v0, v0
    sub-float/2addr p3, v0
    iget-boolean v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->photos:Z
    if-eqz v0, :L4
    iget v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->focus:I
    goto :L5
  :L4
    invoke-static { }, Lcom/innioasis/ipp/Theme;->tileFrame()I
    move-result v0
  :L5
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/innioasis/ipp/PlGrid$Mover;->frame(Landroid/graphics/Canvas;FFI)V
  :L6
  .line 728
    goto :L8
  :L7
  .line 727
    move-exception p1
  :L8
  .line 729
    return-void
.end method

.method snap()V
  .registers 2
  .line 456
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->has:Z
  .line 457
    iput-boolean v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->leg:Z
  .line 458
    const/high16 v0, 0x3F800000
    iput v0, p0, Lcom/innioasis/ipp/PlGrid$Mover;->fa:F
  .line 459
    return-void
.end method
