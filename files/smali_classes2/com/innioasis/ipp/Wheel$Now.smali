.class final Lcom/innioasis/ipp/Wheel$Now;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Wheel.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/innioasis/ipp/Wheel;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Now"
.end annotation

.method constructor <init>()V
  .registers 1
  .line 155
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 1
  .line 157
    invoke-static { }, Lcom/innioasis/ipp/Wheel;->paintPanel()V
  .line 158
    return-void
.end method
