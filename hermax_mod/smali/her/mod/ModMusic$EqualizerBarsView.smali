.class final Lher/mod/ModMusic$EqualizerBarsView;
.super Landroid/view/View;
.source "ModMusic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModMusic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EqualizerBarsView"
.end annotation


# instance fields
.field private active:Z

.field private final paint:Landroid/graphics/Paint;

.field private phase:F


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 377
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 372
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/ModMusic$EqualizerBarsView;->paint:Landroid/graphics/Paint;

    .line 378
    iget-object p1, p0, Lher/mod/ModMusic$EqualizerBarsView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 379
    iget-object p1, p0, Lher/mod/ModMusic$EqualizerBarsView;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 380
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 390
    invoke-virtual {p0}, Lher/mod/ModMusic$EqualizerBarsView;->getWidth()I

    move-result v0

    .line 391
    invoke-virtual {p0}, Lher/mod/ModMusic$EqualizerBarsView;->getHeight()I

    move-result v1

    .line 392
    if-lez v0, :cond_3

    if-gtz v1, :cond_0

    goto :goto_2

    .line 393
    :cond_0
    int-to-float v0, v0

    const/high16 v2, 0x40e00000    # 7.0f

    div-float/2addr v0, v2

    .line 394
    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v2, v0

    .line 395
    nop

    .line 396
    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v3, v0

    .line 397
    const/4 v4, 0x0

    const/4 v5, 0x0

    move v12, v4

    move v13, v5

    :goto_0
    const/4 v4, 0x4

    if-ge v13, v4, :cond_2

    .line 398
    iget-boolean v4, p0, Lher/mod/ModMusic$EqualizerBarsView;->active:Z

    if-eqz v4, :cond_1

    .line 399
    iget v4, p0, Lher/mod/ModMusic$EqualizerBarsView;->phase:F

    float-to-double v4, v4

    const-wide v6, 0x3ffe666666666666L    # 1.9

    mul-double/2addr v4, v6

    int-to-double v6, v13

    const-wide v8, 0x3ff599999999999aL    # 1.35

    mul-double/2addr v6, v8

    add-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v4, v6

    add-double/2addr v4, v6

    double-to-float v4, v4

    const v5, 0x3f2e147b    # 0.68f

    mul-float/2addr v4, v5

    const v5, 0x3e8f5c29    # 0.28f

    add-float/2addr v4, v5

    goto :goto_1

    .line 400
    :cond_1
    rem-int/lit8 v4, v13, 0x2

    int-to-float v4, v4

    const v5, 0x3e0f5c29    # 0.14f

    mul-float/2addr v4, v5

    const v5, 0x3e75c28f    # 0.24f

    add-float/2addr v4, v5

    .line 401
    :goto_1
    int-to-float v8, v1

    mul-float/2addr v4, v8

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 402
    sub-float v6, v8, v4

    .line 403
    add-float v7, v12, v0

    iget-object v11, p0, Lher/mod/ModMusic$EqualizerBarsView;->paint:Landroid/graphics/Paint;

    move-object v4, p1

    move v5, v12

    move v9, v3

    move v10, v3

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 404
    add-float v4, v0, v2

    add-float/2addr v12, v4

    .line 397
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 406
    :cond_2
    return-void

    .line 392
    :cond_3
    :goto_2
    return-void
.end method

.method setState(ZF)V
    .locals 0

    .line 383
    iput-boolean p1, p0, Lher/mod/ModMusic$EqualizerBarsView;->active:Z

    .line 384
    iput p2, p0, Lher/mod/ModMusic$EqualizerBarsView;->phase:F

    .line 385
    invoke-virtual {p0}, Lher/mod/ModMusic$EqualizerBarsView;->invalidate()V

    .line 386
    return-void
.end method
