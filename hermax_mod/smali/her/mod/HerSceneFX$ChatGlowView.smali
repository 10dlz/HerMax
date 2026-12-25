.class final Lher/mod/HerSceneFX$ChatGlowView;
.super Landroid/view/View;
.source "HerSceneFX.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerSceneFX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ChatGlowView"
.end annotation


# instance fields
.field private botGrad:Landroid/graphics/LinearGradient;

.field private cachedBotCol:I

.field private cachedH:I

.field private cachedSpan:I

.field private cachedTopCol:I

.field private color:I

.field private garland:Z

.field private final gradPaint:Landroid/graphics/Paint;

.field private heightPct:I

.field private final hsv:[F

.field private mode:I

.field private multiColor:Z

.field private pos:I

.field private power:I

.field private previewMode:Z

.field private final renderer:Lher/mod/HerSceneFX$GarlandRenderer;

.field private startMs:J

.field private style:I

.field private topGrad:Landroid/graphics/LinearGradient;


# direct methods
.method static bridge synthetic -$$Nest$fputpreviewMode(Lher/mod/HerSceneFX$ChatGlowView;Z)V
    .locals 0

    iput-boolean p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->previewMode:Z

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 4

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->gradPaint:Landroid/graphics/Paint;

    new-instance p1, Lher/mod/HerSceneFX$GarlandRenderer;

    invoke-direct {p1}, Lher/mod/HerSceneFX$GarlandRenderer;-><init>()V

    iput-object p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->renderer:Lher/mod/HerSceneFX$GarlandRenderer;

    const/4 p1, 0x3

    new-array p1, p1, [F

    iput-object p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->hsv:[F

    sget-object p1, Lher/mod/HerSceneFX;->GLOW_PRESET_COLORS:[I

    const/4 v1, 0x0

    aget p1, p1, v1

    iput p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->color:I

    const/16 p1, 0x3a

    iput p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->power:I

    const/16 p1, 0x32

    iput p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->heightPct:I

    iput v1, p0, Lher/mod/HerSceneFX$ChatGlowView;->pos:I

    iput v0, p0, Lher/mod/HerSceneFX$ChatGlowView;->mode:I

    iput v1, p0, Lher/mod/HerSceneFX$ChatGlowView;->style:I

    iput-boolean v0, p0, Lher/mod/HerSceneFX$ChatGlowView;->garland:Z

    iput-boolean v0, p0, Lher/mod/HerSceneFX$ChatGlowView;->multiColor:Z

    iput-boolean v1, p0, Lher/mod/HerSceneFX$ChatGlowView;->previewMode:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lher/mod/HerSceneFX$ChatGlowView;->startMs:J

    const/4 p1, -0x1

    iput p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->cachedH:I

    iput p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->cachedSpan:I

    iput v1, p0, Lher/mod/HerSceneFX$ChatGlowView;->cachedTopCol:I

    iput v1, p0, Lher/mod/HerSceneFX$ChatGlowView;->cachedBotCol:I

    invoke-virtual {p0}, Lher/mod/HerSceneFX$ChatGlowView;->reloadConfig()V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 32

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lher/mod/HerSceneFX$ChatGlowView;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Lher/mod/HerSceneFX$ChatGlowView;->getHeight()I

    move-result v1

    if-lez v3, :cond_17

    if-gtz v1, :cond_0

    goto/16 :goto_c

    :cond_0
    invoke-virtual {v0}, Lher/mod/HerSceneFX$ChatGlowView;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v13}, Lher/mod/HerSceneFX;->isGlowEnabled(Landroid/content/Context;)Z

    move-result v2

    iget-boolean v4, v0, Lher/mod/HerSceneFX$ChatGlowView;->garland:Z

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_2

    iget-boolean v4, v0, Lher/mod/HerSceneFX$ChatGlowView;->previewMode:Z

    if-nez v4, :cond_1

    invoke-static {v13}, Lher/mod/HerSceneFX;->isGarlandTopOn(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_2

    :cond_1
    move v4, v6

    goto :goto_0

    :cond_2
    move v4, v5

    :goto_0
    if-nez v2, :cond_3

    if-nez v4, :cond_3

    return-void

    :cond_3
    invoke-virtual {v0}, Lher/mod/HerSceneFX$ChatGlowView;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    iget-wide v10, v0, Lher/mod/HerSceneFX$ChatGlowView;->startMs:J

    sub-long/2addr v8, v10

    long-to-float v8, v8

    const/high16 v9, 0x447a0000    # 1000.0f

    div-float/2addr v8, v9

    iget v9, v0, Lher/mod/HerSceneFX$ChatGlowView;->mode:I

    if-nez v9, :cond_4

    if-eqz v4, :cond_5

    :cond_4
    invoke-static {v13}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v9

    if-nez v9, :cond_5

    invoke-virtual {v0}, Lher/mod/HerSceneFX$ChatGlowView;->isAttachedToWindow()Z

    move-result v9

    if-eqz v9, :cond_5

    move v12, v6

    goto :goto_1

    :cond_5
    move v12, v5

    :goto_1
    iget v9, v0, Lher/mod/HerSceneFX$ChatGlowView;->color:I

    iget v10, v0, Lher/mod/HerSceneFX$ChatGlowView;->mode:I

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v14, 0x2

    if-ne v10, v14, :cond_6

    iget-object v9, v0, Lher/mod/HerSceneFX$ChatGlowView;->hsv:[F

    const/high16 v10, 0x41e00000    # 28.0f

    mul-float/2addr v10, v8

    const/high16 v15, 0x43b40000    # 360.0f

    rem-float/2addr v10, v15

    aput v10, v9, v5

    iget-object v5, v0, Lher/mod/HerSceneFX$ChatGlowView;->hsv:[F

    const v9, 0x3f3851ec    # 0.72f

    aput v9, v5, v6

    iget-object v5, v0, Lher/mod/HerSceneFX$ChatGlowView;->hsv:[F

    aput v11, v5, v14

    iget-object v5, v0, Lher/mod/HerSceneFX$ChatGlowView;->hsv:[F

    invoke-static {v5}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v9

    :cond_6
    const/high16 v5, 0x42c80000    # 100.0f

    if-eqz v2, :cond_10

    iget v2, v0, Lher/mod/HerSceneFX$ChatGlowView;->mode:I

    if-ne v2, v6, :cond_7

    const v2, 0x3fb33333    # 1.4f

    mul-float/2addr v2, v8

    move v10, v12

    float-to-double v11, v2

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v2, v11

    const v11, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v11

    const v11, 0x3f4ccccd    # 0.8f

    add-float/2addr v2, v11

    goto :goto_2

    :cond_7
    move v10, v12

    const/high16 v2, 0x3f800000    # 1.0f

    :goto_2
    iget-boolean v11, v0, Lher/mod/HerSceneFX$ChatGlowView;->previewMode:Z

    if-eqz v11, :cond_8

    const/high16 v11, 0x43110000    # 145.0f

    goto :goto_3

    :cond_8
    const/high16 v11, 0x42980000    # 76.0f

    :goto_3
    iget v12, v0, Lher/mod/HerSceneFX$ChatGlowView;->power:I

    int-to-float v12, v12

    div-float/2addr v12, v5

    move/from16 v16, v5

    iget-boolean v5, v0, Lher/mod/HerSceneFX$ChatGlowView;->previewMode:Z

    if-eqz v5, :cond_9

    const/high16 v5, 0x42ec0000    # 118.0f

    goto :goto_4

    :cond_9
    const/high16 v5, 0x42780000    # 62.0f

    :goto_4
    mul-float/2addr v12, v5

    mul-float/2addr v12, v2

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const v5, 0xffffff

    and-int/2addr v5, v9

    int-to-float v9, v1

    iget v11, v0, Lher/mod/HerSceneFX$ChatGlowView;->heightPct:I

    int-to-float v11, v11

    div-float v11, v11, v16

    mul-float/2addr v11, v9

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    const/high16 v12, -0x12000000

    or-int/2addr v12, v5

    iget v15, v0, Lher/mod/HerSceneFX$ChatGlowView;->cachedH:I

    if-ne v15, v1, :cond_b

    iget v15, v0, Lher/mod/HerSceneFX$ChatGlowView;->cachedSpan:I

    if-ne v15, v11, :cond_b

    iget v15, v0, Lher/mod/HerSceneFX$ChatGlowView;->cachedTopCol:I

    if-eq v15, v12, :cond_a

    goto :goto_5

    :cond_a
    move/from16 v25, v1

    move/from16 v19, v9

    goto :goto_6

    :cond_b
    :goto_5
    iput v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->cachedH:I

    iput v11, v0, Lher/mod/HerSceneFX$ChatGlowView;->cachedSpan:I

    iput v12, v0, Lher/mod/HerSceneFX$ChatGlowView;->cachedTopCol:I

    iput v12, v0, Lher/mod/HerSceneFX$ChatGlowView;->cachedBotCol:I

    new-instance v17, Landroid/graphics/LinearGradient;

    int-to-float v15, v11

    const/high16 v18, 0x44000000    # 512.0f

    or-int v6, v5, v18

    filled-new-array {v12, v6, v5}, [I

    move-result-object v22

    const/4 v14, 0x3

    move/from16 v25, v1

    new-array v1, v14, [F

    fill-array-data v1, :array_0

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v23, v1

    move/from16 v21, v15

    invoke-direct/range {v17 .. v24}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v1, v17

    iput-object v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->topGrad:Landroid/graphics/LinearGradient;

    new-instance v17, Landroid/graphics/LinearGradient;

    sub-int v1, v25, v11

    int-to-float v1, v1

    filled-new-array {v12, v6, v5}, [I

    move-result-object v22

    new-array v5, v14, [F

    fill-array-data v5, :array_1

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v21, v1

    move-object/from16 v23, v5

    move/from16 v19, v9

    invoke-direct/range {v17 .. v24}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v1, v17

    iput-object v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->botGrad:Landroid/graphics/LinearGradient;

    :goto_6
    iget-object v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->gradPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->pos:I

    if-eqz v1, :cond_c

    iget v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->pos:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_d

    :cond_c
    iget-object v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->gradPaint:Landroid/graphics/Paint;

    iget-object v2, v0, Lher/mod/HerSceneFX$ChatGlowView;->topGrad:Landroid/graphics/LinearGradient;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v1, v3

    int-to-float v2, v11

    iget-object v5, v0, Lher/mod/HerSceneFX$ChatGlowView;->gradPaint:Landroid/graphics/Paint;

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v26, p1

    move/from16 v29, v1

    move/from16 v30, v2

    move-object/from16 v31, v5

    invoke-virtual/range {v26 .. v31}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_d
    iget v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->pos:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_e

    iget v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->pos:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_f

    :cond_e
    iget-object v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->gradPaint:Landroid/graphics/Paint;

    iget-object v2, v0, Lher/mod/HerSceneFX$ChatGlowView;->botGrad:Landroid/graphics/LinearGradient;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    sub-int v1, v25, v11

    int-to-float v1, v1

    int-to-float v2, v3

    iget-object v5, v0, Lher/mod/HerSceneFX$ChatGlowView;->gradPaint:Landroid/graphics/Paint;

    const/16 v18, 0x0

    move-object/from16 v17, p1

    move/from16 v20, v2

    move-object/from16 v22, v5

    move/from16 v21, v19

    move/from16 v19, v1

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_f
    iget-object v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->gradPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_7

    :cond_10
    move/from16 v16, v5

    move v10, v12

    :goto_7
    if-eqz v4, :cond_14

    iget v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->pos:I

    if-eqz v1, :cond_12

    iget v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->pos:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_12

    iget-boolean v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->previewMode:Z

    if-eqz v1, :cond_11

    goto :goto_8

    :cond_11
    move v12, v10

    goto :goto_a

    :cond_12
    :goto_8
    iget-boolean v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->previewMode:Z

    if-eqz v1, :cond_13

    const/high16 v11, 0x3f800000    # 1.0f

    goto :goto_9

    :cond_13
    invoke-static {v13}, Lher/mod/HerLayoutEditor;->getGarlandScalePct(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    div-float v11, v1, v16

    :goto_9
    iget-object v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->renderer:Lher/mod/HerSceneFX$GarlandRenderer;

    iget v6, v0, Lher/mod/HerSceneFX$ChatGlowView;->color:I

    move v2, v7

    iget v7, v0, Lher/mod/HerSceneFX$ChatGlowView;->mode:I

    move v5, v8

    iget v8, v0, Lher/mod/HerSceneFX$ChatGlowView;->power:I

    iget-boolean v9, v0, Lher/mod/HerSceneFX$ChatGlowView;->multiColor:Z

    move v12, v10

    iget v10, v0, Lher/mod/HerSceneFX$ChatGlowView;->style:I

    mul-float/2addr v11, v2

    const/4 v4, 0x0

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v12}, Lher/mod/HerSceneFX$GarlandRenderer;->draw(Landroid/graphics/Canvas;IFFIIIZIFZ)V

    goto :goto_a

    :cond_14
    move v12, v10

    :goto_a
    if-eqz v12, :cond_16

    invoke-static {v13}, Lher/mod/HerLayoutEditor;->isEcoMode(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-wide/16 v1, 0x21

    invoke-virtual {v0, v1, v2}, Lher/mod/HerSceneFX$ChatGlowView;->postInvalidateDelayed(J)V

    goto :goto_b

    :cond_15
    invoke-virtual {v0}, Lher/mod/HerSceneFX$ChatGlowView;->postInvalidateOnAnimation()V

    :cond_16
    :goto_b
    return-void

    :cond_17
    :goto_c
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method reloadConfig()V
    .locals 4

    invoke-virtual {p0}, Lher/mod/HerSceneFX$ChatGlowView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGlowEnabled(Landroid/content/Context;)Z

    move-result v1

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandOn(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    iget-boolean v2, p0, Lher/mod/HerSceneFX$ChatGlowView;->previewMode:Z

    if-nez v2, :cond_0

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandTopOn(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    move v2, v3

    :goto_0
    if-nez v1, :cond_2

    if-nez v2, :cond_2

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lher/mod/HerSceneFX$ChatGlowView;->setVisibility(I)V

    return-void

    :cond_2
    invoke-virtual {p0, v3}, Lher/mod/HerSceneFX$ChatGlowView;->setVisibility(I)V

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGlowColor(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerSceneFX$ChatGlowView;->color:I

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGlowIntensity(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerSceneFX$ChatGlowView;->power:I

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGlowHeight(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerSceneFX$ChatGlowView;->heightPct:I

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGlowPos(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerSceneFX$ChatGlowView;->pos:I

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGlowMode(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerSceneFX$ChatGlowView;->mode:I

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGarlandStyle(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerSceneFX$ChatGlowView;->style:I

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandOn(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, p0, Lher/mod/HerSceneFX$ChatGlowView;->garland:Z

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandMulti(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lher/mod/HerSceneFX$ChatGlowView;->multiColor:Z

    invoke-virtual {p0}, Lher/mod/HerSceneFX$ChatGlowView;->invalidate()V

    return-void
.end method
