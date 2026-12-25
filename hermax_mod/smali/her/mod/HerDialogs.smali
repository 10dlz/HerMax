.class public final Lher/mod/HerDialogs;
.super Ljava/lang/Object;
.source "HerDialogs.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final POOL:Ljava/util/concurrent/ExecutorService;

.field private static final TAG_BAR_OUTLINE_SET:I = 0x7f610010

.field private static final TAG_BAR_STYLE_STATE:I = 0x7f610011


# direct methods
.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lher/mod/HerDialogs;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetPOOL()Ljava/util/concurrent/ExecutorService;
    .locals 1

    sget-object v0, Lher/mod/HerDialogs;->POOL:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smsearchItunesBlocking(Ljava/lang/String;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lher/mod/HerDialogs;->searchItunesBlocking(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lher/mod/HerDialogs;->MAIN:Landroid/os/Handler;

    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lher/mod/HerDialogs;->POOL:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildChatsDiscoveryBanner(Landroid/content/Context;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;
    .locals 16

    move-object/from16 v0, p0

    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x3f800000    # 1.0f

    mul-float v6, v2, v5

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/4 v7, 0x2

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v12

    iget v6, v1, Lher/mod/HerTheme;->surfaceCard:I

    iget v8, v1, Lher/mod/HerTheme;->primaryContainer:I

    const v9, 0x3eeb851f    # 0.46f

    invoke-static {v6, v8, v9}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v9

    const/high16 v6, 0x41600000    # 14.0f

    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/high16 v14, 0x41400000    # 12.0f

    mul-float v10, v2, v14

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v11

    const/high16 v13, 0x41200000    # 10.0f

    mul-float/2addr v13, v2

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {v3, v8, v11, v13, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v8, v1, Lher/mod/HerTheme;->surfaceCard:I

    iget v10, v1, Lher/mod/HerTheme;->primaryAccent:I

    iget v11, v1, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v13, 0x41b00000    # 22.0f

    mul-float/2addr v13, v2

    invoke-static/range {v8 .. v13}, Lher/mod/HerShapes;->storefrontHeroDrawable(IIIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v9, Lher/mod/HerShapes$SoftEmblemDrawable;

    iget v10, v1, Lher/mod/HerTheme;->flameBg:I

    const/4 v11, 0x1

    invoke-direct {v9, v10, v4, v11}, Lher/mod/HerShapes$SoftEmblemDrawable;-><init>(IIZ)V

    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v9, Landroid/widget/ImageView;

    invoke-direct {v9, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v10, Lher/mod/HerShapes$GlyphDrawable;

    const/16 v12, 0xa

    iget v13, v1, Lher/mod/HerTheme;->flameInk:I

    invoke-direct {v10, v12, v13}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v9, v10}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v12, 0x41900000    # 18.0f

    mul-float/2addr v12, v2

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    const/16 v15, 0x11

    invoke-direct {v10, v13, v12, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v8, v9, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42100000    # 36.0f

    mul-float/2addr v10, v2

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-direct {v9, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v9, v4, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v5, 0x41300000    # 11.0f

    mul-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v10, 0x41000000    # 8.0f

    mul-float/2addr v10, v2

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaks;->countActiveStreaks(Landroid/content/Context;)I

    move-result v10

    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaksV2;->getFreezeCount(Landroid/content/Context;)I

    move-result v12

    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-lez v10, :cond_0

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u041e\u0433\u043e\u043d\u044c\u043a\u0438 1-\u043d\u0430-1: "

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_0

    :cond_0
    const-string v7, "\u041e\u0433\u043e\u043d\u044c\u043a\u0438 1-\u043d\u0430-1 \u0432 HerMax"

    :goto_0
    invoke-virtual {v13, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v7, v1, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v13, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41580000    # 13.5f

    invoke-virtual {v13, v7}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v13, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const-string v7, "sans-serif-medium"

    invoke-static {v7, v11}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "\u0421\u0435\u0440\u0438\u044f \u0441 3-\u0433\u043e \u0434\u043d\u044f \u2022 \u0417\u0430\u043c\u043e\u0440\u043e\u0437\u043e\u043a: "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v12, v1, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const v12, 0x413ccccd    # 11.8f

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v9, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v9, v1, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v7, v11}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/high16 v9, 0x40e00000    # 7.0f

    mul-float/2addr v9, v2

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v8, v7, v10, v5, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v5, v1, Lher/mod/HerTheme;->primaryAccent:I

    iget v7, v1, Lher/mod/HerTheme;->primaryContainer:I

    invoke-static {v5, v7, v4, v6}, Lher/mod/HerShapes;->rippleSquircle(IIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Lher/mod/HerDialogs$5;

    invoke-direct {v4, v0}, Lher/mod/HerDialogs$5;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v4, v6, v7, v8, v5}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v6, Lher/mod/HerShapes$GlyphDrawable;

    iget v1, v1, Lher/mod/HerTheme;->textSecondary:I

    const/4 v7, 0x2

    invoke-direct {v6, v7, v1}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x41800000    # 16.0f

    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/16 v8, 0x11

    invoke-direct {v1, v7, v6, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v5, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lher/mod/HerDialogs$6;

    move-object/from16 v5, p1

    invoke-direct {v1, v0, v5}, Lher/mod/HerDialogs$6;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    invoke-virtual {v4, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x41e00000    # 28.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {v0, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v3
.end method

.method public static cleanVibeText(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_7

    invoke-virtual {p0, v2}, Ljava/lang/String;->codePointAt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    const v5, 0xe000

    if-lt v3, v5, :cond_1

    const v5, 0xf8ff

    if-le v3, v5, :cond_4

    :cond_1
    const v5, 0xfe00

    if-lt v3, v5, :cond_2

    const v5, 0xfe0f

    if-le v3, v5, :cond_4

    :cond_2
    const/16 v5, 0x2190

    if-lt v3, v5, :cond_3

    const/16 v5, 0x2bff

    if-le v3, v5, :cond_4

    :cond_3
    const v5, 0x1f000

    if-lt v3, v5, :cond_5

    :cond_4
    const/4 v5, 0x1

    goto :goto_1

    :cond_5
    move v5, v1

    :goto_1
    if-nez v5, :cond_6

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    :cond_6
    add-int/2addr v2, v4

    goto :goto_0

    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static createModSettingsCard(Landroid/content/Context;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;
    .locals 10

    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v2, v0, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v3, 0x2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v8

    iget v2, p1, Lher/mod/HerTheme;->surfaceCard:I

    iget v3, p1, Lher/mod/HerTheme;->primaryContainer:I

    const v4, 0x3f147ae1    # 0.58f

    invoke-static {v2, v3, v4}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v5

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setElevation(F)V

    iget v4, p1, Lher/mod/HerTheme;->surfaceCard:I

    iget v6, p1, Lher/mod/HerTheme;->primaryAccent:I

    iget v7, p1, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v9, 0x41c00000    # 24.0f

    mul-float/2addr v9, v0

    invoke-static/range {v4 .. v9}, Lher/mod/HerShapes;->storefrontHeroDrawable(IIIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v4, 0x41700000    # 15.0f

    mul-float/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    mul-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v2, v4, v6, v7, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-static {v2}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v5, Lher/mod/HerShapes$ScallopedDrawable;

    iget v6, p1, Lher/mod/HerTheme;->primaryContainer:I

    iget v7, p1, Lher/mod/HerTheme;->primaryAccent:I

    const/4 v8, 0x5

    const/16 v9, 0xc

    invoke-direct {v5, v6, v7, v8, v9}, Lher/mod/HerShapes$ScallopedDrawable;-><init>(IIII)V

    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v5, 0x42300000    # 44.0f

    mul-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v3, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v1, 0x41500000    # 13.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v7, 0x41200000    # 10.0f

    mul-float/2addr v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "HerMax 2.7.1"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v8, p1, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x418c0000    # 17.5f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const-string v8, "sans-serif-medium"

    invoke-static {v8, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v9, "\u041e\u0444\u043e\u0440\u043c\u043b\u0435\u043d\u0438\u0435 \u0447\u0430\u0442\u043e\u0432, \u043f\u0440\u0438\u0432\u0430\u0442\u043d\u043e\u0441\u0442\u044c, \u0437\u043d\u0430\u0447\u043a\u0438 \u0438 \u043a\u0430\u0442\u0430\u043b\u043e\u0433"

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v9, p1, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const v9, 0x41433333    # 12.2f

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v9, 0x40000000    # 2.0f

    mul-float/2addr v9, v0

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v7, v3, v9, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c"

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v6, p1, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v8, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/high16 v7, 0x40e00000    # 7.0f

    mul-float/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v4, v5, v7, v6, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v0, p1, Lher/mod/HerTheme;->primaryAccent:I

    iget p1, p1, Lher/mod/HerTheme;->primaryContainer:I

    invoke-static {v0, p1, v3, v3, v1}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Lher/mod/HerDialogs$1;

    invoke-direct {p1, p0}, Lher/mod/HerDialogs$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v2
.end method

.method public static findActivity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 3

    const/4 v0, 0x0

    :goto_0
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_1

    add-int/lit8 v1, v0, 0x1

    const/16 v2, 0x10

    if-ge v0, v2, :cond_1

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    move v0, v1

    goto :goto_0

    :cond_1
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method private static fixDockLabelsRecursively(Landroid/view/ViewGroup;F)V
    .locals 9

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_5

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_2

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v4, p1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v6

    if-gt v6, v5, :cond_0

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v6

    if-ge v6, v4, :cond_1

    :cond_0
    nop

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v6

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v7

    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v7

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v8

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v3, v6, v5, v7, v4}, Landroid/view/ViewGroup;->setPadding(IIII)V

    :cond_1
    invoke-static {v3, p1}, Lher/mod/HerDialogs;->fixDockLabelsRecursively(Landroid/view/ViewGroup;F)V

    goto :goto_1

    :cond_2
    instance-of v4, v3, Landroid/widget/TextView;

    if-eqz v4, :cond_3

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setHorizontallyScrolling(Z)V

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    const/16 v5, 0x9

    if-lt v4, v5, :cond_4

    invoke-virtual {v3}, Landroid/widget/TextView;->getTextSize()F

    move-result v4

    const v5, 0x4119999a    # 9.6f

    mul-float/2addr v5, p1

    cmpl-float v4, v4, v5

    if-lez v4, :cond_4

    const v4, 0x4114cccd    # 9.3f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_2

    :cond_3
    :goto_1
    nop

    :cond_4
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_5
    return-void
.end method

.method private static searchItunesBlocking(Ljava/lang/String;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, ""

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    const-string v2, "UTF-8"

    invoke-static {p0, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://itunes.apple.com/search?media=music&entity=song&limit=12&term="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "GET"

    const/4 v3, 0x0

    invoke-static {v2, p0, v3}, Lher/mod/HerBadgesV3;->httpCall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "results"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v1

    :cond_1
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_6

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    const-string v4, "trackName"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v5, "artistName"

    invoke-virtual {v3, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v6, "previewUrl"

    invoke-virtual {v3, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_4

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v5, "\u041d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u044b\u0439 \u0438\u0441\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c"

    :cond_3
    filled-new-array {v4, v5, v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    :goto_2
    return-object v1

    :catchall_0
    move-exception p0

    :cond_6
    nop

    return-object v1
.end method

.method public static showCallConfirmDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 11

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v2

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v6, 0x41400000    # 12.0f

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v5, v4, v7, v3, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v3, v2, Lher/mod/HerTheme;->surfaceElevated:I

    const/high16 v4, 0x41900000    # 18.0f

    mul-float/2addr v4, v0

    invoke-static {v3, v1, v4}, Lher/mod/HerShapes;->squircleCard(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v4, Lher/mod/HerShapes$SoftEmblemDrawable;

    iget v7, v2, Lher/mod/HerTheme;->primaryContainer:I

    const/4 v8, 0x1

    invoke-direct {v4, v7, v1, v8}, Lher/mod/HerShapes$SoftEmblemDrawable;-><init>(IIZ)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v7, Lher/mod/HerShapes$GlyphDrawable;

    const/16 v8, 0x24

    iget v9, v2, Lher/mod/HerTheme;->primaryAccent:I

    invoke-direct {v7, v8, v9}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x41a00000    # 20.0f

    mul-float/2addr v8, v0

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/16 v10, 0x11

    invoke-direct {v7, v9, v8, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v3, v4, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42200000    # 40.0f

    mul-float/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {v4, v7, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "\u041f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0442\u0435 \u0438\u0441\u0445\u043e\u0434\u044f\u0449\u0438\u0439 \u0432\u044b\u0437\u043e\u0432, \u0447\u0442\u043e\u0431\u044b \u0438\u0437\u0431\u0435\u0436\u0430\u0442\u044c \u0441\u043b\u0443\u0447\u0430\u0439\u043d\u044b\u0445 \u043d\u0430\u0436\u0430\u0442\u0438\u0439."

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v3, v2, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41580000    # 13.5f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v3, 0x0

    const/high16 v4, 0x3fa00000    # 1.25f

    invoke-virtual {v0, v3, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v5, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Lher/mod/HerDialogs$3;

    invoke-direct {v7, p1}, Lher/mod/HerDialogs$3;-><init>(Ljava/lang/Runnable;)V

    const-string v8, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v9, 0x0

    const-string v3, "\u041d\u0430\u0447\u0430\u0442\u044c \u0437\u0432\u043e\u043d\u043e\u043a?"

    const/4 v4, 0x0

    const-string v6, "\u041f\u043e\u0437\u0432\u043e\u043d\u0438\u0442\u044c"

    move-object v1, p0

    invoke-static/range {v1 .. v9}, Lher/mod/HerSheet;->showBottomSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/app/Dialog;

    return-void

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_2
    return-void
.end method

.method public static showCatEasterEgg(Landroid/app/Activity;)V
    .locals 9

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v2

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0x60

    invoke-static {p0, v3}, Lher/mod/ModCat;->createCatView(Landroid/content/Context;I)Landroid/widget/ImageView;

    move-result-object v3

    if-eqz v3, :cond_1

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42c00000    # 96.0f

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u041f\u043e\u0433\u043b\u0430\u0434\u044c \u043a\u043e\u0442\u0438\u043a\u0430 \u043d\u0430 \u0443\u0434\u0430\u0447\u0443!"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v5, v2, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41580000    # 13.5f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v5, 0x11

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v5, 0x41400000    # 12.0f

    mul-float/2addr v0, v5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v5, v5, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Lher/mod/HerDialogs$15;

    invoke-direct {v0, v3}, Lher/mod/HerDialogs$15;-><init>(Landroid/widget/TextView;)V

    const-string v3, "\u041f\u043e\u0433\u043b\u0430\u0434\u0438\u0442\u044c"

    invoke-static {p0, v2, v3, v1, v0}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Lher/mod/HerDialogs$16;

    invoke-direct {v6, p0}, Lher/mod/HerDialogs$16;-><init>(Landroid/app/Activity;)V

    const-string v7, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const/4 v8, 0x0

    const-string v3, "\u0421\u0435\u043a\u0440\u0435\u0442\u043d\u044b\u0439 \u043a\u043e\u0442\u0438\u043a HerMax"

    const-string v5, "Telegram @HerMaxs"

    move-object v1, p0

    invoke-static/range {v1 .. v8}, Lher/mod/HerSheet;->showCenterCard(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/app/Dialog;

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public static showMusicSearchDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 16

    move-object/from16 v8, p0

    if-eqz v8, :cond_1

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v9

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v5, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v10, 0x1

    invoke-static {v8, v10}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v11

    new-instance v0, Lher/mod/HerDialogs$9;

    invoke-direct {v0}, Lher/mod/HerDialogs$9;-><init>()V

    invoke-virtual {v11, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-static {v8, v9, v10}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v12

    const-string v0, "\u041f\u043e\u0438\u0441\u043a \u043c\u0443\u0437\u044b\u043a\u0438 \u0434\u043b\u044f \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    const-string v1, "\u041f\u0440\u0435\u0432\u044c\u044e 30 \u0441\u0435\u043a \u2014 \u0434\u0440\u0443\u0437\u044c\u044f \u0432 HerMax \u0441\u043c\u043e\u0433\u0443\u0442 \u0443\u0432\u0438\u0434\u0435\u0442\u044c \u0438 \u043f\u043e\u0441\u043b\u0443\u0448\u0430\u0442\u044c \u0442\u0440\u0435\u043a \u0432 \u0432\u0430\u0448\u0435\u043c \u043f\u0440\u043e\u0444\u0438\u043b\u0435"

    invoke-static {v12, v9, v0, v1}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x0

    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    const-string v6, "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u0442\u0440\u0435\u043a\u0430 \u0438\u043b\u0438 \u0430\u0440\u0442\u0438\u0441\u0442..."

    const-string v7, ""

    invoke-static {v8, v9, v6, v7}, Lher/mod/HerSheet;->makeMaterialInput(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v6

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v7, v13, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "\u041d\u0430\u0439\u0442\u0438"

    const/4 v7, 0x0

    invoke-static {v8, v9, v3, v10, v7}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v14

    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v12, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v13}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v7, v7

    const v15, 0x3ed70a3d    # 0.42f

    mul-float/2addr v7, v15

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-direct {v1, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v12, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u0437\u0430\u043f\u0440\u043e\u0441 \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041d\u0430\u0439\u0442\u0438\u00bb, \u0447\u0442\u043e\u0431\u044b \u0432\u044b\u0431\u0440\u0430\u0442\u044c \u0442\u0440\u0435\u043a."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v1, v9, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v15, Lher/mod/HerDialogs$10;

    move-object v0, v15

    move-object v1, v6

    move-object v2, v3

    move-object/from16 v3, p0

    move-object v4, v9

    move-object v6, v11

    move-object/from16 v7, p1

    invoke-direct/range {v0 .. v7}, Lher/mod/HerDialogs$10;-><init>(Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/app/Activity;Lher/mod/HerTheme;FLandroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lher/mod/HerDialogs$11;

    invoke-direct {v0, v11}, Lher/mod/HerDialogs$11;-><init>(Landroid/app/Dialog;)V

    const-string v1, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-static {v8, v9, v1, v13, v0}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v12}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    invoke-static {v11, v12, v10}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static showPeerPreviewDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    if-eqz v0, :cond_6

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/4 v4, 0x1

    invoke-static {v0, v4}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v5

    new-instance v6, Lher/mod/HerDialogs$12;

    invoke-direct {v6}, Lher/mod/HerDialogs$12;-><init>()V

    invoke-virtual {v5, v6}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-static {v0, v2, v4}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v6

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v9, 0x41600000    # 14.0f

    mul-float/2addr v9, v3

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-virtual {v7, v10, v11, v12, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v10, v2, Lher/mod/HerTheme;->surfaceElevated:I

    const/high16 v11, 0x41a00000    # 20.0f

    mul-float/2addr v11, v3

    invoke-static {v10, v8, v11}, Lher/mod/HerShapes;->squircleCard(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v10, Landroid/widget/FrameLayout;

    invoke-direct {v10, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v11, Lher/mod/HerShapes$ScallopedDrawable;

    iget v12, v2, Lher/mod/HerTheme;->primaryContainer:I

    iget v13, v2, Lher/mod/HerTheme;->primaryAccent:I

    const/16 v14, 0xf

    const/16 v15, 0xa

    invoke-direct {v11, v12, v13, v14, v15}, Lher/mod/HerShapes$ScallopedDrawable;-><init>(IIII)V

    invoke-virtual {v10, v11}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42400000    # 48.0f

    mul-float/2addr v12, v3

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-direct {v11, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v11, v8, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v14, 0x41400000    # 12.0f

    mul-float/2addr v14, v3

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz p1, :cond_2

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_1

    goto :goto_0

    :cond_1
    move-object/from16 v15, p1

    goto :goto_1

    :cond_2
    :goto_0
    const-string v15, "\u0422\u0440\u0435\u043a \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    :goto_1
    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v15, v2, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v15, 0x41800000    # 16.0f

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v15, 0x2

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setMaxLines(I)V

    const-string v15, "sans-serif-medium"

    invoke-static {v15, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz p2, :cond_4

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_3

    goto :goto_2

    :cond_3
    move-object/from16 v15, p2

    goto :goto_3

    :cond_4
    :goto_2
    const-string v15, "\u041c\u0443\u0437\u044b\u043a\u0430 \u0432 HerMax"

    :goto_3
    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v15, v2, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v15, 0x41500000    # 13.0f

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v15, 0x40000000    # 2.0f

    mul-float/2addr v15, v3

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-virtual {v14, v8, v15, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    iput v9, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v6, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v9, Lher/mod/HerDialogs$13;

    invoke-direct {v9, v5}, Lher/mod/HerDialogs$13;-><init>(Landroid/app/Dialog;)V

    const-string v10, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-static {v0, v2, v10, v8, v9}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v9

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v8, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v1, :cond_5

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_5

    const/high16 v9, 0x41000000    # 8.0f

    mul-float/2addr v3, v9

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const-string v3, "\u0421\u043b\u0443\u0448\u0430\u0442\u044c \u043f\u0440\u0435\u0432\u044c\u044e (30 \u0441\u0435\u043a)"

    const/4 v9, 0x0

    invoke-static {v0, v2, v3, v4, v9}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lher/mod/HerDialogs$14;

    invoke-direct {v3, v0, v1, v2}, Lher/mod/HerDialogs$14;-><init>(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v1, 0x3fb33333    # 1.4f

    invoke-direct {v0, v8, v12, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v6}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    invoke-static {v5, v6, v4}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_6
    :goto_4
    return-void
.end method

.method public static showStreakInfoDialog(Ljava/lang/Object;Landroid/view/ViewGroup;J)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lher/mod/HerDialogs;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object p0

    :cond_2
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    const-string p1, "\u041e\u0433\u043e\u043d\u0451\u043a 1-\u043d\u0430-1"

    const/4 v0, 0x0

    invoke-static {p0, p2, p3, p1, v0}, Lher/mod/HerDialogs;->showStreakInfoSheet(Landroid/app/Activity;JLjava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method public static showStreakInfoSheet(Landroid/app/Activity;JLjava/lang/String;Ljava/lang/Runnable;)V
    .locals 16

    move-object/from16 v7, p0

    move-wide/from16 v4, p1

    if-eqz v7, :cond_5

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v8

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaks;->ensureLoaded(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-static {v7, v4, v5, v1}, Lher/mod/ModStreaks;->getActiveStreak(Landroid/content/Context;JZ)I

    move-result v2

    invoke-static {v7, v4, v5, v1}, Lher/mod/ModStreaks;->getRawStreakDays(Landroid/content/Context;JZ)I

    move-result v3

    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaksV2;->getFreezeCount(Landroid/content/Context;)I

    move-result v6

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v12, 0x41600000    # 14.0f

    mul-float/2addr v12, v0

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v13

    const/high16 v14, 0x41400000    # 12.0f

    mul-float/2addr v14, v0

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v10, v13, v15, v12, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v1, v8, Lher/mod/HerTheme;->flameBg:I

    const/high16 v12, 0x41900000    # 18.0f

    mul-float/2addr v12, v0

    invoke-static {v1, v11, v12}, Lher/mod/HerShapes;->squircleCard(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v12, Lher/mod/HerShapes$SoftEmblemDrawable;

    iget v13, v8, Lher/mod/HerTheme;->flameInk:I

    const/4 v15, 0x1

    invoke-direct {v12, v13, v11, v15}, Lher/mod/HerShapes$SoftEmblemDrawable;-><init>(IIZ)V

    invoke-virtual {v1, v12}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v13, Lher/mod/HerShapes$GlyphDrawable;

    const/16 v15, 0xa

    iget v11, v8, Lher/mod/HerTheme;->flameBg:I

    invoke-direct {v13, v15, v11}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v13, 0x41a00000    # 20.0f

    mul-float/2addr v13, v0

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    const/16 v4, 0x11

    invoke-direct {v11, v15, v13, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v12, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42280000    # 42.0f

    mul-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-direct {v4, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v11, -0x2

    const/4 v12, 0x0

    invoke-direct {v4, v12, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-lez v2, :cond_1

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u0410\u043a\u0442\u0438\u0432\u043d\u044b\u0439 \u043e\u0433\u043e\u043d\u0451\u043a: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v12, " \u0434\u043d."

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    if-lez v3, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u0420\u0430\u0437\u0436\u0438\u0433\u0430\u043d\u0438\u0435 \u0441\u0435\u0440\u0438\u0438: "

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v12, " / 3 \u0434\u043d."

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_2
    const-string v2, "\u0421\u0435\u0440\u0438\u044f \u0435\u0449\u0451 \u043d\u0435 \u043d\u0430\u0447\u0430\u0442\u0430 (0 / 3)"

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    iget v2, v8, Lher/mod/HerTheme;->flameInk:I

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41780000    # 15.5f

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v2, "sans-serif-medium"

    const/4 v12, 0x1

    invoke-static {v2, v12}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u0414\u043e\u0441\u0442\u0443\u043f\u043d\u043e \u0437\u0430\u043c\u043e\u0440\u043e\u0437\u043e\u043a \u043d\u0430 24\u0447: "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v5, v8, Lher/mod/HerTheme;->flameInk:I

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const v5, 0x3f570a3d    # 0.84f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setAlpha(F)V

    const/high16 v5, 0x41480000    # 12.5f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v9, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "\u2022 \u0420\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0442\u043e\u043b\u044c\u043a\u043e \u0432 \u043b\u0438\u0447\u043d\u044b\u0445 \u0447\u0430\u0442\u0430\u0445 1-\u043d\u0430-1\n\u2022 \u041e\u0442\u043f\u0440\u0430\u0432\u044c\u0442\u0435 \u043f\u043e \u043e\u0434\u043d\u043e\u043c\u0443 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044e \u0434\u0440\u0443\u0433 \u0434\u0440\u0443\u0433\u0443 \u043a\u0430\u0436\u0434\u044b\u0439 \u0434\u0435\u043d\u044c\n\u2022 \u0421 3-\u0433\u043e \u0434\u043d\u044f \u043f\u043e\u044f\u0432\u043b\u044f\u0435\u0442\u0441\u044f \u043e\u0433\u043e\u043d\u0451\u043a, \u0437\u0430\u043c\u043e\u0440\u043e\u0437\u043a\u0430 \u0437\u0430\u0449\u0438\u0449\u0430\u0435\u0442 \u0441\u0435\u0440\u0438\u044e \u043d\u0430 24 \u0447\u0430\u0441\u0430"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v1, v8, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x0

    const v2, 0x3fa66666    # 1.3f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-lez v6, :cond_3

    if-lez v3, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0417\u0430\u043c\u043e\u0440\u043e\u0437\u0438\u0442\u044c 24\u0447 ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    const-string v0, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u0432\u0441\u0435 \u043e\u0433\u043e\u043d\u044c\u043a\u0438"

    :goto_1
    move-object v10, v0

    nop

    if-eqz p3, :cond_4

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    move-object/from16 v11, p3

    goto :goto_2

    :cond_4
    const-string v0, "\u041e\u0433\u043e\u043d\u0451\u043a 1-\u043d\u0430-1"

    move-object v11, v0

    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0427\u0430\u0442 ID: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v4, p1

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Lher/mod/HerDialogs$4;

    move-object v0, v13

    move v1, v6

    move v2, v3

    move-object/from16 v3, p0

    move-object/from16 v6, p4

    invoke-direct/range {v0 .. v6}, Lher/mod/HerDialogs$4;-><init>(IILandroid/app/Activity;JLjava/lang/Runnable;)V

    const-string v14, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const/4 v15, 0x0

    move-object/from16 v0, p0

    move-object v1, v8

    move-object v2, v11

    move-object v3, v12

    move-object v4, v9

    move-object v5, v10

    move-object v6, v13

    move-object v7, v14

    move-object v8, v15

    invoke-static/range {v0 .. v8}, Lher/mod/HerSheet;->showBottomSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/app/Dialog;

    return-void

    :cond_5
    :goto_3
    return-void
.end method

.method public static showStreaksHubDialog(Landroid/app/Activity;)V
    .locals 28

    move-object/from16 v0, p0

    if-eqz v0, :cond_d

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_b

    :cond_0
    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaks;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {}, Lher/mod/ModStreaks;->todayEpochDay()J

    move-result-wide v3

    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaksV2;->getFreezeCount(Landroid/content/Context;)I

    move-result v5

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    sget-object v7, Lher/mod/ModStreaks;->STATE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v7}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_1

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v9, v9, v11

    if-lez v9, :cond_1

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_1

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lher/mod/ModStreaks$StreakState;

    iget v9, v9, Lher/mod/ModStreaks$StreakState;->streak:I

    if-lez v9, :cond_1

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    goto :goto_0

    :cond_2
    new-instance v7, Lher/mod/HerDialogs$7;

    invoke-direct {v7}, Lher/mod/HerDialogs$7;-><init>()V

    invoke-static {v6, v7}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u041e\u0431\u043c\u0435\u043d\u0438\u0432\u0430\u0439\u0442\u0435\u0441\u044c \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f\u043c\u0438 \u0432 \u043b\u0438\u0447\u043d\u043e\u043c \u0447\u0430\u0442\u0435 1-\u043d\u0430-1 \u043a\u0430\u0436\u0434\u044b\u0439 \u0434\u0435\u043d\u044c:\n\u2022 \u0414\u043d\u0438 1\u20132: \u043f\u0440\u043e\u0433\u0440\u0435\u0441\u0441 \u0440\u0430\u0437\u0436\u0438\u0433\u0430\u043d\u0438\u044f (1/3, 2/3)\n\u2022 \u0421 3-\u0433\u043e \u0434\u043d\u044f: \u0430\u043a\u0442\u0438\u0432\u043d\u044b\u0439 \u043e\u0433\u043e\u043d\u0451\u043a \u0432 \u0448\u0430\u043f\u043a\u0435 \u0438 \u0441\u043f\u0438\u0441\u043a\u0435\n\u2022 \u0417\u0430\u043c\u043e\u0440\u043e\u0437\u043a\u0430 24\u0447: \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v10, v1, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v11, 0x0

    const v12, 0x3fa3d70a    # 1.28f

    invoke-virtual {v9, v11, v12}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v11, 0x41200000    # 10.0f

    mul-float/2addr v11, v2

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v9, v13, v13, v13, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v9

    const/high16 v12, 0x41900000    # 18.0f

    const/high16 v14, 0x41600000    # 14.0f

    const/16 v15, 0x10

    if-eqz v9, :cond_3

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    mul-float/2addr v14, v2

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v3, v4, v5, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v4, v1, Lher/mod/HerTheme;->surfaceElevated:I

    mul-float/2addr v2, v12

    invoke-static {v4, v13, v2}, Lher/mod/HerShapes;->squircleCard(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "\u041f\u043e\u043a\u0430 \u043d\u0435\u0442 \u0430\u043a\u0442\u0438\u0432\u043d\u044b\u0445 \u0441\u0435\u0440\u0438\u0439. \u041d\u0430\u043f\u0438\u0448\u0438\u0442\u0435 \u0434\u0440\u0443\u0433\u0443 \u0432 \u043b\u0438\u0447\u043d\u044b\u0439 \u0447\u0430\u0442, \u0447\u0442\u043e\u0431\u044b \u043d\u0430\u0447\u0430\u0442\u044c \u043e\u0433\u043e\u043d\u0451\u043a."

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v4, v1, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v4, v7

    goto/16 :goto_a

    :cond_3
    new-instance v9, Landroid/widget/ScrollView;

    invoke-direct {v9, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v13}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_1
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_b

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/util/Map$Entry;

    invoke-interface/range {v17 .. v17}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Long;

    move-object/from16 v19, v9

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-interface/range {v17 .. v17}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v14, v17

    check-cast v14, Lher/mod/ModStreaks$StreakState;

    iget v12, v14, Lher/mod/ModStreaks$StreakState;->streak:I

    const/4 v15, 0x3

    if-lt v12, v15, :cond_4

    const/4 v12, 0x1

    goto :goto_2

    :cond_4
    move v12, v13

    :goto_2
    move-object/from16 v20, v6

    move-object v15, v7

    iget-wide v6, v14, Lher/mod/ModStreaks$StreakState;->lastMutual:J

    sub-long v6, v3, v6

    const-wide/16 v21, 0x1

    cmp-long v6, v6, v21

    if-ltz v6, :cond_5

    const/4 v6, 0x1

    goto :goto_3

    :cond_5
    move v6, v13

    :goto_3
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x10

    invoke-virtual {v7, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v13, 0x41400000    # 12.0f

    move-wide/from16 v22, v3

    mul-float v3, v2, v13

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v13

    move-object/from16 v24, v15

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v15

    move-object/from16 v25, v10

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {v7, v4, v13, v15, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v4, v1, Lher/mod/HerTheme;->surfaceElevated:I

    const/high16 v10, 0x41800000    # 16.0f

    mul-float/2addr v10, v2

    const/4 v13, 0x0

    invoke-static {v4, v13, v10}, Lher/mod/HerShapes;->squircleCard(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v10, Lher/mod/HerShapes$SoftEmblemDrawable;

    if-eqz v12, :cond_6

    iget v13, v1, Lher/mod/HerTheme;->flameBg:I

    goto :goto_4

    :cond_6
    iget v13, v1, Lher/mod/HerTheme;->primaryContainer:I

    :goto_4
    move/from16 v26, v3

    const/4 v3, 0x0

    const/4 v15, 0x1

    invoke-direct {v10, v13, v3, v15}, Lher/mod/HerShapes$SoftEmblemDrawable;-><init>(IIZ)V

    invoke-virtual {v4, v10}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v10, Lher/mod/HerShapes$GlyphDrawable;

    if-eqz v12, :cond_7

    iget v13, v1, Lher/mod/HerTheme;->flameInk:I

    goto :goto_5

    :cond_7
    iget v13, v1, Lher/mod/HerTheme;->primaryAccent:I

    :goto_5
    const/16 v15, 0xa

    invoke-direct {v10, v15, v13}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v3, v10}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v13, 0x41900000    # 18.0f

    mul-float v15, v2, v13

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    move/from16 v27, v5

    const/16 v5, 0x11

    invoke-direct {v10, v13, v15, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v3, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42100000    # 36.0f

    mul-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-direct {v3, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    const/4 v13, 0x0

    invoke-direct {v4, v13, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u041b\u0438\u0447\u043d\u044b\u0439 \u0447\u0430\u0442 #"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v10, v1, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x41600000    # 14.0f

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v13, "sans-serif-medium"

    const/4 v15, 0x1

    invoke-static {v13, v15}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget v10, v14, Lher/mod/ModStreaks$StreakState;->streak:I

    if-eqz v12, :cond_8

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u0421\u0435\u0440\u0438\u044f "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " \u0434\u043d."

    goto :goto_6

    :cond_8
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u041f\u0440\u043e\u0433\u0440\u0435\u0441\u0441 "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " / 3"

    :goto_6
    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    if-eqz v6, :cond_9

    const-string v12, " \u00b7 \u0422\u0440\u0435\u0431\u0443\u0435\u0442 \u043e\u0442\u0432\u0435\u0442\u0430"

    goto :goto_7

    :cond_9
    const-string v12, " \u00b7 \u0410\u043a\u0442\u0438\u0432\u043d\u043e \u0441\u0435\u0433\u043e\u0434\u043d\u044f"

    :goto_7
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v10, v1, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v6, :cond_a

    if-lez v27, :cond_a

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "\u0421\u043f\u0430\u0441\u0442\u0438"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v4, v1, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v4, 0x1

    invoke-static {v13, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/high16 v6, 0x40c00000    # 6.0f

    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v3, v5, v10, v12, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v5, v1, Lher/mod/HerTheme;->primaryAccent:I

    iget v6, v1, Lher/mod/HerTheme;->primaryContainer:I

    move/from16 v13, v26

    const/4 v10, 0x0

    invoke-static {v5, v6, v10, v13}, Lher/mod/HerShapes;->rippleSquircle(IIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Lher/mod/HerDialogs$8;

    invoke-direct {v5, v0, v8, v9}, Lher/mod/HerDialogs$8;-><init>(Landroid/app/Activity;J)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_8

    :cond_a
    const/4 v4, 0x1

    const/4 v10, 0x0

    :goto_8
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40e00000    # 7.0f

    mul-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    move-object/from16 v5, v25

    invoke-virtual {v5, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v8, v4

    move v13, v10

    move-object/from16 v9, v19

    move-object/from16 v6, v20

    move-wide/from16 v3, v22

    move-object/from16 v7, v24

    const/high16 v12, 0x41900000    # 18.0f

    const/high16 v14, 0x41600000    # 14.0f

    const/16 v15, 0x10

    move-object v10, v5

    move/from16 v5, v27

    goto/16 :goto_1

    :cond_b
    move-object/from16 v20, v6

    move-object/from16 v24, v7

    move-object/from16 v19, v9

    move-object v5, v10

    const/4 v6, -0x2

    move-object/from16 v2, v19

    invoke-virtual {v2, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-interface/range {v20 .. v20}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x4

    if-le v4, v5, :cond_c

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v4, v4

    const v5, 0x3ec28f5c    # 0.38f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v14

    goto :goto_9

    :cond_c
    move v14, v6

    :goto_9
    const/4 v4, -0x1

    invoke-direct {v3, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v4, v24

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_a
    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v2, "\u041e\u0433\u043e\u043d\u044c\u043a\u0438 1-\u043d\u0430-1"

    const/4 v3, 0x0

    const-string v5, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    const/4 v6, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v8}, Lher/mod/HerSheet;->showBottomSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/app/Dialog;

    return-void

    :cond_d
    :goto_b
    return-void
.end method

.method public static showUpdateSheet(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Ljava/lang/Runnable;)V
    .locals 10

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_7

    if-nez p1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v2

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v1, p1, Lher/mod/ModUpdater$UpdateInfo;->subtitle:Ljava/lang/String;

    const/high16 v3, 0x41500000    # 13.0f

    if-eqz v1, :cond_1

    iget-object v1, p1, Lher/mod/ModUpdater$UpdateInfo;->subtitle:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v4, p1, Lher/mod/ModUpdater$UpdateInfo;->subtitle:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v4, v2, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v4, 0x41000000    # 8.0f

    mul-float/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v6, v6, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1
    iget-object v1, p1, Lher/mod/ModUpdater$UpdateInfo;->changelog:Ljava/util/List;

    if-eqz v1, :cond_4

    iget-object v1, p1, Lher/mod/ModUpdater$UpdateInfo;->changelog:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p1, Lher/mod/ModUpdater$UpdateInfo;->changelog:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lher/mod/HerDialogs;->cleanVibeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_2

    const-string v7, "\u2022 "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    goto :goto_0

    :cond_3
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v1, v2, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x0

    const v3, 0x3fa66666    # 1.3f

    invoke-virtual {v4, v1, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v1, 0x41400000    # 12.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v4, v3, v7, v1, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v1, v2, Lher/mod/HerTheme;->surfaceElevated:I

    iget v3, v2, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v6, 0x3f800000    # 1.0f

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/4 v7, 0x2

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/high16 v7, 0x41800000    # 16.0f

    mul-float/2addr v0, v7

    invoke-static {v1, v3, v6, v0}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_4
    iget-object v0, p1, Lher/mod/ModUpdater$UpdateInfo;->title:Ljava/lang/String;

    if-eqz v0, :cond_5

    iget-object v0, p1, Lher/mod/ModUpdater$UpdateInfo;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p1, Lher/mod/ModUpdater$UpdateInfo;->title:Ljava/lang/String;

    goto :goto_1

    :cond_5
    iget-object v0, p1, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0414\u043e\u0441\u0442\u0443\u043f\u0435\u043d HerMax "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v3, v0

    nop

    iget-object v0, p1, Lher/mod/ModUpdater$UpdateInfo;->sizeMb:Ljava/lang/String;

    if-eqz v0, :cond_6

    iget-object v0, p1, Lher/mod/ModUpdater$UpdateInfo;->sizeMb:Ljava/lang/String;

    goto :goto_2

    :cond_6
    const-string v0, "APK"

    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0420\u0430\u0437\u043c\u0435\u0440: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v7, Lher/mod/HerDialogs$17;

    invoke-direct {v7, p2, p0, p1}, Lher/mod/HerDialogs$17;-><init>(Ljava/lang/Runnable;Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;)V

    new-instance v9, Lher/mod/HerDialogs$18;

    invoke-direct {v9, p0}, Lher/mod/HerDialogs$18;-><init>(Landroid/app/Activity;)V

    const-string v6, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0441\u0435\u0439\u0447\u0430\u0441"

    const-string v8, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c HerStore"

    move-object v1, p0

    invoke-static/range {v1 .. v9}, Lher/mod/HerSheet;->showBottomSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/app/Dialog;

    return-void

    :cond_7
    :goto_3
    return-void
.end method

.method public static styleBottomBar(Landroid/view/View;)V
    .locals 16

    move-object/from16 v1, p0

    const-string v2, ":"

    if-nez v1, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v4, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v3}, Lher/mod/ModPrefs;->getBarStyle(Landroid/content/Context;)I

    move-result v5

    invoke-static {v3}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v6

    const-string v0, "theme_mode"

    const-string v7, "violet"

    invoke-static {v3, v0, v7}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v3}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    nop

    const/4 v9, 0x0

    :try_start_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x1e

    if-lt v0, v10, :cond_1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v10

    invoke-virtual {v0, v10}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    goto :goto_0

    :cond_1
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_2
    move v0, v9

    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v0

    move v0, v9

    :goto_1
    :try_start_2
    instance-of v10, v1, Landroid/view/ViewGroup;

    if-eqz v10, :cond_3

    move-object v10, v1

    check-cast v10, Landroid/view/ViewGroup;

    invoke-virtual {v10, v9}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v10, v9}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-static {v10, v4}, Lher/mod/HerDialogs;->fixDockLabelsRecursively(Landroid/view/ViewGroup;F)V

    :cond_3
    const/4 v10, 0x2

    const v11, 0x7f610010

    const v12, 0x7f610011

    const/4 v13, 0x1

    if-eq v5, v13, :cond_a

    if-ne v5, v10, :cond_4

    goto/16 :goto_2

    :cond_4
    const/4 v2, 0x0

    invoke-virtual {v1, v11, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    sget-object v3, Landroid/view/ViewOutlineProvider;->BACKGROUND:Landroid/view/ViewOutlineProvider;

    invoke-virtual {v1, v3}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    invoke-virtual {v1, v9}, Landroid/view/View;->setClipToOutline(Z)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    if-eq v3, v0, :cond_5

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    invoke-virtual {v1, v3, v4, v5, v0}, Landroid/view/View;->setPadding(IIII)V

    :cond_5
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_7

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-nez v3, :cond_6

    iget v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-nez v3, :cond_6

    iget v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eqz v3, :cond_7

    :cond_6
    iput v9, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v9, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iput v9, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    const-string v0, "default"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    iget v0, v8, Lher/mod/HerTheme;->surfaceCard:I

    invoke-static {v0, v6}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "0:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v12}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    invoke-virtual {v1, v12, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_8
    goto/16 :goto_8

    :cond_9
    invoke-virtual {v1, v12, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    goto/16 :goto_8

    :cond_a
    :goto_2
    const/high16 v7, 0x40800000    # 4.0f

    mul-float/2addr v7, v4

    invoke-virtual {v1, v7}, Landroid/view/View;->setElevation(F)V

    const/high16 v7, 0x40000000    # 2.0f

    mul-float/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/high16 v14, 0x40c00000    # 6.0f

    mul-float/2addr v14, v4

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    const/high16 v15, 0x41000000    # 8.0f

    mul-float/2addr v15, v4

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v13

    if-ne v13, v9, :cond_b

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingTop()I

    move-result v13

    if-ne v13, v7, :cond_b

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingRight()I

    move-result v13

    if-ne v13, v9, :cond_b

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v13

    if-eq v13, v14, :cond_c

    :cond_b
    invoke-virtual {v1, v9, v7, v9, v14}, Landroid/view/View;->setPadding(IIII)V

    :cond_c
    const/high16 v7, 0x428c0000    # 70.0f

    mul-float/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getMinimumHeight()I

    move-result v13

    if-ge v13, v9, :cond_d

    invoke-virtual {v1, v9}, Landroid/view/View;->setMinimumHeight(I)V

    :cond_d
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    instance-of v13, v9, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v13, :cond_12

    check-cast v9, Landroid/view/ViewGroup$MarginLayoutParams;

    const/high16 v13, 0x41400000    # 12.0f

    mul-float/2addr v13, v4

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    const/high16 v14, 0x41200000    # 10.0f

    mul-float/2addr v14, v4

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    add-int/2addr v0, v15

    invoke-static {v14, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    nop

    iget v14, v9, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-eq v14, v13, :cond_e

    iput v13, v9, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    const/4 v14, 0x1

    goto :goto_3

    :cond_e
    const/4 v14, 0x0

    :goto_3
    iget v15, v9, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-eq v15, v13, :cond_f

    iput v13, v9, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    const/4 v14, 0x1

    :cond_f
    iget v13, v9, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eq v13, v0, :cond_10

    iput v0, v9, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    const/4 v14, 0x1

    :cond_10
    iget v0, v9, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    if-lez v0, :cond_11

    iget v0, v9, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v13

    if-ge v0, v13, :cond_11

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v9, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    const/4 v14, 0x1

    :cond_11
    if-eqz v14, :cond_12

    invoke-virtual {v1, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_12
    if-eq v5, v10, :cond_14

    invoke-static {v3}, Lher/mod/HerTheme;->isTotalGlass(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_4

    :cond_13
    const/4 v9, 0x0

    goto :goto_5

    :cond_14
    :goto_4
    const/4 v9, 0x1

    :goto_5
    if-eqz v9, :cond_15

    iget v0, v8, Lher/mod/HerTheme;->glassTint:I

    goto :goto_6

    :cond_15
    iget v0, v8, Lher/mod/HerTheme;->dockBg:I

    const/16 v3, 0xc3

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v0, v3}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v0

    :goto_6
    if-eqz v9, :cond_16

    iget v3, v8, Lher/mod/HerTheme;->glassRimTop:I

    goto :goto_7

    :cond_16
    iget v3, v8, Lher/mod/HerTheme;->strokeSubtle:I

    :goto_7
    const/high16 v6, 0x41e00000    # 28.0f

    mul-float/2addr v4, v6

    iget-boolean v6, v8, Lher/mod/HerTheme;->isDark:Z

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v12}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_17

    invoke-virtual {v1, v12, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-static {v0, v3, v4}, Lher/mod/HerShapes;->squircleCard(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_17
    invoke-virtual {v1, v11}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_18

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v11, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance v0, Lher/mod/HerDialogs$2;

    invoke-direct {v0, v4}, Lher/mod/HerDialogs$2;-><init>(F)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/view/View;->setClipToOutline(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_18
    goto :goto_8

    :catchall_1
    move-exception v0

    :goto_8
    nop

    return-void
.end method
