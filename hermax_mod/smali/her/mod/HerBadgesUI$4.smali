.class Lher/mod/HerBadgesUI$4;
.super Landroid/graphics/drawable/Drawable;
.source "HerBadgesUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->showHolderSheet(Landroid/app/Activity;JLjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final bgP:Landroid/graphics/Paint;

.field private final glowP:Landroid/graphics/Paint;

.field private final rect:Landroid/graphics/RectF;

.field private final rimP:Landroid/graphics/Paint;

.field final synthetic val$d:F

.field final synthetic val$focus:Lher/mod/HerBadgesCatalog$BadgeDef;

.field final synthetic val$hairline:I

.field final synthetic val$shimmerXY:[F

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(IFLher/mod/HerTheme;Lher/mod/HerBadgesCatalog$BadgeDef;[F)V
    .locals 0

    iput p1, p0, Lher/mod/HerBadgesUI$4;->val$hairline:I

    iput p2, p0, Lher/mod/HerBadgesUI$4;->val$d:F

    iput-object p3, p0, Lher/mod/HerBadgesUI$4;->val$theme:Lher/mod/HerTheme;

    iput-object p4, p0, Lher/mod/HerBadgesUI$4;->val$focus:Lher/mod/HerBadgesCatalog$BadgeDef;

    iput-object p5, p0, Lher/mod/HerBadgesUI$4;->val$shimmerXY:[F

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerBadgesUI$4;->bgP:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerBadgesUI$4;->glowP:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerBadgesUI$4;->rimP:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 13

    invoke-virtual {p0}, Lher/mod/HerBadgesUI$4;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-gtz v1, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v1, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    iget v3, p0, Lher/mod/HerBadgesUI$4;->val$hairline:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, v0, Landroid/graphics/Rect;->top:I

    iget v4, p0, Lher/mod/HerBadgesUI$4;->val$hairline:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    iget v4, v0, Landroid/graphics/Rect;->right:I

    iget v5, p0, Lher/mod/HerBadgesUI$4;->val$hairline:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget v5, p0, Lher/mod/HerBadgesUI$4;->val$hairline:I

    sub-int/2addr v0, v5

    int-to-float v0, v0

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v0, 0x41c00000    # 24.0f

    iget v1, p0, Lher/mod/HerBadgesUI$4;->val$d:F

    mul-float/2addr v1, v0

    iget-object v0, p0, Lher/mod/HerBadgesUI$4;->val$theme:Lher/mod/HerTheme;

    iget v0, v0, Lher/mod/HerTheme;->surfaceElevated:I

    iget-object v2, p0, Lher/mod/HerBadgesUI$4;->val$focus:Lher/mod/HerBadgesCatalog$BadgeDef;

    iget v2, v2, Lher/mod/HerBadgesCatalog$BadgeDef;->bg:I

    iget-object v3, p0, Lher/mod/HerBadgesUI$4;->val$theme:Lher/mod/HerTheme;

    iget-boolean v3, v3, Lher/mod/HerTheme;->isDark:Z

    if-eqz v3, :cond_1

    const v3, 0x3e75c28f    # 0.24f

    goto :goto_0

    :cond_1
    const v3, 0x3e23d70a    # 0.16f

    :goto_0
    invoke-static {v0, v2, v3}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v10

    iget-object v0, p0, Lher/mod/HerBadgesUI$4;->bgP:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$4;->bgP:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    iget-object v3, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    iget v5, v3, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    iget v6, v3, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    iget v7, v3, Landroid/graphics/RectF;->right:F

    iget-object v3, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    iget v8, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v3, p0, Lher/mod/HerBadgesUI$4;->val$theme:Lher/mod/HerTheme;

    iget v9, v3, Lher/mod/HerTheme;->surfaceCard:I

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v2

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v0, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Lher/mod/HerBadgesUI$4;->bgP:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v2, p0, Lher/mod/HerBadgesUI$4;->val$shimmerXY:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    iget-object v3, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr v2, v3

    const v3, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    iget-object v2, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v3, p0, Lher/mod/HerBadgesUI$4;->val$shimmerXY:[F

    const/4 v4, 0x1

    aget v3, v3, v4

    iget-object v4, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    mul-float/2addr v3, v4

    const v4, 0x3eae147b    # 0.34f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iget-object v3, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget-object v4, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v4, 0x3f1eb852    # 0.62f

    mul-float v10, v3, v4

    iget-object v3, p0, Lher/mod/HerBadgesUI$4;->glowP:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v11, p0, Lher/mod/HerBadgesUI$4;->glowP:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/RadialGradient;

    iget-object v3, p0, Lher/mod/HerBadgesUI$4;->val$focus:Lher/mod/HerBadgesCatalog$BadgeDef;

    iget v3, v3, Lher/mod/HerBadgesCatalog$BadgeDef;->bg:I

    const v4, 0xffffff

    and-int/2addr v3, v4

    const/high16 v4, 0x36000000

    or-int v7, v3, v4

    const/4 v8, 0x0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v3, v12

    move v4, v0

    move v5, v2

    move v6, v10

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v3

    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    iget-object v5, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v5, v1, v1, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v4, p0, Lher/mod/HerBadgesUI$4;->glowP:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v10, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$4;->rimP:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$4;->rimP:Landroid/graphics/Paint;

    iget v2, p0, Lher/mod/HerBadgesUI$4;->val$hairline:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$4;->rimP:Landroid/graphics/Paint;

    iget-object v2, p0, Lher/mod/HerBadgesUI$4;->val$theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    iget-object v2, p0, Lher/mod/HerBadgesUI$4;->rimP:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void

    :cond_2
    :goto_1
    return-void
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
