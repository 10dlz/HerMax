.class final Lher/mod/ModGlass$GlassBarDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "ModGlass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModGlass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GlassBarDrawable"
.end annotation


# instance fields
.field private final ctrl:Lher/mod/ModGlass$DockController;

.field private final dirtyOut:Landroid/graphics/Rect;

.field private final fillPaint:Landroid/graphics/Paint;

.field private final haloRect:Landroid/graphics/RectF;

.field private final lensFillPaint:Landroid/graphics/Paint;

.field private final lensSpecPaint:Landroid/graphics/Paint;

.field private final rimPaint:Landroid/graphics/Paint;

.field private final shadowHaloPaint:Landroid/graphics/Paint;

.field private final sheenPaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Lher/mod/ModGlass$DockController;)V
    .locals 2

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->fillPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->sheenPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->rimPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->shadowHaloPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->lensFillPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->lensSpecPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->haloRect:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->dirtyOut:Landroid/graphics/Rect;

    iput-object p1, p0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object p1, p0, Lher/mod/ModGlass$GlassBarDrawable;->fillPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/ModGlass$GlassBarDrawable;->sheenPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/ModGlass$GlassBarDrawable;->rimPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/ModGlass$GlassBarDrawable;->shadowHaloPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/ModGlass$GlassBarDrawable;->lensFillPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/ModGlass$GlassBarDrawable;->lensSpecPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v2, v2, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v3, v3, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    if-eqz v2, :cond_18

    if-nez v3, :cond_0

    goto/16 :goto_14

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lher/mod/ModGlass$GlassBarDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    if-lez v5, :cond_17

    if-gtz v4, :cond_1

    goto/16 :goto_13

    :cond_1
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v6, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    invoke-virtual {v6, v5, v4}, Lher/mod/ModGlass$DockController;->updateGeometry(II)Z

    move-result v4

    iget-object v5, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v5, v5, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v6

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v6, v7

    iget-object v8, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v8, v8, Lher/mod/ModGlass$DockController;->style:I

    const/16 v9, 0x16

    const/4 v10, 0x2

    if-ne v8, v10, :cond_3

    iget-object v8, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v8, v8, Lher/mod/ModGlass$DockController;->cardAlpha:I

    const/16 v11, 0xf0

    invoke-static {v11, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/16 v11, 0xce

    invoke-static {v11, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    iget v11, v2, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static {v11, v8}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v11

    iget-boolean v12, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v12, :cond_2

    const/16 v12, 0x14

    const/16 v13, 0x1e

    invoke-static {v8, v12, v9, v13}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    goto :goto_0

    :cond_2
    const/16 v12, 0xf5

    const/16 v13, 0xfa

    const/16 v14, 0xf3

    invoke-static {v8, v14, v12, v13}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    :goto_0
    const v12, 0x3e99999a    # 0.3f

    invoke-static {v8, v11, v12}, Lher/mod/ModGlass;->access$200(IIF)I

    move-result v8

    goto :goto_1

    :cond_3
    iget v8, v2, Lher/mod/ModPrefs$Palette;->surface:I

    iget-object v11, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v11, v11, Lher/mod/ModGlass$DockController;->cardAlpha:I

    const/16 v12, 0xc6

    invoke-static {v12, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    invoke-static {v8, v11}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v8

    :goto_1
    iget-object v11, v0, Lher/mod/ModGlass$GlassBarDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v8, v0, Lher/mod/ModGlass$GlassBarDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v6, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v8, v0, Lher/mod/ModGlass$GlassBarDrawable;->sheenPaint:Landroid/graphics/Paint;

    new-instance v15, Landroid/graphics/LinearGradient;

    iget v13, v5, Landroid/graphics/RectF;->top:F

    iget v14, v5, Landroid/graphics/RectF;->bottom:F

    iget-boolean v11, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v11, :cond_4

    const v11, 0x26ffffff

    goto :goto_2

    :cond_4
    const v11, 0x62ffffff

    :goto_2
    iget-boolean v12, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v12, :cond_5

    const v12, 0x6ffffff

    goto :goto_3

    :cond_5
    const v12, 0xaffffff

    :goto_3
    iget-boolean v7, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v7, :cond_6

    const v7, 0x10ffffff

    goto :goto_4

    :cond_6
    const v7, 0x24dce4f2

    :goto_4
    filled-new-array {v11, v12, v7}, [I

    move-result-object v16

    const/4 v7, 0x3

    new-array v12, v7, [F

    fill-array-data v12, :array_0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/16 v19, 0x0

    move-object v11, v15

    move-object/from16 v20, v12

    move/from16 v12, v17

    move/from16 v17, v14

    move/from16 v14, v19

    move-object v9, v15

    move/from16 v15, v17

    move-object/from16 v17, v20

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v8, v0, Lher/mod/ModGlass$GlassBarDrawable;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v6, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v8, v0, Lher/mod/ModGlass$GlassBarDrawable;->sheenPaint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v8, v0, Lher/mod/ModGlass$GlassBarDrawable;->rimPaint:Landroid/graphics/Paint;

    iget-object v11, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v11, v11, Lher/mod/ModGlass$DockController;->style:I

    if-ne v11, v10, :cond_7

    const v11, 0x3f933333    # 1.15f

    goto :goto_5

    :cond_7
    const/high16 v11, 0x3f800000    # 1.0f

    :goto_5
    invoke-static {v3, v11}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v11

    invoke-virtual {v8, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v8, v0, Lher/mod/ModGlass$GlassBarDrawable;->rimPaint:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/LinearGradient;

    iget v13, v5, Landroid/graphics/RectF;->top:F

    iget v14, v5, Landroid/graphics/RectF;->bottom:F

    iget-boolean v15, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v15, :cond_8

    const v15, 0x58ffffff

    goto :goto_6

    :cond_8
    const/4 v15, -0x1

    :goto_6
    iget-boolean v10, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v10, :cond_9

    const v10, 0x16ffffff

    goto :goto_7

    :cond_9
    const v10, 0x45b8c4da

    :goto_7
    iget-boolean v12, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v12, :cond_a

    const v12, 0x2cffffff

    goto :goto_8

    :cond_a
    const v12, 0x76ffffff

    :goto_8
    filled-new-array {v15, v10, v12}, [I

    move-result-object v25

    new-array v10, v7, [F

    fill-array-data v10, :array_1

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v21, 0x0

    const/16 v23, 0x0

    move-object/from16 v20, v11

    move/from16 v22, v13

    move/from16 v24, v14

    move-object/from16 v26, v10

    invoke-direct/range {v20 .. v27}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v8, v0, Lher/mod/ModGlass$GlassBarDrawable;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v6, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v5, v0, Lher/mod/ModGlass$GlassBarDrawable;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    if-nez v4, :cond_b

    return-void

    :cond_b
    iget-object v4, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v4, v4, Lher/mod/ModGlass$DockController;->lift:F

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget-object v5, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v5, v5, Lher/mod/ModGlass$DockController;->style:I

    const/high16 v6, 0x41e00000    # 28.0f

    const/high16 v8, 0x42000000    # 32.0f

    const/4 v10, 0x2

    if-ne v5, v10, :cond_e

    const v5, 0x3ca3d70a    # 0.02f

    cmpl-float v5, v4, v5

    if-lez v5, :cond_e

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-static {v3, v5}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v3

    mul-float/2addr v3, v4

    iget-object v5, v0, Lher/mod/ModGlass$GlassBarDrawable;->haloRect:Landroid/graphics/RectF;

    iget-object v10, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v10, v10, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->left:F

    sub-float/2addr v10, v3

    iget-object v11, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v11, v11, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->top:F

    const v12, 0x3ee66666    # 0.45f

    mul-float/2addr v12, v3

    sub-float/2addr v11, v12

    iget-object v13, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v13, v13, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->right:F

    add-float/2addr v13, v3

    iget-object v14, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v14, v14, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->bottom:F

    const v15, 0x3f59999a    # 0.85f

    mul-float/2addr v3, v15

    add-float/2addr v14, v3

    invoke-virtual {v5, v10, v11, v13, v14}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->shadowHaloPaint:Landroid/graphics/Paint;

    iget-boolean v5, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v5, :cond_c

    const/high16 v5, 0x42400000    # 48.0f

    goto :goto_9

    :cond_c
    move v5, v6

    :goto_9
    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/16 v10, 0xc

    const/16 v11, 0xa

    const/16 v13, 0x16

    invoke-static {v5, v11, v10, v13}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->haloRect:Landroid/graphics/RectF;

    iget-object v5, v0, Lher/mod/ModGlass$GlassBarDrawable;->haloRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float/2addr v5, v10

    iget-object v13, v0, Lher/mod/ModGlass$GlassBarDrawable;->haloRect:Landroid/graphics/RectF;

    invoke-virtual {v13}, Landroid/graphics/RectF;->height()F

    move-result v13

    mul-float/2addr v13, v10

    iget-object v10, v0, Lher/mod/ModGlass$GlassBarDrawable;->shadowHaloPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5, v13, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->haloRect:Landroid/graphics/RectF;

    invoke-virtual {v3, v12, v12}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->shadowHaloPaint:Landroid/graphics/Paint;

    iget-boolean v5, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v5, :cond_d

    const/high16 v5, 0x42580000    # 54.0f

    goto :goto_a

    :cond_d
    move v5, v8

    :goto_a
    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/16 v10, 0x8

    const/16 v12, 0x12

    invoke-static {v5, v10, v11, v12}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->haloRect:Landroid/graphics/RectF;

    iget-object v5, v0, Lher/mod/ModGlass$GlassBarDrawable;->haloRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float/2addr v5, v10

    iget-object v11, v0, Lher/mod/ModGlass$GlassBarDrawable;->haloRect:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v11

    mul-float/2addr v11, v10

    iget-object v10, v0, Lher/mod/ModGlass$GlassBarDrawable;->shadowHaloPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5, v11, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_e
    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v3, v3, Lher/mod/ModGlass$DockController;->style:I

    const/4 v5, 0x2

    if-ne v3, v5, :cond_11

    iget-boolean v3, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v3, :cond_f

    const v3, 0x20ffffff

    goto :goto_b

    :cond_f
    const v3, 0x1c8b97b8

    :goto_b
    iget-boolean v5, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v5, :cond_10

    const v5, 0x30ffffff

    goto :goto_c

    :cond_10
    const v5, 0x4effffff    # 2.1474835E9f

    :goto_c
    iget-object v10, v0, Lher/mod/ModGlass$GlassBarDrawable;->lensFillPaint:Landroid/graphics/Paint;

    invoke-static {v3, v5, v4}, Lher/mod/ModGlass;->access$200(IIF)I

    move-result v3

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_f

    :cond_11
    iget v3, v2, Lher/mod/ModPrefs$Palette;->accent:I

    iget-boolean v5, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v5, :cond_12

    const/16 v5, 0x34

    goto :goto_d

    :cond_12
    const/16 v5, 0x26

    :goto_d
    invoke-static {v3, v5}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v3

    iget v5, v2, Lher/mod/ModPrefs$Palette;->accent:I

    iget-boolean v10, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v10, :cond_13

    const/16 v10, 0x4e

    goto :goto_e

    :cond_13
    const/16 v10, 0x3e

    :goto_e
    invoke-static {v5, v10}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v5

    iget-object v10, v0, Lher/mod/ModGlass$GlassBarDrawable;->lensFillPaint:Landroid/graphics/Paint;

    invoke-static {v3, v5, v4}, Lher/mod/ModGlass;->access$200(IIF)I

    move-result v3

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setColor(I)V

    :goto_f
    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v3, v3, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget-object v5, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v5, v5, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget-object v10, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v10, v10, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget-object v11, v0, Lher/mod/ModGlass$GlassBarDrawable;->lensFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5, v10, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v3, v3, Lher/mod/ModGlass$DockController;->style:I

    const/4 v5, 0x2

    if-ne v3, v5, :cond_15

    iget-boolean v3, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v3, :cond_14

    const/high16 v3, 0x42480000    # 50.0f

    goto :goto_10

    :cond_14
    const/high16 v3, 0x42900000    # 72.0f

    :goto_10
    const/high16 v5, 0x42800000    # 64.0f

    mul-float/2addr v5, v4

    add-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    goto :goto_11

    :cond_15
    mul-float v3, v4, v8

    add-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    :goto_11
    iget-object v5, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v5, v5, Lher/mod/ModGlass$DockController;->style:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_16

    mul-float/2addr v8, v4

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v5

    goto :goto_12

    :cond_16
    const/4 v5, 0x0

    :goto_12
    iget-object v6, v0, Lher/mod/ModGlass$GlassBarDrawable;->lensSpecPaint:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    iget-object v10, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v10, v10, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget v12, v10, Landroid/graphics/RectF;->top:F

    iget-object v10, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v10, v10, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget v14, v10, Landroid/graphics/RectF;->bottom:F

    const/16 v10, 0xff

    invoke-static {v3, v10, v10, v10}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    const/high16 v11, 0x41200000    # 10.0f

    mul-float/2addr v4, v11

    const/high16 v11, 0x41000000    # 8.0f

    add-float/2addr v4, v11

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v4, v10, v10, v10}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    iget v10, v2, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v10}, Landroid/graphics/Color;->red(I)I

    move-result v10

    iget v11, v2, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v11}, Landroid/graphics/Color;->green(I)I

    move-result v11

    iget v2, v2, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    invoke-static {v5, v10, v11, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    filled-new-array {v3, v4, v2}, [I

    move-result-object v15

    new-array v2, v7, [F

    fill-array-data v2, :array_2

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v11, 0x0

    const/4 v13, 0x0

    move-object v10, v8

    move-object/from16 v16, v2

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget-object v2, v2, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v3, v3, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget-object v4, v0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

    iget v4, v4, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget-object v5, v0, Lher/mod/ModGlass$GlassBarDrawable;->lensSpecPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/ModGlass$GlassBarDrawable;->lensSpecPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    :cond_17
    :goto_13
    return-void

    :cond_18
    :goto_14
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3f051eb8    # 0.52f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getDirtyBounds()Landroid/graphics/Rect;
    .locals 6

    invoke-virtual {p0}, Lher/mod/ModGlass$GlassBarDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget-object v1, p0, Lher/mod/ModGlass$GlassBarDrawable;->ctrl:Lher/mod/ModGlass$DockController;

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
    iget-object v2, p0, Lher/mod/ModGlass$GlassBarDrawable;->dirtyOut:Landroid/graphics/Rect;

    iget v3, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v1

    iget v4, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v4, v1

    iget v5, v0, Landroid/graphics/Rect;->right:I

    add-int/2addr v5, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, v1

    invoke-virtual {v2, v3, v4, v5, v0}, Landroid/graphics/Rect;->set(IIII)V

    iget-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->dirtyOut:Landroid/graphics/Rect;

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
