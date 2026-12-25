.class Lher/mod/HerMusicIsland$IslandView$3;
.super Ljava/lang/Object;
.source "HerMusicIsland.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerMusicIsland$IslandView;->onAttachedToWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerMusicIsland$IslandView;


# direct methods
.method constructor <init>(Lher/mod/HerMusicIsland$IslandView;)V
    .locals 0

    iput-object p1, p0, Lher/mod/HerMusicIsland$IslandView$3;->this$0:Lher/mod/HerMusicIsland$IslandView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lher/mod/HerMusicIsland$IslandView$3;->this$0:Lher/mod/HerMusicIsland$IslandView;

    invoke-static {v0}, Lher/mod/HerMusicIsland$IslandView;->-$$Nest$mreposition(Lher/mod/HerMusicIsland$IslandView;)V

    return-void
.end method
