.class final Lher/mod/HerMusicIsland$EqualizerBars;
.super Landroid/view/View;
.source "HerMusicIsland.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerMusicIsland;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "EqualizerBars"
.end annotation


# instance fields
.field private accent:I

.field private active:Z

.field private final d:F

.field private final p:Landroid/graphics/Paint;

.field private playing:Z


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerMusicIsland$EqualizerBars;->p:Landroid/graphics/Paint;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lher/mod/HerMusicIsland$EqualizerBars;->playing:Z

    iput-boolean v0, p0, Lher/mod/HerMusicIsland$EqualizerBars;->active:Z

    const v0, -0x324a01

    iput v0, p0, Lher/mod/HerMusicIsland$EqualizerBars;->accent:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lher/mod/HerMusicIsland$EqualizerBars;->d:F

    iget-object p1, p0, Lher/mod/HerMusicIsland$EqualizerBars;->p:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lher/mod/HerMusicIsland$EqualizerBars;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lher/mod/HerMusicIsland$EqualizerBars;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    cmpg-float v4, v1, v3

    if-lez v4, :cond_7

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    long-to-float v3, v3

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v3, v4

    const v4, 0x40133333    # 2.3f

    iget v5, v0, Lher/mod/HerMusicIsland$EqualizerBars;->d:F

    mul-float/2addr v5, v4

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    div-float/2addr v1, v5

    iget-object v5, v0, Lher/mod/HerMusicIsland$EqualizerBars;->p:Landroid/graphics/Paint;

    iget-boolean v6, v0, Lher/mod/HerMusicIsland$EqualizerBars;->playing:Z

    if-eqz v6, :cond_1

    iget v6, v0, Lher/mod/HerMusicIsland$EqualizerBars;->accent:I

    goto :goto_0

    :cond_1
    iget v6, v0, Lher/mod/HerMusicIsland$EqualizerBars;->accent:I

    const v7, 0xffffff

    and-int/2addr v6, v7

    const/high16 v7, -0x78000000

    or-int/2addr v6, v7

    :goto_0
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v5, 0x0

    :goto_1
    const/4 v6, 0x4

    if-ge v5, v6, :cond_4

    int-to-float v6, v5

    mul-float v7, v1, v6

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float v9, v1, v8

    add-float/2addr v7, v9

    iget-boolean v9, v0, Lher/mod/HerMusicIsland$EqualizerBars;->playing:Z

    if-eqz v9, :cond_2

    const v9, 0x3f666666    # 0.9f

    mul-float/2addr v9, v6

    const v10, 0x40666666    # 3.6f

    add-float/2addr v9, v10

    mul-float/2addr v9, v3

    const v10, 0x3f933333    # 1.15f

    mul-float/2addr v6, v10

    add-float/2addr v9, v6

    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v6, v9

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v9, 0x3f3851ec    # 0.72f

    mul-float/2addr v6, v9

    const v9, 0x3e8f5c29    # 0.28f

    add-float/2addr v6, v9

    goto :goto_3

    :cond_2
    rem-int/lit8 v6, v5, 0x2

    if-nez v6, :cond_3

    const v6, 0x3e0f5c29    # 0.14f

    goto :goto_2

    :cond_3
    const v6, 0x3d23d70a    # 0.04f

    :goto_2
    const v9, 0x3e6147ae    # 0.22f

    add-float/2addr v6, v9

    :goto_3
    const/high16 v9, 0x40400000    # 3.0f

    iget v10, v0, Lher/mod/HerMusicIsland$EqualizerBars;->d:F

    mul-float/2addr v10, v9

    const v9, 0x3f5c28f6    # 0.86f

    mul-float/2addr v9, v2

    mul-float/2addr v9, v6

    invoke-static {v10, v9}, Ljava/lang/Math;->max(FF)F

    move-result v6

    sub-float v9, v2, v6

    mul-float v12, v9, v8

    mul-float v15, v4, v8

    sub-float v11, v7, v15

    add-float v13, v7, v15

    add-float v14, v12, v6

    iget-object v6, v0, Lher/mod/HerMusicIsland$EqualizerBars;->p:Landroid/graphics/Paint;

    move/from16 v16, v15

    move-object/from16 v10, p1

    move-object/from16 v17, v6

    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    iget-boolean v1, v0, Lher/mod/HerMusicIsland$EqualizerBars;->playing:Z

    if-eqz v1, :cond_6

    iget-boolean v1, v0, Lher/mod/HerMusicIsland$EqualizerBars;->active:Z

    if-eqz v1, :cond_6

    invoke-virtual {v0}, Lher/mod/HerMusicIsland$EqualizerBars;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v0}, Lher/mod/HerMusicIsland$EqualizerBars;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lher/mod/HerLayoutEditor;->isEcoMode(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-wide/16 v1, 0x40

    goto :goto_4

    :cond_5
    const-wide/16 v1, 0x20

    :goto_4
    invoke-virtual {v0, v1, v2}, Lher/mod/HerMusicIsland$EqualizerBars;->postInvalidateDelayed(J)V

    :cond_6
    return-void

    :cond_7
    :goto_5
    return-void
.end method

.method setState(ZZI)V
    .locals 0

    iput-boolean p1, p0, Lher/mod/HerMusicIsland$EqualizerBars;->playing:Z

    iput-boolean p2, p0, Lher/mod/HerMusicIsland$EqualizerBars;->active:Z

    iput p3, p0, Lher/mod/HerMusicIsland$EqualizerBars;->accent:I

    invoke-virtual {p0}, Lher/mod/HerMusicIsland$EqualizerBars;->invalidate()V

    return-void
.end method
