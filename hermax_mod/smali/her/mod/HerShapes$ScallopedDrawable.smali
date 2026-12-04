.class public final Lher/mod/HerShapes$ScallopedDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "HerShapes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerShapes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ScallopedDrawable"
.end annotation


# instance fields
.field private final cachedGlyph:Lher/mod/HerShapes$GlyphDrawable;

.field private final cachedPath:Landroid/graphics/Path;

.field private final fillPaint:Landroid/graphics/Paint;

.field private final lobes:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 2

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerShapes$ScallopedDrawable;->fillPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedPath:Landroid/graphics/Path;

    iget-object v0, p0, Lher/mod/HerShapes$ScallopedDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lher/mod/HerShapes$ScallopedDrawable;->fillPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 p1, 0x6

    invoke-static {p1, p4}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lher/mod/HerShapes$ScallopedDrawable;->lobes:I

    if-ltz p3, :cond_0

    new-instance p1, Lher/mod/HerShapes$GlyphDrawable;

    invoke-direct {p1, p3, p2}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedGlyph:Lher/mod/HerShapes$GlyphDrawable;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 2

    iget-object v0, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedPath:Landroid/graphics/Path;

    iget-object v1, p0, Lher/mod/HerShapes$ScallopedDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v0, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedGlyph:Lher/mod/HerShapes$GlyphDrawable;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedGlyph:Lher/mod/HerShapes$GlyphDrawable;

    invoke-virtual {v0, p1}, Lher/mod/HerShapes$GlyphDrawable;->draw(Landroid/graphics/Canvas;)V

    :cond_1
    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 13

    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    iget-object v0, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v2

    const v3, 0x3ef5c28f    # 0.48f

    mul-float/2addr v3, v0

    const v4, 0x3dae147b    # 0.085f

    mul-float/2addr v4, v3

    sub-float/2addr v3, v4

    iget v5, p0, Lher/mod/HerShapes$ScallopedDrawable;->lobes:I

    mul-int/lit8 v5, v5, 0xa

    const/4 v6, 0x0

    :goto_0
    if-gt v6, v5, :cond_2

    const-wide v7, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v9, v6

    mul-double/2addr v9, v7

    int-to-double v7, v5

    div-double/2addr v9, v7

    iget v7, p0, Lher/mod/HerShapes$ScallopedDrawable;->lobes:I

    int-to-double v7, v7

    mul-double/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float/2addr v7, v4

    add-float/2addr v7, v3

    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    double-to-float v8, v11

    mul-float/2addr v8, v7

    add-float/2addr v8, v1

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v9, v9

    mul-float/2addr v7, v9

    add-float/2addr v7, v2

    if-nez v6, :cond_1

    iget-object v9, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedPath:Landroid/graphics/Path;

    invoke-virtual {v9, v8, v7}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    :cond_1
    iget-object v9, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedPath:Landroid/graphics/Path;

    invoke-virtual {v9, v8, v7}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    iget-object v1, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedGlyph:Lher/mod/HerShapes$GlyphDrawable;

    if-eqz v1, :cond_3

    const v1, 0x3e75c28f    # 0.24f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget-object v1, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedGlyph:Lher/mod/HerShapes$GlyphDrawable;

    iget v2, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v0

    iget v3, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr v3, v0

    iget v4, p1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v4, v0

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p1, v0

    invoke-virtual {v1, v2, v3, v4, p1}, Lher/mod/HerShapes$GlyphDrawable;->setBounds(IIII)V

    :cond_3
    return-void
.end method

.method public setAlpha(I)V
    .locals 1

    iget-object v0, p0, Lher/mod/HerShapes$ScallopedDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedGlyph:Lher/mod/HerShapes$GlyphDrawable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedGlyph:Lher/mod/HerShapes$GlyphDrawable;

    invoke-virtual {v0, p1}, Lher/mod/HerShapes$GlyphDrawable;->setAlpha(I)V

    :cond_0
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    iget-object v0, p0, Lher/mod/HerShapes$ScallopedDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v0, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedGlyph:Lher/mod/HerShapes$GlyphDrawable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/HerShapes$ScallopedDrawable;->cachedGlyph:Lher/mod/HerShapes$GlyphDrawable;

    invoke-virtual {v0, p1}, Lher/mod/HerShapes$GlyphDrawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :cond_0
    return-void
.end method
