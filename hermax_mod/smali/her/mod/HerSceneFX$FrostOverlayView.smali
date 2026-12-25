.class final Lher/mod/HerSceneFX$FrostOverlayView;
.super Landroid/view/View;
.source "HerSceneFX.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerSceneFX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "FrostOverlayView"
.end annotation


# instance fields
.field private alphaPct:I

.field private blG:Landroid/graphics/RadialGradient;

.field private brG:Landroid/graphics/RadialGradient;

.field private final branchP:Landroid/graphics/Paint;

.field private final frostPaths:Landroid/graphics/Path;

.field private lastH:I

.field private lastW:I

.field private final p:Landroid/graphics/Paint;

.field private tlG:Landroid/graphics/RadialGradient;

.field private trG:Landroid/graphics/RadialGradient;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$FrostOverlayView;->p:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$FrostOverlayView;->branchP:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lher/mod/HerSceneFX$FrostOverlayView;->frostPaths:Landroid/graphics/Path;

    const/4 p1, -0x1

    iput p1, p0, Lher/mod/HerSceneFX$FrostOverlayView;->lastW:I

    iput p1, p0, Lher/mod/HerSceneFX$FrostOverlayView;->lastH:I

    const/16 p1, 0x44

    iput p1, p0, Lher/mod/HerSceneFX$FrostOverlayView;->alphaPct:I

    iget-object p1, p0, Lher/mod/HerSceneFX$FrostOverlayView;->branchP:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/HerSceneFX$FrostOverlayView;->branchP:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    invoke-virtual {p0}, Lher/mod/HerSceneFX$FrostOverlayView;->reloadConfig()V

    return-void
.end method

.method private ensureBuilt(IIF)V
    .locals 25

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    iget v3, v0, Lher/mod/HerSceneFX$FrostOverlayView;->lastW:I

    if-ne v1, v3, :cond_0

    iget v3, v0, Lher/mod/HerSceneFX$FrostOverlayView;->lastH:I

    if-ne v2, v3, :cond_0

    return-void

    :cond_0
    iput v1, v0, Lher/mod/HerSceneFX$FrostOverlayView;->lastW:I

    iput v2, v0, Lher/mod/HerSceneFX$FrostOverlayView;->lastH:I

    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3ed70a3d    # 0.42f

    mul-float v8, v3, v4

    const v3, 0x22b9dcf8

    const v4, 0xb9dcf8

    const v5, 0x55dceeff

    filled-new-array {v5, v3, v4}, [I

    move-result-object v9

    const/4 v3, 0x3

    new-array v10, v3, [F

    fill-array-data v10, :array_0

    new-instance v5, Landroid/graphics/RadialGradient;

    const/4 v7, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v5, v0, Lher/mod/HerSceneFX$FrostOverlayView;->tlG:Landroid/graphics/RadialGradient;

    new-instance v5, Landroid/graphics/RadialGradient;

    int-to-float v6, v1

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move v1, v6

    iput-object v5, v0, Lher/mod/HerSceneFX$FrostOverlayView;->trG:Landroid/graphics/RadialGradient;

    new-instance v5, Landroid/graphics/RadialGradient;

    int-to-float v7, v2

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v5, v0, Lher/mod/HerSceneFX$FrostOverlayView;->blG:Landroid/graphics/RadialGradient;

    new-instance v5, Landroid/graphics/RadialGradient;

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v6, v1

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v5, v0, Lher/mod/HerSceneFX$FrostOverlayView;->brG:Landroid/graphics/RadialGradient;

    iget-object v1, v0, Lher/mod/HerSceneFX$FrostOverlayView;->frostPaths:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    new-instance v1, Ljava/util/Random;

    const-wide/32 v4, 0xf2057

    invoke-direct {v1, v4, v5}, Ljava/util/Random;-><init>(J)V

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x4

    if-ge v4, v5, :cond_7

    rem-int/lit8 v5, v4, 0x2

    const/4 v8, 0x0

    if-nez v5, :cond_1

    move v9, v8

    goto :goto_1

    :cond_1
    move v9, v6

    :goto_1
    const/4 v10, 0x2

    if-ge v4, v10, :cond_2

    goto :goto_2

    :cond_2
    move v8, v7

    :goto_2
    const/high16 v11, -0x40800000    # -1.0f

    if-nez v5, :cond_3

    const/high16 v5, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_3
    move v5, v11

    :goto_3
    if-ge v4, v10, :cond_4

    const/high16 v11, 0x3f800000    # 1.0f

    :cond_4
    const/4 v10, 0x0

    :goto_4
    const/4 v13, 0x5

    if-ge v10, v13, :cond_6

    int-to-float v13, v10

    const v14, 0x3e8f5c29    # 0.28f

    mul-float/2addr v13, v14

    const v14, 0x3e0f5c29    # 0.14f

    add-float/2addr v13, v14

    const v14, 0x3fc8f5c3    # 1.57f

    mul-float/2addr v13, v14

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v14

    const/high16 v15, 0x42580000    # 54.0f

    mul-float/2addr v14, v15

    const/high16 v15, 0x42280000    # 42.0f

    add-float/2addr v14, v15

    mul-float v14, v14, p3

    float-to-double v2, v13

    move/from16 v16, v13

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    double-to-float v12, v12

    mul-float/2addr v12, v14

    mul-float/2addr v12, v5

    add-float/2addr v12, v9

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v14

    mul-float/2addr v2, v11

    add-float/2addr v2, v8

    iget-object v3, v0, Lher/mod/HerSceneFX$FrostOverlayView;->frostPaths:Landroid/graphics/Path;

    invoke-virtual {v3, v9, v8}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v3, v0, Lher/mod/HerSceneFX$FrostOverlayView;->frostPaths:Landroid/graphics/Path;

    invoke-virtual {v3, v12, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const/4 v3, 0x1

    :goto_5
    const/4 v15, 0x3

    if-gt v3, v15, :cond_5

    int-to-float v13, v3

    const v17, 0x3e851eb8    # 0.26f

    mul-float v13, v13, v17

    sub-float v17, v12, v9

    mul-float v17, v17, v13

    add-float v15, v9, v17

    sub-float v17, v2, v8

    mul-float v17, v17, v13

    move-object/from16 v18, v1

    add-float v1, v8, v17

    const v17, 0x3e75c28f    # 0.24f

    mul-float v17, v17, v14

    const v19, 0x3ecccccd    # 0.4f

    mul-float v13, v13, v19

    sub-float v13, p2, v13

    mul-float v17, v17, v13

    const v19, 0x3f147ae1    # 0.58f

    add-float v13, v16, v19

    move/from16 v20, v2

    sub-float v2, v16, v19

    move/from16 v19, v3

    iget-object v3, v0, Lher/mod/HerSceneFX$FrostOverlayView;->frostPaths:Landroid/graphics/Path;

    invoke-virtual {v3, v15, v1}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v3, v0, Lher/mod/HerSceneFX$FrostOverlayView;->frostPaths:Landroid/graphics/Path;

    move/from16 v21, v4

    move/from16 v22, v5

    float-to-double v4, v13

    move-wide/from16 v23, v4

    invoke-static/range {v23 .. v24}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float v4, v4, v17

    mul-float v4, v4, v22

    add-float/2addr v4, v15

    move v13, v6

    invoke-static/range {v23 .. v24}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float v5, v5, v17

    mul-float/2addr v5, v11

    add-float/2addr v5, v1

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v3, v0, Lher/mod/HerSceneFX$FrostOverlayView;->frostPaths:Landroid/graphics/Path;

    invoke-virtual {v3, v15, v1}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v3, v0, Lher/mod/HerSceneFX$FrostOverlayView;->frostPaths:Landroid/graphics/Path;

    float-to-double v4, v2

    move v2, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float v0, v0, v17

    mul-float v0, v0, v22

    add-float/2addr v15, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    mul-float v0, v0, v17

    mul-float/2addr v0, v11

    add-float v1, v2, v0

    invoke-virtual {v3, v15, v1}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v3, v19, 0x1

    move-object/from16 v0, p0

    move v6, v13

    move-object/from16 v1, v18

    move/from16 v2, v20

    move/from16 v4, v21

    move/from16 v5, v22

    goto/16 :goto_5

    :cond_5
    move-object/from16 v18, v1

    move/from16 v21, v4

    move/from16 v22, v5

    move v13, v6

    add-int/lit8 v10, v10, 0x1

    const/4 v3, 0x3

    move-object/from16 v0, p0

    goto/16 :goto_4

    :cond_6
    move-object/from16 v18, v1

    move/from16 v21, v4

    move v13, v6

    add-int/lit8 v4, v21, 0x1

    const/4 v3, 0x3

    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_7
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3ef5c28f    # 0.48f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lher/mod/HerSceneFX$FrostOverlayView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lher/mod/HerLayoutEditor;->isFrostOn(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lher/mod/HerSceneFX$FrostOverlayView;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lher/mod/HerSceneFX$FrostOverlayView;->getHeight()I

    move-result v2

    if-lez v1, :cond_2

    if-gtz v2, :cond_1

    goto/16 :goto_0

    :cond_1
    invoke-virtual {v0}, Lher/mod/HerSceneFX$FrostOverlayView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    invoke-direct {v0, v1, v2, v3}, Lher/mod/HerSceneFX$FrostOverlayView;->ensureBuilt(IIF)V

    iget v4, v0, Lher/mod/HerSceneFX$FrostOverlayView;->alphaPct:I

    int-to-float v4, v4

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    iget-object v5, v0, Lher/mod/HerSceneFX$FrostOverlayView;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x437f0000    # 255.0f

    mul-float/2addr v6, v4

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v5, v0, Lher/mod/HerSceneFX$FrostOverlayView;->p:Landroid/graphics/Paint;

    iget-object v6, v0, Lher/mod/HerSceneFX$FrostOverlayView;->tlG:Landroid/graphics/RadialGradient;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v10, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v14, v10, v1

    int-to-float v2, v2

    mul-float v15, v2, v1

    iget-object v1, v0, Lher/mod/HerSceneFX$FrostOverlayView;->p:Landroid/graphics/Paint;

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v11, p1

    move-object/from16 v16, v1

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/HerSceneFX$FrostOverlayView;->p:Landroid/graphics/Paint;

    iget-object v5, v0, Lher/mod/HerSceneFX$FrostOverlayView;->trG:Landroid/graphics/RadialGradient;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v9, 0x0

    iget-object v12, v0, Lher/mod/HerSceneFX$FrostOverlayView;->p:Landroid/graphics/Paint;

    move-object/from16 v7, p1

    move v8, v14

    move v11, v15

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/HerSceneFX$FrostOverlayView;->p:Landroid/graphics/Paint;

    iget-object v5, v0, Lher/mod/HerSceneFX$FrostOverlayView;->blG:Landroid/graphics/RadialGradient;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v12, 0x0

    iget-object v1, v0, Lher/mod/HerSceneFX$FrostOverlayView;->p:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    move-object/from16 v16, v1

    move v13, v15

    move v15, v2

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v9, v13

    iget-object v1, v0, Lher/mod/HerSceneFX$FrostOverlayView;->p:Landroid/graphics/Paint;

    iget-object v2, v0, Lher/mod/HerSceneFX$FrostOverlayView;->brG:Landroid/graphics/RadialGradient;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v12, v0, Lher/mod/HerSceneFX$FrostOverlayView;->p:Landroid/graphics/Paint;

    move v11, v15

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/HerSceneFX$FrostOverlayView;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, v0, Lher/mod/HerSceneFX$FrostOverlayView;->branchP:Landroid/graphics/Paint;

    const/high16 v2, 0x42e60000    # 115.0f

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v2, v2, 0x18

    const v4, 0xe6f4ff

    or-int/2addr v2, v4

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lher/mod/HerSceneFX$FrostOverlayView;->branchP:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v3, v2

    const v2, 0x3f4ccccd    # 0.8f

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v0, Lher/mod/HerSceneFX$FrostOverlayView;->frostPaths:Landroid/graphics/Path;

    iget-object v2, v0, Lher/mod/HerSceneFX$FrostOverlayView;->branchP:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method reloadConfig()V
    .locals 1

    invoke-virtual {p0}, Lher/mod/HerSceneFX$FrostOverlayView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getFrostAlphaPct(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lher/mod/HerSceneFX$FrostOverlayView;->alphaPct:I

    invoke-virtual {p0}, Lher/mod/HerSceneFX$FrostOverlayView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->isFrostOn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p0, v0}, Lher/mod/HerSceneFX$FrostOverlayView;->setVisibility(I)V

    invoke-virtual {p0}, Lher/mod/HerSceneFX$FrostOverlayView;->invalidate()V

    return-void
.end method
