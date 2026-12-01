.class public final Lher/mod/ModCore;
.super Ljava/lang/Object;
.source "ModCore.java"


# static fields
.field private static final BYPASS_CALL_GUARD:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final ID_HER_PARTNER_ID:I = 0x7f610003

.field private static final ID_HER_PROFILE_BOX:I = 0x7f610002

.field private static final ID_HER_SETTINGS_BOX:I = 0x7f610001

.field private static final ID_HER_STREAK_PILL:I = 0x7f610004

.field private static final ID_TAG_BG_SIG:I = 0x7f610011

.field private static final ID_TAG_OUTLINE_SET:I = 0x7f610010

.field private static final LIST_TITLE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile needsUiRecreate:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lher/mod/ModCore;->BYPASS_CALL_GUARD:Ljava/lang/ThreadLocal;

    .line 42
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModCore;->LIST_TITLE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyBottomBarNow(Landroid/view/View;)V
    .locals 15

    .line 496
    if-nez p0, :cond_0

    return-void

    .line 497
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 498
    invoke-static {v0}, Lher/mod/ModPrefs;->getBarStyle(Landroid/content/Context;)I

    move-result v1

    .line 499
    invoke-static {v0}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v2

    .line 500
    invoke-static {v0}, Lher/mod/ModPrefs;->getThemeMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 501
    invoke-static {v0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v4

    .line 503
    nop

    .line 504
    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v5

    .line 505
    const/4 v6, 0x0

    if-eqz v5, :cond_1

    .line 506
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1e

    if-lt v7, v8, :cond_legacy_insets

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Insets;->bottom:I

    goto :goto_0

    :cond_legacy_insets
    invoke-virtual {v5}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 505
    :cond_1
    move v5, v6

    .line 509
    :goto_0
    const-string v7, "default"

    const/4 v8, 0x1

    const v9, 0x7f610010

    const v10, 0x7f610011

    if-ne v1, v8, :cond_a

    .line 510
    const/high16 v11, 0x40800000    # 4.0f

    :try_start_1
    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v11

    invoke-virtual {p0, v11}, Landroid/view/View;->setElevation(F)V

    .line 511
    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    .line 512
    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v13

    .line 513
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v14

    if-ne v14, v12, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v14

    if-ne v14, v12, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v14

    if-eqz v14, :cond_3

    .line 514
    :cond_2
    invoke-virtual {p0, v12, v13, v12, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 517
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 518
    instance-of v12, v6, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v12, :cond_5

    .line 519
    check-cast v6, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 520
    const/high16 v12, 0x41400000    # 12.0f

    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    .line 521
    const/high16 v13, 0x41200000    # 10.0f

    invoke-static {v0, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    add-int/2addr v5, v11

    invoke-static {v13, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 522
    iget v11, v6, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-ne v11, v12, :cond_4

    iget v11, v6, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-ne v11, v12, :cond_4

    iget v11, v6, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eq v11, v5, :cond_5

    .line 523
    :cond_4
    iput v12, v6, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 524
    iput v12, v6, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 525
    iput v5, v6, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 526
    invoke-virtual {p0, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 530
    :cond_5
    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 531
    iget v3, v4, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static {v3, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v2

    goto :goto_2

    .line 532
    :cond_6
    iget-boolean v3, v4, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v3, :cond_7

    const v3, -0xe0e3da

    goto :goto_1

    :cond_7
    const/4 v3, -0x1

    :goto_1
    invoke-static {v3, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v2

    .line 533
    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 534
    invoke-virtual {p0, v10}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/high16 v4, 0x41d00000    # 26.0f

    if-nez v3, :cond_8

    .line 535
    invoke-virtual {p0, v10, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 536
    invoke-static {v0, v2, v4}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 539
    :cond_8
    invoke-virtual {p0, v9}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_9

    .line 540
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v9, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 541
    invoke-static {v0, v4}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v0

    .line 542
    new-instance v1, Lher/mod/ModCore$1;

    invoke-direct {v1, v0}, Lher/mod/ModCore$1;-><init>(F)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 553
    invoke-virtual {p0, v8}, Landroid/view/View;->setClipToOutline(Z)V

    .line 555
    :cond_9
    goto/16 :goto_3

    .line 556
    :cond_a
    const/4 v0, 0x0

    invoke-virtual {p0, v9, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 557
    sget-object v1, Landroid/view/ViewOutlineProvider;->BACKGROUND:Landroid/view/ViewOutlineProvider;

    invoke-virtual {p0, v1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 558
    invoke-virtual {p0, v6}, Landroid/view/View;->setClipToOutline(Z)V

    .line 559
    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    .line 560
    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v8

    if-eq v8, v5, :cond_b

    .line 561
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v8

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v9

    invoke-virtual {p0, v8, v1, v9, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 563
    :cond_b
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 564
    instance-of v5, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_d

    .line 565
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 566
    iget v5, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-nez v5, :cond_c

    iget v5, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-nez v5, :cond_c

    iget v5, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eqz v5, :cond_d

    .line 567
    :cond_c
    iput v6, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 568
    iput v6, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 569
    iput v6, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 570
    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 573
    :cond_d
    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    .line 574
    iget v0, v4, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static {v0, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v0

    .line 575
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "0:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 576
    invoke-virtual {p0, v10}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    .line 577
    invoke-virtual {p0, v10, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 578
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 580
    :cond_e
    goto :goto_3

    .line 581
    :cond_f
    invoke-virtual {p0, v10, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    .line 584
    :catchall_0
    move-exception p0

    :goto_3
    nop

    .line 585
    return-void
.end method

.method private static applyMainBarCustomization(Landroid/view/View;)V
    .locals 4

    .line 470
    :try_start_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 471
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 472
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 473
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 474
    const-string v2, "yqc"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 475
    invoke-static {v1}, Lher/mod/ModCore;->styleBottomBar(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 472
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 478
    :catchall_0
    move-exception p0

    :cond_2
    nop

    .line 479
    return-void
.end method

.method public static attachProfileUI(Ljava/lang/Object;Landroid/view/View;)V
    .locals 11

    .line 300
    :try_start_0
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 301
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 304
    invoke-static {p0}, Lher/mod/ModCore;->extractProfileUserId(Ljava/lang/Object;)J

    move-result-wide v1

    .line 305
    invoke-static {v0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v3

    .line 306
    const-wide/16 v5, 0x0

    cmp-long p0, v1, v5

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-lez p0, :cond_2

    cmp-long v5, v3, v5

    if-lez v5, :cond_2

    cmp-long v3, v1, v3

    if-nez v3, :cond_2

    move v3, v8

    goto :goto_0

    :cond_2
    move v3, v7

    .line 308
    :goto_0
    move v10, v3

    if-gez p0, :cond_her_track_chat

    invoke-static {v0, v1, v2}, Lher/mod/HerBadgesV3;->setLastViewedChatId(Landroid/content/Context;J)V

    :cond_her_track_chat
    if-lez p0, :cond_3

    .line 309
    const v4, 0x7f0909a0

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 310
    if-eqz v4, :cond_3

    .line 311
    invoke-static {v4, v1, v2}, Lher/mod/ModFrames;->bindAvatarViewUid(Landroid/view/View;J)V

    .line 315
    :cond_3
    check-cast p1, Landroid/view/ViewGroup;

    invoke-static {p1}, Lher/mod/ModCore;->findAppBarLayout(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;

    move-result-object p1

    .line 316
    if-nez p1, :cond_4

    return-void

    .line 318
    :cond_4
    const v4, 0x7f610002

    invoke-virtual {p1, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 319
    if-eqz v5, :cond_5

    invoke-virtual {p1, v5}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 321
    :cond_5
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 322
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setId(I)V

    .line 323
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 324
    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v0, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 325
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v0, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v0, v9}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v5, v4, v6, v4, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 327
    const-string v4, "music_enabled"

    invoke-static {v0, v4, v8}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 328
    if-eqz v3, :cond_6

    .line 329
    new-instance v3, Lher/mod/ModCore$$ExternalSyntheticLambda6;

    invoke-direct {v3, v0}, Lher/mod/ModCore$$ExternalSyntheticLambda6;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v8, v3}, Lher/mod/ModMusic;->createMusicCard(Landroid/content/Context;ZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    .line 330
    :cond_6
    if-lez p0, :cond_7

    invoke-static {v0, v1, v2}, Lher/mod/ModCloud;->scheduleFetchPeer(Landroid/content/Context;J)V

    .line 331
    invoke-static {v0, v1, v2}, Lher/mod/ModBadges;->getPeerMeta(Landroid/content/Context;J)Lher/mod/ModBadges$PeerMeta;

    move-result-object v3

    .line 332
    if-eqz v3, :cond_7

    iget v4, v3, Lher/mod/ModBadges$PeerMeta;->musicIcon:I

    const/16 v6, 0xf

    if-eq v4, v6, :cond_7

    iget-object v4, v3, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    if-eqz v4, :cond_7

    iget-object v4, v3, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    move-object v4, v3

    .line 333
    invoke-static {v0, v3}, Lher/mod/ModMusic;->createPeerMusicCard(Landroid/content/Context;Lher/mod/ModBadges$PeerMeta;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-static {v0, v3, v1, v2, v4}, Lher/mod/ModMusicV2;->wirePeerCard(Landroid/content/Context;Landroid/view/View;JLher/mod/ModBadges$PeerMeta;)V

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 338
    :cond_7
    :goto_1
    if-nez v10, :cond_her_skip_grp_fetch

    if-eqz p0, :cond_her_skip_grp_fetch

    invoke-static {v0, v1, v2}, Lher/mod/ModCloud;->scheduleFetchPeer(Landroid/content/Context;J)V

    :cond_her_skip_grp_fetch
    invoke-static {v0, v5, v1, v2, v10}, Lher/mod/HerCoreV3;->attachProfileBadgesView(Landroid/content/Context;Landroid/widget/LinearLayout;JZ)V

    if-eqz p0, :cond_9

    .line 339
    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p0

    if-lez p0, :cond_8

    const/16 p0, 0x8

    invoke-static {v0, v8, p0}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v5, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 340
    :cond_8
    invoke-static {v0, v1, v2}, Lher/mod/ModCore;->createCopyIdChipRow(Landroid/content/Context;J)Landroid/widget/LinearLayout;

    move-result-object p0

    invoke-virtual {v5, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 343
    :cond_9
    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p0

    if-nez p0, :cond_a

    return-void

    .line 344
    :cond_a
    invoke-static {}, Lher/mod/ModCore;->createAppBarScrollLp()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 345
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_b

    move v7, v8

    .line 346
    :cond_b
    invoke-virtual {p1, v5, v7, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 347
    :catchall_0
    move-exception p0

    :goto_2
    nop

    .line 348
    return-void
.end method

.method public static attachSettingsUI(Landroid/view/View;)V
    .locals 7

    .line 269
    :try_start_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 270
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 271
    invoke-static {v0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v1

    .line 273
    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0}, Lher/mod/ModCore;->findAppBarLayout(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;

    move-result-object p0

    .line 274
    if-nez p0, :cond_1

    return-void

    .line 276
    :cond_1
    const v2, 0x7f610001

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 277
    if-eqz v3, :cond_2

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 279
    :cond_2
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 280
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setId(I)V

    .line 281
    const/4 v2, 0x1

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 282
    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v0, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 283
    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v0, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v3, v4, v5, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 285
    invoke-static {v0, v1}, Lher/mod/ModCore;->createModSettingsCard(Landroid/content/Context;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 287
    const-string v1, "music_enabled"

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 288
    const/16 v1, 0xa

    invoke-static {v0, v2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 289
    new-instance v1, Lher/mod/ModCore$$ExternalSyntheticLambda5;

    invoke-direct {v1, v0}, Lher/mod/ModCore$$ExternalSyntheticLambda5;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v2, v1}, Lher/mod/ModMusic;->createMusicCard(Landroid/content/Context;ZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 292
    :cond_3
    invoke-static {}, Lher/mod/ModCore;->createAppBarScrollLp()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 293
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x0

    .line 294
    :goto_0
    invoke-virtual {p0, v3, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 295
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 296
    return-void
.end method

.method public static bindProfileNameView(Ljava/lang/Object;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    .locals 8

    .line 240
    if-nez p1, :cond_0

    return-void

    .line 241
    :cond_0
    :try_start_0
    invoke-static {p0}, Lher/mod/ModCore;->extractProfileUserId(Ljava/lang/Object;)J

    move-result-wide v6

    .line 242
    const-wide/16 v0, 0x0

    cmp-long p0, v6, v0

    if-lez p0, :cond_1

    invoke-virtual {p1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v0

    cmp-long v0, v6, v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    move v4, v0

    .line 243
    invoke-virtual {p1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41880000    # 17.0f

    invoke-static {v1, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    move-object v1, p2

    move-wide v2, v6

    invoke-static/range {v0 .. v5}, Lher/mod/ModBadges;->decorateName(Landroid/content/Context;Ljava/lang/CharSequence;JZI)Ljava/lang/CharSequence;

    move-result-object v0

    .line 244
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 245
    if-eqz p0, :cond_2

    .line 246
    new-instance p0, Lher/mod/ModCore$$ExternalSyntheticLambda1;

    invoke-direct {p0, v6, v7}, Lher/mod/ModCore$$ExternalSyntheticLambda1;-><init>(J)V

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 254
    :cond_2
    goto :goto_1

    .line 252
    :catchall_0
    move-exception p0

    .line 253
    if-eqz p1, :cond_3

    :try_start_1
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 255
    :cond_3
    :goto_1
    return-void
.end method

.method public static bindSelfName(JLandroid/widget/TextView;Ljava/lang/CharSequence;)V
    .locals 6

    .line 192
    :try_start_0
    invoke-static {p0, p1}, Lher/mod/ModBadges;->setSelfUserId(J)V

    .line 193
    if-nez p2, :cond_0

    return-void

    .line 194
    :cond_0
    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 195
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v0, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v4, 0x1

    move-object v1, p3

    move-wide v2, p0

    invoke-static/range {v0 .. v5}, Lher/mod/ModBadges;->decorateName(Landroid/content/Context;Ljava/lang/CharSequence;JZI)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lher/mod/ModCloud;->init(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-static {v1, v0, p0, p1, v2}, Lher/mod/ModStudioExt;->appendVibeToName(Landroid/content/Context;Ljava/lang/CharSequence;JZ)Ljava/lang/CharSequence;

    move-result-object v0

    .line 196
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 197
    new-instance v0, Lher/mod/ModCore$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lher/mod/ModCore$$ExternalSyntheticLambda0;-><init>(J)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 204
    goto :goto_0

    .line 202
    :catchall_0
    move-exception p0

    .line 203
    if-eqz p2, :cond_1

    :try_start_1
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    .line 205
    :cond_1
    :goto_0
    return-void
.end method

.method public static bindSelfPhone(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 3

    .line 209
    if-nez p0, :cond_0

    return-void

    .line 210
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 211
    const-string v1, "hide_phone"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 212
    const-string v0, "\u2022 \u2022\u2022\u2022 \u2022\u2022\u2022 \u2022\u2022 \u2022\u2022"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 214
    :cond_1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 218
    :goto_0
    goto :goto_1

    .line 216
    :catchall_0
    move-exception v0

    .line 217
    if-eqz p0, :cond_2

    :try_start_1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 219
    :cond_2
    :goto_1
    return-void
.end method

.method public static bindSelfProfileHeader(JLandroid/widget/TextView;Ljava/lang/CharSequence;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 223
    invoke-static {p0, p1, p2, p3}, Lher/mod/ModCore;->bindSelfName(JLandroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 224
    invoke-static {p4, p5}, Lher/mod/ModCore;->bindSelfPhone(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 225
    return-void
.end method

.method public static cleanAppCache(Landroid/content/Context;)J
    .locals 6

    .line 1174
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 1175
    const-wide/16 v0, 0x0

    if-nez p0, :cond_0

    return-wide v0

    .line 1176
    :cond_0
    invoke-static {p0}, Lher/mod/ModCore;->measureCacheBytes(Landroid/content/Context;)J

    move-result-wide v2

    .line 1177
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    invoke-static {v4}, Lher/mod/ModCore;->clearCacheDir(Ljava/io/File;)V

    .line 1178
    invoke-virtual {p0}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v4

    .line 1179
    if-eqz v4, :cond_1

    invoke-static {v4}, Lher/mod/ModCore;->clearCacheDir(Ljava/io/File;)V

    .line 1180
    :cond_1
    invoke-static {p0}, Lher/mod/ModCore;->measureCacheBytes(Landroid/content/Context;)J

    move-result-wide v4

    .line 1181
    sub-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method private static clearCacheDir(Ljava/io/File;)V
    .locals 5

    .line 1196
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 1197
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 1198
    if-nez p0, :cond_1

    return-void

    .line 1199
    :cond_1
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    aget-object v2, p0, v1

    .line 1200
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "hermax_ambient"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    .line 1201
    :cond_2
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-static {v2}, Lher/mod/ModCore;->clearCacheDir(Ljava/io/File;)V

    .line 1202
    :cond_3
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 1199
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1204
    :cond_4
    return-void

    .line 1196
    :cond_5
    :goto_2
    return-void
.end method

.method public static confirmChatCall(Ljava/lang/Object;Landroid/view/View;)Ljava/lang/Boolean;
    .locals 4

    .line 646
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Lher/mod/ModCore;->BYPASS_CALL_GUARD:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 647
    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_0

    :cond_1
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object v1

    .line 648
    :goto_0
    const-string v2, "confirm_call"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_2

    .line 649
    return-object v0

    .line 651
    :cond_2
    invoke-static {v1}, Lher/mod/ModCore;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v1

    .line 652
    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object v1

    .line 653
    :goto_1
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_2

    .line 656
    :cond_4
    new-instance v2, Lher/mod/ModCore$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, p1}, Lher/mod/ModCore$$ExternalSyntheticLambda7;-><init>(Ljava/lang/Object;Landroid/view/View;)V

    invoke-static {v1, v2}, Lher/mod/ModCore;->showCallConfirmDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 665
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 654
    :cond_5
    :goto_2
    return-object v0

    .line 666
    :catchall_0
    move-exception p0

    .line 667
    return-object v0
.end method

.method public static consumeRecreateIfNeeded(Landroid/app/Activity;)V
    .locals 2

    .line 114
    sget-boolean v0, Lher/mod/ModCore;->needsUiRecreate:Z

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 115
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 116
    const-string v1, "MainActivity"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 117
    const/4 v0, 0x0

    sput-boolean v0, Lher/mod/ModCore;->needsUiRecreate:Z

    .line 118
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    .line 121
    :cond_0
    return-void
.end method

.method public static copyToClipboard(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 178
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 179
    if-eqz p0, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 180
    :cond_0
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 181
    if-eqz v0, :cond_2

    .line 182
    invoke-static {p1, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 183
    if-eqz p3, :cond_2

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 184
    const/4 p1, 0x0

    invoke-static {p0, p3, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 179
    :cond_1
    :goto_0
    return-void

    .line 187
    :catchall_0
    move-exception p0

    :cond_2
    :goto_1
    nop

    .line 188
    return-void
.end method

.method private static createAppBarScrollLp()Landroid/view/ViewGroup$LayoutParams;
    .locals 4

    .line 455
    :try_start_0
    const-string v0, "ks"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 456
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    .line 457
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 458
    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 459
    const-string v2, "a"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 460
    check-cast v1, Landroid/view/ViewGroup$LayoutParams;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    .line 461
    :catchall_0
    move-exception v0

    .line 462
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private static createCopyIdChipRow(Landroid/content/Context;J)Landroid/widget/LinearLayout;
    .locals 6

    .line 351
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v0

    .line 352
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 353
    const v2, 0x7f610003

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setId(I)V

    .line 354
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 355
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 356
    iget v2, v0, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    invoke-static {p0}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v3

    invoke-static {v2, v3}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v2

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 357
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p0, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 358
    invoke-static {v1}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 360
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 361
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ID: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "  \u2022  \u041d\u0430\u0436\u043c\u0438\u0442\u0435, \u0447\u0442\u043e\u0431\u044b \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 362
    iget v0, v0, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 363
    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 364
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/16 v3, 0x1f4

    invoke-static {p0, v0, v3}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 365
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 367
    new-instance v0, Lher/mod/ModCore$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1, p2}, Lher/mod/ModCore$$ExternalSyntheticLambda8;-><init>(Landroid/content/Context;J)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 369
    return-object v1
.end method

.method private static createModSettingsCard(Landroid/content/Context;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;
    .locals 9

    .line 384
    invoke-static {p0}, Lher/mod/ModPrefs;->getCardRadiusDp(Landroid/content/Context;)I

    move-result v0

    .line 385
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 386
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 387
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 388
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 389
    iget v3, p1, Lher/mod/ModPrefs$Palette;->accentSoft:I

    invoke-static {p0}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v4

    invoke-static {v3, v4}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v3

    int-to-float v0, v0

    invoke-static {p0, v3, v0}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 390
    const/high16 v0, 0x41700000    # 15.0f

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v1, v3, v4, v5, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 391
    invoke-static {v1}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 393
    new-instance v0, Lher/mod/DuotoneUI$GearSpinnerView;

    iget v3, p1, Lher/mod/ModPrefs$Palette;->accent:I

    iget v4, p1, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-direct {v0, p0, v3, v4}, Lher/mod/DuotoneUI$GearSpinnerView;-><init>(Landroid/content/Context;II)V

    .line 394
    const/high16 v3, 0x42380000    # 46.0f

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 395
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4}, Lher/mod/DuotoneUI$GearSpinnerView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 396
    const/high16 v3, 0x43340000    # 180.0f

    invoke-virtual {v0, v3}, Lher/mod/DuotoneUI$GearSpinnerView;->spinSpring(F)V

    .line 397
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 398
    const/16 v3, 0xc

    const/4 v4, 0x1

    invoke-static {p0, v3, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 400
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 401
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 402
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 404
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 405
    const-string v5, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 HerMax"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 406
    iget v5, p1, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 407
    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 408
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v6, 0x2bc

    invoke-static {p0, v5, v6}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 409
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 411
    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v5

    .line 412
    const-wide/16 v7, 0x0

    cmp-long v2, v5, v7

    if-lez v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ID "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " \u2022 "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, ""

    .line 413
    :goto_0
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 414
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "\u0422\u0435\u043c\u044b, \u0437\u043d\u0430\u0447\u043a\u0438, \u043c\u0443\u0437\u044b\u043a\u0430 \u0438 VPN"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 415
    iget v2, p1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 416
    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 417
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/16 v6, 0x190

    invoke-static {p0, v2, v6}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 418
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 420
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 421
    const/16 v2, 0x8

    invoke-static {p0, v2, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 423
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 424
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 425
    const v3, 0x800005

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 426
    iget v3, p1, Lher/mod/ModPrefs$Palette;->accent:I

    const/16 v5, 0x16

    const/4 v6, 0x6

    const/high16 v7, 0x40400000    # 3.0f

    invoke-static {p0, v3, v5, v6, v7}, Lher/mod/DuotoneUI;->makeCubeBlock(Landroid/content/Context;IIIF)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 427
    const/4 v3, 0x4

    invoke-static {p0, v4, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 428
    iget p1, p1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    const/16 v3, 0xe

    invoke-static {p0, p1, v3, v6, v7}, Lher/mod/DuotoneUI;->makeCubeBlock(Landroid/content/Context;IIIF)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 429
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 431
    new-instance p1, Lher/mod/ModCore$$ExternalSyntheticLambda12;

    invoke-direct {p1, v0, p0}, Lher/mod/ModCore$$ExternalSyntheticLambda12;-><init>(Lher/mod/DuotoneUI$GearSpinnerView;Landroid/content/Context;)V

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 435
    return-object v1
.end method

.method public static decorateGroupSender(Ljava/lang/Object;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 6

    .line 1070
    if-eqz p1, :cond_4

    :try_start_0
    instance-of v0, p0, Ljava/lang/Long;

    if-nez v0, :cond_0

    goto :goto_1

    .line 1071
    :cond_0
    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 1072
    const-wide/16 v0, 0x0

    cmp-long p0, v2, v0

    if-gtz p0, :cond_1

    return-object p1

    .line 1073
    :cond_1
    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    .line 1074
    if-nez v0, :cond_2

    return-object p1

    .line 1075
    :cond_2
    invoke-static {v0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v4

    cmp-long p0, v2, v4

    if-nez p0, :cond_3

    const/4 p0, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    :goto_0
    move v4, p0

    .line 1076
    const/high16 p0, 0x41500000    # 13.0f

    invoke-static {v0, p0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lher/mod/ModBadges;->decorateName(Landroid/content/Context;Ljava/lang/CharSequence;JZI)Ljava/lang/CharSequence;

    move-result-object p0

    if-nez v4, :cond_her_prof_vibe

    invoke-static {v0, v2, v3}, Lher/mod/ModCloud;->scheduleFetchPeer(Landroid/content/Context;J)V

    :cond_her_prof_vibe
    move-object v1, p0

    invoke-static/range {v0 .. v4}, Lher/mod/ModStudioExt;->appendVibeToName(Landroid/content/Context;Ljava/lang/CharSequence;JZ)Ljava/lang/CharSequence;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1077
    :catchall_0
    move-exception p0

    .line 1078
    return-object p1

    .line 1070
    :cond_4
    :goto_1
    return-object p1
.end method

.method public static decorateHeaderTitle(Ljava/lang/Object;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 13

    .line 802
    const-string v0, "v"

    const-string v2, "a"

    if-eqz p0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 803
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "m2"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 804
    if-nez v3, :cond_1

    return-object p1

    .line 805
    :cond_1
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v6, "B1"

    invoke-virtual {v4, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 806
    if-nez v3, :cond_2

    return-object p1

    .line 807
    :cond_2
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 808
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v6, "getValue"

    new-array v7, v5, [Ljava/lang/Class;

    invoke-virtual {v4, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v6, v5, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 809
    if-nez v3, :cond_3

    return-object p1

    .line 811
    :cond_3
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v8

    .line 812
    invoke-static {v3}, Lher/mod/ModCore;->isHumanDialog(Ljava/lang/Object;)Z

    move-result v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 814
    nop

    .line 815
    const-wide/16 v6, 0x0

    if-eqz v10, :cond_5_grp

    goto :goto_0_dm

    :cond_5_grp
    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    invoke-static {v0, v3}, Lher/mod/HerCoreV3;->resolveHeaderGroupServerId(Landroid/content/Context;Ljava/lang/Object;)J

    move-result-wide v3

    goto :goto_1

    :goto_0_dm
    .line 817
    :try_start_1
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    new-array v4, v5, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v5, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 818
    if-eqz v2, :cond_4

    .line 819
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v0, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 818
    :cond_4
    move-wide v2, v6

    .line 821
    :goto_0
    move-wide v3, v2

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 824
    :cond_5
    move-wide v3, v6

    :goto_1
    :try_start_2
    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    .line 826
    invoke-static {p0, v8, v9, v10}, Lher/mod/ModCore;->updateChatStreakPill(Ljava/lang/Object;JZ)V

    .line 828
    nop

    .line 829
    cmp-long v1, v3, v6

    if-eqz v1, :cond_7

    .line 830
    if-eqz v10, :cond_6

    invoke-static {v0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v1

    cmp-long v1, v3, v1

    if-nez v1, :cond_6

    const/4 v1, 0x1

    move v5, v1

    :cond_6
    const/4 v6, 0x0

    move-object v1, v0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Lher/mod/ModBadges;->decorateName(Landroid/content/Context;Ljava/lang/CharSequence;JZI)Ljava/lang/CharSequence;

    move-result-object v1

    if-nez v5, :cond_her_hdr_vibe

    invoke-static {v0, v3, v4}, Lher/mod/ModCloud;->scheduleFetchPeer(Landroid/content/Context;J)V

    :cond_her_hdr_vibe
    if-eqz v10, :cond_her_hdr_novibe

    move-wide v2, v3

    move v4, v5

    invoke-static/range {v0 .. v4}, Lher/mod/ModStudioExt;->appendVibeToName(Landroid/content/Context;Ljava/lang/CharSequence;JZ)Ljava/lang/CharSequence;

    move-result-object v1

    :cond_her_hdr_novibe
    move-object v7, v1

    goto :goto_2

    .line 832
    :cond_7
    move-object v7, p1

    :goto_2
    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v6, v0

    invoke-static/range {v6 .. v12}, Lher/mod/ModStreaks;->decorateTitle(Landroid/content/Context;Ljava/lang/CharSequence;JZIZ)Ljava/lang/CharSequence;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object v0

    .line 833
    :catchall_1
    move-exception v0

    .line 834
    return-object p1

    .line 802
    :cond_8
    :goto_3
    return-object p1
.end method

.method public static decorateListTitle(Landroid/view/View;Ljava/lang/Object;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 22

    .line 1084
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, ":"

    if-eqz v1, :cond_12

    if-nez p2, :cond_0

    goto/16 :goto_b

    .line 1085
    :cond_0
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "a"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v6

    .line 1086
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "u"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v3

    .line 1087
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v8, "r"

    invoke-virtual {v5, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 1088
    instance-of v8, v5, Ljava/lang/Long;

    const-wide/16 v9, 0x0

    if-eqz v8, :cond_1

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    goto :goto_0

    :cond_1
    move-wide v11, v9

    .line 1089
    :goto_0
    const-wide/16 v13, 0x1b00

    and-long/2addr v3, v13

    cmp-long v3, v3, v9

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_2

    move v3, v4

    goto :goto_1

    :cond_2
    move v3, v5

    .line 1090
    :goto_1
    if-eqz v0, :cond_3

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    goto :goto_2

    :cond_3
    sget-object v8, Lher/mod/Boot;->app:Landroid/app/Application;

    .line 1091
    :goto_2
    invoke-static {v8}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v19

    .line 1092
    if-nez v3, :cond_5

    cmp-long v3, v11, v9

    if-lez v3, :cond_5

    cmp-long v3, v19, v9

    if-lez v3, :cond_4

    cmp-long v3, v11, v19

    if-eqz v3, :cond_5

    :cond_4
    move/from16 v21, v4

    goto :goto_3

    :cond_5
    move/from16 v21, v5

    .line 1095
    :goto_3
    if-eqz v21, :cond_6

    move-wide v13, v11

    goto :goto_4

    :cond_6
    const-wide/16 v13, -0x1

    :goto_4
    invoke-static {v0, v13, v14}, Lher/mod/ModFrames;->setListAvatarOverride(Landroid/view/View;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1097
    cmp-long v3, v11, v9

    if-lez v3, :cond_8

    .line 1099
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v9, "f"

    invoke-virtual {v0, v9}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Ljava/lang/CharSequence;

    .line 1100
    if-eqz v18, :cond_7

    .line 1101
    const-wide/16 v16, 0x0

    move-object v13, v8

    move-wide v14, v11

    invoke-static/range {v13 .. v18}, Lher/mod/ModBadges;->detectAndStripPeerTag(Landroid/content/Context;JJLjava/lang/CharSequence;)Ljava/lang/CharSequence;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_5

    .line 1103
    :catchall_0
    move-exception v0

    :cond_7
    :goto_5
    nop

    .line 1106
    :cond_8
    if-eqz v21, :cond_9

    :try_start_2
    invoke-static {v8, v6, v7, v4}, Lher/mod/ModStreaks;->getRawStreakDays(Landroid/content/Context;JZ)I

    move-result v0

    goto :goto_6

    :cond_9
    move v0, v5

    .line 1107
    :goto_6
    if-eqz v21, :cond_b

    if-lez v3, :cond_b

    .line 1108
    cmp-long v1, v11, v19

    if-nez v1, :cond_a

    move v1, v4

    goto :goto_7

    :cond_a
    move v1, v5

    :goto_7
    invoke-static {v8, v11, v12, v1}, Lher/mod/ModBadges;->getBadgesForUser(Landroid/content/Context;JZ)I

    move-result v1

    goto :goto_8

    .line 1109
    :cond_b
    move v1, v5

    .line 1110
    :goto_8
    if-nez v1, :cond_c

    if-nez v21, :cond_c

    move-object v0, v8

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-static {v0, v1, v2}, Lher/mod/HerCoreV3;->decorateNonDmListTitle(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0

    .line 1112
    :cond_c
    invoke-static {}, Lher/mod/ModPrefs;->getConfigVersion()I

    move-result v9

    .line 1113
    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 1114
    sget-object v0, Lher/mod/ModCore;->LIST_TITLE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v13}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 1115
    if-eqz v0, :cond_d

    return-object v0

    .line 1117
    :cond_d
    sget-object v0, Lher/mod/ModCore;->LIST_TITLE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v0

    const/16 v2, 0xf0

    if-le v0, v2, :cond_e

    sget-object v0, Lher/mod/ModCore;->LIST_TITLE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 1119
    :cond_e
    nop

    .line 1120
    if-eqz v21, :cond_10

    if-lez v3, :cond_10

    if-nez v1, :cond_her_dm_badge

    cmp-long v0, v11, v19

    if-nez v0, :cond_her_dm_s0

    move v0, v4

    goto :goto_her_dm_s

    :cond_her_dm_s0
    move v0, v5

    :goto_her_dm_s
    invoke-static {v8, v11, v12, v0}, Lher/mod/HerBadgesV3;->hasAnyBadges(Landroid/content/Context;JZ)Z

    move-result v0

    if-eqz v0, :cond_10

    :cond_her_dm_badge
    .line 1121
    cmp-long v0, v11, v19

    if-nez v0, :cond_f

    goto :goto_9

    :cond_f
    move v4, v5

    :goto_9
    const/4 v5, 0x0

    move-object v0, v8

    move-object/from16 v1, p2

    move-wide v2, v11

    invoke-static/range {v0 .. v5}, Lher/mod/ModBadges;->decorateName(Landroid/content/Context;Ljava/lang/CharSequence;JZI)Ljava/lang/CharSequence;

    move-result-object v0

    move-object v5, v0

    goto :goto_a

    .line 1123
    :cond_10
    move-object/from16 v5, p2

    :goto_a
    if-eqz v21, :cond_11

    .line 1124
    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v0, 0x1

    move-object v4, v8

    move v8, v0

    invoke-static/range {v4 .. v10}, Lher/mod/ModStreaks;->decorateTitle(Landroid/content/Context;Ljava/lang/CharSequence;JZIZ)Ljava/lang/CharSequence;

    move-result-object v5

    .line 1126
    :cond_11
    sget-object v0, Lher/mod/ModCore;->LIST_TITLE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v13, v5}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1127
    return-object v5

    .line 1128
    :catchall_1
    move-exception v0

    .line 1129
    return-object p2

    .line 1084
    :cond_12
    :goto_b
    return-object p2
.end method

.method public static decorateProfileTitle(Ljava/lang/Object;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 6

    .line 229
    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    .line 230
    :cond_0
    :try_start_0
    invoke-static {p0}, Lher/mod/ModCore;->extractProfileUserId(Ljava/lang/Object;)J

    move-result-wide v2

    .line 231
    const-wide/16 v0, 0x0

    cmp-long p0, v2, v0

    if-lez p0, :cond_1

    sget-object p0, Lher/mod/Boot;->app:Landroid/app/Application;

    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v0

    cmp-long p0, v2, v0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    move v4, p0

    .line 232
    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    const/4 v5, 0x0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lher/mod/ModBadges;->decorateName(Landroid/content/Context;Ljava/lang/CharSequence;JZI)Ljava/lang/CharSequence;

    move-result-object p0

    if-nez v4, :cond_her_prof_vibe

    invoke-static {v0, v2, v3}, Lher/mod/ModCloud;->scheduleFetchPeer(Landroid/content/Context;J)V

    :cond_her_prof_vibe
    move-object v1, p0

    invoke-static/range {v0 .. v4}, Lher/mod/ModStudioExt;->appendVibeToName(Landroid/content/Context;Ljava/lang/CharSequence;JZ)Ljava/lang/CharSequence;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 233
    :catchall_0
    move-exception p0

    .line 234
    return-object p1

    .line 229
    :cond_2
    :goto_1
    return-object p1
.end method

.method private static dirSize(Ljava/io/File;)J
    .locals 6

    .line 1185
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 1186
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0

    .line 1187
    :cond_1
    nop

    .line 1188
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 1189
    if-eqz p0, :cond_2

    .line 1190
    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, p0, v3

    invoke-static {v4}, Lher/mod/ModCore;->dirSize(Ljava/io/File;)J

    move-result-wide v4

    add-long/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1192
    :cond_2
    return-wide v0

    .line 1185
    :cond_3
    :goto_1
    return-wide v0
.end method

.method private static extractProfileUserId(Ljava/lang/Object;)J
    .locals 2

    invoke-static {p0}, Lher/mod/HerCoreV3;->extractProfileEntityId(Ljava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method private static findActivity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 1

    .line 156
    nop

    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    .line 157
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 158
    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    .line 160
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findAppBarLayout(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;
    .locals 5

    .line 439
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 440
    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 441
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 442
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    .line 443
    const-string v4, "ns"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1

    .line 444
    check-cast v2, Landroid/view/ViewGroup;

    return-object v2

    .line 446
    :cond_1
    instance-of v3, v2, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_2

    if-nez v1, :cond_2

    move-object v3, v2

    check-cast v3, Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-lez v3, :cond_2

    .line 447
    check-cast v2, Landroid/view/ViewGroup;

    return-object v2

    .line 440
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 450
    :cond_3
    return-object v0
.end method

.method public static getBubbleAlpha(I)I
    .locals 0

    .line 1227
    invoke-static {p0}, Lher/mod/ModTheme;->getBubbleAlpha(I)I

    move-result p0

    return p0
.end method

.method public static getBubbleMainRadiusPx(F)F
    .locals 0

    .line 1219
    invoke-static {p0}, Lher/mod/ModTheme;->getBubbleMainRadiusPx(F)F

    move-result p0

    return p0
.end method

.method public static getBubbleSmallRadiusPx(F)F
    .locals 0

    .line 1223
    invoke-static {p0}, Lher/mod/ModTheme;->getBubbleSmallRadiusPx(F)F

    move-result p0

    return p0
.end method

.method private static hideCallButtonsInTree(Landroid/view/View;)V
    .locals 2

    .line 601
    if-nez p0, :cond_0

    return-void

    .line 602
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    .line 603
    if-eqz v0, :cond_2

    .line 604
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 605
    const-string v1, "\u0437\u0432\u043e\u043d"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 606
    const-string v1, "\u0430\u0443\u0434\u0438\u043e"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 607
    const-string v1, "\u0432\u0438\u0434\u0435\u043e"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 608
    const-string v1, "call"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 609
    const-string v1, "video"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 610
    :cond_1
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 611
    return-void

    .line 614
    :cond_2
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 615
    check-cast p0, Landroid/view/ViewGroup;

    .line 616
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 617
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lher/mod/ModCore;->hideCallButtonsInTree(Landroid/view/View;)V

    .line 616
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 620
    :cond_3
    return-void
.end method

.method public static interceptProfileCall(Ljava/lang/Object;Z)Z
    .locals 3

    .line 673
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Lher/mod/ModCore;->BYPASS_CALL_GUARD:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    .line 674
    :cond_0
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object v1

    .line 675
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "confirm_call"

    invoke-static {v1, v2, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 678
    :cond_1
    new-instance v2, Lher/mod/ModCore$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1}, Lher/mod/ModCore$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Object;Z)V

    invoke-static {v1, v2}, Lher/mod/ModCore;->showCallConfirmDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 687
    const/4 p0, 0x1

    return p0

    .line 676
    :cond_2
    :goto_0
    return v0

    .line 688
    :catchall_0
    move-exception p0

    .line 689
    return v0
.end method

.method public static invalidateTitleCache()V
    .locals 1

    .line 47
    sget-object v0, Lher/mod/ModCore;->LIST_TITLE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 48
    return-void
.end method

.method public static isBypassVpn()Z
    .locals 1

    .line 129
    :try_start_0
    invoke-static {}, Lher/mod/ModPrefs;->isBypassVpnFast()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 130
    :catchall_0
    move-exception v0

    .line 131
    const/4 v0, 0x1

    return v0
.end method

.method private static isContactProfile(Ljava/lang/Object;)Z
    .locals 5

    .line 373
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 375
    :cond_0
    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "w1"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 376
    if-nez p0, :cond_1

    return v1

    .line 377
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "d"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 378
    if-eqz p0, :cond_2

    const-string v0, "CONTACT"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 379
    :catchall_0
    move-exception p0

    :cond_2
    nop

    .line 380
    return v1
.end method

.method private static isHumanDialog(Ljava/lang/Object;)Z
    .locals 8

    .line 764
    const-string v0, "v"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    .line 766
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "h0"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 767
    if-nez v2, :cond_1

    return v1

    .line 768
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "f0"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_2

    return v1

    .line 769
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "a0"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_3

    return v1

    .line 770
    :cond_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "b0"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_4

    return v1

    .line 771
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "B0"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_5

    return v1

    .line 772
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "y0"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_6

    return v1

    .line 773
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 774
    if-nez p0, :cond_7

    return v1

    .line 775
    :cond_7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "F"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_8

    return v1

    .line 776
    :cond_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "G"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_9

    return v1

    .line 777
    :cond_9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 778
    sget-object p0, Lher/mod/Boot;->app:Landroid/app/Application;

    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 779
    const-wide/16 v6, 0x0

    cmp-long p0, v2, v6

    if-lez p0, :cond_b

    cmp-long p0, v4, v6

    if-lez p0, :cond_a

    cmp-long p0, v2, v4

    if-eqz p0, :cond_b

    :cond_a
    const/4 v1, 0x1

    :cond_b
    return v1

    .line 780
    :catchall_0
    move-exception p0

    .line 781
    return v1
.end method

.method static synthetic lambda$attachProfileUI$3(Landroid/content/Context;)V
    .locals 0

    .line 329
    invoke-static {p0}, Lher/mod/ModCore;->openSettings(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$attachSettingsUI$2(Landroid/content/Context;)V
    .locals 0

    .line 289
    invoke-static {p0}, Lher/mod/ModCore;->openSettings(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$bindProfileNameView$1(JLandroid/view/View;)Z
    .locals 3

    .line 247
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ID \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044f: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MAX ID"

    invoke-static {p2, p1, v0, p0}, Lher/mod/ModCore;->copyToClipboard(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$bindSelfName$0(JLandroid/view/View;)Z
    .locals 3

    .line 198
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0412\u0430\u0448 ID \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MAX ID"

    invoke-static {p2, p1, v0, p0}, Lher/mod/ModCore;->copyToClipboard(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$confirmChatCall$7(Ljava/lang/Object;Landroid/view/View;)V
    .locals 3

    .line 658
    :try_start_0
    sget-object v0, Lher/mod/ModCore;->BYPASS_CALL_GUARD:Ljava/lang/ThreadLocal;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 659
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "b"

    const-class v2, Ljava/lang/Object;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 660
    :catchall_0
    move-exception p0

    .line 662
    :goto_0
    sget-object p0, Lher/mod/ModCore;->BYPASS_CALL_GUARD:Ljava/lang/ThreadLocal;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 663
    nop

    .line 664
    return-void
.end method

.method static synthetic lambda$createCopyIdChipRow$4(Landroid/content/Context;JLandroid/view/View;)V
    .locals 2

    .line 367
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ID \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MAX ID"

    invoke-static {p0, p2, p3, p1}, Lher/mod/ModCore;->copyToClipboard(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$createModSettingsCard$5(Lher/mod/DuotoneUI$GearSpinnerView;Landroid/content/Context;Landroid/view/View;)V
    .locals 0

    .line 432
    const/high16 p2, 0x43700000    # 240.0f

    invoke-virtual {p0, p2}, Lher/mod/DuotoneUI$GearSpinnerView;->spinSpring(F)V

    .line 433
    invoke-static {p1}, Lher/mod/ModCore;->openSettings(Landroid/content/Context;)V

    .line 434
    return-void
.end method

.method static synthetic lambda$interceptProfileCall$8(Ljava/lang/Object;Z)V
    .locals 3

    .line 680
    :try_start_0
    sget-object v0, Lher/mod/ModCore;->BYPASS_CALL_GUARD:Ljava/lang/ThreadLocal;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 681
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "m1"

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 682
    :catchall_0
    move-exception p0

    .line 684
    :goto_0
    sget-object p0, Lher/mod/ModCore;->BYPASS_CALL_GUARD:Ljava/lang/ThreadLocal;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 685
    nop

    .line 686
    return-void
.end method

.method static synthetic lambda$showCallConfirmDialog$10(Landroid/app/AlertDialog;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 755
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    .line 756
    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 757
    :cond_0
    return-void
.end method

.method static synthetic lambda$showCallConfirmDialog$9(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 742
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$showStreakInfoDialog$13(Landroid/app/Activity;JLjava/lang/Object;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 2

    .line 1026
    const/4 p5, 0x1

    invoke-static {p0, p1, p2, p5}, Lher/mod/ModStreaks;->forceDeveloperStart(Landroid/content/Context;JZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1027
    const-string v0, "\u0421\u0435\u0440\u0438\u044f \u0437\u0430\u043f\u0443\u0449\u0435\u043d\u0430!"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 1028
    invoke-static {p3, p1, p2, p5}, Lher/mod/ModCore;->updateChatStreakPill(Ljava/lang/Object;JZ)V

    .line 1030
    :cond_0
    invoke-virtual {p4}, Landroid/app/AlertDialog;->dismiss()V

    .line 1031
    return-void
.end method

.method static synthetic lambda$showStreakInfoDialog$14(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1043
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$styleBottomBar$6(Landroid/view/View;)V
    .locals 0

    .line 487
    invoke-static {p0}, Lher/mod/ModCore;->applyBottomBarNow(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$updateChatStreakPill$11(Ljava/lang/Object;Landroid/view/ViewGroup;JLandroid/view/View;)V
    .locals 0

    .line 915
    invoke-static {p0, p1, p2, p3}, Lher/mod/ModCore;->showStreakInfoDialog(Ljava/lang/Object;Landroid/view/ViewGroup;J)V

    return-void
.end method

.method static synthetic lambda$updateChatStreakPill$12(Landroid/view/View;Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 3

    .line 918
    invoke-virtual {p0}, Landroid/view/View;->getBottom()I

    move-result p0

    .line 919
    if-gtz p0, :cond_0

    const/high16 p0, 0x42c00000    # 96.0f

    invoke-static {p1, p0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p0

    .line 920
    :cond_0
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 921
    instance-of v1, v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    if-eqz v1, :cond_1

    .line 922
    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    goto :goto_0

    .line 923
    :cond_1
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 924
    :goto_0
    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-ne v1, v2, :cond_3

    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-eq v1, v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v1, 0x1

    .line 926
    :goto_2
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 927
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 928
    const v2, 0x800035

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 929
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p1, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr p0, v2

    .line 930
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p1, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 931
    if-nez v1, :cond_4

    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-ne v1, p0, :cond_4

    invoke-virtual {v0}, Landroid/widget/FrameLayout$LayoutParams;->getMarginEnd()I

    move-result v1

    if-eq v1, p1, :cond_5

    .line 932
    :cond_4
    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 933
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 934
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 936
    :cond_5
    return-void
.end method

.method public static markNeedsRecreate()V
    .locals 1

    .line 110
    const/4 v0, 0x1

    sput-boolean v0, Lher/mod/ModCore;->needsUiRecreate:Z

    .line 111
    return-void
.end method

.method public static measureCacheBytes(Landroid/content/Context;)J
    .locals 4

    .line 1165
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 1166
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 1167
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lher/mod/ModCore;->dirSize(Ljava/io/File;)J

    move-result-wide v0

    .line 1168
    invoke-virtual {p0}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object p0

    .line 1169
    if-eqz p0, :cond_1

    invoke-static {p0}, Lher/mod/ModCore;->dirSize(Ljava/io/File;)J

    move-result-wide v2

    add-long/2addr v0, v2

    .line 1170
    :cond_1
    return-wide v0
.end method

.method public static observeChatFromMapper(Ljava/lang/Object;J)V
    .locals 16

    .line 1135
    move-object/from16 v1, p0

    if-eqz v1, :cond_6

    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 1136
    :cond_0
    :try_start_0
    invoke-static/range {p1 .. p2}, Lher/mod/ModBadges;->setSelfUserId(J)V

    .line 1138
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v4, "a"

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v4

    .line 1139
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v6, "c"

    invoke-virtual {v0, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1140
    if-nez v0, :cond_1

    return-void

    .line 1141
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "b"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 1142
    if-nez v6, :cond_2

    return-void

    .line 1143
    :cond_2
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v8, "v"

    const/4 v9, 0x0

    new-array v10, v9, [Ljava/lang/Class;

    invoke-virtual {v7, v8, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v8, v9, [Ljava/lang/Object;

    invoke-virtual {v7, v6, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    .line 1144
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v10, "x"

    new-array v11, v9, [Ljava/lang/Class;

    invoke-virtual {v8, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    new-array v9, v9, [Ljava/lang/Object;

    invoke-virtual {v8, v1, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1147
    cmp-long v2, v6, v2

    if-lez v2, :cond_4

    cmp-long v2, v6, p1

    if-eqz v2, :cond_4

    .line 1149
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "e"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1150
    if-eqz v0, :cond_3

    .line 1151
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "g"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Ljava/lang/CharSequence;

    .line 1152
    if-eqz v15, :cond_3

    .line 1153
    sget-object v10, Lher/mod/Boot;->app:Landroid/app/Application;

    move-wide v11, v6

    move-wide v13, v8

    invoke-static/range {v10 .. v15}, Lher/mod/ModBadges;->detectAndStripPeerTag(Landroid/content/Context;JJLjava/lang/CharSequence;)Ljava/lang/CharSequence;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1156
    :catchall_0
    move-exception v0

    :cond_3
    :goto_0
    nop

    .line 1159
    :cond_4
    :try_start_2
    invoke-static/range {p0 .. p0}, Lher/mod/ModCore;->isHumanDialog(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    return-void

    .line 1160
    :cond_5
    const/4 v3, 0x1

    move-wide v1, v4

    move-wide/from16 v4, p1

    invoke-static/range {v1 .. v9}, Lher/mod/ModStreaks;->observeChat(JZJJJ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    .line 1161
    :catchall_1
    move-exception v0

    :goto_1
    nop

    .line 1162
    return-void

    .line 1135
    :cond_6
    :goto_2
    return-void
.end method

.method public static onChatMessageSent(Ljava/lang/Object;)V
    .locals 5

    .line 787
    const-string v0, "a"

    if-nez p0, :cond_0

    return-void

    .line 788
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "B1"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 789
    if-nez p0, :cond_1

    return-void

    .line 790
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 791
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getValue"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 792
    if-nez p0, :cond_2

    return-void

    .line 794
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v0

    .line 795
    invoke-static {p0}, Lher/mod/ModCore;->isHumanDialog(Ljava/lang/Object;)Z

    move-result p0

    .line 796
    invoke-static {v0, v1, p0}, Lher/mod/ModStreaks;->recordOutgoing(JZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 797
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 798
    return-void
.end method

.method public static onLoginSuccess()V
    .locals 1

    .line 124
    invoke-static {}, Lher/mod/Banner;->onLoginSuccess()V

    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    invoke-static {v0}, Lher/mod/ModCloud;->init(Landroid/content/Context;)V

    .line 125
    return-void
.end method

.method public static onMainScreenCreated(Landroid/view/View;)V
    .locals 1

    .line 145
    if-nez p0, :cond_0

    return-void

    .line 146
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/ModCore;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 147
    if-nez v0, :cond_1

    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object v0

    .line 148
    :cond_1
    if-eqz v0, :cond_2

    .line 149
    invoke-static {v0}, Lher/mod/Banner;->maybeShow(Landroid/app/Activity;)V

    .line 151
    :cond_2
    invoke-static {p0}, Lher/mod/ModCore;->applyMainBarCustomization(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/ModCloud;->init(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 152
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 153
    return-void
.end method

.method public static onOfflineToggled(Landroid/content/Context;Z)V
    .locals 1

    .line 624
    if-nez p0, :cond_0

    return-void

    .line 625
    :cond_0
    if-eqz p1, :cond_1

    .line 626
    :try_start_0
    const-string p1, "\u041e\u0444\u0444\u043b\u0430\u0439\u043d \u0432\u043a\u043b\u044e\u0447\u0451\u043d: \u0441\u0442\u0430\u0442\u0443\u0441 \u0441\u043a\u0440\u044b\u0442 \u0434\u043b\u044f \u0432\u0441\u0435\u0445 \u043f\u0430\u043a\u0435\u0442\u043e\u0432"

    goto :goto_0

    .line 627
    :cond_1
    const-string p1, "\u041e\u0444\u0444\u043b\u0430\u0439\u043d \u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d"

    .line 628
    :goto_0
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 629
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 630
    return-void
.end method

.method public static openSettings(Landroid/content/Context;)V
    .locals 2

    .line 165
    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object p0

    .line 166
    :goto_0
    if-nez p0, :cond_1

    sget-object p0, Lher/mod/Boot;->app:Landroid/app/Application;

    .line 167
    :cond_1
    if-nez p0, :cond_2

    return-void

    .line 168
    :cond_2
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lher/mod/SettingsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 169
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_3

    .line 170
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 172
    :cond_3
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 173
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 174
    return-void
.end method

.method public static resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;
    .locals 0

    .line 1207
    invoke-static {p0, p1, p2}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method public static scalePackedDimen(J)J
    .locals 0

    .line 1211
    invoke-static {p0, p1}, Lher/mod/ModFonts;->scalePackedDimen(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static shouldHideTyping()Z
    .locals 3

    .line 137
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "hide_typing"

    const/4 v2, 0x0

    invoke-static {v2, v1, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 138
    :catchall_0
    move-exception v1

    .line 139
    return v0
.end method

.method private static showCallConfirmDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 13

    .line 694
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v0

    .line 695
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 696
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 697
    iget v3, v0, Lher/mod/ModPrefs$Palette;->surface:I

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-static {p0, v3, v4}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 698
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {p0, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v1, v4, v5, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 700
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 701
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 702
    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 703
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 704
    const/high16 v8, 0x42180000    # 38.0f

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v8

    .line 705
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 706
    new-instance v8, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget v9, v0, Lher/mod/ModPrefs$Palette;->accentSoft:I

    iget v10, v0, Lher/mod/ModPrefs$Palette;->accent:I

    const/4 v11, 0x7

    invoke-direct {v8, v9, v10, v11}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 707
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 708
    const/16 v7, 0xc

    invoke-static {p0, v7, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 710
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 711
    const-string v8, "\u041f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0442\u0435 \u0437\u0432\u043e\u043d\u043e\u043a"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 712
    iget v8, v0, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 713
    const/high16 v8, 0x41880000    # 17.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 714
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v9, 0x2bc

    invoke-static {p0, v8, v9}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 715
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 716
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 718
    const/16 v3, 0x8

    invoke-static {p0, v2, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 719
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 720
    const-string v7, "\u0417\u0430\u0449\u0438\u0442\u0430 \u043e\u0442 \u0441\u043b\u0443\u0447\u0430\u0439\u043d\u043e\u0433\u043e \u043d\u0430\u0436\u0430\u0442\u0438\u044f \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u0430 \u0432 HerMax."

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 721
    iget v7, v0, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 722
    const/high16 v7, 0x41580000    # 13.5f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 723
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 725
    invoke-static {p0, v2, v5}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 726
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 727
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 728
    const v4, 0x800005

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 730
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    .line 731
    invoke-virtual {v4}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 732
    invoke-virtual {v4}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    const v7, 0x106000d

    invoke-virtual {v5, v7}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 735
    :cond_0
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 736
    const-string v7, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 737
    iget v7, v0, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 738
    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 739
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v10, 0x258

    invoke-static {p0, v8, v10}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 740
    iget v8, v0, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 741
    invoke-static {p0, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {p0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {p0, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v5, v8, v11, v6, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 742
    new-instance v6, Lher/mod/ModCore$$ExternalSyntheticLambda10;

    invoke-direct {v6, v4}, Lher/mod/ModCore$$ExternalSyntheticLambda10;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 743
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 745
    const/16 v5, 0xa

    invoke-static {p0, v5, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 747
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 748
    const-string v5, "\u041f\u043e\u0437\u0432\u043e\u043d\u0438\u0442\u044c"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 749
    iget v5, v0, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 750
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 751
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-static {p0, v5, v9}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 752
    iget v0, v0, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 753
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v2, v5, v6, v0, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 754
    new-instance p0, Lher/mod/ModCore$$ExternalSyntheticLambda11;

    invoke-direct {p0, v4, p1}, Lher/mod/ModCore$$ExternalSyntheticLambda11;-><init>(Landroid/app/AlertDialog;Ljava/lang/Runnable;)V

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 758
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 759
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 760
    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V

    .line 761
    return-void
.end method

.method private static showStreakInfoDialog(Ljava/lang/Object;Landroid/view/ViewGroup;J)V
    .locals 16

    .line 944
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/ModCore;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 945
    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object v0

    .line 946
    :goto_0
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_b

    .line 948
    :cond_1
    invoke-static {v0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v7

    .line 949
    const/4 v8, 0x1

    move-wide/from16 v3, p2

    invoke-static {v0, v3, v4, v8}, Lher/mod/ModStreaks;->getRawStreakDays(Landroid/content/Context;JZ)I

    move-result v1

    .line 950
    const/4 v2, 0x3

    const/4 v5, 0x0

    if-lt v1, v2, :cond_2

    move v6, v8

    goto :goto_1

    :cond_2
    move v6, v5

    .line 951
    :goto_1
    invoke-static {v0}, Lher/mod/ModBadges;->isDeveloper(Landroid/content/Context;)Z

    move-result v9

    .line 953
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 954
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 955
    iget v11, v7, Lher/mod/ModPrefs$Palette;->surface:I

    const/high16 v12, 0x41c00000    # 24.0f

    invoke-static {v0, v11, v12}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 956
    const/high16 v11, 0x41a00000    # 20.0f

    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v14, 0x41800000    # 16.0f

    invoke-static {v0, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v10, v12, v13, v11, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 958
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 959
    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 960
    const/16 v12, 0x10

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 961
    new-instance v12, Landroid/view/View;

    invoke-direct {v12, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 962
    const/high16 v13, 0x42200000    # 40.0f

    invoke-static {v0, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    .line 963
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v15}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 964
    new-instance v13, Lher/mod/DuotoneUI$ScallopedDrawable;

    .line 965
    if-eqz v6, :cond_3

    iget v15, v7, Lher/mod/ModPrefs$Palette;->flameBg:I

    goto :goto_2

    :cond_3
    iget v15, v7, Lher/mod/ModPrefs$Palette;->accentSoft:I

    .line 966
    :goto_2
    if-eqz v6, :cond_4

    iget v14, v7, Lher/mod/ModPrefs$Palette;->flameInk:I

    goto :goto_3

    :cond_4
    iget v14, v7, Lher/mod/ModPrefs$Palette;->accent:I

    :goto_3
    const/4 v2, 0x4

    invoke-direct {v13, v15, v14, v2}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    .line 964
    invoke-virtual {v12, v13}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 968
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 969
    const/16 v2, 0xc

    invoke-static {v0, v2, v8}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 971
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 972
    if-eqz v6, :cond_5

    .line 973
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u041e\u0433\u043e\u043d\u0451\u043a \u0433\u043e\u0440\u0438\u0442: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " \u0434\u043d."

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_4

    .line 974
    :cond_5
    const-string v13, "\u041d\u0430\u0447\u0430\u0442\u044c \u043e\u0433\u043e\u043d\u0451\u043a"

    .line 972
    :goto_4
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 975
    iget v13, v7, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 976
    const/high16 v13, 0x418c0000    # 17.5f

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 977
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v14, 0x2bc

    invoke-static {v0, v13, v14}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 978
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 979
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 981
    const/16 v11, 0xa

    invoke-static {v0, v8, v11}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 982
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 983
    if-eqz v6, :cond_6

    .line 984
    const-string v12, "\u0412\u044b \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u0442\u0435 \u0435\u0436\u0435\u0434\u043d\u0435\u0432\u043d\u0443\u044e \u0441\u0435\u0440\u0438\u044e \u0432 \u043b\u0438\u0447\u043d\u043e\u043c \u0447\u0430\u0442\u0435! \u041e\u0431\u043c\u0435\u043d\u0438\u0432\u0430\u0439\u0442\u0435\u0441\u044c \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f\u043c\u0438 \u043a\u0430\u0436\u0434\u044b\u0439 \u0434\u0435\u043d\u044c, \u0447\u0442\u043e\u0431\u044b \u0441\u0435\u0440\u0438\u044f \u0440\u0430\u0441\u043b\u0430."

    goto :goto_5

    .line 985
    :cond_6
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u041e\u0431\u0449\u0430\u0439\u0442\u0435\u0441\u044c \u0432\u0437\u0430\u0438\u043c\u043d\u043e 3 \u0434\u043d\u044f \u043f\u043e\u0434\u0440\u044f\u0434 (\u0445\u043e\u0442\u044f \u0431\u044b \u043f\u043e \u043e\u0434\u043d\u043e\u043c\u0443 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044e \u043e\u0442 \u043a\u0430\u0436\u0434\u043e\u0433\u043e \u0432 \u0434\u0435\u043d\u044c), \u0438 \u043e\u0433\u043e\u043d\u0451\u043a \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438 \u0437\u0430\u0436\u0436\u0451\u0442\u0441\u044f!\n\n\u0422\u0435\u043a\u0443\u0449\u0438\u0439 \u043f\u0440\u043e\u0433\u0440\u0435\u0441\u0441: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " \u0438\u0437 3 \u0434\u043d."

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 983
    :goto_5
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 986
    iget v12, v7, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 987
    const/high16 v12, 0x41580000    # 13.5f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 988
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 991
    invoke-static {v0, v8, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 992
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 993
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 994
    move v11, v8

    :goto_6
    const/4 v13, 0x3

    if-gt v11, v13, :cond_c

    .line 995
    if-lt v1, v11, :cond_7

    move v13, v8

    goto :goto_7

    :cond_7
    move v13, v5

    .line 996
    :goto_7
    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 997
    if-eqz v13, :cond_8

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u2713 \u0414\u0435\u043d\u044c "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    goto :goto_8

    :cond_8
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u0414\u0435\u043d\u044c "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    :goto_8
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 998
    const/16 v12, 0x11

    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 999
    const/high16 v12, 0x41400000    # 12.0f

    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1000
    if-eqz v13, :cond_9

    iget v12, v7, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_9

    :cond_9
    iget v12, v7, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_9
    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1001
    if-eqz v13, :cond_a

    iget v12, v7, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_a

    :cond_a
    iget v12, v7, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_a
    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1002
    const/high16 v12, 0x40c00000    # 6.0f

    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    const/high16 v14, 0x40e00000    # 7.0f

    invoke-static {v0, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v15, v13, v8, v12, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1003
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v8}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1004
    invoke-virtual {v2, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1005
    const/4 v8, 0x3

    if-ge v11, v8, :cond_b

    const/4 v12, 0x6

    const/4 v13, 0x1

    invoke-static {v0, v12, v13}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v2, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 994
    :cond_b
    add-int/lit8 v11, v11, 0x1

    const/4 v8, 0x1

    const/high16 v12, 0x41580000    # 13.5f

    const/16 v14, 0x2bc

    goto/16 :goto_6

    .line 1007
    :cond_c
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1009
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v10}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v8

    .line 1010
    invoke-virtual {v8}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_d

    invoke-virtual {v8}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v2, 0x106000d

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 1012
    :cond_d
    const/16 v1, 0xe

    const/4 v2, 0x1

    invoke-static {v0, v2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1013
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1014
    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1015
    const v1, 0x800005

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1017
    const/high16 v12, 0x41200000    # 10.0f

    if-eqz v9, :cond_e

    if-nez v6, :cond_e

    .line 1018
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1019
    const-string v1, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0431\u0435\u0437 3 \u0434\u043d."

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1020
    iget v1, v7, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1021
    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1022
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v2, 0x2bc

    invoke-static {v0, v1, v2}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1023
    iget v1, v7, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v0, v1}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1024
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v0, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v9, v2, v5, v1, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1025
    new-instance v13, Lher/mod/ModCore$$ExternalSyntheticLambda13;

    move-object v1, v13

    move-object v2, v0

    move-wide/from16 v3, p2

    move-object/from16 v5, p0

    move-object v6, v8

    invoke-direct/range {v1 .. v6}, Lher/mod/ModCore$$ExternalSyntheticLambda13;-><init>(Landroid/app/Activity;JLjava/lang/Object;Landroid/app/AlertDialog;)V

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1032
    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1033
    const/16 v1, 0x8

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1036
    :cond_e
    move-wide/from16 v3, p2

    invoke-static {v0, v11, v3, v4, v8}, Lher/mod/ModStreaksV2;->attachFreezeButton(Landroid/app/Activity;Landroid/widget/LinearLayout;JLandroid/app/AlertDialog;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1037
    const-string v2, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1038
    iget v2, v7, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1039
    const/high16 v2, 0x41580000    # 13.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1040
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v3, 0x258

    invoke-static {v0, v2, v3}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1041
    iget v2, v7, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    invoke-static {v0, v2}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1042
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v1, v3, v4, v2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1043
    new-instance v0, Lher/mod/ModCore$$ExternalSyntheticLambda14;

    invoke-direct {v0, v8}, Lher/mod/ModCore$$ExternalSyntheticLambda14;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1044
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1045
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1046
    invoke-virtual {v8}, Landroid/app/AlertDialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_c

    .line 946
    :cond_f
    :goto_b
    return-void

    .line 1047
    :catchall_0
    move-exception v0

    :goto_c
    nop

    .line 1048
    return-void
.end method

.method public static stripAndObserveMsgText(Ljava/lang/Object;Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 11

    .line 1051
    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1052
    :cond_0
    move-object v10, p0

    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_1

    check-cast p1, Ljava/lang/String;

    goto :goto_0

    :cond_1
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1053
    :goto_0
    const/16 v0, 0x200b

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_2

    goto :goto_4

    .line 1054
    :cond_2
    nop

    .line 1055
    nop

    .line 1056
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_3

    .line 1058
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "e"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1059
    goto :goto_1

    :catchall_0
    move-exception v2

    move-wide v2, v0

    .line 1061
    :goto_1
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "y"

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    invoke-virtual {v4, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    .line 1062
    :catchall_1
    move-exception p0

    :goto_2
    move-wide v8, v0

    move-wide v1, v2

    move-wide v3, v8

    goto :goto_3

    .line 1056
    :cond_3
    move-wide v3, v0

    move-wide v1, v3

    .line 1064
    :goto_3
    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lher/mod/ModBadges;->detectAndStripPeerTag(Landroid/content/Context;JJLjava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 1065
    if-nez p0, :cond_4

    goto :goto_4

    :cond_4
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_5

    move-object p1, p0

    check-cast p1, Ljava/lang/String;

    goto :goto_4

    :cond_5
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_4
    invoke-static {v10, p1}, Lher/mod/ModAyu;->decorateRenderedText(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static styleBottomBar(Landroid/view/View;)V
    .locals 2

    invoke-static {p0}, Lher/mod/ModGlass;->styleBottomBar(Landroid/view/View;)V

    return-void

    .line 483
    if-nez p0, :cond_0

    return-void

    .line 484
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    .line 485
    const v1, 0x7f090591

    if-eq v0, v1, :cond_1

    const v1, 0x7f090592

    if-eq v0, v1, :cond_1

    return-void

    .line 486
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->isInLayout()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 487
    new-instance v0, Lher/mod/ModCore$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lher/mod/ModCore$$ExternalSyntheticLambda9;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 489
    :cond_2
    invoke-static {p0}, Lher/mod/ModCore;->applyBottomBarNow(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 491
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 492
    return-void
.end method

.method public static styleChatToolbar(Landroid/view/View;)V
    .locals 3

    .line 592
    if-nez p0, :cond_0

    return-void

    .line 593
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 594
    const-string v1, "hide_calls"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 595
    invoke-static {p0}, Lher/mod/ModCore;->hideCallButtonsInTree(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 597
    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    .line 598
    return-void
.end method

.method public static transformOutgoingText(Ljava/lang/Object;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 0

    .line 634
    :try_start_0
    sget-object p0, Lher/mod/Boot;->app:Landroid/app/Application;

    invoke-static {p0, p1}, Lher/mod/ModBadges;->appendPeerTagIfEnabled(Landroid/content/Context;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 635
    :catchall_0
    move-exception p0

    .line 636
    return-object p1
.end method

.method public static transformTheme(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1215
    invoke-static {p0}, Lher/mod/ModTheme;->transformTheme(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static updateChatStreakPill(Ljava/lang/Object;JZ)V
    .locals 16

    .line 846
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getView"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 847
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-nez v4, :cond_0

    return-void

    .line 848
    :cond_0
    check-cast v3, Landroid/view/ViewGroup;

    .line 849
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 851
    const v6, 0x7f610004

    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v7

    .line 852
    if-eqz p3, :cond_e

    const-wide/16 v8, 0x0

    cmp-long v8, v1, v8

    if-eqz v8, :cond_e

    const-string v8, "streaks_enabled"

    const/4 v9, 0x1

    invoke-static {v4, v8, v9}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_1

    goto/16 :goto_6

    .line 857
    :cond_1
    const v8, 0x7f090203

    invoke-virtual {v3, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v8

    .line 858
    if-nez v8, :cond_3

    .line 859
    if-eqz v7, :cond_2

    invoke-virtual {v3, v7}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 860
    :cond_2
    return-void

    .line 863
    :cond_3
    invoke-static {v4, v1, v2, v9}, Lher/mod/ModStreaks;->getRawStreakDays(Landroid/content/Context;JZ)I

    move-result v10

    .line 864
    invoke-static {v4}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v11

    .line 867
    instance-of v12, v7, Landroid/widget/LinearLayout;

    if-eqz v12, :cond_4

    .line 868
    check-cast v7, Landroid/widget/LinearLayout;

    .line 869
    invoke-virtual {v7}, Landroid/widget/LinearLayout;->removeAllViews()V

    goto :goto_0

    .line 871
    :cond_4
    if-eqz v7, :cond_5

    invoke-virtual {v3, v7}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 872
    :cond_5
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 873
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setId(I)V

    .line 874
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 875
    const/16 v6, 0x10

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 876
    const/high16 v6, 0x40400000    # 3.0f

    invoke-static {v4, v6}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v6

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 877
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const v12, 0x800035

    const/4 v13, -0x2

    invoke-direct {v6, v13, v13, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 881
    invoke-virtual {v8}, Landroid/view/View;->getBottom()I

    move-result v12

    const/high16 v13, 0x42b00000    # 88.0f

    invoke-static {v4, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-static {v4, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    add-int/2addr v12, v13

    iput v12, v6, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 882
    const/high16 v12, 0x41400000    # 12.0f

    invoke-static {v4, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v6, v12}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    .line 883
    invoke-virtual {v3, v7, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 886
    :goto_0
    const/4 v6, 0x3

    if-lt v10, v6, :cond_6

    move v5, v9

    .line 887
    :cond_6
    if-eqz v5, :cond_7

    iget v6, v11, Lher/mod/ModPrefs$Palette;->accentSoft:I

    goto :goto_1

    :cond_7
    iget v6, v11, Lher/mod/ModPrefs$Palette;->surface:I

    :goto_1
    invoke-static {v4, v6}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 888
    const/high16 v6, 0x41100000    # 9.0f

    invoke-static {v4, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v12, 0x40800000    # 4.0f

    invoke-static {v4, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    const/high16 v14, 0x41300000    # 11.0f

    invoke-static {v4, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v4, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v7, v6, v13, v15, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 890
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 891
    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {v4, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    .line 892
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v13}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 893
    new-instance v12, Lher/mod/DuotoneUI$ScallopedDrawable;

    .line 894
    if-eqz v5, :cond_8

    iget v13, v11, Lher/mod/ModPrefs$Palette;->flameBg:I

    goto :goto_2

    :cond_8
    iget v13, v11, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    .line 895
    :goto_2
    if-eqz v5, :cond_9

    iget v15, v11, Lher/mod/ModPrefs$Palette;->flameInk:I

    goto :goto_3

    :cond_9
    iget v15, v11, Lher/mod/ModPrefs$Palette;->accent:I

    :goto_3
    const/4 v14, 0x4

    invoke-direct {v12, v13, v15, v14}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    .line 893
    invoke-virtual {v6, v12}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 897
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 898
    const/4 v6, 0x5

    invoke-static {v4, v6, v9}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 900
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 901
    if-eqz v5, :cond_a

    .line 902
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u041e\u0433\u043e\u043d\u0451\u043a \u2022 "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " \u0434\u043d."

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_4

    .line 903
    :cond_a
    if-lez v10, :cond_b

    .line 904
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u041d\u0430\u0447\u0430\u0442\u044c \u043e\u0433\u043e\u043d\u0451\u043a \u2022 "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, "/3"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_4

    .line 905
    :cond_b
    const-string v10, "\u041d\u0430\u0447\u0430\u0442\u044c \u043e\u0433\u043e\u043d\u0451\u043a \u2022 0/3"

    .line 906
    :goto_4
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 907
    if-eqz v5, :cond_c

    iget v5, v11, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_5

    :cond_c
    iget v5, v11, Lher/mod/ModPrefs$Palette;->ink:I

    :goto_5
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 908
    const/high16 v5, 0x41300000    # 11.0f

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 909
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 910
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 911
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v9, 0x258

    invoke-static {v4, v5, v9}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 912
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 914
    invoke-static {v7}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 915
    new-instance v5, Lher/mod/ModCore$$ExternalSyntheticLambda3;

    invoke-direct {v5, v0, v3, v1, v2}, Lher/mod/ModCore$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Object;Landroid/view/ViewGroup;J)V

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 917
    new-instance v0, Lher/mod/ModCore$$ExternalSyntheticLambda4;

    invoke-direct {v0, v8, v4, v7}, Lher/mod/ModCore$$ExternalSyntheticLambda4;-><init>(Landroid/view/View;Landroid/content/Context;Landroid/widget/LinearLayout;)V

    .line 937
    invoke-virtual {v8}, Landroid/view/View;->getBottom()I

    move-result v1

    if-lez v1, :cond_d

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_7

    .line 938
    :cond_d
    invoke-virtual {v8, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_7

    .line 853
    :cond_e
    :goto_6
    if-eqz v7, :cond_f

    invoke-virtual {v3, v7}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 854
    :cond_f
    return-void

    .line 939
    :catchall_0
    move-exception v0

    :goto_7
    nop

    .line 940
    return-void
.end method

.method public static v2(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 55
    const/4 v0, 0x0

    const/4 v1, 0x0

    packed-switch p0, :pswitch_data_0

    .line 102
    return-object v1

    .line 99
    :pswitch_0
    :try_start_0
    instance-of v0, p1, Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/graphics/drawable/Drawable;

    move-object v0, p2

    check-cast v0, Landroid/graphics/Canvas;

    invoke-static {p1, v0}, Lher/mod/ModFramesV2;->postDrawDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V

    .line 100
    :cond_0
    return-object v1

    :pswitch_11
    instance-of v0, p1, Landroid/view/View;

    if-eqz v0, :cond_her17

    check-cast p1, Landroid/view/View;

    move-object v0, p2

    check-cast v0, Landroid/graphics/Canvas;

    invoke-static {p1, v0}, Lher/mod/ModFramesV2;->preClipView(Landroid/view/View;Landroid/graphics/Canvas;)V

    :cond_her17
    return-object v1

    :pswitch_12
    instance-of v0, p1, Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_her18

    check-cast p1, Landroid/graphics/drawable/Drawable;

    move-object v0, p2

    check-cast v0, Landroid/graphics/Canvas;

    invoke-static {p1, v0}, Lher/mod/ModFramesV2;->preClipDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V

    :cond_her18
    return-object v1

    .line 96
    :pswitch_1
    instance-of v0, p1, Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1

    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-static {p1, p2}, Lher/mod/ModFrames;->bindAvatarDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Object;)V

    .line 97
    :cond_1
    return-object v1

    .line 93
    :pswitch_2
    check-cast p1, Landroid/view/View;

    move-object v0, p2

    check-cast v0, Landroid/graphics/Canvas;

    invoke-static {p1, v0}, Lher/mod/ModFramesV2;->postDrawView(Landroid/view/View;Landroid/graphics/Canvas;)V

    .line 94
    return-object v1

    .line 90
    :pswitch_3
    check-cast p1, Landroid/view/View;

    invoke-static {p1, p2}, Lher/mod/ModFrames;->bindAvatarView(Landroid/view/View;Ljava/lang/Object;)V

    .line 91
    return-object v1

    .line 88
    :pswitch_4
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lher/mod/ModCore;->decorateGroupSender(Ljava/lang/Object;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    .line 86
    :pswitch_5
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lher/mod/ModCore;->stripAndObserveMsgText(Ljava/lang/Object;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 84
    :pswitch_6
    const-string p1, "hide_calls"

    invoke-static {v1, p1, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :cond_2
    return-object v1

    .line 81
    :pswitch_7
    move-object v0, p2

    check-cast v0, Landroid/view/View;

    invoke-static {p1, v0}, Lher/mod/ModCore;->attachProfileUI(Ljava/lang/Object;Landroid/view/View;)V

    .line 82
    return-object v1

    .line 78
    :pswitch_8
    invoke-static {p1}, Lher/mod/ModCore;->onChatMessageSent(Ljava/lang/Object;)V

    .line 79
    return-object v1

    .line 76
    :pswitch_9
    invoke-static {}, Lher/mod/ModCore;->shouldHideTyping()Z

    move-result p1

    if-eqz p1, :cond_3

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :cond_3
    return-object v1

    .line 73
    :pswitch_a
    invoke-static {}, Lher/mod/ModCore;->onLoginSuccess()V

    .line 74
    return-object v1

    .line 67
    :pswitch_b
    instance-of v0, p2, Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 68
    move-object v0, p2

    check-cast v0, Landroid/widget/TextView;

    .line 69
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {p1, v0, v2}, Lher/mod/ModCore;->bindProfileNameView(Ljava/lang/Object;Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    .line 71
    :cond_4
    return-object v1

    .line 65
    :pswitch_c
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lher/mod/ModCore;->decorateProfileTitle(Ljava/lang/Object;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    .line 63
    :pswitch_d
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lher/mod/ModCore;->transformOutgoingText(Ljava/lang/Object;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    .line 61
    :pswitch_e
    if-eqz p2, :cond_5

    const/4 v0, 0x1

    :cond_5
    invoke-static {p1, v0}, Lher/mod/ModCore;->interceptProfileCall(Ljava/lang/Object;Z)Z

    move-result p1

    if-eqz p1, :cond_6

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :cond_6
    return-object v1

    .line 59
    :pswitch_f
    move-object v0, p2

    check-cast v0, Landroid/view/View;

    invoke-static {p1, v0}, Lher/mod/ModCore;->confirmChatCall(Ljava/lang/Object;Landroid/view/View;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 57
    :pswitch_10
    invoke-static {}, Lher/mod/ModCore;->isBypassVpn()Z

    move-result p1

    if-eqz p1, :cond_7

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_7
    return-object v1

    .line 104
    :catchall_0
    move-exception p1

    .line 105
    const/4 p1, 0x3

    if-eq p0, p1, :cond_9

    const/4 p1, 0x4

    if-eq p0, p1, :cond_9

    const/16 p1, 0xb

    if-eq p0, p1, :cond_9

    const/16 p1, 0xc

    if-ne p0, p1, :cond_8

    goto :goto_0

    :cond_8
    move-object p2, v1

    :cond_9
    :goto_0
    return-object p2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_11
        :pswitch_12
    .end packed-switch
.end method
