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

.field final synthetic val$activeFocus:[Lher/mod/HerBadgesCatalog$BadgeDef;

.field final synthetic val$d:F

.field final synthetic val$hairline:I

.field final synthetic val$shimmerXY:[F

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>([Lher/mod/HerBadgesCatalog$BadgeDef;IFLher/mod/HerTheme;[F)V
    .locals 0

    iput-object p1, p0, Lher/mod/HerBadgesUI$4;->val$activeFocus:[Lher/mod/HerBadgesCatalog$BadgeDef;

    iput p2, p0, Lher/mod/HerBadgesUI$4;->val$hairline:I

    iput p3, p0, Lher/mod/HerBadgesUI$4;->val$d:F

    iput-object p4, p0, Lher/mod/HerBadgesUI$4;->val$theme:Lher/mod/HerTheme;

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
    .locals 14

    iget-object v0, p0, Lher/mod/HerBadgesUI$4;->val$activeFocus:[Lher/mod/HerBadgesCatalog$BadgeDef;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lher/mod/HerBadgesUI$4;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-lez v3, :cond_3

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-gtz v3, :cond_1

    goto/16 :goto_1

    :cond_1
    iget-object v3, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    iget v4, v2, Landroid/graphics/Rect;->left:I

    iget v5, p0, Lher/mod/HerBadgesUI$4;->val$hairline:I

    add-int/2addr v4, v5

    int-to-float v4, v4

    iget v5, v2, Landroid/graphics/Rect;->top:I

    iget v6, p0, Lher/mod/HerBadgesUI$4;->val$hairline:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    iget v6, v2, Landroid/graphics/Rect;->right:I

    iget v7, p0, Lher/mod/HerBadgesUI$4;->val$hairline:I

    sub-int/2addr v6, v7

    int-to-float v6, v6

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    iget v7, p0, Lher/mod/HerBadgesUI$4;->val$hairline:I

    sub-int/2addr v2, v7

    int-to-float v2, v2

    invoke-virtual {v3, v4, v5, v6, v2}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v2, 0x41c00000    # 24.0f

    iget v3, p0, Lher/mod/HerBadgesUI$4;->val$d:F

    mul-float/2addr v3, v2

    iget-object v2, p0, Lher/mod/HerBadgesUI$4;->val$theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->surfaceElevated:I

    iget v4, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->bg:I

    iget-object v5, p0, Lher/mod/HerBadgesUI$4;->val$theme:Lher/mod/HerTheme;

    iget-boolean v5, v5, Lher/mod/HerTheme;->isDark:Z

    if-eqz v5, :cond_2

    const v5, 0x3e75c28f    # 0.24f

    goto :goto_0

    :cond_2
    const v5, 0x3e23d70a    # 0.16f

    :goto_0
    invoke-static {v2, v4, v5}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v12

    iget-object v2, p0, Lher/mod/HerBadgesUI$4;->bgP:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lher/mod/HerBadgesUI$4;->bgP:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    iget-object v5, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    iget v7, v5, Landroid/graphics/RectF;->left:F

    iget-object v5, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    iget v8, v5, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    iget v9, v5, Landroid/graphics/RectF;->right:F

    iget-object v5, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    iget v10, v5, Landroid/graphics/RectF;->bottom:F

    iget-object v5, p0, Lher/mod/HerBadgesUI$4;->val$theme:Lher/mod/HerTheme;

    iget v11, v5, Lher/mod/HerTheme;->surfaceCard:I

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v6, v4

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    iget-object v4, p0, Lher/mod/HerBadgesUI$4;->bgP:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v2, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v4, p0, Lher/mod/HerBadgesUI$4;->val$shimmerXY:[F

    aget v1, v4, v1

    iget-object v4, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float/2addr v1, v4

    const v4, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, v4

    add-float/2addr v2, v1

    iget-object v1, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v4, p0, Lher/mod/HerBadgesUI$4;->val$shimmerXY:[F

    const/4 v5, 0x1

    aget v4, v4, v5

    iget-object v5, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    mul-float/2addr v4, v5

    const v5, 0x3eae147b    # 0.34f

    mul-float/2addr v4, v5

    add-float/2addr v1, v4

    iget-object v4, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v5, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const v5, 0x3f1eb852    # 0.62f

    mul-float v11, v4, v5

    iget-object v4, p0, Lher/mod/HerBadgesUI$4;->glowP:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v12, p0, Lher/mod/HerBadgesUI$4;->glowP:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/RadialGradient;

    iget v0, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->bg:I

    const v4, 0xffffff

    and-int/2addr v0, v4

    const/high16 v4, 0x36000000

    or-int v8, v0, v4

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v13

    move v5, v2

    move v6, v1

    move v7, v11

    invoke-direct/range {v4 .. v10}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    iget-object v5, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v5, v3, v3, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v4, p0, Lher/mod/HerBadgesUI$4;->glowP:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v11, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$4;->rimP:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$4;->rimP:Landroid/graphics/Paint;

    iget v1, p0, Lher/mod/HerBadgesUI$4;->val$hairline:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$4;->rimP:Landroid/graphics/Paint;

    iget-object v1, p0, Lher/mod/HerBadgesUI$4;->val$theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$4;->rect:Landroid/graphics/RectF;

    iget-object v1, p0, Lher/mod/HerBadgesUI$4;->rimP:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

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
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
