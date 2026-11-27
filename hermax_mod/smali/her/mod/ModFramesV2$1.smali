.class Lher/mod/ModFramesV2$1;
.super Landroid/view/View;
.source "ModFramesV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModFramesV2;->makeFramePreviewView(Landroid/content/Context;II)Landroid/widget/FrameLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$colorIdx:I

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$pal:Lher/mod/ModPrefs$Palette;

.field final synthetic val$style:I


# direct methods
.method constructor <init>(Landroid/content/Context;ILher/mod/ModPrefs$Palette;Landroid/content/Context;I)V
    .locals 0

    .line 387
    iput p2, p0, Lher/mod/ModFramesV2$1;->val$style:I

    iput-object p3, p0, Lher/mod/ModFramesV2$1;->val$pal:Lher/mod/ModPrefs$Palette;

    iput-object p4, p0, Lher/mod/ModFramesV2$1;->val$ctx:Landroid/content/Context;

    iput p5, p0, Lher/mod/ModFramesV2$1;->val$colorIdx:I

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    .line 390
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 391
    invoke-virtual/range {p0 .. p0}, Lher/mod/ModFramesV2$1;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lher/mod/ModFramesV2$1;->getHeight()I

    move-result v2

    .line 392
    const/4 v3, 0x4

    if-le v1, v3, :cond_4

    if-gt v2, v3, :cond_0

    goto/16 :goto_1

    .line 393
    :cond_0
    int-to-float v6, v1

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v4, v6, v3

    int-to-float v5, v2

    mul-float/2addr v3, v5

    .line 394
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    .line 396
    nop

    .line 397
    iget v2, v0, Lher/mod/ModFramesV2$1;->val$style:I

    invoke-static {v2}, Lher/mod/ModFramesV2;->access$000(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 398
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 399
    iget v8, v0, Lher/mod/ModFramesV2$1;->val$style:I

    const v9, 0x3ee66666    # 0.45f

    mul-float/2addr v9, v1

    invoke-static {v8, v9, v4, v3}, Lher/mod/ModFramesV2;->getShapePath(IFFF)Landroid/graphics/Path;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    goto :goto_0

    .line 397
    :cond_1
    const/4 v2, -0x1

    .line 403
    :goto_0
    new-instance v15, Landroid/graphics/Paint;

    const/4 v14, 0x1

    invoke-direct {v15, v14}, Landroid/graphics/Paint;-><init>(I)V

    .line 404
    new-instance v13, Landroid/graphics/LinearGradient;

    iget-object v8, v0, Lher/mod/ModFramesV2$1;->val$pal:Lher/mod/ModPrefs$Palette;

    iget v12, v8, Lher/mod/ModPrefs$Palette;->accentSoft:I

    iget-object v8, v0, Lher/mod/ModFramesV2$1;->val$pal:Lher/mod/ModPrefs$Palette;

    iget v8, v8, Lher/mod/ModPrefs$Palette;->accent:I

    const/16 v9, 0x8c

    invoke-static {v8, v9}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v16

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v8, v13

    move v11, v6

    move/from16 v18, v12

    move v12, v5

    move-object/from16 v19, v13

    move/from16 v13, v18

    move/from16 v14, v16

    move/from16 v16, v2

    move-object v2, v15

    move-object/from16 v15, v17

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v8, v19

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 405
    const v8, 0x3eeb851f    # 0.46f

    mul-float/2addr v8, v1

    invoke-virtual {v7, v4, v3, v8, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 408
    new-instance v8, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v8, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 409
    iget-object v2, v0, Lher/mod/ModFramesV2$1;->val$pal:Lher/mod/ModPrefs$Palette;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->accent:I

    const/16 v9, 0xc8

    invoke-static {v2, v9}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v2

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 410
    const v2, 0x3da3d70a    # 0.08f

    mul-float/2addr v2, v1

    sub-float v9, v3, v2

    const v10, 0x3e0f5c29    # 0.14f

    mul-float/2addr v10, v1

    invoke-virtual {v7, v4, v9, v10, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 411
    new-instance v9, Landroid/graphics/RectF;

    const v10, 0x3e75c28f    # 0.24f

    mul-float/2addr v10, v1

    sub-float v11, v4, v10

    add-float/2addr v2, v3

    add-float/2addr v4, v10

    const v10, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, v10

    add-float/2addr v3, v1

    invoke-direct {v9, v11, v2, v4, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 412
    const/high16 v4, 0x43340000    # 180.0f

    const/4 v10, 0x1

    const/high16 v3, 0x43340000    # 180.0f

    move-object/from16 v1, p1

    move/from16 v11, v16

    move-object v2, v9

    move v9, v5

    move v5, v10

    move v10, v6

    move-object v6, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 414
    if-lez v11, :cond_2

    invoke-virtual {v7, v11}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 415
    :cond_2
    iget v1, v0, Lher/mod/ModFramesV2$1;->val$style:I

    if-lez v1, :cond_3

    .line 416
    iget-object v1, v0, Lher/mod/ModFramesV2$1;->val$ctx:Landroid/content/Context;

    const v2, 0x3d23d70a    # 0.04f

    mul-float v3, v10, v2

    mul-float v4, v9, v2

    const v2, 0x3f6b851f    # 0.92f

    mul-float v5, v10, v2

    mul-float v6, v9, v2

    iget v8, v0, Lher/mod/ModFramesV2$1;->val$style:I

    iget v9, v0, Lher/mod/ModFramesV2$1;->val$colorIdx:I

    const/4 v10, 0x0

    move-object/from16 v2, p1

    move v7, v8

    move v8, v9

    move v9, v10

    invoke-static/range {v1 .. v9}, Lher/mod/ModFramesV2;->drawFrameInternal(Landroid/content/Context;Landroid/graphics/Canvas;FFFFIIZ)V

    .line 418
    :cond_3
    return-void

    .line 392
    :cond_4
    :goto_1
    return-void
.end method
