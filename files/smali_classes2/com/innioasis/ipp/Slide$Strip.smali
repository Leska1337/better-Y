.class final Lcom/innioasis/ipp/Slide$Strip;
.super Lcom/innioasis/ipp/Slide;
.source "Slide.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/innioasis/ipp/Slide;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Strip"
.end annotation

.method constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 3
  .line 304
    const/4 v0, 1
    invoke-direct { p0, p1, v0 }, Lcom/innioasis/ipp/Slide;-><init>(Landroid/view/View;Z)V
  .line 305
    return-void
.end method

.method private child(I)Landroid/view/View;
  .registers 7
  .line 318
    invoke-direct { p0 }, Lcom/innioasis/ipp/Slide$Strip;->rv()Landroidx/recyclerview/widget/RecyclerView;
    move-result-object v0
  .line 319
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 322
    const/4 v2, 0
  :L1
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I
    move-result v3
    if-ge v2, v3, :L3
  .line 323
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 324
    invoke-virtual { v0, v3 }, Landroidx/recyclerview/widget/RecyclerView;->getChildLayoutPosition(Landroid/view/View;)I
    move-result v4
    if-ne v4, p1, :L2
    return-object v3
  :L2
  .line 322
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
  .line 326
    return-object v1
.end method

.method private rv()Landroidx/recyclerview/widget/RecyclerView;
  .registers 2
  .line 308
    invoke-virtual { p0 }, Lcom/innioasis/ipp/Slide$Strip;->host()Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;
    return-object v0
.end method

.method bounds(ILandroid/graphics/Rect;)Z
  .registers 6
  .line 330
    invoke-direct { p0, p1 }, Lcom/innioasis/ipp/Slide$Strip;->child(I)Landroid/view/View;
    move-result-object p1
  .line 331
    if-eqz p1, :L1
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 332
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result v0
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result v1
    invoke-virtual { p1 }, Landroid/view/View;->getRight()I
    move-result v2
    invoke-virtual { p1 }, Landroid/view/View;->getBottom()I
    move-result p1
    invoke-virtual { p2, v0, v1, v2, p1 }, Landroid/graphics/Rect;->set(IIII)V
  .line 333
    const/4 p1, 1
    return p1
  :L1
  .line 331
    const/4 p1, 0
    return p1
.end method

.method public count()I
  .registers 2
  .line 312
    invoke-direct { p0 }, Lcom/innioasis/ipp/Slide$Strip;->rv()Landroidx/recyclerview/widget/RecyclerView;
    move-result-object v0
  .line 313
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v0
  :L1
  .line 314
    if-nez v0, :L2
    const/4 v0, 0
    goto :L3
  :L2
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v0
  :L3
    return v0
.end method

.method cursor()V
  .catchall { :L1 .. :L6 } :L5
  .registers 7
  .line 347
    invoke-direct { p0 }, Lcom/innioasis/ipp/Slide$Strip;->rv()Landroidx/recyclerview/widget/RecyclerView;
    move-result-object v0
  .line 348
    if-nez v0, :L0
    return-void
  :L0
  .line 349
    invoke-static { }, Lcom/innioasis/ipp/Slide;->access$000()Ljava/util/WeakHashMap;
    move-result-object v1
    monitor-enter v1
  .line 350
    const/4 v2, 0
  :L1
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I
    move-result v3
    if-ge v2, v3, :L4
  .line 351
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 352
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    invoke-static { }, Lcom/innioasis/ipp/Slide;->access$000()Ljava/util/WeakHashMap;
    move-result-object v5
    invoke-virtual { v5, v3 }, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L3
  .line 353
    invoke-virtual { v0, v3 }, Landroidx/recyclerview/widget/RecyclerView;->getChildLayoutPosition(Landroid/view/View;)I
    move-result v0
  .line 354
    if-ltz v0, :L2
    invoke-virtual { p0, v0 }, Lcom/innioasis/ipp/Slide$Strip;->to(I)V
  :L2
  .line 355
    monitor-exit v1
    return-void
  :L3
  .line 350
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
  .line 358
    monitor-exit v1
  .line 359
    return-void
  :L5
  .line 358
    move-exception v0
    monitor-exit v1
  :L6
    goto :L8
  :L7
    throw v0
  :L8
    goto :L7
.end method

.method tint(II)V
  .registers 5
  .line 337
    invoke-direct { p0, p1 }, Lcom/innioasis/ipp/Slide$Strip;->child(I)Landroid/view/View;
    move-result-object p1
  .line 338
    if-nez p1, :L0
    return-void
  :L0
  .line 339
    const v0, 2131361970
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 340
    instance-of v1, v0, Landroid/widget/TextView;
    if-eqz v1, :L3
    check-cast v0, Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getCurrentTextColor()I
    move-result v1
    if-ne v1, p2, :L1
    goto :L3
  :L1
  .line 341
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 342
    const v0, 2131362079
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
  .line 343
    instance-of v0, p1, Landroid/widget/ImageView;
    if-eqz v0, :L2
    check-cast p1, Landroid/widget/ImageView;
    invoke-static { p1, p2 }, Lcom/innioasis/ipp/Icons;->menu(Landroid/widget/ImageView;I)V
  :L2
  .line 344
    return-void
  :L3
  .line 340
    return-void
.end method
