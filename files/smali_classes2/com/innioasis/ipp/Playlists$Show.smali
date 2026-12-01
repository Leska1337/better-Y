.class final Lcom/innioasis/ipp/Playlists$Show;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Playlists.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/innioasis/ipp/Playlists;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "Show"
.end annotation

.field private final a:Lcom/innioasis/music/adapter/rv/RVBaseAdapter;

.field private final pos:I

.field private final rv:Landroidx/recyclerview/widget/RecyclerView;

.method constructor <init>(Landroidx/recyclerview/widget/RecyclerView;Lcom/innioasis/music/adapter/rv/RVBaseAdapter;I)V
  .registers 4
  .line 241
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 242
    iput-object p1, p0, Lcom/innioasis/ipp/Playlists$Show;->rv:Landroidx/recyclerview/widget/RecyclerView;
  .line 243
    iput-object p2, p0, Lcom/innioasis/ipp/Playlists$Show;->a:Lcom/innioasis/music/adapter/rv/RVBaseAdapter;
  .line 244
    iput p3, p0, Lcom/innioasis/ipp/Playlists$Show;->pos:I
  .line 245
    return-void
.end method

.method public run()V
  .catchall { :L0 .. :L2 } :L4
  .registers 5
  :L0
  .line 250
    iget-object v0, p0, Lcom/innioasis/ipp/Playlists$Show;->rv:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v0
    iget-object v1, p0, Lcom/innioasis/ipp/Playlists$Show;->a:Lcom/innioasis/music/adapter/rv/RVBaseAdapter;
    if-ne v0, v1, :L3
    iget v0, p0, Lcom/innioasis/ipp/Playlists$Show;->pos:I
    invoke-virtual { v1 }, Lcom/innioasis/music/adapter/rv/RVBaseAdapter;->getItemCount()I
    move-result v1
    if-lt v0, v1, :L1
    goto :L3
  :L1
  .line 251
    iget-object v0, p0, Lcom/innioasis/ipp/Playlists$Show;->rv:Landroidx/recyclerview/widget/RecyclerView;
    iget v1, p0, Lcom/innioasis/ipp/Playlists$Show;->pos:I
    iget-object v2, p0, Lcom/innioasis/ipp/Playlists$Show;->a:Lcom/innioasis/music/adapter/rv/RVBaseAdapter;
    const/4 v3, -1
    invoke-static { v0, v3, v1, v2 }, Lcom/innioasis/ipp/Wheel;->follow(Landroidx/recyclerview/widget/RecyclerView;IILandroidx/recyclerview/widget/RecyclerView$Adapter;)V
  :L2
  .line 253
    goto :L5
  :L3
  .line 250
    return-void
  :L4
  .line 252
    move-exception v0
  :L5
  .line 254
    return-void
.end method
