.class final Lcom/innioasis/y1/activity/IppFlowActivity$LoadBack;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "IppFlowActivity.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/innioasis/y1/activity/IppFlowActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "LoadBack"
.end annotation

.field private final a:Lcom/innioasis/y1/activity/IppFlowActivity;

.method constructor <init>(Lcom/innioasis/y1/activity/IppFlowActivity;)V
  .registers 2
  .line 289
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 290
    iput-object p1, p0, Lcom/innioasis/y1/activity/IppFlowActivity$LoadBack;->a:Lcom/innioasis/y1/activity/IppFlowActivity;
  .line 291
    return-void
.end method

.method public run()V
  .registers 5
  .line 295
    iget-object v0, p0, Lcom/innioasis/y1/activity/IppFlowActivity$LoadBack;->a:Lcom/innioasis/y1/activity/IppFlowActivity;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/innioasis/ipp/Saver;->themeFlow(Landroid/content/Context;Z)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 296
    if-eqz v0, :L0
    iget-object v1, p0, Lcom/innioasis/y1/activity/IppFlowActivity$LoadBack;->a:Lcom/innioasis/y1/activity/IppFlowActivity;
    invoke-static { v1 }, Lcom/innioasis/y1/activity/IppFlowActivity;->access$000(Lcom/innioasis/y1/activity/IppFlowActivity;)Landroid/os/Handler;
    move-result-object v1
    if-eqz v1, :L0
    iget-object v1, p0, Lcom/innioasis/y1/activity/IppFlowActivity$LoadBack;->a:Lcom/innioasis/y1/activity/IppFlowActivity;
    invoke-static { v1 }, Lcom/innioasis/y1/activity/IppFlowActivity;->access$000(Lcom/innioasis/y1/activity/IppFlowActivity;)Landroid/os/Handler;
    move-result-object v1
    new-instance v2, Lcom/innioasis/y1/activity/IppFlowActivity$ShowBack;
    iget-object v3, p0, Lcom/innioasis/y1/activity/IppFlowActivity$LoadBack;->a:Lcom/innioasis/y1/activity/IppFlowActivity;
    invoke-direct { v2, v3, v0 }, Lcom/innioasis/y1/activity/IppFlowActivity$ShowBack;-><init>(Lcom/innioasis/y1/activity/IppFlowActivity;Landroid/graphics/Bitmap;)V
    invoke-virtual { v1, v2 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  :L0
  .line 297
    return-void
.end method
