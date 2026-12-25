.class public final Lher/mod/HerMusicIsland;
.super Ljava/lang/Object;
.source "HerMusicIsland.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerMusicIsland$IslandView;,
        Lher/mod/HerMusicIsland$EqualizerBars;
    }
.end annotation


# static fields
.field private static final ISLANDS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Lher/mod/HerMusicIsland$IslandView;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final TAG_ISLAND:I = 0x7f6100e2


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lher/mod/HerMusicIsland;->ISLANDS:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static find(Landroid/widget/FrameLayout;)Lher/mod/HerMusicIsland$IslandView;
    .locals 3

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Lher/mod/HerMusicIsland$IslandView;

    if-eqz v2, :cond_0

    const v2, 0x7f6100e2

    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    check-cast v1, Lher/mod/HerMusicIsland$IslandView;

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static isAnyPlaying(Landroid/content/Context;)Z
    .locals 3

    const/4 v0, 0x1

    :try_start_0
    invoke-static {}, Lher/mod/ModMusic;->isPlaying()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    return v0

    :catchall_0
    move-exception v1

    :cond_0
    nop

    :try_start_1
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v1, "music_preview_url"

    const-string v2, ""

    invoke-static {p0, v1, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p0}, Lher/mod/ModMusicV2;->isStreamingUrl(Ljava/lang/String;)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p0, :cond_1

    return v0

    :catchall_1
    move-exception p0

    :cond_1
    nop

    const/4 p0, 0x0

    return p0
.end method

.method public static refreshAll()V
    .locals 5

    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v0, v1}, Lher/mod/HerMusicIsland;->syncOnActivity(Landroid/app/Activity;Z)V

    :cond_0
    sget-object v0, Lher/mod/HerMusicIsland;->ISLANDS:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    sget-object v2, Lher/mod/HerMusicIsland;->ISLANDS:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    :goto_0
    if-ltz v2, :cond_3

    sget-object v3, Lher/mod/HerMusicIsland;->ISLANDS:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lher/mod/HerMusicIsland$IslandView;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lher/mod/HerMusicIsland$IslandView;->isAttachedToWindow()Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v3, v1}, Lher/mod/HerMusicIsland$IslandView;->reload(Z)V

    goto :goto_2

    :cond_2
    :goto_1
    sget-object v3, Lher/mod/HerMusicIsland;->ISLANDS:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :goto_2
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_3
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static syncOnActivity(Landroid/app/Activity;Z)V
    .locals 4

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const-string v0, "one.me.android.MainActivity"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    instance-of v1, v0, Landroid/widget/FrameLayout;

    if-nez v1, :cond_3

    return-void

    :cond_3
    check-cast v0, Landroid/widget/FrameLayout;

    invoke-static {v0}, Lher/mod/HerMusicIsland;->find(Landroid/widget/FrameLayout;)Lher/mod/HerMusicIsland$IslandView;

    move-result-object v1

    invoke-static {p0}, Lher/mod/HerLayoutEditor;->isIslandOn(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_5

    if-eqz v1, :cond_4

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_4
    return-void

    :cond_5
    if-nez v1, :cond_6

    new-instance v1, Lher/mod/HerMusicIsland$IslandView;

    invoke-direct {v1, p0}, Lher/mod/HerMusicIsland$IslandView;-><init>(Landroid/content/Context;)V

    const p0, 0x7f6100e2

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0, v2}, Lher/mod/HerMusicIsland$IslandView;->setTag(ILjava/lang/Object;)V

    const p0, 0x44778000    # 990.0f

    invoke-virtual {v1, p0}, Lher/mod/HerMusicIsland$IslandView;->setElevation(F)V

    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const v2, 0x800033

    const/4 v3, -0x2

    invoke-direct {p0, v3, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object p0, Lher/mod/HerMusicIsland;->ISLANDS:Ljava/util/List;

    monitor-enter p0

    :try_start_0
    sget-object v2, Lher/mod/HerMusicIsland;->ISLANDS:Ljava/util/List;

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit p0

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_6
    :goto_1
    invoke-virtual {v1, p1}, Lher/mod/HerMusicIsland$IslandView;->reload(Z)V

    invoke-virtual {v1}, Lher/mod/HerMusicIsland$IslandView;->bringToFront()V

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->bringToFront(Landroid/widget/FrameLayout;)V

    return-void

    :cond_7
    :goto_2
    return-void
.end method
