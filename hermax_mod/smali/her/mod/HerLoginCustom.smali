.class public final Lher/mod/HerLoginCustom;
.super Ljava/lang/Object;
.source "HerLoginCustom.java"


# static fields
.field private static final ID_LOGIN_BAR:I = 0x7f6100e1

.field private static final ID_LOGIN_SMS_HELP:I = 0x7f6100e2

.field public static final PREF_LOGIN_CUSTOM:Ljava/lang/String; = "her_login_custom"


# direct methods
.method static bridge synthetic -$$Nest$smmountChromeBar(Landroid/widget/FrameLayout;Landroid/app/Activity;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lher/mod/HerLoginCustom;->mountChromeBar(Landroid/widget/FrameLayout;Landroid/app/Activity;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smshowLoginCustomSheet(Landroid/app/Activity;Landroid/widget/FrameLayout;)V
    .locals 0

    invoke-static {p0, p1}, Lher/mod/HerLoginCustom;->showLoginCustomSheet(Landroid/app/Activity;Landroid/widget/FrameLayout;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smshowSmsHelpSheet(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Lher/mod/HerLoginCustom;->showSmsHelpSheet(Landroid/app/Activity;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachLoginChrome(Landroid/view/View;Z)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x1

    invoke-static {v1}, Lher/mod/HerSceneFX;->setLoginScreenActive(Z)V

    invoke-static {v0}, Lher/mod/HerLoginCustom;->isEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    new-instance v1, Lher/mod/HerLoginCustom$1;

    invoke-direct {v1, v0, p1}, Lher/mod/HerLoginCustom$1;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {p0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static detachLoginChrome(Landroid/view/View;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lher/mod/HerDialogs;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/FrameLayout;

    const v0, 0x7f6100e1

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_1
    const v0, 0x7f6100e2

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_2
    :goto_0
    nop

    const/4 p0, 0x0

    invoke-static {p0}, Lher/mod/HerSceneFX;->setLoginScreenActive(Z)V

    return-void
.end method

.method private static findIconOpt(Ljava/lang/String;)Lher/mod/HerAppIcons$IconOption;
    .locals 6

    sget-object v0, Lher/mod/HerAppIcons;->OPTIONS:[Lher/mod/HerAppIcons$IconOption;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    iget-object v5, v4, Lher/mod/HerAppIcons$IconOption;->key:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    return-object v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    sget-object p0, Lher/mod/HerAppIcons;->OPTIONS:[Lher/mod/HerAppIcons$IconOption;

    aget-object p0, p0, v2

    return-object p0
.end method

.method public static isEnabled(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_login_custom"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;
    .locals 8

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v4, 0x41600000    # 14.0f

    mul-float/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v2, v5, v7, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v4, p1, Lher/mod/HerTheme;->surfaceElevated:I

    iget v5, p1, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v6, 0x41800000    # 16.0f

    mul-float/2addr v6, v0

    invoke-static {v4, v5, v1, v6}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p2, p1, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41580000    # 13.5f

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p2, "sans-serif-medium"

    invoke-static {p2, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p3, p1, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p3, 0x41380000    # 11.5f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {p2, v3, v4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Lher/mod/HerSwitch;

    invoke-direct {p2, p0, p1, p4}, Lher/mod/HerSwitch;-><init>(Landroid/content/Context;Lher/mod/HerTheme;Z)V

    invoke-virtual {p2, p5}, Lher/mod/HerSwitch;->setOnCheckedChangeListener(Lher/mod/HerSwitch$OnCheckedChangeListener;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p1, 0x42500000    # 52.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/high16 p3, 0x42000000    # 32.0f

    mul-float/2addr p3, v0

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-direct {p0, p1, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p1, -0x1

    invoke-direct {p0, p1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p1, 0x41000000    # 8.0f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method

.method private static mountChromeBar(Landroid/widget/FrameLayout;Landroid/app/Activity;Z)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {v1}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v2

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/4 v4, 0x2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    const v5, 0x7f6100e1

    invoke-virtual {v0, v5}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_0

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_0
    const v6, 0x7f6100e2

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_1

    invoke-virtual {v0, v7}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_1
    invoke-static {v1}, Lher/mod/HerLoginCustom;->resolveStatusBarHeight(Landroid/content/Context;)I

    move-result v7

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setId(I)V

    const/4 v5, 0x0

    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v9, 0x41400000    # 12.0f

    mul-float v10, v3, v9

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    const/high16 v11, 0x40e00000    # 7.0f

    mul-float/2addr v11, v3

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v12

    const/high16 v13, 0x41000000    # 8.0f

    mul-float/2addr v13, v3

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v8, v10, v12, v14, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v10, v2, Lher/mod/HerTheme;->surfaceCard:I

    iget-boolean v11, v2, Lher/mod/HerTheme;->isDark:Z

    if-eqz v11, :cond_2

    const/16 v11, 0xe6

    goto :goto_0

    :cond_2
    const/16 v11, 0xf4

    :goto_0
    invoke-static {v10, v11}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v10

    iget v11, v2, Lher/mod/HerTheme;->strokeSubtle:I

    const v15, 0x4479c000    # 999.0f

    mul-float/2addr v15, v3

    invoke-static {v10, v11, v4, v15}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v10, 0x41800000    # 16.0f

    mul-float/2addr v10, v3

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setElevation(F)V

    new-instance v10, Landroid/view/View;

    invoke-direct {v10, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lher/mod/HerAppIcons;->getCurrentKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lher/mod/HerLoginCustom;->findIconOpt(Ljava/lang/String;)Lher/mod/HerAppIcons$IconOption;

    move-result-object v11

    invoke-static {v11}, Lher/mod/HerAppIcons;->createPreviewDrawable(Lher/mod/HerAppIcons$IconOption;)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v16, 0x41c00000    # 24.0f

    mul-float v16, v16, v3

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-direct {v11, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v11, "HerMax"

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v11, v2, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v11, 0x41500000    # 13.0f

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v11, "sans-serif-medium"

    const/4 v12, 0x1

    invoke-static {v11, v12}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v14

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v14

    const/high16 v16, 0x41200000    # 10.0f

    mul-float v16, v16, v3

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v10, v14, v5, v9, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v10, "\u0421\u0442\u0438\u043b\u044c"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v10, v2, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const v10, 0x413ccccd    # 11.8f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v11, v12}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v10, 0x41300000    # 11.0f

    mul-float/2addr v10, v3

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v14

    const/high16 v17, 0x40a00000    # 5.0f

    mul-float v17, v17, v3

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v9, v14, v12, v10, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v6, v2, Lher/mod/HerTheme;->primaryAccent:I

    iget v10, v2, Lher/mod/HerTheme;->primaryContainer:I

    invoke-static {v6, v10, v5, v15}, Lher/mod/HerShapes;->rippleSquircle(IIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v9}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v5, Lher/mod/HerLoginCustom$2;

    invoke-direct {v5, v1, v0}, Lher/mod/HerLoginCustom$2;-><init>(Landroid/app/Activity;Landroid/widget/FrameLayout;)V

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const v6, 0x800035

    const/4 v9, -0x2

    invoke-direct {v5, v9, v9, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v6

    add-int/2addr v6, v7

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/high16 v6, 0x41600000    # 14.0f

    mul-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v8, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p2, :cond_4

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v6, 0x7f6100e2

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setId(I)V

    const-string v6, "\u041d\u0435 \u043f\u0440\u0438\u0445\u043e\u0434\u0438\u0442 \u043a\u043e\u0434?"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v6, v2, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v6, 0x1

    invoke-static {v11, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v5, v6, v8, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v6, v2, Lher/mod/HerTheme;->surfaceCard:I

    iget-boolean v8, v2, Lher/mod/HerTheme;->isDark:Z

    if-eqz v8, :cond_3

    const/16 v12, 0xe6

    goto :goto_1

    :cond_3
    const/16 v12, 0xf4

    :goto_1
    invoke-static {v6, v12}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v6

    iget v8, v2, Lher/mod/HerTheme;->primaryContainer:I

    iget v2, v2, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-static {v6, v8, v2, v4, v15}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setElevation(F)V

    invoke-static {v5}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v2, Lher/mod/HerLoginCustom$3;

    invoke-direct {v2, v1}, Lher/mod/HerLoginCustom$3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const v2, 0x800033

    invoke-direct {v1, v9, v9, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v7, v2

    iput v7, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v0, v5, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    return-void
.end method

.method private static resolveStatusBarHeight(Landroid/content/Context;)I
    .locals 4

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "status_bar_height"

    const-string v2, "dimen"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception v0

    :cond_0
    nop

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x41e00000    # 28.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static showLoginCustomSheet(Landroid/app/Activity;Landroid/widget/FrameLayout;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    invoke-static {v0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v1

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v7, v2, Landroid/util/DisplayMetrics;->density:F

    const/4 v2, 0x2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v8, 0x1

    invoke-static {v0, v8}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v9

    invoke-static {v0, v1, v8}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v10

    const-string v3, "\u041e\u0444\u043e\u0440\u043c\u043b\u0435\u043d\u0438\u0435 HerMax"

    const-string v4, "\u041c\u043e\u0436\u043d\u043e \u043d\u0430\u0441\u0442\u0440\u043e\u0438\u0442\u044c \u0442\u0435\u043c\u0443, \u0441\u043d\u0435\u0433, \u0438\u043a\u043e\u043d\u043a\u0443 \u0438 \u043e\u0431\u0445\u043e\u0434 \u0441\u0435\u0442\u0438 \u0435\u0449\u0451 \u0434\u043e \u0432\u0445\u043e\u0434\u0430."

    invoke-static {v10, v1, v3, v4}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "dark"

    const-string v4, "amoled"

    const-string v5, "auto"

    const-string v11, "light"

    filled-new-array {v5, v11, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u0422\u0451\u043c\u043d\u0430\u044f"

    const-string v5, "AMOLED"

    const-string v11, "\u0410\u0432\u0442\u043e"

    const-string v12, "\u0421\u0432\u0435\u0442\u043b\u0430\u044f"

    filled-new-array {v11, v12, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v0}, Lher/mod/HerTheme;->getPolarityMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v13, v12

    :goto_0
    const/high16 v16, 0x41000000    # 8.0f

    const/4 v8, 0x4

    if-ge v13, v8, :cond_4

    aget-object v8, v3, v13

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v15, v4, v13

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v15, 0x11

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v15, 0x41400000    # 12.0f

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v15, "sans-serif-medium"

    invoke-static {v15, v12}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz v12, :cond_0

    iget v15, v1, Lher/mod/HerTheme;->onPrimaryAccent:I

    goto :goto_1

    :cond_0
    iget v15, v1, Lher/mod/HerTheme;->textPrimary:I

    :goto_1
    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTextColor(I)V

    mul-float v15, v7, v16

    move-object/from16 v17, v3

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v3

    move-object/from16 v18, v4

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v4

    move-object/from16 v19, v5

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-virtual {v14, v3, v4, v5, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz v12, :cond_1

    iget v3, v1, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_2

    :cond_1
    iget v3, v1, Lher/mod/HerTheme;->surfaceElevated:I

    :goto_2
    iget v4, v1, Lher/mod/HerTheme;->primaryContainer:I

    if-eqz v12, :cond_2

    const/4 v5, 0x0

    goto :goto_3

    :cond_2
    iget v5, v1, Lher/mod/HerTheme;->strokeSubtle:I

    :goto_3
    const v12, 0x4479c000    # 999.0f

    mul-float/2addr v12, v7

    invoke-static {v3, v4, v5, v2, v12}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Lher/mod/HerLoginCustom$5;

    invoke-direct {v3, v0, v8, v9, v6}, Lher/mod/HerLoginCustom$5;-><init>(Landroid/app/Activity;Ljava/lang/String;Landroid/app/Dialog;Landroid/widget/FrameLayout;)V

    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    const/4 v8, 0x0

    invoke-direct {v3, v8, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v4, 0x3

    if-ge v13, v4, :cond_3

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v4, v7

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    :cond_3
    invoke-virtual {v11, v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v3, v17

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    const/4 v8, 0x1

    const/4 v12, 0x0

    goto/16 :goto_0

    :cond_4
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v10, v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    nop

    invoke-static {v0}, Lher/mod/HerSceneFX;->isSnowEnabled(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerLoginCustom$6;

    invoke-direct {v5, v0}, Lher/mod/HerLoginCustom$6;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u0421\u043d\u0435\u0433 \u043d\u0430 \u044d\u043a\u0440\u0430\u043d\u0435"

    const-string v3, "\u0421\u043d\u0435\u0436\u0438\u043d\u043a\u0438 \u043f\u0440\u0438 \u0432\u0445\u043e\u0434\u0435 \u0438 \u0432 \u0447\u0430\u0442\u0430\u0445"

    invoke-static/range {v0 .. v5}, Lher/mod/HerLoginCustom;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    const-string v2, "bypass_vpn"

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v4

    new-instance v5, Lher/mod/HerLoginCustom$7;

    invoke-direct {v5, v0}, Lher/mod/HerLoginCustom$7;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u041e\u0431\u0445\u043e\u0434 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0438 VPN"

    const-string v3, "\u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435, \u0435\u0441\u043b\u0438 \u043d\u0435 \u043f\u0440\u0438\u0445\u043e\u0434\u0438\u0442 SMS-\u043a\u043e\u0434"

    invoke-static/range {v0 .. v5}, Lher/mod/HerLoginCustom;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    mul-float v7, v7, v16

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v8, v3, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v3, Lher/mod/HerLoginCustom$8;

    invoke-direct {v3, v9, v0, v6}, Lher/mod/HerLoginCustom$8;-><init>(Landroid/app/Dialog;Landroid/app/Activity;Landroid/widget/FrameLayout;)V

    const-string v4, "\u0418\u043a\u043e\u043d\u043a\u0430"

    invoke-static {v0, v1, v4, v8, v3}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lher/mod/HerLoginCustom$9;

    invoke-direct {v4, v9, v0}, Lher/mod/HerLoginCustom$9;-><init>(Landroid/app/Dialog;Landroid/app/Activity;)V

    const-string v5, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c Studio"

    const/4 v6, 0x1

    invoke-static {v0, v1, v5, v6, v4}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v1, v8, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v10}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    const/4 v3, 0x1

    invoke-static {v9, v10, v3}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void
.end method

.method private static showSmsHelpSheet(Landroid/app/Activity;)V
    .locals 8

    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/4 v2, 0x1

    invoke-static {p0, v2}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v3

    invoke-static {p0, v0, v2}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v4

    const-string v5, "\u0415\u0441\u043b\u0438 \u043a\u043e\u0434 \u043d\u0435 \u043f\u0440\u0438\u0445\u043e\u0434\u0438\u0442"

    const-string v6, "\u0427\u0430\u0441\u0442\u0430\u044f \u043f\u0440\u0438\u0447\u0438\u043d\u0430 \u2014 \u0430\u043d\u0442\u0438-\u0444\u0440\u043e\u0434 \u043b\u0438\u043c\u0438\u0442 \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0430\u0445 MAX \u043f\u0440\u0438 \u0447\u0430\u0441\u0442\u044b\u0445 \u0437\u0430\u043f\u0440\u043e\u0441\u0430\u0445 \u043a\u043e\u0434\u0430."

    invoke-static {v4, v0, v5, v6}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "1. \u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 VPN / \u043f\u0440\u043e\u043a\u0441\u0438 \u043d\u0430 \u043f\u0430\u0440\u0443 \u043c\u0438\u043d\u0443\u0442 \u0438 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0441\u043d\u043e\u0432\u0430.\n2. \u0415\u0441\u043b\u0438 \u043a\u043e\u0434 \u043d\u0435 \u043f\u0440\u0438\u0445\u043e\u0434\u0438\u0442 \u0443\u0436\u0435 \u0438 \u0432 \u043e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u043e\u043c MAX \u2014 \u0441\u0435\u0440\u0432\u0435\u0440 \u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e \u043e\u0433\u0440\u0430\u043d\u0438\u0447\u0438\u043b \u043d\u043e\u043c\u0435\u0440. \u041d\u0435 \u0437\u0430\u043f\u0440\u0430\u0448\u0438\u0432\u0430\u0439\u0442\u0435 \u043a\u043e\u0434 30\u201360 \u043c\u0438\u043d\u0443\u0442.\n3. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0432\u0445\u043e\u0434\u044f\u0449\u0438\u0435 SMS (\u0438 \u0441\u043f\u0430\u043c), \u0430 \u0442\u0430\u043a\u0436\u0435 \u0447\u0430\u0442 MAX \u043d\u0430 \u0434\u0440\u0443\u0433\u043e\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435.\n4. \u0423\u0431\u0435\u0434\u0438\u0442\u0435\u0441\u044c, \u0447\u0442\u043e SIM-\u043a\u0430\u0440\u0442\u0430 \u0441 \u044d\u0442\u0438\u043c \u043d\u043e\u043c\u0435\u0440\u043e\u043c \u0430\u043a\u0442\u0438\u0432\u043d\u0430 \u0438 \u043d\u043e\u043c\u0435\u0440 \u0432\u0432\u0435\u0434\u0451\u043d \u0431\u0435\u0437 \u043b\u0438\u0448\u043d\u0438\u0445 \u0446\u0438\u0444\u0440."

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v6, v0, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v6, 0x0

    const v7, 0x3fa8f5c3    # 1.32f

    invoke-virtual {v5, v6, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v6, 0x41600000    # 14.0f

    mul-float/2addr v1, v6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v6, 0x0

    invoke-virtual {v5, v6, v6, v6, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Lher/mod/HerLoginCustom$4;

    invoke-direct {v1, v3}, Lher/mod/HerLoginCustom$4;-><init>(Landroid/app/Dialog;)V

    const-string v5, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    invoke-static {p0, v0, v5, v2, v1}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v4, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v4}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    invoke-static {v3, v4, v2}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void
.end method
