.class final Lher/mod/HerSceneFX$SnowView;
.super Landroid/view/View;
.source "HerSceneFX.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerSceneFX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SnowView"
.end annotation


# static fields
.field private static final MAX_FLAKES:I = 0x64


# instance fields
.field private clock:F

.field private count:I

.field private final falpha:[F

.field private final fcrystal:[Z

.field private final fphase:[F

.field private final fr:[F

.field private final fsway:[F

.field private final fvy:[F

.field private final fx:[F

.field private final fy:[F

.field private initialized:Z

.field private lastMs:J

.field private final linePaint:Landroid/graphics/Paint;

.field private final paint:Landroid/graphics/Paint;

.field private final rng:Ljava/util/Random;

.field private running:Z

.field private sizeMult:F

.field private speedMult:F

.field private styleMode:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x64

    new-array v0, p1, [F

    iput-object v0, p0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lher/mod/HerSceneFX$SnowView;->fy:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lher/mod/HerSceneFX$SnowView;->fr:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lher/mod/HerSceneFX$SnowView;->fvy:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lher/mod/HerSceneFX$SnowView;->fsway:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lher/mod/HerSceneFX$SnowView;->fphase:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lher/mod/HerSceneFX$SnowView;->falpha:[F

    new-array p1, p1, [Z

    iput-object p1, p0, Lher/mod/HerSceneFX$SnowView;->fcrystal:[Z

    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lher/mod/HerSceneFX$SnowView;->rng:Ljava/util/Random;

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$SnowView;->paint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$SnowView;->linePaint:Landroid/graphics/Paint;

    const/16 p1, 0x37

    iput p1, p0, Lher/mod/HerSceneFX$SnowView;->count:I

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lher/mod/HerSceneFX$SnowView;->speedMult:F

    iput p1, p0, Lher/mod/HerSceneFX$SnowView;->sizeMult:F

    const/4 p1, 0x0

    iput p1, p0, Lher/mod/HerSceneFX$SnowView;->styleMode:I

    iput-boolean p1, p0, Lher/mod/HerSceneFX$SnowView;->running:Z

    iput-boolean p1, p0, Lher/mod/HerSceneFX$SnowView;->initialized:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lher/mod/HerSceneFX$SnowView;->lastMs:J

    const/4 p1, 0x0

    iput p1, p0, Lher/mod/HerSceneFX$SnowView;->clock:F

    iget-object p1, p0, Lher/mod/HerSceneFX$SnowView;->paint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lher/mod/HerSceneFX$SnowView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lher/mod/HerSceneFX$SnowView;->linePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    invoke-virtual {p0}, Lher/mod/HerSceneFX$SnowView;->reloadConfig()V

    return-void
.end method

.method private seed(IIZ)V
    .locals 7

    invoke-virtual {p0}, Lher/mod/HerSceneFX$SnowView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x64

    const/4 v4, 0x1

    if-ge v2, v3, :cond_2

    iget-object v3, p0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    iget-object v5, p0, Lher/mod/HerSceneFX$SnowView;->rng:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    int-to-float v6, p1

    mul-float/2addr v5, v6

    aput v5, v3, v2

    iget-object v3, p0, Lher/mod/HerSceneFX$SnowView;->fy:[F

    iget-object v5, p0, Lher/mod/HerSceneFX$SnowView;->rng:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    if-eqz p3, :cond_0

    neg-float v5, v5

    int-to-float v6, p2

    mul-float/2addr v5, v6

    const v6, 0x3e4ccccd    # 0.2f

    goto :goto_1

    :cond_0
    int-to-float v6, p2

    :goto_1
    mul-float/2addr v5, v6

    aput v5, v3, v2

    iget-object v3, p0, Lher/mod/HerSceneFX$SnowView;->fr:[F

    iget-object v5, p0, Lher/mod/HerSceneFX$SnowView;->rng:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    const v6, 0x4039999a    # 2.9f

    mul-float/2addr v5, v6

    const v6, 0x3fcccccd    # 1.6f

    add-float/2addr v5, v6

    mul-float/2addr v5, v0

    aput v5, v3, v2

    iget-object v3, p0, Lher/mod/HerSceneFX$SnowView;->fvy:[F

    iget-object v5, p0, Lher/mod/HerSceneFX$SnowView;->rng:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    const/high16 v6, 0x42400000    # 48.0f

    mul-float/2addr v5, v6

    const/high16 v6, 0x41e00000    # 28.0f

    add-float/2addr v5, v6

    mul-float/2addr v5, v0

    aput v5, v3, v2

    iget-object v3, p0, Lher/mod/HerSceneFX$SnowView;->fsway:[F

    iget-object v5, p0, Lher/mod/HerSceneFX$SnowView;->rng:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    const/high16 v6, 0x41a00000    # 20.0f

    mul-float/2addr v5, v6

    const/high16 v6, 0x41200000    # 10.0f

    add-float/2addr v5, v6

    mul-float/2addr v5, v0

    aput v5, v3, v2

    iget-object v3, p0, Lher/mod/HerSceneFX$SnowView;->fphase:[F

    iget-object v5, p0, Lher/mod/HerSceneFX$SnowView;->rng:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    const v6, 0x40c90fd0

    mul-float/2addr v5, v6

    aput v5, v3, v2

    iget-object v3, p0, Lher/mod/HerSceneFX$SnowView;->falpha:[F

    iget-object v5, p0, Lher/mod/HerSceneFX$SnowView;->rng:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    const v6, 0x3f147ae1    # 0.58f

    mul-float/2addr v5, v6

    const v6, 0x3eb33333    # 0.35f

    add-float/2addr v5, v6

    aput v5, v3, v2

    iget-object v3, p0, Lher/mod/HerSceneFX$SnowView;->fcrystal:[Z

    rem-int/lit8 v5, v2, 0x3

    if-nez v5, :cond_1

    goto :goto_2

    :cond_1
    move v4, v1

    :goto_2
    aput-boolean v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_2
    iput-boolean v4, p0, Lher/mod/HerSceneFX$SnowView;->initialized:Z

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 25

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lher/mod/HerSceneFX$SnowView;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lher/mod/HerSceneFX$SnowView;->getHeight()I

    move-result v2

    if-lez v1, :cond_f

    if-lez v2, :cond_f

    invoke-virtual {v0}, Lher/mod/HerSceneFX$SnowView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lher/mod/HerSceneFX;->isSnowEnabled(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_a

    :cond_0
    iget-boolean v3, v0, Lher/mod/HerSceneFX$SnowView;->initialized:Z

    const/4 v4, 0x0

    if-nez v3, :cond_1

    invoke-direct {v0, v1, v2, v4}, Lher/mod/HerSceneFX$SnowView;->seed(IIZ)V

    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iget-wide v7, v0, Lher/mod/HerSceneFX$SnowView;->lastMs:J

    const-wide/16 v9, 0x0

    cmp-long v3, v7, v9

    if-nez v3, :cond_2

    const v3, 0x3c83126f    # 0.016f

    goto :goto_0

    :cond_2
    iget-wide v7, v0, Lher/mod/HerSceneFX$SnowView;->lastMs:J

    sub-long v7, v5, v7

    long-to-float v3, v7

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v3, v7

    const v7, 0x3a83126f    # 0.001f

    invoke-static {v7, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v7, 0x3d4ccccd    # 0.05f

    invoke-static {v7, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    :goto_0
    iput-wide v5, v0, Lher/mod/HerSceneFX$SnowView;->lastMs:J

    iget v5, v0, Lher/mod/HerSceneFX$SnowView;->clock:F

    add-float/2addr v5, v3

    iput v5, v0, Lher/mod/HerSceneFX$SnowView;->clock:F

    invoke-virtual {v0}, Lher/mod/HerSceneFX$SnowView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lher/mod/HerTheme;->resolveIsDark(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_3

    const v6, 0xdcebff

    goto :goto_1

    :cond_3
    const v6, 0xffffff

    :goto_1
    invoke-virtual {v0}, Lher/mod/HerSceneFX$SnowView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lher/mod/HerLayoutEditor;->getSnowAlphaPct(Landroid/content/Context;)I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x42c80000    # 100.0f

    div-float/2addr v7, v8

    iget-boolean v8, v0, Lher/mod/HerSceneFX$SnowView;->running:Z

    const/4 v9, 0x1

    if-eqz v8, :cond_4

    invoke-virtual {v0}, Lher/mod/HerSceneFX$SnowView;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v8

    if-nez v8, :cond_4

    invoke-virtual {v0}, Lher/mod/HerSceneFX$SnowView;->isAttachedToWindow()Z

    move-result v8

    if-eqz v8, :cond_4

    move v8, v9

    goto :goto_2

    :cond_4
    move v8, v4

    :goto_2
    move v10, v4

    :goto_3
    iget v11, v0, Lher/mod/HerSceneFX$SnowView;->count:I

    if-ge v10, v11, :cond_c

    if-eqz v8, :cond_7

    iget-object v11, v0, Lher/mod/HerSceneFX$SnowView;->fy:[F

    aget v12, v11, v10

    iget-object v13, v0, Lher/mod/HerSceneFX$SnowView;->fvy:[F

    aget v13, v13, v10

    iget v14, v0, Lher/mod/HerSceneFX$SnowView;->speedMult:F

    mul-float/2addr v13, v14

    mul-float/2addr v13, v3

    add-float/2addr v12, v13

    aput v12, v11, v10

    iget-object v11, v0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    aget v12, v11, v10

    iget v13, v0, Lher/mod/HerSceneFX$SnowView;->clock:F

    const v14, 0x3f933333    # 1.15f

    mul-float/2addr v13, v14

    iget-object v14, v0, Lher/mod/HerSceneFX$SnowView;->fphase:[F

    aget v14, v14, v10

    add-float/2addr v13, v14

    float-to-double v13, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v13, v13

    iget-object v14, v0, Lher/mod/HerSceneFX$SnowView;->fsway:[F

    aget v14, v14, v10

    mul-float/2addr v13, v14

    const v14, 0x3ee66666    # 0.45f

    mul-float/2addr v13, v14

    mul-float/2addr v13, v3

    add-float/2addr v12, v13

    aput v12, v11, v10

    iget-object v11, v0, Lher/mod/HerSceneFX$SnowView;->fy:[F

    aget v11, v11, v10

    int-to-float v12, v2

    const/high16 v13, 0x41a00000    # 20.0f

    add-float/2addr v12, v13

    cmpl-float v11, v11, v12

    if-lez v11, :cond_5

    iget-object v11, v0, Lher/mod/HerSceneFX$SnowView;->fy:[F

    iget-object v12, v0, Lher/mod/HerSceneFX$SnowView;->rng:Ljava/util/Random;

    invoke-virtual {v12}, Ljava/util/Random;->nextFloat()F

    move-result v12

    const/high16 v13, 0x41f00000    # 30.0f

    mul-float/2addr v12, v13

    const/high16 v13, -0x3ea00000    # -14.0f

    sub-float/2addr v13, v12

    aput v13, v11, v10

    iget-object v11, v0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    iget-object v12, v0, Lher/mod/HerSceneFX$SnowView;->rng:Ljava/util/Random;

    invoke-virtual {v12}, Ljava/util/Random;->nextFloat()F

    move-result v12

    int-to-float v13, v1

    mul-float/2addr v12, v13

    aput v12, v11, v10

    :cond_5
    iget-object v11, v0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    aget v11, v11, v10

    const/high16 v12, -0x3e800000    # -16.0f

    cmpg-float v11, v11, v12

    if-gez v11, :cond_6

    iget-object v11, v0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    int-to-float v12, v1

    const/high16 v13, 0x41400000    # 12.0f

    add-float/2addr v12, v13

    aput v12, v11, v10

    goto :goto_4

    :cond_6
    iget-object v11, v0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    aget v11, v11, v10

    int-to-float v12, v1

    const/high16 v13, 0x41800000    # 16.0f

    add-float/2addr v12, v13

    cmpl-float v11, v11, v12

    if-lez v11, :cond_7

    iget-object v11, v0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    const/high16 v12, -0x3ec00000    # -12.0f

    aput v12, v11, v10

    :cond_7
    :goto_4
    iget-object v11, v0, Lher/mod/HerSceneFX$SnowView;->falpha:[F

    aget v11, v11, v10

    if-nez v5, :cond_8

    const/high16 v12, 0x43430000    # 195.0f

    goto :goto_5

    :cond_8
    const/high16 v12, 0x43660000    # 230.0f

    :goto_5
    mul-float/2addr v11, v12

    mul-float/2addr v11, v7

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    const/16 v12, 0xc

    invoke-static {v12, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    const/16 v12, 0xff

    invoke-static {v12, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    iget-object v12, v0, Lher/mod/HerSceneFX$SnowView;->fr:[F

    aget v12, v12, v10

    iget v13, v0, Lher/mod/HerSceneFX$SnowView;->sizeMult:F

    mul-float/2addr v12, v13

    iget v13, v0, Lher/mod/HerSceneFX$SnowView;->styleMode:I

    if-eq v13, v9, :cond_a

    iget v13, v0, Lher/mod/HerSceneFX$SnowView;->styleMode:I

    const/4 v14, 0x2

    if-ne v13, v14, :cond_9

    iget-object v13, v0, Lher/mod/HerSceneFX$SnowView;->fcrystal:[Z

    aget-boolean v13, v13, v10

    if-eqz v13, :cond_9

    goto :goto_6

    :cond_9
    move v13, v4

    goto :goto_7

    :cond_a
    :goto_6
    move v13, v9

    :goto_7
    if-eqz v13, :cond_b

    iget-object v13, v0, Lher/mod/HerSceneFX$SnowView;->linePaint:Landroid/graphics/Paint;

    shl-int/lit8 v11, v11, 0x18

    or-int/2addr v11, v6

    invoke-virtual {v13, v11}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v11, v0, Lher/mod/HerSceneFX$SnowView;->linePaint:Landroid/graphics/Paint;

    const v13, 0x3eae147b    # 0.34f

    mul-float/2addr v13, v12

    const v14, 0x3f99999a    # 1.2f

    invoke-static {v14, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v11, 0x3fd33333    # 1.65f

    mul-float/2addr v12, v11

    const v11, 0x3f350481    # 0.7071f

    mul-float/2addr v11, v12

    iget-object v13, v0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    aget v13, v13, v10

    sub-float v15, v13, v12

    iget-object v13, v0, Lher/mod/HerSceneFX$SnowView;->fy:[F

    aget v16, v13, v10

    iget-object v13, v0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    aget v13, v13, v10

    add-float v17, v13, v12

    iget-object v13, v0, Lher/mod/HerSceneFX$SnowView;->fy:[F

    aget v18, v13, v10

    iget-object v13, v0, Lher/mod/HerSceneFX$SnowView;->linePaint:Landroid/graphics/Paint;

    move-object/from16 v14, p1

    move-object/from16 v19, v13

    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v13, v0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    aget v20, v13, v10

    iget-object v13, v0, Lher/mod/HerSceneFX$SnowView;->fy:[F

    aget v13, v13, v10

    sub-float v21, v13, v12

    iget-object v13, v0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    aget v22, v13, v10

    iget-object v13, v0, Lher/mod/HerSceneFX$SnowView;->fy:[F

    aget v13, v13, v10

    add-float v23, v13, v12

    iget-object v12, v0, Lher/mod/HerSceneFX$SnowView;->linePaint:Landroid/graphics/Paint;

    move-object/from16 v19, p1

    move-object/from16 v24, v12

    invoke-virtual/range {v19 .. v24}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v12, v0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    aget v12, v12, v10

    sub-float v20, v12, v11

    iget-object v12, v0, Lher/mod/HerSceneFX$SnowView;->fy:[F

    aget v12, v12, v10

    sub-float v21, v12, v11

    iget-object v12, v0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    aget v12, v12, v10

    add-float v22, v12, v11

    iget-object v12, v0, Lher/mod/HerSceneFX$SnowView;->fy:[F

    aget v12, v12, v10

    add-float v23, v12, v11

    iget-object v12, v0, Lher/mod/HerSceneFX$SnowView;->linePaint:Landroid/graphics/Paint;

    move-object/from16 v24, v12

    invoke-virtual/range {v19 .. v24}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v12, v0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    aget v12, v12, v10

    sub-float v20, v12, v11

    iget-object v12, v0, Lher/mod/HerSceneFX$SnowView;->fy:[F

    aget v12, v12, v10

    add-float v21, v12, v11

    iget-object v12, v0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    aget v12, v12, v10

    add-float v22, v12, v11

    iget-object v12, v0, Lher/mod/HerSceneFX$SnowView;->fy:[F

    aget v12, v12, v10

    sub-float v23, v12, v11

    iget-object v11, v0, Lher/mod/HerSceneFX$SnowView;->linePaint:Landroid/graphics/Paint;

    move-object/from16 v24, v11

    invoke-virtual/range {v19 .. v24}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object/from16 v15, p1

    goto :goto_8

    :cond_b
    iget-object v13, v0, Lher/mod/HerSceneFX$SnowView;->paint:Landroid/graphics/Paint;

    shl-int/lit8 v11, v11, 0x18

    or-int/2addr v11, v6

    invoke-virtual {v13, v11}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v11, v0, Lher/mod/HerSceneFX$SnowView;->fx:[F

    aget v11, v11, v10

    iget-object v13, v0, Lher/mod/HerSceneFX$SnowView;->fy:[F

    aget v13, v13, v10

    iget-object v14, v0, Lher/mod/HerSceneFX$SnowView;->paint:Landroid/graphics/Paint;

    move-object/from16 v15, p1

    invoke-virtual {v15, v11, v13, v12, v14}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_8
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_3

    :cond_c
    if-eqz v8, :cond_e

    invoke-virtual {v0}, Lher/mod/HerSceneFX$SnowView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lher/mod/HerLayoutEditor;->isEcoMode(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_d

    const-wide/16 v1, 0x20

    invoke-virtual {v0, v1, v2}, Lher/mod/HerSceneFX$SnowView;->postInvalidateDelayed(J)V

    goto :goto_9

    :cond_d
    invoke-virtual {v0}, Lher/mod/HerSceneFX$SnowView;->postInvalidateOnAnimation()V

    :cond_e
    :goto_9
    return-void

    :cond_f
    :goto_a
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    if-lez p1, :cond_0

    if-lez p2, :cond_0

    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Lher/mod/HerSceneFX$SnowView;->seed(IIZ)V

    :cond_0
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 2

    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lher/mod/HerSceneFX$SnowView;->running:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lher/mod/HerSceneFX$SnowView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lher/mod/HerSceneFX$SnowView;->lastMs:J

    invoke-virtual {p0}, Lher/mod/HerSceneFX$SnowView;->postInvalidateOnAnimation()V

    :cond_0
    return-void
.end method

.method reloadConfig()V
    .locals 9

    invoke-virtual {p0}, Lher/mod/HerSceneFX$SnowView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "her_snow_density"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    const-string v3, "her_snow_speed"

    invoke-static {v0, v3, v2}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    const-string v4, "her_snow_size"

    invoke-static {v0, v4, v2}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    const-string v5, "her_snow_style"

    const/4 v6, 0x0

    invoke-static {v0, v5, v6}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    const-string v7, "her_snow_scope"

    invoke-static {v0, v7, v6}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v7

    if-lez v5, :cond_0

    invoke-static {v0}, Lher/mod/HerBadgePerks;->hasCrystalSnowPerk(Landroid/content/Context;)Z

    move-result v8

    if-nez v8, :cond_0

    move v5, v6

    :cond_0
    iput v5, p0, Lher/mod/HerSceneFX$SnowView;->styleMode:I

    const/4 v5, 0x2

    if-nez v1, :cond_1

    const/16 v1, 0x1c

    goto :goto_0

    :cond_1
    if-ne v1, v5, :cond_2

    const/16 v1, 0x5f

    goto :goto_0

    :cond_2
    const/16 v1, 0x37

    :goto_0
    iput v1, p0, Lher/mod/HerSceneFX$SnowView;->count:I

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v3, :cond_3

    const v3, 0x3f266666    # 0.65f

    goto :goto_1

    :cond_3
    if-ne v3, v5, :cond_4

    const v3, 0x3fd33333    # 1.65f

    goto :goto_1

    :cond_4
    move v3, v1

    :goto_1
    iput v3, p0, Lher/mod/HerSceneFX$SnowView;->speedMult:F

    if-nez v4, :cond_5

    const v1, 0x3f3851ec    # 0.72f

    goto :goto_2

    :cond_5
    if-ne v4, v5, :cond_6

    const v1, 0x3fb9999a    # 1.45f

    :cond_6
    :goto_2
    iput v1, p0, Lher/mod/HerSceneFX$SnowView;->sizeMult:F

    const/16 v1, 0x8

    if-ne v7, v2, :cond_7

    invoke-static {}, Lher/mod/HerSceneFX;->-$$Nest$sfgetonLoginScreen()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {p0, v1}, Lher/mod/HerSceneFX$SnowView;->setVisibility(I)V

    goto :goto_3

    :cond_7
    invoke-static {v0}, Lher/mod/HerSceneFX;->isSnowEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_8

    move v1, v6

    :cond_8
    invoke-virtual {p0, v1}, Lher/mod/HerSceneFX$SnowView;->setVisibility(I)V

    :goto_3
    invoke-virtual {p0}, Lher/mod/HerSceneFX$SnowView;->getWidth()I

    move-result v0

    if-lez v0, :cond_9

    invoke-virtual {p0}, Lher/mod/HerSceneFX$SnowView;->getHeight()I

    move-result v0

    if-lez v0, :cond_9

    invoke-virtual {p0}, Lher/mod/HerSceneFX$SnowView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lher/mod/HerSceneFX$SnowView;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1, v6}, Lher/mod/HerSceneFX$SnowView;->seed(IIZ)V

    :cond_9
    invoke-virtual {p0}, Lher/mod/HerSceneFX$SnowView;->invalidate()V

    return-void
.end method

.method setRunning(Z)V
    .locals 2

    iput-boolean p1, p0, Lher/mod/HerSceneFX$SnowView;->running:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lher/mod/HerSceneFX$SnowView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lher/mod/HerSceneFX$SnowView;->lastMs:J

    invoke-virtual {p0}, Lher/mod/HerSceneFX$SnowView;->postInvalidateOnAnimation()V

    :cond_0
    return-void
.end method
