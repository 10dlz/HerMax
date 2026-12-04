.class public final Lher/mod/HerSwitch;
.super Landroid/view/View;
.source "HerSwitch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerSwitch$OnCheckedChangeListener;
    }
.end annotation


# instance fields
.field private final borderPaint:Landroid/graphics/Paint;

.field private checked:Z

.field private final density:F

.field private final iconPaint:Landroid/graphics/Paint;

.field private final iconPath:Landroid/graphics/Path;

.field private listener:Lher/mod/HerSwitch$OnCheckedChangeListener;

.field private progress:F

.field private final progressSpring:Lher/mod/HerMotion$Spring;

.field private squish:F

.field private final squishSpring:Lher/mod/HerMotion$Spring;

.field private theme:Lher/mod/HerTheme;

.field private final thumbPaint:Landroid/graphics/Paint;

.field private final thumbRect:Landroid/graphics/RectF;

.field private final trackPaint:Landroid/graphics/Paint;

.field private final trackRect:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lher/mod/HerTheme;Z)V
    .locals 3

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerSwitch;->trackPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerSwitch;->borderPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerSwitch;->thumbPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerSwitch;->iconPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lher/mod/HerSwitch;->trackRect:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lher/mod/HerSwitch;->thumbRect:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lher/mod/HerSwitch;->iconPath:Landroid/graphics/Path;

    const/4 v0, 0x0

    iput v0, p0, Lher/mod/HerSwitch;->squish:F

    iput-object p2, p0, Lher/mod/HerSwitch;->theme:Lher/mod/HerTheme;

    iput-boolean p3, p0, Lher/mod/HerSwitch;->checked:Z

    if-eqz p3, :cond_0

    const/high16 p2, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    move p2, v0

    :goto_0
    iput p2, p0, Lher/mod/HerSwitch;->progress:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lher/mod/HerSwitch;->density:F

    iget-object p1, p0, Lher/mod/HerSwitch;->iconPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/HerSwitch;->iconPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object p1, p0, Lher/mod/HerSwitch;->iconPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    new-instance p1, Lher/mod/HerSwitch$1;

    invoke-direct {p1, p0}, Lher/mod/HerSwitch$1;-><init>(Lher/mod/HerSwitch;)V

    new-instance p2, Lher/mod/HerMotion$Spring;

    iget p3, p0, Lher/mod/HerSwitch;->progress:F

    invoke-direct {p2, p3}, Lher/mod/HerMotion$Spring;-><init>(F)V

    const/high16 p3, 0x43f00000    # 480.0f

    const v2, 0x3f23d70a    # 0.64f

    invoke-virtual {p2, p3, v2}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p2

    const p3, 0x3b03126f    # 0.002f

    invoke-virtual {p2, p3}, Lher/mod/HerMotion$Spring;->setPrecision(F)Lher/mod/HerMotion$Spring;

    move-result-object p2

    iput-object p2, p0, Lher/mod/HerSwitch;->progressSpring:Lher/mod/HerMotion$Spring;

    new-instance p2, Lher/mod/HerMotion$Spring;

    invoke-direct {p2, v0}, Lher/mod/HerMotion$Spring;-><init>(F)V

    const/high16 p3, 0x44200000    # 640.0f

    const v0, 0x3f47ae14    # 0.78f

    invoke-virtual {p2, p3, v0}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p2

    const p3, 0x3b449ba6    # 0.003f

    invoke-virtual {p2, p3}, Lher/mod/HerMotion$Spring;->setPrecision(F)Lher/mod/HerMotion$Spring;

    move-result-object p2

    iput-object p2, p0, Lher/mod/HerSwitch;->squishSpring:Lher/mod/HerMotion$Spring;

    iget-object p2, p0, Lher/mod/HerSwitch;->progressSpring:Lher/mod/HerMotion$Spring;

    invoke-virtual {p2, p1}, Lher/mod/HerMotion$Spring;->setListener(Lher/mod/HerMotion$SpringUpdateListener;)Lher/mod/HerMotion$Spring;

    iget-object p2, p0, Lher/mod/HerSwitch;->squishSpring:Lher/mod/HerMotion$Spring;

    invoke-virtual {p2, p1}, Lher/mod/HerMotion$Spring;->setListener(Lher/mod/HerMotion$SpringUpdateListener;)Lher/mod/HerMotion$Spring;

    invoke-virtual {p0, v1}, Lher/mod/HerSwitch;->setClickable(Z)V

    invoke-virtual {p0, v1}, Lher/mod/HerSwitch;->setFocusable(Z)V

    new-instance p1, Lher/mod/HerSwitch$2;

    invoke-direct {p1, p0}, Lher/mod/HerSwitch$2;-><init>(Lher/mod/HerSwitch;)V

    invoke-virtual {p0, p1}, Lher/mod/HerSwitch;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$002(Lher/mod/HerSwitch;F)F
    .locals 0

    iput p1, p0, Lher/mod/HerSwitch;->progress:F

    return p1
.end method

.method static synthetic access$100(Lher/mod/HerSwitch;)Lher/mod/HerMotion$Spring;
    .locals 0

    iget-object p0, p0, Lher/mod/HerSwitch;->progressSpring:Lher/mod/HerMotion$Spring;

    return-object p0
.end method

.method static synthetic access$202(Lher/mod/HerSwitch;F)F
    .locals 0

    iput p1, p0, Lher/mod/HerSwitch;->squish:F

    return p1
.end method

.method static synthetic access$300(Lher/mod/HerSwitch;)Lher/mod/HerMotion$Spring;
    .locals 0

    iget-object p0, p0, Lher/mod/HerSwitch;->squishSpring:Lher/mod/HerMotion$Spring;

    return-object p0
.end method

.method static synthetic access$400(Lher/mod/HerSwitch;)Z
    .locals 0

    iget-boolean p0, p0, Lher/mod/HerSwitch;->checked:Z

    return p0
.end method

.method static synthetic access$500(Lher/mod/HerSwitch;)Lher/mod/HerSwitch$OnCheckedChangeListener;
    .locals 0

    iget-object p0, p0, Lher/mod/HerSwitch;->listener:Lher/mod/HerSwitch$OnCheckedChangeListener;

    return-object p0
.end method

.method private static lerpColor(IIF)I
    .locals 7

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    ushr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 p0, p0, 0xff

    ushr-int/lit8 v3, p1, 0x18

    and-int/lit16 v3, v3, 0xff

    shr-int/lit8 v4, p1, 0x10

    and-int/lit16 v4, v4, 0xff

    shr-int/lit8 v5, p1, 0x8

    and-int/lit16 v5, v5, 0xff

    and-int/lit16 p1, p1, 0xff

    int-to-float v6, v0

    sub-int/2addr v3, v0

    int-to-float v0, v3

    mul-float/2addr v0, p2

    add-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v3, v1

    sub-int/2addr v4, v1

    int-to-float v1, v4

    mul-float/2addr v1, p2

    add-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v3, v2

    sub-int/2addr v5, v2

    int-to-float v2, v5

    mul-float/2addr v2, p2

    add-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-float v3, p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v3, p0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v0, v1, v2, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method private static withAlpha(II)I
    .locals 1

    const/16 v0, 0xff

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const v0, 0xffffff

    and-int/2addr p0, v0

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method public isChecked()Z
    .locals 1

    iget-boolean v0, p0, Lher/mod/HerSwitch;->checked:Z

    return v0
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    iget-object v0, p0, Lher/mod/HerSwitch;->progressSpring:Lher/mod/HerMotion$Spring;

    invoke-virtual {v0}, Lher/mod/HerMotion$Spring;->cancel()V

    iget-object v0, p0, Lher/mod/HerSwitch;->squishSpring:Lher/mod/HerMotion$Spring;

    invoke-virtual {v0}, Lher/mod/HerMotion$Spring;->cancel()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lher/mod/HerSwitch;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lher/mod/HerSwitch;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_6

    cmpg-float v3, v1, v2

    if-lez v3, :cond_6

    iget-object v3, p0, Lher/mod/HerSwitch;->theme:Lher/mod/HerTheme;

    if-nez v3, :cond_0

    goto/16 :goto_4

    :cond_0
    iget v3, p0, Lher/mod/HerSwitch;->density:F

    const/high16 v4, 0x3fc00000    # 1.5f

    mul-float/2addr v3, v4

    iget-object v5, p0, Lher/mod/HerSwitch;->trackRect:Landroid/graphics/RectF;

    sub-float v6, v0, v3

    sub-float v7, v1, v3

    invoke-virtual {v5, v3, v3, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v5, v3

    sub-float v5, v1, v5

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v5, v7

    iget v8, p0, Lher/mod/HerSwitch;->progress:F

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v9, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-static {v2, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iget-object v10, p0, Lher/mod/HerSwitch;->theme:Lher/mod/HerTheme;

    iget v10, v10, Lher/mod/HerTheme;->surfaceElevated:I

    iget-object v11, p0, Lher/mod/HerSwitch;->theme:Lher/mod/HerTheme;

    iget v11, v11, Lher/mod/HerTheme;->primaryAccent:I

    invoke-static {v10, v11, v8}, Lher/mod/HerSwitch;->lerpColor(IIF)I

    move-result v10

    iget-object v11, p0, Lher/mod/HerSwitch;->trackPaint:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v11, p0, Lher/mod/HerSwitch;->trackPaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v10}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v10, p0, Lher/mod/HerSwitch;->trackRect:Landroid/graphics/RectF;

    iget-object v11, p0, Lher/mod/HerSwitch;->trackPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v10, v5, v5, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v10, 0x3f7d70a4    # 0.99f

    cmpg-float v10, v8, v10

    if-gez v10, :cond_2

    iget-object v10, p0, Lher/mod/HerSwitch;->borderPaint:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v10, p0, Lher/mod/HerSwitch;->borderPaint:Landroid/graphics/Paint;

    const v11, 0x3fd33333    # 1.65f

    iget v12, p0, Lher/mod/HerSwitch;->density:F

    mul-float/2addr v12, v11

    invoke-static {v4, v12}, Ljava/lang/Math;->max(FF)F

    move-result v11

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sub-float v10, v9, v8

    iget-object v11, p0, Lher/mod/HerSwitch;->theme:Lher/mod/HerTheme;

    iget-boolean v11, v11, Lher/mod/HerTheme;->isDark:Z

    if-eqz v11, :cond_1

    const/16 v11, 0x80

    goto :goto_0

    :cond_1
    const/16 v11, 0x9c

    :goto_0
    int-to-float v11, v11

    mul-float/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    iget-object v11, p0, Lher/mod/HerSwitch;->borderPaint:Landroid/graphics/Paint;

    iget-object v12, p0, Lher/mod/HerSwitch;->theme:Lher/mod/HerTheme;

    iget v12, v12, Lher/mod/HerTheme;->textSecondary:I

    const v13, 0xffffff

    and-int/2addr v12, v13

    shl-int/lit8 v10, v10, 0x18

    or-int/2addr v10, v12

    invoke-virtual {v11, v10}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v10, p0, Lher/mod/HerSwitch;->trackRect:Landroid/graphics/RectF;

    iget-object v11, p0, Lher/mod/HerSwitch;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v10, v5, v5, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_2
    const v5, 0x3f99999a    # 1.2f

    iget v10, p0, Lher/mod/HerSwitch;->squish:F

    invoke-static {v5, v10}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v5, 0x404ccccc    # 3.1999998f

    mul-float/2addr v5, v8

    const v10, 0x410ccccd    # 8.8f

    add-float/2addr v5, v10

    iget v10, p0, Lher/mod/HerSwitch;->density:F

    mul-float/2addr v5, v10

    const v10, 0x404ccccd    # 3.2f

    iget v11, p0, Lher/mod/HerSwitch;->density:F

    mul-float/2addr v11, v10

    mul-float/2addr v11, v2

    add-float/2addr v11, v5

    const/high16 v10, 0x40d00000    # 6.5f

    iget v12, p0, Lher/mod/HerSwitch;->density:F

    mul-float/2addr v12, v10

    const v10, 0x3f333333    # 0.7f

    iget v13, p0, Lher/mod/HerSwitch;->density:F

    mul-float/2addr v13, v10

    mul-float/2addr v13, v2

    sub-float/2addr v5, v13

    invoke-static {v12, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v1, v7

    sub-float/2addr v0, v1

    sub-float/2addr v0, v1

    iget v5, p0, Lher/mod/HerSwitch;->progress:F

    mul-float/2addr v0, v5

    add-float/2addr v0, v1

    add-float/2addr v3, v11

    iget v5, p0, Lher/mod/HerSwitch;->density:F

    mul-float/2addr v5, v4

    add-float/2addr v3, v5

    sub-float/2addr v6, v11

    iget v5, p0, Lher/mod/HerSwitch;->density:F

    mul-float/2addr v5, v4

    sub-float/2addr v6, v5

    invoke-static {v6, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    nop

    iget-object v3, p0, Lher/mod/HerSwitch;->thumbPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, p0, Lher/mod/HerSwitch;->thumbPaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lher/mod/HerSwitch;->theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->textSecondary:I

    iget-object v5, p0, Lher/mod/HerSwitch;->theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-static {v4, v5, v8}, Lher/mod/HerSwitch;->lerpColor(IIF)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, p0, Lher/mod/HerSwitch;->thumbRect:Landroid/graphics/RectF;

    sub-float v4, v0, v11

    sub-float v5, v1, v2

    add-float/2addr v11, v0

    add-float v6, v1, v2

    invoke-virtual {v3, v4, v5, v11, v6}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v3, p0, Lher/mod/HerSwitch;->thumbRect:Landroid/graphics/RectF;

    iget-object v4, p0, Lher/mod/HerSwitch;->thumbPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v2, p0, Lher/mod/HerSwitch;->iconPaint:Landroid/graphics/Paint;

    const v3, 0x3feccccd    # 1.85f

    iget v4, p0, Lher/mod/HerSwitch;->density:F

    mul-float/2addr v4, v3

    const v3, 0x3fd9999a    # 1.7f

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v2, 0x3ecccccd    # 0.4f

    cmpl-float v3, v8, v2

    if-lez v3, :cond_3

    sub-float/2addr v8, v2

    const v2, 0x3f19999a    # 0.6f

    div-float/2addr v8, v2

    invoke-static {v9, v8}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iget-object v3, p0, Lher/mod/HerSwitch;->iconPaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lher/mod/HerSwitch;->theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->primaryAccent:I

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v4, v5}, Lher/mod/HerSwitch;->withAlpha(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x40933333    # 4.6f

    iget v4, p0, Lher/mod/HerSwitch;->density:F

    mul-float/2addr v4, v3

    const v3, 0x3e8f5c29    # 0.28f

    mul-float/2addr v2, v3

    const v3, 0x3f3851ec    # 0.72f

    add-float/2addr v2, v3

    mul-float/2addr v4, v2

    iget-object v2, p0, Lher/mod/HerSwitch;->iconPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    iget-object v2, p0, Lher/mod/HerSwitch;->iconPath:Landroid/graphics/Path;

    const v5, 0x3f6147ae    # 0.88f

    mul-float/2addr v5, v4

    sub-float v5, v0, v5

    const v6, 0x3d75c28f    # 0.06f

    mul-float/2addr v6, v4

    add-float/2addr v6, v1

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v2, p0, Lher/mod/HerSwitch;->iconPath:Landroid/graphics/Path;

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v5, v4

    sub-float v5, v0, v5

    mul-float/2addr v3, v4

    add-float/2addr v3, v1

    invoke-virtual {v2, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, p0, Lher/mod/HerSwitch;->iconPath:Landroid/graphics/Path;

    const v3, 0x3f75c28f    # 0.96f

    mul-float/2addr v3, v4

    add-float/2addr v0, v3

    const v3, 0x3f23d70a    # 0.64f

    mul-float/2addr v4, v3

    sub-float/2addr v1, v4

    invoke-virtual {v2, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lher/mod/HerSwitch;->iconPath:Landroid/graphics/Path;

    iget-object v1, p0, Lher/mod/HerSwitch;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_2

    :cond_3
    const v2, 0x3eae147b    # 0.34f

    cmpg-float v3, v8, v2

    if-gez v3, :cond_5

    sub-float v3, v2, v8

    div-float/2addr v3, v2

    invoke-static {v9, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iget-object v3, p0, Lher/mod/HerSwitch;->theme:Lher/mod/HerTheme;

    iget-boolean v3, v3, Lher/mod/HerTheme;->isDark:Z

    if-eqz v3, :cond_4

    iget-object v3, p0, Lher/mod/HerSwitch;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->bgCanvas:I

    goto :goto_1

    :cond_4
    const/4 v3, -0x1

    :goto_1
    iget-object v4, p0, Lher/mod/HerSwitch;->iconPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x43610000    # 225.0f

    mul-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v3, v5}, Lher/mod/HerSwitch;->withAlpha(II)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x402ccccd    # 2.7f

    iget v4, p0, Lher/mod/HerSwitch;->density:F

    mul-float/2addr v4, v3

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f400000    # 0.75f

    add-float/2addr v2, v3

    mul-float/2addr v4, v2

    sub-float v2, v0, v4

    sub-float v3, v1, v4

    add-float/2addr v0, v4

    add-float/2addr v1, v4

    iget-object v10, p0, Lher/mod/HerSwitch;->iconPaint:Landroid/graphics/Paint;

    move-object v5, p1

    move v6, v2

    move v7, v3

    move v8, v0

    move v9, v1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v10, p0, Lher/mod/HerSwitch;->iconPaint:Landroid/graphics/Paint;

    move v6, v0

    move v8, v2

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_3

    :cond_5
    :goto_2
    nop

    :goto_3
    return-void

    :cond_6
    :goto_4
    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    const/high16 v0, 0x42500000    # 52.0f

    iget v1, p0, Lher/mod/HerSwitch;->density:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/high16 v1, 0x42000000    # 32.0f

    iget v2, p0, Lher/mod/HerSwitch;->density:F

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0, p1}, Lher/mod/HerSwitch;->resolveSize(II)I

    move-result p1

    invoke-static {v1, p2}, Lher/mod/HerSwitch;->resolveSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lher/mod/HerSwitch;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    invoke-virtual {p0}, Lher/mod/HerSwitch;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lher/mod/HerSwitch;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerMotion;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lher/mod/HerSwitch;->squishSpring:Lher/mod/HerMotion$Spring;

    const/high16 v1, 0x44340000    # 720.0f

    const v2, 0x3f51eb85    # 0.82f

    invoke-virtual {v0, v1, v2}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    :cond_1
    iget-object v0, p0, Lher/mod/HerSwitch;->squishSpring:Lher/mod/HerMotion$Spring;

    const/high16 v1, 0x43e60000    # 460.0f

    const v2, 0x3f23d70a    # 0.64f

    invoke-virtual {v0, v1, v2}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setChecked(ZZ)V
    .locals 2

    iput-boolean p1, p0, Lher/mod/HerSwitch;->checked:Z

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p2, :cond_2

    invoke-virtual {p0}, Lher/mod/HerSwitch;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lher/mod/HerMotion;->enabled(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    iget-object p2, p0, Lher/mod/HerSwitch;->progressSpring:Lher/mod/HerMotion$Spring;

    const/high16 v0, 0x43eb0000    # 470.0f

    const v1, 0x3f1eb852    # 0.62f

    invoke-virtual {p2, v0, v1}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p2

    invoke-virtual {p2, p1}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    return-void

    :cond_2
    :goto_1
    iget-object p2, p0, Lher/mod/HerSwitch;->progressSpring:Lher/mod/HerMotion$Spring;

    invoke-virtual {p2, p1}, Lher/mod/HerMotion$Spring;->snapTo(F)V

    iput p1, p0, Lher/mod/HerSwitch;->progress:F

    invoke-virtual {p0}, Lher/mod/HerSwitch;->invalidate()V

    return-void
.end method

.method public setOnCheckedChangeListener(Lher/mod/HerSwitch$OnCheckedChangeListener;)V
    .locals 0

    iput-object p1, p0, Lher/mod/HerSwitch;->listener:Lher/mod/HerSwitch$OnCheckedChangeListener;

    return-void
.end method

.method public setTheme(Lher/mod/HerTheme;)V
    .locals 0

    iput-object p1, p0, Lher/mod/HerSwitch;->theme:Lher/mod/HerTheme;

    invoke-virtual {p0}, Lher/mod/HerSwitch;->invalidate()V

    return-void
.end method
