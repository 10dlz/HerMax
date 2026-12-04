.class public final Lher/mod/HerShapes$SoftEmblemDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "HerShapes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerShapes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SoftEmblemDrawable"
.end annotation


# instance fields
.field private final box:Landroid/graphics/RectF;

.field private final ovalShape:Z

.field private final paint:Landroid/graphics/Paint;

.field private final ringPaint:Landroid/graphics/Paint;

.field private final strokeColor:I


# direct methods
.method public constructor <init>(IIZ)V
    .locals 2

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->ringPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->box:Landroid/graphics/RectF;

    iput-boolean p3, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->ovalShape:Z

    iput p2, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->strokeColor:I

    iget-object p3, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->paint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->ringPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->ringPaint:Landroid/graphics/Paint;

    const/high16 p2, 0x40000000    # 2.0f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    invoke-virtual {p0}, Lher/mod/HerShapes$SoftEmblemDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->box:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    const/high16 v3, 0x3fc00000    # 1.5f

    add-float/2addr v2, v3

    iget v4, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    add-float/2addr v4, v3

    iget v5, v0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    sub-float/2addr v5, v3

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    sub-float/2addr v0, v3

    invoke-virtual {v1, v2, v4, v5, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget-boolean v0, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->ovalShape:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->box:Landroid/graphics/RectF;

    iget-object v1, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget v0, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->strokeColor:I

    if-eqz v0, :cond_2

    iget-object v0, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->box:Landroid/graphics/RectF;

    iget-object v1, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->box:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->box:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3eae147b    # 0.34f

    mul-float/2addr v0, v1

    iget-object v1, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->box:Landroid/graphics/RectF;

    iget-object v2, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget v1, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->strokeColor:I

    if-eqz v1, :cond_2

    iget-object v1, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->box:Landroid/graphics/RectF;

    iget-object v2, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_2
    :goto_0
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    iget-object v0, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    iget-object v0, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v0, p0, Lher/mod/HerShapes$SoftEmblemDrawable;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
