.class public final Lher/mod/HerShapes;
.super Ljava/lang/Object;
.source "HerShapes.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerShapes$GlyphDrawable;,
        Lher/mod/HerShapes$ScallopedDrawable;,
        Lher/mod/HerShapes$SoftEmblemDrawable;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyExpressiveIslandRow(Landroid/view/View;IIIIIIFF)Landroid/graphics/drawable/Drawable;
    .locals 1

    invoke-static {p5, p6, p7, p8}, Lher/mod/HerShapes;->expressiveGroupRadii(IIFF)[F

    move-result-object p5

    new-instance p6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v0, 0x0

    invoke-virtual {p6, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {p6, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p5}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    invoke-virtual {p6, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    if-eqz p3, :cond_0

    if-lez p4, :cond_0

    invoke-virtual {p6, p4, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/4 p3, -0x1

    invoke-virtual {p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p5}, [F->clone()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [F

    invoke-virtual {p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    const p3, 0xffffff

    and-int/2addr p2, p3

    const/high16 p3, 0x32000000

    or-int/2addr p2, p3

    new-instance p3, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-direct {p3, p2, p6, p1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    if-eqz p0, :cond_1

    invoke-virtual {p0, p3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const p2, 0x3f51eb85    # 0.82f

    mul-float/2addr p7, p2

    invoke-static {p8, p7}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-static {p0, p6, p1, p5, p2}, Lher/mod/HerMotion;->bindExpressiveIslandTouch(Landroid/view/View;Landroid/graphics/drawable/GradientDrawable;Landroid/graphics/drawable/GradientDrawable;[FF)V

    :cond_1
    return-object p3
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 0

    if-nez p0, :cond_0

    const/high16 p0, 0x40300000    # 2.75f

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static dpf(Landroid/content/Context;F)F
    .locals 0

    if-nez p0, :cond_0

    const/high16 p0, 0x40300000    # 2.75f

    mul-float/2addr p1, p0

    return p1

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method public static expressiveGroupRadii(IIFF)[F
    .locals 9

    const/4 v0, 0x7

    const/4 v1, 0x6

    const/4 v2, 0x5

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x1

    if-gt p1, v8, :cond_0

    new-array p0, v7, [F

    aput p2, p0, v6

    aput p2, p0, v8

    aput p2, p0, v5

    aput p2, p0, v4

    aput p2, p0, v3

    aput p2, p0, v2

    aput p2, p0, v1

    aput p2, p0, v0

    return-object p0

    :cond_0
    if-gtz p0, :cond_1

    new-array p0, v7, [F

    aput p2, p0, v6

    aput p2, p0, v8

    aput p2, p0, v5

    aput p2, p0, v4

    aput p3, p0, v3

    aput p3, p0, v2

    aput p3, p0, v1

    aput p3, p0, v0

    return-object p0

    :cond_1
    sub-int/2addr p1, v8

    if-lt p0, p1, :cond_2

    new-array p0, v7, [F

    aput p3, p0, v6

    aput p3, p0, v8

    aput p3, p0, v5

    aput p3, p0, v4

    aput p2, p0, v3

    aput p2, p0, v2

    aput p2, p0, v1

    aput p2, p0, v0

    return-object p0

    :cond_2
    new-array p0, v7, [F

    aput p3, p0, v6

    aput p3, p0, v8

    aput p3, p0, v5

    aput p3, p0, v4

    aput p3, p0, v3

    aput p3, p0, v2

    aput p3, p0, v1

    aput p3, p0, v0

    return-object p0
.end method

.method public static gradientCard(IIIIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    filled-new-array {p0, p1}, [I

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v0, p4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_0

    if-lez p3, :cond_0

    invoke-virtual {v0, p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method public static oval(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz p1, :cond_0

    if-lez p2, :cond_0

    invoke-virtual {v0, p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method public static rippleGradientCard(IIIIIF)Landroid/graphics/drawable/Drawable;
    .locals 0

    invoke-static {p0, p1, p3, p4, p5}, Lher/mod/HerShapes;->gradientCard(IIIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    const/4 p1, -0x1

    const/4 p3, 0x0

    invoke-static {p1, p3, p3, p5}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    const p3, 0xffffff

    and-int/2addr p2, p3

    const/high16 p3, 0x36000000

    or-int/2addr p2, p3

    new-instance p3, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-direct {p3, p2, p0, p1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object p3
.end method

.method public static rippleOval(II)Landroid/graphics/drawable/Drawable;
    .locals 2

    const/4 v0, 0x0

    invoke-static {p0, v0, v0}, Lher/mod/HerShapes;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    new-instance v0, Landroid/graphics/drawable/ShapeDrawable;

    new-instance v1, Landroid/graphics/drawable/shapes/OvalShape;

    invoke-direct {v1}, Landroid/graphics/drawable/shapes/OvalShape;-><init>()V

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ShapeDrawable;-><init>(Landroid/graphics/drawable/shapes/Shape;)V

    const v1, 0xffffff

    and-int/2addr p1, v1

    const/high16 v1, 0x36000000

    or-int/2addr p1, v1

    new-instance v1, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-direct {v1, p1, p0, v0}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method public static rippleSquircle(IIIF)Landroid/graphics/drawable/Drawable;
    .locals 1

    const/4 v0, 0x2

    invoke-static {p0, p1, p2, v0, p3}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;
    .locals 0

    invoke-static {p0, p2, p3, p4}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    const/4 p2, -0x1

    const/4 p3, 0x0

    invoke-static {p2, p3, p3, p4}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    const p3, 0xffffff

    and-int/2addr p1, p3

    const/high16 p3, 0x36000000

    or-int/2addr p1, p3

    new-instance p3, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-direct {p3, p1, p0, p2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object p3
.end method

.method public static squircleCard(IIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    const/4 v0, 0x2

    invoke-static {p0, p1, v0, p2}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p1, :cond_0

    if-lez p2, :cond_0

    invoke-virtual {v0, p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method public static storefrontHeroDrawable(IIIIIF)Landroid/graphics/drawable/Drawable;
    .locals 8

    new-instance v7, Lher/mod/HerShapes$1;

    move-object v0, v7

    move v1, p4

    move v2, p3

    move v3, p0

    move v4, p1

    move v5, p5

    move v6, p2

    invoke-direct/range {v0 .. v6}, Lher/mod/HerShapes$1;-><init>(IIIIFI)V

    return-object v7
.end method

.method public static topRoundedSheet(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 p0, 0x8

    new-array p0, p0, [F

    aput p1, p0, v1

    const/4 v1, 0x1

    aput p1, p0, v1

    const/4 v1, 0x2

    aput p1, p0, v1

    const/4 v1, 0x3

    aput p1, p0, v1

    const/4 p1, 0x4

    const/4 v1, 0x0

    aput v1, p0, p1

    const/4 p1, 0x5

    aput v1, p0, p1

    const/4 p1, 0x6

    aput v1, p0, p1

    const/4 p1, 0x7

    aput v1, p0, p1

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    return-object v0
.end method
