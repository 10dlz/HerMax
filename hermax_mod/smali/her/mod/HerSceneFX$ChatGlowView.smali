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
.field private final bulbPaint:Landroid/graphics/Paint;

.field private color:I

.field private garland:Z

.field private final glintPaint:Landroid/graphics/Paint;

.field private final gradPaint:Landroid/graphics/Paint;

.field private final haloPaint:Landroid/graphics/Paint;

.field private heightPct:I

.field private final hsv:[F

.field private mode:I

.field private multiColor:Z

.field private pos:I

.field private power:I

.field private previewMode:Z

.field private final socketPaint:Landroid/graphics/Paint;

.field private startMs:J

.field private final wirePaint:Landroid/graphics/Paint;

.field private final wirePath:Landroid/graphics/Path;


# direct methods
.method static bridge synthetic -$$Nest$fputpreviewMode(Lher/mod/HerSceneFX$ChatGlowView;Z)V
    .locals 0

    iput-boolean p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->previewMode:Z

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->gradPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->wirePaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->socketPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->bulbPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->haloPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->glintPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->wirePath:Landroid/graphics/Path;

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

    iput-boolean v0, p0, Lher/mod/HerSceneFX$ChatGlowView;->garland:Z

    iput-boolean v0, p0, Lher/mod/HerSceneFX$ChatGlowView;->multiColor:Z

    iput-boolean v1, p0, Lher/mod/HerSceneFX$ChatGlowView;->previewMode:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lher/mod/HerSceneFX$ChatGlowView;->startMs:J

    iget-object p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->wirePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/HerSceneFX$ChatGlowView;->wirePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    invoke-virtual {p0}, Lher/mod/HerSceneFX$ChatGlowView;->reloadConfig()V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 27

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lher/mod/HerSceneFX$ChatGlowView;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lher/mod/HerSceneFX$ChatGlowView;->getHeight()I

    move-result v1

    if-lez v2, :cond_10

    if-gtz v1, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-virtual {v0}, Lher/mod/HerSceneFX$ChatGlowView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lher/mod/HerSceneFX;->isGlowEnabled(Landroid/content/Context;)Z

    move-result v4

    iget-boolean v5, v0, Lher/mod/HerSceneFX$ChatGlowView;->garland:Z

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v5, :cond_2

    iget-boolean v5, v0, Lher/mod/HerSceneFX$ChatGlowView;->previewMode:Z

    if-nez v5, :cond_1

    if-nez v4, :cond_1

    invoke-static {v3}, Lher/mod/HerSceneFX;->isGarlandTopOn(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_2

    :cond_1
    move v5, v7

    goto :goto_0

    :cond_2
    move v5, v6

    :goto_0
    if-nez v4, :cond_3

    if-nez v5, :cond_3

    return-void

    :cond_3
    invoke-virtual {v0}, Lher/mod/HerSceneFX$ChatGlowView;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v9, v8, Landroid/util/DisplayMetrics;->density:F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    iget-wide v12, v0, Lher/mod/HerSceneFX$ChatGlowView;->startMs:J

    sub-long/2addr v10, v12

    long-to-float v8, v10

    const/high16 v10, 0x447a0000    # 1000.0f

    div-float/2addr v8, v10

    iget v10, v0, Lher/mod/HerSceneFX$ChatGlowView;->mode:I

    if-nez v10, :cond_4

    if-eqz v5, :cond_5

    :cond_4
    invoke-static {v3}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v0}, Lher/mod/HerSceneFX$ChatGlowView;->isAttachedToWindow()Z

    move-result v3

    if-eqz v3, :cond_5

    move/from16 v17, v7

    goto :goto_1

    :cond_5
    move/from16 v17, v6

    :goto_1
    iget v3, v0, Lher/mod/HerSceneFX$ChatGlowView;->color:I

    iget v10, v0, Lher/mod/HerSceneFX$ChatGlowView;->mode:I

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x2

    if-ne v10, v12, :cond_6

    iget-object v3, v0, Lher/mod/HerSceneFX$ChatGlowView;->hsv:[F

    const/high16 v10, 0x41e00000    # 28.0f

    mul-float/2addr v10, v8

    const/high16 v13, 0x43b40000    # 360.0f

    rem-float/2addr v10, v13

    aput v10, v3, v6

    iget-object v3, v0, Lher/mod/HerSceneFX$ChatGlowView;->hsv:[F

    const v6, 0x3f3851ec    # 0.72f

    aput v6, v3, v7

    iget-object v3, v0, Lher/mod/HerSceneFX$ChatGlowView;->hsv:[F

    aput v11, v3, v12

    iget-object v3, v0, Lher/mod/HerSceneFX$ChatGlowView;->hsv:[F

    invoke-static {v3}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v3

    :cond_6
    if-eqz v4, :cond_b

    iget v6, v0, Lher/mod/HerSceneFX$ChatGlowView;->mode:I

    if-ne v6, v7, :cond_7

    const v6, 0x3fb33333    # 1.4f

    mul-float/2addr v6, v8

    float-to-double v10, v6

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v6, v10

    const v10, 0x3e6147ae    # 0.22f

    mul-float/2addr v6, v10

    const v10, 0x3f47ae14    # 0.78f

    add-float v11, v6, v10

    :cond_7
    iget v6, v0, Lher/mod/HerSceneFX$ChatGlowView;->power:I

    int-to-float v6, v6

    const/high16 v10, 0x42c80000    # 100.0f

    div-float/2addr v6, v10

    const/high16 v13, 0x43110000    # 145.0f

    mul-float/2addr v6, v13

    mul-float/2addr v6, v11

    const/high16 v11, 0x43390000    # 185.0f

    invoke-static {v11, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    int-to-float v11, v6

    const v13, 0x3ee147ae    # 0.44f

    mul-float/2addr v11, v13

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    const v13, 0xffffff

    and-int/2addr v3, v13

    int-to-float v13, v1

    iget v14, v0, Lher/mod/HerSceneFX$ChatGlowView;->heightPct:I

    int-to-float v14, v14

    div-float/2addr v14, v10

    mul-float/2addr v14, v13

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v10

    iget v14, v0, Lher/mod/HerSceneFX$ChatGlowView;->pos:I

    const/4 v7, 0x3

    if-eqz v14, :cond_9

    iget v14, v0, Lher/mod/HerSceneFX$ChatGlowView;->pos:I

    if-ne v14, v12, :cond_8

    goto :goto_2

    :cond_8
    move/from16 v26, v1

    goto :goto_3

    :cond_9
    :goto_2
    iget-object v14, v0, Lher/mod/HerSceneFX$ChatGlowView;->gradPaint:Landroid/graphics/Paint;

    new-instance v18, Landroid/graphics/LinearGradient;

    int-to-float v12, v10

    shl-int/lit8 v19, v6, 0x18

    or-int v15, v19, v3

    shl-int/lit8 v19, v11, 0x18

    move/from16 v26, v1

    or-int v1, v19, v3

    filled-new-array {v15, v1, v3}, [I

    move-result-object v23

    new-array v1, v7, [F

    fill-array-data v1, :array_0

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v24, v1

    move/from16 v22, v12

    invoke-direct/range {v18 .. v25}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v1, v18

    invoke-virtual {v14, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v1, v2

    iget-object v12, v0, Lher/mod/HerSceneFX$ChatGlowView;->gradPaint:Landroid/graphics/Paint;

    move-object/from16 v19, p1

    move-object/from16 v24, v12

    move/from16 v23, v22

    move/from16 v22, v1

    invoke-virtual/range {v19 .. v24}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->gradPaint:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :goto_3
    iget v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->pos:I

    const/4 v12, 0x1

    if-eq v1, v12, :cond_a

    iget v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->pos:I

    const/4 v12, 0x2

    if-ne v1, v12, :cond_b

    :cond_a
    iget-object v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->gradPaint:Landroid/graphics/Paint;

    new-instance v18, Landroid/graphics/LinearGradient;

    sub-int v10, v26, v10

    int-to-float v10, v10

    shl-int/lit8 v6, v6, 0x18

    or-int/2addr v6, v3

    shl-int/lit8 v11, v11, 0x18

    or-int/2addr v11, v3

    filled-new-array {v6, v11, v3}, [I

    move-result-object v23

    new-array v3, v7, [F

    fill-array-data v3, :array_1

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v19, 0x0

    const/16 v21, 0x0

    move-object/from16 v24, v3

    move/from16 v22, v10

    move/from16 v20, v13

    invoke-direct/range {v18 .. v25}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v3, v18

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v1, v2

    iget-object v3, v0, Lher/mod/HerSceneFX$ChatGlowView;->gradPaint:Landroid/graphics/Paint;

    move/from16 v18, v22

    move/from16 v22, v20

    move/from16 v20, v18

    move-object/from16 v18, p1

    move/from16 v21, v1

    move-object/from16 v23, v3

    invoke-virtual/range {v18 .. v23}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->gradPaint:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_b
    if-eqz v5, :cond_e

    iget v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->pos:I

    if-eqz v1, :cond_c

    iget v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->pos:I

    const/4 v12, 0x2

    if-eq v1, v12, :cond_c

    if-nez v4, :cond_e

    :cond_c
    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, v9

    invoke-virtual {v0}, Lher/mod/HerSceneFX$ChatGlowView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_d

    invoke-virtual {v0}, Lher/mod/HerSceneFX$ChatGlowView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    const v4, 0x7f610098

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_d

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_d

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v4

    if-lez v4, :cond_d

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v1

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    move v3, v1

    goto :goto_4

    :cond_d
    move v3, v1

    :goto_4
    iget v5, v0, Lher/mod/HerSceneFX$ChatGlowView;->color:I

    iget v6, v0, Lher/mod/HerSceneFX$ChatGlowView;->mode:I

    iget v7, v0, Lher/mod/HerSceneFX$ChatGlowView;->power:I

    move v4, v8

    iget-boolean v8, v0, Lher/mod/HerSceneFX$ChatGlowView;->multiColor:Z

    iget-object v10, v0, Lher/mod/HerSceneFX$ChatGlowView;->wirePaint:Landroid/graphics/Paint;

    iget-object v11, v0, Lher/mod/HerSceneFX$ChatGlowView;->socketPaint:Landroid/graphics/Paint;

    iget-object v12, v0, Lher/mod/HerSceneFX$ChatGlowView;->haloPaint:Landroid/graphics/Paint;

    iget-object v13, v0, Lher/mod/HerSceneFX$ChatGlowView;->bulbPaint:Landroid/graphics/Paint;

    iget-object v14, v0, Lher/mod/HerSceneFX$ChatGlowView;->glintPaint:Landroid/graphics/Paint;

    iget-object v15, v0, Lher/mod/HerSceneFX$ChatGlowView;->wirePath:Landroid/graphics/Path;

    iget-object v1, v0, Lher/mod/HerSceneFX$ChatGlowView;->hsv:[F

    move-object/from16 v16, v1

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v16}, Lher/mod/HerSceneFX;->-$$Nest$smdrawFestiveGarland(Landroid/graphics/Canvas;IFFIIIZFLandroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Path;[F)V

    :cond_e
    if-eqz v17, :cond_f

    const-wide/16 v1, 0x28

    invoke-virtual {v0, v1, v2}, Lher/mod/HerSceneFX$ChatGlowView;->postInvalidateDelayed(J)V

    :cond_f
    return-void

    :cond_10
    :goto_5
    return-void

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

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandOn(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, p0, Lher/mod/HerSceneFX$ChatGlowView;->garland:Z

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandMulti(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lher/mod/HerSceneFX$ChatGlowView;->multiColor:Z

    invoke-virtual {p0}, Lher/mod/HerSceneFX$ChatGlowView;->invalidate()V

    return-void
.end method
