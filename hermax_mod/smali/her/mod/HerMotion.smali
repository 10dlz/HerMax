.class public final Lher/mod/HerMotion;
.super Ljava/lang/Object;
.source "HerMotion.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerMotion$Spring;,
        Lher/mod/HerMotion$SpringUpdateListener;,
        Lher/mod/HerMotion$TiltListener;
    }
.end annotation


# static fields
.field public static final MD3_EMPHASIZED:Landroid/view/animation/PathInterpolator;

.field public static final MD3_EXIT:Landroid/view/animation/PathInterpolator;

.field public static final MD3_SPRING:Landroid/view/animation/PathInterpolator;

.field private static final TAG_CORNER_SPRING:I = 0x7f610074

.field private static final TAG_PILL_LEFT_SPRING:I = 0x7f610072

.field private static final TAG_PILL_RIGHT_SPRING:I = 0x7f610073

.field private static final TAG_SCALE_SPRING:I = 0x7f610071


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e4ccccd    # 0.2f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lher/mod/HerMotion;->MD3_EMPHASIZED:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3f9c28f6    # 1.22f

    const v4, 0x3eae147b    # 0.34f

    const v5, 0x3e6147ae    # 0.22f

    invoke-direct {v0, v5, v1, v4, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lher/mod/HerMotion;->MD3_SPRING:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3ecccccd    # 0.4f

    invoke-direct {v0, v1, v2, v3, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lher/mod/HerMotion;->MD3_EXIT:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/View;)Lher/mod/HerMotion$Spring;
    .locals 0

    invoke-static {p0}, Lher/mod/HerMotion;->getOrCreateScaleSpring(Landroid/view/View;)Lher/mod/HerMotion$Spring;

    move-result-object p0

    return-object p0
.end method

.method public static animateIndicatorPill(Landroid/view/View;FIZ)V
    .locals 6

    if-eqz p0, :cond_a

    if-gtz p2, :cond_0

    goto/16 :goto_3

    :cond_0
    int-to-float v0, p2

    add-float/2addr v0, p1

    if-eqz p3, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lher/mod/HerMotion;->enabled(Landroid/content/Context;)Z

    move-result p3

    if-nez p3, :cond_1

    goto/16 :goto_2

    :cond_1
    const p3, 0x7f610072

    invoke-virtual {p0, p3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lher/mod/HerMotion$Spring;

    const v2, 0x7f610073

    invoke-virtual {p0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lher/mod/HerMotion$Spring;

    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    if-lez v5, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p2

    :cond_2
    int-to-float p2, p2

    add-float/2addr p2, v4

    if-eqz v1, :cond_3

    if-nez v3, :cond_4

    :cond_3
    new-instance v1, Lher/mod/HerMotion$Spring;

    invoke-direct {v1, v4}, Lher/mod/HerMotion$Spring;-><init>(F)V

    const/high16 v3, 0x3e800000    # 0.25f

    invoke-virtual {v1, v3}, Lher/mod/HerMotion$Spring;->setPrecision(F)Lher/mod/HerMotion$Spring;

    move-result-object v1

    new-instance v5, Lher/mod/HerMotion$Spring;

    invoke-direct {v5, p2}, Lher/mod/HerMotion$Spring;-><init>(F)V

    invoke-virtual {v5, v3}, Lher/mod/HerMotion$Spring;->setPrecision(F)Lher/mod/HerMotion$Spring;

    move-result-object v3

    new-instance p2, Lher/mod/HerMotion$5;

    invoke-direct {p2, v1, v3, p0}, Lher/mod/HerMotion$5;-><init>(Lher/mod/HerMotion$Spring;Lher/mod/HerMotion$Spring;Landroid/view/View;)V

    invoke-virtual {v1, p2}, Lher/mod/HerMotion$Spring;->setListener(Lher/mod/HerMotion$SpringUpdateListener;)Lher/mod/HerMotion$Spring;

    invoke-virtual {v3, p2}, Lher/mod/HerMotion$Spring;->setListener(Lher/mod/HerMotion$SpringUpdateListener;)Lher/mod/HerMotion$Spring;

    invoke-virtual {p0, p3, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {p0, v2, v3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    nop

    nop

    :cond_4
    cmpl-float p0, p1, v4

    if-ltz p0, :cond_5

    const/4 p0, 0x1

    goto :goto_0

    :cond_5
    const/4 p0, 0x0

    :goto_0
    const/high16 p2, 0x43b40000    # 360.0f

    const/high16 p3, 0x440c0000    # 560.0f

    if-eqz p0, :cond_6

    move v2, p2

    goto :goto_1

    :cond_6
    move v2, p3

    :goto_1
    const v4, 0x3f3d70a4    # 0.74f

    invoke-virtual {v1, v2, v4}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object v1

    invoke-virtual {v1, p1}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    if-eqz p0, :cond_7

    move p2, p3

    :cond_7
    invoke-virtual {v3, p2, v4}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p0

    invoke-virtual {p0, v0}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    return-void

    :cond_8
    :goto_2
    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_9

    iget p3, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq p3, p2, :cond_9

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_9
    return-void

    :cond_a
    :goto_3
    return-void
.end method

.method public static attach3DTilt(Landroid/view/View;Lher/mod/HerMotion$TiltListener;)V
    .locals 11

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const v1, 0x460ca000    # 9000.0f

    mul-float/2addr v0, v1

    invoke-virtual {p0, v0}, Landroid/view/View;->setCameraDistance(F)V

    new-instance v0, Lher/mod/HerMotion$Spring;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lher/mod/HerMotion$Spring;-><init>(F)V

    const/high16 v2, 0x43d20000    # 420.0f

    const v3, 0x3f266666    # 0.65f

    invoke-virtual {v0, v2, v3}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object v0

    const v4, 0x3ca3d70a    # 0.02f

    invoke-virtual {v0, v4}, Lher/mod/HerMotion$Spring;->setPrecision(F)Lher/mod/HerMotion$Spring;

    move-result-object v0

    new-instance v5, Lher/mod/HerMotion$Spring;

    invoke-direct {v5, v1}, Lher/mod/HerMotion$Spring;-><init>(F)V

    invoke-virtual {v5, v2, v3}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object v1

    invoke-virtual {v1, v4}, Lher/mod/HerMotion$Spring;->setPrecision(F)Lher/mod/HerMotion$Spring;

    move-result-object v1

    new-instance v2, Lher/mod/HerMotion$Spring;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v3}, Lher/mod/HerMotion$Spring;-><init>(F)V

    const/high16 v3, 0x43f00000    # 480.0f

    const v4, 0x3f2e147b    # 0.68f

    invoke-virtual {v2, v3, v4}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object v2

    const v3, 0x3a83126f    # 0.001f

    invoke-virtual {v2, v3}, Lher/mod/HerMotion$Spring;->setPrecision(F)Lher/mod/HerMotion$Spring;

    move-result-object v2

    new-instance v3, Lher/mod/HerMotion$6;

    move-object v5, v3

    move-object v6, p0

    move-object v7, v0

    move-object v8, v1

    move-object v9, v2

    move-object v10, p1

    invoke-direct/range {v5 .. v10}, Lher/mod/HerMotion$6;-><init>(Landroid/view/View;Lher/mod/HerMotion$Spring;Lher/mod/HerMotion$Spring;Lher/mod/HerMotion$Spring;Lher/mod/HerMotion$TiltListener;)V

    invoke-virtual {v0, v3}, Lher/mod/HerMotion$Spring;->setListener(Lher/mod/HerMotion$SpringUpdateListener;)Lher/mod/HerMotion$Spring;

    invoke-virtual {v1, v3}, Lher/mod/HerMotion$Spring;->setListener(Lher/mod/HerMotion$SpringUpdateListener;)Lher/mod/HerMotion$Spring;

    invoke-virtual {v2, v3}, Lher/mod/HerMotion$Spring;->setListener(Lher/mod/HerMotion$SpringUpdateListener;)Lher/mod/HerMotion$Spring;

    new-instance p1, Lher/mod/HerMotion$7;

    invoke-direct {p1, v0, v1, v2}, Lher/mod/HerMotion$7;-><init>(Lher/mod/HerMotion$Spring;Lher/mod/HerMotion$Spring;Lher/mod/HerMotion$Spring;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public static bindExpressiveIslandTouch(Landroid/view/View;Landroid/graphics/drawable/GradientDrawable;Landroid/graphics/drawable/GradientDrawable;[FF)V
    .locals 8

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    if-eqz p3, :cond_1

    array-length v0, p3

    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    new-array v3, v1, [F

    new-instance v0, Lher/mod/HerMotion$Spring;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lher/mod/HerMotion$Spring;-><init>(F)V

    const/high16 v1, 0x440c0000    # 560.0f

    const v2, 0x3f428f5c    # 0.76f

    invoke-virtual {v0, v1, v2}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object v0

    const v1, 0x3b83126f    # 0.004f

    invoke-virtual {v0, v1}, Lher/mod/HerMotion$Spring;->setPrecision(F)Lher/mod/HerMotion$Spring;

    move-result-object v0

    new-instance v1, Lher/mod/HerMotion$3;

    move-object v2, v1

    move-object v4, p3

    move v5, p4

    move-object v6, p1

    move-object v7, p2

    invoke-direct/range {v2 .. v7}, Lher/mod/HerMotion$3;-><init>([F[FFLandroid/graphics/drawable/GradientDrawable;Landroid/graphics/drawable/GradientDrawable;)V

    invoke-virtual {v0, v1}, Lher/mod/HerMotion$Spring;->setListener(Lher/mod/HerMotion$SpringUpdateListener;)Lher/mod/HerMotion$Spring;

    move-result-object p1

    const p2, 0x7f610074

    invoke-virtual {p0, p2, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance p2, Lher/mod/HerMotion$4;

    invoke-direct {p2, p1}, Lher/mod/HerMotion$4;-><init>(Lher/mod/HerMotion$Spring;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static change(Landroid/view/View;)V
    .locals 2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerMotion;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const v0, 0x3f428f5c    # 0.76f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xaa

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object v0, Lher/mod/HerMotion;->MD3_EMPHASIZED:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static enabled(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static getOrCreateScaleSpring(Landroid/view/View;)Lher/mod/HerMotion$Spring;
    .locals 3

    const v0, 0x7f610071

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lher/mod/HerMotion$Spring;

    if-eqz v2, :cond_0

    check-cast v1, Lher/mod/HerMotion$Spring;

    return-object v1

    :cond_0
    new-instance v1, Lher/mod/HerMotion$Spring;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v2}, Lher/mod/HerMotion$Spring;-><init>(F)V

    const v2, 0x3a83126f    # 0.001f

    invoke-virtual {v1, v2}, Lher/mod/HerMotion$Spring;->setPrecision(F)Lher/mod/HerMotion$Spring;

    move-result-object v1

    new-instance v2, Lher/mod/HerMotion$1;

    invoke-direct {v2, p0}, Lher/mod/HerMotion$1;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Lher/mod/HerMotion$Spring;->setListener(Lher/mod/HerMotion$SpringUpdateListener;)Lher/mod/HerMotion$Spring;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    return-object v1
.end method

.method public static hapticConfirm(Landroid/view/View;)V
    .locals 1

    if-eqz p0, :cond_0

    const/4 v0, 0x3

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    :cond_0
    :goto_1
    return-void
.end method

.method public static hapticTick(Landroid/view/View;)V
    .locals 1

    if-eqz p0, :cond_0

    const/4 v0, 0x4

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    :cond_0
    :goto_1
    return-void
.end method

.method public static navigate(Landroid/view/View;FLjava/lang/Runnable;)V
    .locals 4

    if-nez p0, :cond_1

    if-eqz p2, :cond_0

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerMotion;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3

    if-eqz p2, :cond_2

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    :cond_2
    return-void

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    neg-float v2, p1

    const/high16 v3, 0x41900000    # 18.0f

    mul-float/2addr v2, v3

    mul-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x5f

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    sget-object v2, Lher/mod/HerMotion;->MD3_EXIT:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lher/mod/HerMotion$8;

    invoke-direct {v2, p2, p0, p1, v0}, Lher/mod/HerMotion$8;-><init>(Ljava/lang/Runnable;Landroid/view/View;FF)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public static pop(Landroid/view/View;)V
    .locals 2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerMotion;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    const v0, 0x3f68f5c3    # 0.91f

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xf0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object v0, Lher/mod/HerMotion;->MD3_SPRING:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static rise(Landroid/view/View;)V
    .locals 3

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerMotion;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    const/high16 v2, 0x42180000    # 38.0f

    mul-float/2addr v0, v2

    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x118

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    sget-object v0, Lher/mod/HerMotion;->MD3_SPRING:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static staggerChildren(Landroid/view/ViewGroup;)V
    .locals 8

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerMotion;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/16 v1, 0x9

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    const/high16 v5, 0x41400000    # 12.0f

    mul-float/2addr v5, v1

    invoke-virtual {v3, v5}, Landroid/view/View;->setTranslationY(F)V

    const v5, 0x3f7c28f6    # 0.985f

    invoke-virtual {v3, v5}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v3, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    int-to-long v4, v2

    const-wide/16 v6, 0x10

    mul-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const-wide/16 v4, 0xeb

    invoke-virtual {v3, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    sget-object v4, Lher/mod/HerMotion;->MD3_SPRING:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void

    :cond_4
    :goto_2
    return-void
.end method

.method public static touch(Landroid/view/View;)V
    .locals 1

    const v0, 0x3f774bc7    # 0.966f

    invoke-static {p0, v0}, Lher/mod/HerMotion;->touch(Landroid/view/View;F)V

    return-void
.end method

.method public static touch(Landroid/view/View;F)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lher/mod/HerMotion$2;

    invoke-direct {v0, p1}, Lher/mod/HerMotion$2;-><init>(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method
