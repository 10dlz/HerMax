.class public final Lher/mod/HerShapes$GlyphDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "HerShapes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerShapes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "GlyphDrawable"
.end annotation


# static fields
.field public static final ICON_BACK:I = 0x0

.field public static final ICON_BADGE:I = 0x12

.field public static final ICON_BOLT:I = 0xe

.field public static final ICON_BOOK:I = 0x18

.field public static final ICON_BRIGHTNESS:I = 0x1a

.field public static final ICON_BUBBLE:I = 0x29

.field public static final ICON_CHECK:I = 0x3

.field public static final ICON_CHEVRON:I = 0x1

.field public static final ICON_CLOSE:I = 0x2

.field public static final ICON_CLOUD:I = 0x16

.field public static final ICON_CODE:I = 0x17

.field public static final ICON_COG:I = 0x5

.field public static final ICON_COPY:I = 0x25

.field public static final ICON_DOCK:I = 0x15

.field public static final ICON_DOWN:I = 0x20

.field public static final ICON_DOWNLOAD:I = 0x6

.field public static final ICON_EDIT:I = 0xc

.field public static final ICON_EXPAND:I = 0x2f

.field public static final ICON_EYE:I = 0x11

.field public static final ICON_FINGERPRINT:I = 0x28

.field public static final ICON_FIRE:I = 0xa

.field public static final ICON_GHOST:I = 0x2e

.field public static final ICON_GLOBE:I = 0x8

.field public static final ICON_HEART:I = 0x23

.field public static final ICON_HISTORY:I = 0xd

.field public static final ICON_INFO:I = 0x19

.field public static final ICON_LAYERS:I = 0x1d

.field public static final ICON_LOCK:I = 0x27

.field public static final ICON_MOON:I = 0x26

.field public static final ICON_MUSIC:I = 0xf

.field public static final ICON_PALETTE:I = 0xb

.field public static final ICON_PAUSE:I = 0x10

.field public static final ICON_PHONE:I = 0x24

.field public static final ICON_PLAY:I = 0x14

.field public static final ICON_PLUS:I = 0x4

.field public static final ICON_REFRESH:I = 0x21

.field public static final ICON_SEARCH:I = 0x9

.field public static final ICON_SHARE:I = 0x2b

.field public static final ICON_SHIELD:I = 0x7

.field public static final ICON_SPARK:I = 0x22

.field public static final ICON_STORE:I = 0x2a

.field public static final ICON_TAG:I = 0x1c

.field public static final ICON_TRASH:I = 0x1e

.field public static final ICON_TUNE:I = 0x13

.field public static final ICON_UP:I = 0x1f

.field public static final ICON_VOLUME:I = 0x1b

.field public static final ICON_WAVEFORM:I = 0x2c

.field public static final ICON_WIDGET:I = 0x2d


# instance fields
.field private angleDeg:F

.field private final p:Landroid/graphics/Paint;

.field private final type:I


# direct methods
.method public constructor <init>(II)V
    .locals 2

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    const/4 v0, 0x0

    iput v0, p0, Lher/mod/HerShapes$GlyphDrawable;->angleDeg:F

    iput p1, p0, Lher/mod/HerShapes$GlyphDrawable;->type:I

    iget-object p1, p0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object p1, p0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 32

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-virtual/range {p0 .. p0}, Lher/mod/HerShapes$GlyphDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_0

    return-void

    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v15

    invoke-virtual {v1}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v8

    iget-object v1, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    const v3, 0x3db851ec    # 0.09f

    mul-float/2addr v3, v2

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v1, v0, Lher/mod/HerShapes$GlyphDrawable;->angleDeg:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-eqz v1, :cond_1

    iget v1, v0, Lher/mod/HerShapes$GlyphDrawable;->angleDeg:F

    invoke-virtual {v7, v1, v15, v8}, Landroid/graphics/Canvas;->rotate(FFF)V

    :cond_1
    const v9, 0x3eb851ec    # 0.36f

    mul-float v10, v2, v9

    iget v1, v0, Lher/mod/HerShapes$GlyphDrawable;->type:I

    const v11, 0x3eae147b    # 0.34f

    const v2, 0x3ec28f5c    # 0.38f

    const v12, 0x3e23d70a    # 0.16f

    const/high16 v13, 0x3f000000    # 0.5f

    const v14, 0x3ed70a3d    # 0.42f

    const v3, 0x3e4ccccd    # 0.2f

    const v16, 0x3f23d70a    # 0.64f

    const v4, 0x3e8f5c29    # 0.28f

    const v17, 0x3f428f5c    # 0.76f

    const v18, 0x3e75c28f    # 0.24f

    const/4 v5, 0x0

    const v19, 0x3ef5c28f    # 0.48f

    const v6, 0x3f051eb8    # 0.52f

    const v20, 0x3f28f5c3    # 0.66f

    const v21, 0x3f3851ec    # 0.72f

    const v22, 0x3e0f5c29    # 0.14f

    const v23, 0x3e6147ae    # 0.22f

    const v24, 0x3f2e147b    # 0.68f

    const v25, 0x3dcccccd    # 0.1f

    const v26, 0x3ea3d70a    # 0.32f

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    new-instance v1, Landroid/graphics/RectF;

    mul-float v20, v20, v10

    sub-float v2, v15, v20

    mul-float v21, v21, v10

    sub-float v3, v8, v21

    mul-float v23, v23, v10

    add-float v4, v15, v23

    mul-float v26, v26, v10

    add-float v5, v8, v26

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v2, Landroid/graphics/RectF;

    sub-float v3, v15, v23

    sub-float v4, v8, v26

    add-float v15, v15, v20

    add-float v8, v8, v21

    invoke-direct {v2, v3, v4, v15, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float/2addr v10, v12

    iget-object v3, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v10, v10, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v10, v10, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_1
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    mul-float v24, v24, v10

    sub-float v2, v15, v24

    mul-float v10, v10, v18

    sub-float v3, v8, v10

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    sub-float v4, v8, v24

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v5, v15, v10

    invoke-virtual {v1, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v6, v15, v10

    invoke-virtual {v1, v6, v4}, Landroid/graphics/Path;->moveTo(FF)V

    add-float v15, v15, v24

    invoke-virtual {v1, v15, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v15, v3}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v10, v8

    invoke-virtual {v1, v15, v10}, Landroid/graphics/Path;->moveTo(FF)V

    add-float v8, v8, v24

    invoke-virtual {v1, v15, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v5, v8}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v1, v2, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v2, v10}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_2
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    mul-float v16, v16, v10

    sub-float v2, v15, v16

    mul-float v21, v21, v10

    add-float v3, v8, v21

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v10

    sub-float v4, v8, v4

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    new-instance v4, Landroid/graphics/RectF;

    mul-float v17, v17, v10

    sub-float v9, v8, v17

    add-float v11, v15, v16

    mul-float/2addr v6, v10

    add-float/2addr v6, v8

    invoke-direct {v4, v2, v9, v11, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v2, 0x43340000    # 180.0f

    const/high16 v6, 0x43340000    # 180.0f

    invoke-virtual {v1, v4, v2, v6, v5}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    invoke-virtual {v1, v11, v3}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v26, v26, v10

    add-float v2, v15, v26

    mul-float/2addr v13, v10

    add-float/2addr v13, v8

    invoke-virtual {v1, v2, v13}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v15, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v2, v15, v26

    invoke-virtual {v1, v2, v13}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    mul-float v23, v23, v10

    sub-float v1, v15, v23

    mul-float v25, v25, v10

    sub-float v8, v8, v25

    const v2, 0x3da3d70a    # 0.08f

    mul-float/2addr v10, v2

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v8, v10, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float v15, v15, v23

    iget-object v1, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v15, v8, v10, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_3
    mul-float v25, v25, v10

    new-instance v1, Landroid/graphics/RectF;

    mul-float v21, v21, v10

    sub-float v2, v15, v21

    sub-float v3, v8, v21

    sub-float v4, v15, v25

    sub-float v5, v8, v25

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float/2addr v10, v12

    iget-object v4, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v10, v10, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    new-instance v1, Landroid/graphics/RectF;

    add-float v4, v15, v25

    add-float v15, v15, v21

    invoke-direct {v1, v4, v3, v15, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v10, v10, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    new-instance v1, Landroid/graphics/RectF;

    add-float v3, v8, v25

    add-float v8, v8, v21

    invoke-direct {v1, v2, v3, v15, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v10, v10, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_4
    const/4 v1, 0x5

    new-array v9, v1, [F

    fill-array-data v9, :array_0

    new-array v11, v1, [F

    fill-array-data v11, :array_1

    move v12, v5

    :goto_0
    const/4 v1, 0x5

    if-ge v12, v1, :cond_2

    aget v1, v9, v12

    mul-float/2addr v1, v10

    add-float v2, v15, v1

    aget v1, v11, v12

    mul-float/2addr v1, v10

    sub-float v3, v8, v1

    aget v1, v9, v12

    mul-float/2addr v1, v10

    add-float v4, v15, v1

    aget v1, v11, v12

    mul-float/2addr v1, v10

    add-float v5, v8, v1

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_2
    goto/16 :goto_6

    :pswitch_5
    const v1, 0x3eeb851f    # 0.46f

    mul-float/2addr v1, v10

    add-float/2addr v1, v15

    mul-float/2addr v6, v10

    sub-float v2, v8, v6

    mul-float/2addr v3, v10

    iget-object v5, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    mul-float/2addr v13, v10

    sub-float v2, v15, v13

    iget-object v5, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v8, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr v6, v8

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v6, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    mul-float v26, v26, v10

    sub-float v9, v15, v26

    mul-float v25, v25, v10

    sub-float v3, v8, v25

    mul-float/2addr v4, v10

    add-float v11, v15, v4

    mul-float/2addr v10, v14

    sub-float v5, v8, v10

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v9

    move v4, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v3, v8, v25

    add-float v5, v8, v10

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_6
    new-instance v1, Landroid/graphics/RectF;

    mul-float v20, v20, v10

    sub-float v2, v15, v20

    mul-float/2addr v4, v10

    sub-float v3, v8, v4

    add-float v4, v15, v20

    mul-float v17, v17, v10

    add-float v5, v8, v17

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v2, v10, v23

    iget-object v3, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/RectF;

    mul-float/2addr v11, v10

    sub-float v1, v15, v11

    mul-float v21, v21, v10

    sub-float v3, v8, v21

    add-float/2addr v15, v11

    const v4, 0x3ca3d70a    # 0.02f

    mul-float/2addr v10, v4

    add-float/2addr v8, v10

    invoke-direct {v2, v1, v3, v15, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x0

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x43340000    # 180.0f

    const/high16 v4, 0x43340000    # 180.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_7
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    new-instance v2, Landroid/graphics/RectF;

    mul-float v17, v17, v10

    sub-float v4, v15, v17

    mul-float v20, v20, v10

    sub-float v5, v8, v20

    add-float v6, v15, v17

    const v11, 0x3eeb851f    # 0.46f

    mul-float/2addr v11, v10

    add-float/2addr v11, v8

    invoke-direct {v2, v4, v5, v6, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float/2addr v9, v10

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v9, v9, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    sub-float v11, v15, v9

    mul-float/2addr v3, v10

    sub-float v5, v8, v3

    add-float v4, v15, v9

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v11

    move v3, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    mul-float v25, v25, v10

    add-float v5, v8, v25

    const v1, 0x3df5c28f    # 0.12f

    mul-float/2addr v10, v1

    add-float v4, v15, v10

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_8
    new-instance v2, Landroid/graphics/RectF;

    mul-float v17, v17, v10

    sub-float v1, v15, v17

    sub-float v3, v8, v17

    add-float v4, v15, v17

    add-float v5, v8, v17

    invoke-direct {v2, v1, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x0

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x43480000    # 200.0f

    const/high16 v4, 0x430c0000    # 140.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/RectF;

    mul-float/2addr v13, v10

    sub-float v1, v15, v13

    sub-float v3, v8, v13

    add-float/2addr v13, v15

    mul-float v16, v16, v10

    add-float v4, v8, v16

    invoke-direct {v2, v1, v3, v13, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x433e0000    # 190.0f

    const/high16 v4, 0x432f0000    # 175.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/RectF;

    mul-float v18, v18, v10

    sub-float v1, v15, v18

    sub-float v3, v8, v18

    add-float v4, v15, v18

    const v5, 0x3f0a3d71    # 0.54f

    mul-float/2addr v5, v10

    add-float/2addr v5, v8

    invoke-direct {v2, v1, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x0

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x43340000    # 180.0f

    const/high16 v4, 0x433e0000    # 190.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    const v1, 0x3ca3d70a    # 0.02f

    mul-float/2addr v1, v10

    sub-float v3, v8, v1

    const v1, 0x3f3d70a4    # 0.74f

    mul-float/2addr v10, v1

    add-float v5, v8, v10

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v15

    move v4, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_9
    new-instance v1, Landroid/graphics/RectF;

    const v4, 0x3f1eb852    # 0.62f

    mul-float/2addr v4, v10

    sub-float v5, v15, v4

    const v6, 0x3da3d70a    # 0.08f

    mul-float/2addr v6, v10

    sub-float v6, v8, v6

    add-float/2addr v4, v15

    mul-float v17, v17, v10

    add-float v9, v8, v17

    invoke-direct {v1, v5, v6, v4, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float/2addr v3, v10

    iget-object v4, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    new-instance v3, Landroid/graphics/RectF;

    mul-float/2addr v2, v10

    sub-float v1, v15, v2

    sub-float v4, v8, v17

    add-float/2addr v2, v15

    const v5, 0x3d23d70a    # 0.04f

    mul-float/2addr v5, v10

    sub-float v5, v8, v5

    invoke-direct {v3, v1, v4, v2, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x0

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x43340000    # 180.0f

    const/high16 v9, 0x43340000    # 180.0f

    move-object/from16 v1, p1

    move-object v2, v3

    move v3, v4

    move v4, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    mul-float v23, v23, v10

    add-float v3, v8, v23

    const v1, 0x3ee147ae    # 0.44f

    mul-float/2addr v10, v1

    add-float v5, v8, v10

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v15

    move v4, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_a
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    new-instance v2, Landroid/graphics/RectF;

    mul-float v21, v21, v10

    sub-float v3, v15, v21

    sub-float v4, v8, v21

    add-float v5, v15, v21

    add-float v6, v8, v21

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, -0x3d7e0000    # -65.0f

    const/high16 v4, 0x43820000    # 260.0f

    invoke-virtual {v1, v2, v3, v4}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    mul-float v22, v22, v10

    sub-float v2, v15, v22

    const v3, 0x3da3d70a    # 0.08f

    mul-float/2addr v10, v3

    sub-float v3, v8, v10

    const-wide v4, -0x3fafc00000000000L    # -65.0

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float v4, v4, v21

    add-float/2addr v15, v4

    const-wide v4, -0x3fafc00000000000L    # -65.0

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float v21, v21, v4

    add-float v8, v8, v21

    invoke-virtual {v1, v2, v3, v15, v8}, Landroid/graphics/Path;->quadTo(FFFF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_b
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, v10

    sub-float v13, v15, v2

    mul-float v20, v20, v10

    sub-float v14, v8, v20

    invoke-virtual {v1, v13, v14}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float/2addr v4, v10

    sub-float v2, v15, v4

    const v5, 0x3f3d70a4    # 0.74f

    mul-float/2addr v5, v10

    sub-float v6, v8, v5

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v22, v22, v10

    sub-float v2, v15, v22

    const v6, 0x3e99999a    # 0.3f

    mul-float/2addr v6, v10

    sub-float v9, v8, v6

    invoke-virtual {v1, v2, v9}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float/2addr v11, v10

    sub-float v2, v15, v11

    const v17, 0x3df5c28f    # 0.12f

    mul-float v17, v17, v10

    sub-float v3, v8, v17

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float/2addr v12, v10

    sub-float v2, v15, v12

    const v3, 0x3e4ccccd    # 0.2f

    mul-float/2addr v3, v10

    add-float/2addr v3, v8

    add-float v12, v15, v17

    add-float/2addr v11, v8

    invoke-virtual {v1, v2, v3, v12, v11}, Landroid/graphics/Path;->quadTo(FFFF)V

    add-float/2addr v6, v15

    add-float v2, v8, v22

    invoke-virtual {v1, v6, v2}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v5, v15

    add-float/2addr v4, v8

    invoke-virtual {v1, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v2, v15, v20

    mul-float v16, v16, v10

    add-float v3, v8, v16

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v26, v26, v10

    add-float v2, v15, v26

    const v3, 0x3f666666    # 0.9f

    mul-float/2addr v3, v10

    add-float/2addr v3, v8

    const v4, 0x3f6147ae    # 0.88f

    mul-float/2addr v10, v4

    sub-float v11, v15, v10

    move-object v8, v1

    move v4, v9

    move v9, v2

    move v10, v3

    move v12, v4

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_c
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    mul-float v21, v21, v10

    add-float v2, v8, v21

    invoke-virtual {v1, v15, v2}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float/2addr v3, v10

    sub-float v9, v15, v3

    mul-float v25, v25, v10

    add-float v5, v8, v25

    const v6, 0x3f59999a    # 0.85f

    mul-float/2addr v6, v10

    sub-float v11, v15, v6

    sub-float v16, v8, v6

    mul-float/2addr v10, v4

    sub-float v14, v8, v10

    move-object v8, v1

    move v10, v5

    move/from16 v12, v16

    move v13, v15

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    add-float v9, v15, v6

    add-float v11, v15, v3

    move/from16 v10, v16

    move v12, v5

    move v14, v2

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_d
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v10

    sub-float v3, v8, v2

    invoke-virtual {v1, v15, v3}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float/2addr v10, v3

    add-float v3, v15, v10

    sub-float v4, v8, v10

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v5, v15, v2

    invoke-virtual {v1, v5, v8}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v5, v8, v10

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v3, v8, v2

    invoke-virtual {v1, v15, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v3, v15, v10

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float/2addr v15, v2

    invoke-virtual {v1, v15, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_e
    new-instance v2, Landroid/graphics/RectF;

    mul-float v24, v24, v10

    sub-float v1, v15, v24

    sub-float v3, v8, v24

    add-float v4, v15, v24

    add-float v5, v8, v24

    invoke-direct {v2, v1, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x0

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    const/high16 v3, -0x3dcc0000    # -45.0f

    const/high16 v4, 0x43870000    # 270.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v2, 0x3e851eb8    # 0.26f

    mul-float/2addr v2, v10

    add-float/2addr v2, v15

    mul-float v17, v17, v10

    sub-float v3, v8, v17

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, v10

    add-float/2addr v2, v15

    const v3, 0x3ee147ae    # 0.44f

    mul-float/2addr v3, v10

    sub-float v3, v8, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, v10

    add-float/2addr v15, v2

    mul-float v10, v10, v26

    sub-float/2addr v8, v10

    invoke-virtual {v1, v15, v8}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_f
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    mul-float v19, v19, v10

    sub-float v2, v15, v19

    mul-float v23, v23, v10

    sub-float v3, v8, v23

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v10, v10, v26

    add-float/2addr v8, v10

    invoke-virtual {v1, v15, v8}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v15, v15, v19

    invoke-virtual {v1, v15, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_10
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    mul-float v19, v19, v10

    sub-float v2, v15, v19

    mul-float v23, v23, v10

    add-float v3, v8, v23

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v10, v10, v26

    sub-float/2addr v8, v10

    invoke-virtual {v1, v15, v8}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v15, v15, v19

    invoke-virtual {v1, v15, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_11
    mul-float v20, v20, v10

    sub-float v2, v15, v20

    const v1, 0x3ee147ae    # 0.44f

    mul-float/2addr v1, v10

    sub-float v5, v8, v1

    add-float v4, v15, v20

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    mul-float v23, v23, v10

    sub-float v2, v15, v23

    mul-float v24, v24, v10

    sub-float v5, v8, v24

    add-float v4, v15, v23

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move v3, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    new-instance v1, Landroid/graphics/RectF;

    mul-float v19, v19, v10

    sub-float v2, v15, v19

    mul-float/2addr v9, v10

    sub-float v3, v8, v9

    add-float v15, v15, v19

    add-float v8, v8, v24

    invoke-direct {v1, v2, v3, v15, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v10, v10, v22

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v10, v10, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_12
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    mul-float v24, v24, v10

    sub-float v2, v8, v24

    invoke-virtual {v1, v15, v2}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v17, v17, v10

    add-float v2, v15, v17

    mul-float v23, v23, v10

    sub-float v3, v8, v23

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v18, v18, v10

    add-float v4, v8, v18

    invoke-virtual {v1, v15, v4}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v4, v15, v17

    invoke-virtual {v1, v4, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v3, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v3, 0x3e3851ec    # 0.18f

    mul-float/2addr v3, v10

    add-float/2addr v3, v8

    invoke-virtual {v1, v4, v3}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v10, v10, v16

    add-float/2addr v8, v10

    invoke-virtual {v1, v15, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_13
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    mul-float v21, v21, v10

    sub-float v3, v15, v21

    const v4, 0x3e3851ec    # 0.18f

    mul-float/2addr v4, v10

    sub-float v4, v8, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, v10

    add-float v4, v15, v3

    const v5, 0x3f3d70a4    # 0.74f

    mul-float/2addr v5, v10

    sub-float v6, v8, v5

    invoke-virtual {v1, v4, v6}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v4, v15, v21

    invoke-virtual {v1, v4, v6}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v22, v22, v10

    sub-float v6, v8, v22

    invoke-virtual {v1, v4, v6}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v3, v15, v3

    add-float/2addr v5, v8

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v3, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    mul-float/2addr v9, v10

    add-float/2addr v15, v9

    mul-float/2addr v2, v10

    sub-float/2addr v8, v2

    mul-float v10, v10, v25

    iget-object v1, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v15, v8, v10, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_14
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    mul-float v24, v24, v10

    sub-float v2, v15, v24

    const v3, 0x3e851eb8    # 0.26f

    mul-float/2addr v3, v10

    sub-float v4, v8, v3

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v26, v26, v10

    sub-float v5, v15, v26

    invoke-virtual {v1, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v22, v22, v10

    add-float v4, v15, v22

    mul-float v16, v16, v10

    sub-float v6, v8, v16

    invoke-virtual {v1, v4, v6}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v6, v8, v16

    invoke-virtual {v1, v4, v6}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v3, v8

    invoke-virtual {v1, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/RectF;

    mul-float v23, v23, v10

    add-float v1, v15, v23

    mul-float/2addr v9, v10

    sub-float v3, v8, v9

    add-float v4, v15, v16

    add-float/2addr v9, v8

    invoke-direct {v2, v1, v3, v4, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x0

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    const/high16 v3, -0x3db80000    # -50.0f

    const/high16 v4, 0x42c80000    # 100.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/RectF;

    add-float v1, v15, v26

    const v3, 0x3f147ae1    # 0.58f

    mul-float/2addr v3, v10

    sub-float v4, v8, v3

    const v5, 0x3f5c28f6    # 0.86f

    mul-float/2addr v10, v5

    add-float/2addr v15, v10

    add-float/2addr v8, v3

    invoke-direct {v2, v1, v4, v15, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x0

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    const/high16 v3, -0x3da40000    # -55.0f

    const/high16 v4, 0x42dc0000    # 110.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_15
    mul-float/2addr v2, v10

    iget-object v1, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v15, v8, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    move v9, v5

    :goto_1
    const/16 v1, 0x8

    if-ge v9, v1, :cond_3

    int-to-double v1, v9

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide/high16 v3, 0x4010000000000000L    # 4.0

    div-double/2addr v1, v3

    float-to-double v3, v15

    const v5, 0x3f147ae1    # 0.58f

    mul-float/2addr v5, v10

    float-to-double v5, v5

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    mul-double/2addr v11, v5

    add-double/2addr v11, v3

    double-to-float v11, v11

    float-to-double v12, v8

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    mul-double v5, v5, v16

    add-double/2addr v5, v12

    double-to-float v5, v5

    const v6, 0x3f570a3d    # 0.84f

    mul-float/2addr v6, v10

    float-to-double v6, v6

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    mul-double v16, v16, v6

    add-double v3, v3, v16

    double-to-float v4, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    mul-double/2addr v6, v1

    add-double/2addr v12, v6

    double-to-float v6, v12

    iget-object v7, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v11

    move v3, v5

    move v5, v6

    move-object v6, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v7, p1

    goto :goto_1

    :cond_3
    move-object/from16 v7, p1

    goto/16 :goto_6

    :pswitch_16
    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr v1, v10

    iget-object v3, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v7, p1

    invoke-virtual {v7, v15, v8, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    mul-float v25, v25, v10

    sub-float v3, v8, v25

    mul-float/2addr v2, v10

    add-float v5, v8, v2

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v15

    move v4, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    mul-float/2addr v10, v9

    sub-float/2addr v8, v10

    iget-object v1, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v15, v8, v1}, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_17
    new-instance v1, Landroid/graphics/RectF;

    mul-float v20, v20, v10

    sub-float v2, v15, v20

    mul-float v21, v21, v10

    sub-float v3, v8, v21

    add-float v4, v15, v20

    add-float v5, v8, v21

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v2, 0x3e3851ec    # 0.18f

    mul-float v9, v10, v2

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v9, v9, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    mul-float v26, v26, v10

    sub-float v11, v15, v26

    mul-float v10, v10, v18

    sub-float v5, v8, v10

    add-float v4, v15, v26

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v11

    move v3, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v5, v8, v9

    add-float v4, v15, v9

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move v3, v5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_18
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    mul-float v26, v26, v10

    sub-float v2, v15, v26

    mul-float/2addr v14, v10

    sub-float v3, v8, v14

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    const v4, 0x3f3d70a4    # 0.74f

    mul-float/2addr v4, v10

    sub-float v5, v15, v4

    invoke-virtual {v1, v5, v8}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v14, v8

    invoke-virtual {v1, v2, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    add-float v2, v15, v26

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    add-float/2addr v4, v15

    invoke-virtual {v1, v4, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1, v2, v14}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    mul-float v22, v22, v10

    sub-float v2, v15, v22

    mul-float/2addr v10, v6

    add-float v3, v8, v10

    add-float v4, v15, v22

    sub-float v5, v8, v10

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_19
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v10

    sub-float v13, v15, v3

    mul-float/2addr v2, v10

    add-float v14, v8, v2

    invoke-virtual {v1, v13, v14}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float/2addr v6, v10

    add-float/2addr v6, v15

    invoke-virtual {v1, v6, v14}, Landroid/graphics/Path;->lineTo(FF)V

    const v3, 0x3f570a3d    # 0.84f

    mul-float/2addr v3, v10

    add-float v26, v15, v3

    const v5, 0x3f5c28f6    # 0.86f

    mul-float/2addr v5, v10

    add-float v28, v15, v5

    const v6, 0x3df5c28f    # 0.12f

    mul-float/2addr v6, v10

    sub-float v29, v8, v6

    const v6, 0x3eeb851f    # 0.46f

    mul-float/2addr v6, v10

    add-float v30, v15, v6

    const v6, 0x3e3851ec    # 0.18f

    mul-float/2addr v6, v10

    sub-float v6, v8, v6

    move-object/from16 v25, v1

    move/from16 v27, v14

    move/from16 v31, v6

    invoke-virtual/range {v25 .. v31}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    add-float v9, v15, v2

    mul-float v24, v24, v10

    sub-float v27, v8, v24

    mul-float/2addr v4, v10

    sub-float v26, v15, v4

    sub-float v28, v15, v2

    move-object/from16 v23, v1

    move/from16 v24, v9

    move/from16 v25, v27

    move/from16 v29, v6

    invoke-virtual/range {v23 .. v29}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    sub-float v9, v15, v3

    mul-float v10, v10, v22

    sub-float v10, v8, v10

    sub-float v11, v15, v5

    move-object v8, v1

    move v12, v14

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_1a
    new-instance v1, Landroid/graphics/RectF;

    const v2, 0x3f47ae14    # 0.78f

    mul-float/2addr v2, v10

    sub-float v3, v15, v2

    mul-float v24, v24, v10

    sub-float v4, v8, v24

    add-float/2addr v2, v15

    add-float v5, v8, v24

    invoke-direct {v1, v3, v4, v2, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v2, v10, v18

    iget-object v3, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    new-instance v1, Landroid/graphics/RectF;

    mul-float v19, v19, v10

    sub-float v2, v15, v19

    mul-float v23, v23, v10

    add-float v3, v8, v23

    add-float v15, v15, v19

    const v4, 0x3ee147ae    # 0.44f

    mul-float/2addr v4, v10

    add-float/2addr v8, v4

    invoke-direct {v1, v2, v3, v15, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v2, 0x3de147ae    # 0.11f

    mul-float/2addr v10, v2

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v10, v10, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_1b
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    mul-float/2addr v14, v10

    sub-float v2, v15, v14

    const v3, 0x3f1eb852    # 0.62f

    mul-float/2addr v10, v3

    sub-float v3, v8, v10

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    add-float/2addr v15, v10

    invoke-virtual {v1, v15, v8}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v8, v10

    invoke-virtual {v1, v2, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_1c
    mul-float/2addr v13, v10

    sub-float v1, v8, v13

    add-float/2addr v13, v8

    const/4 v2, 0x3

    new-array v9, v2, [F

    aput v1, v9, v5

    const/4 v1, 0x1

    aput v8, v9, v1

    const/4 v2, 0x2

    aput v13, v9, v2

    mul-float/2addr v4, v10

    sub-float v2, v15, v4

    mul-float v26, v26, v10

    add-float v26, v15, v26

    mul-float v25, v25, v10

    sub-float v3, v15, v25

    const/4 v4, 0x3

    new-array v8, v4, [F

    aput v2, v8, v5

    aput v26, v8, v1

    const/4 v1, 0x2

    aput v3, v8, v1

    move v11, v5

    :goto_2
    const/4 v1, 0x3

    if-ge v11, v1, :cond_4

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float/2addr v1, v10

    sub-float v2, v15, v1

    aget v3, v9, v11

    add-float v4, v15, v1

    aget v5, v9, v11

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    aget v1, v8, v11

    aget v2, v9, v11

    mul-float v3, v10, v12

    iget-object v4, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_4
    goto/16 :goto_6

    :pswitch_1d
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    nop

    :goto_3
    const/4 v2, 0x6

    if-ge v5, v2, :cond_6

    int-to-double v2, v5

    const-wide v11, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v11

    const-wide/high16 v11, 0x4008000000000000L    # 3.0

    div-double/2addr v2, v11

    const-wide v11, -0x4006de04abbbd2e8L    # -1.5707963267948966

    add-double/2addr v2, v11

    float-to-double v11, v15

    const v4, 0x3f51eb85    # 0.82f

    mul-float/2addr v4, v10

    float-to-double v13, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    mul-double v16, v16, v13

    add-double v11, v11, v16

    double-to-float v4, v11

    float-to-double v11, v8

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double/2addr v13, v2

    add-double/2addr v11, v13

    double-to-float v2, v11

    if-nez v5, :cond_5

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_4

    :cond_5
    invoke-virtual {v1, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_6
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v1, 0x3e851eb8    # 0.26f

    mul-float/2addr v10, v1

    iget-object v1, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v15, v8, v10, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_1e
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v2, 0x3f570a3d    # 0.84f

    mul-float/2addr v2, v10

    sub-float v3, v15, v2

    invoke-virtual {v1, v3, v8}, Landroid/graphics/Path;->moveTo(FF)V

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v4, v10

    sub-float v5, v8, v4

    add-float/2addr v2, v15

    invoke-virtual {v1, v15, v5, v2, v8}, Landroid/graphics/Path;->quadTo(FFFF)V

    add-float/2addr v4, v8

    invoke-virtual {v1, v15, v4, v3, v8}, Landroid/graphics/Path;->quadTo(FFFF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    mul-float v10, v10, v18

    iget-object v1, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v15, v8, v10, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_1f
    mul-float v26, v26, v10

    sub-float v4, v15, v26

    const v1, 0x3f0f5c29    # 0.56f

    mul-float/2addr v10, v1

    sub-float v9, v8, v10

    add-float/2addr v8, v10

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v4

    move v3, v9

    move v5, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v4, v15, v26

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move v2, v4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_20
    mul-float/2addr v11, v10

    sub-float v1, v15, v11

    const v2, 0x3ee147ae    # 0.44f

    mul-float/2addr v2, v10

    add-float/2addr v2, v8

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float/2addr v3, v10

    iget-object v4, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v2, 0x3db851ec    # 0.09f

    mul-float/2addr v2, v10

    sub-float v2, v15, v2

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v10

    add-float v4, v8, v3

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v24, v24, v10

    sub-float v4, v8, v24

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x3f0f5c29    # 0.56f

    mul-float/2addr v10, v2

    add-float/2addr v15, v10

    sub-float/2addr v8, v3

    invoke-virtual {v1, v15, v8}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_21
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    mul-float v22, v22, v10

    add-float v2, v15, v22

    const v3, 0x3f51eb85    # 0.82f

    mul-float/2addr v3, v10

    sub-float v4, v8, v3

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float/2addr v13, v10

    sub-float v2, v15, v13

    const v4, 0x3da3d70a    # 0.08f

    mul-float/2addr v4, v10

    add-float v5, v8, v4

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x3d4ccccd    # 0.05f

    mul-float/2addr v10, v2

    add-float v2, v15, v10

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float v2, v15, v22

    add-float/2addr v3, v8

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v13, v15

    sub-float/2addr v8, v4

    invoke-virtual {v1, v13, v8}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float/2addr v15, v10

    invoke-virtual {v1, v15, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_22
    new-instance v2, Landroid/graphics/RectF;

    const v1, 0x3f3d70a4    # 0.74f

    mul-float/2addr v1, v10

    sub-float v3, v15, v1

    sub-float v4, v8, v1

    add-float v5, v15, v1

    add-float/2addr v1, v8

    invoke-direct {v2, v3, v4, v5, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x0

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    const/high16 v3, -0x3d900000    # -60.0f

    const/high16 v4, 0x43910000    # 290.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    mul-float/2addr v14, v10

    sub-float v5, v8, v14

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move v2, v15

    move v3, v8

    move v4, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    mul-float/2addr v11, v10

    add-float v4, v15, v11

    mul-float/2addr v10, v12

    add-float v5, v8, v10

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_23
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    mul-float v20, v20, v10

    sub-float v2, v15, v20

    add-float v3, v8, v20

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    const v2, 0x3f0a3d71    # 0.54f

    mul-float/2addr v2, v10

    sub-float v3, v15, v2

    const v4, 0x3e4ccccd    # 0.2f

    mul-float/2addr v4, v10

    add-float v5, v8, v4

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float/2addr v11, v10

    add-float v3, v15, v11

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v10, v5

    sub-float v5, v8, v10

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v10, v15

    sub-float v3, v8, v11

    invoke-virtual {v1, v10, v3}, Landroid/graphics/Path;->lineTo(FF)V

    sub-float/2addr v15, v4

    add-float/2addr v8, v2

    invoke-virtual {v1, v15, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_24
    const v1, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v10

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v15, v8, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    mul-float v26, v26, v10

    sub-float v1, v15, v26

    mul-float v18, v18, v10

    sub-float v2, v8, v18

    mul-float v3, v10, v25

    iget-object v5, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    mul-float/2addr v4, v10

    add-float v1, v15, v4

    sub-float v2, v8, v4

    iget-object v4, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v1, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, v10

    sub-float v1, v15, v1

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v10, v2

    add-float v2, v8, v10

    iget-object v4, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr v15, v10

    add-float v8, v8, v18

    iget-object v1, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v15, v8, v3, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_25
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v2, 0x3f5c28f6    # 0.86f

    mul-float/2addr v2, v10

    sub-float v14, v8, v2

    invoke-virtual {v1, v15, v14}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v24, v24, v10

    add-float v21, v15, v24

    mul-float/2addr v11, v10

    sub-float v22, v8, v11

    const v2, 0x3f51eb85    # 0.82f

    mul-float/2addr v2, v10

    add-float v23, v15, v2

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v10

    add-float/2addr v3, v8

    const v4, 0x3ee147ae    # 0.44f

    mul-float/2addr v4, v10

    add-float v25, v15, v4

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v5, v10

    add-float/2addr v5, v8

    move-object/from16 v20, v1

    move/from16 v24, v3

    move/from16 v26, v5

    invoke-virtual/range {v20 .. v26}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v6, 0x3f70a3d7    # 0.94f

    mul-float/2addr v6, v10

    add-float/2addr v6, v8

    sub-float v4, v15, v4

    invoke-virtual {v1, v15, v6, v4, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    sub-float v9, v15, v2

    mul-float v19, v19, v10

    sub-float v11, v15, v19

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v10, v2

    sub-float v12, v8, v10

    move-object v8, v1

    move v10, v3

    move v13, v15

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_26
    const v1, 0x3e19999a    # 0.15f

    mul-float/2addr v1, v10

    sub-float v2, v15, v1

    sub-float v1, v8, v1

    mul-float/2addr v6, v10

    iget-object v3, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v1, v6, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    mul-float v18, v18, v10

    add-float v2, v15, v18

    add-float v3, v8, v18

    mul-float v10, v10, v17

    add-float v4, v15, v10

    add-float v5, v8, v10

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_27
    const v1, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v10

    iget-object v3, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v15, v8, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    new-instance v3, Landroid/graphics/RectF;

    mul-float/2addr v2, v10

    sub-float v4, v15, v2

    sub-float v5, v8, v1

    add-float/2addr v2, v15

    add-float/2addr v1, v8

    invoke-direct {v3, v4, v5, v2, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr v10, v1

    sub-float v2, v15, v10

    add-float v4, v15, v10

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v8

    move v5, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_28
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v2, 0x3f570a3d    # 0.84f

    mul-float/2addr v2, v10

    sub-float v2, v8, v2

    invoke-virtual {v1, v15, v2}, Landroid/graphics/Path;->moveTo(FF)V

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v2, v10

    add-float v3, v15, v2

    mul-float/2addr v13, v10

    sub-float v4, v8, v13

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v20, v20, v10

    add-float v3, v15, v20

    mul-float/2addr v12, v10

    add-float/2addr v12, v8

    invoke-virtual {v1, v3, v12}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v19, v19, v10

    add-float v3, v15, v19

    add-float v5, v8, v20

    const v6, 0x3f5c28f6    # 0.86f

    mul-float/2addr v10, v6

    add-float/2addr v8, v10

    invoke-virtual {v1, v3, v5, v15, v8}, Landroid/graphics/Path;->quadTo(FFFF)V

    sub-float v3, v15, v19

    sub-float v6, v15, v20

    invoke-virtual {v1, v3, v5, v6, v12}, Landroid/graphics/Path;->quadTo(FFFF)V

    sub-float/2addr v15, v2

    invoke-virtual {v1, v15, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_29
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v2, v10

    sub-float v2, v8, v2

    invoke-virtual {v1, v15, v2}, Landroid/graphics/Path;->moveTo(FF)V

    const v2, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v10

    add-float/2addr v2, v8

    invoke-virtual {v1, v15, v2}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v19, v19, v10

    sub-float v2, v15, v19

    mul-float v25, v25, v10

    sub-float v3, v8, v25

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float/2addr v14, v10

    add-float/2addr v14, v8

    invoke-virtual {v1, v15, v14}, Landroid/graphics/Path;->lineTo(FF)V

    add-float v2, v15, v19

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v24, v24, v10

    sub-float v2, v15, v24

    mul-float v10, v10, v21

    add-float/2addr v8, v10

    invoke-virtual {v1, v2, v8}, Landroid/graphics/Path;->moveTo(FF)V

    add-float v15, v15, v24

    invoke-virtual {v1, v15, v8}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    :pswitch_2a
    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr v1, v10

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v15, v8, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    move v9, v5

    :goto_5
    const/4 v1, 0x6

    if-ge v9, v1, :cond_7

    int-to-double v1, v9

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide/high16 v3, 0x4008000000000000L    # 3.0

    div-double/2addr v1, v3

    float-to-double v3, v15

    const v5, 0x3f19999a    # 0.6f

    mul-float/2addr v5, v10

    float-to-double v5, v5

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    mul-double/2addr v11, v5

    add-double/2addr v11, v3

    double-to-float v11, v11

    float-to-double v12, v8

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    mul-double v5, v5, v16

    add-double/2addr v5, v12

    double-to-float v5, v5

    const v6, 0x3f666666    # 0.9f

    mul-float/2addr v6, v10

    float-to-double v6, v6

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    mul-double v16, v16, v6

    add-double v3, v3, v16

    double-to-float v4, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    mul-double/2addr v6, v1

    add-double/2addr v12, v6

    double-to-float v6, v12

    iget-object v7, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v11

    move v3, v5

    move v5, v6

    move-object v6, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v7, p1

    goto :goto_5

    :cond_7
    move-object/from16 v7, p1

    goto/16 :goto_6

    :pswitch_2b
    const v1, 0x3f266666    # 0.65f

    mul-float/2addr v10, v1

    sub-float v2, v15, v10

    add-float v4, v15, v10

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v8

    move v5, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v3, v8, v10

    add-float v5, v8, v10

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move v2, v15

    move v4, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object/from16 v7, p1

    goto/16 :goto_6

    :pswitch_2c
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v2, 0x3f147ae1    # 0.58f

    mul-float/2addr v2, v10

    sub-float v2, v15, v2

    const v3, 0x3d23d70a    # 0.04f

    mul-float/2addr v3, v10

    add-float/2addr v3, v8

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v22, v22, v10

    sub-float v2, v15, v22

    mul-float v19, v19, v10

    add-float v3, v8, v19

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, v10

    add-float/2addr v15, v2

    mul-float/2addr v10, v14

    sub-float/2addr v8, v10

    invoke-virtual {v1, v15, v8}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v7, p1

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_6

    :pswitch_2d
    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr v10, v1

    sub-float v9, v15, v10

    sub-float v11, v8, v10

    add-float v12, v15, v10

    add-float/2addr v8, v10

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v9

    move v3, v11

    move v4, v12

    move v5, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v6, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    move v2, v12

    move v4, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_6

    :pswitch_2e
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v2, v10

    sub-float v2, v15, v2

    mul-float/2addr v6, v10

    sub-float v3, v8, v6

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v10, v10, v26

    add-float/2addr v15, v10

    invoke-virtual {v1, v15, v8}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v8, v6

    invoke-virtual {v1, v2, v8}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_6

    :pswitch_2f
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v10

    add-float v3, v15, v2

    invoke-virtual {v1, v3, v8}, Landroid/graphics/Path;->moveTo(FF)V

    sub-float v2, v15, v2

    invoke-virtual {v1, v2, v8}, Landroid/graphics/Path;->lineTo(FF)V

    mul-float v25, v25, v10

    sub-float v2, v15, v25

    mul-float/2addr v6, v10

    sub-float v3, v8, v6

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v10, v10, v16

    sub-float/2addr v15, v10

    invoke-virtual {v1, v15, v8}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v8, v6

    invoke-virtual {v1, v2, v8}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    nop

    :goto_6
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :array_0
    .array-data 4
        -0x40dc28f6    # -0.64f
        -0x415c28f6    # -0.32f
        0x0
        0x3ea3d70a    # 0.32f
        0x3f23d70a    # 0.64f
    .end array-data

    :array_1
    .array-data 4
        0x3e99999a    # 0.3f
        0x3f28f5c3    # 0.66f
        0x3f570a3d    # 0.84f
        0x3f051eb8    # 0.52f
        0x3e8f5c29    # 0.28f
    .end array-data
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    iget-object v0, p0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColor(I)V
    .locals 1

    iget-object v0, p0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Lher/mod/HerShapes$GlyphDrawable;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    iget-object v0, p0, Lher/mod/HerShapes$GlyphDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method

.method public setRotationDeg(F)V
    .locals 0

    iput p1, p0, Lher/mod/HerShapes$GlyphDrawable;->angleDeg:F

    invoke-virtual {p0}, Lher/mod/HerShapes$GlyphDrawable;->invalidateSelf()V

    return-void
.end method
