.class final Lcom/innioasis/ipp/Slide$Popup$Bg;
.super Landroid/graphics/drawable/Drawable;
.source "Slide.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/innioasis/ipp/Slide$Popup;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Bg"
.end annotation

.field private final fill:Landroid/graphics/drawable/Drawable;

.field slide:Lcom/innioasis/ipp/Slide$Popup;

.method constructor <init>(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 409
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 410
    iput-object p1, p0, Lcom/innioasis/ipp/Slide$Popup$Bg;->fill:Landroid/graphics/drawable/Drawable;
  .line 411
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 4
  .line 414
    iget-object v0, p0, Lcom/innioasis/ipp/Slide$Popup$Bg;->fill:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p0 }, Lcom/innioasis/ipp/Slide$Popup$Bg;->getBounds()Landroid/graphics/Rect;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V
  .line 415
    iget-object v0, p0, Lcom/innioasis/ipp/Slide$Popup$Bg;->fill:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 416
    iget-object v0, p0, Lcom/innioasis/ipp/Slide$Popup$Bg;->slide:Lcom/innioasis/ipp/Slide$Popup;
    if-eqz v0, :L0
    invoke-virtual { v0, p1 }, Lcom/innioasis/ipp/Slide$Popup;->draw(Landroid/graphics/Canvas;)V
  :L0
  .line 417
    return-void
.end method

.method public getOpacity()I
  .registers 2
  .line 428
    const/4 v0, -3
    return v0
.end method

.method public getPadding(Landroid/graphics/Rect;)Z
  .registers 3
  .line 432
    iget-object v0, p0, Lcom/innioasis/ipp/Slide$Popup$Bg;->fill:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z
    move-result p1
    return p1
.end method

.method public setAlpha(I)V
  .registers 3
  .line 420
    iget-object v0, p0, Lcom/innioasis/ipp/Slide$Popup$Bg;->fill:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 421
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 3
  .line 424
    iget-object v0, p0, Lcom/innioasis/ipp/Slide$Popup$Bg;->fill:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V
  .line 425
    return-void
.end method
