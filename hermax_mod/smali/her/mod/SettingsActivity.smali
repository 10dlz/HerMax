.class public Lher/mod/SettingsActivity;
.super Landroid/app/Activity;
.source "SettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/SettingsActivity$IntConsumer;,
        Lher/mod/SettingsActivity$BoolConsumer;,
        Lher/mod/SettingsActivity$StrConsumer;
    }
.end annotation


# static fields
.field private static final CAT_ALL:I = 0x0

.field private static final CAT_BADGES:I = 0x3

.field private static final CAT_LOOK:I = 0x1

.field private static final CAT_PRIVACY:I = 0x4

.field private static final CAT_PROFILE:I = 0x2

.field private static final CAT_SYSTEM:I = 0x5

.field private static final REQ_PICK_AUDIO:I = 0x1006

.field private static final REQ_PICK_FONT:I = 0x1005


# instance fields
.field private activeCategory:I

.field private cardsHost:Landroid/widget/LinearLayout;

.field private fontImportForNickOnly:Z

.field private gearSpinner:Lher/mod/DuotoneUI$GearSpinnerView;

.field private musicHost:Landroid/widget/LinearLayout;

.field private nickPreviewHost:Landroid/widget/LinearLayout;

.field private pal:Lher/mod/ModPrefs$Palette;

.field private previewHost:Landroid/widget/FrameLayout;

.field private rootContent:Landroid/widget/LinearLayout;

.field private scrollView:Landroid/widget/ScrollView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 54
    const/4 v0, 0x0

    iput v0, p0, Lher/mod/SettingsActivity;->activeCategory:I

    return-void
.end method

.method private addFontChip(Landroid/widget/LinearLayout;IZ)V
    .locals 4

    .line 503
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 504
    invoke-static {p2}, Lher/mod/ModFonts;->presetName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 505
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 506
    const/high16 v1, 0x41480000    # 12.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 507
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    if-eqz p3, :cond_0

    const/16 v2, 0x2bc

    goto :goto_0

    :cond_0
    const/16 v2, 0x1f4

    :goto_0
    invoke-static {p0, v1, v2}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 508
    iget-object v1, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz p3, :cond_1

    iget v1, v1, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_1

    :cond_1
    iget v1, v1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 509
    if-eqz p3, :cond_2

    iget-object p3, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget p3, p3, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_2

    :cond_2
    iget-object p3, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget p3, p3, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_2
    invoke-static {p0, p3}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 510
    const/high16 p3, 0x41000000    # 8.0f

    invoke-static {p0, p3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, p3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 511
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {p3, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 512
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 513
    invoke-static {v0}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 514
    new-instance p3, Lher/mod/SettingsActivity$$ExternalSyntheticLambda19;

    invoke-direct {p3, p0, p2}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda19;-><init>(Lher/mod/SettingsActivity;I)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 524
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 525
    return-void
.end method

.method private badgeChip(Ljava/lang/String;IZ)Landroid/widget/LinearLayout;
    .locals 5

    .line 918
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 919
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 920
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 921
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 922
    iget-object v1, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz p3, :cond_0

    iget v1, v1, Lher/mod/ModPrefs$Palette;->accentSoft:I

    goto :goto_0

    :cond_0
    iget v1, v1, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_0
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 923
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 925
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 926
    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 927
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 928
    new-instance v2, Lher/mod/DuotoneUI$ScallopedDrawable;

    .line 929
    iget-object v3, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz p3, :cond_1

    iget v3, v3, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_1

    :cond_1
    iget v3, v3, Lher/mod/ModPrefs$Palette;->inkMuted:I

    .line 930
    :goto_1
    iget-object v4, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz p3, :cond_2

    iget v4, v4, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_2

    :cond_2
    iget v4, v4, Lher/mod/ModPrefs$Palette;->surface:I

    :goto_2
    invoke-direct {v2, v3, v4, p2}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    .line 928
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 932
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 933
    const/4 p2, 0x6

    const/4 v1, 0x1

    invoke-static {p0, p2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 935
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 936
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 937
    const/high16 p1, 0x41300000    # 11.0f

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 938
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 939
    iget-object p1, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz p3, :cond_3

    iget p1, p1, Lher/mod/ModPrefs$Palette;->ink:I

    goto :goto_3

    :cond_3
    iget p1, p1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_3
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 940
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    if-eqz p3, :cond_4

    const/16 p3, 0x2bc

    goto :goto_4

    :cond_4
    const/16 p3, 0x1f4

    :goto_4
    invoke-static {p0, p1, p3}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 941
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 942
    return-object v0
.end method

.method private buildBadgesAndNickCard()Landroid/widget/LinearLayout;
    .locals 17

    .line 672
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 675
    const-string v6, ".ttf"

    const-string v7, "\u041f\u043b\u0430\u0448\u043a\u0430"

    const-string v2, "\u041e\u0431\u044b\u0447\u043d\u044b\u0439"

    const-string v3, "Mono"

    const-string v4, "Serif"

    const-string v5, "Soft"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v2

    .line 676
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getNickStyle(Landroid/content/Context;)I

    move-result v3

    .line 677
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 678
    const-string v5, "\u0428\u0440\u0438\u0444\u0442 \u0438 \u0441\u0442\u0438\u043b\u044c \u0432\u0430\u0448\u0435\u0433\u043e \u043d\u0438\u043a\u0430"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 679
    iget-object v5, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v5, v5, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 680
    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 681
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v6, 0x258

    invoke-static {v0, v5, v6}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 682
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 683
    const/4 v4, 0x1

    const/16 v5, 0x8

    invoke-static {v0, v4, v5}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 685
    new-instance v7, Landroid/widget/HorizontalScrollView;

    invoke-direct {v7, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 686
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 687
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 688
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 689
    move v10, v8

    :goto_0
    const/high16 v12, 0x41400000    # 12.0f

    const/4 v13, 0x6

    if-ge v10, v13, :cond_5

    .line 690
    nop

    .line 691
    if-ne v3, v10, :cond_0

    move v14, v4

    goto :goto_1

    :cond_0
    move v14, v8

    .line 692
    :goto_1
    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 693
    aget-object v11, v2, v10

    invoke-virtual {v15, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 694
    const/high16 v11, 0x41480000    # 12.5f

    invoke-virtual {v15, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 695
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    if-eqz v14, :cond_1

    const/16 v5, 0x2bc

    goto :goto_2

    :cond_1
    const/16 v16, 0x1f4

    move/from16 v5, v16

    :goto_2
    invoke-static {v0, v11, v5}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 696
    iget-object v5, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v14, :cond_2

    iget v5, v5, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_3

    :cond_2
    iget v5, v5, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_3
    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 697
    iget-object v5, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v14, :cond_3

    iget v5, v5, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_4

    :cond_3
    iget v5, v5, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_4
    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 698
    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v15, v5, v14, v12, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 699
    invoke-static {v15}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 700
    new-instance v5, Lher/mod/SettingsActivity$$ExternalSyntheticLambda35;

    invoke-direct {v5, v0, v10}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda35;-><init>(Lher/mod/SettingsActivity;I)V

    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 711
    invoke-virtual {v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 712
    const/4 v5, 0x5

    if-ge v10, v5, :cond_4

    invoke-static {v0, v13, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 689
    :cond_4
    add-int/lit8 v10, v10, 0x1

    const/16 v5, 0x8

    goto :goto_0

    .line 714
    :cond_5
    invoke-virtual {v7, v9}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 715
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 716
    const/16 v2, 0xa

    invoke-static {v0, v4, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 718
    nop

    .line 720
    const-string v3, "nick_bold"

    invoke-static {v0, v3, v8}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    new-instance v5, Lher/mod/SettingsActivity$$ExternalSyntheticLambda36;

    invoke-direct {v5, v0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda36;-><init>(Lher/mod/SettingsActivity;)V

    .line 718
    const-string v7, "\u0416\u0438\u0440\u043d\u044b\u0439 \u0430\u043a\u0446\u0435\u043d\u0442 \u043d\u0438\u043a\u0430"

    const-string v9, "\u0412\u044b\u0434\u0435\u043b\u044f\u0435\u0442 \u0432\u0430\u0448 \u043d\u0438\u043a \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435 \u0438 \u043f\u0430\u043d\u0435\u043b\u044f\u0445"

    invoke-direct {v0, v7, v9, v3, v5}, Lher/mod/SettingsActivity;->buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 726
    const/16 v3, 0xe

    invoke-static {v0, v4, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 729
    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v9

    .line 730
    invoke-static {v0, v9, v10, v4}, Lher/mod/ModBadges;->getBadgesForUser(Landroid/content/Context;JZ)I

    move-result v5

    .line 732
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 733
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 734
    const/16 v11, 0x10

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 735
    iget-object v11, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v11, v11, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    const/high16 v14, 0x41800000    # 16.0f

    invoke-static {v0, v11, v14}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 736
    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v14, 0x41200000    # 10.0f

    invoke-static {v0, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v7, v11, v15, v3, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 738
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 739
    const-wide/16 v14, 0x0

    cmp-long v11, v9, v14

    if-lez v11, :cond_6

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "\u0412\u0430\u0448 MAX ID: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    goto :goto_5

    :cond_6
    const-string v14, "\u0412\u0430\u0448 MAX ID \u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0438\u0442\u0441\u044f \u043f\u043e\u0441\u043b\u0435 \u043e\u0442\u043a\u0440\u044b\u0442\u0438\u044f \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    :goto_5
    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 740
    iget-object v14, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v14, v14, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 741
    const/high16 v14, 0x41500000    # 13.0f

    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 742
    sget-object v14, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-static {v0, v14, v6}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 743
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v6, v8, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 744
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 746
    if-lez v11, :cond_7

    .line 747
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 748
    const-string v6, "\u041a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 749
    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 750
    iget-object v6, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v6, v6, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 751
    iget-object v6, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v6, v6, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v0, v6}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 752
    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v3, v6, v14, v15, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 753
    new-instance v6, Lher/mod/SettingsActivity$$ExternalSyntheticLambda37;

    invoke-direct {v6, v0, v9, v10}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda37;-><init>(Lher/mod/SettingsActivity;J)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 755
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 757
    :cond_7
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0, v4, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v3, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    invoke-static {v0, v3}, Lher/mod/ModStudioExt;->buildBadgeRefreshHintCard(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 759
    invoke-static {v0, v4, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 760
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 761
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 762
    and-int/lit8 v6, v5, 0x1

    if-eqz v6, :cond_8

    move v6, v4

    goto :goto_6

    :cond_8
    move v6, v8

    :goto_6
    const-string v7, "HerMax"

    invoke-direct {v0, v7, v8, v6}, Lher/mod/SettingsActivity;->badgeChip(Ljava/lang/String;IZ)Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 763
    invoke-static {v0, v13, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 764
    and-int/lit8 v6, v5, 0x2

    if-eqz v6, :cond_9

    move v6, v4

    goto :goto_7

    :cond_9
    move v6, v8

    :goto_7
    const-string v7, "\u0413\u0430\u043b\u043e\u0447\u043a\u0430"

    const/16 v9, 0xd

    invoke-direct {v0, v7, v9, v6}, Lher/mod/SettingsActivity;->badgeChip(Ljava/lang/String;IZ)Landroid/widget/LinearLayout;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 765
    invoke-static {v0, v13, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 766
    const/4 v6, 0x4

    and-int/2addr v5, v6

    if-eqz v5, :cond_a

    move v5, v4

    goto :goto_8

    :cond_a
    move v5, v8

    :goto_8
    const-string v9, "\u0414\u0440\u0443\u0433 \u0440\u0430\u0437\u0440\u0430\u0431\u0430"

    const/16 v10, 0xe

    invoke-direct {v0, v9, v10, v5}, Lher/mod/SettingsActivity;->badgeChip(Ljava/lang/String;IZ)Landroid/widget/LinearLayout;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 767
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 769
    const/16 v3, 0xc

    invoke-static {v0, v4, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 770
    const-string v5, "\u041a\u043e\u0434 \u043e\u0442 \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0430: HMX1-..."

    const-string v9, ""

    invoke-direct {v0, v5, v9}, Lher/mod/SettingsActivity;->makeInput(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v5

    .line 771
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 772
    const/16 v10, 0x8

    invoke-static {v0, v4, v10}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 774
    iget-object v10, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v10, v10, Lher/mod/ModPrefs$Palette;->accent:I

    iget-object v11, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v11, v11, Lher/mod/ModPrefs$Palette;->onAccent:I

    const-string v13, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0437\u043d\u0430\u0447\u043e\u043a"

    invoke-direct {v0, v13, v10, v11}, Lher/mod/SettingsActivity;->pillActionButton(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    .line 776
    new-instance v11, Lher/mod/SettingsActivity$$ExternalSyntheticLambda38;

    invoke-direct {v11, v0, v5}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda38;-><init>(Lher/mod/SettingsActivity;Landroid/widget/EditText;)V

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 789
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 791
    invoke-static {v0, v4, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 792
    nop

    .line 794
    const-string v3, "badge_show_hermax"

    invoke-static {v0, v3, v4}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    new-instance v5, Lher/mod/SettingsActivity$$ExternalSyntheticLambda39;

    invoke-direct {v5, v0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda39;-><init>(Lher/mod/SettingsActivity;)V

    .line 792
    const-string v10, "\u0417\u043d\u0430\u0447\u043e\u043a HerMax \u0437\u0430 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443"

    const-string v11, "\u041f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c \u0432\u043e\u043b\u043d\u0438\u0441\u0442\u044b\u0439 \u0431\u0435\u0439\u0434\u0436 HerMax \u0443 \u0432\u0430\u0441 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435"

    invoke-direct {v0, v10, v11, v3, v5}, Lher/mod/SettingsActivity;->buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 799
    invoke-static {v0, v4, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 800
    nop

    .line 801
    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->getKnownPeerCount(Landroid/content/Context;)I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u0412\u0430\u0448\u0438 \u0437\u043d\u0430\u0447\u043a\u0438, \u0440\u0430\u043c\u043a\u0430 \u0438 \u043c\u0443\u0437\u044b\u043a\u0430 \u0432\u0438\u0434\u043d\u044b \u0432\u0441\u0435\u043c \u0441 \u043c\u043e\u0434\u043e\u043c \u2022 \u041d\u0430\u0439\u0434\u0435\u043d\u043e: "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 802
    const-string v5, "badge_peer_tag"

    invoke-static {v0, v5, v4}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v5

    new-instance v10, Lher/mod/SettingsActivity$$ExternalSyntheticLambda40;

    invoke-direct {v10, v0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda40;-><init>(Lher/mod/SettingsActivity;)V

    .line 800
    const-string v11, "\u0410\u0432\u0442\u043e-\u0441\u0438\u043d\u0445\u0440\u043e\u043d\u0438\u0437\u0430\u0446\u0438\u044f HerMax"

    invoke-direct {v0, v11, v3, v5, v10}, Lher/mod/SettingsActivity;->buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 805
    invoke-static {v0, v4, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 806
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 807
    const-string v5, "\u0413\u0430\u043b\u043e\u0447\u043a\u0443 \u0438 \u0441\u0442\u0430\u0442\u0443\u0441 \u0434\u0440\u0443\u0433\u0430 \u0432\u044b\u0434\u0430\u0451\u0442 \u0442\u043e\u043b\u044c\u043a\u043e \u0441\u043e\u0437\u0434\u0430\u0442\u0435\u043b\u044c \u043c\u043e\u0434\u0430 \u043f\u043e \u043f\u0440\u0438\u0432\u044f\u0437\u043a\u0435 \u043a MAX ID."

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 808
    iget-object v5, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v5, v5, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 809
    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 810
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 813
    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->isDeveloper(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 814
    const/16 v3, 0xe

    invoke-static {v0, v4, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 815
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 816
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 817
    iget-object v5, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v5, v5, Lher/mod/ModPrefs$Palette;->accentSoft:I

    const/high16 v10, 0x41900000    # 18.0f

    invoke-static {v0, v5, v10}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 818
    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v3, v5, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 820
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 821
    const-string v10, "\u041f\u0430\u043d\u0435\u043b\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u0435\u043b\u044f (ID 130431202)"

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 822
    iget-object v10, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v10, v10, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 823
    const/high16 v10, 0x41580000    # 13.5f

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 824
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v11, 0x2bc

    invoke-static {v0, v10, v11}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 825
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 826
    const/16 v5, 0x8

    invoke-static {v0, v4, v5}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 828
    const-string v10, "MAX ID \u043f\u043e\u043b\u0443\u0447\u0430\u0442\u0435\u043b\u044f"

    invoke-direct {v0, v10, v9}, Lher/mod/SettingsActivity;->makeInput(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v9

    .line 829
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 830
    invoke-static {v0, v4, v5}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 832
    const/4 v5, 0x2

    filled-new-array {v5}, [I

    move-result-object v10

    .line 833
    const-string v11, "\u0414\u0440\u0443\u0433"

    const-string v12, "\u0412\u0441\u0435 (7)"

    filled-new-array {v7, v11, v12}, [Ljava/lang/String;

    move-result-object v7

    .line 834
    const/4 v11, 0x7

    filled-new-array {v5, v6, v11}, [I

    move-result-object v5

    .line 835
    new-instance v6, Lher/mod/SettingsActivity$$ExternalSyntheticLambda41;

    invoke-direct {v6, v10, v5}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda41;-><init>([I[I)V

    const-string v5, "\u041d\u0430\u0431\u043e\u0440 \u0437\u043d\u0430\u0447\u043a\u043e\u0432"

    invoke-direct {v0, v5, v7, v8, v6}, Lher/mod/SettingsActivity;->buildSegmentedRow(Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$IntConsumer;)Landroid/widget/LinearLayout;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 836
    invoke-static {v0, v4, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 838
    iget-object v2, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->accent:I

    iget-object v4, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v4, v4, Lher/mod/ModPrefs$Palette;->onAccent:I

    const-string v5, "\u0421\u043e\u0437\u0434\u0430\u0442\u044c \u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043a\u043e\u0434"

    invoke-direct {v0, v5, v2, v4}, Lher/mod/SettingsActivity;->pillActionButton(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 840
    new-instance v4, Lher/mod/SettingsActivity$$ExternalSyntheticLambda42;

    invoke-direct {v4, v0, v9, v10}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda42;-><init>(Lher/mod/SettingsActivity;Landroid/widget/EditText;[I)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 853
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 854
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 856
    :cond_b
    return-object v1
.end method

.method private buildBehaviorAndVpnCard()Landroid/widget/LinearLayout;
    .locals 8

    .line 946
    invoke-direct {p0}, Lher/mod/SettingsActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 947
    nop

    .line 949
    const-string v1, "bypass_vpn"

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    new-instance v3, Lher/mod/SettingsActivity$$ExternalSyntheticLambda27;

    invoke-direct {v3, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda27;-><init>(Lher/mod/SettingsActivity;)V

    .line 947
    const-string v4, "\u041e\u0431\u0445\u043e\u0434 \u0434\u0435\u0442\u0435\u043a\u0442\u0430 VPN"

    const-string v5, "\u0421\u043d\u0438\u043c\u0430\u0435\u0442 \u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u043a\u0443 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0439 \u0438 \u0437\u0432\u043e\u043d\u043a\u043e\u0432 \u043f\u0440\u0438 \u0432\u043a\u043b\u044e\u0447\u0451\u043d\u043d\u043e\u043c VPN"

    invoke-direct {p0, v4, v5, v1, v3}, Lher/mod/SettingsActivity;->buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 952
    const/16 v1, 0xc

    invoke-static {p0, v2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 953
    nop

    .line 955
    const-string v3, "confirm_call"

    const/4 v4, 0x0

    invoke-static {p0, v3, v4}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    new-instance v5, Lher/mod/SettingsActivity$$ExternalSyntheticLambda28;

    invoke-direct {v5, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda28;-><init>(Lher/mod/SettingsActivity;)V

    .line 953
    const-string v6, "\u041f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0430\u0442\u044c \u0437\u0432\u043e\u043d\u043e\u043a"

    const-string v7, "\u0417\u0430\u0449\u0438\u0442\u0430 \u043e\u0442 \u0441\u043b\u0443\u0447\u0430\u0439\u043d\u043e\u0433\u043e \u0437\u0432\u043e\u043d\u043a\u0430 \u0432 \u0447\u0430\u0442\u0435 \u0438 \u043f\u0440\u043e\u0444\u0438\u043b\u0435"

    invoke-direct {p0, v6, v7, v3, v5}, Lher/mod/SettingsActivity;->buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 958
    invoke-static {p0, v2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 959
    nop

    .line 961
    const-string v3, "hide_phone"

    invoke-static {p0, v3, v4}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    new-instance v5, Lher/mod/SettingsActivity$$ExternalSyntheticLambda29;

    invoke-direct {v5, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda29;-><init>(Lher/mod/SettingsActivity;)V

    .line 959
    const-string v6, "\u0421\u043a\u0440\u044b\u0442\u044c \u043d\u043e\u043c\u0435\u0440 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    const-string v7, "\u041c\u0430\u0441\u043a\u0438\u0440\u0443\u0435\u0442 \u043d\u043e\u043c\u0435\u0440 \u0442\u043e\u0447\u043a\u0430\u043c\u0438 \u0434\u043b\u044f \u0431\u0435\u0437\u043e\u043f\u0430\u0441\u043d\u044b\u0445 \u0441\u043a\u0440\u0438\u043d\u043e\u0432 \u0438 \u0432\u0438\u0434\u0435\u043e"

    invoke-direct {p0, v6, v7, v3, v5}, Lher/mod/SettingsActivity;->buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 967
    invoke-static {p0, v2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 968
    invoke-static {p0}, Lher/mod/ModStreaks;->countActiveStreaks(Landroid/content/Context;)I

    move-result v3

    .line 969
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041e\u0442 3 \u0434\u043d\u0435\u0439 \u043f\u043e\u0434\u0440\u044f\u0434 \u2022 \u0410\u043a\u0442\u0438\u0432\u043d\u044b\u0445: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 971
    const-string v5, "streaks_enabled"

    invoke-static {p0, v5, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v5

    new-instance v6, Lher/mod/SettingsActivity$$ExternalSyntheticLambda30;

    invoke-direct {v6, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda30;-><init>(Lher/mod/SettingsActivity;)V

    .line 969
    const-string v7, "\u041e\u0433\u043e\u043d\u044c\u043a\u0438-\u0441\u0435\u0440\u0438\u0438 (\u043b\u0438\u0447\u043d\u044b\u0435 \u0447\u0430\u0442\u044b)"

    invoke-direct {p0, v7, v3, v5, v6}, Lher/mod/SettingsActivity;->buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 976
    invoke-static {p0, v2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 977
    nop

    .line 979
    const-string v3, "hide_calls"

    invoke-static {p0, v3, v4}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    new-instance v5, Lher/mod/SettingsActivity$$ExternalSyntheticLambda31;

    invoke-direct {v5, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda31;-><init>(Lher/mod/SettingsActivity;)V

    .line 977
    const-string v6, "\u0421\u043a\u0440\u044b\u0442\u044c \u043a\u043d\u043e\u043f\u043a\u0438 \u0437\u0432\u043e\u043d\u043a\u043e\u0432 \u0432 \u0447\u0430\u0442\u0435"

    const-string v7, "\u0427\u0438\u0441\u0442\u0430\u044f \u0448\u0430\u043f\u043a\u0430 \u0434\u0438\u0430\u043b\u043e\u0433\u0430"

    invoke-direct {p0, v6, v7, v3, v5}, Lher/mod/SettingsActivity;->buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 984
    invoke-static {p0, v2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 985
    nop

    .line 987
    const-string v3, "hide_typing"

    invoke-static {p0, v3, v4}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    new-instance v4, Lher/mod/SettingsActivity$$ExternalSyntheticLambda32;

    invoke-direct {v4, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda32;-><init>(Lher/mod/SettingsActivity;)V

    .line 985
    const-string v5, "\u0421\u043a\u0440\u044b\u0442\u044c \u0441\u0442\u0430\u0442\u0443\u0441 \u00ab\u043f\u0435\u0447\u0430\u0442\u0430\u0435\u0442\u00bb"

    const-string v6, "\u041d\u0435 \u043f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c \u043d\u0430\u0431\u043e\u0440 \u0442\u0435\u043a\u0441\u0442\u0430"

    invoke-direct {p0, v5, v6, v3, v4}, Lher/mod/SettingsActivity;->buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 990
    invoke-static {p0, v2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 991
    nop

    .line 993
    const-string v3, "noread"

    invoke-static {p0, v3}, Lher/mod/ModPrefs;->getModFlag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    new-instance v4, Lher/mod/SettingsActivity$$ExternalSyntheticLambda33;

    invoke-direct {v4, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda33;-><init>(Lher/mod/SettingsActivity;)V

    .line 991
    const-string v5, "\u041d\u0435 \u0447\u0438\u0442\u0430\u0442\u044c \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f"

    const-string v6, "\u0421\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a \u043d\u0435 \u0443\u0432\u0438\u0434\u0438\u0442 \u043f\u0440\u043e\u0447\u0442\u0435\u043d\u0438\u0435"

    invoke-direct {p0, v5, v6, v3, v4}, Lher/mod/SettingsActivity;->buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 996
    invoke-static {p0, v2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 997
    nop

    .line 999
    const-string v1, "offline"

    invoke-static {p0, v1}, Lher/mod/ModPrefs;->getModFlag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    new-instance v2, Lher/mod/SettingsActivity$$ExternalSyntheticLambda34;

    invoke-direct {v2, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda34;-><init>(Lher/mod/SettingsActivity;)V

    .line 997
    const-string v3, "\u041e\u0444\u0444\u043b\u0430\u0439\u043d-\u0440\u0435\u0436\u0438\u043c"

    const-string v4, "\u0421\u043a\u0440\u044b\u0432\u0430\u0442\u044c \u0441\u0442\u0430\u0442\u0443\u0441 \u00ab\u0432 \u0441\u0435\u0442\u0438\u00bb"

    invoke-direct {p0, v3, v4, v1, v2}, Lher/mod/SettingsActivity;->buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1003
    return-object v0
.end method

.method private buildCategoryTabs()Landroid/widget/HorizontalScrollView;
    .locals 11

    .line 185
    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 186
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 188
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 189
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 190
    const-string v7, "VPN \u0438 \u041f\u0440\u0438\u0432\u0430\u0442"

    const-string v8, "\u0421\u0438\u0441\u0442\u0435\u043c\u0430"

    const-string v3, "\u0412\u0441\u0451"

    const-string v4, "\u0422\u0435\u043c\u044b"

    const-string v5, "\u041c\u0443\u0437\u044b\u043a\u0430"

    const-string v6, "\u0417\u043d\u0430\u0447\u043a\u0438"

    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object v3

    .line 194
    move v4, v1

    :goto_0
    const/4 v5, 0x6

    if-ge v4, v5, :cond_5

    .line 195
    nop

    .line 196
    iget v5, p0, Lher/mod/SettingsActivity;->activeCategory:I

    const/4 v6, 0x1

    if-ne v5, v4, :cond_0

    move v5, v6

    goto :goto_1

    :cond_0
    move v5, v1

    .line 197
    :goto_1
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 198
    aget-object v8, v3, v4

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 199
    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 200
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    if-eqz v5, :cond_1

    const/16 v9, 0x2bc

    goto :goto_2

    :cond_1
    const/16 v9, 0x1f4

    :goto_2
    invoke-static {p0, v8, v9}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 201
    iget-object v8, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v5, :cond_2

    iget v8, v8, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_3

    :cond_2
    iget v8, v8, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_3
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 202
    if-eqz v5, :cond_3

    iget-object v5, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v5, v5, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_4

    :cond_3
    iget-object v5, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v5, v5, Lher/mod/ModPrefs$Palette;->surface:I

    :goto_4
    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 203
    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {p0, v9}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v9}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v7, v8, v10, v5, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 204
    invoke-static {v7}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 205
    new-instance v5, Lher/mod/SettingsActivity$$ExternalSyntheticLambda20;

    invoke-direct {v5, p0, v4}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda20;-><init>(Lher/mod/SettingsActivity;I)V

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 210
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    const/4 v5, 0x5

    if-ge v4, v5, :cond_4

    const/16 v5, 0x8

    invoke-static {p0, v5, v6}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 194
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 213
    :cond_5
    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 214
    return-object v0
.end method

.method private buildFontsCard()Landroid/widget/LinearLayout;
    .locals 12

    .line 452
    invoke-direct {p0}, Lher/mod/SettingsActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v7

    .line 453
    invoke-static {p0}, Lher/mod/ModPrefs;->getFontPreset(Landroid/content/Context;)I

    move-result v0

    .line 455
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 456
    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 457
    move v2, v8

    :goto_0
    const/4 v3, 0x3

    const/16 v4, 0x8

    const/4 v9, 0x1

    if-ge v2, v3, :cond_2

    .line 458
    if-ne v0, v2, :cond_0

    move v3, v9

    goto :goto_1

    :cond_0
    move v3, v8

    :goto_1
    invoke-direct {p0, v1, v2, v3}, Lher/mod/SettingsActivity;->addFontChip(Landroid/widget/LinearLayout;IZ)V

    .line 459
    const/4 v3, 0x2

    if-ge v2, v3, :cond_1

    invoke-static {p0, v4, v9}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 457
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 461
    :cond_2
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 462
    invoke-static {p0, v9, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 464
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 465
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 466
    nop

    :goto_2
    const/4 v2, 0x6

    const/4 v10, 0x5

    if-ge v3, v2, :cond_5

    .line 467
    if-ne v0, v3, :cond_3

    move v2, v9

    goto :goto_3

    :cond_3
    move v2, v8

    :goto_3
    invoke-direct {p0, v1, v3, v2}, Lher/mod/SettingsActivity;->addFontChip(Landroid/widget/LinearLayout;IZ)V

    .line 468
    if-ge v3, v10, :cond_4

    invoke-static {p0, v4, v9}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 466
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 470
    :cond_5
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 472
    const/16 v11, 0xe

    invoke-static {p0, v9, v11}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 473
    nop

    .line 474
    invoke-static {p0}, Lher/mod/ModPrefs;->getFontScale(Landroid/content/Context;)I

    move-result v4

    new-instance v6, Lher/mod/SettingsActivity$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda3;-><init>(Lher/mod/SettingsActivity;)V

    .line 473
    const-string v1, "\u041c\u0430\u0441\u0448\u0442\u0430\u0431 \u0442\u0435\u043a\u0441\u0442\u0430"

    const/16 v2, 0x50

    const/16 v3, 0x82

    const-string v5, "%"

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lher/mod/SettingsActivity;->buildSliderRow(Ljava/lang/String;IIILjava/lang/String;Lher/mod/SettingsActivity$IntConsumer;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 479
    const/16 v0, 0xc

    invoke-static {p0, v9, v0}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 480
    const/16 v0, 0x258

    const/16 v1, 0x2bc

    const/16 v2, 0x190

    const/16 v3, 0x1f4

    filled-new-array {v8, v2, v3, v0, v1}, [I

    move-result-object v0

    .line 481
    const-string v1, "600"

    const-string v2, "700"

    const-string v3, "\u0410\u0432\u0442\u043e"

    const-string v4, "400"

    const-string v5, "500"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 482
    invoke-static {p0}, Lher/mod/ModPrefs;->getFontWeight(Landroid/content/Context;)I

    move-result v2

    .line 483
    nop

    .line 484
    move v3, v8

    :goto_4
    if-ge v8, v10, :cond_7

    aget v4, v0, v8

    if-ne v4, v2, :cond_6

    move v3, v8

    :cond_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 485
    :cond_7
    new-instance v2, Lher/mod/SettingsActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda4;-><init>(Lher/mod/SettingsActivity;[I)V

    const-string v0, "\u0422\u043e\u043b\u0449\u0438\u043d\u0430 \u0448\u0440\u0438\u0444\u0442\u0430"

    invoke-direct {p0, v0, v1, v3, v2}, Lher/mod/SettingsActivity;->buildSegmentedRow(Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$IntConsumer;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 491
    invoke-static {p0, v9, v11}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 492
    iget-object v0, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v0, v0, Lher/mod/ModPrefs$Palette;->accentSoft:I

    iget-object v1, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v1, v1, Lher/mod/ModPrefs$Palette;->accent:I

    const-string v2, "\u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c .ttf / .otf \u0448\u0440\u0438\u0444\u0442"

    invoke-direct {p0, v2, v0, v1}, Lher/mod/SettingsActivity;->pillActionButton(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 494
    new-instance v1, Lher/mod/SettingsActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda5;-><init>(Lher/mod/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 498
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 499
    return-object v7
.end method

.method private buildFramesCard()Landroid/widget/LinearLayout;
    .locals 16

    .line 860
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 861
    nop

    .line 863
    const-string v2, "frames_enabled"

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    new-instance v4, Lher/mod/SettingsActivity$$ExternalSyntheticLambda14;

    invoke-direct {v4, v0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda14;-><init>(Lher/mod/SettingsActivity;)V

    .line 861
    const-string v5, "\u041f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c \u0440\u0430\u043c\u043a\u0438 \u0430\u0432\u0430\u0442\u0430\u0440\u043e\u0432"

    const-string v6, "\u0420\u0430\u043c\u043a\u0438 \u0432\u043e\u043a\u0440\u0443\u0433 \u0430\u0432\u0430\u0442\u0430\u0440\u043e\u0432 \u0432 \u0447\u0430\u0442\u0430\u0445, \u043f\u0440\u043e\u0444\u0438\u043b\u044f\u0445 \u0438 \u0433\u0440\u0443\u043f\u043f\u0430\u0445"

    invoke-direct {v0, v5, v6, v2, v4}, Lher/mod/SettingsActivity;->buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 869
    const/16 v2, 0xc

    invoke-static {v0, v3, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 870
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 871
    const-string v4, "\u0412\u0430\u0448\u0430 \u0440\u0430\u043c\u043a\u0430 (\u043e\u0442\u043e\u0431\u0440\u0430\u0436\u0430\u0435\u0442\u0441\u044f \u0443 \u0432\u0441\u0435\u0445 \u0441 HerMax)"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 872
    iget-object v4, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v4, v4, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 873
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 874
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v5, 0x258

    invoke-static {v0, v4, v5}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 875
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 876
    const/16 v2, 0x8

    invoke-static {v0, v3, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 878
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getFrameStyle(Landroid/content/Context;)I

    move-result v4

    .line 879
    new-instance v5, Landroid/widget/HorizontalScrollView;

    invoke-direct {v5, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 880
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 881
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 882
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 883
    move v8, v6

    :goto_0
    const/4 v9, 0x5

    if-gt v8, v9, :cond_5

    .line 884
    nop

    .line 885
    if-ne v4, v8, :cond_0

    move v10, v3

    goto :goto_1

    :cond_0
    move v10, v6

    .line 886
    :goto_1
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 887
    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 888
    const/16 v12, 0x11

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 889
    iget-object v13, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v10, :cond_1

    iget v13, v13, Lher/mod/ModPrefs$Palette;->accentSoft:I

    goto :goto_2

    :cond_1
    iget v13, v13, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_2
    const/high16 v14, 0x41800000    # 16.0f

    invoke-static {v0, v13, v14}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 890
    const/high16 v13, 0x41400000    # 12.0f

    invoke-static {v0, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v14

    const/high16 v15, 0x41200000    # 10.0f

    invoke-static {v0, v15}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v15}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v11, v14, v6, v13, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 892
    const/16 v6, 0x2c

    invoke-static {v0, v8, v6}, Lher/mod/ModFrames;->makeFramePreviewView(Landroid/content/Context;II)Landroid/widget/FrameLayout;

    move-result-object v6

    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 893
    const/4 v6, 0x6

    invoke-static {v0, v3, v6}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 895
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 896
    invoke-static {v8}, Lher/mod/ModFrames;->styleName(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 897
    const/high16 v13, 0x41380000    # 11.5f

    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 898
    iget-object v13, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v10, :cond_2

    iget v13, v13, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_3

    :cond_2
    iget v13, v13, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_3
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 899
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    if-eqz v10, :cond_3

    const/16 v10, 0x2bc

    goto :goto_4

    :cond_3
    const/16 v10, 0x1f4

    :goto_4
    invoke-static {v0, v13, v10}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 900
    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 901
    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 903
    invoke-static {v11}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 904
    new-instance v6, Lher/mod/SettingsActivity$$ExternalSyntheticLambda15;

    invoke-direct {v6, v0, v8}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda15;-><init>(Lher/mod/SettingsActivity;I)V

    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 909
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 910
    if-ge v8, v9, :cond_4

    invoke-static {v0, v2, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 883
    :cond_4
    add-int/lit8 v8, v8, 0x1

    const/4 v6, 0x0

    goto/16 :goto_0

    .line 912
    :cond_5
    invoke-virtual {v5, v7}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 913
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 914
    return-object v1
.end method

.method private buildMusicSectionCard()Landroid/widget/LinearLayout;
    .locals 16

    .line 528
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 529
    nop

    .line 531
    const-string v2, "music_enabled"

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    new-instance v4, Lher/mod/SettingsActivity$$ExternalSyntheticLambda7;

    invoke-direct {v4, v0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda7;-><init>(Lher/mod/SettingsActivity;)V

    .line 529
    const-string v5, "\u041f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c \u043f\u043b\u0435\u0435\u0440 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435"

    const-string v6, "\u041a\u0430\u0440\u0442\u043e\u0447\u043a\u0430 \u0441 \u0430\u043d\u0438\u043c\u0430\u0446\u0438\u0435\u0439 \u0438 \u044d\u043a\u0432\u0430\u043b\u0430\u0439\u0437\u0435\u0440\u043e\u043c"

    invoke-direct {v0, v5, v6, v2, v4}, Lher/mod/SettingsActivity;->buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 537
    const/16 v2, 0xc

    invoke-static {v0, v3, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 538
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lher/mod/SettingsActivity;->musicHost:Landroid/widget/LinearLayout;

    .line 539
    iget-object v4, v0, Lher/mod/SettingsActivity;->musicHost:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 540
    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->refreshMusicBox()V

    .line 541
    iget-object v4, v0, Lher/mod/SettingsActivity;->musicHost:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 544
    invoke-static {v0, v3, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 545
    invoke-static/range {p0 .. p0}, Lher/mod/ModMusic;->getPlaylist(Landroid/content/Context;)Ljava/util/List;

    move-result-object v4

    .line 546
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v0, v5}, Lher/mod/ModMusic;->getActiveIndex(Landroid/content/Context;I)I

    move-result v5

    .line 547
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 548
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0422\u0440\u0435\u043a\u0438 \u043f\u0440\u043e\u0444\u0438\u043b\u044f ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ")"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 549
    iget-object v7, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v7, v7, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 550
    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 551
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v9, 0x258

    invoke-static {v0, v8, v9}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 552
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 553
    const/4 v6, 0x6

    invoke-static {v0, v3, v6}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 555
    new-instance v8, Landroid/widget/HorizontalScrollView;

    invoke-direct {v8, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 556
    const/4 v10, 0x0

    invoke-virtual {v8, v10}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 557
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 558
    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 559
    move v12, v10

    :goto_0
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v13

    if-ge v12, v13, :cond_5

    .line 560
    nop

    .line 561
    if-ne v12, v5, :cond_0

    move v13, v3

    goto :goto_1

    :cond_0
    move v13, v10

    .line 562
    :goto_1
    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lher/mod/ModMusic$TrackItem;

    .line 563
    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 564
    add-int/lit8 v10, v12, 0x1

    iget-object v14, v14, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v7, ". "

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 565
    const/high16 v7, 0x41480000    # 12.5f

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 566
    iget-object v7, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v13, :cond_1

    iget v7, v7, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_2

    :cond_1
    iget v7, v7, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_2
    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 567
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    if-eqz v13, :cond_2

    const/16 v9, 0x2bc

    goto :goto_3

    :cond_2
    const/16 v9, 0x1f4

    :goto_3
    invoke-static {v0, v7, v9}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 568
    iget-object v7, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v13, :cond_3

    iget v7, v7, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_4

    :cond_3
    iget v7, v7, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_4
    invoke-static {v0, v7}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 569
    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v13, 0x40e00000    # 7.0f

    invoke-static {v0, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v15, v9, v14, v7, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 570
    invoke-static {v15}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 571
    new-instance v7, Lher/mod/SettingsActivity$$ExternalSyntheticLambda8;

    invoke-direct {v7, v0, v12}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda8;-><init>(Lher/mod/SettingsActivity;I)V

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 576
    invoke-virtual {v11, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 577
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v3

    if-ge v12, v7, :cond_4

    invoke-static {v0, v6, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 559
    :cond_4
    move v12, v10

    const/high16 v7, 0x41500000    # 13.0f

    const/16 v9, 0x258

    const/4 v10, 0x0

    goto/16 :goto_0

    .line 579
    :cond_5
    invoke-virtual {v8, v11}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 580
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 583
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lher/mod/ModMusic$TrackItem;

    .line 584
    invoke-static {v0, v3, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 585
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 586
    const-string v8, "\u0418\u043a\u043e\u043d\u043a\u0430 \u0442\u0440\u0435\u043a\u0430"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 587
    iget-object v8, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v8, v8, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 588
    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 589
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v9, 0x258

    invoke-static {v0, v8, v9}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 590
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 591
    invoke-static {v0, v3, v6}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 593
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 594
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 595
    const/4 v8, 0x0

    :goto_5
    const/4 v9, 0x5

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, -0x2

    if-ge v8, v9, :cond_c

    .line 596
    nop

    .line 597
    iget v9, v5, Lher/mod/ModMusic$TrackItem;->iconIdx:I

    if-ne v9, v8, :cond_6

    move v9, v3

    goto :goto_6

    :cond_6
    const/4 v9, 0x0

    .line 598
    :goto_6
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 599
    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 600
    const/16 v13, 0x11

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 601
    iget-object v14, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v9, :cond_7

    iget v14, v14, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_7

    :cond_7
    iget v14, v14, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_7
    const/high16 v15, 0x41600000    # 14.0f

    invoke-static {v0, v14, v15}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 602
    const/high16 v14, 0x40c00000    # 6.0f

    invoke-static {v0, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v15

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v12, v15, v6, v14, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 603
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    invoke-direct {v2, v6, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 605
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 606
    const/high16 v6, 0x41c00000    # 24.0f

    invoke-static {v0, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 607
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 608
    new-instance v6, Lher/mod/DuotoneUI$ScallopedDrawable;

    .line 609
    iget-object v10, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v9, :cond_8

    iget v10, v10, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_8

    :cond_8
    iget v10, v10, Lher/mod/ModPrefs$Palette;->accentSoft:I

    .line 610
    :goto_8
    iget-object v11, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v9, :cond_9

    iget v11, v11, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_9

    :cond_9
    iget v11, v11, Lher/mod/ModPrefs$Palette;->ink:I

    .line 611
    :goto_9
    invoke-static {v8}, Lher/mod/ModMusic;->iconIndexToGlyph(I)I

    move-result v14

    invoke-direct {v6, v10, v11, v14}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    .line 608
    invoke-virtual {v2, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 612
    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 613
    const/4 v2, 0x4

    invoke-static {v0, v3, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 615
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 616
    invoke-static {v8}, Lher/mod/ModMusic;->iconName(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 617
    const/high16 v10, 0x41280000    # 10.5f

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 618
    if-eqz v9, :cond_a

    iget-object v9, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v9, v9, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_a

    :cond_a
    iget-object v9, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v9, v9, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_a
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 619
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 620
    invoke-virtual {v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 622
    invoke-static {v12}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 623
    new-instance v6, Lher/mod/SettingsActivity$$ExternalSyntheticLambda9;

    invoke-direct {v6, v0, v8}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda9;-><init>(Lher/mod/SettingsActivity;I)V

    invoke-virtual {v12, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 628
    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 629
    if-ge v8, v2, :cond_b

    const/4 v2, 0x6

    invoke-static {v0, v2, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_b

    :cond_b
    const/4 v2, 0x6

    .line 595
    :goto_b
    add-int/lit8 v8, v8, 0x1

    move v6, v2

    const/16 v2, 0xc

    goto/16 :goto_5

    .line 631
    :cond_c
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 633
    const/16 v2, 0xc

    invoke-static {v0, v3, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 634
    const-string v2, "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u0442\u0440\u0435\u043a\u0430"

    iget-object v6, v5, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    invoke-direct {v0, v2, v6}, Lher/mod/SettingsActivity;->makeInput(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    .line 635
    const-string v6, "\u0418\u0441\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c"

    iget-object v5, v5, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    invoke-direct {v0, v6, v5}, Lher/mod/SettingsActivity;->makeInput(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v5

    .line 636
    new-instance v6, Lher/mod/SettingsActivity$$ExternalSyntheticLambda10;

    invoke-direct {v6, v0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda10;-><init>(Lher/mod/SettingsActivity;)V

    invoke-direct {v0, v6}, Lher/mod/SettingsActivity;->simpleWatcher(Lher/mod/SettingsActivity$StrConsumer;)Landroid/text/TextWatcher;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 640
    new-instance v6, Lher/mod/SettingsActivity$$ExternalSyntheticLambda11;

    invoke-direct {v6, v0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda11;-><init>(Lher/mod/SettingsActivity;)V

    invoke-direct {v0, v6}, Lher/mod/SettingsActivity;->simpleWatcher(Lher/mod/SettingsActivity$StrConsumer;)Landroid/text/TextWatcher;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 644
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 645
    const/16 v2, 0x8

    invoke-static {v0, v3, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 646
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 647
    const/16 v5, 0xc

    invoke-static {v0, v3, v5}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 649
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 650
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 651
    iget-object v7, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v7, v7, Lher/mod/ModPrefs$Palette;->accentSoft:I

    iget-object v8, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v8, v8, Lher/mod/ModPrefs$Palette;->accent:I

    const-string v9, "+ \u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0441\u0432\u043e\u044e \u043f\u0435\u0441\u043d\u044e"

    invoke-direct {v0, v9, v7, v8}, Lher/mod/SettingsActivity;->pillActionButton(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    .line 653
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 654
    new-instance v6, Lher/mod/SettingsActivity$$ExternalSyntheticLambda12;

    invoke-direct {v6, v0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda12;-><init>(Lher/mod/SettingsActivity;)V

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 655
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 657
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-le v4, v3, :cond_d

    .line 658
    invoke-static {v0, v2, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 659
    iget-object v2, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    iget-object v3, v0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v3, v3, Lher/mod/ModPrefs$Palette;->inkMuted:I

    const-string v4, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    invoke-direct {v0, v4, v2, v3}, Lher/mod/SettingsActivity;->pillActionButton(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 660
    new-instance v3, Lher/mod/SettingsActivity$$ExternalSyntheticLambda13;

    invoke-direct {v3, v0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda13;-><init>(Lher/mod/SettingsActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 665
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 667
    :cond_d
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 668
    return-object v1
.end method

.method private buildNickBadgePreviewCard()Landroid/widget/LinearLayout;
    .locals 4

    .line 315
    invoke-direct {p0}, Lher/mod/SettingsActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 316
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 317
    const-string v2, "\u041f\u0440\u0435\u0434\u043f\u0440\u043e\u0441\u043c\u043e\u0442\u0440 \u0432\u0430\u0448\u0435\u0433\u043e \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 318
    iget-object v2, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 319
    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 320
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/16 v3, 0x1f4

    invoke-static {p0, v2, v3}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 321
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 322
    const/4 v1, 0x1

    const/16 v2, 0x8

    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 324
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lher/mod/SettingsActivity;->nickPreviewHost:Landroid/widget/LinearLayout;

    .line 325
    iget-object v1, p0, Lher/mod/SettingsActivity;->nickPreviewHost:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 326
    iget-object v1, p0, Lher/mod/SettingsActivity;->nickPreviewHost:Landroid/widget/LinearLayout;

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 327
    invoke-direct {p0}, Lher/mod/SettingsActivity;->refreshNickPreview()V

    .line 328
    iget-object v1, p0, Lher/mod/SettingsActivity;->nickPreviewHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 329
    return-object v0
.end method

.method private buildScreen()V
    .locals 13

    .line 70
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v0

    iput-object v0, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    .line 71
    invoke-virtual {p0}, Lher/mod/SettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 72
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 73
    iget-object v2, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->bg:I

    invoke-virtual {v0, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 74
    iget-object v2, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->bg:I

    invoke-virtual {v0, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 75
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 76
    iget-object v2, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v2, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-nez v2, :cond_0

    .line 77
    const/16 v2, 0x2010

    invoke-virtual {v0, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    goto :goto_0

    .line 79
    :cond_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 83
    :cond_1
    :goto_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 84
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 85
    iget-object v3, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v3, v3, Lher/mod/ModPrefs$Palette;->bg:I

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 87
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 90
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 91
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 92
    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {p0, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v5, v4, v3, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 94
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 95
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 96
    const/16 v6, 0x10

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 98
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 99
    const/high16 v7, 0x42280000    # 42.0f

    invoke-static {p0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v7

    .line 100
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    new-instance v7, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget-object v8, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v8, v8, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    iget-object v9, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v9, v9, Lher/mod/ModPrefs$Palette;->ink:I

    const/16 v10, 0x8

    invoke-direct {v7, v8, v9, v10}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 102
    invoke-static {v6}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 103
    new-instance v7, Lher/mod/SettingsActivity$$ExternalSyntheticLambda16;

    invoke-direct {v7, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda16;-><init>(Lher/mod/SettingsActivity;)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 105
    const/16 v6, 0xc

    invoke-static {p0, v6, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 108
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 109
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v8, v1, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 112
    const-string v9, "HerMax Studio"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 113
    iget-object v9, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v9, v9, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 114
    const/high16 v9, 0x41b00000    # 22.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 115
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v12, 0x2bc

    invoke-static {p0, v9, v12}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 116
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0, v8}, Lher/mod/ModCat;->attachStudioTrigger(Landroid/app/Activity;Landroid/view/View;)V

    .line 118
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 119
    const-string v9, "\u041f\u0435\u0440\u0441\u043e\u043d\u0430\u043b\u0438\u0437\u0430\u0446\u0438\u044f, \u0437\u043d\u0430\u0447\u043a\u0438, \u043c\u0443\u0437\u044b\u043a\u0430 \u0438 VPN"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 120
    iget-object v9, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v9, v9, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 121
    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 122
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/16 v12, 0x190

    invoke-static {p0, v9, v12}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 123
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 126
    invoke-static {p0, v10, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 127
    new-instance v7, Lher/mod/DuotoneUI$GearSpinnerView;

    iget-object v8, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v8, v8, Lher/mod/ModPrefs$Palette;->accent:I

    iget-object v9, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v9, v9, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-direct {v7, p0, v8, v9}, Lher/mod/DuotoneUI$GearSpinnerView;-><init>(Landroid/content/Context;II)V

    iput-object v7, p0, Lher/mod/SettingsActivity;->gearSpinner:Lher/mod/DuotoneUI$GearSpinnerView;

    .line 128
    const/high16 v7, 0x42300000    # 44.0f

    invoke-static {p0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v7

    .line 129
    iget-object v8, p0, Lher/mod/SettingsActivity;->gearSpinner:Lher/mod/DuotoneUI$GearSpinnerView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9}, Lher/mod/DuotoneUI$GearSpinnerView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    iget-object v7, p0, Lher/mod/SettingsActivity;->gearSpinner:Lher/mod/DuotoneUI$GearSpinnerView;

    invoke-static {v7}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 131
    iget-object v7, p0, Lher/mod/SettingsActivity;->gearSpinner:Lher/mod/DuotoneUI$GearSpinnerView;

    new-instance v8, Lher/mod/SettingsActivity$$ExternalSyntheticLambda17;

    invoke-direct {v8, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda17;-><init>(Lher/mod/SettingsActivity;)V

    invoke-virtual {v7, v8}, Lher/mod/DuotoneUI$GearSpinnerView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {p0, v7}, Lher/mod/ModCat;->attachLongPressTrigger(Landroid/app/Activity;Landroid/view/View;)V

    .line 135
    iget-object v7, p0, Lher/mod/SettingsActivity;->gearSpinner:Lher/mod/DuotoneUI$GearSpinnerView;

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 136
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    invoke-static {p0, v2, v6}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildCategoryTabs()Landroid/widget/HorizontalScrollView;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lher/mod/SettingsActivity;->scrollView:Landroid/widget/ScrollView;

    .line 144
    iget-object v3, p0, Lher/mod/SettingsActivity;->scrollView:Landroid/widget/ScrollView;

    iget-object v5, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v5, v5, Lher/mod/ModPrefs$Palette;->bg:I

    invoke-virtual {v3, v5}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 145
    iget-object v3, p0, Lher/mod/SettingsActivity;->scrollView:Landroid/widget/ScrollView;

    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 146
    iget-object v3, p0, Lher/mod/SettingsActivity;->scrollView:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v3

    new-instance v5, Lher/mod/SettingsActivity$$ExternalSyntheticLambda18;

    invoke-direct {v5, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda18;-><init>(Lher/mod/SettingsActivity;)V

    invoke-virtual {v3, v5}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 152
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    .line 153
    iget-object v3, p0, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 154
    iget-object v2, p0, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v5, 0x42000000    # 32.0f

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v2, v4, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 155
    iget-object v2, p0, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    iput-object v2, p0, Lher/mod/SettingsActivity;->rootContent:Landroid/widget/LinearLayout;

    .line 157
    invoke-direct {p0}, Lher/mod/SettingsActivity;->populateCategoryCards()V

    .line 159
    iget-object v2, p0, Lher/mod/SettingsActivity;->scrollView:Landroid/widget/ScrollView;

    iget-object v3, p0, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 160
    iget-object v2, p0, Lher/mod/SettingsActivity;->scrollView:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v1, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    invoke-virtual {p0, v0}, Lher/mod/SettingsActivity;->setContentView(Landroid/view/View;)V

    .line 164
    iget-object v0, p0, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lher/mod/DuotoneUI;->staggerReveal(Landroid/view/ViewGroup;)V

    .line 165
    iget-object v0, p0, Lher/mod/SettingsActivity;->gearSpinner:Lher/mod/DuotoneUI$GearSpinnerView;

    const/high16 v1, 0x43480000    # 200.0f

    invoke-virtual {v0, v1}, Lher/mod/DuotoneUI$GearSpinnerView;->spinSpring(F)V

    .line 166
    return-void
.end method

.method private buildSegmentedRow(Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$IntConsumer;)Landroid/widget/LinearLayout;
    .locals 10

    .line 1200
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1201
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1203
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1204
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1205
    iget-object p1, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget p1, p1, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1206
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1207
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v3, 0x258

    invoke-static {p0, p1, v3}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1208
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1209
    const/16 p1, 0x8

    invoke-static {p0, v1, p1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1211
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1212
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1213
    iget-object v3, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v3, v3, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1214
    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p1, v4, v5, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1216
    array-length v3, p2

    new-array v3, v3, [Landroid/widget/TextView;

    .line 1217
    move v4, v2

    :goto_0
    array-length v5, p2

    if-ge v4, v5, :cond_4

    .line 1218
    nop

    .line 1219
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1220
    aget-object v6, p2, v4

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1221
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 1222
    const/high16 v6, 0x41480000    # 12.5f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1223
    if-ne v4, p3, :cond_0

    move v6, v1

    goto :goto_1

    :cond_0
    move v6, v2

    .line 1224
    :goto_1
    iget-object v7, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v6, :cond_1

    iget v7, v7, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_2

    :cond_1
    iget v7, v7, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_2
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1225
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    if-eqz v6, :cond_2

    const/16 v8, 0x2bc

    goto :goto_3

    :cond_2
    const/16 v8, 0x1f4

    :goto_3
    invoke-static {p0, v7, v8}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1226
    if-eqz v6, :cond_3

    iget-object v6, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v6, v6, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {p0, v6}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    goto :goto_4

    :cond_3
    const/4 v6, 0x0

    :goto_4
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1227
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {p0, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v5, v7, v9, v6, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1228
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1229
    new-instance v6, Lher/mod/SettingsActivity$$ExternalSyntheticLambda21;

    invoke-direct {v6, p0, v3, v4, p4}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda21;-><init>(Lher/mod/SettingsActivity;[Landroid/widget/TextView;ILher/mod/SettingsActivity$IntConsumer;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1237
    aput-object v5, v3, v4

    .line 1238
    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1217
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1240
    :cond_4
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1241
    return-object v0
.end method

.method private buildSliderRow(Ljava/lang/String;IIILjava/lang/String;Lher/mod/SettingsActivity$IntConsumer;)Landroid/widget/LinearLayout;
    .locals 13

    .line 1148
    move-object v1, p0

    move/from16 v0, p4

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1149
    const/4 v2, 0x1

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1151
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1152
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1153
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1154
    move-object v7, p1

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1155
    iget-object v7, v1, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v7, v7, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1156
    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1157
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v8, 0x258

    invoke-static {p0, v7, v8}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1158
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v4, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1159
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1161
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1162
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object/from16 v8, p5

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1163
    iget-object v7, v1, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v7, v7, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1164
    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1165
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v9, 0x2bc

    invoke-static {p0, v7, v9}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1166
    iget-object v7, v1, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v7, v7, Lher/mod/ModPrefs$Palette;->accentSoft:I

    invoke-static {p0, v7}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1167
    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {p0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x40400000    # 3.0f

    invoke-static {p0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {p0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {p0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v5, v9, v11, v12, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1168
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1169
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1171
    new-instance v9, Landroid/widget/SeekBar;

    invoke-direct {v9, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 1172
    sub-int v3, p3, p2

    invoke-virtual {v9, v3}, Landroid/widget/SeekBar;->setMax(I)V

    .line 1173
    sub-int/2addr v0, p2

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v9, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1174
    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {p0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v9, v3, v7, v0, v10}, Landroid/widget/SeekBar;->setPadding(IIII)V

    .line 1175
    iget-object v0, v1, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v0, v0, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 1176
    new-instance v3, Landroid/graphics/drawable/ClipDrawable;

    iget-object v7, v1, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v7, v7, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {p0, v7}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    const v10, 0x800003

    invoke-direct {v3, v7, v10, v2}, Landroid/graphics/drawable/ClipDrawable;-><init>(Landroid/graphics/drawable/Drawable;II)V

    .line 1177
    new-instance v7, Landroid/graphics/drawable/LayerDrawable;

    const/4 v10, 0x2

    new-array v10, v10, [Landroid/graphics/drawable/Drawable;

    aput-object v0, v10, v4

    aput-object v3, v10, v2

    invoke-direct {v7, v10}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 1178
    const/high16 v0, 0x1020000

    invoke-virtual {v7, v4, v0}, Landroid/graphics/drawable/LayerDrawable;->setId(II)V

    .line 1179
    const v0, 0x102000d

    invoke-virtual {v7, v2, v0}, Landroid/graphics/drawable/LayerDrawable;->setId(II)V

    .line 1180
    invoke-virtual {v9, v7}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1181
    iget-object v0, v1, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v0, v0, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 1182
    invoke-virtual {v9}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v4, v4, v3, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1183
    invoke-virtual {v9, v4}, Landroid/widget/SeekBar;->setSplitTrack(Z)V

    .line 1185
    new-instance v7, Lher/mod/SettingsActivity$2;

    move-object v0, v7

    move v2, p2

    move-object v3, v5

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity$2;-><init>(Lher/mod/SettingsActivity;ILandroid/widget/TextView;Ljava/lang/String;Lher/mod/SettingsActivity$IntConsumer;)V

    invoke-virtual {v9, v7}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1195
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1196
    return-object v6
.end method

.method private buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;
    .locals 7

    .line 1247
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1248
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1249
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1251
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1252
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1253
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1255
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1256
    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1257
    iget-object p1, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget p1, p1, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1258
    const/high16 p1, 0x41680000    # 14.5f

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1259
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v5, 0x258

    invoke-static {p0, p1, v5}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1260
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1262
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1263
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1264
    iget-object p2, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget p2, p2, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1265
    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1266
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1268
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1269
    const/16 p1, 0xa

    invoke-static {p0, p1, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1271
    new-array p1, v3, [Z

    aput-boolean p3, p1, v1

    .line 1272
    iget-object p2, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    invoke-static {p0, p2, p3}, Lher/mod/DuotoneUI;->makeFlatSwitch(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Z)Landroid/widget/FrameLayout;

    move-result-object p2

    .line 1273
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1275
    new-instance p3, Lher/mod/SettingsActivity$$ExternalSyntheticLambda2;

    invoke-direct {p3, p0, p1, p2, p4}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda2;-><init>(Lher/mod/SettingsActivity;[ZLandroid/widget/FrameLayout;Lher/mod/SettingsActivity$BoolConsumer;)V

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1280
    return-object v0
.end method

.method private buildSystemAndRollbackCard()Landroid/widget/LinearLayout;
    .locals 11

    .line 1007
    invoke-direct {p0}, Lher/mod/SettingsActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1009
    nop

    .line 1011
    const-string v1, "reduce_anim"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    new-instance v3, Lher/mod/SettingsActivity$$ExternalSyntheticLambda43;

    invoke-direct {v3, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda43;-><init>(Lher/mod/SettingsActivity;)V

    .line 1009
    const-string v4, "\u042d\u043a\u043e\u043d\u043e\u043c\u0438\u044f \u0437\u0430\u0440\u044f\u0434\u0430 (\u043c\u0435\u043d\u044c\u0448\u0435 \u0430\u043d\u0438\u043c\u0430\u0446\u0438\u0439)"

    const-string v5, "\u041e\u0442\u043a\u043b\u044e\u0447\u0430\u0435\u0442 \u044d\u0444\u0444\u0435\u043a\u0442\u044b \u043f\u0440\u0443\u0436\u0438\u043d\u044b \u0438 \u0432\u0440\u0430\u0449\u0435\u043d\u0438\u044f \u0434\u043b\u044f \u0441\u043b\u0430\u0431\u044b\u0445 \u0422\u0415\u041b"

    invoke-direct {p0, v4, v5, v1, v3}, Lher/mod/SettingsActivity;->buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1014
    const/16 v1, 0xc

    const/4 v3, 0x1

    invoke-static {p0, v3, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1015
    nop

    .line 1017
    const-string v1, "auto_update"

    invoke-static {p0, v1, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    new-instance v4, Lher/mod/SettingsActivity$$ExternalSyntheticLambda44;

    invoke-direct {v4, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda44;-><init>(Lher/mod/SettingsActivity;)V

    .line 1015
    const-string v5, "\u0410\u0432\u0442\u043e\u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0439 (v2.2)"

    const-string v6, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u0442\u044c \u043d\u043e\u0432\u044b\u0435 \u0441\u0431\u043e\u0440\u043a\u0438 \u043d\u0430 hermax-dihz.vercel.app"

    invoke-direct {p0, v5, v6, v1, v4}, Lher/mod/SettingsActivity;->buildSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$BoolConsumer;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1020
    const/16 v1, 0xe

    invoke-static {p0, v3, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1021
    iget-object v4, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v4, v4, Lher/mod/ModPrefs$Palette;->accent:I

    iget-object v5, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v5, v5, Lher/mod/ModPrefs$Palette;->onAccent:I

    const-string v6, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0441\u0435\u0439\u0447\u0430\u0441"

    invoke-direct {p0, v6, v4, v5}, Lher/mod/SettingsActivity;->pillActionButton(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    .line 1024
    new-instance v5, Lher/mod/SettingsActivity$$ExternalSyntheticLambda45;

    invoke-direct {v5, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda45;-><init>(Lher/mod/SettingsActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1025
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1027
    const/16 v4, 0xa

    invoke-static {p0, v3, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1028
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1029
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1030
    iget-object v6, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v6, v6, Lher/mod/ModPrefs$Palette;->accentSoft:I

    iget-object v7, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v7, v7, Lher/mod/ModPrefs$Palette;->accent:I

    const-string v8, "\u0421\u0430\u0439\u0442 HerMax"

    invoke-direct {p0, v8, v6, v7}, Lher/mod/SettingsActivity;->pillActionButton(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    .line 1031
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v2, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1032
    new-instance v7, Lher/mod/SettingsActivity$$ExternalSyntheticLambda46;

    invoke-direct {v7, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda46;-><init>(Lher/mod/SettingsActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1033
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1034
    const/16 v6, 0x8

    invoke-static {p0, v6, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1035
    iget-object v6, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v6, v6, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    iget-object v7, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v7, v7, Lher/mod/ModPrefs$Palette;->ink:I

    const-string v10, "Telegram @HerMaxs"

    invoke-direct {p0, v10, v6, v7}, Lher/mod/SettingsActivity;->pillActionButton(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    .line 1036
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v2, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1037
    new-instance v2, Lher/mod/SettingsActivity$$ExternalSyntheticLambda47;

    invoke-direct {v2, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda47;-><init>(Lher/mod/SettingsActivity;)V

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1038
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1039
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1041
    invoke-static {p0, v3, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1042
    invoke-static {p0}, Lher/mod/ModCore;->measureCacheBytes(Landroid/content/Context;)J

    move-result-wide v1

    long-to-float v1, v1

    const/high16 v2, 0x49800000    # 1048576.0f

    div-float/2addr v1, v2

    .line 1043
    nop

    .line 1044
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "\u041e\u0447\u0438\u0441\u0442\u0438\u0442\u044c \u043a\u044d\u0448 MAX (%.1f \u041c\u0411)"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->accentSoft:I

    iget-object v5, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v5, v5, Lher/mod/ModPrefs$Palette;->accent:I

    .line 1043
    invoke-direct {p0, v1, v2, v5}, Lher/mod/SettingsActivity;->pillActionButton(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 1046
    new-instance v2, Lher/mod/SettingsActivity$$ExternalSyntheticLambda48;

    invoke-direct {v2, p0, v1}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda48;-><init>(Lher/mod/SettingsActivity;Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1053
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1055
    invoke-static {p0, v3, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1056
    iget-object v1, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v1, v1, Lher/mod/ModPrefs$Palette;->flameBg:I

    iget-object v2, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->flameInk:I

    const-string v3, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043c\u043e\u0434\u0430 (\u041e\u0442\u043a\u0430\u0442)"

    invoke-direct {p0, v3, v1, v2}, Lher/mod/SettingsActivity;->pillActionButton(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 1058
    new-instance v2, Lher/mod/SettingsActivity$$ExternalSyntheticLambda49;

    invoke-direct {v2, p0}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda49;-><init>(Lher/mod/SettingsActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1059
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1061
    return-object v0
.end method

.method private buildThemePills()Landroid/widget/LinearLayout;
    .locals 14

    .line 411
    invoke-direct {p0}, Lher/mod/SettingsActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 412
    const-string v1, "violet"

    const-string v2, "\u0424\u0438\u043e\u043b\u0435\u0442"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "ocean"

    const-string v3, "\u041e\u043a\u0435\u0430\u043d"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "lavender"

    const-string v4, "\u041b\u0430\u0432\u0430\u043d\u0434\u0430"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "mono"

    const-string v5, "\u041c\u043e\u043d\u043e"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "default"

    const-string v6, "\u0421\u0442\u043e\u043a"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    filled-new-array {v1, v2, v3, v4, v5}, [[Ljava/lang/String;

    move-result-object v1

    .line 419
    invoke-static {p0}, Lher/mod/ModPrefs;->getThemeMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 421
    new-instance v3, Landroid/widget/HorizontalScrollView;

    invoke-direct {v3, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 422
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 423
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 424
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 425
    move v6, v4

    :goto_0
    const/4 v7, 0x5

    if-ge v6, v7, :cond_4

    .line 426
    aget-object v7, v1, v6

    aget-object v7, v7, v4

    .line 427
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 428
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 429
    aget-object v10, v1, v6

    const/4 v11, 0x1

    aget-object v10, v10, v11

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 430
    const/16 v10, 0x11

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 431
    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 432
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    if-eqz v8, :cond_0

    const/16 v12, 0x2bc

    goto :goto_1

    :cond_0
    const/16 v12, 0x1f4

    :goto_1
    invoke-static {p0, v10, v12}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 433
    iget-object v10, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v8, :cond_1

    iget v10, v10, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_2

    :cond_1
    iget v10, v10, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_2
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 434
    if-eqz v8, :cond_2

    iget-object v8, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v8, v8, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_3

    :cond_2
    iget-object v8, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v8, v8, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_3
    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 435
    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v12, 0x41100000    # 9.0f

    invoke-static {p0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v9, v10, v13, v8, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 436
    invoke-static {v9}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 437
    new-instance v8, Lher/mod/SettingsActivity$$ExternalSyntheticLambda6;

    invoke-direct {v8, p0, v7}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda6;-><init>(Lher/mod/SettingsActivity;Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 443
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 444
    const/4 v7, 0x4

    if-ge v6, v7, :cond_3

    const/16 v7, 0x8

    invoke-static {p0, v7, v11}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 425
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 446
    :cond_4
    invoke-virtual {v3, v5}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 447
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 448
    return-object v0
.end method

.method private cardBox()Landroid/widget/LinearLayout;
    .locals 5

    .line 365
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 366
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 367
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 368
    invoke-static {p0}, Lher/mod/ModPrefs;->getCardRadiusDp(Landroid/content/Context;)I

    move-result v1

    .line 369
    iget-object v2, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->surface:I

    int-to-float v1, v1

    invoke-static {p0, v2, v1}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 370
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 371
    return-object v0
.end method

.method private cycleThemeQuick()V
    .locals 6

    .line 169
    const-string v0, "mono"

    const-string v1, "default"

    const-string v2, "violet"

    const-string v3, "ocean"

    const-string v4, "lavender"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 170
    invoke-static {p0}, Lher/mod/ModPrefs;->getThemeMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 171
    nop

    .line 172
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x5

    if-ge v3, v4, :cond_1

    .line 173
    aget-object v5, v0, v3

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 174
    add-int/lit8 v3, v3, 0x1

    rem-int/lit8 v2, v3, 0x5

    .line 175
    goto :goto_1

    .line 172
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 178
    :cond_1
    :goto_1
    const-string v1, "theme_mode"

    aget-object v0, v0, v2

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    invoke-static {p0}, Lher/mod/ModTheme;->notifyAppThemeRefresh(Landroid/content/Context;)V

    .line 180
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 181
    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildScreen()V

    .line 182
    return-void
.end method

.method private finishWithApply()V
    .locals 0

    .line 1338
    invoke-virtual {p0}, Lher/mod/SettingsActivity;->finish()V

    .line 1339
    return-void
.end method

.method static synthetic lambda$buildBadgesAndNickCard$27([I[II)V
    .locals 1

    .line 835
    const/4 v0, 0x0

    aget p1, p1, p2

    aput p1, p0, v0

    return-void
.end method

.method static synthetic lambda$showRollbackDialog$46(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1091
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method private makeInput(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 3

    .line 1122
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1123
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1124
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1125
    iget-object p1, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget p1, p1, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1126
    iget-object p1, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget p1, p1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1127
    const/high16 p1, 0x41580000    # 13.5f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1128
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1129
    iget-object p1, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget p1, p1, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    const/high16 p2, 0x41600000    # 14.0f

    invoke-static {p0, p1, p2}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1130
    invoke-static {p0, p2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p1

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, p2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-static {p0, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, p1, v2, p2, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1131
    return-object v0
.end method

.method private openFilePicker(Ljava/lang/String;I)V
    .locals 2

    .line 1291
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1292
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1293
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1294
    invoke-virtual {p0, v0, p2}, Lher/mod/SettingsActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1297
    goto :goto_0

    .line 1295
    :catchall_0
    move-exception p1

    .line 1296
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0432\u044b\u0431\u043e\u0440 \u0444\u0430\u0439\u043b\u0430"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1298
    :goto_0
    return-void
.end method

.method private pillActionButton(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 2

    .line 1109
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1110
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1111
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1112
    const/high16 p1, 0x41580000    # 13.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1113
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v1, 0x258

    invoke-static {p0, p1, v1}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1114
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1115
    invoke-static {p0, p2}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1116
    const/high16 p1, 0x41600000    # 14.0f

    invoke-static {p0, p1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p2

    const/high16 p3, 0x41400000    # 12.0f

    invoke-static {p0, p3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, p1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, p3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-virtual {v0, p2, v1, p1, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1117
    invoke-static {v0}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 1118
    return-object v0
.end method

.method private populateCategoryCards()V
    .locals 16

    .line 218
    move-object/from16 v7, p0

    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 221
    iget v0, v7, Lher/mod/SettingsActivity;->activeCategory:I

    const/4 v8, 0x3

    const/16 v9, 0xe

    const/4 v10, 0x1

    if-eqz v0, :cond_0

    iget v0, v7, Lher/mod/SettingsActivity;->activeCategory:I

    if-eq v0, v10, :cond_0

    iget v0, v7, Lher/mod/SettingsActivity;->activeCategory:I

    if-ne v0, v8, :cond_1

    .line 222
    :cond_0
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->buildNickBadgePreviewCard()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 223
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-static {v7, v10, v9}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 226
    :cond_1
    iget v0, v7, Lher/mod/SettingsActivity;->activeCategory:I

    const/4 v11, 0x5

    const/16 v12, 0x10

    const/16 v13, 0x12

    if-eqz v0, :cond_2

    iget v0, v7, Lher/mod/SettingsActivity;->activeCategory:I

    if-ne v0, v10, :cond_3

    .line 227
    :cond_2
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v7, Lher/mod/SettingsActivity;->previewHost:Landroid/widget/FrameLayout;

    .line 228
    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->refreshPreview()V

    .line 229
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    iget-object v1, v7, Lher/mod/SettingsActivity;->previewHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 230
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-static {v7, v10, v12}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 232
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    const-string v1, "\u041f\u0430\u043b\u0438\u0442\u0440\u0430 Material You"

    invoke-direct {v7, v1, v11}, Lher/mod/SettingsActivity;->sectionHeader(Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 233
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->buildThemePills()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 234
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-static {v7, v10, v9}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 236
    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->cardBox()Landroid/widget/LinearLayout;

    move-result-object v14

    .line 237
    nop

    .line 238
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getBubbleRadiusDp(Landroid/content/Context;)I

    move-result v4

    new-instance v6, Lher/mod/SettingsActivity$$ExternalSyntheticLambda22;

    invoke-direct {v6, v7}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda22;-><init>(Lher/mod/SettingsActivity;)V

    .line 237
    const-string v1, "\u0421\u043a\u0440\u0443\u0433\u043b\u0435\u043d\u0438\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0439"

    const/4 v2, 0x4

    const/16 v3, 0x1c

    const-string v5, "dp"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lher/mod/SettingsActivity;->buildSliderRow(Ljava/lang/String;IIILjava/lang/String;Lher/mod/SettingsActivity$IntConsumer;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 243
    const/16 v15, 0xc

    invoke-static {v7, v10, v15}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 244
    nop

    .line 245
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getCardRadiusDp(Landroid/content/Context;)I

    move-result v4

    new-instance v6, Lher/mod/SettingsActivity$$ExternalSyntheticLambda23;

    invoke-direct {v6, v7}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda23;-><init>(Lher/mod/SettingsActivity;)V

    .line 244
    const-string v1, "\u0421\u043a\u0440\u0443\u0433\u043b\u0435\u043d\u0438\u0435 \u043a\u0430\u0440\u0442\u043e\u0447\u0435\u043a"

    const/16 v2, 0x8

    const-string v5, "dp"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lher/mod/SettingsActivity;->buildSliderRow(Ljava/lang/String;IIILjava/lang/String;Lher/mod/SettingsActivity$IntConsumer;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 249
    invoke-static {v7, v10, v15}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 250
    nop

    .line 251
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v4

    new-instance v6, Lher/mod/SettingsActivity$$ExternalSyntheticLambda24;

    invoke-direct {v6, v7}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda24;-><init>(Lher/mod/SettingsActivity;)V

    .line 250
    const-string v1, "\u041f\u043b\u043e\u0442\u043d\u043e\u0441\u0442\u044c \u043f\u043b\u0430\u0448\u0435\u043a"

    const/16 v2, 0xb4

    const/16 v3, 0xff

    const-string v5, ""

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lher/mod/SettingsActivity;->buildSliderRow(Ljava/lang/String;IIILjava/lang/String;Lher/mod/SettingsActivity$IntConsumer;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 256
    invoke-static {v7, v10, v9}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 257
    const-string v0, "\u0421\u0442\u0430\u043d\u0434\u0430\u0440\u0442"

    const-string v1, "\u0423\u044e\u0442"

    const-string v2, "\u041a\u043e\u043c\u043f\u0430\u043a\u0442"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 259
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getPaddingMode(Landroid/content/Context;)I

    move-result v1

    new-instance v2, Lher/mod/SettingsActivity$$ExternalSyntheticLambda25;

    invoke-direct {v2, v7}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda25;-><init>(Lher/mod/SettingsActivity;)V

    .line 257
    const-string v3, "\u041e\u0442\u0441\u0442\u0443\u043f\u044b"

    invoke-direct {v7, v3, v0, v1, v2}, Lher/mod/SettingsActivity;->buildSegmentedRow(Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$IntConsumer;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 264
    const/16 v0, 0xa

    invoke-static {v7, v10, v0}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 265
    const-string v0, "\u041f\u043b\u043e\u0441\u043a\u0430\u044f"

    const-string v1, "\u041a\u0430\u043f\u0441\u0443\u043b\u0430"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 267
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getBarStyle(Landroid/content/Context;)I

    move-result v1

    new-instance v2, Lher/mod/SettingsActivity$$ExternalSyntheticLambda26;

    invoke-direct {v2, v7}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda26;-><init>(Lher/mod/SettingsActivity;)V

    .line 265
    const-string v3, "\u041d\u0438\u0436\u043d\u044f\u044f \u043f\u0430\u043d\u0435\u043b\u044c"

    invoke-direct {v7, v3, v0, v1, v2}, Lher/mod/SettingsActivity;->buildSegmentedRow(Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$IntConsumer;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 272
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 273
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-static {v7, v10, v13}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 275
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    const-string v1, "\u0413\u043b\u043e\u0431\u0430\u043b\u044c\u043d\u044b\u0435 \u0448\u0440\u0438\u0444\u0442\u044b"

    const/4 v2, 0x6

    invoke-direct {v7, v1, v2}, Lher/mod/SettingsActivity;->sectionHeader(Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 276
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->buildFontsCard()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 277
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-static {v7, v10, v13}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 280
    :cond_3
    iget v0, v7, Lher/mod/SettingsActivity;->activeCategory:I

    if-eqz v0, :cond_4

    iget v0, v7, Lher/mod/SettingsActivity;->activeCategory:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_5

    .line 281
    :cond_4
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    const-string v1, "\u041c\u0443\u0437\u044b\u043a\u0430 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435 \u0438 \u043f\u043b\u0435\u0439\u043b\u0438\u0441\u0442"

    invoke-direct {v7, v1, v10}, Lher/mod/SettingsActivity;->sectionHeader(Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 282
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->buildMusicSectionCard()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 283
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-static {v7, v10, v13}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 286
    :cond_5
    iget v0, v7, Lher/mod/SettingsActivity;->activeCategory:I

    const/4 v1, 0x0

    const-string v2, "\u0420\u0430\u043c\u043a\u0438 \u0430\u0432\u0430\u0442\u0430\u0440\u0430"

    if-eqz v0, :cond_6

    iget v0, v7, Lher/mod/SettingsActivity;->activeCategory:I

    if-ne v0, v8, :cond_7

    .line 287
    :cond_6
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    const-string v3, "\u0421\u0442\u0438\u043b\u044c \u043d\u0438\u043a\u0430 \u0438 \u0437\u043d\u0430\u0447\u043a\u0438"

    const/16 v4, 0xd

    invoke-direct {v7, v3, v4}, Lher/mod/SettingsActivity;->sectionHeader(Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 288
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->buildBadgesAndNickCard()Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 289
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-static {v7, v10, v13}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 291
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-direct {v7, v2, v1}, Lher/mod/SettingsActivity;->sectionHeader(Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 292
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->buildFramesCard()Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 293
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-static {v7, v10, v13}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 296
    :cond_7
    iget v0, v7, Lher/mod/SettingsActivity;->activeCategory:I

    if-ne v0, v10, :cond_8

    .line 297
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-direct {v7, v2, v1}, Lher/mod/SettingsActivity;->sectionHeader(Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 298
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->buildFramesCard()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 299
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-static {v7, v10, v13}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 302
    :cond_8
    iget v0, v7, Lher/mod/SettingsActivity;->activeCategory:I

    if-eqz v0, :cond_9

    iget v0, v7, Lher/mod/SettingsActivity;->activeCategory:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_a

    .line 303
    :cond_9
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    const-string v1, "VPN, \u0437\u0430\u0449\u0438\u0442\u0430 \u0438 \u043e\u0433\u043e\u043d\u044c\u043a\u0438"

    invoke-direct {v7, v1, v12}, Lher/mod/SettingsActivity;->sectionHeader(Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 304
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->buildBehaviorAndVpnCard()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 305
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-static {v7, v10, v13}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 308
    :cond_a
    iget v0, v7, Lher/mod/SettingsActivity;->activeCategory:I

    if-eqz v0, :cond_b

    iget v0, v7, Lher/mod/SettingsActivity;->activeCategory:I

    if-ne v0, v11, :cond_c

    .line 309
    :cond_b
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    const-string v1, "\u041e\u043f\u0442\u0438\u043c\u0438\u0437\u0430\u0446\u0438\u044f, \u043a\u044d\u0448 \u0438 \u043e\u0442\u043a\u0430\u0442"

    const/16 v2, 0x11

    invoke-direct {v7, v1, v2}, Lher/mod/SettingsActivity;->sectionHeader(Ljava/lang/String;I)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 310
    iget-object v0, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->buildSystemAndRollbackCard()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 312
    :cond_c
    iget v0, v7, Lher/mod/SettingsActivity;->activeCategory:I

    iget-object v1, v7, Lher/mod/SettingsActivity;->cardsHost:Landroid/widget/LinearLayout;

    invoke-static {v7, v0, v1}, Lher/mod/ModStudioExt;->appendCategoryExtras(Landroid/app/Activity;ILandroid/widget/LinearLayout;)V

    return-void
.end method

.method private refreshMusicBox()V
    .locals 3

    .line 1284
    iget-object v0, p0, Lher/mod/SettingsActivity;->musicHost:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 1285
    :cond_0
    iget-object v0, p0, Lher/mod/SettingsActivity;->musicHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1286
    iget-object v0, p0, Lher/mod/SettingsActivity;->musicHost:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lher/mod/ModMusic;->createMusicCard(Landroid/content/Context;ZLjava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1287
    return-void
.end method

.method private refreshNickPreview()V
    .locals 8

    .line 333
    iget-object v0, p0, Lher/mod/SettingsActivity;->nickPreviewHost:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 334
    :cond_0
    iget-object v0, p0, Lher/mod/SettingsActivity;->nickPreviewHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 336
    invoke-static {p0}, Lher/mod/ModPrefs;->isFramesEnabled(Landroid/content/Context;)Z

    move-result v0

    const/4 v6, 0x0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lher/mod/ModPrefs;->getFrameStyle(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, v6

    .line 337
    :goto_0
    const/16 v1, 0x2e

    invoke-static {p0, v0, v1}, Lher/mod/ModFrames;->makeFramePreviewView(Landroid/content/Context;II)Landroid/widget/FrameLayout;

    move-result-object v0

    .line 338
    iget-object v1, p0, Lher/mod/SettingsActivity;->nickPreviewHost:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 339
    iget-object v0, p0, Lher/mod/SettingsActivity;->nickPreviewHost:Landroid/widget/LinearLayout;

    const/16 v1, 0xc

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 341
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 342
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 343
    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v2

    .line 344
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    const-string v1, "HerMax User"

    const/4 v4, 0x1

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lher/mod/ModBadges;->decorateName(Landroid/content/Context;Ljava/lang/CharSequence;JZI)Ljava/lang/CharSequence;

    move-result-object v1

    .line 345
    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v5}, Lher/mod/ModStreaks;->decorateTitle(Landroid/content/Context;Ljava/lang/CharSequence;JZI)Ljava/lang/CharSequence;

    move-result-object v0

    .line 347
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 348
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 349
    iget-object v0, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v0, v0, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 350
    const/high16 v0, 0x41880000    # 17.0f

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 351
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v2, 0x258

    invoke-static {p0, v0, v2}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 352
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 354
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 355
    const-string v1, "hide_phone"

    invoke-static {p0, v1, v6}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    .line 356
    if-eqz v1, :cond_2

    const-string v1, "\u2022 \u2022\u2022\u2022 \u2022\u2022\u2022 \u2022\u2022 \u2022\u2022"

    goto :goto_1

    :cond_2
    const-string v1, "+7 (999) 000-00-00"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 357
    iget-object v1, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v1, v1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 358
    const/high16 v1, 0x41480000    # 12.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 359
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 361
    iget-object v0, p0, Lher/mod/SettingsActivity;->nickPreviewHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 362
    return-void
.end method

.method private refreshPreview()V
    .locals 8

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lher/mod/ModCloud;->uploadSelfStateAsync(Landroid/content/Context;Z)V

    .line 397
    iget-object v0, p0, Lher/mod/SettingsActivity;->previewHost:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 398
    :cond_0
    iget-object v0, p0, Lher/mod/SettingsActivity;->previewHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 399
    iget-object v0, p0, Lher/mod/SettingsActivity;->previewHost:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    .line 402
    invoke-static {p0}, Lher/mod/ModPrefs;->getBubbleRadiusDp(Landroid/content/Context;)I

    move-result v3

    .line 403
    invoke-static {p0}, Lher/mod/ModPrefs;->getCardRadiusDp(Landroid/content/Context;)I

    move-result v4

    .line 404
    invoke-static {p0}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v5

    .line 405
    invoke-static {p0}, Lher/mod/ModPrefs;->getPaddingMode(Landroid/content/Context;)I

    move-result v6

    .line 406
    invoke-static {p0}, Lher/mod/ModPrefs;->getBarStyle(Landroid/content/Context;)I

    move-result v7

    .line 399
    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lher/mod/DuotoneUI;->makePreviewKubiki(Landroid/content/Context;Lher/mod/ModPrefs$Palette;IIIII)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 408
    return-void
.end method

.method private sectionHeader(Ljava/lang/String;I)Landroid/widget/LinearLayout;
    .locals 5

    .line 375
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 376
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 377
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 378
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v1, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 380
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 381
    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 382
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 383
    new-instance v2, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget-object v3, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v3, v3, Lher/mod/ModPrefs$Palette;->accentSoft:I

    iget-object v4, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v4, v4, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-direct {v2, v3, v4, p2}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 384
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 385
    const/16 p2, 0xa

    const/4 v1, 0x1

    invoke-static {p0, p2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 387
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 388
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 389
    iget-object p1, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget p1, p1, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 390
    const/high16 p1, 0x41800000    # 16.0f

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 391
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v1, 0x2bc

    invoke-static {p0, p1, v1}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 392
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 393
    return-object v0
.end method

.method private showRollbackDialog()V
    .locals 7

    .line 1065
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1066
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1067
    iget-object v2, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->surface:I

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-static {p0, v2, v3}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1068
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1070
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1071
    const-string v3, "\u041e\u0442\u043a\u0430\u0442 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a HerMax?"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1072
    iget-object v3, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v3, v3, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1073
    const/high16 v3, 0x41880000    # 17.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1074
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v4, 0x2bc

    invoke-static {p0, v3, v4}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1075
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1077
    const/16 v2, 0x8

    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1078
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1079
    const-string v3, "\u0412\u0441\u0435 \u0442\u0435\u043c\u044b, \u0448\u0440\u0438\u0444\u0442\u044b, \u0442\u0440\u0435\u043a\u0438, \u043e\u0433\u043e\u043d\u044c\u043a\u0438 \u0438 \u043a\u043e\u0434\u044b \u0437\u043d\u0430\u0447\u043a\u043e\u0432 \u0431\u0443\u0434\u0443\u0442 \u0441\u0431\u0440\u043e\u0448\u0435\u043d\u044b \u043a \u0437\u0430\u0432\u043e\u0434\u0441\u043a\u0438\u043c. \u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0438 \u0447\u0430\u0442\u044b \u043e\u0441\u0442\u0430\u043d\u0443\u0442\u0441\u044f \u043d\u0435\u0442\u0440\u043e\u043d\u0443\u0442\u044b\u043c\u0438."

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1080
    iget-object v3, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v3, v3, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1081
    const/high16 v3, 0x41580000    # 13.5f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1082
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1084
    const/16 v2, 0x10

    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1085
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1086
    const v3, 0x800005

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1087
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    .line 1088
    invoke-virtual {v3}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v4

    const v5, 0x106000d

    invoke-virtual {v4, v5}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 1090
    :cond_0
    iget-object v4, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v4, v4, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    iget-object v5, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v5, v5, Lher/mod/ModPrefs$Palette;->inkMuted:I

    const-string v6, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-direct {p0, v6, v4, v5}, Lher/mod/SettingsActivity;->pillActionButton(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    .line 1091
    new-instance v5, Lher/mod/SettingsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v5, v3}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda0;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1092
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1093
    const/16 v4, 0xa

    invoke-static {p0, v4, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1095
    iget-object v1, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v1, v1, Lher/mod/ModPrefs$Palette;->accent:I

    iget-object v4, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v4, v4, Lher/mod/ModPrefs$Palette;->onAccent:I

    const-string v5, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c"

    invoke-direct {p0, v5, v1, v4}, Lher/mod/SettingsActivity;->pillActionButton(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 1096
    new-instance v4, Lher/mod/SettingsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, v3}, Lher/mod/SettingsActivity$$ExternalSyntheticLambda1;-><init>(Lher/mod/SettingsActivity;Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1103
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1104
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1105
    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V

    .line 1106
    return-void
.end method

.method private simpleWatcher(Lher/mod/SettingsActivity$StrConsumer;)Landroid/text/TextWatcher;
    .locals 1

    .line 1138
    new-instance v0, Lher/mod/SettingsActivity$1;

    invoke-direct {v0, p0, p1}, Lher/mod/SettingsActivity$1;-><init>(Lher/mod/SettingsActivity;Lher/mod/SettingsActivity$StrConsumer;)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$addFontChip$13$her-mod-SettingsActivity(ILandroid/view/View;)V
    .locals 0

    .line 515
    const/4 p2, 0x5

    if-ne p1, p2, :cond_0

    invoke-static {p0}, Lher/mod/ModFonts;->hasCustomFont(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 516
    const-string p1, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 .ttf \u0444\u0430\u0439\u043b"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 517
    return-void

    .line 519
    :cond_0
    const-string p2, "font_preset"

    invoke-static {p0, p2, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 520
    invoke-static {}, Lher/mod/ModFonts;->invalidateCache()V

    .line 521
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 522
    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildScreen()V

    .line 523
    return-void
.end method

.method synthetic lambda$buildBadgesAndNickCard$21$her-mod-SettingsActivity(ILandroid/view/View;)V
    .locals 0

    .line 701
    const/4 p2, 0x4

    if-ne p1, p2, :cond_0

    invoke-static {p0}, Lher/mod/ModFonts;->hasCustomFont(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 702
    const/4 p1, 0x1

    iput-boolean p1, p0, Lher/mod/SettingsActivity;->fontImportForNickOnly:Z

    .line 703
    const-string p1, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 .ttf \u0444\u0430\u0439\u043b \u0434\u043b\u044f \u043d\u0438\u043a\u0430"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 704
    const-string p1, "*/*"

    const/16 p2, 0x1005

    invoke-direct {p0, p1, p2}, Lher/mod/SettingsActivity;->openFilePicker(Ljava/lang/String;I)V

    .line 705
    return-void

    .line 707
    :cond_0
    const-string p2, "nick_style"

    invoke-static {p0, p2, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 708
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 709
    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildScreen()V

    .line 710
    return-void
.end method

.method synthetic lambda$buildBadgesAndNickCard$22$her-mod-SettingsActivity(Z)V
    .locals 1

    .line 721
    const-string v0, "nick_bold"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 722
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 723
    invoke-direct {p0}, Lher/mod/SettingsActivity;->refreshNickPreview()V

    .line 724
    return-void
.end method

.method synthetic lambda$buildBadgesAndNickCard$23$her-mod-SettingsActivity(JLandroid/view/View;)V
    .locals 2

    .line 753
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MAX ID \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d: "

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

.method synthetic lambda$buildBadgesAndNickCard$24$her-mod-SettingsActivity(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 1

    .line 777
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 778
    invoke-static {p0, p1}, Lher/mod/ModBadges;->redeemToken(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 779
    const/4 p2, 0x0

    if-lez p1, :cond_0

    .line 780
    const-string p1, "\u0417\u043d\u0430\u0447\u043e\u043a \u0443\u0441\u043f\u0435\u0448\u043d\u043e \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u043d!"

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 781
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 782
    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildScreen()V

    goto :goto_0

    .line 783
    :cond_0
    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    .line 784
    const-string p1, "\u041a\u043e\u0434 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0434\u0440\u0443\u0433\u043e\u043c\u0443 MAX ID"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 786
    :cond_1
    const-string p1, "\u041d\u0435\u0432\u0435\u0440\u043d\u0430\u044f \u043f\u043e\u0434\u043f\u0438\u0441\u044c \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0430"

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 788
    :goto_0
    return-void
.end method

.method synthetic lambda$buildBadgesAndNickCard$25$her-mod-SettingsActivity(Z)V
    .locals 1

    .line 795
    const-string v0, "badge_show_hermax"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 796
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 797
    invoke-direct {p0}, Lher/mod/SettingsActivity;->refreshNickPreview()V

    .line 798
    return-void
.end method

.method synthetic lambda$buildBadgesAndNickCard$26$her-mod-SettingsActivity(Z)V
    .locals 1

    .line 803
    const-string v0, "badge_peer_tag"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$buildBadgesAndNickCard$28$her-mod-SettingsActivity(Landroid/widget/EditText;[ILandroid/view/View;)V
    .locals 2

    .line 842
    const/4 p3, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 843
    aget p1, p2, p3

    const/4 p2, 0x0

    invoke-static {p0, v0, v1, p1, p2}, Lher/mod/ModCloud;->pushOwnerGrantAsync(Landroid/content/Context;JILjava/lang/Runnable;)V

    invoke-static {p0, v0, v1, p1}, Lher/mod/ModBadges;->generateTokenAsOwner(Landroid/content/Context;JI)Ljava/lang/String;

    move-result-object p1

    .line 844
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    .line 845
    const-string p2, "HerMax Token"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p2, p1, v0}, Lher/mod/ModCore;->copyToClipboard(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 847
    :cond_0
    const-string p1, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043a\u043e\u0440\u0440\u0435\u043a\u0442\u043d\u044b\u0439 ID"

    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 851
    :goto_0
    goto :goto_1

    .line 849
    :catchall_0
    move-exception p1

    .line 850
    const-string p1, "\u041d\u0435\u0432\u0435\u0440\u043d\u044b\u0439 MAX ID"

    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 852
    :goto_1
    return-void
.end method

.method synthetic lambda$buildBehaviorAndVpnCard$31$her-mod-SettingsActivity(Z)V
    .locals 1

    .line 950
    const-string v0, "bypass_vpn"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$buildBehaviorAndVpnCard$32$her-mod-SettingsActivity(Z)V
    .locals 1

    .line 956
    const-string v0, "confirm_call"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$buildBehaviorAndVpnCard$33$her-mod-SettingsActivity(Z)V
    .locals 1

    .line 962
    const-string v0, "hide_phone"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 963
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 964
    invoke-direct {p0}, Lher/mod/SettingsActivity;->refreshNickPreview()V

    .line 965
    return-void
.end method

.method synthetic lambda$buildBehaviorAndVpnCard$34$her-mod-SettingsActivity(Z)V
    .locals 1

    .line 972
    const-string v0, "streaks_enabled"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 973
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 974
    return-void
.end method

.method synthetic lambda$buildBehaviorAndVpnCard$35$her-mod-SettingsActivity(Z)V
    .locals 1

    .line 980
    const-string v0, "hide_calls"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 981
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 982
    return-void
.end method

.method synthetic lambda$buildBehaviorAndVpnCard$36$her-mod-SettingsActivity(Z)V
    .locals 1

    .line 988
    const-string v0, "hide_typing"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$buildBehaviorAndVpnCard$37$her-mod-SettingsActivity(Z)V
    .locals 1

    .line 994
    const-string v0, "noread"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->setModFlag(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$buildBehaviorAndVpnCard$38$her-mod-SettingsActivity(Z)V
    .locals 1

    .line 1000
    const-string v0, "offline"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->setModFlag(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 1001
    invoke-static {p0, p1}, Lher/mod/ModCore;->onOfflineToggled(Landroid/content/Context;Z)V

    .line 1002
    return-void
.end method

.method synthetic lambda$buildCategoryTabs$3$her-mod-SettingsActivity(ILandroid/view/View;)V
    .locals 0

    .line 206
    iput p1, p0, Lher/mod/SettingsActivity;->activeCategory:I

    .line 207
    iget-object p1, p0, Lher/mod/SettingsActivity;->gearSpinner:Lher/mod/DuotoneUI$GearSpinnerView;

    const/high16 p2, 0x42f00000    # 120.0f

    invoke-virtual {p1, p2}, Lher/mod/DuotoneUI$GearSpinnerView;->spinSpring(F)V

    .line 208
    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildScreen()V

    .line 209
    return-void
.end method

.method synthetic lambda$buildFontsCard$10$her-mod-SettingsActivity(I)V
    .locals 1

    .line 475
    const-string v0, "font_scale"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 476
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 477
    return-void
.end method

.method synthetic lambda$buildFontsCard$11$her-mod-SettingsActivity([II)V
    .locals 1

    .line 486
    const-string v0, "font_weight"

    aget p1, p1, p2

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 487
    invoke-static {}, Lher/mod/ModFonts;->invalidateCache()V

    .line 488
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 489
    return-void
.end method

.method synthetic lambda$buildFontsCard$12$her-mod-SettingsActivity(Landroid/view/View;)V
    .locals 1

    .line 495
    const/4 p1, 0x0

    iput-boolean p1, p0, Lher/mod/SettingsActivity;->fontImportForNickOnly:Z

    .line 496
    const-string p1, "*/*"

    const/16 v0, 0x1005

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->openFilePicker(Ljava/lang/String;I)V

    .line 497
    return-void
.end method

.method synthetic lambda$buildFramesCard$29$her-mod-SettingsActivity(Z)V
    .locals 1

    .line 864
    const-string v0, "frames_enabled"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 865
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 866
    invoke-direct {p0}, Lher/mod/SettingsActivity;->refreshNickPreview()V

    .line 867
    return-void
.end method

.method synthetic lambda$buildFramesCard$30$her-mod-SettingsActivity(ILandroid/view/View;)V
    .locals 0

    .line 905
    const-string p2, "frame_style"

    invoke-static {p0, p2, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 906
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 907
    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildScreen()V

    .line 908
    return-void
.end method

.method synthetic lambda$buildMusicSectionCard$14$her-mod-SettingsActivity(Z)V
    .locals 1

    .line 532
    const-string v0, "music_enabled"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 533
    if-nez p1, :cond_0

    invoke-static {}, Lher/mod/ModMusic;->stop()V

    .line 534
    :cond_0
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 535
    return-void
.end method

.method synthetic lambda$buildMusicSectionCard$15$her-mod-SettingsActivity(ILandroid/view/View;)V
    .locals 0

    .line 572
    invoke-static {p0, p1}, Lher/mod/ModMusic;->selectTrack(Landroid/content/Context;I)V

    .line 573
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 574
    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildScreen()V

    .line 575
    return-void
.end method

.method synthetic lambda$buildMusicSectionCard$16$her-mod-SettingsActivity(ILandroid/view/View;)V
    .locals 0

    .line 624
    const/4 p2, 0x0

    invoke-static {p0, p2, p2, p1}, Lher/mod/ModMusic;->updateCurrentMeta(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 625
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 626
    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildScreen()V

    .line 627
    return-void
.end method

.method synthetic lambda$buildMusicSectionCard$17$her-mod-SettingsActivity(Ljava/lang/String;)V
    .locals 2

    .line 637
    const/4 v0, 0x0

    const/4 v1, -0x1

    invoke-static {p0, p1, v0, v1}, Lher/mod/ModMusic;->updateCurrentMeta(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 638
    invoke-direct {p0}, Lher/mod/SettingsActivity;->refreshMusicBox()V

    .line 639
    return-void
.end method

.method synthetic lambda$buildMusicSectionCard$18$her-mod-SettingsActivity(Ljava/lang/String;)V
    .locals 2

    .line 641
    const/4 v0, 0x0

    const/4 v1, -0x1

    invoke-static {p0, v0, p1, v1}, Lher/mod/ModMusic;->updateCurrentMeta(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 642
    invoke-direct {p0}, Lher/mod/SettingsActivity;->refreshMusicBox()V

    .line 643
    return-void
.end method

.method synthetic lambda$buildMusicSectionCard$19$her-mod-SettingsActivity(Landroid/view/View;)V
    .locals 1

    .line 654
    const-string p1, "audio/*"

    const/16 v0, 0x1006

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->openFilePicker(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$buildMusicSectionCard$20$her-mod-SettingsActivity(Landroid/view/View;)V
    .locals 0

    .line 661
    invoke-static {p0}, Lher/mod/ModMusic;->removeActiveTrack(Landroid/content/Context;)V

    .line 662
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 663
    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildScreen()V

    .line 664
    return-void
.end method

.method synthetic lambda$buildScreen$0$her-mod-SettingsActivity(Landroid/view/View;)V
    .locals 0

    .line 103
    invoke-direct {p0}, Lher/mod/SettingsActivity;->finishWithApply()V

    return-void
.end method

.method synthetic lambda$buildScreen$1$her-mod-SettingsActivity(Landroid/view/View;)V
    .locals 1

    .line 132
    iget-object p1, p0, Lher/mod/SettingsActivity;->gearSpinner:Lher/mod/DuotoneUI$GearSpinnerView;

    const/high16 v0, 0x43960000    # 300.0f

    invoke-virtual {p1, v0}, Lher/mod/DuotoneUI$GearSpinnerView;->spinSpring(F)V

    .line 133
    invoke-direct {p0}, Lher/mod/SettingsActivity;->cycleThemeQuick()V

    .line 134
    return-void
.end method

.method synthetic lambda$buildScreen$2$her-mod-SettingsActivity()V
    .locals 3

    .line 147
    iget-object v0, p0, Lher/mod/SettingsActivity;->gearSpinner:Lher/mod/DuotoneUI$GearSpinnerView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/SettingsActivity;->scrollView:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    invoke-static {p0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 148
    iget-object v0, p0, Lher/mod/SettingsActivity;->gearSpinner:Lher/mod/DuotoneUI$GearSpinnerView;

    iget-object v1, p0, Lher/mod/SettingsActivity;->scrollView:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lher/mod/DuotoneUI$GearSpinnerView;->setAngleDeg(F)V

    .line 150
    :cond_0
    return-void
.end method

.method synthetic lambda$buildSegmentedRow$48$her-mod-SettingsActivity([Landroid/widget/TextView;ILher/mod/SettingsActivity$IntConsumer;Landroid/view/View;)V
    .locals 4

    .line 1230
    const/4 p4, 0x0

    move v0, p4

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_3

    .line 1231
    if-ne v0, p2, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    move v1, p4

    .line 1232
    :goto_1
    aget-object v2, p1, v0

    iget-object v3, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v1, :cond_1

    iget v3, v3, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_2

    :cond_1
    iget v3, v3, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1233
    aget-object v2, p1, v0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v1, v1, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {p0, v1}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    goto :goto_3

    :cond_2
    const/4 v1, 0x0

    :goto_3
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1230
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1235
    :cond_3
    invoke-interface {p3, p2}, Lher/mod/SettingsActivity$IntConsumer;->accept(I)V

    .line 1236
    return-void
.end method

.method synthetic lambda$buildSwitchRow$49$her-mod-SettingsActivity([ZLandroid/widget/FrameLayout;Lher/mod/SettingsActivity$BoolConsumer;Landroid/view/View;)V
    .locals 2

    .line 1276
    const/4 p4, 0x0

    aget-boolean v0, p1, p4

    xor-int/lit8 v0, v0, 0x1

    aput-boolean v0, p1, p4

    .line 1277
    iget-object v0, p0, Lher/mod/SettingsActivity;->pal:Lher/mod/ModPrefs$Palette;

    aget-boolean v1, p1, p4

    invoke-static {p2, v0, v1}, Lher/mod/DuotoneUI;->updateFlatSwitch(Landroid/widget/FrameLayout;Lher/mod/ModPrefs$Palette;Z)V

    .line 1278
    aget-boolean p1, p1, p4

    invoke-interface {p3, p1}, Lher/mod/SettingsActivity$BoolConsumer;->accept(Z)V

    .line 1279
    return-void
.end method

.method synthetic lambda$buildSystemAndRollbackCard$39$her-mod-SettingsActivity(Z)V
    .locals 1

    .line 1012
    const-string v0, "reduce_anim"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$buildSystemAndRollbackCard$40$her-mod-SettingsActivity(Z)V
    .locals 1

    .line 1018
    const-string v0, "auto_update"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$buildSystemAndRollbackCard$41$her-mod-SettingsActivity(Landroid/view/View;)V
    .locals 0

    .line 1024
    invoke-static {p0}, Lher/mod/ModUpdater;->checkManual(Landroid/app/Activity;)V

    return-void
.end method

.method synthetic lambda$buildSystemAndRollbackCard$42$her-mod-SettingsActivity(Landroid/view/View;)V
    .locals 0

    .line 1032
    const-string p1, "https://hermax-dihz.vercel.app"

    invoke-static {p0, p1}, Lher/mod/ModUpdater;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildSystemAndRollbackCard$43$her-mod-SettingsActivity(Landroid/view/View;)V
    .locals 0

    .line 1037
    const-string p1, "https://t.me/HerMaxs"

    invoke-static {p0, p1}, Lher/mod/ModUpdater;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildSystemAndRollbackCard$44$her-mod-SettingsActivity(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 3

    .line 1047
    invoke-static {p0}, Lher/mod/ModCore;->cleanAppCache(Landroid/content/Context;)J

    move-result-wide v0

    .line 1048
    long-to-float p2, v0

    const/high16 v0, 0x49800000    # 1048576.0f

    div-float/2addr p2, v0

    .line 1049
    invoke-static {p0}, Lher/mod/ModCore;->measureCacheBytes(Landroid/content/Context;)J

    move-result-wide v1

    long-to-float v1, v1

    div-float/2addr v1, v0

    .line 1050
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "\u041e\u0447\u0438\u0441\u0442\u0438\u0442\u044c \u043a\u044d\u0448 MAX (%.1f \u041c\u0411)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1051
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "\u041e\u0441\u0432\u043e\u0431\u043e\u0436\u0434\u0435\u043d\u043e %.1f \u041c\u0411"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1052
    return-void
.end method

.method synthetic lambda$buildSystemAndRollbackCard$45$her-mod-SettingsActivity(Landroid/view/View;)V
    .locals 0

    .line 1058
    invoke-direct {p0}, Lher/mod/SettingsActivity;->showRollbackDialog()V

    return-void
.end method

.method synthetic lambda$buildThemePills$9$her-mod-SettingsActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 438
    const-string p2, "theme_mode"

    invoke-static {p0, p2, p1}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 439
    invoke-static {p0}, Lher/mod/ModTheme;->notifyAppThemeRefresh(Landroid/content/Context;)V

    .line 440
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 441
    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildScreen()V

    .line 442
    return-void
.end method

.method synthetic lambda$populateCategoryCards$4$her-mod-SettingsActivity(I)V
    .locals 1

    .line 239
    const-string v0, "bubble_radius_dp"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 240
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 241
    invoke-direct {p0}, Lher/mod/SettingsActivity;->refreshPreview()V

    .line 242
    return-void
.end method

.method synthetic lambda$populateCategoryCards$5$her-mod-SettingsActivity(I)V
    .locals 1

    .line 246
    const-string v0, "card_radius_dp"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 247
    invoke-direct {p0}, Lher/mod/SettingsActivity;->refreshPreview()V

    .line 248
    return-void
.end method

.method synthetic lambda$populateCategoryCards$6$her-mod-SettingsActivity(I)V
    .locals 1

    .line 252
    const-string v0, "card_alpha"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 253
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 254
    invoke-direct {p0}, Lher/mod/SettingsActivity;->refreshPreview()V

    .line 255
    return-void
.end method

.method synthetic lambda$populateCategoryCards$7$her-mod-SettingsActivity(I)V
    .locals 1

    .line 260
    const-string v0, "padding_mode"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 261
    invoke-direct {p0}, Lher/mod/SettingsActivity;->refreshPreview()V

    .line 262
    invoke-direct {p0}, Lher/mod/SettingsActivity;->refreshMusicBox()V

    .line 263
    return-void
.end method

.method synthetic lambda$populateCategoryCards$8$her-mod-SettingsActivity(I)V
    .locals 1

    .line 268
    const-string v0, "bar_style"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 269
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 270
    invoke-direct {p0}, Lher/mod/SettingsActivity;->refreshPreview()V

    .line 271
    return-void
.end method

.method synthetic lambda$showRollbackDialog$47$her-mod-SettingsActivity(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 1097
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 1098
    invoke-static {p0}, Lher/mod/ModPrefs;->resetAllModSettings(Landroid/content/Context;)V

    .line 1099
    invoke-static {p0}, Lher/mod/ModTheme;->notifyAppThemeRefresh(Landroid/content/Context;)V

    .line 1100
    const-string p1, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0441\u0431\u0440\u043e\u0448\u0435\u043d\u044b"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1101
    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildScreen()V

    .line 1102
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 1302
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 1303
    const/4 v0, -0x1

    if-ne p2, v0, :cond_9

    if-eqz p3, :cond_9

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_0

    goto/16 :goto_5

    .line 1304
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    .line 1305
    const/16 p3, 0x1005

    const/4 v0, 0x0

    if-ne p1, p3, :cond_6

    .line 1306
    :try_start_0
    invoke-virtual {p0}, Lher/mod/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1307
    :try_start_1
    iget-boolean p2, p0, Lher/mod/SettingsActivity;->fontImportForNickOnly:Z

    if-nez p2, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    move p2, v0

    .line 1308
    :goto_0
    invoke-static {p0, p1, p2}, Lher/mod/ModFonts;->importFontFromStream(Landroid/content/Context;Ljava/io/InputStream;Z)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 1309
    iget-boolean p2, p0, Lher/mod/SettingsActivity;->fontImportForNickOnly:Z

    if-eqz p2, :cond_2

    .line 1310
    const-string p2, "nick_style"

    const/4 p3, 0x4

    invoke-static {p0, p2, p3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 1312
    :cond_2
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 1313
    const-string p2, "\u0428\u0440\u0438\u0444\u0442 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d"

    invoke-static {p0, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 1314
    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildScreen()V

    goto :goto_1

    .line 1316
    :cond_3
    const-string p2, "\u041d\u0435\u0432\u0435\u0440\u043d\u044b\u0439 .ttf / .otf \u0444\u0430\u0439\u043b"

    invoke-static {p0, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1318
    :goto_1
    if-eqz p1, :cond_5

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    .line 1306
    :catchall_0
    move-exception p2

    if-eqz p1, :cond_4

    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1318
    :catchall_2
    move-exception p1

    .line 1319
    const-string p1, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0447\u0442\u0435\u043d\u0438\u044f \u0448\u0440\u0438\u0444\u0442\u0430"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1320
    :cond_5
    :goto_3
    goto :goto_4

    .line 1321
    :cond_6
    const/16 p3, 0x1006

    if-ne p1, p3, :cond_8

    .line 1322
    invoke-static {p0, p2}, Lher/mod/ModMusic;->importTrack(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1323
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 1324
    const-string p1, "\u0422\u0440\u0435\u043a \u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d \u0432 \u043f\u043b\u0435\u0439\u043b\u0438\u0441\u0442"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1325
    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildScreen()V

    goto :goto_4

    .line 1327
    :cond_7
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0438\u043c\u043f\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0430\u0443\u0434\u0438\u043e"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1330
    :cond_8
    :goto_4
    return-void

    .line 1303
    :cond_9
    :goto_5
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 1334
    invoke-direct {p0}, Lher/mod/SettingsActivity;->finishWithApply()V

    .line 1335
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 59
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 60
    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildScreen()V

    .line 61
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 65
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 66
    invoke-direct {p0}, Lher/mod/SettingsActivity;->refreshMusicBox()V

    .line 67
    return-void
.end method
