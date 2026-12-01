.class final Lcom/innioasis/ipp/Follow$Jump;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.source "Follow.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/innioasis/ipp/Follow;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "Jump"
.end annotation

.field private final a:Lcom/innioasis/music/adapter/MyBaseAdapter;

.field private final lv:Landroid/view/View;

.method constructor <init>(Lcom/innioasis/music/adapter/MyBaseAdapter;Landroid/view/View;)V
  .registers 3
  .line 538
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 539
    iput-object p1, p0, Lcom/innioasis/ipp/Follow$Jump;->a:Lcom/innioasis/music/adapter/MyBaseAdapter;
  .line 540
    iput-object p2, p0, Lcom/innioasis/ipp/Follow$Jump;->lv:Landroid/view/View;
  .line 541
    return-void
.end method

.method public onPreDraw()Z
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 561
    iget-object v0, p0, Lcom/innioasis/ipp/Follow$Jump;->lv:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  :L1
  .line 563
    goto :L3
  :L2
  .line 562
    move-exception v0
  :L3
  .line 564
    invoke-static { }, Lcom/innioasis/ipp/Follow;->access$200()Lcom/innioasis/ipp/Follow$Land;
    move-result-object v0
  .line 565
    invoke-virtual { p0 }, Lcom/innioasis/ipp/Follow$Jump;->run()V
  .line 566
    invoke-static { }, Lcom/innioasis/ipp/Follow;->access$200()Lcom/innioasis/ipp/Follow$Land;
    move-result-object v1
    if-ne v1, v0, :L4
    const/4 v0, 1
    goto :L5
  :L4
    const/4 v0, 0
  :L5
    return v0
.end method

.method public run()V
  .catchall { :L0 .. :L4 } :L5
  .registers 4
  :L0
  .line 546
    invoke-static { }, Lcom/innioasis/ipp/Follow;->access$300()Ljava/lang/String;
    move-result-object v0
  .line 547
    if-nez v0, :L1
    return-void
  :L1
  .line 548
    iget-object v1, p0, Lcom/innioasis/ipp/Follow$Jump;->a:Lcom/innioasis/music/adapter/MyBaseAdapter;
    invoke-static { v1, v0 }, Lcom/innioasis/ipp/Follow;->access$400(Lcom/innioasis/music/adapter/MyBaseAdapter;Ljava/lang/String;)I
    move-result v0
  .line 549
    if-gez v0, :L2
    return-void
  :L2
  .line 550
    const-wide/16 v1, 0
    invoke-static { v1, v2 }, Lcom/innioasis/ipp/Follow;->access$502(J)J
  .line 551
    iget-object v1, p0, Lcom/innioasis/ipp/Follow$Jump;->a:Lcom/innioasis/music/adapter/MyBaseAdapter;
    invoke-virtual { v1 }, Lcom/innioasis/music/adapter/MyBaseAdapter;->getPosition()I
    move-result v1
    if-ne v0, v1, :L3
    return-void
  :L3
  .line 552
    iget-object v1, p0, Lcom/innioasis/ipp/Follow$Jump;->a:Lcom/innioasis/music/adapter/MyBaseAdapter;
    iget-object v2, p0, Lcom/innioasis/ipp/Follow$Jump;->lv:Landroid/view/View;
    invoke-static { v1, v2, v0 }, Lcom/innioasis/ipp/Follow;->land(Lcom/innioasis/music/adapter/MyBaseAdapter;Landroid/view/View;I)V
  :L4
  .line 554
    goto :L6
  :L5
  .line 553
    move-exception v0
  :L6
  .line 555
    return-void
.end method
