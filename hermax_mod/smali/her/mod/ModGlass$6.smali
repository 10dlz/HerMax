.class Lher/mod/ModGlass$6;
.super Landroid/graphics/drawable/Drawable;
.source "ModGlass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModGlass;->styleChatToolbar(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final fillP:Landroid/graphics/Paint;

.field private final lineP:Landroid/graphics/Paint;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$d:F


# direct methods
.method constructor <init>(Landroid/content/Context;F)V
    .locals 0

    iput-object p1, p0, Lher/mod/ModGlass$6;->val$ctx:Landroid/content/Context;

    iput p2, p0, Lher/mod/ModGlass$6;->val$d:F

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/ModGlass$6;->fillP:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/ModGlass$6;->lineP:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 12

    invoke-virtual {p0}, Lher/mod/ModGlass$6;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-gtz v1, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v1, p0, Lher/mod/ModGlass$6;->val$ctx:Landroid/content/Context;

    invoke-static {v1}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v1

    iget-boolean v2, v1, Lher/mod/HerTheme;->isDark:Z

    if-eqz v2, :cond_1

    const/16 v2, 0xda

    goto :goto_0

    :cond_1
    const/16 v2, 0xea

    :goto_0
    iget v3, v1, Lher/mod/HerTheme;->surfaceElevated:I

    invoke-static {v3, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v9

    iget v3, v1, Lher/mod/HerTheme;->surfaceCard:I

    iget v4, v1, Lher/mod/HerTheme;->primaryContainer:I

    const v5, 0x3df5c28f    # 0.12f

    invoke-static {v3, v4, v5}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v3

    invoke-static {v3, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v10

    iget-object v2, p0, Lher/mod/ModGlass$6;->fillP:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lher/mod/ModGlass$6;->fillP:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    iget v4, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v4

    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v8, v4

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v4, v3

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, p0, Lher/mod/ModGlass$6;->fillP:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    iget-object v2, p0, Lher/mod/ModGlass$6;->fillP:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, p0, Lher/mod/ModGlass$6;->lineP:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lher/mod/ModGlass$6;->lineP:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    iget v4, p0, Lher/mod/ModGlass$6;->val$d:F

    mul-float/2addr v4, v3

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, p0, Lher/mod/ModGlass$6;->lineP:Landroid/graphics/Paint;

    iget v1, v1, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    iget-object v2, p0, Lher/mod/ModGlass$6;->lineP:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    sub-float v7, v1, v2

    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v1

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v6, v0

    iget-object v8, p0, Lher/mod/ModGlass$6;->lineP:Landroid/graphics/Paint;

    move-object v3, p1

    move v5, v7

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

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
