.class final Lcom/innioasis/y1/activity/IppFlowActivity$ShowBack;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "IppFlowActivity.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/innioasis/y1/activity/IppFlowActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "ShowBack"
.end annotation

.field private final a:Lcom/innioasis/y1/activity/IppFlowActivity;

.field private final b:Landroid/graphics/Bitmap;

.method constructor <init>(Lcom/innioasis/y1/activity/IppFlowActivity;Landroid/graphics/Bitmap;)V
  .registers 3
  .line 304
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 305
    iput-object p1, p0, Lcom/innioasis/y1/activity/IppFlowActivity$ShowBack;->a:Lcom/innioasis/y1/activity/IppFlowActivity;
  .line 306
    iput-object p2, p0, Lcom/innioasis/y1/activity/IppFlowActivity$ShowBack;->b:Landroid/graphics/Bitmap;
  .line 307
    return-void
.end method

.method public run()V
  .registers 3
  .line 311
    iget-object v0, p0, Lcom/innioasis/y1/activity/IppFlowActivity$ShowBack;->a:Lcom/innioasis/y1/activity/IppFlowActivity;
    invoke-virtual { v0 }, Lcom/innioasis/y1/activity/IppFlowActivity;->isFinishing()Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/innioasis/y1/activity/IppFlowActivity$ShowBack;->a:Lcom/innioasis/y1/activity/IppFlowActivity;
    iget-object v1, p0, Lcom/innioasis/y1/activity/IppFlowActivity$ShowBack;->b:Landroid/graphics/Bitmap;
    invoke-virtual { v0, v1 }, Lcom/innioasis/y1/activity/IppFlowActivity;->showBack(Landroid/graphics/Bitmap;)V
  :L0
  .line 312
    return-void
.end method
