.class Lher/mod/HerMusicIsland$IslandView$2;
.super Ljava/lang/Object;
.source "HerMusicIsland.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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


# direct methods
.method constructor <init>(Lher/mod/HerMusicIsland$IslandView;)V
    .locals 0

    iput-object p1, p0, Lher/mod/HerMusicIsland$IslandView$2;->this$0:Lher/mod/HerMusicIsland$IslandView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerMusicIsland$IslandView$2;->this$0:Lher/mod/HerMusicIsland$IslandView;

    invoke-virtual {p1}, Lher/mod/HerMusicIsland$IslandView;->getContext()Landroid/content/Context;

    move-result-object p1

    instance-of p1, p1, Landroid/app/Activity;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerMusicIsland$IslandView$2;->this$0:Lher/mod/HerMusicIsland$IslandView;

    invoke-virtual {p1}, Lher/mod/HerMusicIsland$IslandView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lher/mod/HerLayoutEditor;->show(Landroid/app/Activity;Ljava/lang/Runnable;)V

    :cond_1
    const/4 p1, 0x1

    return p1
.end method
