.class public final Lher/mod/ModMusic;
.super Ljava/lang/Object;
.source "ModMusic.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/ModMusic$TrackItem;,
        Lher/mod/ModMusic$EqualizerBarsView;
    }
.end annotation


# static fields
.field private static final HANDLER:Landroid/os/Handler;

.field private static volatile animPhase:F

.field private static volatile player:Landroid/media/MediaPlayer;

.field private static volatile playing:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetHANDLER()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lher/mod/ModMusic;->HANDLER:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetanimPhase()F
    .locals 1

    sget v0, Lher/mod/ModMusic;->animPhase:F

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputanimPhase(F)V
    .locals 0

    sput p0, Lher/mod/ModMusic;->animPhase:F

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 51
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lher/mod/ModMusic;->HANDLER:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createMusicCard(Landroid/content/Context;ZLjava/lang/Runnable;)Landroid/widget/LinearLayout;
    .locals 18

    .line 410
    move-object/from16 v8, p0

    move-object/from16 v9, p2

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v10

    .line 411
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getCardRadiusDp(Landroid/content/Context;)I

    move-result v0

    .line 412
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getPaddingMode(Landroid/content/Context;)I

    move-result v1

    .line 413
    const/16 v2, 0xf

    const/16 v3, 0xc

    const/4 v6, 0x2

    if-nez v1, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    if-ne v1, v6, :cond_1

    const/16 v4, 0x12

    goto :goto_0

    :cond_1
    move v4, v2

    .line 414
    :goto_0
    if-nez v1, :cond_2

    const/16 v2, 0xa

    goto :goto_1

    :cond_2
    if-ne v1, v6, :cond_3

    goto :goto_1

    :cond_3
    const/16 v2, 0xd

    .line 416
    :goto_1
    invoke-static/range {p0 .. p0}, Lher/mod/ModMusic;->getPlaylist(Landroid/content/Context;)Ljava/util/List;

    move-result-object v7

    .line 417
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v8, v1}, Lher/mod/ModMusic;->getActiveIndex(Landroid/content/Context;I)I

    move-result v1

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lher/mod/ModMusic$TrackItem;

    .line 419
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 420
    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 421
    const/4 v5, 0x0

    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 422
    iget v5, v10, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v13

    invoke-static {v5, v13}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v5

    int-to-float v0, v0

    invoke-static {v8, v5, v0}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 423
    int-to-float v0, v4

    invoke-static {v8, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v2, v2

    invoke-static {v8, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v8, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v8, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v11, v4, v5, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 425
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 426
    const/4 v0, 0x0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 427
    const/16 v2, 0x10

    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 429
    new-instance v4, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget v5, v10, Lher/mod/ModPrefs$Palette;->accentSoft:I

    iget v14, v10, Lher/mod/ModPrefs$Palette;->accent:I

    iget v15, v1, Lher/mod/ModMusic$TrackItem;->iconIdx:I

    .line 430
    invoke-static {v15}, Lher/mod/ModMusic;->iconIndexToGlyph(I)I

    move-result v15

    invoke-direct {v4, v5, v14, v15}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    .line 431
    new-instance v14, Landroid/view/View;

    invoke-direct {v14, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 432
    const/high16 v5, 0x42380000    # 46.0f

    invoke-static {v8, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 433
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v15}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 434
    invoke-virtual {v14, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 435
    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 436
    invoke-static {v8, v3, v12}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 438
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 439
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 440
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v4, v0, v5, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 442
    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 443
    iget-object v4, v1, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    invoke-virtual {v15, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 444
    iget v4, v10, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v15, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 445
    const/high16 v4, 0x41780000    # 15.5f

    invoke-virtual {v15, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 446
    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 447
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v15, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 448
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v5, 0x258

    invoke-static {v8, v4, v5}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v15, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 449
    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 451
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 452
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 453
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 455
    new-instance v5, Lher/mod/ModMusic$EqualizerBarsView;

    iget v0, v10, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-direct {v5, v8, v0}, Lher/mod/ModMusic$EqualizerBarsView;-><init>(Landroid/content/Context;I)V

    .line 456
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {v8, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v6, 0x41300000    # 11.0f

    invoke-static {v8, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v0, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0}, Lher/mod/ModMusic$EqualizerBarsView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 457
    invoke-static {}, Lher/mod/ModMusic;->isPlaying()Z

    move-result v0

    sget v2, Lher/mod/ModMusic;->animPhase:F

    invoke-virtual {v5, v0, v2}, Lher/mod/ModMusic$EqualizerBarsView;->setState(ZF)V

    .line 458
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 459
    const/4 v0, 0x6

    invoke-static {v8, v0, v12}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 461
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 462
    iget-object v1, v1, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 463
    iget v1, v10, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 464
    const/high16 v1, 0x41480000    # 12.5f

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 465
    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 466
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 467
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/16 v2, 0x190

    invoke-static {v8, v1, v2}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 468
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 469
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 471
    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 472
    invoke-static {v8, v0, v12}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 475
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    const/16 v3, 0x8

    const/high16 v2, 0x41e00000    # 28.0f

    if-le v0, v12, :cond_4

    .line 476
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 477
    invoke-static {v8, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 478
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 479
    new-instance v0, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget v2, v10, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    iget v4, v10, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-direct {v0, v2, v4, v3}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 480
    invoke-static {v1}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 481
    new-instance v4, Lher/mod/ModMusic$$ExternalSyntheticLambda0;

    move-object v0, v4

    move-object v2, v1

    move-object/from16 v1, p0

    move-object v12, v2

    const/high16 v9, 0x41e00000    # 28.0f

    move-object v2, v15

    move-object v3, v6

    move-object v9, v4

    move-object/from16 v16, v11

    const/4 v11, 0x4

    move-object v4, v14

    move-object/from16 v17, v5

    move-object v5, v10

    invoke-direct/range {v0 .. v5}, Lher/mod/ModMusic$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Lher/mod/ModPrefs$Palette;)V

    invoke-virtual {v12, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 488
    invoke-virtual {v13, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 489
    const/4 v0, 0x1

    invoke-static {v8, v11, v0}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 475
    :cond_4
    move-object/from16 v17, v5

    move-object/from16 v16, v11

    const/4 v11, 0x4

    .line 493
    :goto_2
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 494
    const/high16 v0, 0x42180000    # 38.0f

    invoke-static {v8, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 495
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 496
    new-instance v0, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget v1, v10, Lher/mod/ModPrefs$Palette;->accent:I

    iget v2, v10, Lher/mod/ModPrefs$Palette;->onAccent:I

    .line 497
    invoke-static {}, Lher/mod/ModMusic;->isPlaying()Z

    move-result v3

    if-eqz v3, :cond_5

    const/4 v3, 0x3

    goto :goto_3

    :cond_5
    const/4 v3, 0x2

    :goto_3
    invoke-direct {v0, v1, v2, v3}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    .line 498
    invoke-virtual {v9, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 499
    invoke-static {v9}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 500
    invoke-virtual {v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 502
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_6

    .line 503
    invoke-static {v8, v11, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 504
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 505
    const/high16 v0, 0x41e00000    # 28.0f

    invoke-static {v8, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 506
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 507
    const/high16 v0, -0x40800000    # -1.0f

    invoke-virtual {v7, v0}, Landroid/view/View;->setScaleX(F)V

    .line 508
    new-instance v0, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget v1, v10, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    iget v2, v10, Lher/mod/ModPrefs$Palette;->inkMuted:I

    const/16 v3, 0x8

    invoke-direct {v0, v1, v2, v3}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    invoke-virtual {v7, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 509
    invoke-static {v7}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 510
    new-instance v11, Lher/mod/ModMusic$$ExternalSyntheticLambda1;

    move-object v0, v11

    move-object/from16 v1, p0

    move-object v2, v15

    move-object v3, v6

    move-object v4, v14

    move-object v5, v10

    invoke-direct/range {v0 .. v5}, Lher/mod/ModMusic$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Lher/mod/ModPrefs$Palette;)V

    invoke-virtual {v7, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 517
    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 520
    :cond_6
    move-object/from16 v11, v16

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 522
    const/16 v0, 0x9

    const/4 v1, 0x1

    invoke-static {v8, v1, v0}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 523
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 524
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v8, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 525
    iget v0, v10, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    invoke-static {v8, v0}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 526
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 527
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v8, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 528
    iget v0, v10, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v8, v0}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 529
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 530
    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 532
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v2

    .line 533
    new-instance v12, Lher/mod/ModMusic$1;

    move-object v0, v12

    move-object v1, v11

    move-object v3, v14

    move-object/from16 v4, v17

    move-object/from16 v6, p0

    invoke-direct/range {v0 .. v7}, Lher/mod/ModMusic$1;-><init>(Landroid/widget/LinearLayout;ZLandroid/view/View;Lher/mod/ModMusic$EqualizerBarsView;Landroid/widget/LinearLayout;Landroid/content/Context;Landroid/view/View;)V

    .line 563
    new-instance v6, Lher/mod/ModMusic$$ExternalSyntheticLambda2;

    move-object v0, v6

    move-object/from16 v1, p0

    move-object v2, v9

    move-object v3, v10

    move-object v5, v12

    invoke-direct/range {v0 .. v5}, Lher/mod/ModMusic$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;Landroid/view/View;Lher/mod/ModPrefs$Palette;Lher/mod/ModMusic$EqualizerBarsView;Ljava/lang/Runnable;)V

    .line 571
    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 572
    invoke-virtual {v9, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 573
    invoke-static {}, Lher/mod/ModMusic;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 574
    sget-object v0, Lher/mod/ModMusic;->HANDLER:Landroid/os/Handler;

    invoke-virtual {v0, v12}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 577
    :cond_7
    if-eqz p1, :cond_8

    move-object/from16 v0, p2

    if-eqz v0, :cond_8

    .line 578
    new-instance v1, Lher/mod/ModMusic$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0}, Lher/mod/ModMusic$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 583
    :cond_8
    return-object v11
.end method

.method public static createPeerMusicCard(Landroid/content/Context;Lher/mod/ModBadges$PeerMeta;)Landroid/widget/LinearLayout;
    .locals 18

    .line 591
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v2

    .line 592
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getCardRadiusDp(Landroid/content/Context;)I

    move-result v3

    .line 593
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getPaddingMode(Landroid/content/Context;)I

    move-result v4

    .line 594
    const/16 v5, 0xf

    const/16 v6, 0xc

    const/4 v7, 0x2

    if-nez v4, :cond_0

    move v8, v6

    goto :goto_0

    :cond_0
    if-ne v4, v7, :cond_1

    const/16 v8, 0x12

    goto :goto_0

    :cond_1
    move v8, v5

    .line 595
    :goto_0
    if-nez v4, :cond_2

    const/16 v5, 0xa

    goto :goto_1

    :cond_2
    if-ne v4, v7, :cond_3

    goto :goto_1

    :cond_3
    const/16 v5, 0xd

    .line 597
    :goto_1
    iget-object v4, v1, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    if-eqz v4, :cond_4

    iget-object v4, v1, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    .line 598
    iget-object v4, v1, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    goto :goto_2

    .line 599
    :cond_4
    const-string v4, "\u041c\u0443\u0437\u044b\u043a\u0430 \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    .line 600
    :goto_2
    iget-object v7, v1, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    if-eqz v7, :cond_5

    iget-object v7, v1, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_5

    .line 601
    iget-object v7, v1, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    goto :goto_3

    .line 602
    :cond_5
    const-string v7, "HerMax Profile"

    .line 603
    :goto_3
    iget v9, v1, Lher/mod/ModBadges$PeerMeta;->musicIcon:I

    const/4 v10, 0x0

    if-ltz v9, :cond_6

    iget v9, v1, Lher/mod/ModBadges$PeerMeta;->musicIcon:I

    const/4 v11, 0x4

    if-gt v9, v11, :cond_6

    iget v9, v1, Lher/mod/ModBadges$PeerMeta;->musicIcon:I

    goto :goto_4

    :cond_6
    move v9, v10

    :goto_4
    invoke-static {v9}, Lher/mod/ModMusic;->iconIndexToGlyph(I)I

    move-result v9

    .line 605
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 606
    const/4 v11, 0x1

    invoke-virtual {v15, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 607
    const/4 v12, 0x0

    invoke-virtual {v15, v12}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 608
    iget v13, v2, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v14

    invoke-static {v13, v14}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v13

    int-to-float v3, v3

    invoke-static {v0, v13, v3}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 609
    int-to-float v3, v8

    invoke-static {v0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v8

    int-to-float v5, v5

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v15, v8, v13, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 611
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 612
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 613
    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 615
    new-instance v8, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget v13, v2, Lher/mod/ModPrefs$Palette;->accent:I

    iget v14, v2, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-direct {v8, v13, v14, v9}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    .line 617
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 618
    const/high16 v13, 0x42300000    # 44.0f

    invoke-static {v0, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    .line 619
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v14}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 620
    invoke-virtual {v9, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 621
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 622
    invoke-static {v0, v6, v11}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 624
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 625
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 626
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v9, v10, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 628
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 629
    const-string v13, "\u0421\u043b\u0443\u0448\u0430\u0435\u0442 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435 \u2022 HerMax"

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 630
    iget v13, v2, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 631
    const/high16 v13, 0x41280000    # 10.5f

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 632
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 633
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v14, 0x2bc

    invoke-static {v0, v13, v14}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 634
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 636
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 637
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 638
    iget v13, v2, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 639
    const/high16 v13, 0x41780000    # 15.5f

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 640
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 641
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 642
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-static {v0, v13, v14}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 643
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 645
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 646
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 647
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 649
    new-instance v5, Lher/mod/ModMusic$EqualizerBarsView;

    iget v13, v2, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-direct {v5, v0, v13}, Lher/mod/ModMusic$EqualizerBarsView;-><init>(Landroid/content/Context;I)V

    .line 650
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x41900000    # 18.0f

    invoke-static {v0, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v14

    const/high16 v11, 0x41300000    # 11.0f

    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v13, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v13}, Lher/mod/ModMusic$EqualizerBarsView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 651
    invoke-virtual {v5, v10, v12}, Lher/mod/ModMusic$EqualizerBarsView;->setState(ZF)V

    .line 652
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 653
    const/4 v11, 0x6

    const/4 v13, 0x1

    invoke-static {v0, v11, v13}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 655
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 656
    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 657
    iget v7, v2, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 658
    const/high16 v7, 0x41480000    # 12.5f

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 659
    const/4 v7, 0x1

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 660
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 661
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/16 v13, 0x190

    invoke-static {v0, v7, v13}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 662
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 663
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 664
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 666
    const/16 v6, 0x8

    const/4 v7, 0x1

    invoke-static {v0, v6, v7}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 667
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 668
    const-string v7, "\u041d\u0430\u0439\u0442\u0438"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 669
    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 670
    iget v9, v2, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 671
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v11, 0x2bc

    invoke-static {v0, v9, v11}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 672
    iget v2, v2, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v0, v2}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 673
    invoke-static {v0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v9, 0x40e00000    # 7.0f

    invoke-static {v0, v9}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v9}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v6, v2, v11, v7, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 674
    invoke-static {v6}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 675
    iget-object v2, v1, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    if-eqz v2, :cond_7

    iget-object v1, v1, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    goto :goto_5

    :cond_7
    const-string v1, ""

    :goto_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 676
    new-instance v2, Lher/mod/ModMusic$$ExternalSyntheticLambda4;

    invoke-direct {v2, v1, v0}, Lher/mod/ModMusic$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 684
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 685
    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 687
    const/4 v1, 0x1

    new-array v2, v1, [Z

    aput-boolean v10, v2, v10

    .line 688
    new-array v1, v1, [F

    aput v12, v1, v10

    .line 689
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v14

    .line 690
    new-instance v0, Lher/mod/ModMusic$2;

    move-object v11, v0

    move-object v12, v2

    move-object v13, v15

    move-object v3, v15

    move-object v15, v1

    move-object/from16 v16, v8

    move-object/from16 v17, v5

    invoke-direct/range {v11 .. v17}, Lher/mod/ModMusic$2;-><init>([ZLandroid/widget/LinearLayout;Z[FLher/mod/DuotoneUI$ScallopedDrawable;Lher/mod/ModMusic$EqualizerBarsView;)V

    .line 702
    invoke-static {v3}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 703
    new-instance v4, Lher/mod/ModMusic$$ExternalSyntheticLambda5;

    invoke-direct {v4, v2, v5, v1, v0}, Lher/mod/ModMusic$$ExternalSyntheticLambda5;-><init>([ZLher/mod/ModMusic$EqualizerBarsView;[FLjava/lang/Runnable;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 709
    return-object v3
.end method

.method public static currentTrack(Landroid/content/Context;)Lher/mod/ModMusic$TrackItem;
    .locals 2

    .line 141
    invoke-static {p0}, Lher/mod/ModMusic;->getPlaylist(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 142
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {p0, v1}, Lher/mod/ModMusic;->getActiveIndex(Landroid/content/Context;I)I

    move-result p0

    .line 143
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lher/mod/ModMusic$TrackItem;

    return-object p0
.end method

.method public static customTrackFile(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 56
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "hermax_profile_track.audio"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static generateAmbientWav(Ljava/io/File;I)V
    .locals 23

    .line 271
    move/from16 v0, p1

    const/4 v1, 0x3

    const/4 v2, 0x4

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v0, v5, :cond_0

    .line 272
    new-array v2, v2, [D

    const-wide v6, 0x406b800000000000L    # 220.0

    aput-wide v6, v2, v4

    const-wide v6, 0x407152e147ae147bL    # 277.18

    aput-wide v6, v2, v5

    const-wide v6, 0x40749a147ae147aeL    # 329.63

    aput-wide v6, v2, v3

    const-wide v6, 0x407ede147ae147aeL    # 493.88

    aput-wide v6, v2, v1

    goto :goto_0

    .line 273
    :cond_0
    if-ne v0, v3, :cond_1

    .line 274
    new-array v2, v2, [D

    const-wide v6, 0x40725a8f5c28f5c3L    # 293.66

    aput-wide v6, v2, v4

    const-wide v6, 0x4075d3ae147ae148L    # 349.23

    aput-wide v6, v2, v5

    const-wide v6, 0x407b800000000000L    # 440.0

    aput-wide v6, v2, v3

    const-wide v6, 0x40849a0000000000L    # 659.25

    aput-wide v6, v2, v1

    goto :goto_0

    .line 276
    :cond_1
    new-array v2, v2, [D

    const-wide v6, 0x40705a147ae147aeL    # 261.63

    aput-wide v6, v2, v4

    const-wide v6, 0x407372147ae147aeL    # 311.13

    aput-wide v6, v2, v5

    const-wide v6, 0x4078800000000000L    # 392.0

    aput-wide v6, v2, v3

    const-wide v6, 0x40825aa3d70a3d71L    # 587.33

    aput-wide v6, v2, v1

    .line 278
    :goto_0
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    move-object/from16 v6, p0

    invoke-direct {v1, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 279
    const/16 v6, 0x2c

    :try_start_1
    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    sget-object v7, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 280
    const-string v7, "RIFF"

    invoke-virtual {v7}, Ljava/lang/String;->getBytes()[B

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 281
    const v7, 0x409bc

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 282
    const-string v7, "WAVE"

    invoke-virtual {v7}, Ljava/lang/String;->getBytes()[B

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 283
    const-string v7, "fmt "

    invoke-virtual {v7}, Ljava/lang/String;->getBytes()[B

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 284
    const/16 v7, 0x10

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 285
    invoke-virtual {v6, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 286
    invoke-virtual {v6, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 287
    const/16 v5, 0x5622

    invoke-virtual {v6, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 288
    const v5, 0xac44

    invoke-virtual {v6, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 289
    invoke-virtual {v6, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 290
    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 291
    const-string v3, "data"

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 292
    const v3, 0x40998

    invoke-virtual {v6, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 293
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/FileOutputStream;->write([B)V

    .line 295
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 296
    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 297
    move v6, v4

    :goto_1
    const v7, 0x204cc

    if-ge v6, v7, :cond_7

    .line 298
    int-to-double v7, v6

    const-wide v9, 0x40d5888000000000L    # 22050.0

    div-double/2addr v7, v9

    .line 299
    nop

    .line 300
    const-wide v9, 0x3fd999999999999aL    # 0.4

    cmpg-double v11, v7, v9

    if-gez v11, :cond_2

    div-double v9, v7, v9

    goto :goto_2

    .line 301
    :cond_2
    const-wide/high16 v9, 0x4016000000000000L    # 5.5

    cmpl-double v9, v7, v9

    if-lez v9, :cond_3

    const-wide/high16 v9, 0x4018000000000000L    # 6.0

    sub-double/2addr v9, v7

    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    div-double/2addr v9, v11

    goto :goto_2

    :cond_3
    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    .line 302
    :goto_2
    int-to-double v11, v0

    const-wide v13, 0x3fb999999999999aL    # 0.1

    mul-double/2addr v11, v13

    const-wide v13, 0x3fd6666666666666L    # 0.35

    add-double/2addr v11, v13

    const-wide v15, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v11, v15

    mul-double/2addr v11, v7

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    const-wide v17, 0x3fd0a3d70a3d70a4L    # 0.26

    mul-double v11, v11, v17

    const-wide v17, 0x3fe7ae147ae147aeL    # 0.74

    add-double v11, v11, v17

    .line 303
    nop

    .line 304
    const-wide/16 v17, 0x0

    move v13, v4

    :goto_3
    array-length v14, v2

    if-ge v13, v14, :cond_5

    .line 305
    aget-wide v19, v2, v13

    mul-double v19, v19, v15

    mul-double v19, v19, v7

    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->sin(D)D

    move-result-wide v19

    if-nez v13, :cond_4

    const-wide v21, 0x3fd6666666666666L    # 0.35

    goto :goto_4

    :cond_4
    const-wide v21, 0x3fc999999999999aL    # 0.2

    :goto_4
    mul-double v19, v19, v21

    add-double v17, v17, v19

    .line 304
    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    .line 307
    :cond_5
    mul-double v17, v17, v9

    mul-double v17, v17, v11

    const-wide v7, 0x40c57c0000000000L    # 11000.0

    mul-double v7, v7, v17

    const-wide v9, 0x40db580000000000L    # 28000.0

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    const-wide v9, -0x3f24a80000000000L    # -28000.0

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    double-to-int v7, v7

    int-to-short v7, v7

    .line 308
    invoke-virtual {v5, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 309
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v7

    if-nez v7, :cond_6

    .line 310
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->position()I

    move-result v7

    invoke-virtual {v1, v3, v4, v7}, Ljava/io/FileOutputStream;->write([BII)V

    .line 311
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/ByteBuffer;

    .line 297
    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_1

    .line 314
    :cond_7
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    if-lez v0, :cond_8

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-virtual {v1, v3, v4, v0}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 315
    :cond_8
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_6

    .line 278
    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v1, v0

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 315
    :catchall_2
    move-exception v0

    .line 316
    :goto_6
    return-void
.end method

.method public static getActiveIndex(Landroid/content/Context;I)I
    .locals 2

    .line 134
    const/4 v0, 0x0

    if-gtz p1, :cond_0

    return v0

    .line 135
    :cond_0
    const-string v1, "music_index"

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    .line 136
    if-ltz p0, :cond_2

    if-lt p0, p1, :cond_1

    goto :goto_0

    .line 137
    :cond_1
    return p0

    .line 136
    :cond_2
    :goto_0
    return v0
.end method

.method public static getPlaylist(Landroid/content/Context;)Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lher/mod/ModMusic$TrackItem;",
            ">;"
        }
    .end annotation

    .line 86
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 87
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 88
    const-string v1, "music_playlist"

    const-string v2, ""

    invoke-static {p0, v1, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 89
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-nez v3, :cond_2

    .line 90
    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    move v7, v6

    :goto_0
    if-ge v7, v3, :cond_2

    aget-object v8, v1, v7

    .line 91
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_0

    goto :goto_2

    .line 92
    :cond_0
    const-string v9, "\\|"

    const/4 v10, -0x1

    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v8

    .line 93
    array-length v9, v8

    const/4 v10, 0x4

    if-lt v9, v10, :cond_1

    .line 94
    nop

    .line 95
    :try_start_0
    aget-object v9, v8, v4

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v9

    move v9, v6

    .line 96
    :goto_1
    new-instance v10, Lher/mod/ModMusic$TrackItem;

    aget-object v11, v8, v6

    const/4 v12, 0x1

    aget-object v12, v8, v12

    aget-object v8, v8, v5

    invoke-direct {v10, v11, v12, v8, v9}, Lher/mod/ModMusic$TrackItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 90
    :cond_1
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 100
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 101
    const-string v1, "music_title"

    const-string v3, "Night Lavender"

    invoke-static {p0, v1, v3}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 102
    const-string v7, "music_artist"

    const-string v8, "HerMax Ambient"

    invoke-static {p0, v7, v8}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 103
    const-string v9, "music_path"

    invoke-static {p0, v9, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 104
    invoke-static {p0}, Lher/mod/ModPrefs;->getMusicIcon(Landroid/content/Context;)I

    move-result v9

    .line 105
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_3

    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v10

    if-eqz v10, :cond_3

    .line 106
    new-instance v3, Lher/mod/ModMusic$TrackItem;

    invoke-direct {v3, v1, v7, v2, v9}, Lher/mod/ModMusic$TrackItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 108
    :cond_3
    new-instance v1, Lher/mod/ModMusic$TrackItem;

    const-string v2, "synth:0"

    invoke-direct {v1, v3, v8, v2, v6}, Lher/mod/ModMusic$TrackItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    new-instance v1, Lher/mod/ModMusic$TrackItem;

    const-string v2, "Duotone Lo-Fi"

    const-string v3, "synth:1"

    const-string v6, "Velvet Pulse"

    invoke-direct {v1, v6, v2, v3, v5}, Lher/mod/ModMusic$TrackItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    new-instance v1, Lher/mod/ModMusic$TrackItem;

    const-string v2, "Minimal Synth"

    const-string v3, "synth:2"

    const-string v5, "Dawn Violet"

    invoke-direct {v1, v5, v2, v3, v4}, Lher/mod/ModMusic$TrackItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    :goto_3
    invoke-static {p0, v0}, Lher/mod/ModMusic;->savePlaylist(Landroid/content/Context;Ljava/util/List;)V

    .line 114
    :cond_4
    return-object v0
.end method

.method public static iconIndexToGlyph(I)I
    .locals 0

    .line 66
    packed-switch p0, :pswitch_data_0

    .line 71
    const/4 p0, 0x1

    return p0

    .line 70
    :pswitch_0
    const/16 p0, 0xc

    return p0

    .line 69
    :pswitch_1
    const/16 p0, 0xb

    return p0

    .line 68
    :pswitch_2
    const/16 p0, 0xa

    return p0

    .line 67
    :pswitch_3
    const/16 p0, 0x9

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static iconName(I)Ljava/lang/String;
    .locals 0

    .line 76
    packed-switch p0, :pswitch_data_0

    .line 81
    const-string p0, "\u041d\u043e\u0442\u0430"

    return-object p0

    .line 80
    :pswitch_0
    const-string p0, "\u0421\u0435\u0440\u0434\u0446\u0435"

    return-object p0

    .line 79
    :pswitch_1
    const-string p0, "\u0418\u0441\u043a\u0440\u0430"

    return-object p0

    .line 78
    :pswitch_2
    const-string p0, "\u0412\u043e\u043b\u043d\u0430"

    return-object p0

    .line 77
    :pswitch_3
    const-string p0, "\u0412\u0438\u043d\u0438\u043b"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static importTrack(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 9

    .line 198
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 199
    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 200
    invoke-static {p0}, Lher/mod/ModMusic;->tracksDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 201
    new-instance v2, Ljava/io/File;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "track_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".audio"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 202
    new-instance v3, Ljava/io/File;

    const-string v4, "import.tmp"

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 203
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 204
    :try_start_1
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 205
    if-nez v1, :cond_2

    .line 232
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v1, :cond_1

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 205
    :cond_1
    return v0

    .line 206
    :cond_2
    const/16 v5, 0x4000

    :try_start_3
    new-array v5, v5, [B

    .line 208
    :goto_0
    invoke-virtual {v1, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_3

    .line 209
    invoke-virtual {v4, v5, v0, v6}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 211
    :cond_3
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->flush()V

    .line 212
    invoke-virtual {v3, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v5, :cond_5

    .line 232
    :try_start_4
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v1, :cond_4

    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 212
    :cond_4
    return v0

    .line 214
    :cond_5
    :try_start_6
    invoke-static {p0, p1}, Lher/mod/ModMusic;->resolveDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 215
    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_7

    .line 216
    const/16 v5, 0x2e

    invoke-virtual {p1, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    .line 217
    if-lez v5, :cond_6

    invoke-virtual {p1, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 218
    :cond_6
    goto :goto_1

    .line 219
    :cond_7
    const-string p1, "\u041c\u043e\u0439 \u0442\u0440\u0435\u043a"

    .line 222
    :goto_1
    invoke-static {p0}, Lher/mod/ModMusic;->getPlaylist(Landroid/content/Context;)Ljava/util/List;

    move-result-object v5

    .line 224
    new-instance v6, Lher/mod/ModMusic$TrackItem;

    const-string v7, "\u0422\u0440\u0435\u043a \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044f"

    .line 225
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0}, Lher/mod/ModPrefs;->getMusicIcon(Landroid/content/Context;)I

    move-result v8

    invoke-direct {v6, p1, v7, v2, v8}, Lher/mod/ModMusic$TrackItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 226
    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 227
    invoke-static {p0, v5}, Lher/mod/ModMusic;->savePlaylist(Landroid/content/Context;Ljava/util/List;)V

    .line 228
    const-string p1, "music_index"

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    const/4 v5, 0x1

    sub-int/2addr v2, v5

    invoke-static {p0, p1, v2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 229
    invoke-static {p0, v6}, Lher/mod/ModMusic;->syncActiveToLegacyPrefs(Landroid/content/Context;Lher/mod/ModMusic$TrackItem;)V

    const-string v6, "music_preview_url"

    const-string v7, ""

    invoke-static {p0, v6, v7}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lher/mod/ModMusicV2;->stopStream()V

    .line 230
    invoke-static {}, Lher/mod/ModMusic;->stop()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 231
    nop

    .line 232
    :try_start_7
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-eqz v1, :cond_8

    :try_start_8
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 231
    :cond_8
    return v5

    .line 203
    :catchall_0
    move-exception p0

    :try_start_9
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_a
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :catchall_2
    move-exception p0

    if-eqz v1, :cond_9

    :try_start_b
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    :try_start_c
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_3
    throw p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 232
    :catchall_4
    move-exception p0

    .line 233
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 234
    return v0
.end method

.method public static declared-synchronized isPlaying()Z
    .locals 4

    const-class v0, Lher/mod/ModMusic;

    monitor-enter v0

    .line 319
    :try_start_0
    sget-boolean v1, Lher/mod/ModMusic;->playing:Z

    if-eqz v1, :cond_0

    sget-object v1, Lher/mod/ModMusic;->player:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    invoke-static {v1}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_her_not_stream

    const-string v2, "music_preview_url"

    const-string v3, ""

    invoke-static {v1, v2, v3}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_her_not_stream

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_her_not_stream

    invoke-static {v1}, Lher/mod/ModMusicV2;->isStreamingUrl(Ljava/lang/String;)Z

    move-result v1

    goto :goto_0

    :cond_her_not_stream
    const/4 v1, 0x0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static synthetic lambda$createMusicCard$0(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Lher/mod/ModPrefs$Palette;Landroid/view/View;)V
    .locals 0

    .line 482
    const/4 p5, -0x1

    invoke-static {p0, p5}, Lher/mod/ModMusic;->stepTrack(Landroid/content/Context;I)V

    .line 483
    invoke-static {p0}, Lher/mod/ModMusic;->currentTrack(Landroid/content/Context;)Lher/mod/ModMusic$TrackItem;

    move-result-object p0

    .line 484
    iget-object p5, p0, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 485
    iget-object p1, p0, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 486
    new-instance p1, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget p2, p4, Lher/mod/ModPrefs$Palette;->accentSoft:I

    iget p4, p4, Lher/mod/ModPrefs$Palette;->accent:I

    iget p0, p0, Lher/mod/ModMusic$TrackItem;->iconIdx:I

    invoke-static {p0}, Lher/mod/ModMusic;->iconIndexToGlyph(I)I

    move-result p0

    invoke-direct {p1, p2, p4, p0}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    invoke-virtual {p3, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 487
    return-void
.end method

.method static synthetic lambda$createMusicCard$1(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Lher/mod/ModPrefs$Palette;Landroid/view/View;)V
    .locals 0

    .line 511
    const/4 p5, 0x1

    invoke-static {p0, p5}, Lher/mod/ModMusic;->stepTrack(Landroid/content/Context;I)V

    .line 512
    invoke-static {p0}, Lher/mod/ModMusic;->currentTrack(Landroid/content/Context;)Lher/mod/ModMusic$TrackItem;

    move-result-object p0

    .line 513
    iget-object p5, p0, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 514
    iget-object p1, p0, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 515
    new-instance p1, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget p2, p4, Lher/mod/ModPrefs$Palette;->accentSoft:I

    iget p4, p4, Lher/mod/ModPrefs$Palette;->accent:I

    iget p0, p0, Lher/mod/ModMusic$TrackItem;->iconIdx:I

    invoke-static {p0}, Lher/mod/ModMusic;->iconIndexToGlyph(I)I

    move-result p0

    invoke-direct {p1, p2, p4, p0}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    invoke-virtual {p3, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 516
    return-void
.end method

.method static synthetic lambda$createMusicCard$2(Landroid/content/Context;Landroid/view/View;Lher/mod/ModPrefs$Palette;Lher/mod/ModMusic$EqualizerBarsView;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 2

    .line 564
    invoke-static {p0}, Lher/mod/ModMusic;->togglePlay(Landroid/content/Context;)Z

    move-result p0

    .line 565
    new-instance p5, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget v0, p2, Lher/mod/ModPrefs$Palette;->accent:I

    iget p2, p2, Lher/mod/ModPrefs$Palette;->onAccent:I

    .line 566
    if-eqz p0, :cond_0

    const/4 v1, 0x3

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    invoke-direct {p5, v0, p2, v1}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    .line 565
    invoke-virtual {p1, p5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 567
    sget p1, Lher/mod/ModMusic;->animPhase:F

    invoke-virtual {p3, p0, p1}, Lher/mod/ModMusic$EqualizerBarsView;->setState(ZF)V

    .line 568
    sget-object p1, Lher/mod/ModMusic;->HANDLER:Landroid/os/Handler;

    invoke-virtual {p1, p4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 569
    if-eqz p0, :cond_1

    sget-object p0, Lher/mod/ModMusic;->HANDLER:Landroid/os/Handler;

    invoke-virtual {p0, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 570
    :cond_1
    return-void
.end method

.method static synthetic lambda$createMusicCard$3(Ljava/lang/Runnable;Landroid/view/View;)Z
    .locals 0

    .line 579
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 580
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$createPeerMusicCard$4(Ljava/lang/String;Landroid/content/Context;Landroid/view/View;)V
    .locals 3

    .line 678
    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    .line 679
    invoke-static {p0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://music.yandex.ru/search?text="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-direct {p2, v0, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 680
    const/high16 p0, 0x10000000

    invoke-virtual {p2, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 681
    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 682
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 683
    return-void
.end method

.method static synthetic lambda$createPeerMusicCard$5([ZLher/mod/ModMusic$EqualizerBarsView;[FLjava/lang/Runnable;Landroid/view/View;)V
    .locals 1

    .line 704
    const/4 p4, 0x0

    aget-boolean v0, p0, p4

    xor-int/lit8 v0, v0, 0x1

    aput-boolean v0, p0, p4

    .line 705
    aget-boolean v0, p0, p4

    aget p2, p2, p4

    invoke-virtual {p1, v0, p2}, Lher/mod/ModMusic$EqualizerBarsView;->setState(ZF)V

    .line 706
    sget-object p1, Lher/mod/ModMusic;->HANDLER:Landroid/os/Handler;

    invoke-virtual {p1, p3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 707
    aget-boolean p0, p0, p4

    if-eqz p0, :cond_0

    sget-object p0, Lher/mod/ModMusic;->HANDLER:Landroid/os/Handler;

    invoke-virtual {p0, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 708
    :cond_0
    return-void
.end method

.method public static declared-synchronized progressRatio()F
    .locals 4

    const-class v0, Lher/mod/ModMusic;

    monitor-enter v0

    .line 359
    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lher/mod/ModMusic;->player:Landroid/media/MediaPlayer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    monitor-exit v0

    return v1

    .line 360
    :cond_0
    :try_start_1
    sget-object v2, Lher/mod/ModMusic;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 361
    if-gtz v2, :cond_1

    monitor-exit v0

    return v1

    .line 362
    :cond_1
    :try_start_2
    sget-object v3, Lher/mod/ModMusic;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v3

    int-to-float v3, v3

    int-to-float v2, v2

    div-float/2addr v3, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return v1

    .line 363
    :catchall_0
    move-exception v2

    .line 364
    monitor-exit v0

    return v1
.end method

.method public static removeActiveTrack(Landroid/content/Context;)V
    .locals 6

    .line 178
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 179
    invoke-static {p0}, Lher/mod/ModMusic;->getPlaylist(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 180
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, v2, :cond_0

    return-void

    .line 181
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {p0, v1}, Lher/mod/ModMusic;->getActiveIndex(Landroid/content/Context;I)I

    move-result v1

    .line 182
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lher/mod/ModMusic$TrackItem;

    .line 183
    iget-object v4, v3, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    if-eqz v4, :cond_1

    iget-object v4, v3, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    const-string v5, "hermax_tracks"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 184
    :try_start_0
    new-instance v4, Ljava/io/File;

    iget-object v3, v3, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    .line 186
    :cond_1
    :goto_0
    invoke-static {p0, v0}, Lher/mod/ModMusic;->savePlaylist(Landroid/content/Context;Ljava/util/List;)V

    .line 187
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p0, v0}, Lher/mod/ModMusic;->selectTrack(Landroid/content/Context;I)V

    .line 188
    return-void
.end method

.method private static resolveAudioSource(Landroid/content/Context;)Ljava/io/File;
    .locals 7

    .line 249
    invoke-static {p0}, Lher/mod/ModMusic;->currentTrack(Landroid/content/Context;)Lher/mod/ModMusic$TrackItem;

    move-result-object v0

    .line 250
    iget-object v1, v0, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    const-string v2, "synth:"

    if-eqz v1, :cond_0

    iget-object v1, v0, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 251
    new-instance v1, Ljava/io/File;

    iget-object v3, v0, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 252
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x400

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    return-object v1

    .line 254
    :cond_0
    nop

    .line 255
    iget-object v1, v0, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, v0, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 256
    :try_start_0
    iget-object v0, v0, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 258
    :cond_1
    const/4 v0, 0x0

    :goto_0
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hermax_ambient_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".wav"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 259
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x2710

    cmp-long p0, v2, v4

    if-gez p0, :cond_3

    .line 260
    :cond_2
    invoke-static {v1, v0}, Lher/mod/ModMusic;->generateAmbientWav(Ljava/io/File;I)V

    .line 262
    :cond_3
    return-object v1
.end method

.method private static resolveDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 6

    .line 239
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 240
    if-eqz p0, :cond_2

    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 241
    const-string p1, "_display_name"

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    .line 242
    if-ltz p1, :cond_2

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 244
    if-eqz p0, :cond_0

    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 242
    :cond_0
    return-object p1

    .line 239
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_1

    :try_start_3
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1

    .line 244
    :cond_2
    if-eqz p0, :cond_3

    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    .line 245
    :cond_3
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static safeStr(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 130
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    const-string v0, "|"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static savePlaylist(Landroid/content/Context;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lher/mod/ModMusic$TrackItem;",
            ">;)V"
        }
    .end annotation

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 119
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lher/mod/ModMusic$TrackItem;

    .line 120
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_0

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 121
    :cond_0
    iget-object v2, v1, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    invoke-static {v2}, Lher/mod/ModMusic;->safeStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x7c

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v1, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    .line 122
    invoke-static {v4}, Lher/mod/ModMusic;->safeStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v1, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    .line 123
    invoke-static {v4}, Lher/mod/ModMusic;->safeStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v1, v1, Lher/mod/ModMusic$TrackItem;->iconIdx:I

    .line 124
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 125
    goto :goto_0

    .line 126
    :cond_1
    const-string p1, "music_playlist"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    return-void
.end method

.method public static selectTrack(Landroid/content/Context;I)V
    .locals 2

    .line 159
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 160
    invoke-static {p0}, Lher/mod/ModMusic;->getPlaylist(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 161
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 162
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr p1, v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr p1, v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr p1, v1

    .line 163
    const-string v1, "music_index"

    invoke-static {p0, v1, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 164
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lher/mod/ModMusic$TrackItem;

    invoke-static {p0, p1}, Lher/mod/ModMusic;->syncActiveToLegacyPrefs(Landroid/content/Context;Lher/mod/ModMusic$TrackItem;)V

    const-string p1, "music_preview_url"

    const-string v0, ""

    invoke-static {p0, p1, v0}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lher/mod/ModMusicV2;->stopStream()V

    .line 165
    invoke-static {}, Lher/mod/ModMusic;->isPlaying()Z

    move-result p1

    .line 166
    invoke-static {}, Lher/mod/ModMusic;->stop()V

    .line 167
    if-eqz p1, :cond_1

    invoke-static {p0}, Lher/mod/ModMusic;->togglePlay(Landroid/content/Context;)Z

    .line 168
    :cond_1
    return-void
.end method

.method public static stepTrack(Landroid/content/Context;I)V
    .locals 1

    .line 171
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 172
    invoke-static {p0}, Lher/mod/ModMusic;->getPlaylist(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 173
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p0, v0}, Lher/mod/ModMusic;->getActiveIndex(Landroid/content/Context;I)I

    move-result v0

    .line 174
    add-int/2addr v0, p1

    invoke-static {p0, v0}, Lher/mod/ModMusic;->selectTrack(Landroid/content/Context;I)V

    .line 175
    return-void
.end method

.method public static declared-synchronized stop()V
    .locals 2

    const-class v0, Lher/mod/ModMusic;

    monitor-enter v0

    .line 323
    const/4 v1, 0x0

    :try_start_0
    sput-boolean v1, Lher/mod/ModMusic;->playing:Z

    .line 324
    sget-object v1, Lher/mod/ModMusic;->player:Landroid/media/MediaPlayer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_1

    .line 326
    :try_start_1
    sget-object v1, Lher/mod/ModMusic;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lher/mod/ModMusic;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->stop()V

    .line 327
    :cond_0
    sget-object v1, Lher/mod/ModMusic;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 328
    :catchall_0
    move-exception v1

    :goto_0
    nop

    .line 329
    const/4 v1, 0x0

    :try_start_2
    sput-object v1, Lher/mod/ModMusic;->player:Landroid/media/MediaPlayer;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 331
    :cond_1
    monitor-exit v0

    return-void

    .line 322
    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static syncActiveToLegacyPrefs(Landroid/content/Context;Lher/mod/ModMusic$TrackItem;)V
    .locals 2

    .line 191
    const-string v0, "music_title"

    iget-object v1, p1, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    const-string v0, "music_artist"

    iget-object v1, p1, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    const-string v0, "music_path"

    iget-object v1, p1, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    const-string v0, "music_icon"

    iget p1, p1, Lher/mod/ModMusic$TrackItem;->iconIdx:I

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 195
    return-void
.end method

.method public static declared-synchronized togglePlay(Landroid/content/Context;)Z
    .locals 4

    const-class v0, Lher/mod/ModMusic;

    monitor-enter v0

    .line 334
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_her_local_play

    const-string v1, "music_preview_url"

    const-string v2, ""

    invoke-static {p0, v1, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_her_local_play

    const-string v2, "http://"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_her_stream_play

    const-string v2, "https://"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_her_local_play

    :cond_her_stream_play
    invoke-static {v1}, Lher/mod/ModMusicV2;->isStreamingUrl(Ljava/lang/String;)Z

    move-result v2

    invoke-static {}, Lher/mod/ModMusic;->stop()V

    const/4 v3, 0x0

    invoke-static {p0, v1, v3}, Lher/mod/ModMusicV2;->toggleStreamPreview(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    xor-int/lit8 v1, v2, 0x1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    monitor-exit v0

    return v1

    :cond_her_local_play
    :try_start_her_local
    sget-boolean v1, Lher/mod/ModMusic;->playing:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    sget-object v1, Lher/mod/ModMusic;->player:Landroid/media/MediaPlayer;
    :try_end_her_local
    .catchall {:try_start_her_local .. :try_end_her_local} :catchall_2

    if-eqz v1, :cond_0

    .line 335
    :try_start_1
    sget-object p0, Lher/mod/ModMusic;->player:Landroid/media/MediaPlayer;

    invoke-virtual {p0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 336
    :goto_0
    :try_start_2
    sput-boolean v2, Lher/mod/ModMusic;->playing:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 337
    monitor-exit v0

    return v2

    .line 340
    :cond_0
    :try_start_3
    sget-object v1, Lher/mod/ModMusic;->player:Landroid/media/MediaPlayer;

    const/4 v3, 0x1

    if-nez v1, :cond_1

    .line 341
    invoke-static {p0}, Lher/mod/ModMusic;->resolveAudioSource(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 342
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    .line 343
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 344
    invoke-virtual {v1, v3}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 345
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepare()V

    .line 346
    sput-object v1, Lher/mod/ModMusic;->player:Landroid/media/MediaPlayer;

    .line 348
    :cond_1
    sget-object p0, Lher/mod/ModMusic;->player:Landroid/media/MediaPlayer;

    invoke-virtual {p0}, Landroid/media/MediaPlayer;->start()V

    .line 349
    sput-boolean v3, Lher/mod/ModMusic;->playing:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 350
    monitor-exit v0

    return v3

    .line 351
    :catchall_1
    move-exception p0

    .line 352
    :try_start_4
    invoke-static {}, Lher/mod/ModMusic;->stop()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 353
    monitor-exit v0

    return v2

    .line 333
    :catchall_2
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static tracksDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 60
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "hermax_tracks"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 61
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 62
    :cond_0
    return-object v0
.end method

.method public static updateCurrentMeta(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3

    .line 147
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 148
    invoke-static {p0}, Lher/mod/ModMusic;->getPlaylist(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 149
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {p0, v1}, Lher/mod/ModMusic;->getActiveIndex(Landroid/content/Context;I)I

    move-result v1

    .line 150
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lher/mod/ModMusic$TrackItem;

    .line 151
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    .line 152
    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    .line 153
    :cond_1
    if-ltz p3, :cond_2

    rem-int/lit8 p3, p3, 0x5

    iput p3, v1, Lher/mod/ModMusic$TrackItem;->iconIdx:I

    .line 154
    :cond_2
    invoke-static {p0, v0}, Lher/mod/ModMusic;->savePlaylist(Landroid/content/Context;Ljava/util/List;)V

    .line 155
    invoke-static {p0, v1}, Lher/mod/ModMusic;->syncActiveToLegacyPrefs(Landroid/content/Context;Lher/mod/ModMusic$TrackItem;)V

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lher/mod/ModCloud;->uploadSelfStateAsync(Landroid/content/Context;Z)V

    .line 156
    return-void
.end method
