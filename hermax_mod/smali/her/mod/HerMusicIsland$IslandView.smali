.class final Lher/mod/HerMusicIsland$IslandView;
.super Landroid/widget/LinearLayout;
.source "HerMusicIsland.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerMusicIsland;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "IslandView"
.end annotation


# instance fields
.field private final d:F

.field private downX:F

.field private downY:F

.field private final eq:Lher/mod/HerMusicIsland$EqualizerBars;

.field private moved:Z

.field private running:Z

.field private final titleTv:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetrunning(Lher/mod/HerMusicIsland$IslandView;)Z
    .locals 0

    iget-boolean p0, p0, Lher/mod/HerMusicIsland$IslandView;->running:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mreposition(Lher/mod/HerMusicIsland$IslandView;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/HerMusicIsland$IslandView;->reposition()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 5

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lher/mod/HerMusicIsland$IslandView;->running:Z

    iput-boolean v0, p0, Lher/mod/HerMusicIsland$IslandView;->moved:Z

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iput v1, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    invoke-virtual {p0, v0}, Lher/mod/HerMusicIsland$IslandView;->setOrientation(I)V

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lher/mod/HerMusicIsland$IslandView;->setGravity(I)V

    const/high16 v0, 0x41300000    # 11.0f

    iget v1, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v1, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/high16 v3, 0x41400000    # 12.0f

    iget v4, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget v4, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p0, v0, v1, v3, v2}, Lher/mod/HerMusicIsland$IslandView;->setPadding(IIII)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lher/mod/HerMusicIsland$IslandView;->setClickable(Z)V

    new-instance v1, Lher/mod/HerMusicIsland$EqualizerBars;

    invoke-direct {v1, p1}, Lher/mod/HerMusicIsland$EqualizerBars;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lher/mod/HerMusicIsland$IslandView;->eq:Lher/mod/HerMusicIsland$EqualizerBars;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x41900000    # 18.0f

    iget v3, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    iget v4, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41000000    # 8.0f

    iget v3, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v2, p0, Lher/mod/HerMusicIsland$IslandView;->eq:Lher/mod/HerMusicIsland$EqualizerBars;

    invoke-virtual {p0, v2, v1}, Lher/mod/HerMusicIsland$IslandView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lher/mod/HerMusicIsland$IslandView;->titleTv:Landroid/widget/TextView;

    iget-object v1, p0, Lher/mod/HerMusicIsland$IslandView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v1, p0, Lher/mod/HerMusicIsland$IslandView;->titleTv:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v1, p0, Lher/mod/HerMusicIsland$IslandView;->titleTv:Landroid/widget/TextView;

    const/high16 v2, 0x43250000    # 165.0f

    iget v3, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxWidth(I)V

    iget-object v1, p0, Lher/mod/HerMusicIsland$IslandView;->titleTv:Landroid/widget/TextView;

    const v2, 0x413ccccd    # 11.8f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v1, p0, Lher/mod/HerMusicIsland$IslandView;->titleTv:Landroid/widget/TextView;

    const-string v2, "sans-serif-medium"

    invoke-static {v2, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v0, p0, Lher/mod/HerMusicIsland$IslandView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lher/mod/HerMusicIsland$IslandView;->addView(Landroid/view/View;)V

    new-instance v0, Lher/mod/HerMusicIsland$IslandView$1;

    invoke-direct {v0, p0, p1}, Lher/mod/HerMusicIsland$IslandView$1;-><init>(Lher/mod/HerMusicIsland$IslandView;Landroid/content/Context;)V

    invoke-virtual {p0, v0}, Lher/mod/HerMusicIsland$IslandView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lher/mod/HerMusicIsland$IslandView$2;

    invoke-direct {p1, p0}, Lher/mod/HerMusicIsland$IslandView$2;-><init>(Lher/mod/HerMusicIsland$IslandView;)V

    invoke-virtual {p0, p1}, Lher/mod/HerMusicIsland$IslandView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method private reposition()V
    .locals 7

    invoke-virtual {p0}, Lher/mod/HerMusicIsland$IslandView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lher/mod/HerMusicIsland$IslandView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    if-gtz v0, :cond_1

    invoke-virtual {p0}, Lher/mod/HerMusicIsland$IslandView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    :cond_1
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v1}, Lher/mod/HerMusicIsland$IslandView;->measure(II)V

    const/high16 v2, 0x42c00000    # 96.0f

    iget v3, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p0}, Lher/mod/HerMusicIsland$IslandView;->getMeasuredWidth()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {p0}, Lher/mod/HerMusicIsland$IslandView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lher/mod/HerLayoutEditor;->getIslandXPct(Landroid/content/Context;)I

    move-result v3

    mul-int/2addr v3, v0

    int-to-float v3, v3

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    int-to-float v4, v2

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    sub-int/2addr v0, v2

    iget v2, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    const/high16 v4, 0x41000000    # 8.0f

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    sub-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v2, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0}, Lher/mod/HerMusicIsland$IslandView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lher/mod/HerLayoutEditor;->getIslandDock(Landroid/content/Context;)I

    move-result v2

    if-nez v2, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    move v2, v1

    :goto_0
    if-eqz v2, :cond_3

    const/16 v3, 0x50

    goto :goto_1

    :cond_3
    const/16 v3, 0x30

    :goto_1
    const v4, 0x800003

    or-int/2addr v3, v4

    if-eqz v2, :cond_4

    move v4, v1

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Lher/mod/HerMusicIsland$IslandView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lher/mod/HerSheet;->resolveStatusBarHeight(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {p0}, Lher/mod/HerMusicIsland$IslandView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lher/mod/HerLayoutEditor;->getIslandOffsetYDp(Landroid/content/Context;)I

    move-result v5

    int-to-float v5, v5

    iget v6, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/2addr v4, v5

    :goto_2
    if-eqz v2, :cond_5

    invoke-virtual {p0}, Lher/mod/HerMusicIsland$IslandView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lher/mod/HerSheet;->resolveNavBarHeight(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p0}, Lher/mod/HerMusicIsland$IslandView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lher/mod/HerLayoutEditor;->getIslandOffsetYDp(Landroid/content/Context;)I

    move-result v2

    add-int/lit8 v2, v2, 0x56

    int-to-float v2, v2

    iget v5, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    mul-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_3

    :cond_5
    nop

    :goto_3
    invoke-virtual {p0}, Lher/mod/HerMusicIsland$IslandView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    iget v5, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v5, v3, :cond_6

    iget v5, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    if-ne v5, v0, :cond_6

    iget v5, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-ne v5, v4, :cond_6

    iget v5, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    if-eq v5, v1, :cond_7

    :cond_6
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p0, v2}, Lher/mod/HerMusicIsland$IslandView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    return-void
.end method

.method private resolveTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    const-string v0, ""

    :try_start_0
    const-string v1, "music_title"

    invoke-static {p1, v1, v0}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception v1

    :cond_0
    nop

    :try_start_1
    invoke-static {p1}, Lher/mod/ModMusic;->currentTrack(Landroid/content/Context;)Lher/mod/ModMusic$TrackItem;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v2, v1, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v2, v1, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {p1}, Lher/mod/HerMusicIsland;->isAnyPlaying(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "music_enabled"

    const/4 v3, 0x0

    invoke-static {p1, v2, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, v1, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v2, v1, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    const-string v3, "synth:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    :cond_1
    iget-object v1, v1, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p1

    :catchall_1
    move-exception v1

    :cond_2
    nop

    invoke-static {p1}, Lher/mod/HerMusicIsland;->isAnyPlaying(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string v0, "\u0421\u0435\u0439\u0447\u0430\u0441 \u0438\u0433\u0440\u0430\u0435\u0442"

    :cond_3
    return-object v0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    new-instance v0, Lher/mod/HerMusicIsland$IslandView$3;

    invoke-direct {v0, p0}, Lher/mod/HerMusicIsland$IslandView$3;-><init>(Lher/mod/HerMusicIsland$IslandView;)V

    invoke-virtual {p0, v0}, Lher/mod/HerMusicIsland$IslandView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lher/mod/HerMusicIsland$IslandView;->downX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lher/mod/HerMusicIsland$IslandView;->downY:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lher/mod/HerMusicIsland$IslandView;->moved:Z

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Lher/mod/HerMusicIsland$IslandView;->downX:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    iget v3, p0, Lher/mod/HerMusicIsland$IslandView;->downY:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    const/high16 v2, 0x41400000    # 12.0f

    iget v3, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    mul-float/2addr v3, v2

    float-to-double v2, v3

    cmpl-double v0, v0, v2

    if-lez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lher/mod/HerMusicIsland$IslandView;->moved:Z

    :cond_1
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method reload(Z)V
    .locals 9

    iput-boolean p1, p0, Lher/mod/HerMusicIsland$IslandView;->running:Z

    invoke-virtual {p0}, Lher/mod/HerMusicIsland$IslandView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->isIslandOn(Landroid/content/Context;)Z

    move-result v1

    const/16 v2, 0x8

    if-nez v1, :cond_0

    invoke-virtual {p0, v2}, Lher/mod/HerMusicIsland$IslandView;->setVisibility(I)V

    return-void

    :cond_0
    invoke-virtual {p0}, Lher/mod/HerMusicIsland$IslandView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lher/mod/HerMusicIsland$IslandView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const v4, 0x7f090200

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    invoke-static {v0}, Lher/mod/HerMusicIsland;->isAnyPlaying(Landroid/content/Context;)Z

    move-result v4

    if-nez v1, :cond_7

    if-nez v4, :cond_2

    goto :goto_3

    :cond_2
    invoke-direct {p0, v0}, Lher/mod/HerMusicIsland$IslandView;->resolveTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_3
    const-string v1, "\u0421\u0435\u0439\u0447\u0430\u0441 \u0438\u0433\u0440\u0430\u0435\u0442"

    :cond_4
    invoke-virtual {p0, v3}, Lher/mod/HerMusicIsland$IslandView;->setVisibility(I)V

    invoke-static {v0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v2

    iget-boolean v3, v2, Lher/mod/HerTheme;->isDark:Z

    if-eqz v3, :cond_5

    const v3, -0x19eaeedc

    goto :goto_1

    :cond_5
    const v3, -0x14000001

    :goto_1
    if-eqz v4, :cond_6

    iget v5, v2, Lher/mod/HerTheme;->primaryAccent:I

    const v6, 0xffffff

    and-int/2addr v5, v6

    const/high16 v6, -0x67000000

    or-int/2addr v5, v6

    goto :goto_2

    :cond_6
    iget v5, v2, Lher/mod/HerTheme;->strokeSubtle:I

    :goto_2
    iget v6, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/4 v7, 0x2

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    const v7, 0x4479c000    # 999.0f

    iget v8, p0, Lher/mod/HerMusicIsland$IslandView;->d:F

    mul-float/2addr v8, v7

    invoke-static {v3, v5, v6, v8}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {p0, v3}, Lher/mod/HerMusicIsland$IslandView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getIslandAlphaPct(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v0, v3

    invoke-virtual {p0, v0}, Lher/mod/HerMusicIsland$IslandView;->setAlpha(F)V

    iget-object v0, p0, Lher/mod/HerMusicIsland$IslandView;->titleTv:Landroid/widget/TextView;

    iget v3, v2, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lher/mod/HerMusicIsland$IslandView;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lher/mod/HerMusicIsland$IslandView;->eq:Lher/mod/HerMusicIsland$EqualizerBars;

    iget v1, v2, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {v0, v4, p1, v1}, Lher/mod/HerMusicIsland$EqualizerBars;->setState(ZZI)V

    invoke-direct {p0}, Lher/mod/HerMusicIsland$IslandView;->reposition()V

    return-void

    :cond_7
    :goto_3
    invoke-virtual {p0, v2}, Lher/mod/HerMusicIsland$IslandView;->setVisibility(I)V

    return-void
.end method
