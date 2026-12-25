.class final Lher/mod/HerSceneFX$EmbersView;
.super Landroid/view/View;
.source "HerSceneFX.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerSceneFX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "EmbersView"
.end annotation


# static fields
.field private static final COUNT:I = 0x1c


# instance fields
.field private alphaPct:I

.field private clock:F

.field private final ea:[F

.field private final ep:[F

.field private final er:[F

.field private final evy:[F

.field private final ex:[F

.field private final ey:[F

.field private final glowP:Landroid/graphics/Paint;

.field private hearthGrad:Landroid/graphics/LinearGradient;

.field private init:Z

.field private lastH:I

.field private lastMs:J

.field private final p:Landroid/graphics/Paint;

.field private final rng:Ljava/util/Random;

.field private running:Z


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x1c

    new-array v0, p1, [F

    iput-object v0, p0, Lher/mod/HerSceneFX$EmbersView;->ex:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lher/mod/HerSceneFX$EmbersView;->ey:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lher/mod/HerSceneFX$EmbersView;->evy:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lher/mod/HerSceneFX$EmbersView;->er:[F

    new-array v0, p1, [F

    iput-object v0, p0, Lher/mod/HerSceneFX$EmbersView;->ep:[F

    new-array p1, p1, [F

    iput-object p1, p0, Lher/mod/HerSceneFX$EmbersView;->ea:[F

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$EmbersView;->p:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$EmbersView;->glowP:Landroid/graphics/Paint;

    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lher/mod/HerSceneFX$EmbersView;->rng:Ljava/util/Random;

    const/4 p1, -0x1

    iput p1, p0, Lher/mod/HerSceneFX$EmbersView;->lastH:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lher/mod/HerSceneFX$EmbersView;->running:Z

    iput-boolean p1, p0, Lher/mod/HerSceneFX$EmbersView;->init:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lher/mod/HerSceneFX$EmbersView;->lastMs:J

    const/4 p1, 0x0

    iput p1, p0, Lher/mod/HerSceneFX$EmbersView;->clock:F

    const/16 p1, 0x50

    iput p1, p0, Lher/mod/HerSceneFX$EmbersView;->alphaPct:I

    invoke-virtual {p0}, Lher/mod/HerSceneFX$EmbersView;->reloadConfig()V

    return-void
.end method

.method private seed(IIF)V
    .locals 5

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x1c

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lher/mod/HerSceneFX$EmbersView;->ex:[F

    iget-object v2, p0, Lher/mod/HerSceneFX$EmbersView;->rng:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    int-to-float v3, p1

    mul-float/2addr v2, v3

    aput v2, v1, v0

    iget-object v1, p0, Lher/mod/HerSceneFX$EmbersView;->ey:[F

    int-to-float v2, p2

    iget-object v3, p0, Lher/mod/HerSceneFX$EmbersView;->rng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    mul-float/2addr v3, v2

    const v4, 0x3ed70a3d    # 0.42f

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    aput v2, v1, v0

    iget-object v1, p0, Lher/mod/HerSceneFX$EmbersView;->evy:[F

    iget-object v2, p0, Lher/mod/HerSceneFX$EmbersView;->rng:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const/high16 v3, 0x42300000    # 44.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x41c00000    # 24.0f

    add-float/2addr v2, v3

    mul-float/2addr v2, p3

    aput v2, v1, v0

    iget-object v1, p0, Lher/mod/HerSceneFX$EmbersView;->er:[F

    iget-object v2, p0, Lher/mod/HerSceneFX$EmbersView;->rng:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const v3, 0x400ccccd    # 2.2f

    mul-float/2addr v2, v3

    const v3, 0x3f8ccccd    # 1.1f

    add-float/2addr v2, v3

    mul-float/2addr v2, p3

    aput v2, v1, v0

    iget-object v1, p0, Lher/mod/HerSceneFX$EmbersView;->ep:[F

    iget-object v2, p0, Lher/mod/HerSceneFX$EmbersView;->rng:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const v3, 0x40c90e56    # 6.283f

    mul-float/2addr v2, v3

    aput v2, v1, v0

    iget-object v1, p0, Lher/mod/HerSceneFX$EmbersView;->ea:[F

    iget-object v2, p0, Lher/mod/HerSceneFX$EmbersView;->rng:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lher/mod/HerSceneFX$EmbersView;->init:Z

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lher/mod/HerSceneFX$EmbersView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lher/mod/HerLayoutEditor;->isEmbersOn(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lher/mod/HerSceneFX$EmbersView;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lher/mod/HerSceneFX$EmbersView;->getHeight()I

    move-result v2

    if-lez v1, :cond_d

    if-gtz v2, :cond_1

    goto/16 :goto_5

    :cond_1
    invoke-virtual {v0}, Lher/mod/HerSceneFX$EmbersView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    iget-boolean v4, v0, Lher/mod/HerSceneFX$EmbersView;->init:Z

    if-nez v4, :cond_2

    invoke-direct {v0, v1, v2, v3}, Lher/mod/HerSceneFX$EmbersView;->seed(IIF)V

    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, v0, Lher/mod/HerSceneFX$EmbersView;->lastMs:J

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-nez v6, :cond_3

    const v6, 0x3c83126f    # 0.016f

    goto :goto_0

    :cond_3
    iget-wide v6, v0, Lher/mod/HerSceneFX$EmbersView;->lastMs:J

    sub-long v6, v4, v6

    long-to-float v6, v6

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v6, v7

    const v7, 0x3a83126f    # 0.001f

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    const v7, 0x3d4ccccd    # 0.05f

    invoke-static {v7, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    :goto_0
    iput-wide v4, v0, Lher/mod/HerSceneFX$EmbersView;->lastMs:J

    iget v4, v0, Lher/mod/HerSceneFX$EmbersView;->clock:F

    add-float/2addr v4, v6

    iput v4, v0, Lher/mod/HerSceneFX$EmbersView;->clock:F

    iget v4, v0, Lher/mod/HerSceneFX$EmbersView;->alphaPct:I

    int-to-float v4, v4

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    iget-boolean v5, v0, Lher/mod/HerSceneFX$EmbersView;->running:Z

    const/4 v7, 0x0

    if-eqz v5, :cond_4

    invoke-virtual {v0}, Lher/mod/HerSceneFX$EmbersView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {v0}, Lher/mod/HerSceneFX$EmbersView;->isAttachedToWindow()Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x1

    goto :goto_1

    :cond_4
    move v5, v7

    :goto_1
    int-to-float v10, v2

    const v8, 0x3e75c28f    # 0.24f

    mul-float v16, v10, v8

    iget-object v8, v0, Lher/mod/HerSceneFX$EmbersView;->hearthGrad:Landroid/graphics/LinearGradient;

    if-eqz v8, :cond_5

    iget v8, v0, Lher/mod/HerSceneFX$EmbersView;->lastH:I

    if-eq v8, v2, :cond_6

    :cond_5
    iput v2, v0, Lher/mod/HerSceneFX$EmbersView;->lastH:I

    new-instance v8, Landroid/graphics/LinearGradient;

    sub-float v12, v10, v16

    const v2, 0x18e8652b

    const v9, 0xe8652b

    const v11, 0x42ff9436

    filled-new-array {v11, v2, v9}, [I

    move-result-object v13

    const/4 v2, 0x3

    new-array v14, v2, [F

    fill-array-data v14, :array_0

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v8, v0, Lher/mod/HerSceneFX$EmbersView;->hearthGrad:Landroid/graphics/LinearGradient;

    :cond_6
    iget-object v2, v0, Lher/mod/HerSceneFX$EmbersView;->glowP:Landroid/graphics/Paint;

    iget-object v8, v0, Lher/mod/HerSceneFX$EmbersView;->hearthGrad:Landroid/graphics/LinearGradient;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lher/mod/HerSceneFX$EmbersView;->glowP:Landroid/graphics/Paint;

    const/high16 v8, 0x437f0000    # 255.0f

    mul-float/2addr v8, v4

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    sub-float v2, v10, v16

    int-to-float v11, v1

    iget-object v13, v0, Lher/mod/HerSceneFX$EmbersView;->glowP:Landroid/graphics/Paint;

    const/4 v9, 0x0

    move-object/from16 v8, p1

    move v12, v10

    move v10, v2

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v10, v12

    iget-object v1, v0, Lher/mod/HerSceneFX$EmbersView;->glowP:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    nop

    :goto_2
    const/16 v1, 0x1c

    if-ge v7, v1, :cond_a

    const v1, 0x3ef5c28f    # 0.48f

    if-eqz v5, :cond_7

    iget-object v2, v0, Lher/mod/HerSceneFX$EmbersView;->ey:[F

    aget v8, v2, v7

    iget-object v9, v0, Lher/mod/HerSceneFX$EmbersView;->evy:[F

    aget v9, v9, v7

    mul-float/2addr v9, v6

    sub-float/2addr v8, v9

    aput v8, v2, v7

    iget-object v2, v0, Lher/mod/HerSceneFX$EmbersView;->ex:[F

    aget v8, v2, v7

    iget v9, v0, Lher/mod/HerSceneFX$EmbersView;->clock:F

    const v12, 0x3fb33333    # 1.4f

    mul-float/2addr v9, v12

    iget-object v12, v0, Lher/mod/HerSceneFX$EmbersView;->ep:[F

    aget v12, v12, v7

    add-float/2addr v9, v12

    float-to-double v12, v9

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v9, v12

    const/high16 v12, 0x41900000    # 18.0f

    mul-float/2addr v9, v12

    mul-float/2addr v9, v3

    mul-float/2addr v9, v6

    add-float/2addr v8, v9

    aput v8, v2, v7

    iget-object v2, v0, Lher/mod/HerSceneFX$EmbersView;->ey:[F

    aget v2, v2, v7

    mul-float v8, v10, v1

    cmpg-float v2, v2, v8

    if-gez v2, :cond_7

    iget-object v2, v0, Lher/mod/HerSceneFX$EmbersView;->ey:[F

    iget-object v8, v0, Lher/mod/HerSceneFX$EmbersView;->rng:Ljava/util/Random;

    invoke-virtual {v8}, Ljava/util/Random;->nextFloat()F

    move-result v8

    const/high16 v9, 0x41a00000    # 20.0f

    mul-float/2addr v8, v9

    mul-float/2addr v8, v3

    add-float/2addr v8, v10

    aput v8, v2, v7

    iget-object v2, v0, Lher/mod/HerSceneFX$EmbersView;->ex:[F

    iget-object v8, v0, Lher/mod/HerSceneFX$EmbersView;->rng:Ljava/util/Random;

    invoke-virtual {v8}, Ljava/util/Random;->nextFloat()F

    move-result v8

    mul-float/2addr v8, v11

    aput v8, v2, v7

    :cond_7
    iget-object v2, v0, Lher/mod/HerSceneFX$EmbersView;->ey:[F

    aget v2, v2, v7

    mul-float/2addr v1, v10

    sub-float/2addr v2, v1

    const v1, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v10

    div-float/2addr v2, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v2, v0, Lher/mod/HerSceneFX$EmbersView;->ea:[F

    aget v2, v2, v7

    mul-float/2addr v2, v1

    const/high16 v1, 0x43610000    # 225.0f

    mul-float/2addr v2, v1

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    rem-int/lit8 v2, v7, 0x3

    if-nez v2, :cond_8

    const v2, 0xffe39e

    goto :goto_3

    :cond_8
    rem-int/lit8 v2, v7, 0x2

    if-nez v2, :cond_9

    const v2, 0xffb04c

    goto :goto_3

    :cond_9
    const v2, 0xff7b38

    :goto_3
    iget-object v8, v0, Lher/mod/HerSceneFX$EmbersView;->p:Landroid/graphics/Paint;

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v1, v2

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lher/mod/HerSceneFX$EmbersView;->ex:[F

    aget v1, v1, v7

    iget-object v2, v0, Lher/mod/HerSceneFX$EmbersView;->ey:[F

    aget v2, v2, v7

    iget-object v8, v0, Lher/mod/HerSceneFX$EmbersView;->er:[F

    aget v8, v8, v7

    iget-object v9, v0, Lher/mod/HerSceneFX$EmbersView;->p:Landroid/graphics/Paint;

    move-object/from16 v12, p1

    invoke-virtual {v12, v1, v2, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_2

    :cond_a
    if-eqz v5, :cond_c

    invoke-virtual {v0}, Lher/mod/HerSceneFX$EmbersView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lher/mod/HerLayoutEditor;->isEcoMode(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_b

    const-wide/16 v1, 0x21

    invoke-virtual {v0, v1, v2}, Lher/mod/HerSceneFX$EmbersView;->postInvalidateDelayed(J)V

    goto :goto_4

    :cond_b
    invoke-virtual {v0}, Lher/mod/HerSceneFX$EmbersView;->postInvalidateOnAnimation()V

    :cond_c
    :goto_4
    return-void

    :cond_d
    :goto_5
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method reloadConfig()V
    .locals 1

    invoke-virtual {p0}, Lher/mod/HerSceneFX$EmbersView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getEmbersAlphaPct(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lher/mod/HerSceneFX$EmbersView;->alphaPct:I

    invoke-virtual {p0}, Lher/mod/HerSceneFX$EmbersView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->isEmbersOn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p0, v0}, Lher/mod/HerSceneFX$EmbersView;->setVisibility(I)V

    invoke-virtual {p0}, Lher/mod/HerSceneFX$EmbersView;->invalidate()V

    return-void
.end method

.method setRunning(Z)V
    .locals 2

    iput-boolean p1, p0, Lher/mod/HerSceneFX$EmbersView;->running:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lher/mod/HerSceneFX$EmbersView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lher/mod/HerSceneFX$EmbersView;->lastMs:J

    invoke-virtual {p0}, Lher/mod/HerSceneFX$EmbersView;->postInvalidateOnAnimation()V

    :cond_0
    return-void
.end method
