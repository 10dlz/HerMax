.class Lher/mod/HerShapes$1;
.super Landroid/graphics/drawable/Drawable;
.source "HerShapes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerShapes;->storefrontHeroDrawable(IIIIIF)Landroid/graphics/drawable/Drawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private baseR:F

.field private final bgPaint:Landroid/graphics/Paint;

.field private final box:Landroid/graphics/RectF;

.field private final clip:Landroid/graphics/Path;

.field private final glowPaint:Landroid/graphics/Paint;

.field private orbR:F

.field private orbX:F

.field private orbY:F

.field private final orbitPaint:Landroid/graphics/Paint;

.field private final rimPaint:Landroid/graphics/Paint;

.field final synthetic val$motifColor:I

.field final synthetic val$radiusPx:F

.field final synthetic val$strokeColor:I

.field final synthetic val$strokePx:I

.field final synthetic val$surfaceColor:I

.field final synthetic val$tintColor:I


# direct methods
.method constructor <init>(IIIIFI)V
    .locals 0

    iput p1, p0, Lher/mod/HerShapes$1;->val$strokePx:I

    iput p2, p0, Lher/mod/HerShapes$1;->val$strokeColor:I

    iput p3, p0, Lher/mod/HerShapes$1;->val$surfaceColor:I

    iput p4, p0, Lher/mod/HerShapes$1;->val$tintColor:I

    iput p5, p0, Lher/mod/HerShapes$1;->val$radiusPx:F

    iput p6, p0, Lher/mod/HerShapes$1;->val$motifColor:I

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerShapes$1;->bgPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerShapes$1;->glowPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerShapes$1;->orbitPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerShapes$1;->rimPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lher/mod/HerShapes$1;->clip:Landroid/graphics/Path;

    iget-object p1, p0, Lher/mod/HerShapes$1;->bgPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/HerShapes$1;->glowPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/HerShapes$1;->orbitPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/HerShapes$1;->orbitPaint:Landroid/graphics/Paint;

    iget p2, p0, Lher/mod/HerShapes$1;->val$strokePx:I

    int-to-float p2, p2

    const p3, 0x3f666666    # 0.9f

    mul-float/2addr p2, p3

    const/high16 p3, 0x3fc00000    # 1.5f

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lher/mod/HerShapes$1;->rimPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/HerShapes$1;->rimPaint:Landroid/graphics/Paint;

    iget p2, p0, Lher/mod/HerShapes$1;->val$strokePx:I

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lher/mod/HerShapes$1;->rimPaint:Landroid/graphics/Paint;

    iget p2, p0, Lher/mod/HerShapes$1;->val$strokeColor:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    iget-object v0, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_2

    iget-object v0, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object v0, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    iget v1, p0, Lher/mod/HerShapes$1;->val$radiusPx:F

    iget v2, p0, Lher/mod/HerShapes$1;->val$radiusPx:F

    iget-object v3, p0, Lher/mod/HerShapes$1;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    iget-object v1, p0, Lher/mod/HerShapes$1;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget v1, p0, Lher/mod/HerShapes$1;->orbX:F

    iget v2, p0, Lher/mod/HerShapes$1;->orbY:F

    iget v3, p0, Lher/mod/HerShapes$1;->orbR:F

    iget-object v4, p0, Lher/mod/HerShapes$1;->glowPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lher/mod/HerShapes$1;->orbitPaint:Landroid/graphics/Paint;

    iget v2, p0, Lher/mod/HerShapes$1;->val$motifColor:I

    const v3, 0xffffff

    and-int/2addr v2, v3

    const/high16 v4, 0x1a000000

    or-int/2addr v2, v4

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, Lher/mod/HerShapes$1;->baseR:F

    const v4, 0x3e6147ae    # 0.22f

    mul-float/2addr v2, v4

    sub-float/2addr v1, v2

    iget v2, p0, Lher/mod/HerShapes$1;->orbX:F

    iget v4, p0, Lher/mod/HerShapes$1;->baseR:F

    iget-object v5, p0, Lher/mod/HerShapes$1;->orbitPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v2, p0, Lher/mod/HerShapes$1;->orbX:F

    iget v4, p0, Lher/mod/HerShapes$1;->baseR:F

    const v5, 0x3fc66666    # 1.55f

    mul-float/2addr v4, v5

    iget-object v5, p0, Lher/mod/HerShapes$1;->orbitPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, p0, Lher/mod/HerShapes$1;->orbitPaint:Landroid/graphics/Paint;

    iget v4, p0, Lher/mod/HerShapes$1;->val$motifColor:I

    and-int/2addr v3, v4

    const/high16 v4, 0xf000000

    or-int/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, p0, Lher/mod/HerShapes$1;->orbX:F

    iget v3, p0, Lher/mod/HerShapes$1;->baseR:F

    const v4, 0x4009999a    # 2.15f

    mul-float/2addr v3, v4

    iget-object v4, p0, Lher/mod/HerShapes$1;->orbitPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    iget v0, p0, Lher/mod/HerShapes$1;->val$strokeColor:I

    if-eqz v0, :cond_1

    iget v0, p0, Lher/mod/HerShapes$1;->val$strokePx:I

    if-lez v0, :cond_1

    iget-object v0, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    iget v1, p0, Lher/mod/HerShapes$1;->val$radiusPx:F

    iget v2, p0, Lher/mod/HerShapes$1;->val$radiusPx:F

    iget-object v3, p0, Lher/mod/HerShapes$1;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_1
    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 10

    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-gtz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    iget v0, p0, Lher/mod/HerShapes$1;->val$strokePx:I

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v2, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    iget v3, p1, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    add-float/2addr v3, v0

    iget v4, p1, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    add-float/2addr v4, v0

    iget v5, p1, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    sub-float/2addr v5, v0

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float p1, p1

    sub-float/2addr p1, v0

    invoke-virtual {v2, v3, v4, v5, p1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p1, p0, Lher/mod/HerShapes$1;->bgPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    iget-object v2, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    iget v3, v2, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    iget v4, v2, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    iget v5, v2, Landroid/graphics/RectF;->right:F

    iget-object v2, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    iget v6, v2, Landroid/graphics/RectF;->bottom:F

    iget v7, p0, Lher/mod/HerShapes$1;->val$surfaceColor:I

    iget v8, p0, Lher/mod/HerShapes$1;->val$tintColor:I

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object p1, p0, Lher/mod/HerShapes$1;->clip:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    iget-object p1, p0, Lher/mod/HerShapes$1;->clip:Landroid/graphics/Path;

    iget-object v0, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    iget v2, p0, Lher/mod/HerShapes$1;->val$radiusPx:F

    iget v3, p0, Lher/mod/HerShapes$1;->val$radiusPx:F

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    iget-object p1, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const v2, 0x3e0f5c29    # 0.14f

    mul-float/2addr v0, v2

    sub-float/2addr p1, v0

    iput p1, p0, Lher/mod/HerShapes$1;->orbX:F

    iget-object p1, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    iget-object v0, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const v2, 0x3e23d70a    # 0.16f

    mul-float/2addr v0, v2

    add-float/2addr p1, v0

    iput p1, p0, Lher/mod/HerShapes$1;->orbY:F

    iget-object p1, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    iget-object v0, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const v0, 0x3ee147ae    # 0.44f

    mul-float/2addr p1, v0

    iput p1, p0, Lher/mod/HerShapes$1;->orbR:F

    iget-object p1, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    iget-object v0, p0, Lher/mod/HerShapes$1;->box:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const v0, 0x3e75c28f    # 0.24f

    mul-float/2addr p1, v0

    iput p1, p0, Lher/mod/HerShapes$1;->baseR:F

    iget-object p1, p0, Lher/mod/HerShapes$1;->glowPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RadialGradient;

    iget v3, p0, Lher/mod/HerShapes$1;->orbX:F

    iget v4, p0, Lher/mod/HerShapes$1;->orbY:F

    iget v2, p0, Lher/mod/HerShapes$1;->orbR:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget v1, p0, Lher/mod/HerShapes$1;->val$motifColor:I

    const v2, 0xffffff

    and-int/2addr v1, v2

    const/high16 v2, 0x22000000

    or-int v6, v1, v2

    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public setAlpha(I)V
    .locals 1

    iget-object v0, p0, Lher/mod/HerShapes$1;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    iget-object v0, p0, Lher/mod/HerShapes$1;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
