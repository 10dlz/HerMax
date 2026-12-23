.class public final Lher/mod/HerProfileController;
.super Ljava/lang/Object;
.source "HerProfileController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerProfileController$HeroStageHolder;
    }
.end annotation


# static fields
.field private static final AVATAR_BMP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final ID_MAX_AVATAR_VIEW:I = 0x7f0909a0

.field private static final ID_MOD_PROFILE_HOST:I = 0x7f610002

.field private static final ID_TG_HERO_STAGE:I = 0x7f610095

.field private static final IMG_POOL:Ljava/util/concurrent/ExecutorService;

.field private static final MAIN:Landroid/os/Handler;

.field private static final SCREEN_ROOTS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final TAG_HERO_CTRL:I = 0x7f610096


# direct methods
.method static bridge synthetic -$$Nest$sfgetAVATAR_BMP_CACHE()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    sget-object v0, Lher/mod/HerProfileController;->AVATAR_BMP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lher/mod/HerProfileController;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smdownloadAvatarBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    invoke-static {p0}, Lher/mod/HerProfileController;->downloadAvatarBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smensureCircleAvatarVisible(Landroid/view/ViewGroup;)V
    .locals 0

    invoke-static {p0}, Lher/mod/HerProfileController;->ensureCircleAvatarVisible(Landroid/view/ViewGroup;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smfindNestedScrollView(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    invoke-static {p0}, Lher/mod/HerProfileController;->findNestedScrollView(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smrefreshModProfileSectionIfNeeded(Ljava/lang/Object;Landroid/view/ViewGroup;J)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lher/mod/HerProfileController;->refreshModProfileSectionIfNeeded(Ljava/lang/Object;Landroid/view/ViewGroup;J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smupdateHeroTitleAndPhoto(Ljava/lang/Object;Landroid/view/ViewGroup;Ljava/lang/CharSequence;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lher/mod/HerProfileController;->updateHeroTitleAndPhoto(Ljava/lang/Object;Landroid/view/ViewGroup;Ljava/lang/CharSequence;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lher/mod/HerProfileController;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lher/mod/HerProfileController;->IMG_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/HerProfileController;->AVATAR_BMP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lher/mod/HerProfileController;->SCREEN_ROOTS:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static attachOrUpdateHeroAvatar(Ljava/lang/Object;Landroid/view/ViewGroup;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {v1}, Lher/mod/HerProfileController;->ensureCircleAvatarVisible(Landroid/view/ViewGroup;)V

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_4

    const-string v3, "tg_expand_avatar"

    const/4 v4, 0x1

    invoke-static {v2, v3, v4}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static {v1}, Lher/mod/HerProfileController;->findAppBarLayout(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;

    move-result-object v3

    if-nez v3, :cond_1

    return-void

    :cond_1
    const v5, 0x7f610095

    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2
    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v6

    const v7, 0x7f610096

    const/4 v8, 0x0

    if-eqz v6, :cond_3

    invoke-virtual {v6, v7}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v6

    instance-of v6, v6, Lher/mod/HerProfileController$HeroStageHolder;

    if-eqz v6, :cond_3

    invoke-static {v0, v1, v8}, Lher/mod/HerProfileController;->updateHeroTitleAndPhoto(Ljava/lang/Object;Landroid/view/ViewGroup;Ljava/lang/CharSequence;)V

    return-void

    :cond_3
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v2}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v9

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v10

    iget v10, v10, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v11, 0x43b40000    # 360.0f

    mul-float/2addr v11, v6

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    new-instance v11, Lher/mod/HerProfileController$HeroStageHolder;

    invoke-direct {v11, v8}, Lher/mod/HerProfileController$HeroStageHolder;-><init>(Lher/mod/HerProfileController-IA;)V

    iput v10, v11, Lher/mod/HerProfileController$HeroStageHolder;->maxHeightPx:I

    new-instance v10, Landroid/widget/FrameLayout;

    invoke-direct {v10, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v5}, Landroid/widget/FrameLayout;->setId(I)V

    iget v5, v9, Lher/mod/HerTheme;->surfaceElevated:I

    invoke-virtual {v10, v5}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    invoke-virtual {v10, v4}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    const/16 v5, 0x8

    invoke-virtual {v10, v5}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const/high16 v5, 0x41600000    # 14.0f

    mul-float/2addr v5, v6

    invoke-virtual {v10, v5}, Landroid/widget/FrameLayout;->setElevation(F)V

    invoke-virtual {v10, v4}, Landroid/widget/FrameLayout;->setClickable(Z)V

    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v9, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v9}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v9, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v5, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v13, Lher/mod/HerProfileController$6;

    invoke-direct {v13}, Lher/mod/HerProfileController$6;-><init>()V

    invoke-virtual {v9, v13}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v13, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v9, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v13, 0x41900000    # 18.0f

    mul-float/2addr v13, v6

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v14

    const/high16 v15, 0x41400000    # 12.0f

    mul-float v16, v6, v15

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    const/high16 v16, 0x41800000    # 16.0f

    mul-float v16, v16, v6

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v9, v14, v8, v13, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41b00000    # 22.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const-string v8, "sans-serif-medium"

    invoke-static {v8, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "\u0421\u0432\u0430\u0439\u043f \u0432\u0432\u0435\u0440\u0445 \u0438\u043b\u0438 \u0442\u0430\u043f \u2014 \u0441\u0432\u0435\u0440\u043d\u0443\u0442\u044c"

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v8, -0x33000001    # -1.3421772E8f

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v8, 0x40000000    # 2.0f

    mul-float/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/4 v8, 0x0

    invoke-virtual {v4, v8, v6, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x2

    const/16 v13, 0x50

    invoke-direct {v4, v12, v6, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v10, v9, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v10, v11, Lher/mod/HerProfileController$HeroStageHolder;->stage:Landroid/widget/FrameLayout;

    iput-object v5, v11, Lher/mod/HerProfileController$HeroStageHolder;->heroImage:Landroid/widget/ImageView;

    iput-object v7, v11, Lher/mod/HerProfileController$HeroStageHolder;->nameOverlay:Landroid/widget/TextView;

    iput-boolean v8, v11, Lher/mod/HerProfileController$HeroStageHolder;->expanded:Z

    new-instance v4, Lher/mod/HerMotion$Spring;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lher/mod/HerMotion$Spring;-><init>(F)V

    const/high16 v5, 0x43d20000    # 420.0f

    const v6, 0x3f428f5c    # 0.76f

    invoke-virtual {v4, v5, v6}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object v4

    const v5, 0x3b03126f    # 0.002f

    invoke-virtual {v4, v5}, Lher/mod/HerMotion$Spring;->setPrecision(F)Lher/mod/HerMotion$Spring;

    move-result-object v4

    new-instance v5, Lher/mod/HerProfileController$7;

    invoke-direct {v5, v11, v1}, Lher/mod/HerProfileController$7;-><init>(Lher/mod/HerProfileController$HeroStageHolder;Landroid/view/ViewGroup;)V

    invoke-virtual {v4, v5}, Lher/mod/HerMotion$Spring;->setListener(Lher/mod/HerMotion$SpringUpdateListener;)Lher/mod/HerMotion$Spring;

    move-result-object v4

    iput-object v4, v11, Lher/mod/HerProfileController$HeroStageHolder;->expandSpring:Lher/mod/HerMotion$Spring;

    const v4, 0x7f610096

    invoke-virtual {v10, v4, v11}, Landroid/widget/FrameLayout;->setTag(ILjava/lang/Object;)V

    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v12, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v10, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v2

    new-instance v4, Lher/mod/HerProfileController$8;

    invoke-direct {v4, v2, v11}, Lher/mod/HerProfileController$8;-><init>(ILher/mod/HerProfileController$HeroStageHolder;)V

    invoke-virtual {v10, v4}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-static {v1, v3, v11, v2}, Lher/mod/HerProfileController;->bindHeaderExpandGesture(Landroid/view/ViewGroup;Landroid/view/ViewGroup;Lher/mod/HerProfileController$HeroStageHolder;I)V

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lher/mod/HerProfileController;->updateHeroTitleAndPhoto(Ljava/lang/Object;Landroid/view/ViewGroup;Ljava/lang/CharSequence;)V

    return-void

    :cond_4
    :goto_0
    return-void
.end method

.method private static bindHeaderExpandGesture(Landroid/view/ViewGroup;Landroid/view/ViewGroup;Lher/mod/HerProfileController$HeroStageHolder;I)V
    .locals 1

    new-instance v0, Lher/mod/HerProfileController$9;

    invoke-direct {v0, p0, p2, p3, p1}, Lher/mod/HerProfileController$9;-><init>(Landroid/view/ViewGroup;Lher/mod/HerProfileController$HeroStageHolder;ILandroid/view/ViewGroup;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static buildNowPlayingGlassPill(Landroid/content/Context;JLher/mod/ModBadges$PeerMeta;)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p3

    invoke-static {v0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v4

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    const/high16 v6, 0x3f800000    # 1.0f

    mul-float v7, v5, v6

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/4 v8, 0x2

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v13

    const/4 v7, 0x0

    invoke-static {v0, v1, v2, v7}, Lher/mod/HerBadgePerks;->resolveAuraColor(Landroid/content/Context;JZ)I

    move-result v8

    if-eqz v8, :cond_0

    move v11, v8

    goto :goto_0

    :cond_0
    iget v9, v4, Lher/mod/HerTheme;->primaryAccent:I

    move v11, v9

    :goto_0
    iget v9, v4, Lher/mod/HerTheme;->surfaceCard:I

    if-eqz v8, :cond_1

    move v10, v8

    goto :goto_1

    :cond_1
    iget v10, v4, Lher/mod/HerTheme;->primaryContainer:I

    :goto_1
    if-eqz v8, :cond_2

    const v12, 0x3e6147ae    # 0.22f

    goto :goto_2

    :cond_2
    const v12, 0x3ef5c28f    # 0.48f

    :goto_2
    invoke-static {v9, v10, v12}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v10

    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v15, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    invoke-virtual {v15, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v9, 0x41400000    # 12.0f

    mul-float/2addr v9, v5

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v12

    const/high16 v14, 0x41200000    # 10.0f

    mul-float/2addr v14, v5

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-virtual {v15, v12, v6, v9, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v9, v4, Lher/mod/HerTheme;->surfaceCard:I

    if-eqz v8, :cond_3

    const v6, 0xffffff

    and-int/2addr v6, v8

    const/high16 v8, 0x55000000

    or-int/2addr v6, v8

    goto :goto_3

    :cond_3
    iget v6, v4, Lher/mod/HerTheme;->strokeSubtle:I

    :goto_3
    move v12, v6

    const/high16 v6, 0x41b00000    # 22.0f

    mul-float v14, v5, v6

    invoke-static/range {v9 .. v14}, Lher/mod/HerShapes;->storefrontHeroDrawable(IIIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v15, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v8, Lher/mod/HerShapes$ScallopedDrawable;

    iget v9, v4, Lher/mod/HerTheme;->primaryContainer:I

    iget v10, v4, Lher/mod/HerTheme;->primaryAccent:I

    const/16 v11, 0xf

    const/16 v12, 0xc

    invoke-direct {v8, v9, v10, v11, v12}, Lher/mod/HerShapes$ScallopedDrawable;-><init>(IIII)V

    invoke-virtual {v6, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42200000    # 40.0f

    mul-float/2addr v9, v5

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v9, v7, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v10, 0x41300000    # 11.0f

    mul-float/2addr v10, v5

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v10, 0x41000000    # 8.0f

    mul-float/2addr v10, v5

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v11, "\u0421\u043b\u0443\u0448\u0430\u0435\u0442 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435"

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41280000    # 10.5f

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextSize(F)V

    iget v11, v4, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v11, "sans-serif-medium"

    invoke-static {v11, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v12, v3, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    if-eqz v12, :cond_4

    iget-object v12, v3, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_4

    iget-object v12, v3, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, " \u2014 "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_4

    :cond_4
    const-string v12, ""

    :goto_4
    iget-object v13, v3, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v12, 0x41580000    # 13.5f

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextSize(F)V

    iget v12, v4, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v12, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setSelected(Z)V

    invoke-static {v11, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v15, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget v8, v4, Lher/mod/HerTheme;->primaryAccent:I

    invoke-static {v8, v7, v7}, Lher/mod/HerShapes;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/ImageView;

    invoke-direct {v7, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v8, Lher/mod/HerShapes$GlyphDrawable;

    const/16 v9, 0x14

    iget v4, v4, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-direct {v8, v9, v4}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x41800000    # 16.0f

    mul-float/2addr v8, v5

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/16 v10, 0x11

    invoke-direct {v4, v9, v8, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v6, v7, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42080000    # 34.0f

    mul-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-direct {v4, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v15}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    invoke-static {v0, v15, v1, v2, v3}, Lher/mod/ModMusicV2;->wirePeerCard(Landroid/content/Context;Landroid/view/View;JLher/mod/ModBadges$PeerMeta;)V

    return-object v15
.end method

.method private static buildSelfLocalGlassPill(Landroid/content/Context;Lher/mod/ModMusic$TrackItem;I)Landroid/view/View;
    .locals 13

    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v3, v1, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v4, 0x2

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v9

    if-eqz p2, :cond_0

    move v7, p2

    goto :goto_0

    :cond_0
    iget v3, v0, Lher/mod/HerTheme;->primaryAccent:I

    move v7, v3

    :goto_0
    iget v3, v0, Lher/mod/HerTheme;->surfaceCard:I

    if-eqz p2, :cond_1

    move v4, p2

    goto :goto_1

    :cond_1
    iget v4, v0, Lher/mod/HerTheme;->primaryContainer:I

    :goto_1
    if-eqz p2, :cond_2

    const v5, 0x3e75c28f    # 0.24f

    goto :goto_2

    :cond_2
    const v5, 0x3ef5c28f    # 0.48f

    :goto_2
    invoke-static {v3, v4, v5}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v6

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x41400000    # 12.0f

    mul-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/high16 v10, 0x41200000    # 10.0f

    mul-float/2addr v10, v1

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {v3, v8, v12, v5, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v5, v0, Lher/mod/HerTheme;->surfaceCard:I

    if-eqz p2, :cond_3

    const v8, 0xffffff

    and-int/2addr p2, v8

    const/high16 v8, 0x66000000

    or-int/2addr p2, v8

    goto :goto_3

    :cond_3
    iget p2, v0, Lher/mod/HerTheme;->strokeSubtle:I

    :goto_3
    move v8, p2

    const/high16 p2, 0x41b00000    # 22.0f

    mul-float v10, v1, p2

    invoke-static/range {v5 .. v10}, Lher/mod/HerShapes;->storefrontHeroDrawable(IIIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {v3, p2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Landroid/widget/FrameLayout;

    invoke-direct {p2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v5, Lher/mod/HerShapes$ScallopedDrawable;

    iget v6, v0, Lher/mod/HerTheme;->primaryContainer:I

    const/16 v8, 0xf

    const/16 v9, 0xc

    invoke-direct {v5, v6, v7, v8, v9}, Lher/mod/HerShapes$ScallopedDrawable;-><init>(IIII)V

    invoke-virtual {p2, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42200000    # 40.0f

    mul-float/2addr v6, v1

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-direct {v5, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    invoke-virtual {p2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v6, v4, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v2, 0x41300000    # 11.0f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "\u0412\u0430\u0448 \u0442\u0440\u0435\u043a"

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41280000    # 10.5f

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v8, "sans-serif-medium"

    invoke-static {v8, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v9, p1, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    if-eqz v9, :cond_4

    iget-object v9, p1, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_4

    iget-object v9, p1, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, " \u2014 "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_4

    :cond_4
    const-string v9, ""

    :goto_4
    iget-object p1, p1, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41580000    # 13.5f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    iget p1, v0, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object p1, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setSelected(Z)V

    invoke-static {v8, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, p2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v7, v4, v4}, Lher/mod/HerShapes;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v2, Lher/mod/HerShapes$GlyphDrawable;

    invoke-static {}, Lher/mod/ModMusic;->isPlaying()Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_5

    :cond_5
    const/16 v11, 0x14

    :goto_5
    iget v4, v0, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-direct {v2, v11, v4}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x41800000    # 16.0f

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/16 v6, 0x11

    invoke-direct {v2, v5, v4, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p1, p2, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42080000    # 34.0f

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {v2, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v3}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance p1, Lher/mod/HerProfileController$5;

    invoke-direct {p1, p0, p2, v0}, Lher/mod/HerProfileController$5;-><init>(Landroid/content/Context;Landroid/widget/ImageView;Lher/mod/HerTheme;)V

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v3
.end method

.method private static buildSelfStreamGlassPill(Landroid/content/Context;Lher/mod/ModMusic$TrackItem;Ljava/lang/String;I)Landroid/view/View;
    .locals 12

    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v3, v1, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v4, 0x2

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v9

    if-eqz p3, :cond_0

    move v7, p3

    goto :goto_0

    :cond_0
    iget v3, v0, Lher/mod/HerTheme;->primaryAccent:I

    move v7, v3

    :goto_0
    iget v3, v0, Lher/mod/HerTheme;->surfaceCard:I

    if-eqz p3, :cond_1

    move v4, p3

    goto :goto_1

    :cond_1
    iget v4, v0, Lher/mod/HerTheme;->primaryContainer:I

    :goto_1
    if-eqz p3, :cond_2

    const v5, 0x3e75c28f    # 0.24f

    goto :goto_2

    :cond_2
    const v5, 0x3ef5c28f    # 0.48f

    :goto_2
    invoke-static {v3, v4, v5}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v6

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x41400000    # 12.0f

    mul-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/high16 v10, 0x41200000    # 10.0f

    mul-float/2addr v10, v1

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {v3, v8, v11, v5, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v5, v0, Lher/mod/HerTheme;->surfaceCard:I

    if-eqz p3, :cond_3

    const v8, 0xffffff

    and-int/2addr p3, v8

    const/high16 v8, 0x66000000

    or-int/2addr p3, v8

    goto :goto_3

    :cond_3
    iget p3, v0, Lher/mod/HerTheme;->strokeSubtle:I

    :goto_3
    move v8, p3

    const/high16 p3, 0x41b00000    # 22.0f

    mul-float v10, v1, p3

    invoke-static/range {v5 .. v10}, Lher/mod/HerShapes;->storefrontHeroDrawable(IIIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {v3, p3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p3, Landroid/widget/FrameLayout;

    invoke-direct {p3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v5, Lher/mod/HerShapes$ScallopedDrawable;

    iget v6, v0, Lher/mod/HerTheme;->primaryContainer:I

    const/16 v8, 0xf

    const/16 v9, 0xc

    invoke-direct {v5, v6, v7, v8, v9}, Lher/mod/HerShapes$ScallopedDrawable;-><init>(IIII)V

    invoke-virtual {p3, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42200000    # 40.0f

    mul-float/2addr v6, v1

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-direct {v5, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    invoke-virtual {p3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v6, v4, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v2, 0x41300000    # 11.0f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "\u0412\u0430\u0448 \u0442\u0440\u0435\u043a (\u043f\u0440\u0435\u0432\u044c\u044e)"

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41280000    # 10.5f

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v8, "sans-serif-medium"

    invoke-static {v8, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v9, p1, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    if-eqz v9, :cond_4

    iget-object v9, p1, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_4

    iget-object v9, p1, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, " \u2014 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_4

    :cond_4
    const-string v9, ""

    :goto_4
    iget-object p1, p1, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41580000    # 13.5f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    iget p1, v0, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object p1, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setSelected(Z)V

    invoke-static {v8, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, p3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v7, v4, v4}, Lher/mod/HerShapes;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p3, Landroid/widget/ImageView;

    invoke-direct {p3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v2, Lher/mod/HerProfileController$2;

    invoke-direct {v2, p2, p3, v0}, Lher/mod/HerProfileController$2;-><init>(Ljava/lang/String;Landroid/widget/ImageView;Lher/mod/HerTheme;)V

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x41800000    # 16.0f

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/16 v6, 0x11

    invoke-direct {v0, v5, v4, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p1, p3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v0, 0x42080000    # 34.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {p3, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v3}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance p1, Lher/mod/HerProfileController$3;

    invoke-direct {p1, p0, p2, v2}, Lher/mod/HerProfileController$3;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lher/mod/HerProfileController$4;

    invoke-direct {p1, p0}, Lher/mod/HerProfileController$4;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-object v3
.end method

.method private static computeProfileSig(Landroid/content/Context;JZLher/mod/ModBadges$PeerMeta;)I
    .locals 8

    const-string v0, "music_enabled"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    nop

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    const-string v2, "|"

    const-string v3, ""

    if-eqz p3, :cond_6

    invoke-static {p0}, Lher/mod/ModMusic;->currentTrack(Landroid/content/Context;)Lher/mod/ModMusic$TrackItem;

    move-result-object p4

    const-string v4, "music_preview_url"

    invoke-static {p0, v4, v3}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz p4, :cond_4

    iget-object v5, p4, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    if-nez v5, :cond_0

    move-object v5, v3

    goto :goto_0

    :cond_0
    iget-object v5, p4, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    :goto_0
    iget-object v6, p4, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    if-nez v6, :cond_1

    move-object v6, v3

    goto :goto_1

    :cond_1
    iget-object v6, p4, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    :goto_1
    iget-object v7, p4, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    if-nez v7, :cond_2

    move-object v7, v3

    goto :goto_2

    :cond_2
    iget-object v7, p4, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    :goto_2
    iget p4, p4, Lher/mod/ModMusic$TrackItem;->iconIdx:I

    if-nez v4, :cond_3

    goto :goto_3

    :cond_3
    move-object v3, v4

    :goto_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->hashCode()I

    move-result p4

    goto :goto_4

    :cond_4
    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_5

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result p4

    goto :goto_4

    :cond_5
    move p4, v1

    :goto_4
    goto :goto_8

    :cond_6
    if-eqz p4, :cond_9

    iget v4, p4, Lher/mod/ModBadges$PeerMeta;->musicIcon:I

    const/16 v5, 0xf

    if-eq v4, v5, :cond_9

    iget-object v4, p4, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    if-eqz v4, :cond_9

    iget-object v4, p4, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_9

    nop

    :try_start_0
    invoke-static {p0, p1, p2, v1}, Lher/mod/ModCloud;->getPeerPreviewUrl(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v4

    move-object v4, v3

    :goto_5
    iget-object v5, p4, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    iget-object v6, p4, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    if-nez v6, :cond_7

    move-object v6, v3

    goto :goto_6

    :cond_7
    iget-object v6, p4, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    :goto_6
    iget p4, p4, Lher/mod/ModBadges$PeerMeta;->musicIcon:I

    if-nez v4, :cond_8

    goto :goto_7

    :cond_8
    move-object v3, v4

    :goto_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->hashCode()I

    move-result p4

    goto :goto_8

    :cond_9
    move p4, v1

    :goto_8
    invoke-static {p0, p1, p2, p3, v1}, Lher/mod/HerBadgesV3;->getOrderedBadgeIds(Landroid/content/Context;JZI)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {p0, p1, p2, p3}, Lher/mod/HerBadgePerks;->resolveAuraColor(Landroid/content/Context;JZ)I

    move-result p0

    const/16 v3, 0x20

    ushr-long v3, p1, v3

    xor-long/2addr p1, v3

    long-to-int p1, p1

    mul-int/lit8 p1, p1, 0x1f

    if-eqz v0, :cond_a

    const/16 p2, 0xb

    goto :goto_9

    :cond_a
    move p2, v1

    :goto_9
    add-int/2addr p1, p2

    mul-int/lit8 p4, p4, 0x11

    add-int/2addr p1, p4

    mul-int/lit8 v2, v2, 0x7

    add-int/2addr p1, v2

    mul-int/lit8 p0, p0, 0x3

    add-int/2addr p1, p0

    if-eqz p3, :cond_b

    const/4 v1, 0x5

    :cond_b
    add-int/2addr p1, v1

    return p1
.end method

.method private static containsEqualizerOrMusicText(Landroid/view/View;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "EqualizerBarsView"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    :cond_1
    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_3

    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "\u0421\u043b\u0443\u0448\u0430\u0435\u0442"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "\u0421\u0435\u0439\u0447\u0430\u0441 \u0438\u0433\u0440\u0430\u0435\u0442"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "\u0422\u0440\u0435\u043a"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    return v2

    :cond_3
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_5

    check-cast p0, Landroid/view/ViewGroup;

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_5

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Lher/mod/HerProfileController;->containsEqualizerOrMusicText(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_4

    return v2

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return v0
.end method

.method private static downloadAvatarBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    nop

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    const/16 v1, 0x1770

    :try_start_1
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x2328

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-lt v1, v2, :cond_3

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0x12c

    if-ge v1, v2, :cond_3

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v1, :cond_0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    :cond_0
    if-eqz p0, :cond_1

    :try_start_4
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    return-object v2

    :catchall_1
    move-exception v2

    if-eqz v1, :cond_2

    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v1

    :try_start_6
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :cond_3
    if-eqz p0, :cond_4

    :try_start_7
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_3

    :catchall_3
    move-exception p0

    goto :goto_3

    :catchall_4
    move-exception v1

    goto :goto_2

    :catchall_5
    move-exception p0

    move-object p0, v0

    :goto_2
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :cond_4
    :goto_3
    return-object v0
.end method

.method private static ensureCircleAvatarVisible(Landroid/view/ViewGroup;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f0909a0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const v1, 0x3f7d70a4    # 0.99f

    cmpg-float v0, v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    if-gez v0, :cond_1

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result v0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_2

    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleX(F)V

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F

    move-result v0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_3

    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleY(F)V

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_4
    return-void
.end method

.method private static findAppBarLayout(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "ns"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "AppBarLayout"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    if-nez v2, :cond_3

    instance-of v4, v3, Landroid/widget/LinearLayout;

    if-eqz v4, :cond_3

    move-object v4, v3

    check-cast v4, Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-lez v4, :cond_3

    check-cast v3, Landroid/view/ViewGroup;

    return-object v3

    :cond_2
    :goto_1
    check-cast v3, Landroid/view/ViewGroup;

    return-object v3

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method private static findNestedScrollView(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    :goto_1
    if-eqz v4, :cond_3

    const-class v5, Ljava/lang/Object;

    if-eq v4, v5, :cond_3

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "NestedScrollView"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    return-object v3

    :cond_2
    invoke-virtual {v4}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v4

    goto :goto_1

    :cond_3
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_4

    check-cast v3, Landroid/view/ViewGroup;

    invoke-static {v3}, Lher/mod/HerProfileController;->findNestedScrollView(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_4

    return-object v3

    :cond_4
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return-object v0
.end method

.method private static findScreenRoot(Landroid/view/View;)Landroid/view/View;
    .locals 1

    nop

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    const v0, 0x7f0909a0

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0}, Lher/mod/HerProfileController;->findAppBarLayout(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    nop

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static hasVisiblePixels(Landroid/graphics/Bitmap;)Z
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    const/4 v2, 0x4

    if-lt v1, v2, :cond_3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-ge v1, v2, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    div-int/lit8 v3, v1, 0x2

    div-int/lit8 v4, v2, 0x2

    filled-new-array {v3, v4}, [I

    move-result-object v3

    div-int/lit8 v4, v1, 0x3

    div-int/lit8 v5, v2, 0x3

    filled-new-array {v4, v5}, [I

    move-result-object v6

    mul-int/lit8 v1, v1, 0x2

    div-int/lit8 v1, v1, 0x3

    filled-new-array {v1, v5}, [I

    move-result-object v5

    mul-int/lit8 v2, v2, 0x2

    div-int/lit8 v2, v2, 0x3

    filled-new-array {v4, v2}, [I

    move-result-object v4

    filled-new-array {v1, v2}, [I

    move-result-object v1

    filled-new-array {v3, v6, v5, v4, v1}, [[I

    move-result-object v1

    move v2, v0

    :goto_0
    const/4 v3, 0x5

    if-ge v2, v3, :cond_2

    aget-object v3, v1, v2

    aget v4, v3, v0

    const/4 v5, 0x1

    aget v3, v3, v5

    invoke-virtual {p0, v4, v3}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v3

    invoke-static {v3}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    const/16 v4, 0x14

    if-le v3, v4, :cond_1

    return v5

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v0

    :cond_3
    :goto_1
    return v0
.end method

.method private static isBadgesStripView(Landroid/view/View;)Z
    .locals 4

    instance-of v0, p0, Landroid/widget/HorizontalScrollView;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "MAX ID:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ID \u0447\u0430\u0442\u0430:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "\u0412\u0441\u0435\u0433\u043e:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    return v1

    :cond_2
    return v2

    :cond_3
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    check-cast p0, Landroid/view/ViewGroup;

    move v0, v2

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_5

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Lher/mod/HerProfileController;->isBadgesStripView(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_4

    return v1

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    return v2
.end method

.method private static isRemovableLegacyMusicCard(Landroid/view/View;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "her_np_v25"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    invoke-static {p0}, Lher/mod/HerProfileController;->isBadgesStripView(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    :cond_2
    invoke-static {p0}, Lher/mod/HerProfileController;->containsEqualizerOrMusicText(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static onProfileAttached(Ljava/lang/Object;Landroid/view/View;)V
    .locals 11

    if-eqz p0, :cond_4

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    sget-object v0, Lher/mod/HerProfileController;->SCREEN_ROOTS:Ljava/util/Map;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_0
    check-cast p1, Landroid/view/ViewGroup;

    invoke-static {p0}, Lher/mod/HerCoreV3;->extractProfileEntityId(Ljava/lang/Object;)J

    move-result-wide v2

    const-wide/16 v0, 0x0

    cmp-long v4, v2, v0

    if-eqz v4, :cond_3

    invoke-static {p1}, Lher/mod/HerProfileController;->findAppBarLayout(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;

    move-result-object v5

    if-eqz v5, :cond_3

    const v6, 0x7f610002

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    instance-of v6, v5, Landroid/widget/LinearLayout;

    if-eqz v6, :cond_3

    move-wide v6, v0

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-static {v0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v8

    if-lez v4, :cond_1

    cmp-long v1, v8, v6

    if-lez v1, :cond_1

    cmp-long v1, v2, v8

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-lez v4, :cond_2

    if-nez v1, :cond_2

    invoke-static {v0, v2, v3}, Lher/mod/ModBadges;->getPeerMeta(Landroid/content/Context;J)Lher/mod/ModBadges$PeerMeta;

    move-result-object v4

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    invoke-static {v0, v2, v3, v1, v4}, Lher/mod/HerProfileController;->computeProfileSig(Landroid/content/Context;JZLher/mod/ModBadges$PeerMeta;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const v7, 0x7f610096

    invoke-virtual {v5, v7, v6}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    check-cast v5, Landroid/widget/LinearLayout;

    move-object v10, v5

    move v5, v1

    move-object v1, v10

    invoke-static/range {v0 .. v5}, Lher/mod/HerProfileController;->upgradeProfileMusicCard(Landroid/content/Context;Landroid/widget/LinearLayout;JLher/mod/ModBadges$PeerMeta;Z)V

    :cond_3
    invoke-static {p0, p1}, Lher/mod/HerProfileController;->attachOrUpdateHeroAvatar(Ljava/lang/Object;Landroid/view/ViewGroup;)V

    invoke-static {p0, p1}, Lher/mod/HerProfileController;->scheduleCloudRefreshChecks(Ljava/lang/Object;Landroid/view/ViewGroup;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    :goto_2
    nop

    return-void

    :cond_4
    :goto_3
    return-void
.end method

.method public static onProfileNameBound(Ljava/lang/Object;Landroid/widget/TextView;)V
    .locals 5

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_2

    :cond_0
    :try_start_0
    sget-object v0, Lher/mod/HerProfileController;->SCREEN_ROOTS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lher/mod/HerProfileController;->findScreenRoot(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    :goto_0
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_2

    return-void

    :cond_2
    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p0}, Lher/mod/HerCoreV3;->extractProfileEntityId(Ljava/lang/Object;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-eqz v3, :cond_3

    invoke-static {p0, v0, v1, v2}, Lher/mod/HerProfileController;->refreshModProfileSectionIfNeeded(Ljava/lang/Object;Landroid/view/ViewGroup;J)V

    :cond_3
    invoke-static {p0, v0, p1}, Lher/mod/HerProfileController;->updateHeroTitleAndPhoto(Ljava/lang/Object;Landroid/view/ViewGroup;Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :goto_1
    nop

    return-void

    :cond_4
    :goto_2
    return-void
.end method

.method private static refreshModProfileSectionIfNeeded(Ljava/lang/Object;Landroid/view/ViewGroup;J)V
    .locals 9

    :try_start_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f0909a0

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_1

    cmp-long v4, p2, v2

    if-lez v4, :cond_1

    invoke-static {v1, p2, p3}, Lher/mod/ModFrames;->bindAvatarViewUid(Landroid/view/View;J)V

    :cond_1
    invoke-static {p1}, Lher/mod/HerProfileController;->findAppBarLayout(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    invoke-static {v0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v4

    cmp-long v6, p2, v2

    if-lez v6, :cond_3

    cmp-long v2, v4, v2

    if-lez v2, :cond_3

    cmp-long v2, p2, v4

    if-nez v2, :cond_3

    const/4 v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    move v5, v2

    if-lez v6, :cond_4

    if-nez v5, :cond_4

    invoke-static {v0, p2, p3}, Lher/mod/ModBadges;->getPeerMeta(Landroid/content/Context;J)Lher/mod/ModBadges$PeerMeta;

    move-result-object v2

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_1
    move-object v4, v2

    invoke-static {v0, p2, p3, v5, v4}, Lher/mod/HerProfileController;->computeProfileSig(Landroid/content/Context;JZLher/mod/ModBadges$PeerMeta;)I

    move-result v2

    const v3, 0x7f610002

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v6

    const v7, 0x7f610096

    if-eqz v6, :cond_5

    invoke-virtual {v6, v7}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v6

    instance-of v8, v6, Ljava/lang/Integer;

    if-eqz v8, :cond_5

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ne v6, v2, :cond_5

    return-void

    :cond_5
    invoke-static {p0, p1}, Lher/mod/ModCore;->attachProfileUI(Ljava/lang/Object;Landroid/view/View;)V

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p0

    instance-of p1, p0, Landroid/widget/LinearLayout;

    if-eqz p1, :cond_6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v7, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    move-object v1, p0

    check-cast v1, Landroid/widget/LinearLayout;

    move-wide v2, p2

    invoke-static/range {v0 .. v5}, Lher/mod/HerProfileController;->upgradeProfileMusicCard(Landroid/content/Context;Landroid/widget/LinearLayout;JLher/mod/ModBadges$PeerMeta;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    :cond_6
    :goto_2
    nop

    return-void
.end method

.method private static scheduleCloudRefreshChecks(Ljava/lang/Object;Landroid/view/ViewGroup;)V
    .locals 7

    const/4 v0, 0x3

    new-array v1, v0, [J

    fill-array-data v1, :array_0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    aget-wide v3, v1, v2

    sget-object v5, Lher/mod/HerProfileController;->MAIN:Landroid/os/Handler;

    new-instance v6, Lher/mod/HerProfileController$1;

    invoke-direct {v6, p1, p0}, Lher/mod/HerProfileController$1;-><init>(Landroid/view/ViewGroup;Ljava/lang/Object;)V

    invoke-virtual {v5, v6, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void

    nop

    :array_0
    .array-data 8
        0x1c2
        0x4e2
        0xa28
    .end array-data
.end method

.method private static updateHeroTitleAndPhoto(Ljava/lang/Object;Landroid/view/ViewGroup;Ljava/lang/CharSequence;)V
    .locals 3

    invoke-static {p1}, Lher/mod/HerProfileController;->ensureCircleAvatarVisible(Landroid/view/ViewGroup;)V

    const v0, 0x7f610095

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_7

    const v1, 0x7f610096

    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lher/mod/HerProfileController$HeroStageHolder;

    if-nez v2, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lher/mod/HerProfileController$HeroStageHolder;

    if-eqz p2, :cond_1

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, v0, Lher/mod/HerProfileController$HeroStageHolder;->nameOverlay:Landroid/widget/TextView;

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    invoke-static {p0}, Lher/mod/HerCoreV3;->extractProfileAvatarUrl(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x1

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, v0, Lher/mod/HerProfileController$HeroStageHolder;->loadedUrl:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    iput-object p0, v0, Lher/mod/HerProfileController$HeroStageHolder;->loadedUrl:Ljava/lang/String;

    sget-object p1, Lher/mod/HerProfileController;->AVATAR_BMP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object p0, v0, Lher/mod/HerProfileController$HeroStageHolder;->heroImage:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iput-boolean p2, v0, Lher/mod/HerProfileController$HeroStageHolder;->hasValidPhoto:Z

    return-void

    :cond_2
    sget-object p1, Lher/mod/HerProfileController;->IMG_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lher/mod/HerProfileController$10;

    invoke-direct {p2, p0, v0}, Lher/mod/HerProfileController$10;-><init>(Ljava/lang/String;Lher/mod/HerProfileController$HeroStageHolder;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_3
    iget-boolean p0, v0, Lher/mod/HerProfileController$HeroStageHolder;->hasValidPhoto:Z

    if-nez p0, :cond_5

    const p0, 0x7f0909a0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    const/16 v1, 0x10

    if-le p1, v1, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p1

    if-le p1, v1, :cond_6

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    invoke-static {p1}, Lher/mod/HerProfileController;->hasVisiblePixels(Landroid/graphics/Bitmap;)Z

    move-result p0

    if-eqz p0, :cond_4

    iget-object p0, v0, Lher/mod/HerProfileController$HeroStageHolder;->heroImage:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iput-boolean p2, v0, Lher/mod/HerProfileController$HeroStageHolder;->hasValidPhoto:Z

    goto :goto_0

    :cond_4
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    goto :goto_2

    :cond_5
    :goto_1
    nop

    :cond_6
    :goto_2
    return-void

    :cond_7
    :goto_3
    return-void
.end method

.method private static upgradeProfileMusicCard(Landroid/content/Context;Landroid/widget/LinearLayout;JLher/mod/ModBadges$PeerMeta;Z)V
    .locals 9

    const-string v0, "music_enabled"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p2, p3, p5}, Lher/mod/HerBadgePerks;->resolveAuraColor(Landroid/content/Context;JZ)I

    move-result v0

    const/4 v2, 0x0

    if-eqz p5, :cond_1

    invoke-static {p0}, Lher/mod/HerBadgePerks;->hasMusicAccentPerk(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v3, v1

    goto :goto_0

    :cond_1
    move v3, v2

    :goto_0
    const/high16 v4, 0x41000000    # 8.0f

    const/4 v5, -0x2

    const/4 v6, -0x1

    const-string v7, "her_np_v25"

    if-eqz p5, :cond_d

    invoke-static {p0}, Lher/mod/ModMusic;->currentTrack(Landroid/content/Context;)Lher/mod/ModMusic$TrackItem;

    move-result-object p2

    const-string p3, "music_preview_url"

    const-string p4, ""

    invoke-static {p0, p3, p4}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_3

    const-string p4, "http://"

    invoke-virtual {p3, p4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_2

    const-string p4, "https://"

    invoke-virtual {p3, p4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_3

    :cond_2
    move p4, v1

    goto :goto_1

    :cond_3
    move p4, v2

    :goto_1
    if-eqz p2, :cond_4

    iget-object p5, p2, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    if-eqz p5, :cond_4

    iget-object p5, p2, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-nez p5, :cond_4

    iget-object p5, p2, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    const-string v8, "synth:"

    invoke-virtual {p5, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p5

    if-nez p5, :cond_4

    goto :goto_2

    :cond_4
    move v1, v2

    :goto_2
    if-eqz p2, :cond_c

    iget-object p5, p2, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    if-eqz p5, :cond_c

    iget-object p5, p2, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_5

    goto/16 :goto_5

    :cond_5
    if-nez p4, :cond_6

    if-nez v1, :cond_6

    if-nez v3, :cond_6

    if-nez v0, :cond_6

    return-void

    :cond_6
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p5

    if-lez p5, :cond_b

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    if-eqz p5, :cond_7

    invoke-virtual {p5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    return-void

    :cond_7
    if-eqz p4, :cond_8

    if-eqz p5, :cond_8

    invoke-static {p5}, Lher/mod/HerProfileController;->isRemovableLegacyMusicCard(Landroid/view/View;)Z

    move-result p4

    if-eqz p4, :cond_8

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    invoke-static {p0, p2, p3, v0}, Lher/mod/HerProfileController;->buildSelfStreamGlassPill(Landroid/content/Context;Lher/mod/ModMusic$TrackItem;Ljava/lang/String;I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v7}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, v4

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    iput p0, p3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, p2, v2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    :cond_8
    if-eqz v1, :cond_a

    if-eqz p5, :cond_a

    invoke-static {p5}, Lher/mod/HerProfileController;->isRemovableLegacyMusicCard(Landroid/view/View;)Z

    move-result p3

    if-eqz p3, :cond_a

    if-nez v3, :cond_9

    if-eqz v0, :cond_a

    :cond_9
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    invoke-static {p0, p2, v0}, Lher/mod/HerProfileController;->buildSelfLocalGlassPill(Landroid/content/Context;Lher/mod/ModMusic$TrackItem;I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v7}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, v4

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    iput p0, p3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, p2, v2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    :cond_a
    :goto_3
    nop

    :cond_b
    :goto_4
    return-void

    :cond_c
    :goto_5
    return-void

    :cond_d
    if-eqz p4, :cond_11

    iget-object p5, p4, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    if-eqz p5, :cond_11

    iget-object p5, p4, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-nez p5, :cond_11

    iget p5, p4, Lher/mod/ModBadges$PeerMeta;->musicIcon:I

    const/16 v0, 0xf

    if-ne p5, v0, :cond_e

    goto :goto_6

    :cond_e
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p5

    if-lez p5, :cond_10

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    if-eqz p5, :cond_f

    invoke-virtual {p5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    :cond_f
    if-eqz p5, :cond_10

    invoke-static {p5}, Lher/mod/HerProfileController;->isRemovableLegacyMusicCard(Landroid/view/View;)Z

    move-result p5

    if-eqz p5, :cond_10

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    :cond_10
    invoke-static {p0, p2, p3, p4}, Lher/mod/HerProfileController;->buildNowPlayingGlassPill(Landroid/content/Context;JLher/mod/ModBadges$PeerMeta;)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v7}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, v4

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    iput p0, p3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, p2, v2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_11
    :goto_6
    return-void
.end method
