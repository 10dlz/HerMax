.class Lher/mod/ModGlass$2;
.super Landroid/graphics/drawable/Drawable;
.source "ModGlass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModGlass;->applyChatInputCapsuleNow(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final box:Landroid/graphics/RectF;

.field private final fillP:Landroid/graphics/Paint;

.field private final rimP:Landroid/graphics/Paint;

.field private final sheenBox:Landroid/graphics/RectF;

.field private final sheenP:Landroid/graphics/Paint;

.field final synthetic val$d:F

.field final synthetic val$focusGlow:[F

.field final synthetic val$radiusPx:F

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(FFLher/mod/HerTheme;[F)V
    .locals 0

    iput p1, p0, Lher/mod/ModGlass$2;->val$d:F

    iput p2, p0, Lher/mod/ModGlass$2;->val$radiusPx:F

    iput-object p3, p0, Lher/mod/ModGlass$2;->val$theme:Lher/mod/HerTheme;

    iput-object p4, p0, Lher/mod/ModGlass$2;->val$focusGlow:[F

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/ModGlass$2;->fillP:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/ModGlass$2;->sheenP:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/ModGlass$2;->rimP:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lher/mod/ModGlass$2;->sheenBox:Landroid/graphics/RectF;

    iget-object p1, p0, Lher/mod/ModGlass$2;->fillP:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/ModGlass$2;->sheenP:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/ModGlass$2;->rimP:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 14

    invoke-virtual {p0}, Lher/mod/ModGlass$2;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_4

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-gtz v1, :cond_0

    goto/16 :goto_3

    :cond_0
    iget v1, p0, Lher/mod/ModGlass$2;->val$d:F

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v4, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    iget v5, v0, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    add-float/2addr v5, v1

    iget v6, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    add-float/2addr v6, v1

    iget v7, v0, Landroid/graphics/Rect;->right:I

    int-to-float v7, v7

    sub-float/2addr v7, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    sub-float/2addr v0, v1

    invoke-virtual {v4, v5, v6, v7, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget v0, p0, Lher/mod/ModGlass$2;->val$radiusPx:F

    iget-object v1, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v1, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget-object v1, p0, Lher/mod/ModGlass$2;->val$theme:Lher/mod/HerTheme;

    iget-boolean v1, v1, Lher/mod/HerTheme;->isDark:Z

    if-eqz v1, :cond_1

    const/16 v1, 0xde

    goto :goto_0

    :cond_1
    const/16 v1, 0xec

    :goto_0
    iget-object v4, p0, Lher/mod/ModGlass$2;->val$theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->surfaceElevated:I

    iget-object v5, p0, Lher/mod/ModGlass$2;->val$theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->primaryContainer:I

    const v6, 0x3e6147ae    # 0.22f

    invoke-static {v4, v5, v6}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v4

    invoke-static {v4, v1}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v10

    iget-object v4, p0, Lher/mod/ModGlass$2;->val$theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->surfaceCard:I

    add-int/lit8 v1, v1, 0xa

    const/16 v5, 0xfa

    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v4, v1}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v11

    iget-object v1, p0, Lher/mod/ModGlass$2;->fillP:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    iget-object v5, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    iget v7, v5, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    iget v9, v5, Landroid/graphics/RectF;->bottom:F

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v5, v4

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    iget-object v4, p0, Lher/mod/ModGlass$2;->fillP:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lher/mod/ModGlass$2;->fillP:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, p0, Lher/mod/ModGlass$2;->sheenBox:Landroid/graphics/RectF;

    iget-object v5, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    iget v6, p0, Lher/mod/ModGlass$2;->val$d:F

    const/high16 v7, 0x40000000    # 2.0f

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    iget-object v6, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    iget v8, p0, Lher/mod/ModGlass$2;->val$d:F

    mul-float/2addr v8, v2

    add-float/2addr v6, v8

    iget-object v2, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    iget v8, p0, Lher/mod/ModGlass$2;->val$d:F

    mul-float/2addr v8, v7

    sub-float/2addr v2, v8

    iget-object v7, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget-object v8, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v8

    const v9, 0x3eeb851f    # 0.46f

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    invoke-virtual {v1, v5, v6, v2, v7}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v1, p0, Lher/mod/ModGlass$2;->val$theme:Lher/mod/HerTheme;

    iget-boolean v1, v1, Lher/mod/HerTheme;->isDark:Z

    if-eqz v1, :cond_2

    const/16 v1, 0x1e

    goto :goto_1

    :cond_2
    const/16 v1, 0x78

    :goto_1
    iget-object v2, p0, Lher/mod/ModGlass$2;->sheenP:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/LinearGradient;

    iget-object v5, p0, Lher/mod/ModGlass$2;->sheenBox:Landroid/graphics/RectF;

    iget v7, v5, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lher/mod/ModGlass$2;->sheenBox:Landroid/graphics/RectF;

    iget v9, v5, Landroid/graphics/RectF;->bottom:F

    const/16 v5, 0xff

    invoke-static {v1, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v10

    const v11, 0xffffff

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v5, v13

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, p0, Lher/mod/ModGlass$2;->sheenBox:Landroid/graphics/RectF;

    iget-object v2, p0, Lher/mod/ModGlass$2;->sheenP:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lher/mod/ModGlass$2;->sheenP:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, p0, Lher/mod/ModGlass$2;->val$focusGlow:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v2, p0, Lher/mod/ModGlass$2;->rimP:Landroid/graphics/Paint;

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v1

    const v5, 0x3f866666    # 1.05f

    add-float/2addr v3, v5

    iget v5, p0, Lher/mod/ModGlass$2;->val$d:F

    mul-float/2addr v3, v5

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, p0, Lher/mod/ModGlass$2;->val$theme:Lher/mod/HerTheme;

    iget-boolean v2, v2, Lher/mod/HerTheme;->isDark:Z

    if-eqz v2, :cond_3

    const v2, 0x48ffffff

    goto :goto_2

    :cond_3
    const v2, -0x6f000001

    :goto_2
    iget-object v3, p0, Lher/mod/ModGlass$2;->val$theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->primaryAccent:I

    const v5, 0x3ee66666    # 0.45f

    mul-float/2addr v5, v1

    const v6, 0x3eb33333    # 0.35f

    add-float/2addr v5, v6

    invoke-static {v2, v3, v5}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v11

    iget-object v2, p0, Lher/mod/ModGlass$2;->val$theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->strokeSubtle:I

    iget-object v3, p0, Lher/mod/ModGlass$2;->val$theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->primaryAccent:I

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v1, v5

    const v5, 0x3e4ccccd    # 0.2f

    add-float/2addr v1, v5

    invoke-static {v2, v3, v1}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v12

    iget-object v1, p0, Lher/mod/ModGlass$2;->rimP:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    iget-object v3, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    iget v7, v3, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    iget v8, v3, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    iget v9, v3, Landroid/graphics/RectF;->right:F

    iget-object v3, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    iget v10, v3, Landroid/graphics/RectF;->bottom:F

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v6, v2

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, p0, Lher/mod/ModGlass$2;->box:Landroid/graphics/RectF;

    iget-object v2, p0, Lher/mod/ModGlass$2;->rimP:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object p1, p0, Lher/mod/ModGlass$2;->rimP:Landroid/graphics/Paint;

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    :cond_4
    :goto_3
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
