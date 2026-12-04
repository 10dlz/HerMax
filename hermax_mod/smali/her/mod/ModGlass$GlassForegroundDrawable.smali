.class final Lher/mod/ModGlass$GlassForegroundDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "ModGlass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModGlass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GlassForegroundDrawable"
.end annotation


# instance fields
.field private final chromaPaint:Landroid/graphics/Paint;

.field private final ctrl:Lher/mod/ModGlass$DockController;

.field private final dirtyOut:Landroid/graphics/Rect;

.field private final domeGlazePaint:Landroid/graphics/Paint;

.field private final innerRect:Landroid/graphics/RectF;

.field private final innerRimPaint:Landroid/graphics/Paint;

.field private final sweepMatrix:Landroid/graphics/Matrix;


# direct methods
.method constructor <init>(Lher/mod/ModGlass$DockController;)V
    .locals 2

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/ModGlass$GlassForegroundDrawable;->domeGlazePaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/ModGlass$GlassForegroundDrawable;->chromaPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/ModGlass$GlassForegroundDrawable;->innerRimPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lher/mod/ModGlass$GlassForegroundDrawable;->innerRect:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lher/mod/ModGlass$GlassForegroundDrawable;->sweepMatrix:Landroid/graphics/Matrix;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lher/mod/ModGlass$GlassForegroundDrawable;->dirtyOut:Landroid/graphics/Rect;

    iput-object p1, p0, Lher/mod/ModGlass$GlassForegroundDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object p1, p0, Lher/mod/ModGlass$GlassForegroundDrawable;->domeGlazePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/ModGlass$GlassForegroundDrawable;->chromaPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/ModGlass$GlassForegroundDrawable;->innerRimPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v2, v2, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-object v3, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v3, v3, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    if-eqz v2, :cond_7

    if-eqz v3, :cond_7

    iget-object v4, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    invoke-virtual {v4}, Lher/mod/ModGlass$DockController;->isActive()Z

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v4, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v4, v4, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-lez v4, :cond_6

    iget-object v4, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v4, v4, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    cmpg-float v4, v4, v5

    if-gtz v4, :cond_1

    goto/16 :goto_3

    :cond_1
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v4, v4, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget-object v6, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v6, v6, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget-object v7, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v7, v7, Lher/mod/ModGlass$DockController;->lift:F

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v8, v7}, Ljava/lang/Math;->min(FF)F

    move-result v7

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget-object v7, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v7, v7, Lher/mod/ModGlass$DockController;->style:I

    const/4 v9, 0x2

    const/4 v10, 0x0

    if-ne v7, v9, :cond_5

    const v7, 0x3cf5c28f    # 0.03f

    cmpl-float v7, v5, v7

    const v9, 0x3f666666    # 0.9f

    if-lez v7, :cond_2

    iget-object v2, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->domeGlazePaint:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/LinearGradient;

    iget v13, v4, Landroid/graphics/RectF;->top:F

    iget v15, v4, Landroid/graphics/RectF;->bottom:F

    const/high16 v11, 0x42500000    # 52.0f

    mul-float/2addr v11, v5

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    const/16 v14, 0xff

    invoke-static {v11, v14, v14, v14}, Landroid/graphics/Color;->argb(IIII)I

    move-result v11

    const/high16 v19, 0x41c00000    # 24.0f

    mul-float v12, v5, v19

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v12, v14, v14, v14}, Landroid/graphics/Color;->argb(IIII)I

    move-result v12

    const v14, 0xffffff

    filled-new-array {v11, v14, v14, v12}, [I

    move-result-object v17

    const/4 v11, 0x4

    new-array v14, v11, [F

    fill-array-data v14, :array_0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/16 v20, 0x0

    move-object v11, v7

    move-object/from16 v21, v14

    const/16 v8, 0xff

    move/from16 v14, v20

    move-object/from16 v16, v17

    move-object/from16 v17, v21

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->domeGlazePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v6, v6, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->domeGlazePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v2, 0x43660000    # 230.0f

    mul-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v8, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    nop

    invoke-static {v2, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v11

    const/16 v7, 0x4e

    const/16 v12, 0xe0

    invoke-static {v2, v7, v12, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    const/16 v13, 0xb2

    const/16 v14, 0x7e

    invoke-static {v2, v13, v14, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v13

    int-to-float v14, v2

    const v15, 0x3f59999a    # 0.85f

    mul-float/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    const/16 v15, 0xf4

    const/16 v10, 0xd6

    invoke-static {v14, v8, v15, v10}, Landroid/graphics/Color;->argb(IIII)I

    move-result v14

    const/16 v10, 0xa2

    const/16 v15, 0x3e

    invoke-static {v2, v8, v10, v15}, Landroid/graphics/Color;->argb(IIII)I

    move-result v15

    const/16 v10, 0x52

    invoke-static {v2, v10, v12, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v10

    invoke-static {v2, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v17

    move v12, v7

    const v2, 0x3f59999a    # 0.85f

    move/from16 v16, v10

    filled-new-array/range {v11 .. v17}, [I

    move-result-object v7

    const/4 v10, 0x7

    new-array v10, v10, [F

    fill-array-data v10, :array_1

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v11

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v12

    new-instance v13, Landroid/graphics/SweepGradient;

    invoke-direct {v13, v11, v12, v7, v10}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    iget-object v7, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->sweepMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v7}, Landroid/graphics/Matrix;->reset()V

    iget-object v7, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->sweepMatrix:Landroid/graphics/Matrix;

    iget-object v10, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v10, v10, Lher/mod/ModGlass$DockController;->pos:F

    const/high16 v14, 0x3fc00000    # 1.5f

    sub-float/2addr v10, v14

    mul-float v10, v10, v19

    const/high16 v14, -0x3d4c0000    # -90.0f

    add-float/2addr v10, v14

    invoke-virtual {v7, v10, v11, v12}, Landroid/graphics/Matrix;->setRotate(FFF)V

    iget-object v7, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->sweepMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v13, v7}, Landroid/graphics/SweepGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    iget-object v7, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->chromaPaint:Landroid/graphics/Paint;

    const v10, 0x3faccccd    # 1.35f

    mul-float v11, v5, v9

    add-float/2addr v11, v10

    invoke-static {v3, v11}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v10

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v7, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->chromaPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v7, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->chromaPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v6, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v7, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->chromaPaint:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-static {v3, v9}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v7

    iget-object v9, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->innerRect:Landroid/graphics/RectF;

    iget v10, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v10, v7

    iget v11, v4, Landroid/graphics/RectF;->top:F

    add-float/2addr v11, v7

    iget v12, v4, Landroid/graphics/RectF;->right:F

    sub-float/2addr v12, v7

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, v7

    invoke-virtual {v9, v10, v11, v12, v4}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v4, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->innerRimPaint:Landroid/graphics/Paint;

    invoke-static {v3, v2}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->innerRimPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    iget-object v4, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->innerRect:Landroid/graphics/RectF;

    iget v11, v4, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->innerRect:Landroid/graphics/RectF;

    iget v13, v4, Landroid/graphics/RectF;->bottom:F

    const/high16 v4, 0x43110000    # 145.0f

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v4, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v14

    const v15, 0xffffff

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object v9, v3

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->innerRect:Landroid/graphics/RectF;

    sub-float/2addr v6, v7

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget-object v5, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->innerRimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->innerRimPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_2

    :cond_2
    iget-object v5, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->chromaPaint:Landroid/graphics/Paint;

    invoke-static {v3, v9}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v3, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->chromaPaint:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    iget v9, v4, Landroid/graphics/RectF;->top:F

    iget v11, v4, Landroid/graphics/RectF;->bottom:F

    iget-boolean v7, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v7, :cond_3

    const v7, 0x38ffffff

    goto :goto_0

    :cond_3
    const v7, 0x70ffffff

    :goto_0
    move v12, v7

    iget-boolean v2, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v2, :cond_4

    const v2, 0xcffffff

    goto :goto_1

    :cond_4
    const v2, 0x22687898

    :goto_1
    move v13, v2

    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v8, 0x0

    const/4 v10, 0x0

    move-object v7, v5

    invoke-direct/range {v7 .. v14}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->chromaPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v6, v6, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->chromaPaint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_2

    :cond_5
    move-object v7, v10

    iget-object v8, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->chromaPaint:Landroid/graphics/Paint;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v3, v9}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v3, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->chromaPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->chromaPaint:Landroid/graphics/Paint;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->accent:I

    const/high16 v7, 0x42880000    # 68.0f

    mul-float/2addr v5, v7

    const/high16 v7, 0x42780000    # 62.0f

    add-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v2, v5}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lher/mod/ModGlass$GlassForegroundDrawable;->chromaPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v6, v6, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :goto_2
    return-void

    :cond_6
    :goto_3
    return-void

    :cond_7
    :goto_4
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3e8f5c29    # 0.28f
        0x3f47ae14    # 0.78f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3e0f5c29    # 0.14f
        0x3ea3d70a    # 0.32f
        0x3f000000    # 0.5f
        0x3f2e147b    # 0.68f
        0x3f59999a    # 0.85f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getDirtyBounds()Landroid/graphics/Rect;
    .locals 6

    invoke-virtual {p0}, Lher/mod/ModGlass$GlassForegroundDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget-object v1, p0, Lher/mod/ModGlass$GlassForegroundDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v1, v1, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v1, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    goto :goto_0

    :cond_0
    const/16 v1, 0x2a

    :goto_0
    iget-object v2, p0, Lher/mod/ModGlass$GlassForegroundDrawable;->dirtyOut:Landroid/graphics/Rect;

    iget v3, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v1

    iget v4, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v4, v1

    iget v5, v0, Landroid/graphics/Rect;->right:I

    add-int/2addr v5, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, v1

    invoke-virtual {v2, v3, v4, v5, v0}, Landroid/graphics/Rect;->set(IIII)V

    iget-object v0, p0, Lher/mod/ModGlass$GlassForegroundDrawable;->dirtyOut:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
