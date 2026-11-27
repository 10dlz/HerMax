.class public final Lher/mod/Banner;
.super Ljava/lang/Object;
.source "Banner.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$maybeShow$0(Landroid/app/Activity;)V
    .locals 0

    .line 39
    invoke-static {p0}, Lher/mod/Banner;->show(Landroid/app/Activity;)V

    return-void
.end method

.method public static maybeShow(Landroid/app/Activity;)V
    .locals 4

    .line 31
    const-string v0, "welcome_shown"

    const-string v1, "welcome_pending"

    if-eqz p0, :cond_3

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 32
    :cond_0
    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_1

    return-void

    .line 33
    :cond_1
    invoke-static {p0, v0, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 34
    invoke-static {p0, v1, v2}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 35
    return-void

    .line 37
    :cond_2
    const/4 v3, 0x1

    invoke-static {p0, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 38
    invoke-static {p0, v1, v2}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lher/mod/Banner$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lher/mod/Banner$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0x154

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 40
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 41
    return-void

    .line 31
    :cond_3
    :goto_1
    return-void
.end method

.method public static onLoginSuccess()V
    .locals 3

    .line 23
    :try_start_0
    const-string v0, "welcome_shown"

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 24
    const-string v0, "welcome_pending"

    const/4 v1, 0x1

    invoke-static {v2, v0, v1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 26
    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    nop

    .line 27
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 9

    .line 45
    if-eqz p0, :cond_3

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 46
    :cond_0
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 47
    instance-of v1, v0, Landroid/widget/FrameLayout;

    if-nez v1, :cond_1

    return-void

    .line 48
    :cond_1
    check-cast v0, Landroid/widget/FrameLayout;

    .line 50
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v1

    .line 52
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 53
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 54
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 55
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 56
    iget v5, v1, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 57
    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 58
    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {p0, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 59
    const/high16 v7, 0x41900000    # 18.0f

    invoke-static {p0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v2, v5, v6, v7, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 61
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 62
    const/high16 v6, 0x42080000    # 34.0f

    invoke-static {p0, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 63
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    new-instance v6, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget v7, v1, Lher/mod/ModPrefs$Palette;->accent:I

    iget v8, v1, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-direct {v6, v7, v8, v3}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    .line 65
    invoke-virtual {v5, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 66
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 67
    const/16 v6, 0xc

    const/4 v7, 0x1

    invoke-static {p0, v6, v7}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 69
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 70
    const-string v7, "\u0414\u043e\u0431\u0440\u043e \u043f\u043e\u0436\u0430\u043b\u043e\u0432\u0430\u0442\u044c \u0432 HerMax"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    iget v1, v1, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 72
    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 73
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v7, 0x258

    invoke-static {p0, v1, v7}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 74
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 76
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v1, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 79
    const/16 v6, 0x31

    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 80
    const/high16 v6, 0x42400000    # 48.0f

    invoke-static {p0, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 82
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 83
    const/high16 v6, -0x3d100000    # -120.0f

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 84
    const v6, 0x3f6b851f    # 0.92f

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setScaleX(F)V

    .line 85
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setScaleY(F)V

    .line 86
    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 89
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 90
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 91
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 92
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 93
    const-wide/16 v6, 0x1b8

    invoke-virtual {v0, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v4, Landroid/view/animation/OvershootInterpolator;

    const v6, 0x3f933333    # 1.15f

    invoke-direct {v4, v6}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 94
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 97
    invoke-static {p0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 98
    invoke-virtual {v5}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x43b40000    # 360.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v4, 0x320

    invoke-virtual {p0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 101
    :cond_2
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lher/mod/Rm;

    invoke-direct {v0, v2, v3}, Lher/mod/Rm;-><init>(Landroid/view/View;I)V

    const-wide/16 v1, 0xc80

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 102
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 103
    return-void

    .line 45
    :cond_3
    :goto_1
    return-void
.end method
