.class final Lher/mod/HerWallpaper$PatternOverlayView;
.super Landroid/view/View;
.source "HerWallpaper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerWallpaper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PatternOverlayView"
.end annotation


# instance fields
.field private isDark:Z

.field private final paint:Landroid/graphics/Paint;

.field private pattern:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerWallpaper$PatternOverlayView;->paint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    iput p1, p0, Lher/mod/HerWallpaper$PatternOverlayView;->pattern:I

    iput-boolean v0, p0, Lher/mod/HerWallpaper$PatternOverlayView;->isDark:Z

    invoke-virtual {p0, p1}, Lher/mod/HerWallpaper$PatternOverlayView;->setClickable(Z)V

    invoke-virtual {p0, p1}, Lher/mod/HerWallpaper$PatternOverlayView;->setFocusable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 23

    move-object/from16 v0, p0

    iget v1, v0, Lher/mod/HerWallpaper$PatternOverlayView;->pattern:I

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lher/mod/HerWallpaper$PatternOverlayView;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lher/mod/HerWallpaper$PatternOverlayView;->getHeight()I

    move-result v2

    if-lez v1, :cond_11

    if-gtz v2, :cond_1

    goto/16 :goto_b

    :cond_1
    invoke-virtual {v0}, Lher/mod/HerWallpaper$PatternOverlayView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    iget-object v4, v0, Lher/mod/HerWallpaper$PatternOverlayView;->paint:Landroid/graphics/Paint;

    iget-boolean v5, v0, Lher/mod/HerWallpaper$PatternOverlayView;->isDark:Z

    if-eqz v5, :cond_2

    const v5, 0x22ffffff

    goto :goto_0

    :cond_2
    const v5, 0x1a1d1b20

    :goto_0
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lher/mod/HerWallpaper$PatternOverlayView;->paint:Landroid/graphics/Paint;

    const v5, 0x3f666666    # 0.9f

    mul-float/2addr v5, v3

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v4, v0, Lher/mod/HerWallpaper$PatternOverlayView;->pattern:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne v4, v5, :cond_7

    const/high16 v4, 0x42680000    # 58.0f

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    div-int/lit8 v5, v4, 0x2

    move v7, v5

    :goto_1
    if-ge v7, v2, :cond_6

    rem-int/lit8 v8, v6, 0x2

    if-nez v8, :cond_3

    move v8, v5

    goto :goto_2

    :cond_3
    div-int/lit8 v8, v4, 0x4

    :goto_2
    if-ge v8, v1, :cond_5

    rem-int/lit8 v9, v6, 0x3

    if-nez v9, :cond_4

    const/high16 v9, 0x40900000    # 4.5f

    goto :goto_3

    :cond_4
    const/high16 v9, 0x40400000    # 3.0f

    :goto_3
    mul-float/2addr v9, v3

    int-to-float v11, v8

    sub-float v13, v11, v9

    int-to-float v14, v7

    add-float v15, v11, v9

    iget-object v10, v0, Lher/mod/HerWallpaper$PatternOverlayView;->paint:Landroid/graphics/Paint;

    move/from16 v16, v14

    move-object/from16 v12, p1

    move-object/from16 v17, v10

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v12, v14, v9

    add-float/2addr v14, v9

    iget-object v15, v0, Lher/mod/HerWallpaper$PatternOverlayView;->paint:Landroid/graphics/Paint;

    move v13, v11

    move-object/from16 v10, p1

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/2addr v8, v4

    goto :goto_2

    :cond_5
    add-int/2addr v7, v4

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_6
    goto/16 :goto_a

    :cond_7
    iget v4, v0, Lher/mod/HerWallpaper$PatternOverlayView;->pattern:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_b

    const/high16 v4, 0x42800000    # 64.0f

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    div-int/lit8 v5, v4, 0x2

    move v7, v5

    :goto_4
    if-ge v7, v2, :cond_a

    rem-int/lit8 v8, v6, 0x2

    if-nez v8, :cond_8

    move v8, v5

    goto :goto_5

    :cond_8
    div-int/lit8 v8, v4, 0x4

    :goto_5
    if-ge v8, v1, :cond_9

    const/high16 v9, 0x40a00000    # 5.0f

    mul-float/2addr v9, v3

    int-to-float v10, v8

    sub-float v18, v10, v9

    int-to-float v11, v7

    add-float v20, v10, v9

    iget-object v12, v0, Lher/mod/HerWallpaper$PatternOverlayView;->paint:Landroid/graphics/Paint;

    move/from16 v21, v11

    move-object/from16 v17, p1

    move/from16 v19, v11

    move-object/from16 v22, v12

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v19, v11, v9

    add-float v21, v11, v9

    iget-object v12, v0, Lher/mod/HerWallpaper$PatternOverlayView;->paint:Landroid/graphics/Paint;

    move/from16 v20, v10

    move/from16 v18, v10

    move-object/from16 v22, v12

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v10, 0x3f333333    # 0.7f

    mul-float/2addr v9, v10

    sub-float v10, v18, v9

    sub-float v19, v11, v9

    add-float v20, v18, v9

    add-float v21, v11, v9

    iget-object v9, v0, Lher/mod/HerWallpaper$PatternOverlayView;->paint:Landroid/graphics/Paint;

    move-object/from16 v22, v9

    move/from16 v18, v10

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v9, v0, Lher/mod/HerWallpaper$PatternOverlayView;->paint:Landroid/graphics/Paint;

    move/from16 v17, v21

    move/from16 v21, v19

    move/from16 v19, v17

    move-object/from16 v17, p1

    move-object/from16 v22, v9

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/2addr v8, v4

    goto :goto_5

    :cond_9
    add-int/2addr v7, v4

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_a
    goto/16 :goto_a

    :cond_b
    iget v4, v0, Lher/mod/HerWallpaper$PatternOverlayView;->pattern:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_d

    const/high16 v4, 0x42080000    # 34.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    move v4, v6

    :goto_6
    if-ge v4, v1, :cond_c

    int-to-float v5, v4

    int-to-float v7, v2

    iget-object v8, v0, Lher/mod/HerWallpaper$PatternOverlayView;->paint:Landroid/graphics/Paint;

    const/16 v19, 0x0

    move/from16 v20, v5

    move-object/from16 v17, p1

    move/from16 v18, v5

    move/from16 v21, v7

    move-object/from16 v22, v8

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/2addr v4, v3

    goto :goto_6

    :cond_c
    nop

    :goto_7
    if-ge v6, v2, :cond_f

    int-to-float v4, v6

    int-to-float v5, v1

    iget-object v7, v0, Lher/mod/HerWallpaper$PatternOverlayView;->paint:Landroid/graphics/Paint;

    const/16 v18, 0x0

    move/from16 v21, v4

    move-object/from16 v17, p1

    move/from16 v19, v4

    move/from16 v20, v5

    move-object/from16 v22, v7

    invoke-virtual/range {v17 .. v22}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/2addr v6, v3

    goto :goto_7

    :cond_d
    iget v4, v0, Lher/mod/HerWallpaper$PatternOverlayView;->pattern:I

    const/4 v5, 0x4

    if-ne v4, v5, :cond_f

    const/high16 v4, 0x41e00000    # 28.0f

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    div-int/lit8 v5, v4, 0x2

    move v6, v5

    :goto_8
    if-ge v6, v2, :cond_10

    move v7, v5

    :goto_9
    if-ge v7, v1, :cond_e

    int-to-float v8, v7

    int-to-float v9, v6

    const v10, 0x3fe66666    # 1.8f

    mul-float/2addr v10, v3

    iget-object v11, v0, Lher/mod/HerWallpaper$PatternOverlayView;->paint:Landroid/graphics/Paint;

    move-object/from16 v12, p1

    invoke-virtual {v12, v8, v9, v10, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/2addr v7, v4

    goto :goto_9

    :cond_e
    move-object/from16 v12, p1

    add-int/2addr v6, v4

    goto :goto_8

    :cond_f
    nop

    :cond_10
    :goto_a
    return-void

    :cond_11
    :goto_b
    return-void
.end method

.method setPattern(IZ)V
    .locals 0

    iput p1, p0, Lher/mod/HerWallpaper$PatternOverlayView;->pattern:I

    iput-boolean p2, p0, Lher/mod/HerWallpaper$PatternOverlayView;->isDark:Z

    invoke-virtual {p0}, Lher/mod/HerWallpaper$PatternOverlayView;->invalidate()V

    return-void
.end method
