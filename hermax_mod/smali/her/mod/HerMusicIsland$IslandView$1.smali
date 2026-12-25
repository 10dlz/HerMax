.class Lher/mod/HerMusicIsland$IslandView$1;
.super Ljava/lang/Object;
.source "HerMusicIsland.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerMusicIsland$IslandView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerMusicIsland$IslandView;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Lher/mod/HerMusicIsland$IslandView;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerMusicIsland$IslandView$1;->this$0:Lher/mod/HerMusicIsland$IslandView;

    iput-object p2, p0, Lher/mod/HerMusicIsland$IslandView$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    :try_start_0
    iget-object p1, p0, Lher/mod/HerMusicIsland$IslandView$1;->val$ctx:Landroid/content/Context;

    invoke-static {p1}, Lher/mod/ModMusic;->togglePlay(Landroid/content/Context;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :goto_0
    iget-object p1, p0, Lher/mod/HerMusicIsland$IslandView$1;->this$0:Lher/mod/HerMusicIsland$IslandView;

    new-instance v0, Lher/mod/HerMusicIsland$IslandView$1$1;

    invoke-direct {v0, p0}, Lher/mod/HerMusicIsland$IslandView$1$1;-><init>(Lher/mod/HerMusicIsland$IslandView$1;)V

    const-wide/16 v1, 0x78

    invoke-virtual {p1, v0, v1, v2}, Lher/mod/HerMusicIsland$IslandView;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-static {}, Lher/mod/HerSceneFX;->refreshAll()V

    return-void
.end method
