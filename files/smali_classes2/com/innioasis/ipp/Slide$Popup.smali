.class final Lcom/innioasis/ipp/Slide$Popup;
.super Lcom/innioasis/ipp/Slide;
.source "Slide.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/innioasis/ipp/Slide;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Popup"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/innioasis/ipp/Slide$Popup$Bg;
  }
.end annotation

.method constructor <init>(Landroid/view/ViewGroup;)V
  .registers 3
  .line 366
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/innioasis/ipp/Slide;-><init>(Landroid/view/View;Z)V
  .line 367
    return-void
.end method

.method private entry(I)Landroid/widget/TextView;
  .registers 8
  .line 374
    invoke-virtual { p0 }, Lcom/innioasis/ipp/Slide$Popup;->host()Landroid/view/View;
    move-result-object v0
  .line 375
    instance-of v1, v0, Landroid/view/ViewGroup;
    const/4 v2, 0
    if-nez v1, :L0
    return-object v2
  :L0
  .line 376
    check-cast v0, Landroid/view/ViewGroup;
  .line 377
    nop
  .line 378
    const/4 v1, 0
    const/4 v3, 0
  :L1
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v4
    if-ge v1, v4, :L5
  .line 379
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v4
  .line 380
    instance-of v5, v4, Landroid/widget/TextView;
    if-eqz v5, :L4
    invoke-virtual { v4 }, Landroid/view/View;->getVisibility()I
    move-result v5
    if-eqz v5, :L2
    goto :L4
  :L2
  .line 381
    add-int/lit8 v5, v3, 1
    if-ne v3, p1, :L3
    check-cast v4, Landroid/widget/TextView;
    return-object v4
  :L3
    move v3, v5
  :L4
  .line 378
    add-int/lit8 v1, v1, 1
    goto :L1
  :L5
  .line 383
    return-object v2
.end method

.method bounds(ILandroid/graphics/Rect;)Z
  .registers 6
  .line 393
    invoke-direct { p0, p1 }, Lcom/innioasis/ipp/Slide$Popup;->entry(I)Landroid/widget/TextView;
    move-result-object p1
  .line 394
    if-eqz p1, :L1
    invoke-virtual { p1 }, Landroid/widget/TextView;->getWidth()I
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 395
    invoke-virtual { p1 }, Landroid/widget/TextView;->getLeft()I
    move-result v0
    invoke-virtual { p1 }, Landroid/widget/TextView;->getTop()I
    move-result v1
    invoke-virtual { p1 }, Landroid/widget/TextView;->getRight()I
    move-result v2
    invoke-virtual { p1 }, Landroid/widget/TextView;->getBottom()I
    move-result p1
    invoke-virtual { p2, v0, v1, v2, p1 }, Landroid/graphics/Rect;->set(IIII)V
  .line 396
    const/4 p1, 1
    return p1
  :L1
  .line 394
    const/4 p1, 0
    return p1
.end method

.method bumps()Z
  .registers 2
  .line 370
    const/4 v0, 0
    return v0
.end method

.method public count()I
  .registers 3
  .line 387
    const/4 v0, 0
  :L0
  .line 388
    invoke-direct { p0, v0 }, Lcom/innioasis/ipp/Slide$Popup;->entry(I)Landroid/widget/TextView;
    move-result-object v1
    if-eqz v1, :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 389
    return v0
.end method

.method tint(II)V
  .registers 4
  .line 400
    invoke-direct { p0, p1 }, Lcom/innioasis/ipp/Slide$Popup;->entry(I)Landroid/widget/TextView;
    move-result-object p1
  .line 401
    if-eqz p1, :L0
    invoke-virtual { p1 }, Landroid/widget/TextView;->getCurrentTextColor()I
    move-result v0
    if-eq v0, p2, :L0
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setTextColor(I)V
  :L0
  .line 402
    return-void
.end method
