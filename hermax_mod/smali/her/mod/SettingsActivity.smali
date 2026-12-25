.class public final Lher/mod/SettingsActivity;
.super Landroid/app/Activity;
.source "SettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/SettingsActivity$OnToggleListener;,
        Lher/mod/SettingsActivity$OnPickIntListener;
    }
.end annotation


# static fields
.field private static final REQ_FONT_PICK:I = 0x1005

.field private static final REQ_TRACK_PICK:I = 0x1006

.field private static final REQ_WP_PICK:I = 0x1007

.field private static final SEC_AYU:Ljava/lang/String; = "ayu"

.field private static final SEC_FONTS:Ljava/lang/String; = "fonts"

.field private static final SEC_PROFILE:Ljava/lang/String; = "profile"

.field private static final SEC_STORE:Ljava/lang/String; = "store"

.field private static final SEC_STREAKS:Ljava/lang/String; = "streaks"

.field private static final SEC_SYSTEM:Ljava/lang/String; = "system"

.field private static final SEC_THEME:Ljava/lang/String; = "theme"

.field private static final TAG_ISLAND_ITEM:I = 0x7f610099


# instance fields
.field private currentSection:Ljava/lang/String;

.field private fontImportForNickOnly:Z

.field private headerSub:Landroid/widget/TextView;

.field private headerTitle:Landroid/widget/TextView;

.field private initialConfigVer:I

.field private mainScroll:Landroid/widget/ScrollView;

.field private needsRestart:Z

.field private restartBar:Landroid/widget/LinearLayout;

.field private rootShell:Landroid/widget/FrameLayout;

.field private savedScrollY:I

.field private searchInput:Landroid/widget/EditText;

.field private searchQuery:Ljava/lang/String;

.field private stageHost:Landroid/widget/LinearLayout;

.field private tabsHost:Landroid/widget/LinearLayout;

.field private theme:Lher/mod/HerTheme;


# direct methods
.method static bridge synthetic -$$Nest$fgetcurrentSection(Lher/mod/SettingsActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lher/mod/SettingsActivity;->currentSection:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmainScroll(Lher/mod/SettingsActivity;)Landroid/widget/ScrollView;
    .locals 0

    iget-object p0, p0, Lher/mod/SettingsActivity;->mainScroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrestartBar(Lher/mod/SettingsActivity;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lher/mod/SettingsActivity;->restartBar:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsearchInput(Lher/mod/SettingsActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lher/mod/SettingsActivity;->searchInput:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsearchQuery(Lher/mod/SettingsActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lher/mod/SettingsActivity;->searchQuery:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstageHost(Lher/mod/SettingsActivity;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettheme(Lher/mod/SettingsActivity;)Lher/mod/HerTheme;
    .locals 0

    iget-object p0, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputfontImportForNickOnly(Lher/mod/SettingsActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lher/mod/SettingsActivity;->fontImportForNickOnly:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsearchQuery(Lher/mod/SettingsActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lher/mod/SettingsActivity;->searchQuery:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyThemePreset(Lher/mod/SettingsActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->applyThemePreset(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdp(Lher/mod/SettingsActivity;F)I
    .locals 0

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mimportConfigJson(Lher/mod/SettingsActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->importConfigJson(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlaunchFontPicker(Lher/mod/SettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/SettingsActivity;->launchFontPicker()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlaunchWallpaperPicker(Lher/mod/SettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/SettingsActivity;->launchWallpaperPicker()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmarkNeedsRestart(Lher/mod/SettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/SettingsActivity;->markNeedsRestart()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnavigateToSection(Lher/mod/SettingsActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->navigateToSection(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenTutorialSheet(Lher/mod/SettingsActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->openTutorialSheet(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderStageImmediate(Lher/mod/SettingsActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->renderStageImmediate(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrestackIslandChildren(Lher/mod/SettingsActivity;Landroid/widget/LinearLayout;)V
    .locals 0

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->restackIslandChildren(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrestartAppNow(Lher/mod/SettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/SettingsActivity;->restartAppNow()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrestyleKeepingScroll(Lher/mod/SettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/SettingsActivity;->restyleKeepingScroll()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowBackupSheet(Lher/mod/SettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/SettingsActivity;->showBackupSheet()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowCustomMonetPickerSheet(Lher/mod/SettingsActivity;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/SettingsActivity;->showCustomMonetPickerSheet()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lher/mod/SettingsActivity;->currentSection:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lher/mod/SettingsActivity;->searchQuery:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lher/mod/SettingsActivity;->savedScrollY:I

    iput v0, p0, Lher/mod/SettingsActivity;->initialConfigVer:I

    iput-boolean v0, p0, Lher/mod/SettingsActivity;->needsRestart:Z

    iput-boolean v0, p0, Lher/mod/SettingsActivity;->fontImportForNickOnly:Z

    return-void
.end method

.method private addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 8

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const v1, 0x7f610099

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->setTag(ILjava/lang/Object;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41500000    # 13.0f

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v4, Lher/mod/HerShapes$SoftEmblemDrawable;

    iget-object v5, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->surfaceElevated:I

    invoke-direct {v4, v5, v2, v2}, Lher/mod/HerShapes$SoftEmblemDrawable;-><init>(IIZ)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v5, Lher/mod/HerShapes$GlyphDrawable;

    iget-object v6, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->primaryAccent:I

    invoke-direct {v5, p2, v6}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x41900000    # 18.0f

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    const/16 v7, 0x11

    invoke-direct {p2, v6, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v3, v4, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42200000    # 40.0f

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    invoke-direct {p2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v3, v2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {p0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p3, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p3, p3, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v6, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p3, 0x41680000    # 14.5f

    invoke-virtual {v6, p3}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p3, "sans-serif-medium"

    invoke-static {p3, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p3

    invoke-virtual {v6, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {p2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p4, :cond_0

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_0

    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p4, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p4, p4, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 p4, 0x40000000    # 2.0f

    invoke-direct {p0, p4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p4

    invoke-virtual {p3, v2, p4, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    invoke-virtual {v0, p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance p3, Lher/mod/HerShapes$GlyphDrawable;

    iget-object p4, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p4, p4, Lher/mod/HerTheme;->textSecondary:I

    invoke-direct {p3, v1, p4}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x41800000    # 16.0f

    invoke-direct {p0, p4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, p4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p4

    invoke-direct {p3, v1, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Lher/mod/SettingsActivity$108;

    invoke-direct {p2, p0, p5}, Lher/mod/SettingsActivity$108;-><init>(Lher/mod/SettingsActivity;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p2

    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v8

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v9

    invoke-virtual {v4, v6, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v6, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->surfaceElevated:I

    iget-object v7, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct {p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v8

    const/high16 v9, 0x41800000    # 16.0f

    invoke-direct {p0, v9}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v9

    int-to-float v9, v9

    invoke-static {v6, v7, v8, v9}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    move v6, v3

    :goto_0
    array-length v7, v1

    const/4 v8, -0x2

    if-ge v6, v7, :cond_4

    nop

    const/4 v7, 0x1

    move/from16 v9, p4

    if-ne v6, v9, :cond_0

    move v10, v7

    goto :goto_1

    :cond_0
    move v10, v3

    :goto_1
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v12, v1, v6

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v7, 0x41480000    # 12.5f

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v7, "sans-serif-medium"

    invoke-static {v7, v10}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v7, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    if-eqz v10, :cond_1

    iget v7, v7, Lher/mod/HerTheme;->onPrimaryAccent:I

    goto :goto_2

    :cond_1
    iget v7, v7, Lher/mod/HerTheme;->textSecondary:I

    :goto_2
    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41500000    # 13.0f

    invoke-direct {p0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v12

    const/high16 v13, 0x40e00000    # 7.0f

    invoke-direct {p0, v13}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v14

    invoke-direct {p0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v13}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    invoke-virtual {v11, v12, v14, v7, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    nop

    if-eqz v10, :cond_2

    iget-object v7, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_3

    :cond_2
    move v7, v3

    :goto_3
    iget-object v10, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v10, v10, Lher/mod/HerTheme;->primaryContainer:I

    const/high16 v12, 0x41400000    # 12.0f

    invoke-direct {p0, v12}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v12

    int-to-float v12, v12

    invoke-static {v7, v10, v3, v3, v12}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v11}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v7, Lher/mod/SettingsActivity$109;

    move-object/from16 v10, p5

    invoke-direct {v7, p0, v10, v6}, Lher/mod/SettingsActivity$109;-><init>(Lher/mod/SettingsActivity;Lher/mod/SettingsActivity$OnPickIntListener;I)V

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-lez v6, :cond_3

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :cond_3
    invoke-virtual {v4, v11, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :cond_4
    invoke-virtual {v2, v4}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    move-object/from16 v3, p1

    invoke-virtual {v3, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addGroupDivider(Landroid/widget/LinearLayout;)V
    .locals 0

    return-void
.end method

.method private addHubRow(Landroid/widget/LinearLayout;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 9

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const v1, 0x7f610099

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->setTag(ILjava/lang/Object;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41700000    # 15.0f

    invoke-direct {p0, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v8

    invoke-virtual {v0, v4, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v6, Lher/mod/HerShapes$SoftEmblemDrawable;

    iget-object v7, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    invoke-virtual {v7, p2}, Lher/mod/HerTheme;->catBg(I)I

    move-result v7

    invoke-direct {v6, v7, v2, v2}, Lher/mod/HerShapes$SoftEmblemDrawable;-><init>(IIZ)V

    invoke-virtual {v4, v6}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v7, Lher/mod/HerShapes$GlyphDrawable;

    iget-object v8, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    invoke-virtual {v8, p2}, Lher/mod/HerTheme;->catFg(I)I

    move-result p2

    invoke-direct {v7, p4, p2}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 p4, 0x41a00000    # 20.0f

    invoke-direct {p0, p4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, p4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p4

    const/16 v8, 0x11

    invoke-direct {p2, v7, p4, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v6, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x42280000    # 42.0f

    invoke-direct {p0, p4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, p4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p4

    invoke-direct {p2, v6, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {p4, v2, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    iput v4, p4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    iput v4, p4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p5, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p5, p5, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v4, p5}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p5, "sans-serif-medium"

    invoke-static {p5, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p5

    invoke-virtual {v4, p5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p5, Landroid/widget/TextView;

    invoke-direct {p5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p5, p6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p6, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p6, p6, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {p5, p6}, Landroid/widget/TextView;->setTextColor(I)V

    const p6, 0x41433333    # 12.2f

    invoke-virtual {p5, p6}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p6, 0x2

    invoke-virtual {p5, p6}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object p6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p5, p6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 p6, 0x40000000    # 2.0f

    invoke-direct {p0, p6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p6

    invoke-virtual {p5, v2, p6, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p2, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance p4, Lher/mod/HerShapes$GlyphDrawable;

    iget-object p5, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p5, p5, Lher/mod/HerTheme;->textSecondary:I

    invoke-direct {p4, v1, p5}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {p2, p4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p5, 0x41800000    # 16.0f

    invoke-direct {p0, p5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p6

    invoke-direct {p0, p5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p5

    invoke-direct {p4, p6, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Lher/mod/SettingsActivity$105;

    invoke-direct {p2, p0, p3}, Lher/mod/SettingsActivity$105;-><init>(Lher/mod/SettingsActivity;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addSectionHeaderLabel(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v2, "sans-serif-medium"

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p1, p1, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41280000    # 10.5f

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p2, p2, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41880000    # 17.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addSubLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 4

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p2, p2, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41480000    # 12.5f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p2, "sans-serif-medium"

    const/4 v1, 0x1

    invoke-static {p2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, p2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V
    .locals 8

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const v1, 0x7f610099

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->setTag(ILjava/lang/Object;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41500000    # 13.0f

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {p0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v4, v2, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p2, p2, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41680000    # 14.5f

    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p2, "sans-serif-medium"

    invoke-static {p2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p3, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p3, p3, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 p3, 0x40000000    # 2.0f

    invoke-direct {p0, p3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p3

    invoke-virtual {p2, v2, p3, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Lher/mod/HerSwitch;

    iget-object p3, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    invoke-direct {p2, p0, p3, p5}, Lher/mod/HerSwitch;-><init>(Landroid/content/Context;Lher/mod/HerTheme;Z)V

    new-instance p3, Lher/mod/SettingsActivity$106;

    invoke-direct {p3, p0, p4, p6}, Lher/mod/SettingsActivity$106;-><init>(Lher/mod/SettingsActivity;Ljava/lang/String;Lher/mod/SettingsActivity$OnToggleListener;)V

    invoke-virtual {p2, p3}, Lher/mod/HerSwitch;->setOnCheckedChangeListener(Lher/mod/HerSwitch$OnCheckedChangeListener;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p3, Lher/mod/SettingsActivity$107;

    invoke-direct {p3, p0, p2}, Lher/mod/SettingsActivity$107;-><init>(Lher/mod/SettingsActivity;Lher/mod/HerSwitch;)V

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private applySystemBars()V
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Lher/mod/SettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->bgCanvas:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    iget-object v1, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->bgCanvas:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    nop

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    iget-object v2, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget-boolean v2, v2, Lher/mod/HerTheme;->isDark:Z

    if-eqz v2, :cond_1

    and-int/lit16 v1, v1, -0x2011

    goto :goto_0

    :cond_1
    or-int/lit16 v1, v1, 0x2010

    :goto_0
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :goto_1
    nop

    return-void
.end method

.method private applyThemePreset(Ljava/lang/String;)V
    .locals 1

    const-string v0, "theme_mode"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lher/mod/ModTheme;->invalidateThemeCache()V

    invoke-static {p0}, Lher/mod/ModTheme;->notifyAppThemeRefresh(Landroid/content/Context;)V

    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    invoke-direct {p0}, Lher/mod/SettingsActivity;->markNeedsRestart()V

    invoke-direct {p0}, Lher/mod/SettingsActivity;->restyleKeepingScroll()V

    return-void
.end method

.method private attachAutoIslandGrouping(Landroid/widget/LinearLayout;)V
    .locals 1

    new-instance v0, Lher/mod/SettingsActivity$104;

    invoke-direct {v0, p0, p1}, Lher/mod/SettingsActivity$104;-><init>(Lher/mod/SettingsActivity;Landroid/widget/LinearLayout;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    return-void
.end method

.method private buildFloatingRestartBar()Landroid/widget/LinearLayout;
    .locals 10

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-virtual {v0, v3, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setElevation(F)V

    iget-object v5, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->surfaceCard:I

    iget-object v6, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct {p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v7

    const/high16 v8, 0x41b00000    # 22.0f

    invoke-direct {p0, v8}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v8

    int-to-float v8, v8

    invoke-static {v5, v6, v7, v8}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0x8

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget-object v6, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->primaryContainer:I

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v6, v1, v1, v2}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v6, Lher/mod/HerShapes$GlyphDrawable;

    iget-object v7, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->primaryAccent:I

    const/16 v8, 0x21

    invoke-direct {v6, v8, v7}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v7, 0x41900000    # 18.0f

    invoke-direct {p0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v8

    invoke-direct {p0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    const/16 v9, 0x11

    invoke-direct {v6, v8, v7, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v5, v2, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42100000    # 36.0f

    invoke-direct {p0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {v2, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-direct {p0, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    iput v3, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "\u0415\u0441\u0442\u044c \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u044f"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v4, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const-string v4, "sans-serif-medium"

    invoke-static {v4, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "\u041f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 MAX \u0434\u043b\u044f \u043f\u0440\u0438\u043c\u0435\u043d\u0435\u043d\u0438\u044f"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v7, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41300000    # 11.0f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "\u041f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41480000    # 12.5f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v4, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41100000    # 9.0f

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    invoke-virtual {v2, v4, v6, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v4, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->primaryAccent:I

    iget-object v5, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->primaryContainer:I

    invoke-direct {p0, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v4, v5, v1, v1, v3}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v2}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v1, Lher/mod/SettingsActivity$110;

    invoke-direct {v1, p0}, Lher/mod/SettingsActivity$110;-><init>(Lher/mod/SettingsActivity;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private buildHeaderSeedPicker()Landroid/widget/LinearLayout;
    .locals 13

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v2, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->surfaceElevated:I

    iget-object v3, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct {p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v4

    const/high16 v5, 0x41900000    # 18.0f

    invoke-direct {p0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-static {v2, v3, v4, v5}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {p0}, Lher/mod/HerTheme;->getThemePreset(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "emerald"

    const-string v4, "mono"

    const-string v5, "violet"

    const-string v6, "ocean"

    filled-new-array {v5, v6, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const v4, -0xcb96c1

    const v5, -0xc5c5be

    const v6, -0x98af5c

    const v7, -0xe4a274

    filled-new-array {v6, v7, v4, v5}, [I

    move-result-object v4

    const v5, -0x632b5d

    const v6, -0x1b1b14

    const v7, -0x2f4301

    const v8, -0x702f01

    filled-new-array {v7, v8, v5, v6}, [I

    move-result-object v5

    move v6, v1

    :goto_0
    const/4 v7, 0x4

    if-ge v6, v7, :cond_3

    aget-object v7, v3, v6

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    new-instance v9, Landroid/view/View;

    invoke-direct {v9, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget-object v10, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget-boolean v10, v10, Lher/mod/HerTheme;->isDark:Z

    if-eqz v10, :cond_0

    aget v10, v5, v6

    goto :goto_1

    :cond_0
    aget v10, v4, v6

    :goto_1
    if-eqz v8, :cond_1

    iget-object v8, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v8, v8, Lher/mod/HerTheme;->textPrimary:I

    const v11, 0x3fe66666    # 1.8f

    invoke-direct {p0, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    const/high16 v12, 0x40d00000    # 6.5f

    invoke-direct {p0, v12}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v12

    int-to-float v12, v12

    invoke-static {v10, v8, v11, v12}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    :cond_1
    invoke-static {v10, v1, v1}, Lher/mod/HerShapes;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_2
    invoke-static {v9}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v8, Lher/mod/SettingsActivity$11;

    invoke-direct {v8, p0, v7}, Lher/mod/SettingsActivity$11;-><init>(Lher/mod/SettingsActivity;Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x41980000    # 19.0f

    invoke-direct {p0, v8}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v10

    invoke-direct {p0, v8}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v8

    invoke-direct {v7, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-lez v6, :cond_2

    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {p0, v8}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :cond_2
    invoke-virtual {v0, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method private buildHeroCard()Landroid/widget/LinearLayout;
    .locals 19

    move-object/from16 v1, p0

    iget-object v0, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v0, v0, Lher/mod/HerTheme;->surfaceCard:I

    iget-object v2, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->primaryContainer:I

    const v3, 0x3f19999a    # 0.6f

    invoke-static {v0, v2, v3}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v5

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {v1, v0}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    const/high16 v6, 0x41700000    # 15.0f

    invoke-direct {v1, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {v1, v0}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v0

    invoke-direct {v1, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-virtual {v2, v4, v7, v0, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v4, v0, Lher/mod/HerTheme;->surfaceCard:I

    iget-object v0, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v0, Lher/mod/HerTheme;->primaryAccent:I

    iget-object v0, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v0, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v8

    const/high16 v0, 0x41d00000    # 26.0f

    invoke-direct {v1, v0}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v0

    int-to-float v9, v0

    invoke-static/range {v4 .. v9}, Lher/mod/HerShapes;->storefrontHeroDrawable(IIIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v0, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41500000    # 13.0f

    invoke-direct {v1, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    iput v7, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v10, "MAX 26.34.1 \u00b7 Material 3 Expressive"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v10, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v10, v10, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x41280000    # 10.5f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v11, "sans-serif-medium"

    invoke-static {v11, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v12, 0x41200000    # 10.0f

    invoke-direct {v1, v12}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    const/high16 v14, 0x40800000    # 4.0f

    invoke-direct {v1, v14}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v15

    invoke-direct {v1, v12}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v12

    invoke-direct {v1, v14}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    invoke-virtual {v9, v13, v15, v12, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v4, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->surfaceCard:I

    const v12, 0xffffff

    and-int/2addr v4, v12

    const/high16 v13, -0x22000000

    or-int/2addr v4, v13

    iget-object v13, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v13, v13, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v15

    const/high16 v12, 0x42c60000    # 99.0f

    invoke-direct {v1, v12}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v12

    int-to-float v12, v12

    invoke-static {v4, v13, v15, v12}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v7, v3, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v9, "2.7.1"

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v9, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v9, v9, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v9, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v4, v9, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {v1, v9}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v10

    invoke-direct {v1, v14}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    invoke-direct {v1, v9}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v15

    invoke-direct {v1, v14}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v14

    invoke-virtual {v4, v10, v13, v15, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v10, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v10, v10, Lher/mod/HerTheme;->surfaceElevated:I

    iget-object v13, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v13, v13, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v14

    invoke-direct {v1, v9}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v15

    int-to-float v15, v15

    invoke-static {v10, v13, v14, v15}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v13

    invoke-static {v1, v13, v14, v3, v7}, Lher/mod/HerBadgesV3;->getOrderedBadgeIds(Landroid/content/Context;JZI)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    move v10, v0

    goto :goto_0

    :cond_0
    move v10, v7

    :goto_0
    const-string v0, "self_vibe"

    const-string v15, ""

    invoke-static {v1, v0, v15}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerDialogs;->cleanVibeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {p0 .. p0}, Lher/mod/ModMusic;->currentTrack(Landroid/content/Context;)Lher/mod/ModMusic$TrackItem;

    move-result-object v9

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-direct {v1, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v0

    invoke-virtual {v5, v7, v0, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    nop

    :try_start_0
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getFrameStyle(Landroid/content/Context;)I

    move-result v0

    const/16 v6, 0x38

    invoke-static {v1, v0, v6}, Lher/mod/ModFrames;->makeFramePreviewView(Landroid/content/Context;II)Landroid/widget/FrameLayout;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    :goto_1
    const/16 v7, 0x22

    if-eqz v0, :cond_1

    new-instance v12, Landroid/widget/FrameLayout;

    invoke-direct {v12, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v3, Lher/mod/HerShapes$ScallopedDrawable;

    iget-object v6, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->primaryContainer:I

    move-object/from16 v17, v15

    iget-object v15, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v15, v15, Lher/mod/HerTheme;->primaryAccent:I

    move/from16 v18, v10

    const/16 v10, 0xc

    invoke-direct {v3, v6, v15, v7, v10}, Lher/mod/HerShapes$ScallopedDrawable;-><init>(IIII)V

    invoke-virtual {v12, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x42200000    # 40.0f

    invoke-direct {v1, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {v1, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v10

    const/16 v6, 0x11

    invoke-direct {v3, v7, v10, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v12, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v7, 0x42600000    # 56.0f

    invoke-direct {v1, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v10

    invoke-direct {v1, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v12

    invoke-direct {v3, v10, v12, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v8, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    :cond_1
    move/from16 v18, v10

    move-object/from16 v17, v15

    new-instance v0, Lher/mod/HerShapes$ScallopedDrawable;

    iget-object v3, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->primaryContainer:I

    iget-object v6, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->primaryAccent:I

    const/16 v10, 0xc

    invoke-direct {v0, v3, v6, v7, v10}, Lher/mod/HerShapes$ScallopedDrawable;-><init>(IIII)V

    invoke-virtual {v8, v0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_2
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42600000    # 56.0f

    invoke-direct {v1, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {v1, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    invoke-direct {v0, v6, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v3, v7, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x41500000    # 13.0f

    invoke-direct {v1, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-wide/16 v7, 0x0

    cmp-long v7, v13, v7

    if-lez v7, :cond_2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    :cond_2
    const-string v8, "\u041c\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c HerMax"

    :goto_3
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v8, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v8, v8, Lher/mod/HerTheme;->heroTextPrimary:I

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41940000    # 18.5f

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-static {v11, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_3

    move-object/from16 v8, v16

    goto :goto_5

    :cond_3
    const-string v8, "music_enabled"

    const/4 v10, 0x1

    invoke-static {v1, v8, v10}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_5

    if-eqz v9, :cond_5

    iget-object v8, v9, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    if-eqz v8, :cond_5

    iget-object v8, v9, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_5

    iget-object v8, v9, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    iget-object v10, v9, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    if-eqz v10, :cond_4

    iget-object v10, v9, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_4

    iget-object v9, v9, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, " \u2014 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    goto :goto_4

    :cond_4
    move-object/from16 v15, v17

    :goto_4
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v8, v16

    goto :goto_5

    :cond_5
    if-lez v7, :cond_6

    const-string v16, "\u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u0434\u043b\u044f \u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u044f MAX ID"

    move-object/from16 v8, v16

    goto :goto_5

    :cond_6
    const-string v16, "\u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043f\u0440\u043e\u0444\u0438\u043b\u044c MAX \u0434\u043b\u044f \u043e\u0431\u043b\u0430\u0447\u043d\u043e\u0439 \u043f\u0440\u0438\u0432\u044f\u0437\u043a\u0438"

    move-object/from16 v8, v16

    :goto_5
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v8, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v8, v8, Lher/mod/HerTheme;->heroTextSecondary:I

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const v8, 0x41433333    # 12.2f

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-lez v7, :cond_7

    new-instance v7, Lher/mod/SettingsActivity$13;

    invoke-direct {v7, v1, v13, v14}, Lher/mod/SettingsActivity$13;-><init>(Lher/mod/SettingsActivity;J)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_7
    if-eqz v4, :cond_9

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_9

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v8, 0x40e00000    # 7.0f

    invoke-direct {v1, v8}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v8

    invoke-virtual {v6, v7, v8, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    const/16 v8, 0x8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    const/4 v8, 0x0

    :goto_6
    if-ge v8, v7, :cond_8

    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/high16 v11, 0x41a00000    # 20.0f

    invoke-direct {v1, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    invoke-static {v9, v11}, Lher/mod/HerBadgesV3;->createBadgeDrawable(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x40a00000    # 5.0f

    invoke-direct {v1, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    iput v11, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v11, Lher/mod/SettingsActivity$14;

    invoke-direct {v11, v1, v13, v14, v9}, Lher/mod/SettingsActivity$14;-><init>(Lher/mod/SettingsActivity;JLjava/lang/String;)V

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v6, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    :cond_8
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_9
    invoke-virtual {v5, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget-object v3, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41500000    # 13.0f

    invoke-direct {v1, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    const/high16 v4, 0x41300000    # 11.0f

    invoke-direct {v1, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v5, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaks;->countActiveStreaks(Landroid/content/Context;)I

    move-result v0

    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaksV2;->getFreezeCount(Landroid/content/Context;)I

    move-result v3

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    if-lez v18, :cond_a

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v7, v18

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/34"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_7

    :cond_a
    const-string v5, "34"

    :goto_7
    const/16 v6, 0x12

    const-string v7, "\u0417\u043d\u0430\u0447\u043a\u0438"

    const/4 v8, 0x1

    invoke-direct {v1, v6, v7, v5, v8}, Lher/mod/SettingsActivity;->makeStatTile(ILjava/lang/String;Ljava/lang/String;Z)Landroid/widget/LinearLayout;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v5, "\u0421\u0435\u0440\u0438\u0438"

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/16 v6, 0xa

    invoke-direct {v1, v6, v5, v0, v8}, Lher/mod/SettingsActivity;->makeStatTile(ILjava/lang/String;Ljava/lang/String;Z)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "x24\u0447"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x7

    const-string v5, "\u0429\u0438\u0442\u044b"

    const/4 v6, 0x0

    invoke-direct {v1, v3, v5, v0, v6}, Lher/mod/SettingsActivity;->makeStatTile(ILjava/lang/String;Ljava/lang/String;Z)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {v1, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v6, v3, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v3, Lher/mod/SettingsActivity$15;

    invoke-direct {v3, v1}, Lher/mod/SettingsActivity$15;-><init>(Lher/mod/SettingsActivity;)V

    const-string v4, "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0432 \u043e\u0431\u043b\u0430\u043a\u043e"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v3}, Lher/mod/SettingsActivity;->makeHeroPill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const v5, 0x3f933333    # 1.15f

    const/4 v7, -0x2

    invoke-direct {v4, v6, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {v1, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Lher/mod/SettingsActivity$16;

    invoke-direct {v3, v1}, Lher/mod/SettingsActivity$16;-><init>(Lher/mod/SettingsActivity;)V

    const-string v4, "\u0412\u0432\u0435\u0441\u0442\u0438 \u043a\u043e\u0434"

    invoke-direct {v1, v4, v6, v3}, Lher/mod/SettingsActivity;->makeHeroPill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const v5, 0x3f59999a    # 0.85f

    const/4 v7, -0x2

    invoke-direct {v4, v6, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {v1, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v4, 0x42200000    # 40.0f

    invoke-direct {v1, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    iget-object v5, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->surfaceCard:I

    const v6, 0xffffff

    and-int/2addr v5, v6

    const/high16 v6, -0x28000000

    or-int/2addr v5, v6

    iget-object v6, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->primaryContainer:I

    iget-object v7, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v8

    const/high16 v9, 0x41500000    # 13.0f

    invoke-direct {v1, v9}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v9

    int-to-float v9, v9

    invoke-static {v5, v6, v7, v8, v9}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v6, Lher/mod/HerShapes$GlyphDrawable;

    iget-object v7, v1, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->primaryAccent:I

    const/16 v8, 0x21

    invoke-direct {v6, v8, v7}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v7, 0x41900000    # 18.0f

    invoke-direct {v1, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v8

    invoke-direct {v1, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    const/16 v9, 0x11

    invoke-direct {v6, v8, v7, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v3}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v5, Lher/mod/SettingsActivity$17;

    invoke-direct {v5, v1}, Lher/mod/SettingsActivity$17;-><init>(Lher/mod/SettingsActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v2
.end method

.method private buildLiveShowcaseCard()Landroid/widget/LinearLayout;
    .locals 16

    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v3, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->surfaceCard:I

    iget-object v4, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v5

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-direct {v0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    int-to-float v7, v7

    invoke-static {v3, v4, v5, v7}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v8

    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->surfaceCard:I

    iget-object v8, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v8, v8, Lher/mod/HerTheme;->primaryContainer:I

    const v9, 0x3ee66666    # 0.45f

    invoke-static {v3, v8, v9}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v3

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v11, 0x41700000    # 15.0f

    invoke-direct {v0, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    const/high16 v12, 0x41400000    # 12.0f

    invoke-direct {v0, v12}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v12}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v15

    invoke-virtual {v8, v11, v13, v14, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v11, Landroid/graphics/drawable/GradientDrawable;

    sget-object v13, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget-object v14, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v14, v14, Lher/mod/HerTheme;->surfaceCard:I

    filled-new-array {v14, v3}, [I

    move-result-object v3

    invoke-direct {v11, v13, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-direct {v0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/16 v6, 0x8

    new-array v6, v6, [F

    aput v3, v6, v9

    aput v3, v6, v2

    const/4 v13, 0x2

    aput v3, v6, v13

    const/4 v14, 0x3

    aput v3, v6, v14

    const/4 v3, 0x4

    const/4 v14, 0x0

    aput v14, v6, v3

    const/4 v3, 0x5

    aput v14, v6, v3

    const/4 v3, 0x6

    aput v14, v6, v3

    const/4 v3, 0x7

    aput v14, v6, v3

    invoke-virtual {v11, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v11, "\u0411\u044b\u0441\u0442\u0440\u044b\u0439 \u0434\u043e\u0441\u0442\u0443\u043f"

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v11, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v11, v11, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v11, 0x41300000    # 11.0f

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v14, "sans-serif-medium"

    invoke-static {v14, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getBarStyle(Landroid/content/Context;)I

    move-result v6

    if-ne v6, v13, :cond_0

    const-string v6, "Liquid Glass"

    goto :goto_0

    :cond_0
    if-ne v6, v2, :cond_1

    const-string v6, "\u041a\u0430\u043f\u0441\u0443\u043b\u0430 M3"

    goto :goto_0

    :cond_1
    const-string v6, "\u0421\u0442\u0430\u043d\u0434\u0430\u0440\u0442"

    :goto_0
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getFrameStyle(Landroid/content/Context;)I

    move-result v13

    invoke-static {v13}, Lher/mod/ModFrames;->styleName(I)Ljava/lang/String;

    move-result-object v13

    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u0414\u043e\u043a: "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u00b7 \u0420\u0430\u043c\u043a\u0430: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v6, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v15, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41580000    # 13.5f

    invoke-virtual {v15, v6}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v15, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-static {v14, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-virtual {v15, v9, v7, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v7, v9, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f \u0442\u0435\u043c\u043e\u0439"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v7, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41380000    # 11.5f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v14, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-direct {v0, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    const/high16 v15, 0x40c00000    # 6.0f

    invoke-direct {v0, v15}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v15}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v15

    invoke-virtual {v3, v13, v7, v6, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v6, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->surfaceCard:I

    iget-object v7, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->primaryContainer:I

    iget-object v13, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v13, v13, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v15

    invoke-direct {v0, v12}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-static {v6, v7, v13, v15, v5}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v3}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v5, Lher/mod/SettingsActivity$18;

    invoke-direct {v5, v0}, Lher/mod/SettingsActivity$18;-><init>(Lher/mod/SettingsActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget-object v5, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-virtual {v3, v5}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v6

    invoke-direct {v5, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static/range {p0 .. p0}, Lher/mod/ModMusic;->currentTrack(Landroid/content/Context;)Lher/mod/ModMusic$TrackItem;

    move-result-object v3

    const-string v4, "music_preview_url"

    const-string v5, ""

    invoke-static {v0, v4, v5}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v3, :cond_2

    iget-object v5, v3, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    if-eqz v5, :cond_2

    iget-object v5, v3, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    iget-object v5, v3, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    const-string v6, "synth:"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    move v5, v2

    goto :goto_1

    :cond_2
    move v5, v9

    :goto_1
    if-eqz v4, :cond_4

    const-string v6, "http://"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "https://"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    :cond_3
    move v6, v2

    goto :goto_2

    :cond_4
    move v6, v9

    :goto_2
    if-eqz v6, :cond_5

    invoke-static {v4}, Lher/mod/ModMusicV2;->isStreamingUrl(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_6

    :cond_5
    invoke-static {}, Lher/mod/ModMusic;->isPlaying()Z

    move-result v7

    if-eqz v7, :cond_7

    :cond_6
    move v7, v2

    goto :goto_3

    :cond_7
    move v7, v9

    :goto_3
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x10

    invoke-virtual {v8, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v15, 0x41600000    # 14.0f

    invoke-direct {v0, v15}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v15}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v12}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    invoke-virtual {v8, v13, v9, v15, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget-object v11, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v11, v11, Lher/mod/HerTheme;->primaryContainer:I

    iget-object v13, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v13, v13, Lher/mod/HerTheme;->primaryAccent:I

    invoke-static {v11, v13}, Lher/mod/HerShapes;->rippleOval(II)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v13, Lher/mod/HerShapes$GlyphDrawable;

    if-eqz v7, :cond_8

    const/16 v7, 0x10

    goto :goto_4

    :cond_8
    const/16 v7, 0x14

    :goto_4
    iget-object v15, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v15, v15, Lher/mod/HerTheme;->primaryAccent:I

    invoke-direct {v13, v7, v15}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v13, 0x41880000    # 17.0f

    invoke-direct {v0, v13}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v13}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    const/16 v12, 0x11

    invoke-direct {v7, v15, v13, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v9, v11, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v9}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v7, Lher/mod/SettingsActivity$19;

    invoke-direct {v7, v0, v6, v4, v5}, Lher/mod/SettingsActivity$19;-><init>(Lher/mod/SettingsActivity;ZLjava/lang/String;Z)V

    invoke-virtual {v9, v7}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42180000    # 38.0f

    invoke-direct {v0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v7, 0x0

    invoke-direct {v5, v7, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x41300000    # 11.0f

    invoke-direct {v0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v3, :cond_9

    iget-object v7, v3, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    if-eqz v7, :cond_9

    iget-object v7, v3, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_9

    iget-object v7, v3, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    goto :goto_5

    :cond_9
    const-string v7, "\u041c\u0443\u0437\u044b\u043a\u0430 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435"

    :goto_5
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v7, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41580000    # 13.5f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-static {v14, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v3, :cond_a

    iget-object v7, v3, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    if-eqz v7, :cond_a

    iget-object v7, v3, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_a

    iget-object v3, v3, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    goto :goto_6

    :cond_a
    const-string v3, "\u041d\u0430\u0439\u0434\u0438\u0442\u0435 \u0442\u0440\u0435\u043a \u0438\u043b\u0438 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 MP3"

    :goto_6
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41380000    # 11.5f

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "\u0422\u0440\u0435\u043a\u0438"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v4, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41380000    # 11.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v14, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v2, 0x41300000    # 11.0f

    invoke-direct {v0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-direct {v0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    invoke-direct {v0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    invoke-virtual {v3, v4, v6, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v2, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->surfaceElevated:I

    iget-object v4, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->primaryContainer:I

    iget-object v5, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v6

    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    int-to-float v7, v7

    invoke-static {v2, v4, v5, v6, v7}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v3}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v2, Lher/mod/SettingsActivity$20;

    invoke-direct {v2, v0}, Lher/mod/SettingsActivity$20;-><init>(Lher/mod/SettingsActivity;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method private buildShell()V
    .locals 16

    move-object/from16 v0, p0

    iget v1, v0, Lher/mod/SettingsActivity;->savedScrollY:I

    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v2

    iput-object v2, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->applySystemBars()V

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lher/mod/SettingsActivity;->rootShell:Landroid/widget/FrameLayout;

    iget-object v2, v0, Lher/mod/SettingsActivity;->rootShell:Landroid/widget/FrameLayout;

    iget-object v3, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->bgCanvas:I

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v5, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget-boolean v5, v5, Lher/mod/HerTheme;->isDark:Z

    if-eqz v5, :cond_0

    iget-object v5, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->bgCanvas:I

    iget-object v6, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->surfaceCard:I

    const v7, 0x3f3851ec    # 0.72f

    invoke-static {v5, v6, v7}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v5

    goto :goto_0

    :cond_0
    iget-object v5, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->surfaceCard:I

    :goto_0
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-static/range {p0 .. p0}, Lher/mod/HerSheet;->resolveStatusBarHeight(Landroid/content/Context;)I

    move-result v8

    const/high16 v9, 0x41600000    # 14.0f

    invoke-direct {v0, v9}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v10

    const/high16 v11, 0x41200000    # 10.0f

    invoke-direct {v0, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v12

    add-int/2addr v12, v8

    invoke-direct {v0, v9}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v14

    invoke-virtual {v5, v10, v12, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v10, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v10, v10, Lher/mod/HerTheme;->textPrimary:I

    iget-object v12, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v12, v12, Lher/mod/HerTheme;->surfaceElevated:I

    new-instance v13, Lher/mod/SettingsActivity$2;

    invoke-direct {v13, v0}, Lher/mod/SettingsActivity$2;-><init>(Lher/mod/SettingsActivity;)V

    invoke-direct {v0, v6, v10, v12, v13}, Lher/mod/SettingsActivity;->makeCircleIconBtn(IIILandroid/view/View$OnClickListener;)Landroid/widget/FrameLayout;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v12, v6, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {v0, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v15

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-direct {v0, v14}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    invoke-virtual {v12, v15, v6, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v11, v0, Lher/mod/SettingsActivity;->headerTitle:Landroid/widget/TextView;

    iget-object v11, v0, Lher/mod/SettingsActivity;->headerTitle:Landroid/widget/TextView;

    iget-object v15, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v15, v15, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v11, v0, Lher/mod/SettingsActivity;->headerTitle:Landroid/widget/TextView;

    const/high16 v15, 0x418c0000    # 17.5f

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v11, v0, Lher/mod/SettingsActivity;->headerTitle:Landroid/widget/TextView;

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v11, v0, Lher/mod/SettingsActivity;->headerTitle:Landroid/widget/TextView;

    sget-object v15, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v11, v0, Lher/mod/SettingsActivity;->headerTitle:Landroid/widget/TextView;

    const-string v15, "sans-serif-medium"

    invoke-static {v15, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v11, v0, Lher/mod/SettingsActivity;->headerSub:Landroid/widget/TextView;

    iget-object v11, v0, Lher/mod/SettingsActivity;->headerSub:Landroid/widget/TextView;

    iget-object v15, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v15, v15, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v11, v0, Lher/mod/SettingsActivity;->headerSub:Landroid/widget/TextView;

    const/high16 v15, 0x41280000    # 10.5f

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v11, v0, Lher/mod/SettingsActivity;->headerSub:Landroid/widget/TextView;

    sget-object v15, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v11, v0, Lher/mod/SettingsActivity;->headerSub:Landroid/widget/TextView;

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v11, v0, Lher/mod/SettingsActivity;->headerSub:Landroid/widget/TextView;

    sget-object v15, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v11, v0, Lher/mod/SettingsActivity;->headerTitle:Landroid/widget/TextView;

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v11, v0, Lher/mod/SettingsActivity;->headerSub:Landroid/widget/TextView;

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v5, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->buildHeaderSeedPicker()Landroid/widget/LinearLayout;

    move-result-object v10

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v0, v14}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v5, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    nop

    iget-object v10, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget-boolean v10, v10, Lher/mod/HerTheme;->isDark:Z

    if-eqz v10, :cond_1

    const/16 v10, 0x1a

    goto :goto_1

    :cond_1
    const/16 v10, 0x26

    :goto_1
    iget-object v11, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v11, v11, Lher/mod/HerTheme;->textPrimary:I

    iget-object v12, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v12, v12, Lher/mod/HerTheme;->surfaceElevated:I

    new-instance v15, Lher/mod/SettingsActivity$3;

    invoke-direct {v15, v0}, Lher/mod/SettingsActivity$3;-><init>(Lher/mod/SettingsActivity;)V

    invoke-direct {v0, v10, v11, v12, v15}, Lher/mod/SettingsActivity;->makeCircleIconBtn(IIILandroid/view/View$OnClickListener;)Landroid/widget/FrameLayout;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Landroid/view/View;

    invoke-direct {v10, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget-object v11, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v11, v11, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-virtual {v10, v11}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v12

    const/4 v15, -0x1

    invoke-direct {v11, v15, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v0, v9}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    const/high16 v12, 0x41300000    # 11.0f

    invoke-direct {v0, v12}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v9}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    const/high16 v9, 0x41100000    # 9.0f

    invoke-direct {v0, v9}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v9

    invoke-virtual {v10, v11, v15, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v7, 0x41500000    # 13.0f

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    const/high16 v11, 0x40a00000    # 5.0f

    invoke-direct {v0, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    const/high16 v15, 0x41000000    # 8.0f

    invoke-direct {v0, v15}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    invoke-virtual {v9, v7, v13, v6, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v6, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->surfaceCard:I

    iget-object v7, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v11

    const/high16 v13, 0x41900000    # 18.0f

    invoke-direct {v0, v13}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    int-to-float v13, v13

    invoke-static {v6, v7, v11, v13}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v7, Lher/mod/HerShapes$GlyphDrawable;

    iget-object v11, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v11, v11, Lher/mod/HerTheme;->textSecondary:I

    const/16 v13, 0x9

    invoke-direct {v7, v13, v11}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x41880000    # 17.0f

    invoke-direct {v0, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    invoke-direct {v7, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/EditText;

    invoke-direct {v6, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lher/mod/SettingsActivity;->searchInput:Landroid/widget/EditText;

    iget-object v6, v0, Lher/mod/SettingsActivity;->searchInput:Landroid/widget/EditText;

    const-string v7, "\u041f\u043e\u0438\u0441\u043a \u043f\u043e \u0444\u0443\u043d\u043a\u0446\u0438\u044f\u043c \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u043c..."

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v6, v0, Lher/mod/SettingsActivity;->searchInput:Landroid/widget/EditText;

    iget-object v7, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setHintTextColor(I)V

    iget-object v6, v0, Lher/mod/SettingsActivity;->searchInput:Landroid/widget/EditText;

    iget-object v7, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v6, v0, Lher/mod/SettingsActivity;->searchInput:Landroid/widget/EditText;

    const v7, 0x415ccccd    # 13.8f

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v6, v0, Lher/mod/SettingsActivity;->searchInput:Landroid/widget/EditText;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v6, v0, Lher/mod/SettingsActivity;->searchInput:Landroid/widget/EditText;

    invoke-virtual {v6, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v6, v0, Lher/mod/SettingsActivity;->searchInput:Landroid/widget/EditText;

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v14}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    invoke-direct {v0, v15}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v14}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v14

    invoke-virtual {v6, v7, v11, v13, v14}, Landroid/widget/EditText;->setPadding(IIII)V

    iget-object v6, v0, Lher/mod/SettingsActivity;->searchInput:Landroid/widget/EditText;

    iget-object v7, v0, Lher/mod/SettingsActivity;->searchQuery:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v6, v0, Lher/mod/SettingsActivity;->searchQuery:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    iget-object v6, v0, Lher/mod/SettingsActivity;->searchInput:Landroid/widget/EditText;

    iget-object v7, v0, Lher/mod/SettingsActivity;->searchQuery:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setSelection(I)V

    :cond_2
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "/"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v7, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v7, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 v7, 0x40e00000    # 7.0f

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    const/high16 v12, 0x40000000    # 2.0f

    invoke-direct {v0, v12}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v12}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    invoke-virtual {v6, v11, v13, v14, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v3, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->surfaceElevated:I

    iget-object v11, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v11, v11, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v13

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    int-to-float v7, v7

    invoke-static {v3, v11, v13, v7}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v3, v0, Lher/mod/SettingsActivity;->searchQuery:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const/16 v7, 0x8

    if-eqz v3, :cond_3

    const/4 v3, 0x0

    goto :goto_2

    :cond_3
    move v3, v7

    :goto_2
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setVisibility(I)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget-object v11, v0, Lher/mod/SettingsActivity;->searchQuery:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_4

    goto :goto_3

    :cond_4
    const/4 v7, 0x0

    :goto_3
    invoke-virtual {v3, v7}, Landroid/widget/FrameLayout;->setVisibility(I)V

    new-instance v7, Landroid/widget/ImageView;

    invoke-direct {v7, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v11, Lher/mod/HerShapes$GlyphDrawable;

    iget-object v13, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v13, v13, Lher/mod/HerTheme;->textSecondary:I

    const/4 v14, 0x2

    invoke-direct {v11, v14, v13}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v13, 0x41700000    # 15.0f

    invoke-direct {v0, v13}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v13}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    const/16 v12, 0x11

    invoke-direct {v11, v14, v13, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v3, v7, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Lher/mod/SettingsActivity$4;

    invoke-direct {v7, v0}, Lher/mod/SettingsActivity$4;-><init>(Lher/mod/SettingsActivity;)V

    invoke-virtual {v3, v7}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v7, v0, Lher/mod/SettingsActivity;->searchInput:Landroid/widget/EditText;

    new-instance v11, Lher/mod/SettingsActivity$5;

    invoke-direct {v11, v0, v3, v6}, Lher/mod/SettingsActivity$5;-><init>(Lher/mod/SettingsActivity;Landroid/widget/FrameLayout;Landroid/widget/TextView;)V

    invoke-virtual {v7, v11}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v7, v0, Lher/mod/SettingsActivity;->searchInput:Landroid/widget/EditText;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, -0x2

    const/4 v14, 0x0

    invoke-direct {v11, v14, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x41f00000    # 30.0f

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {v6, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    const/4 v11, 0x0

    invoke-direct {v3, v11, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {v0, v15}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v4, v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->primaryAccent:I

    iget-object v6, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->surfaceCard:I

    new-instance v7, Lher/mod/SettingsActivity$6;

    invoke-direct {v7, v0}, Lher/mod/SettingsActivity$6;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v9, 0x18

    invoke-direct {v0, v9, v3, v6, v7}, Lher/mod/SettingsActivity;->makeCircleIconBtn(IIILandroid/view/View$OnClickListener;)Landroid/widget/FrameLayout;

    move-result-object v3

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42200000    # 40.0f

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {v6, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lher/mod/SettingsActivity;->tabsHost:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lher/mod/SettingsActivity;->tabsHost:Landroid/widget/LinearLayout;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v3, v0, Lher/mod/SettingsActivity;->tabsHost:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lher/mod/SettingsActivity;->mainScroll:Landroid/widget/ScrollView;

    iget-object v3, v0, Lher/mod/SettingsActivity;->mainScroll:Landroid/widget/ScrollView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v3, v0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {v0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    invoke-static/range {p0 .. p0}, Lher/mod/HerSheet;->resolveNavBarHeight(Landroid/content/Context;)I

    move-result v9

    const/high16 v10, 0x42d00000    # 104.0f

    invoke-direct {v0, v10}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v10

    add-int/2addr v9, v10

    invoke-virtual {v3, v6, v7, v4, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v3, v0, Lher/mod/SettingsActivity;->mainScroll:Landroid/widget/ScrollView;

    iget-object v4, v0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    iget-object v3, v0, Lher/mod/SettingsActivity;->mainScroll:Landroid/widget/ScrollView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x1

    const/4 v9, 0x0

    invoke-direct {v4, v7, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, v0, Lher/mod/SettingsActivity;->rootShell:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->buildFloatingRestartBar()Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, v0, Lher/mod/SettingsActivity;->restartBar:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x50

    const/4 v4, -0x2

    invoke-direct {v2, v7, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {v0, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    invoke-direct {v0, v15}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-static/range {p0 .. p0}, Lher/mod/HerSheet;->resolveNavBarHeight(Landroid/content/Context;)I

    move-result v9

    invoke-direct {v0, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    add-int/2addr v9, v3

    invoke-virtual {v2, v4, v6, v7, v9}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v3, v0, Lher/mod/SettingsActivity;->rootShell:Landroid/widget/FrameLayout;

    iget-object v4, v0, Lher/mod/SettingsActivity;->restartBar:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    nop

    iget-object v3, v0, Lher/mod/SettingsActivity;->rootShell:Landroid/widget/FrameLayout;

    new-instance v4, Lher/mod/SettingsActivity$7;

    invoke-direct {v4, v0, v8, v5, v2}, Lher/mod/SettingsActivity$7;-><init>(Lher/mod/SettingsActivity;ILandroid/widget/LinearLayout;Landroid/widget/FrameLayout$LayoutParams;)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    iget-object v2, v0, Lher/mod/SettingsActivity;->rootShell:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Lher/mod/SettingsActivity;->setContentView(Landroid/view/View;)V

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lher/mod/SettingsActivity;->renderStageImmediate(Z)V

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->refreshRestartBar()V

    if-lez v1, :cond_5

    nop

    iget-object v2, v0, Lher/mod/SettingsActivity;->mainScroll:Landroid/widget/ScrollView;

    new-instance v3, Lher/mod/SettingsActivity$8;

    invoke-direct {v3, v0, v1}, Lher/mod/SettingsActivity$8;-><init>(Lher/mod/SettingsActivity;I)V

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    :cond_5
    return-void
.end method

.method private buildThemeSwatchPreviewCard()Landroid/widget/LinearLayout;
    .locals 17

    move-object/from16 v0, p0

    const-string v1, "\u041f\u0430\u043b\u0438\u0442\u0440\u044b HerStore \u0438 Pixel"

    const-string v2, "\u041f\u0435\u0440\u0432\u044b\u0435 4 \u043f\u043e\u0432\u0442\u043e\u0440\u044f\u044e\u0442 \u0431\u044b\u0441\u0442\u0440\u044b\u0439 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0430\u0442\u0435\u043b\u044c \u0441\u0430\u0439\u0442\u0430, \u043e\u0441\u0442\u0430\u043b\u044c\u043d\u044b\u0435 \u2014 \u0434\u043e\u043f. \u0442\u0435\u043c\u044b"

    invoke-direct {v0, v1, v2}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v10, "custom"

    const-string v11, "default"

    const-string v2, "violet"

    const-string v3, "ocean"

    const-string v4, "emerald"

    const-string v5, "mono"

    const-string v6, "lavender"

    const-string v7, "blossom"

    const-string v8, "amber"

    const-string v9, "pixel"

    filled-new-array/range {v2 .. v11}, [Ljava/lang/String;

    move-result-object v2

    const-string v11, "Monet"

    const-string v12, "MAX"

    const-string v3, "Violet"

    const-string v4, "Ocean"

    const-string v5, "Sage"

    const-string v6, "Mono"

    const-string v7, "Lavender"

    const-string v8, "Blossom"

    const-string v9, "Gold"

    const-string v10, "Lime"

    filled-new-array/range {v3 .. v12}, [Ljava/lang/String;

    move-result-object v3

    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->getCustomSeed(Landroid/content/Context;)I

    move-result v12

    const v13, -0xc18406

    const v4, -0x2f4301

    const v5, -0x702f01

    const v6, -0x632b5d

    const v7, -0x1b1b14

    const v8, -0x223002

    const v9, -0xd474b

    const v10, -0xb3a96

    const v11, -0x371795

    filled-new-array/range {v4 .. v13}, [I

    move-result-object v4

    const-string v5, "theme_mode"

    const-string v6, "violet"

    invoke-static {v0, v5, v6}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Landroid/widget/HorizontalScrollView;

    invoke-direct {v6, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v9, 0x40000000    # 2.0f

    invoke-direct {v0, v9}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v10

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-direct {v0, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v12

    invoke-direct {v0, v9}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    invoke-virtual {v8, v10, v12, v13, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    move v10, v7

    :goto_0
    const/16 v11, 0xa

    if-ge v10, v11, :cond_4

    aget-object v11, v2, v10

    invoke-virtual {v11, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x1

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v15, 0x41000000    # 8.0f

    invoke-direct {v0, v15}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v15}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v15}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v9

    move-object/from16 v16, v2

    invoke-direct {v0, v15}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    invoke-virtual {v13, v7, v14, v9, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    nop

    iget-object v2, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    if-eqz v12, :cond_0

    iget v2, v2, Lher/mod/HerTheme;->primaryContainer:I

    goto :goto_1

    :cond_0
    iget v2, v2, Lher/mod/HerTheme;->surfaceElevated:I

    :goto_1
    iget-object v7, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->primaryContainer:I

    if-eqz v12, :cond_1

    iget-object v9, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v9, v9, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_2

    :cond_1
    const/4 v9, 0x0

    :goto_2
    const/high16 v14, 0x41900000    # 18.0f

    invoke-direct {v0, v14}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v14

    int-to-float v14, v14

    invoke-static {v2, v7, v9, v14}, Lher/mod/HerShapes;->rippleSquircle(IIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    aget v7, v4, v10

    if-eqz v12, :cond_2

    iget-object v9, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v9, v9, Lher/mod/HerTheme;->textPrimary:I

    goto :goto_3

    :cond_2
    const v9, 0x33ffffff

    :goto_3
    const/high16 v14, 0x40000000    # 2.0f

    invoke-direct {v0, v14}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v15

    invoke-static {v7, v9, v15}, Lher/mod/HerShapes;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42080000    # 34.0f

    invoke-direct {v0, v9}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v9}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v9

    invoke-direct {v7, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v7, v3, v10

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41380000    # 11.5f

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v7, 0x1

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v7, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    if-eqz v12, :cond_3

    iget v7, v7, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_4

    :cond_3
    iget v7, v7, Lher/mod/HerTheme;->textSecondary:I

    :goto_4
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v7, "sans-serif-medium"

    invoke-static {v7, v12}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v7, 0x40a00000    # 5.0f

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    const/4 v9, 0x0

    invoke-virtual {v2, v9, v7, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42940000    # 74.0f

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    const/4 v12, -0x2

    invoke-direct {v2, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-static {v13}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v7, Lher/mod/SettingsActivity$41;

    invoke-direct {v7, v0, v11}, Lher/mod/SettingsActivity$41;-><init>(Lher/mod/SettingsActivity;Ljava/lang/String;)V

    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v8, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v10, v10, 0x1

    move v7, v9

    move v9, v14

    move-object/from16 v2, v16

    goto/16 :goto_0

    :cond_4
    invoke-virtual {v6, v8}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method private cardStroke()I
    .locals 1

    iget-object v0, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v0, v0, Lher/mod/HerTheme;->strokeSubtle:I

    return v0
.end method

.method private static closestIdx([II)I
    .locals 4

    nop

    nop

    const/4 v0, 0x0

    const v1, 0x7fffffff

    move v2, v1

    move v1, v0

    :goto_0
    array-length v3, p0

    if-ge v0, v3, :cond_1

    aget v3, p0, v0

    sub-int/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-ge v3, v2, :cond_0

    nop

    move v1, v0

    move v2, v3

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private dp(F)I
    .locals 0

    invoke-static {p0, p1}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private exportConfigJson()Ljava/lang/String;
    .locals 24

    move-object/from16 v1, p0

    const-string v0, "badge_show_v3"

    const-string v2, "badge_show_hermax"

    const-string v3, "self_vibe"

    const-string v4, "music_icon"

    const-string v5, "music_enabled"

    const-string v6, "show_streak_banner"

    const-string v7, "streaks_enabled"

    const-string v8, "frame_color"

    const-string v9, "nick_bold"

    const-string v10, "nick_style"

    const-string v11, "font_weight"

    const-string v12, "chat_filter_chips"

    const-string v13, "chat_liquid_input"

    const-string v14, "chat_liquid_header"

    const-string v15, "bubble_tails"

    move-object/from16 v16, v0

    const-string v0, "bubble_style"

    move-object/from16 v17, v2

    const-string v2, "padding_mode"

    move-object/from16 v18, v3

    const-string v3, "monet_seed"

    move-object/from16 v19, v4

    const-string v4, "custom_accent_color"

    move-object/from16 v20, v5

    const-string v5, "theme_mode"

    move-object/from16 v21, v6

    :try_start_0
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v22, v7

    const-string v7, "cfg_version"

    move-object/from16 v23, v8

    const/16 v8, 0x10e

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v7, "her_app_icon_key"

    invoke-static/range {p0 .. p0}, Lher/mod/HerAppIcons;->getCurrentKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "her_snow_enabled"

    invoke-static/range {p0 .. p0}, Lher/mod/HerSceneFX;->isSnowEnabled(Landroid/content/Context;)Z

    move-result v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v7, "her_glow_enabled"

    invoke-static/range {p0 .. p0}, Lher/mod/HerSceneFX;->isGlowEnabled(Landroid/content/Context;)Z

    move-result v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v7, "her_glow_color"

    invoke-static/range {p0 .. p0}, Lher/mod/HerSceneFX;->getGlowColor(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v7, "her_glow_height"

    invoke-static/range {p0 .. p0}, Lher/mod/HerSceneFX;->getGlowHeight(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v7, "her_cats_enabled"

    invoke-static/range {p0 .. p0}, Lher/mod/HerCatsOverlay;->isEnabled(Landroid/content/Context;)Z

    move-result v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v7, "her_cats_skin"

    invoke-static/range {p0 .. p0}, Lher/mod/HerCatsOverlay;->getSkin(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "her_wp_mode"

    invoke-static/range {p0 .. p0}, Lher/mod/HerWallpaper;->getMode(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v7, "her_login_custom"

    invoke-static/range {p0 .. p0}, Lher/mod/HerLoginCustom;->isEnabled(Landroid/content/Context;)Z

    move-result v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v7, "her_primary_badge"

    invoke-static/range {p0 .. p0}, Lher/mod/HerBadgePerks;->getPrimaryBadgeId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "violet"

    invoke-static {v1, v5, v7}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "theme_polarity"

    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->getPolarityMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "total_glass"

    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->isTotalGlass(Landroid/content/Context;)Z

    move-result v7

    invoke-virtual {v6, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const/4 v5, 0x0

    invoke-static {v1, v4, v5}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v6, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {v1, v3, v5}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "bar_style"

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getBarStyle(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "card_alpha"

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {v1, v2, v5}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "bubble_radius_dp"

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getBubbleRadiusDp(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {v1, v0, v5}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v6, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/4 v0, 0x1

    invoke-static {v1, v15, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v6, v15, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-static {v1, v14, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v6, v14, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-static {v1, v13, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v6, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-static {v1, v12, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v6, v12, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "font_preset"

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getFontPreset(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "font_scale"

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getFontScale(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/16 v2, 0x190

    invoke-static {v1, v11, v2}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v6, v11, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {v1, v10, v5}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v6, v10, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {v1, v9, v5}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v6, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "frame_style"

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getFrameStyle(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "frames_enabled"

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->isFramesEnabled(Landroid/content/Context;)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-object/from16 v2, v23

    invoke-static {v1, v2, v5}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-object/from16 v2, v22

    invoke-static {v1, v2, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-object/from16 v2, v21

    invoke-static {v1, v2, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-object/from16 v2, v20

    invoke-static {v1, v2, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-object/from16 v2, v19

    invoke-static {v1, v2, v5}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, ""

    move-object/from16 v3, v18

    invoke-static {v1, v3, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v2, v17

    invoke-static {v1, v2, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-object/from16 v2, v16

    invoke-static {v1, v2, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "tg_expand_avatar"

    const-string v3, "tg_expand_avatar"

    invoke-static {v1, v3, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "tg_avatar_start_expanded"

    const-string v3, "tg_avatar_start_expanded"

    invoke-static {v1, v3, v5}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "anti_delete"

    const-string v3, "anti_delete"

    invoke-static {v1, v3, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "ayu_ghost_bubbles"

    const-string v3, "ayu_ghost_bubbles"

    invoke-static {v1, v3, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "anti_edit"

    const-string v3, "anti_edit"

    invoke-static {v1, v3, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "ayu_save_media"

    const-string v3, "ayu_save_media"

    invoke-static {v1, v3, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "ayu_vault_quota_mb"

    const-string v3, "ayu_vault_quota_mb"

    const/16 v4, 0xfa

    invoke-static {v1, v3, v4}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "vault_use_biometric"

    const-string v3, "vault_use_biometric"

    invoke-static {v1, v3, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "hide_typing"

    const-string v3, "hide_typing"

    invoke-static {v1, v3, v5}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "nolisten"

    const-string v3, "nolisten"

    invoke-static {v1, v3, v5}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "orig_media"

    const-string v3, "orig_media"

    invoke-static {v1, v3, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "hide_phone"

    const-string v3, "hide_phone"

    invoke-static {v1, v3, v5}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "hide_calls_tab"

    const-string v3, "hide_calls_tab"

    invoke-static {v1, v3, v5}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "hide_contacts_tab"

    const-string v3, "hide_contacts_tab"

    invoke-static {v1, v3, v5}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "confirm_call"

    const-string v3, "confirm_call"

    invoke-static {v1, v3, v5}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "hide_calls"

    const-string v3, "hide_calls"

    invoke-static {v1, v3, v5}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "bypass_vpn"

    const-string v3, "bypass_vpn"

    invoke-static {v1, v3, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "auto_update"

    const-string v3, "auto_update"

    invoke-static {v1, v3, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v6, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    const-string v0, "{}"

    return-object v0
.end method

.method private hairlinePx()I
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private importConfigJson(Ljava/lang/String;)V
    .locals 23

    move-object/from16 v1, p0

    const-string v0, "frame_style"

    const-string v2, "nick_bold"

    const-string v3, "nick_style"

    const-string v4, "font_weight"

    const-string v5, "font_scale"

    const-string v6, "font_preset"

    const-string v7, "chat_filter_chips"

    const-string v8, "chat_liquid_input"

    const-string v9, "chat_liquid_header"

    const-string v10, "bubble_tails"

    const-string v11, "bubble_style"

    const-string v12, "bubble_radius_dp"

    const-string v13, "padding_mode"

    const-string v14, "card_alpha"

    const-string v15, "bar_style"

    move-object/from16 v16, v0

    const-string v0, "monet_seed"

    move-object/from16 v17, v2

    const-string v2, "custom_accent_color"

    move-object/from16 v18, v3

    const-string v3, "total_glass"

    move-object/from16 v19, v4

    const-string v4, "theme_polarity"

    move-object/from16 v20, v5

    const-string v5, "theme_mode"

    move-object/from16 v21, v6

    :try_start_0
    new-instance v6, Lorg/json/JSONObject;

    move-object/from16 v22, v7

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    const-string v7, "violet"

    invoke-virtual {v6, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v5, v7}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v5, "auto"

    invoke-virtual {v6, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v4, v5}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x0

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-static {v1, v3, v5}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_2
    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x0

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v1, v2, v4}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_3
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x0

    invoke-virtual {v6, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_4
    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x2

    invoke-virtual {v6, v15, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v1, v15, v0}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_5
    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/16 v0, 0xff

    invoke-virtual {v6, v14, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v1, v14, v0}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_6
    invoke-virtual {v6, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v2, 0x0

    invoke-virtual {v6, v13, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v1, v13, v0}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_7
    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0x14

    invoke-virtual {v6, v12, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v1, v12, v0}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_8
    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const/4 v2, 0x0

    invoke-virtual {v6, v11, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v1, v11, v0}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_9
    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_a

    invoke-virtual {v6, v10, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v1, v10, v0}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_a
    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {v6, v9, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v1, v9, v0}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_b
    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v6, v8, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v1, v8, v0}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_c
    move-object/from16 v0, v22

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-virtual {v6, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_d
    move-object/from16 v0, v21

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e

    const/4 v3, 0x0

    invoke-virtual {v6, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v1, v0, v4}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_e
    move-object/from16 v0, v20

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_f

    const/16 v3, 0x64

    invoke-virtual {v6, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_f
    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_10

    const/16 v3, 0x190

    invoke-virtual {v6, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_10
    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_11

    const/4 v3, 0x0

    invoke-virtual {v6, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v1, v0, v4}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_11
    move-object/from16 v0, v17

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/4 v3, 0x0

    invoke-virtual {v6, v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-static {v1, v0, v4}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_12
    move-object/from16 v0, v16

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-virtual {v6, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_13
    const-string v0, "frames_enabled"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "frames_enabled"

    const-string v3, "frames_enabled"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_14
    const-string v0, "frame_color"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "frame_color"

    const-string v3, "frame_color"

    const/4 v4, 0x0

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_15
    const-string v0, "streaks_enabled"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "streaks_enabled"

    const-string v3, "streaks_enabled"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_16
    const-string v0, "show_streak_banner"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    const-string v0, "show_streak_banner"

    invoke-virtual {v6, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-string v3, "show_streak_banner"

    invoke-static {v1, v3, v0}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    const-string v3, "streak_banner_dismissed_v2"

    if-nez v0, :cond_17

    move v0, v2

    goto :goto_0

    :cond_17
    const/4 v0, 0x0

    :goto_0
    invoke-static {v1, v3, v0}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_18
    const-string v0, "music_enabled"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    const-string v0, "music_enabled"

    const-string v3, "music_enabled"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_19
    const-string v0, "music_icon"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const-string v0, "music_icon"

    const-string v3, "music_icon"

    const/4 v4, 0x0

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_1a
    const-string v0, "self_vibe"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v0, "self_vibe"

    const-string v3, "self_vibe"

    const-string v4, ""

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1b
    const-string v0, "badge_show_hermax"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const-string v0, "badge_show_hermax"

    const-string v3, "badge_show_hermax"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_1c
    const-string v0, "badge_show_v3"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    const-string v0, "badge_show_v3"

    const-string v3, "badge_show_v3"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_1d
    const-string v0, "tg_expand_avatar"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string v0, "tg_expand_avatar"

    const-string v3, "tg_expand_avatar"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_1e
    const-string v0, "tg_avatar_start_expanded"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const-string v0, "tg_avatar_start_expanded"

    const-string v3, "tg_avatar_start_expanded"

    const/4 v4, 0x0

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_1f
    const-string v0, "anti_delete"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    const-string v0, "anti_delete"

    const-string v3, "anti_delete"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_20
    const-string v0, "ayu_ghost_bubbles"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string v0, "ayu_ghost_bubbles"

    const-string v3, "ayu_ghost_bubbles"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_21
    const-string v0, "anti_edit"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22

    const-string v0, "anti_edit"

    const-string v3, "anti_edit"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_22
    const-string v0, "ayu_save_media"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_23

    const-string v0, "ayu_save_media"

    const-string v3, "ayu_save_media"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_23
    const-string v0, "ayu_vault_quota_mb"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24

    const-string v0, "ayu_vault_quota_mb"

    const-string v3, "ayu_vault_quota_mb"

    const/16 v4, 0xfa

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_24
    const-string v0, "vault_use_biometric"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    const-string v0, "vault_use_biometric"

    const-string v3, "vault_use_biometric"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_25
    const-string v0, "hide_typing"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    const-string v0, "hide_typing"

    const-string v3, "hide_typing"

    const/4 v4, 0x0

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_26
    const-string v0, "nolisten"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    const-string v0, "nolisten"

    const-string v3, "nolisten"

    const/4 v4, 0x0

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_27
    const-string v0, "orig_media"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    const-string v0, "orig_media"

    const-string v3, "orig_media"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_28
    const-string v0, "hide_phone"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    const-string v0, "hide_phone"

    const-string v3, "hide_phone"

    const/4 v4, 0x0

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_29
    const-string v0, "hide_calls_tab"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    const-string v0, "hide_calls_tab"

    const-string v3, "hide_calls_tab"

    const/4 v4, 0x0

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_2a
    const-string v0, "hide_contacts_tab"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    const-string v0, "hide_contacts_tab"

    const-string v3, "hide_contacts_tab"

    const/4 v4, 0x0

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_2b
    const-string v0, "confirm_call"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const-string v0, "confirm_call"

    const-string v3, "confirm_call"

    const/4 v4, 0x0

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_2c
    const-string v0, "hide_calls"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2d

    const-string v0, "hide_calls"

    const-string v3, "hide_calls"

    const/4 v4, 0x0

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_2d
    const-string v0, "bypass_vpn"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2e

    const-string v0, "bypass_vpn"

    const-string v3, "bypass_vpn"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_2e
    const-string v0, "auto_update"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2f

    const-string v0, "auto_update"

    const-string v3, "auto_update"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_2f
    const-string v0, "her_snow_enabled"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_30

    const-string v0, "her_snow_enabled"

    const-string v3, "her_snow_enabled"

    const/4 v4, 0x0

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_30
    const-string v0, "her_glow_enabled"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_31

    const-string v0, "her_glow_enabled"

    const-string v3, "her_glow_enabled"

    const/4 v4, 0x0

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_31
    const-string v0, "her_glow_color"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_32

    const-string v0, "her_glow_color"

    const-string v3, "her_glow_color"

    sget-object v4, Lher/mod/HerSceneFX;->GLOW_PRESET_COLORS:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_32
    const-string v0, "her_glow_height"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_33

    const-string v0, "her_glow_height"

    const-string v3, "her_glow_height"

    const/16 v4, 0x32

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_33
    const-string v0, "her_cats_enabled"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_34

    const-string v0, "her_cats_enabled"

    const-string v3, "her_cats_enabled"

    const/4 v4, 0x0

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_34
    const-string v0, "her_cats_skin"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    const-string v0, "her_cats_skin"

    const-string v3, "her_cats_skin"

    const-string v4, "classic"

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_35
    const-string v0, "her_wp_mode"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_36

    const-string v0, "her_wp_mode"

    const-string v3, "her_wp_mode"

    const/4 v4, 0x0

    invoke-virtual {v6, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v1, v0, v3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_36
    const-string v0, "her_login_custom"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_37

    const-string v0, "her_login_custom"

    const-string v3, "her_login_custom"

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v1, v0, v2}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_37
    const-string v0, "her_primary_badge"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_38

    const-string v0, "her_primary_badge"

    const-string v2, ""

    invoke-virtual {v6, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lher/mod/HerBadgePerks;->setPrimaryBadgeId(Landroid/content/Context;Ljava/lang/String;)V

    :cond_38
    const-string v0, "her_app_icon_key"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_39

    const-string v0, "her_app_icon_key"

    const-string v2, "default"

    invoke-virtual {v6, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lher/mod/HerAppIcons;->applyIcon(Landroid/content/Context;Ljava/lang/String;)Z

    :cond_39
    const-string v0, "her_avatar_shape"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3a

    const-string v0, "her_avatar_shape"

    const-string v2, "her_avatar_shape"

    const/4 v3, 0x0

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v0, v2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_3a
    const-string v0, "her_loader_style"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3b

    const-string v0, "her_loader_style"

    const-string v2, "her_loader_style"

    const/4 v3, 0x0

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v0, v2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_3b
    invoke-static {}, Lher/mod/HerAvatarShape;->invalidateCache()V

    invoke-static {}, Lher/mod/HerSceneFX;->refreshAll()V

    invoke-static {}, Lher/mod/HerCatsOverlay;->refreshAll()V

    invoke-static {}, Lher/mod/HerWallpaper;->refreshActiveViews()V

    invoke-static {}, Lher/mod/ModFonts;->invalidateCache()V

    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    invoke-static {}, Lher/mod/ModTheme;->invalidateThemeCache()V

    invoke-static/range {p0 .. p0}, Lher/mod/ModTheme;->notifyAppThemeRefresh(Landroid/content/Context;)V

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->markNeedsRestart()V

    invoke-virtual {v6}, Lorg/json/JSONObject;->length()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u044b ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u043a\u043b\u044e\u0447\u0435\u0439)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->restyleKeepingScroll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    const-string v0, "\u041d\u0435\u043a\u043e\u0440\u0440\u0435\u043a\u0442\u043d\u044b\u0439 JSON \u043a\u043e\u043d\u0444\u0438\u0433\u0443\u0440\u0430\u0446\u0438\u0438"

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_1
    return-void
.end method

.method private launchFontPicker()V
    .locals 2

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 .ttf \u0438\u043b\u0438 .otf"

    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    const/16 v1, 0x1005

    invoke-virtual {p0, v0, v1}, Lher/mod/SettingsActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u043f\u0440\u043e\u0432\u043e\u0434\u043d\u0438\u043a"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private launchWallpaperPicker()V
    .locals 4

    const-string v0, "image/*"

    const/16 v1, 0x1007

    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.category.OPENABLE"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v2, v1}, Lher/mod/SettingsActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    :try_start_1
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.GET_CONTENT"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043e\u0431\u043e\u0438 \u0434\u043b\u044f \u0447\u0430\u0442\u043e\u0432"

    invoke-static {v2, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lher/mod/SettingsActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0433\u0430\u043b\u0435\u0440\u0435\u044e"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private makeCircleIconBtn(IIILandroid/view/View$OnClickListener;)Landroid/widget/FrameLayout;
    .locals 3

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->primaryContainer:I

    invoke-static {p3, v1}, Lher/mod/HerShapes;->rippleOval(II)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p3, Landroid/widget/ImageView;

    invoke-direct {p3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v1, Lher/mod/HerShapes$GlyphDrawable;

    invoke-direct {v1, p1, p2}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 p2, 0x41900000    # 18.0f

    invoke-direct {p0, p2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p2

    const/16 v2, 0x11

    invoke-direct {p1, v1, p2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, p3, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v0}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance p1, Lher/mod/SettingsActivity$111;

    invoke-direct {p1, p0, p4}, Lher/mod/SettingsActivity$111;-><init>(Lher/mod/SettingsActivity;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42100000    # 36.0f

    invoke-direct {p0, p2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p3

    invoke-direct {p0, p2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p2

    invoke-direct {p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 9

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    invoke-direct {p0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    const/high16 v8, 0x41000000    # 8.0f

    invoke-direct {p0, v8}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v8

    invoke-virtual {v2, v5, v7, v4, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p1, p1, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p1, "sans-serif-medium"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p2, p2, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const p2, 0x41433333    # 12.2f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-direct {p0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p2

    const/4 v1, 0x0

    invoke-virtual {p1, v1, p2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0, v0}, Lher/mod/SettingsActivity;->attachAutoIslandGrouping(Landroid/widget/LinearLayout;)V

    return-object v0
.end method

.method private makeHeroPill(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 4

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const-string v1, "sans-serif-medium"

    invoke-static {v1, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p1, 0x41700000    # 15.0f

    if-eqz p2, :cond_0

    iget-object p2, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p2, p2, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p2, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p2, p2, Lher/mod/HerTheme;->primaryAccent:I

    iget-object v1, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->primaryContainer:I

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    const/4 v2, 0x0

    invoke-static {p2, v1, v2, v2, p1}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p2, p2, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p2, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p2, p2, Lher/mod/HerTheme;->surfaceCard:I

    const v1, 0xffffff

    and-int/2addr p2, v1

    const/high16 v1, -0x22000000

    or-int/2addr p2, v1

    iget-object v1, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->primaryContainer:I

    iget-object v2, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct {p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v3

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-static {p2, v1, v2, v3, p1}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    const/high16 p1, 0x41400000    # 12.0f

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p2

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p1

    invoke-direct {p0, v1}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, p2, v2, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-static {v0}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance p1, Lher/mod/SettingsActivity$21;

    invoke-direct {p1, p0, p3}, Lher/mod/SettingsActivity$21;-><init>(Lher/mod/SettingsActivity;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private makeHubGroupContainer()Landroid/widget/LinearLayout;
    .locals 4

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0, v0}, Lher/mod/SettingsActivity;->attachAutoIslandGrouping(Landroid/widget/LinearLayout;)V

    return-object v0
.end method

.method private makeStatTile(ILjava/lang/String;Ljava/lang/String;Z)Landroid/widget/LinearLayout;
    .locals 8

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41100000    # 9.0f

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v3, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->surfaceCard:I

    const v4, 0xffffff

    and-int/2addr v3, v4

    const/high16 v4, -0x48000000

    or-int/2addr v3, v4

    iget-object v4, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct {p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v5

    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {p0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    int-to-float v7, v7

    invoke-static {v3, v4, v5, v7}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget-object v4, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->surfaceElevated:I

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v4, v1, v1, v2}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v4, Lher/mod/HerShapes$GlyphDrawable;

    iget-object v5, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->primaryAccent:I

    invoke-direct {v4, p1, v5}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    const/16 v6, 0x11

    invoke-direct {p1, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v3, v2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x41d00000    # 26.0f

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    invoke-direct {p1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x40e00000    # 7.0f

    invoke-direct {p0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p2, p2, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41180000    # 9.5f

    invoke-virtual {v7, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p3, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p3, p3, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p3, 0x41480000    # 12.5f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object p3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-eqz p4, :cond_0

    invoke-direct {p0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private markNeedsRestart()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lher/mod/SettingsActivity;->needsRestart:Z

    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    invoke-direct {p0}, Lher/mod/SettingsActivity;->refreshRestartBar()V

    return-void
.end method

.method private matchesQuery(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private navigateBackToHub()V
    .locals 3

    iget-object v0, p0, Lher/mod/SettingsActivity;->rootShell:Landroid/widget/FrameLayout;

    invoke-static {v0}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lher/mod/SettingsActivity;->currentSection:Ljava/lang/String;

    iget-object v0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    new-instance v1, Lher/mod/SettingsActivity$10;

    invoke-direct {v1, p0}, Lher/mod/SettingsActivity$10;-><init>(Lher/mod/SettingsActivity;)V

    const/high16 v2, -0x40800000    # -1.0f

    invoke-static {v0, v2, v1}, Lher/mod/HerMotion;->navigate(Landroid/view/View;FLjava/lang/Runnable;)V

    return-void
.end method

.method private navigateToSection(Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    invoke-direct {p0}, Lher/mod/SettingsActivity;->navigateBackToHub()V

    return-void

    :cond_0
    iget-object v0, p0, Lher/mod/SettingsActivity;->rootShell:Landroid/widget/FrameLayout;

    invoke-static {v0}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object v0, p0, Lher/mod/SettingsActivity;->searchQuery:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ""

    iput-object v0, p0, Lher/mod/SettingsActivity;->searchQuery:Ljava/lang/String;

    iget-object v1, p0, Lher/mod/SettingsActivity;->searchInput:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    iput-object p1, p0, Lher/mod/SettingsActivity;->currentSection:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lher/mod/SettingsActivity;->savedScrollY:I

    iget-object p1, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    new-instance v0, Lher/mod/SettingsActivity$9;

    invoke-direct {v0, p0}, Lher/mod/SettingsActivity$9;-><init>(Lher/mod/SettingsActivity;)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v1, v0}, Lher/mod/HerMotion;->navigate(Landroid/view/View;FLjava/lang/Runnable;)V

    return-void
.end method

.method private openTutorialSheet(I)V
    .locals 12

    const-string v0, "1 / 5 \u00b7 Pixel & Material You"

    const-string v1, "\u0412\u044b\u0431\u0438\u0440\u0430\u0439\u0442\u0435 \u0447\u0438\u0441\u0442\u044b\u0435 \u043f\u0430\u043b\u0438\u0442\u0440\u044b Pixel Lime, Blossom, Ocean \u0438\u043b\u0438 \u043b\u044e\u0431\u043e\u0439 \u0446\u0432\u0435\u0442 \u043f\u043e HEX \u0432 \u0440\u0430\u0437\u0434\u0435\u043b\u0435 \u00ab\u0422\u0435\u043c\u044b \u0438 \u043f\u0430\u043b\u0438\u0442\u0440\u0430\u00bb, \u043d\u0435 \u043b\u043e\u043c\u0430\u044f \u043a\u043e\u043d\u0442\u0440\u0430\u0441\u0442 \u0432 \u0447\u0430\u0442\u0430\u0445."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "2 / 5 \u00b7 34 \u0437\u043d\u0430\u0447\u043a\u0430 \u0438 \u043a\u043e\u0434\u044b"

    const-string v2, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u0443\u0439\u0442\u0435 \u043a\u043e\u0434\u044b \u043e\u0442 @HerDlz \u0438\u043b\u0438 \u0441\u0441\u044b\u043b\u043a\u0438 \u0432\u0438\u0434\u0430 hermax://redeem?code=... \u043f\u0440\u044f\u043c\u043e \u0432 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0438 \u2014 \u0437\u043d\u0430\u0447\u043a\u0438 \u0440\u0430\u0431\u043e\u0442\u0430\u044e\u0442 \u0443 \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u0435\u0439, \u0433\u0440\u0443\u043f\u043f \u0438 \u043a\u0430\u043d\u0430\u043b\u043e\u0432."

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "3 / 5 \u00b7 \u041c\u0443\u0437\u044b\u043a\u0430 \u0438 \u0440\u0430\u043c\u043a\u0438"

    const-string v3, "\u041d\u0430\u0445\u043e\u0434\u0438\u0442\u0435 \u0442\u0440\u0435\u043a\u0438 \u0441 30-\u0441\u0435\u043a\u0443\u043d\u0434\u043d\u044b\u043c \u043f\u0440\u0435\u0432\u044c\u044e \u0438\u043b\u0438 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0439\u0442\u0435 MP3/M4A \u0438 \u0432\u044b\u0431\u0438\u0440\u0430\u0439\u0442\u0435 \u0444\u043e\u0440\u043c\u0443 \u0440\u0430\u043c\u043a\u0438: \u0412\u043e\u043b\u043d\u0430, \u0421\u043a\u0432\u0438\u0440\u043a\u043b, \u0421\u043e\u0442\u044b \u0438\u043b\u0438 \u041d\u0435\u043e\u043d."

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "4 / 5 \u00b7 \u041e\u0433\u043e\u043d\u044c\u043a\u0438 1-\u043d\u0430-1 \u0438 AyuGram"

    const-string v4, "\u041e\u0442\u0441\u043b\u0435\u0436\u0438\u0432\u0430\u0439\u0442\u0435 \u0432\u0437\u0430\u0438\u043c\u043d\u044b\u0435 \u0441\u0435\u0440\u0438\u0438 \u0441 3-\u0433\u043e \u0434\u043d\u044f \u0432 \u043b\u0438\u0447\u043d\u044b\u0445 \u0447\u0430\u0442\u0430\u0445 \u0438 \u0445\u0440\u0430\u043d\u0438\u0442\u0435 \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0435/\u043e\u0442\u0440\u0435\u0434\u0430\u043a\u0442\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u044b\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f \u0432 \u0430\u0440\u0445\u0438\u0432\u0435."

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "5 / 5 \u00b7 \u0417\u0432\u043e\u043d\u043a\u0438, \u0441\u0435\u0442\u044c \u0438 \u0434\u043e\u043a"

    const-string v5, "\u0421\u0442\u0435\u043a\u043b\u044f\u043d\u043d\u044b\u0439 \u0434\u043e\u043a, \u0437\u0430\u0449\u0438\u0442\u0430 \u043e\u0442 \u0441\u043b\u0443\u0447\u0430\u0439\u043d\u043e\u0433\u043e \u0432\u044b\u0437\u043e\u0432\u0430 \u0438 \u0447\u0438\u0441\u0442\u0430\u044f \u043e\u043f\u0442\u0438\u043c\u0438\u0437\u0430\u0446\u0438\u044f \u0437\u0432\u043e\u043d\u043a\u043e\u0432 \u0447\u0435\u0440\u0435\u0437 \u0441\u0435\u0442\u044c \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u044b \u0432 \u0440\u0430\u0437\u0434\u0435\u043b\u0435 \u00ab\u041f\u0430\u043d\u0435\u043b\u044c, \u0437\u0432\u043e\u043d\u043a\u0438 \u0438 \u0441\u0438\u0441\u0442\u0435\u043c\u0430\u00bb."

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v2, 0x0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v3, v0, p1

    const/4 v4, 0x1

    aget-object v3, v3, v4

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v3, 0x0

    const v4, 0x3fa8f5c3    # 1.32f

    invoke-virtual {v7, v3, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    if-ge p1, v1, :cond_0

    const-string v1, "\u0414\u0430\u043b\u0435\u0435"

    goto :goto_0

    :cond_0
    const-string v1, "\u0413\u043e\u0442\u043e\u0432\u043e"

    :goto_0
    move-object v8, v1

    if-lez p1, :cond_1

    const-string v1, "\u041d\u0430\u0437\u0430\u0434"

    goto :goto_1

    :cond_1
    const-string v1, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    :goto_1
    move-object v10, v1

    iget-object v4, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    aget-object v1, v0, p1

    aget-object v5, v1, v2

    new-instance v9, Lher/mod/SettingsActivity$100;

    invoke-direct {v9, p0, p1, v0}, Lher/mod/SettingsActivity$100;-><init>(Lher/mod/SettingsActivity;I[[Ljava/lang/String;)V

    new-instance v11, Lher/mod/SettingsActivity$101;

    invoke-direct {v11, p0, p1}, Lher/mod/SettingsActivity$101;-><init>(Lher/mod/SettingsActivity;I)V

    const-string v6, "\u041a\u043e\u0440\u043e\u0442\u043a\u0438\u0439 \u0433\u0438\u0434 \u043f\u043e HerMax v2.7"

    move-object v3, p0

    invoke-static/range {v3 .. v11}, Lher/mod/HerSheet;->showBottomSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/app/Dialog;

    return-void
.end method

.method private refreshRestartBar()V
    .locals 3

    iget-object v0, p0, Lher/mod/SettingsActivity;->restartBar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lher/mod/SettingsActivity;->needsRestart:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2

    invoke-static {}, Lher/mod/ModPrefs;->getConfigVersion()I

    move-result v0

    iget v2, p0, Lher/mod/SettingsActivity;->initialConfigVer:I

    if-eq v0, v2, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iget-object v2, p0, Lher/mod/SettingsActivity;->restartBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private renderAyuSection(Ljava/lang/String;)V
    .locals 12

    const-string v0, "ayugram \u0430\u043d\u0442\u0438 \u0443\u0434\u0430\u043b\u0435\u043d\u0438\u0435 \u043f\u0440\u0430\u0432\u043a\u0438 \u0430\u0440\u0445\u0438\u0432 \u0433\u0441 \u0433\u043e\u043b\u043e\u0441\u043e\u0432\u044b\u0435 \u043d\u0435\u0447\u0438\u0442\u0430\u043b\u043a\u0430 \u043e\u0444\u0444\u043b\u0430\u0439\u043d \u0444\u043e\u0442\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u043d\u0430\u0431\u043e\u0440 \u0441\u0435\u0439\u0444 \u0441\u043a\u0440\u044b\u0442\u044b\u0435 \u0431\u0438\u043e\u043c\u0435\u0442\u0440\u0438\u044f \u043f\u0438\u043d \u043f\u0440\u0438\u0437\u0440\u0430\u043a"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->matchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-static {p0}, Lher/mod/HerAyuPro;->measureVaultBytes(Landroid/content/Context;)J

    move-result-wide v0

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-float v2, v0

    const/high16 v3, 0x49800000    # 1048576.0f

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%.1f \u041c\u0411"

    invoke-static {p1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "\u0410\u043d\u0442\u0438-\u0443\u0434\u0430\u043b\u0435\u043d\u0438\u0435 Pro \u0438 \u0421\u0435\u0439\u0444 \u043c\u0435\u0434\u0438\u0430"

    const-string v3, "\u041f\u043e\u043b\u0443\u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u044b\u0435 \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0435 \u043f\u0440\u044f\u043c\u043e \u0432 \u0447\u0430\u0442\u0435, \u0442\u0430\u0439\u043c\u043b\u0430\u0439\u043d \u043f\u0440\u0430\u0432\u043e\u043a \u0438 \u043a\u044d\u0448 \u0444\u0430\u0439\u043b\u043e\u0432"

    invoke-direct {p0, v2, v3}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u0436\u0443\u0440\u043d\u0430\u043b \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0445, \u043f\u0440\u0430\u0432\u043e\u043a, \u0413\u0421 \u0438 \u043a\u0440\u0443\u0436\u043a\u043e\u0432 \u00b7 \u0417\u0430\u043d\u044f\u0442\u043e: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lher/mod/SettingsActivity$78;

    invoke-direct {v9, p0}, Lher/mod/SettingsActivity$78;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v6, 0xd

    const-string v7, "\u0410\u0440\u0445\u0438\u0432 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0439 \u0438 \u0421\u0435\u0439\u0444 \u043c\u0435\u0434\u0438\u0430"

    move-object v4, p0

    move-object v5, v2

    invoke-direct/range {v4 .. v9}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    nop

    const-string v3, "anti_delete"

    const/4 v11, 0x1

    invoke-static {p0, v3, v11}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v9

    const-string v6, "\u0410\u043d\u0442\u0438-\u0423\u0434\u0430\u043b\u0435\u043d\u0438\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0439"

    const-string v7, "\u041e\u0441\u0442\u0430\u0432\u043b\u044f\u0435\u0442 \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0435 \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a\u043e\u043c \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f \u0432 \u0431\u0430\u0437\u0435 \u0447\u0430\u0442\u0430"

    const-string v8, "anti_delete"

    const/4 v10, 0x0

    invoke-direct/range {v4 .. v10}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    nop

    const-string v3, "ayu_ghost_bubbles"

    invoke-static {p0, v3, v11}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v9

    const-string v6, "\u041f\u043e\u043b\u0443\u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u044b\u0435 \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0435 \u043f\u0440\u044f\u043c\u043e \u0432 \u0447\u0430\u0442\u0435"

    const-string v7, "\u041e\u0442\u043e\u0431\u0440\u0430\u0436\u0430\u0435\u0442 \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0435 \u043f\u0443\u0437\u044b\u0440\u0438 \u0441 \u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c\u044e 54% \u0438 \u043f\u043b\u0430\u0448\u043a\u043e\u0439 \u00ab\u0443\u0434\u0430\u043b\u0435\u043d\u043e\u00bb"

    const-string v8, "ayu_ghost_bubbles"

    invoke-direct/range {v4 .. v10}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    nop

    const-string v3, "anti_edit"

    invoke-static {p0, v3, v11}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v9

    const-string v6, "\u0410\u043d\u0442\u0438-\u0420\u0435\u0434\u0430\u043a\u0442\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u0435 (\u043f\u043e\u043b\u043d\u0430\u044f \u0438\u0441\u0442\u043e\u0440\u0438\u044f)"

    const-string v7, "\u0417\u0430\u043f\u0438\u0441\u044b\u0432\u0430\u0435\u0442 \u0432\u0441\u0435 \u043f\u0440\u043e\u0448\u043b\u044b\u0435 \u0440\u0435\u0434\u0430\u043a\u0446\u0438\u0438 \u0442\u0435\u043a\u0441\u0442\u0430 \u0441 \u0442\u043e\u0447\u043d\u044b\u043c \u0432\u0440\u0435\u043c\u0435\u043d\u0435\u043c"

    const-string v8, "anti_edit"

    invoke-direct/range {v4 .. v10}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    nop

    const-string v3, "ayu_save_media"

    invoke-static {p0, v3, v11}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v9

    const-string v6, "\u0421\u043e\u0445\u0440\u0430\u043d\u044f\u0442\u044c \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0435 \u0444\u043e\u0442\u043e, \u0413\u0421 \u0438 \u043a\u0440\u0443\u0436\u043a\u0438"

    const-string v7, "\u0410\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438 \u043a\u043e\u043f\u0438\u0440\u0443\u0435\u0442 \u0432\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0432 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u044b\u0439 \u0441\u0435\u0439\u0444 \u043f\u0435\u0440\u0435\u0434 \u0443\u0434\u0430\u043b\u0435\u043d\u0438\u0435\u043c"

    const-string v8, "ayu_save_media"

    invoke-direct/range {v4 .. v10}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    const-string v3, "\u041b\u0438\u043c\u0438\u0442 \u0445\u0440\u0430\u043d\u0438\u043b\u0438\u0449\u0430 \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0445 \u043c\u0435\u0434\u0438\u0430"

    invoke-direct {p0, v2, v3}, Lher/mod/SettingsActivity;->addSubLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    const/16 v3, 0x64

    const/16 v4, 0x1f4

    const/16 v5, 0xfa

    const/4 v10, 0x0

    filled-new-array {v3, v5, v4, v10}, [I

    move-result-object v3

    const-string v4, "500 \u041c\u0411"

    const-string v6, "\u0411\u0435\u0437 \u043b\u0438\u043c\u0438\u0442\u0430"

    const-string v7, "100 \u041c\u0411"

    const-string v8, "250 \u041c\u0411"

    filled-new-array {v7, v8, v4, v6}, [Ljava/lang/String;

    move-result-object v7

    const-string v4, "ayu_vault_quota_mb"

    invoke-static {p0, v4, v5}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    nop

    move v5, v10

    move v8, v11

    :goto_0
    const/4 v6, 0x4

    if-ge v5, v6, :cond_1

    aget v6, v3, v5

    if-ne v6, v4, :cond_0

    move v8, v5

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    new-instance v9, Lher/mod/SettingsActivity$79;

    invoke-direct {v9, p0, v3}, Lher/mod/SettingsActivity$79;-><init>(Lher/mod/SettingsActivity;[I)V

    move-object v4, p0

    move-object v5, v2

    move-object v6, v7

    invoke-direct/range {v4 .. v9}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0423\u0434\u0430\u043b\u044f\u0435\u0442 \u0432\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0441\u0442\u0430\u0440\u0448\u0435 14 \u0434\u043d\u0435\u0439, \u043e\u0441\u0442\u0430\u0432\u043b\u044f\u044f \u0441\u0432\u0435\u0436\u0438\u0435 \u00b7 \u0417\u0430\u043d\u044f\u0442\u043e: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lher/mod/SettingsActivity$80;

    invoke-direct {v9, p0}, Lher/mod/SettingsActivity$80;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v6, 0xd

    const-string v7, "\u041e\u0447\u0438\u0441\u0442\u0438\u0442\u044c \u0441\u0442\u0430\u0440\u044b\u0435 \u043c\u0435\u0434\u0438\u0430 (>14 \u0434\u043d.)"

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    nop

    const-wide/16 v3, 0x0

    cmp-long v0, v0, v3

    if-lez v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041e\u0441\u0432\u043e\u0431\u043e\u0434\u0438\u0442\u044c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d\u043d\u044b\u0445 \u0444\u043e\u0442\u043e, \u0413\u0421 \u0438 \u043a\u0440\u0443\u0436\u043a\u043e\u0432"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    const-string p1, "\u0425\u0440\u0430\u043d\u0438\u043b\u0438\u0449\u0435 \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0445 \u043c\u0435\u0434\u0438\u0430 \u043f\u0443\u0441\u0442\u043e"

    :goto_1
    move-object v8, p1

    new-instance v9, Lher/mod/SettingsActivity$81;

    invoke-direct {v9, p0}, Lher/mod/SettingsActivity$81;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v6, 0x1e

    const-string v7, "\u041e\u0447\u0438\u0441\u0442\u0438\u0442\u044c \u0432\u0435\u0441\u044c \u0421\u0435\u0439\u0444 \u043c\u0435\u0434\u0438\u0430"

    move-object v4, p0

    move-object v5, v2

    invoke-direct/range {v4 .. v9}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p1, "\u0421\u0435\u0439\u0444 \u0441\u043a\u0440\u044b\u0442\u044b\u0445 \u0447\u0430\u0442\u043e\u0432"

    const-string v0, "\u0412\u0445\u043e\u0434 \u0438\u0437 \u0447\u0430\u0442\u043e\u0432: \u0434\u043e\u043b\u0433\u043e\u0435 \u043d\u0430\u0436\u0430\u0442\u0438\u0435 \u043d\u0430 \u0447\u0438\u043f \u0444\u0438\u043b\u044c\u0442\u0440\u0430 \u00ab\u0412\u0441\u0435\u00bb"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-static {p0}, Lher/mod/HerPrivacy;->getHiddenCount(Landroid/content/Context;)I

    move-result v0

    nop

    if-lez v0, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0421\u043a\u0440\u044b\u0442\u043e \u0434\u0438\u0430\u043b\u043e\u0433\u043e\u0432: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_3
    const-string v0, "\u0421\u043f\u0440\u044f\u0442\u0430\u0442\u044c \u043b\u0438\u0447\u043d\u044b\u0435 \u0434\u0438\u0430\u043b\u043e\u0433\u0438 \u043f\u043e\u0434 \u043e\u0442\u043f\u0435\u0447\u0430\u0442\u043e\u043a \u043f\u0430\u043b\u044c\u0446\u0430 \u0438 PIN"

    :goto_2
    move-object v5, v0

    new-instance v6, Lher/mod/SettingsActivity$82;

    invoke-direct {v6, p0}, Lher/mod/SettingsActivity$82;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v3, 0x27

    const-string v4, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u0421\u0435\u0439\u0444 \u0441\u043a\u0440\u044b\u0442\u044b\u0445 \u0447\u0430\u0442\u043e\u0432"

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    nop

    const-string v0, "vault_use_biometric"

    invoke-static {p0, v0, v11}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v6

    const-string v3, "\u0420\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u043a\u0430 \u043f\u043e \u0431\u0438\u043e\u043c\u0435\u0442\u0440\u0438\u0438"

    const-string v4, "\u0418\u0441\u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u044c \u043e\u0442\u043f\u0435\u0447\u0430\u0442\u043e\u043a \u043f\u0430\u043b\u044c\u0446\u0430 \u0438\u043b\u0438 \u043b\u0438\u0446\u043e \u043f\u0435\u0440\u0435\u0434 \u0437\u0430\u043f\u0440\u043e\u0441\u043e\u043c PIN"

    const-string v5, "vault_use_biometric"

    const/4 v7, 0x0

    invoke-direct/range {v1 .. v7}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    nop

    invoke-static {p0}, Lher/mod/HerPrivacy;->hasVaultPin(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "\u0418\u0437\u043c\u0435\u043d\u0438\u0442\u044c PIN-\u043a\u043e\u0434 \u0421\u0435\u0439\u0444\u0430"

    goto :goto_3

    :cond_4
    const-string v0, "\u0417\u0430\u0434\u0430\u0442\u044c 4-\u0437\u043d\u0430\u0447\u043d\u044b\u0439 PIN-\u043a\u043e\u0434 \u0421\u0435\u0439\u0444\u0430"

    :goto_3
    move-object v4, v0

    new-instance v6, Lher/mod/SettingsActivity$83;

    invoke-direct {v6, p0}, Lher/mod/SettingsActivity$83;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v3, 0x28

    const-string v5, "\u0417\u0430\u0449\u0438\u0442\u043d\u044b\u0439 \u043a\u043e\u0434 \u043d\u0430 \u0441\u043b\u0443\u0447\u0430\u0439 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e\u0441\u0442\u0438 \u0431\u0438\u043e\u043c\u0435\u0442\u0440\u0438\u0438"

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p1, "\u0420\u0435\u0436\u0438\u043c \u041f\u0440\u0438\u0437\u0440\u0430\u043a\u0430 \u0438 \u0431\u0435\u043b\u044b\u0439 \u0441\u043f\u0438\u0441\u043e\u043a"

    const-string v0, "\u0421\u043a\u0440\u044b\u0432\u0430\u0439\u0442\u0435 \u0430\u043a\u0442\u0438\u0432\u043d\u043e\u0441\u0442\u044c \u0433\u043b\u043e\u0431\u0430\u043b\u044c\u043d\u043e, \u043e\u0441\u0442\u0430\u0432\u043b\u044f\u044f \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f \u0434\u043b\u044f \u0431\u043b\u0438\u0437\u043a\u0438\u0445"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    nop

    invoke-static {p0}, Lher/mod/HerPrivacy;->isGlobalNoRead(Landroid/content/Context;)Z

    move-result v6

    new-instance v7, Lher/mod/SettingsActivity$84;

    invoke-direct {v7, p0}, Lher/mod/SettingsActivity$84;-><init>(Lher/mod/SettingsActivity;)V

    const-string v3, "\u041d\u0435\u0447\u0438\u0442\u0430\u043b\u043a\u0430 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0439"

    const-string v4, "\u0421\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f \u043e\u0441\u0442\u0430\u044e\u0442\u0441\u044f \u043d\u0435\u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043d\u043d\u044b\u043c\u0438 \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435 (\u043a\u0440\u043e\u043c\u0435 \u0431\u0435\u043b\u043e\u0433\u043e \u0441\u043f\u0438\u0441\u043a\u0430)"

    const/4 v5, 0x0

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    nop

    invoke-static {p0}, Lher/mod/HerPrivacy;->isGlobalHideTyping(Landroid/content/Context;)Z

    move-result v6

    new-instance v7, Lher/mod/SettingsActivity$85;

    invoke-direct {v7, p0}, Lher/mod/SettingsActivity$85;-><init>(Lher/mod/SettingsActivity;)V

    const-string v3, "\u0421\u043a\u0440\u044b\u0442\u044c \u00ab\u043f\u0435\u0447\u0430\u0442\u0430\u0435\u0442...\u00bb"

    const-string v4, "\u041d\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0435\u0442 \u0441\u0442\u0430\u0442\u0443\u0441 \u043d\u0430\u0431\u043e\u0440\u0430 \u0442\u0435\u043a\u0441\u0442\u0430 (\u043a\u0440\u043e\u043c\u0435 \u0431\u0435\u043b\u043e\u0433\u043e \u0441\u043f\u0438\u0441\u043a\u0430)"

    invoke-direct/range {v1 .. v7}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    invoke-static {p0}, Lher/mod/HerPrivacy;->getWhitelistedIds(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    nop

    if-lez v0, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0412 \u0431\u0435\u043b\u043e\u043c \u0441\u043f\u0438\u0441\u043a\u0435: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 \u0438\u043c \u0432\u0438\u0434\u043d\u044b \u043f\u0440\u043e\u0447\u0442\u0435\u043d\u0438\u0435 \u0438 \u043f\u0435\u0447\u0430\u0442\u044c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    goto :goto_4

    :cond_5
    const-string v0, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0434\u0440\u0443\u0437\u0435\u0439, \u0434\u043b\u044f \u043a\u043e\u0442\u043e\u0440\u044b\u0445 \u043f\u0440\u043e\u0447\u0442\u0435\u043d\u0438\u0435 \u0438 \u043f\u0435\u0447\u0430\u0442\u044c \u0440\u0430\u0431\u043e\u0442\u0430\u044e\u0442 \u043e\u0431\u044b\u0447\u043d\u043e"

    move-object v5, v0

    :goto_4
    new-instance v6, Lher/mod/SettingsActivity$86;

    invoke-direct {v6, p0}, Lher/mod/SettingsActivity$86;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v3, 0x2e

    const-string v4, "\u0414\u043e\u0432\u0435\u0440\u0435\u043d\u043d\u044b\u0435 \u0447\u0430\u0442\u044b (Ghost-\u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f)"

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    nop

    const-string v0, "nolisten"

    invoke-static {p0, v0, v10}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v6

    const-string v3, "\u041d\u0435 \u043e\u0442\u043c\u0435\u0447\u0430\u0442\u044c \u043f\u0440\u043e\u0441\u043b\u0443\u0448\u0438\u0432\u0430\u043d\u0438\u0435 \u0413\u0421"

    const-string v4, "\u0421\u043a\u0440\u044b\u0432\u0430\u0435\u0442 \u0441\u0442\u0430\u0442\u0443\u0441 \u043f\u0440\u043e\u0441\u043b\u0443\u0448\u043a\u0438 \u0433\u043e\u043b\u043e\u0441\u043e\u0432\u044b\u0445 (AUDIO_PLAY)"

    const-string v5, "nolisten"

    const/4 v7, 0x0

    invoke-direct/range {v1 .. v7}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    nop

    const-string v0, "offline"

    invoke-static {p0, v0, v10}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v6

    new-instance v7, Lher/mod/SettingsActivity$87;

    invoke-direct {v7, p0}, Lher/mod/SettingsActivity$87;-><init>(Lher/mod/SettingsActivity;)V

    const-string v3, "\u041e\u0444\u0444\u043b\u0430\u0439\u043d-\u0440\u0435\u0436\u0438\u043c"

    const-string v4, "\u0421\u043a\u0440\u044b\u0432\u0430\u0435\u0442 \u0441\u0442\u0430\u0442\u0443\u0441 \u00ab\u0412 \u0441\u0435\u0442\u0438\u00bb \u0438 \u0431\u043b\u043e\u043a\u0438\u0440\u0443\u0435\u0442 \u043e\u043d\u043b\u0430\u0439\u043d-\u043f\u0438\u043d\u0433"

    const-string v5, "offline"

    invoke-direct/range {v1 .. v7}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    nop

    const-string v0, "orig_media"

    invoke-static {p0, v0, v11}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v6

    const-string v3, "\u0424\u043e\u0442\u043e \u0432 \u043c\u0430\u043a\u0441\u0438\u043c\u0430\u043b\u044c\u043d\u043e\u043c \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u0435"

    const-string v4, "\u041f\u043e\u0432\u044b\u0448\u0430\u0435\u0442 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e JPEG \u043f\u0440\u0438 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0435 \u0434\u043e 98%"

    const-string v5, "orig_media"

    const/4 v7, 0x0

    invoke-direct/range {v1 .. v7}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    nop

    const-string v0, "hide_phone"

    invoke-static {p0, v0, v10}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v6

    new-instance v7, Lher/mod/SettingsActivity$88;

    invoke-direct {v7, p0}, Lher/mod/SettingsActivity$88;-><init>(Lher/mod/SettingsActivity;)V

    const-string v3, "\u0421\u043a\u0440\u044b\u0442\u044c \u043d\u043e\u043c\u0435\u0440 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    const-string v4, "\u041c\u0430\u0441\u043a\u0438\u0440\u0443\u0435\u0442 \u0432\u0430\u0448 \u043d\u043e\u043c\u0435\u0440 \u043d\u0430 \u044d\u043a\u0440\u0430\u043d\u0435 \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    const-string v5, "hide_phone"

    invoke-direct/range {v1 .. v7}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    iget-object v0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_6
    return-void
.end method

.method private renderFontsSection(Ljava/lang/String;)V
    .locals 12

    const-string v0, "\u0448\u0440\u0438\u0444\u0442 \u0442\u0435\u043a\u0441\u0442 \u0440\u0430\u0437\u043c\u0435\u0440 \u0436\u0438\u0440\u043d\u043e\u0441\u0442\u044c \u043d\u0438\u043a soft serif mono ttf otf"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->matchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-static {p0}, Lher/mod/ModPrefs;->getFontScale(Landroid/content/Context;)I

    move-result p1

    invoke-static {p0}, Lher/mod/ModPrefs;->getFontWeight(Landroid/content/Context;)I

    move-result v0

    const/16 v1, 0x190

    if-gtz v0, :cond_0

    move v0, v1

    :cond_0
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p0, v2, v0}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0420\u0430\u0437\u043c\u0435\u0440 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "% \u00b7 \u0412\u0435\u0441 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u00b7 \u043c\u0435\u043d\u044f\u0435\u0442\u0441\u044f \u0441\u0440\u0430\u0437\u0443"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "\u0416\u0438\u0432\u043e\u0439 \u043f\u0440\u0435\u0434\u043f\u0440\u043e\u0441\u043c\u043e\u0442\u0440 \u0447\u0430\u0442\u0430"

    invoke-direct {p0, v3, v0}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v8

    invoke-virtual {v3, v5, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v5, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->surfaceElevated:I

    iget-object v6, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct {p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v7

    const/high16 v8, 0x41800000    # 16.0f

    invoke-direct {p0, v8}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v8

    int-to-float v8, v8

    invoke-static {v5, v6, v7, v8}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u041f\u0440\u0438\u0432\u0435\u0442! \u041a\u0430\u043a \u0442\u0435\u0431\u0435 \u0440\u0430\u0437\u043c\u0435\u0440 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "%?"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p1

    const/high16 v6, 0x42c80000    # 100.0f

    div-float/2addr p1, v6

    const/high16 v6, 0x41680000    # 14.5f

    mul-float/2addr p1, v6

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v6, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {p0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v8

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v9

    invoke-direct {p0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v10

    invoke-virtual {v5, v6, v8, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v6, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->surfaceCard:I

    iget-object v8, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v8, v8, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct {p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v9

    const/high16 v10, 0x41600000    # 14.0f

    invoke-direct {p0, v10}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    int-to-float v11, v11

    invoke-static {v6, v8, v9, v11}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v6, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const v9, 0x800003

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-direct {p0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "\u0427\u0451\u0442\u043a\u043e \u0438 \u0430\u043a\u043a\u0443\u0440\u0430\u0442\u043d\u043e, \u043d\u0438\u0433\u0434\u0435 \u043d\u0435 \u0440\u0435\u0436\u0435\u0442\u0441\u044f"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object p1, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p1, p1, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result p1

    invoke-direct {p0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v7}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-virtual {v5, p1, v2, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p1, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget p1, p1, Lher/mod/HerTheme;->primaryAccent:I

    invoke-direct {p0, v10}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/4 v4, 0x0

    invoke-static {p1, v4, v4, v2}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const v2, 0x800005

    iput v2, p1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v3, v5, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p1, "\u0421\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0439 \u0448\u0440\u0438\u0444\u0442 \u043a\u043b\u0438\u0435\u043d\u0442\u0430"

    const-string v0, "\u0428\u0438\u0440\u043e\u043a\u0438\u0435 \u0447\u0438\u043f\u044b \u0431\u0435\u0437 \u043e\u0431\u0440\u0435\u0437\u0430\u043d\u0438\u044f \u043f\u043e\u0434\u043f\u0438\u0441\u0435\u0439"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    const-string v0, "Monospace"

    const-string v2, "\u0421\u0432\u043e\u0439 .ttf"

    const-string v3, "\u0421\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u044b\u0439"

    const-string v5, "Soft Rounded"

    const-string v6, "Classic Serif"

    filled-new-array {v3, v5, v6, v0, v2}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {p0}, Lher/mod/ModPrefs;->getFontPreset(Landroid/content/Context;)I

    move-result v9

    new-instance v10, Lher/mod/SettingsActivity$66;

    invoke-direct {v10, p0}, Lher/mod/SettingsActivity$66;-><init>(Lher/mod/SettingsActivity;)V

    move-object v5, p0

    move-object v6, p1

    move-object v7, v8

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    nop

    invoke-static {p0}, Lher/mod/ModFonts;->hasCustomFont(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u041f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044c\u0441\u043a\u0438\u0439 \u0444\u0430\u0439\u043b \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    goto :goto_0

    :cond_1
    const-string v0, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0444\u0430\u0439\u043b \u0448\u0440\u0438\u0444\u0442\u0430 \u0441 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430"

    :goto_0
    move-object v9, v0

    new-instance v10, Lher/mod/SettingsActivity$67;

    invoke-direct {v10, p0}, Lher/mod/SettingsActivity$67;-><init>(Lher/mod/SettingsActivity;)V

    const/4 v7, 0x6

    const-string v8, "\u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0448\u0440\u0438\u0444\u0442 .ttf \u0438\u043b\u0438 .otf"

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    const-string v0, "\u0420\u0430\u0437\u043c\u0435\u0440 \u0442\u0435\u043a\u0441\u0442\u0430"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->addSubLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    const/4 v0, 0x7

    new-array v2, v0, [I

    fill-array-data v2, :array_0

    const-string v10, "110%"

    const-string v11, "120%"

    const-string v5, "60%"

    const-string v6, "70%"

    const-string v7, "80%"

    const-string v8, "90%"

    const-string v9, "100%"

    filled-new-array/range {v5 .. v11}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {p0}, Lher/mod/ModPrefs;->getFontScale(Landroid/content/Context;)I

    move-result v3

    invoke-static {v2, v3}, Lher/mod/SettingsActivity;->closestIdx([II)I

    move-result v9

    new-instance v10, Lher/mod/SettingsActivity$68;

    invoke-direct {v10, p0, v2}, Lher/mod/SettingsActivity$68;-><init>(Lher/mod/SettingsActivity;[I)V

    move-object v5, p0

    move-object v6, p1

    move-object v7, v8

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    const-string v2, "\u041d\u0430\u0441\u044b\u0449\u0435\u043d\u043d\u043e\u0441\u0442\u044c \u0448\u0440\u0438\u0444\u0442\u0430"

    invoke-direct {p0, p1, v2}, Lher/mod/SettingsActivity;->addSubLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    const-string v10, "\u041f\u043e\u043b\u0443\u0436\u0438\u0440\u043d\u044b\u0439"

    const-string v11, "\u0416\u0438\u0440\u043d\u044b\u0439"

    const-string v5, "\u0422\u043e\u043d\u0447\u0430\u0439\u0448\u0438\u0439"

    const-string v6, "\u0422\u043e\u043d\u043a\u0438\u0439"

    const-string v7, "\u041b\u0451\u0433\u043a\u0438\u0439"

    const-string v8, "\u041e\u0431\u044b\u0447\u043d\u044b\u0439"

    const-string v9, "\u0421\u0440\u0435\u0434\u043d\u0438\u0439"

    filled-new-array/range {v5 .. v11}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {p0}, Lher/mod/ModPrefs;->getFontWeight(Landroid/content/Context;)I

    move-result v2

    if-gtz v2, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    invoke-static {v0, v1}, Lher/mod/SettingsActivity;->closestIdx([II)I

    move-result v9

    new-instance v10, Lher/mod/SettingsActivity$69;

    invoke-direct {v10, p0, v0}, Lher/mod/SettingsActivity$69;-><init>(Lher/mod/SettingsActivity;[I)V

    move-object v5, p0

    move-object v6, p1

    move-object v7, v8

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    iget-object v0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p1, "\u0428\u0440\u0438\u0444\u0442 \u0438 \u0432\u044b\u0434\u0435\u043b\u0435\u043d\u0438\u0435 \u043d\u0438\u043a\u0430"

    const-string v0, "\u041f\u0435\u0440\u0441\u043e\u043d\u0430\u043b\u044c\u043d\u044b\u0439 \u0441\u0442\u0438\u043b\u044c \u0432\u0430\u0448\u0435\u0433\u043e \u0438\u043c\u0435\u043d\u0438"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    nop

    const-string v0, "nick_bold"

    invoke-static {p0, v0, v4}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v10

    new-instance v11, Lher/mod/SettingsActivity$70;

    invoke-direct {v11, p0}, Lher/mod/SettingsActivity$70;-><init>(Lher/mod/SettingsActivity;)V

    const-string v7, "\u0416\u0438\u0440\u043d\u044b\u0439 \u0430\u043a\u0446\u0435\u043d\u0442 \u043d\u0438\u043a\u0430"

    const-string v8, "\u0412\u044b\u0434\u0435\u043b\u044f\u0435\u0442 \u0438\u043c\u044f \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435 \u0438 \u043f\u0430\u043d\u0435\u043b\u044f\u0445"

    const-string v9, "nick_bold"

    move-object v6, p1

    invoke-direct/range {v5 .. v11}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    const-string v0, "\u041c\u043e\u043d\u043e"

    const-string v1, "\u0421\u0432\u043e\u0439 \u0444\u0430\u0439\u043b"

    const-string v2, "\u0421\u0442\u0430\u043d\u0434\u0430\u0440\u0442"

    const-string v3, "\u041a\u0443\u0440\u0441\u0438\u0432"

    const-string v4, "\u0420\u0430\u0441\u0442\u044f\u043d\u0443\u0442\u044b\u0439"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {p0}, Lher/mod/ModPrefs;->getNickStyle(Landroid/content/Context;)I

    move-result v9

    new-instance v10, Lher/mod/SettingsActivity$71;

    invoke-direct {v10, p0}, Lher/mod/SettingsActivity$71;-><init>(Lher/mod/SettingsActivity;)V

    move-object v7, v8

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    new-instance v10, Lher/mod/SettingsActivity$72;

    invoke-direct {v10, p0}, Lher/mod/SettingsActivity$72;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v7, 0xc

    const-string v8, "\u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c .ttf \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u043d\u0438\u043a\u0430"

    const-string v9, "\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u044b\u0439 \u0448\u0440\u0438\u0444\u0442 \u043d\u0430 \u0437\u0430\u0433\u043e\u043b\u043e\u0432\u043e\u043a \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_3
    return-void

    :array_0
    .array-data 4
        0x3c
        0x46
        0x50
        0x5a
        0x64
        0x6e
        0x78
    .end array-data

    :array_1
    .array-data 4
        0x64
        0xc8
        0x12c
        0x190
        0x1f4
        0x258
        0x2bc
    .end array-data
.end method

.method private renderHomeHub()V
    .locals 11

    iget-object v0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildHeroCard()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildLiveShowcaseCard()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "\u041e\u0444\u043e\u0440\u043c\u043b\u0435\u043d\u0438\u0435 \u0438 \u043f\u0440\u043e\u0444\u0438\u043b\u044c"

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0}, Lher/mod/SettingsActivity;->addSectionHeaderLabel(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lher/mod/SettingsActivity;->makeHubGroupContainer()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v7, "\u041a\u0430\u0442\u0430\u043b\u043e\u0433 \u0434\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u0439 HerStore"

    const-string v8, "\u0413\u043e\u0442\u043e\u0432\u044b\u0435 \u0441\u0442\u0438\u043b\u0438, \u043a\u0438\u0440\u0438\u043b\u043b\u0438\u0447\u0435\u0441\u043a\u0438\u0435 .TTF \u0448\u0440\u0438\u0444\u0442\u044b \u0438 \u043d\u0430\u0431\u043e\u0440\u044b \u0432 1 \u0442\u0430\u043f"

    const/4 v4, 0x0

    const-string v5, "store"

    const/16 v6, 0x2a

    move-object v2, p0

    move-object v3, v0

    invoke-direct/range {v2 .. v8}, Lher/mod/SettingsActivity;->addHubRow(Landroid/widget/LinearLayout;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v2

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {p0, v2, v3, v4, v5}, Lher/mod/HerBadgesV3;->getOrderedBadgeIds(Landroid/content/Context;JZI)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    :cond_0
    nop

    const-string v9, " \u00b7 "

    const-string v10, ""

    if-lez v5, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0417\u043d\u0430\u0447\u043a\u043e\u0432: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, v10

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u0410\u0432\u0430\u0442\u0430\u0440 \u043a\u0430\u043a \u0432 TG, Now Playing \u0438 \u0440\u0430\u043c\u043a\u0438"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v4, 0x1

    const-string v5, "profile"

    const/16 v6, 0x12

    const-string v7, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c, \u0437\u043d\u0430\u0447\u043a\u0438 \u0438 \u043c\u0443\u0437\u044b\u043a\u0430"

    move-object v2, p0

    move-object v3, v0

    invoke-direct/range {v2 .. v8}, Lher/mod/SettingsActivity;->addHubRow(Landroid/widget/LinearLayout;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget-object v2, v2, Lher/mod/HerTheme;->name:Ljava/lang/String;

    invoke-static {p0}, Lher/mod/HerAppIcons;->getCurrentLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0}, Lher/mod/HerSceneFX;->isSnowEnabled(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, " \u00b7 \u0421\u043d\u0435\u0433"

    goto :goto_1

    :cond_2
    move-object v4, v10

    :goto_1
    invoke-static {p0}, Lher/mod/HerSceneFX;->isGlowEnabled(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_3

    const-string v5, " \u00b7 \u041f\u043e\u0434\u0441\u0432\u0435\u0442\u043a\u0430"

    goto :goto_2

    :cond_3
    move-object v5, v10

    :goto_2
    invoke-static {p0}, Lher/mod/HerCatsOverlay;->isEnabled(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_4

    const-string v10, " \u00b7 \u041a\u043e\u0442\u0438\u043a\u0438"

    :cond_4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " \u00b7 \u0418\u043a\u043e\u043d\u043a\u0430: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v4, 0x2

    const-string v5, "theme"

    const/16 v6, 0x29

    const-string v7, "\u0422\u0435\u043c\u044b, \u043e\u0431\u043e\u0438, \u044d\u0444\u0444\u0435\u043a\u0442\u044b \u0438 \u0438\u043a\u043e\u043d\u043a\u0430"

    move-object v2, p0

    move-object v3, v0

    invoke-direct/range {v2 .. v8}, Lher/mod/SettingsActivity;->addHubRow(Landroid/widget/LinearLayout;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    nop

    invoke-static {p0}, Lher/mod/ModPrefs;->getFontPreset(Landroid/content/Context;)I

    move-result v2

    invoke-static {v2}, Lher/mod/ModFonts;->presetName(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0}, Lher/mod/ModPrefs;->getFontScale(Landroid/content/Context;)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v4, 0x3

    const-string v5, "fonts"

    const/16 v6, 0xc

    const-string v7, "\u0428\u0440\u0438\u0444\u0442\u044b \u0438 \u0442\u0438\u043f\u043e\u0433\u0440\u0430\u0444\u0438\u043a\u0430"

    move-object v2, p0

    move-object v3, v0

    invoke-direct/range {v2 .. v8}, Lher/mod/SettingsActivity;->addHubRow(Landroid/widget/LinearLayout;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "\u0427\u0430\u0442\u044b, \u043f\u0440\u0438\u0432\u0430\u0442\u043d\u043e\u0441\u0442\u044c \u0438 \u0441\u0438\u0441\u0442\u0435\u043c\u0430"

    invoke-direct {p0, v1, v0}, Lher/mod/SettingsActivity;->addSectionHeaderLabel(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lher/mod/SettingsActivity;->makeHubGroupContainer()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-static {p0}, Lher/mod/ModStreaks;->countActiveStreaks(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0}, Lher/mod/ModStreaksV2;->getFreezeCount(Landroid/content/Context;)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0410\u043a\u0442\u0438\u0432\u043d\u044b\u0445: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u00b7 \u0417\u0430\u043c\u043e\u0440\u043e\u0437\u043e\u043a: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 \u0427\u0438\u043f\u044b \u043f\u0430\u043f\u043e\u043a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v4, 0x3

    const-string v5, "streaks"

    const/16 v6, 0xa

    const-string v7, "\u041e\u0433\u043e\u043d\u044c\u043a\u0438 1-\u043d\u0430-1, \u0444\u0438\u043b\u044c\u0442\u0440\u044b \u0438 \u0432\u0438\u0434\u0436\u0435\u0442"

    move-object v2, p0

    move-object v3, v0

    invoke-direct/range {v2 .. v8}, Lher/mod/SettingsActivity;->addHubRow(Landroid/widget/LinearLayout;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lher/mod/HerPrivacy;->getHiddenCount(Landroid/content/Context;)I

    move-result v1

    nop

    if-lez v1, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " \u00b7 \u0421\u043a\u0440\u044b\u0442\u043e: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_5
    const-string v1, " \u0438 \u0431\u0438\u043e\u043c\u0435\u0442\u0440\u0438\u044f"

    :goto_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041f\u043e\u043b\u0443\u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u044b\u0435 \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0435, \u0441\u0435\u0439\u0444 \u043c\u0435\u0434\u0438\u0430"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v4, 0x4

    const-string v5, "ayu"

    const/4 v6, 0x7

    const-string v7, "\u041f\u0440\u0438\u0432\u0430\u0442\u043d\u043e\u0441\u0442\u044c+ \u0438 \u0410\u043d\u0442\u0438-\u0443\u0434\u0430\u043b\u0435\u043d\u0438\u0435 Pro"

    move-object v2, p0

    move-object v3, v0

    invoke-direct/range {v2 .. v8}, Lher/mod/SettingsActivity;->addHubRow(Landroid/widget/LinearLayout;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const-string v7, "\u041f\u0430\u043d\u0435\u043b\u044c, \u0437\u0432\u043e\u043d\u043a\u0438 \u0438 \u0441\u0438\u0441\u0442\u0435\u043c\u0430"

    const-string v8, "Liquid Glass \u0434\u043e\u043a, \u0437\u0432\u043e\u043d\u043a\u0438, \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0438 \u0431\u044d\u043a\u0430\u043f"

    const/4 v4, 0x5

    const-string v5, "system"

    const/16 v6, 0x13

    invoke-direct/range {v2 .. v8}, Lher/mod/SettingsActivity;->addHubRow(Landroid/widget/LinearLayout;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private renderProfileSection(Ljava/lang/String;)V
    .locals 13

    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v0

    const-string v2, "\u0437\u043d\u0430\u0447\u043a\u0438 \u0431\u0435\u0439\u0434\u0436\u0438 \u043a\u043e\u0434 \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u044f \u043f\u0440\u043e\u0444\u0438\u043b\u044c max id \u0432\u0430\u0439\u0431 \u0441\u0442\u0430\u0442\u0443\u0441 \u043a\u0430\u0442\u0430\u043b\u043e\u0433 \u043e\u0431\u043b\u0430\u043a\u043e \u043f\u043e\u043b\u044c\u0437\u0430 \u0431\u043e\u043d\u0443\u0441 \u0433\u043b\u0430\u0432\u043d\u044b\u0439 \u043a\u043e\u043b\u043b\u0435\u043a\u0446\u0438\u044f"

    invoke-direct {p0, p1, v2}, Lher/mod/SettingsActivity;->matchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    const-string v2, "\u041e\u0431\u043b\u0430\u0447\u043d\u044b\u0435 \u0437\u043d\u0430\u0447\u043a\u0438 \u0438 ID"

    const-string v4, "\u0421\u0438\u043d\u0445\u0440\u043e\u043d\u0438\u0437\u0430\u0446\u0438\u044f \u043f\u0440\u043e\u0444\u0438\u043b\u0435\u0439, \u0433\u0440\u0443\u043f\u043f \u0438 \u043a\u0430\u043d\u0430\u043b\u043e\u0432"

    invoke-direct {p0, v2, v4}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-static {p0}, Lher/mod/HerBadgePerks;->getSelfOwnedSet(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041f\u043e\u043b\u044c\u0437\u0430 \u0438 \u0431\u043e\u043d\u0443\u0441\u044b \u0437\u043d\u0430\u0447\u043a\u043e\u0432 ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/34)"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v10, Lher/mod/SettingsActivity$23;

    invoke-direct {v10, p0}, Lher/mod/SettingsActivity$23;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v7, 0x22

    const-string v9, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0433\u043b\u0430\u0432\u043d\u044b\u0439 \u0437\u043d\u0430\u0447\u043e\u043a, \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0437\u043e\u043b\u043e\u0442\u0443\u044e \u0438\u043a\u043e\u043d\u043a\u0443, \u043a\u043e\u0442\u0438\u043a\u0430, \u043b\u0430\u043f\u043a\u0438 \u0438 \u043a\u0440\u0438\u0441\u0442\u0430\u043b\u043b\u044b"

    move-object v5, p0

    move-object v6, v2

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    nop

    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-lez v4, :cond_0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0412\u0430\u0448 MAX ID: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_0
    const-string v5, "MAX ID \u043d\u0435 \u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0451\u043d"

    :goto_0
    move-object v8, v5

    if-lez v4, :cond_1

    const-string v4, "\u041d\u0430\u0436\u043c\u0438\u0442\u0435, \u0447\u0442\u043e\u0431\u044b \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c ID"

    goto :goto_1

    :cond_1
    const-string v4, "\u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0441\u0432\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0432 MAX"

    :goto_1
    move-object v9, v4

    new-instance v10, Lher/mod/SettingsActivity$24;

    invoke-direct {v10, p0, v0, v1}, Lher/mod/SettingsActivity$24;-><init>(Lher/mod/SettingsActivity;J)V

    const/16 v7, 0x25

    move-object v5, p0

    move-object v6, v2

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    new-instance v10, Lher/mod/SettingsActivity$25;

    invoke-direct {v10, p0}, Lher/mod/SettingsActivity$25;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v7, 0x1c

    const-string v8, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043a\u043e\u0434 \u0437\u043d\u0430\u0447\u043a\u0430"

    const-string v9, "\u0412\u0441\u0442\u0430\u0432\u0438\u0442\u044c \u043a\u043e\u0434 \u0438\u043b\u0438 \u0441\u0441\u044b\u043b\u043a\u0443 \u0438\u0437 HerStore"

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    new-instance v10, Lher/mod/SettingsActivity$26;

    invoke-direct {v10, p0}, Lher/mod/SettingsActivity$26;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v7, 0x12

    const-string v8, "\u041a\u0430\u0442\u0430\u043b\u043e\u0433 34 \u0437\u043d\u0430\u0447\u043a\u043e\u0432"

    const-string v9, "\u0412\u0441\u0435 \u0432\u0435\u043a\u0442\u043e\u0440\u043d\u044b\u0435 \u0431\u0435\u0439\u0434\u0436\u0438 \u0438 \u0438\u0445 \u043e\u043f\u0438\u0441\u0430\u043d\u0438\u044f"

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    new-instance v10, Lher/mod/SettingsActivity$27;

    invoke-direct {v10, p0}, Lher/mod/SettingsActivity$27;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v7, 0x21

    const-string v8, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u0438"

    const-string v9, "\u041f\u043e\u0434\u0442\u044f\u043d\u0443\u0442\u044c \u043e\u0431\u043b\u0430\u0447\u043d\u044b\u0435 \u0437\u043d\u0430\u0447\u043a\u0438 \u0438 \u0441\u0442\u0438\u043b\u0438 \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a\u043e\u0432"

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    const-wide/32 v4, 0x7c638e2

    cmp-long v0, v0, v4

    if-nez v0, :cond_2

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    new-instance v10, Lher/mod/SettingsActivity$28;

    invoke-direct {v10, p0}, Lher/mod/SettingsActivity$28;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v7, 0x17

    const-string v8, "\u041f\u0430\u043d\u0435\u043b\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u0435\u043b\u044f (ID 130431202)"

    const-string v9, "\u0411\u044b\u0441\u0442\u0440\u0430\u044f \u0432\u044b\u0434\u0430\u0447\u0430 \u0441\u0442\u0430\u0442\u0443\u0441\u043e\u0432 \u0438 \u0441\u0438\u043d\u0445\u0440\u043e\u043d\u0438\u0437\u0430\u0446\u0438\u044f"

    move-object v5, p0

    move-object v6, v2

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    :cond_2
    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    nop

    invoke-static {p0}, Lher/mod/HerBadgesV3;->isShowBadgesEnabled(Landroid/content/Context;)Z

    move-result v10

    new-instance v11, Lher/mod/SettingsActivity$29;

    invoke-direct {v11, p0}, Lher/mod/SettingsActivity$29;-><init>(Lher/mod/SettingsActivity;)V

    const-string v7, "\u041f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c \u043e\u0431\u043b\u0430\u0447\u043d\u044b\u0435 \u0437\u043d\u0430\u0447\u043a\u0438"

    const-string v8, "\u0412 \u0441\u043f\u0438\u0441\u043a\u0430\u0445 \u0447\u0430\u0442\u043e\u0432, \u0448\u0430\u043f\u043a\u0430\u0445 \u0438 \u043f\u0440\u043e\u0444\u0438\u043b\u044f\u0445"

    const-string v9, "badge_show_v3"

    move-object v5, p0

    move-object v6, v2

    invoke-direct/range {v5 .. v11}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    nop

    const-string v0, "badge_show_hermax"

    invoke-static {p0, v0, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v10

    new-instance v11, Lher/mod/SettingsActivity$30;

    invoke-direct {v11, p0}, Lher/mod/SettingsActivity$30;-><init>(Lher/mod/SettingsActivity;)V

    const-string v7, "\u0424\u0438\u0440\u043c\u0435\u043d\u043d\u044b\u0439 \u0437\u043d\u0430\u0447\u043e\u043a HerMax"

    const-string v8, "\u041e\u0442\u043e\u0431\u0440\u0430\u0436\u0430\u0442\u044c \u0431\u0435\u0439\u0434\u0436 \u043a\u043b\u0438\u0435\u043d\u0442\u0430 \u0443 \u0432\u0430\u0441 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435"

    const-string v9, "badge_show_hermax"

    invoke-direct/range {v5 .. v11}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    invoke-direct {p0, v2}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    nop

    const-string v0, "badge_peer_tag"

    invoke-static {p0, v0, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v10

    const-string v7, "\u041e\u043f\u0440\u0435\u0434\u0435\u043b\u044f\u0442\u044c \u0434\u0440\u0443\u0433\u0438\u0445 \u0441 HerMax"

    const-string v8, "\u0414\u0435\u043b\u0438\u0442\u044c\u0441\u044f \u043d\u0435\u0432\u0438\u0434\u0438\u043c\u043e\u0439 \u043c\u0435\u0442\u043a\u043e\u0439 \u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c\u043e\u0441\u0442\u0438 \u0432 \u0447\u0430\u0442\u0430\u0445"

    const-string v9, "badge_peer_tag"

    const/4 v11, 0x0

    invoke-direct/range {v5 .. v11}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    iget-object v0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_3
    const-string v0, "\u0442\u0435\u043b\u0435\u0433\u0440\u0430\u043c \u0430\u0432\u0430\u0442\u0430\u0440\u043a\u0430 \u0430\u0432\u0430\u0442\u0430\u0440 \u0441\u0432\u0430\u0439\u043f \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u043a\u0440\u0443\u043f\u043d\u043e\u0435 \u0444\u043e\u0442\u043e \u0440\u0430\u0437\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0442\u044c"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->matchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    const-string v0, "\u0410\u0432\u0430\u0442\u0430\u0440 \u043f\u0440\u043e\u0444\u0438\u043b\u044f \u0432 \u0441\u0442\u0438\u043b\u0435 Telegram"

    const-string v2, "\u0416\u0435\u0441\u0442 \u0440\u0430\u0437\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f \u0444\u043e\u0442\u043e \u043d\u0430 \u0432\u0441\u044e \u0448\u0438\u0440\u0438\u043d\u0443 \u0448\u0430\u043f\u043a\u0438 \u0431\u0435\u0437 \u043d\u0430\u0436\u0430\u0442\u0438\u044f"

    invoke-direct {p0, v0, v2}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    nop

    const-string v2, "tg_expand_avatar"

    invoke-static {p0, v2, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v9

    const-string v6, "\u0420\u0430\u0437\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0442\u044c \u0430\u0432\u0430\u0442\u0430\u0440 \u0441\u0432\u0430\u0439\u043f\u043e\u043c"

    const-string v7, "\u041f\u043e\u0442\u044f\u043d\u0438\u0442\u0435 \u0448\u0430\u043f\u043a\u0443 \u0438\u043b\u0438 \u0430\u0432\u0430\u0442\u0430\u0440\u043a\u0443 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435, \u0447\u0442\u043e\u0431\u044b \u0440\u0430\u0441\u043a\u0440\u044b\u0442\u044c \u043f\u043e\u043b\u043d\u043e\u0435 \u0444\u043e\u0442\u043e"

    const-string v8, "tg_expand_avatar"

    const/4 v10, 0x0

    move-object v4, p0

    move-object v5, v0

    invoke-direct/range {v4 .. v10}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    nop

    const-string v2, "tg_avatar_start_expanded"

    invoke-static {p0, v2, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v9

    const-string v6, "\u041e\u0442\u043a\u0440\u044b\u0432\u0430\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0441\u0440\u0430\u0437\u0443 \u0441 \u043a\u0440\u0443\u043f\u043d\u044b\u043c \u0444\u043e\u0442\u043e"

    const-string v7, "\u041f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c \u0440\u0430\u0437\u0432\u0451\u0440\u043d\u0443\u0442\u0443\u044e \u0430\u0432\u0430\u0442\u0430\u0440\u043a\u0443 \u043f\u043e \u0443\u043c\u043e\u043b\u0447\u0430\u043d\u0438\u044e \u043f\u0440\u0438 \u0432\u0445\u043e\u0434\u0435 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u044c"

    const-string v8, "tg_avatar_start_expanded"

    invoke-direct/range {v4 .. v10}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    iget-object v2, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_4
    const-string v0, "\u0432\u0430\u0439\u0431 \u0441\u0442\u0430\u0442\u0443\u0441 \u0440\u044f\u0434\u043e\u043c \u043c\u0435\u0447\u0442\u0430\u044e \u043d\u0430\u0443\u0448\u043d\u0438\u043a\u0430\u0445"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->matchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const-string v2, ""

    if-eqz v0, :cond_8

    const-string v0, "\u0421\u0442\u0430\u0442\u0443\u0441 (\u0432\u0430\u0439\u0431) \u0440\u044f\u0434\u043e\u043c \u0441 \u0438\u043c\u0435\u043d\u0435\u043c"

    const-string v4, "\u0411\u0435\u0437 \u044d\u043c\u043e\u0434\u0437\u0438 \u2014 \u0447\u0438\u0441\u0442\u044b\u0439 \u0430\u043a\u043a\u0443\u0440\u0430\u0442\u043d\u044b\u0439 \u0442\u0435\u0433"

    invoke-direct {p0, v0, v4}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v4, "self_vibe"

    invoke-static {p0, v4, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lher/mod/HerDialogs;->cleanVibeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v11, "\u041d\u043e\u0447\u043d\u043e\u0439"

    const-string v12, "\u041f\u0440\u043e"

    const-string v5, "\u0411\u0435\u0437 \u0441\u0442\u0430\u0442\u0443\u0441\u0430"

    const-string v6, "\u0420\u044f\u0434\u043e\u043c"

    const-string v7, "\u041c\u0435\u0447\u0442\u0430\u044e"

    const-string v8, "\u041d\u0430 \u0432\u0430\u0439\u0431\u0435"

    const-string v9, "\u0412 \u043d\u0430\u0443\u0448\u043d\u0438\u043a\u0430\u0445"

    const-string v10, "\u0417\u0430\u043d\u044f\u0442"

    filled-new-array/range {v5 .. v12}, [Ljava/lang/String;

    move-result-object v8

    nop

    move v5, v3

    :goto_2
    const/16 v6, 0x8

    if-ge v5, v6, :cond_6

    aget-object v6, v8, v5

    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    move v9, v5

    goto :goto_3

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_6
    move v9, v1

    :goto_3
    new-instance v10, Lher/mod/SettingsActivity$31;

    invoke-direct {v10, p0, v8}, Lher/mod/SettingsActivity$31;-><init>(Lher/mod/SettingsActivity;[Ljava/lang/String;)V

    move-object v5, p0

    move-object v6, v0

    move-object v7, v8

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    nop

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_7

    const-string v5, "\u0417\u0430\u0434\u0430\u0442\u044c \u0434\u043e 18 \u0441\u0438\u043c\u0432\u043e\u043b\u043e\u0432"

    goto :goto_4

    :cond_7
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0421\u0435\u0439\u0447\u0430\u0441: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_4
    move-object v9, v5

    new-instance v10, Lher/mod/SettingsActivity$32;

    invoke-direct {v10, p0, v4}, Lher/mod/SettingsActivity$32;-><init>(Lher/mod/SettingsActivity;Ljava/lang/String;)V

    const/16 v7, 0xc

    const-string v8, "\u0421\u0432\u043e\u0439 \u0442\u0435\u043a\u0441\u0442 \u0432\u0430\u0439\u0431\u0430"

    move-object v5, p0

    move-object v6, v0

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    iget-object v4, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_8
    const-string v0, "\u043c\u0443\u0437\u044b\u043a\u0430 \u0442\u0440\u0435\u043a \u043f\u043b\u0435\u0435\u0440 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u043f\u0440\u0435\u0432\u044c\u044e mp3"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->matchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string v0, "\u041c\u0443\u0437\u044b\u043a\u0430 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435"

    const-string v4, "\u0412\u0441\u0442\u0440\u043e\u0435\u043d\u043d\u044b\u0439 \u043f\u043b\u0435\u0435\u0440 \u0441 \u0432\u043e\u043b\u043d\u0438\u0441\u0442\u043e\u0439 \u0438\u043a\u043e\u043d\u043a\u043e\u0439"

    invoke-direct {p0, v0, v4}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    nop

    const-string v4, "music_enabled"

    invoke-static {p0, v4, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v10

    new-instance v11, Lher/mod/SettingsActivity$33;

    invoke-direct {v11, p0}, Lher/mod/SettingsActivity$33;-><init>(Lher/mod/SettingsActivity;)V

    const-string v7, "\u041f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c \u043a\u0430\u0440\u0442\u043e\u0447\u043a\u0443 \u0442\u0440\u0435\u043a\u0430"

    const-string v8, "\u041e\u0442\u043e\u0431\u0440\u0430\u0436\u0430\u0435\u0442 \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u044b\u0439 \u0442\u0440\u0435\u043a \u0432 \u0448\u0430\u043f\u043a\u0435 \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    const-string v9, "music_enabled"

    move-object v5, p0

    move-object v6, v0

    invoke-direct/range {v5 .. v11}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    invoke-direct {p0, v0}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    invoke-static {p0}, Lher/mod/ModMusic;->currentTrack(Landroid/content/Context;)Lher/mod/ModMusic$TrackItem;

    move-result-object v4

    const-string v5, "music_preview_url"

    invoke-static {p0, v5, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v4, :cond_9

    iget-object v6, v4, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    if-eqz v6, :cond_9

    iget-object v6, v4, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_9

    iget-object v6, v4, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    const-string v7, "synth:"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_9

    move v6, v3

    goto :goto_5

    :cond_9
    move v6, v1

    :goto_5
    if-eqz v5, :cond_b

    const-string v7, "http://"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_a

    const-string v7, "https://"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_b

    :cond_a
    move v7, v3

    goto :goto_6

    :cond_b
    move v7, v1

    :goto_6
    if-eqz v7, :cond_c

    invoke-static {v5}, Lher/mod/ModMusicV2;->isStreamingUrl(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_d

    :cond_c
    invoke-static {}, Lher/mod/ModMusic;->isPlaying()Z

    move-result v8

    if-eqz v8, :cond_e

    :cond_d
    goto :goto_7

    :cond_e
    move v3, v1

    :goto_7
    if-eqz v4, :cond_f

    iget-object v8, v4, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    if-eqz v8, :cond_f

    iget-object v8, v4, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_f

    iget-object v8, v4, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    goto :goto_8

    :cond_f
    const-string v8, "\u0422\u0440\u0435\u043a \u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d"

    :goto_8
    if-eqz v4, :cond_11

    iget-object v9, v4, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    if-eqz v9, :cond_11

    iget-object v9, v4, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_11

    iget-object v4, v4, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    if-eqz v7, :cond_10

    const-string v2, " \u00b7 \u043e\u043d\u043b\u0430\u0439\u043d-\u043f\u0440\u0435\u0432\u044c\u044e"

    :cond_10
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v9, v2

    goto :goto_9

    :cond_11
    const-string v2, "\u041d\u0430\u0439\u0434\u0438\u0442\u0435 \u043e\u043d\u043b\u0430\u0439\u043d \u0438\u043b\u0438 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u0444\u0430\u0439\u043b"

    move-object v9, v2

    :goto_9
    nop

    if-eqz v3, :cond_12

    const/16 v2, 0x10

    goto :goto_a

    :cond_12
    const/16 v2, 0x14

    :goto_a
    new-instance v10, Lher/mod/SettingsActivity$34;

    invoke-direct {v10, p0, v7, v5, v6}, Lher/mod/SettingsActivity$34;-><init>(Lher/mod/SettingsActivity;ZLjava/lang/String;Z)V

    move-object v5, p0

    move-object v6, v0

    move v7, v2

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, v0}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    new-instance v10, Lher/mod/SettingsActivity$35;

    invoke-direct {v10, p0}, Lher/mod/SettingsActivity$35;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v7, 0x9

    const-string v8, "\u041f\u043e\u0438\u0441\u043a \u0442\u0440\u0435\u043a\u0430 \u043e\u043d\u043b\u0430\u0439\u043d (\u043f\u0440\u0435\u0432\u044c\u044e 30 \u0441\u0435\u043a)"

    const-string v9, "\u041a\u0430\u0442\u0430\u043b\u043e\u0433 \u0442\u0440\u0435\u043a\u043e\u0432 \u0441 \u0441\u0438\u043d\u0445\u0440\u043e\u043d\u0438\u0437\u0430\u0446\u0438\u0435\u0439 \u0432 \u043e\u0431\u043b\u0430\u043a\u043e"

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, v0}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    new-instance v10, Lher/mod/SettingsActivity$36;

    invoke-direct {v10, p0}, Lher/mod/SettingsActivity$36;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v7, 0xf

    const-string v8, "\u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0441\u0432\u043e\u0439 MP3 / M4A \u0444\u0430\u0439\u043b"

    const-string v9, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u044b\u0439 \u0442\u0440\u0435\u043a \u0441 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430"

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, v0}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    invoke-static {p0}, Lher/mod/ModPrefs;->getMusicIcon(Landroid/content/Context;)I

    move-result v9

    const-string v2, "\u041d\u043e\u0442\u0430"

    const-string v3, "\u042d\u043a\u0432\u0430\u043b\u0430\u0439\u0437\u0435\u0440"

    const-string v4, "\u0412\u0438\u043d\u0438\u043b"

    const-string v5, "\u0412\u043e\u043b\u043d\u0430"

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v7

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v8

    new-instance v10, Lher/mod/SettingsActivity$37;

    invoke-direct {v10, p0}, Lher/mod/SettingsActivity$37;-><init>(Lher/mod/SettingsActivity;)V

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    iget-object v2, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_13
    const-string v0, "\u0440\u0430\u043c\u043a\u0430 \u0430\u0432\u0430\u0442\u0430\u0440\u0430 \u0444\u043e\u0440\u043c\u0430 \u0441\u043a\u0432\u0438\u0440\u043a\u043b \u0432\u043e\u043b\u043d\u0430 \u0441\u043e\u0442\u044b \u043d\u0435\u043e\u043d \u0446\u0432\u0435\u0442"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->matchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_14

    const-string p1, "\u0420\u0430\u043c\u043a\u0430 \u0438 \u0444\u043e\u0440\u043c\u0430 \u0430\u0432\u0430\u0442\u0430\u0440\u0430"

    const-string v0, "\u041e\u0431\u0440\u0435\u0437\u043a\u0430 \u0438 \u0441\u0442\u0438\u043b\u044c \u043a\u043e\u043d\u0442\u0443\u0440\u0430 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    nop

    invoke-static {p0}, Lher/mod/ModPrefs;->isFramesEnabled(Landroid/content/Context;)Z

    move-result v7

    new-instance v8, Lher/mod/SettingsActivity$38;

    invoke-direct {v8, p0}, Lher/mod/SettingsActivity$38;-><init>(Lher/mod/SettingsActivity;)V

    const-string v4, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0440\u0430\u043c\u043a\u0443 \u0430\u0432\u0430\u0442\u0430\u0440\u0430"

    const-string v5, "\u0420\u0438\u0441\u0443\u0435\u0442 \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u0443\u044e \u0444\u043e\u0440\u043c\u0443 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u044f\u0445"

    const-string v6, "frames_enabled"

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v8}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    const-string v0, "\u0424\u043e\u0440\u043c\u0430 \u0440\u0430\u043c\u043a\u0438"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->addSubLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    const-string v10, "\u0421\u043a\u0432\u0438\u0440\u043a\u043b"

    const-string v11, "\u0421\u043e\u0442\u044b"

    const-string v2, "\u041d\u0435\u0442"

    const-string v3, "\u041a\u043e\u043b\u044c\u0446\u043e"

    const-string v4, "\u0414\u0432\u043e\u0439\u043d\u0430\u044f"

    const-string v5, "\u041f\u0443\u043d\u043a\u0442\u0438\u0440"

    const-string v6, "\u041c\u044f\u0433\u043a\u0430\u044f"

    const-string v7, "\u0423\u0433\u043b\u044b"

    const-string v8, "\u041d\u0435\u043e\u043d"

    const-string v9, "\u0412\u043e\u043b\u043d\u0430"

    filled-new-array/range {v2 .. v11}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {p0}, Lher/mod/ModPrefs;->getFrameStyle(Landroid/content/Context;)I

    move-result v6

    new-instance v7, Lher/mod/SettingsActivity$39;

    invoke-direct {v7, p0}, Lher/mod/SettingsActivity$39;-><init>(Lher/mod/SettingsActivity;)V

    move-object v2, p0

    move-object v3, p1

    move-object v4, v5

    invoke-direct/range {v2 .. v7}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    const-string v0, "\u0426\u0432\u0435\u0442 \u0440\u0430\u043c\u043a\u0438"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->addSubLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    const-string v7, "\u0417\u043e\u043b\u043e\u0442\u043e"

    const-string v8, "\u041c\u043e\u043d\u043e"

    const-string v2, "\u0410\u043a\u0446\u0435\u043d\u0442"

    const-string v3, "\u041b\u0430\u0439\u043c"

    const-string v4, "\u041e\u043a\u0435\u0430\u043d"

    const-string v5, "\u0411\u043b\u043e\u0441\u0441\u043e\u043c"

    const-string v6, "\u041c\u044f\u0442\u0430"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "frame_color"

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    new-instance v7, Lher/mod/SettingsActivity$40;

    invoke-direct {v7, p0}, Lher/mod/SettingsActivity$40;-><init>(Lher/mod/SettingsActivity;)V

    move-object v2, p0

    move-object v3, p1

    move-object v4, v5

    invoke-direct/range {v2 .. v7}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    iget-object v0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_14
    return-void
.end method

.method private renderSearchResults(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->renderProfileSection(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->renderThemeSection(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->renderFontsSection(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->renderStreaksSection(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->renderAyuSection(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->renderSystemSection(Ljava/lang/String;)V

    iget-object p1, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    if-ne p1, v0, :cond_0

    const-string p1, "\u041d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u043e"

    const-string v0, "\u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435: \u0438\u043a\u043e\u043d\u043a\u0430, \u043e\u0431\u043e\u0438, \u0441\u043d\u0435\u0433, \u043f\u043e\u0434\u0441\u0432\u0435\u0442\u043a\u0430, \u043a\u043e\u0442\u0438\u043a, \u0437\u043d\u0430\u0447\u043a\u0438, \u043c\u0443\u0437\u044b\u043a\u0430, \u0434\u043e\u043a"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object v0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private renderSectionDetail(Ljava/lang/String;)V
    .locals 2

    const-string v0, "store"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    new-instance v0, Lher/mod/SettingsActivity$22;

    invoke-direct {v0, p0}, Lher/mod/SettingsActivity$22;-><init>(Lher/mod/SettingsActivity;)V

    invoke-static {p0, p1, v0}, Lher/mod/HerAddonsStore;->populateStoreSection(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    const-string v0, "profile"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildHeroCard()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0, v1}, Lher/mod/SettingsActivity;->renderProfileSection(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v0, "theme"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildThemeSwatchPreviewCard()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0, v1}, Lher/mod/SettingsActivity;->renderThemeSection(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string v0, "fonts"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0, v1}, Lher/mod/SettingsActivity;->renderFontsSection(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const-string v0, "streaks"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {p0, v1}, Lher/mod/SettingsActivity;->renderStreaksSection(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    const-string v0, "ayu"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-direct {p0, v1}, Lher/mod/SettingsActivity;->renderAyuSection(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    const-string v0, "system"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-direct {p0, v1}, Lher/mod/SettingsActivity;->renderSystemSection(Ljava/lang/String;)V

    :cond_6
    :goto_0
    return-void
.end method

.method private renderStageImmediate(Z)V
    .locals 4

    iget-object v0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-direct {p0}, Lher/mod/SettingsActivity;->renderTabsStrip()V

    iget-object v0, p0, Lher/mod/SettingsActivity;->searchQuery:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lher/mod/SettingsActivity;->headerTitle:Landroid/widget/TextView;

    const-string v1, "\u041f\u043e\u0438\u0441\u043a"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lher/mod/SettingsActivity;->headerSub:Landroid/widget/TextView;

    iget-object v1, p0, Lher/mod/SettingsActivity;->searchQuery:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0417\u0430\u043f\u0440\u043e\u0441: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lher/mod/SettingsActivity;->searchQuery:Ljava/lang/String;

    invoke-direct {p0, v0}, Lher/mod/SettingsActivity;->renderSearchResults(Ljava/lang/String;)V

    if-eqz p1, :cond_1

    iget-object p1, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lher/mod/HerMotion;->change(Landroid/view/View;)V

    :cond_1
    return-void

    :cond_2
    iget-object p1, p0, Lher/mod/SettingsActivity;->currentSection:Ljava/lang/String;

    if-nez p1, :cond_3

    iget-object p1, p0, Lher/mod/SettingsActivity;->headerTitle:Landroid/widget/TextView;

    const-string v0, "HerMax"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lher/mod/SettingsActivity;->headerSub:Landroid/widget/TextView;

    iget-object v0, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget-object v0, v0, Lher/mod/HerTheme;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0412\u0435\u0440\u0441\u0438\u044f 2.7.1 \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lher/mod/SettingsActivity;->renderHomeHub()V

    iget-object p1, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lher/mod/HerMotion;->staggerChildren(Landroid/view/ViewGroup;)V

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lher/mod/SettingsActivity;->headerTitle:Landroid/widget/TextView;

    iget-object v0, p0, Lher/mod/SettingsActivity;->currentSection:Ljava/lang/String;

    invoke-static {v0}, Lher/mod/SettingsActivity;->sectionTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lher/mod/SettingsActivity;->headerSub:Landroid/widget/TextView;

    iget-object v0, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget-object v0, v0, Lher/mod/HerTheme;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HerMax 2.7.1 \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lher/mod/SettingsActivity;->currentSection:Ljava/lang/String;

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->renderSectionDetail(Ljava/lang/String;)V

    iget-object p1, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lher/mod/HerMotion;->staggerChildren(Landroid/view/ViewGroup;)V

    :goto_0
    return-void
.end method

.method private renderStreaksSection(Ljava/lang/String;)V
    .locals 9

    const-string v0, "\u043e\u0433\u043e\u043d\u044c\u043a\u0438 \u0441\u0435\u0440\u0438\u0438 1 \u043d\u0430 1 \u0437\u0430\u043c\u043e\u0440\u043e\u0437\u043a\u0430 \u0447\u0430\u0442\u044b \u043f\u043b\u0430\u0448\u043a\u0430 \u0444\u0438\u043b\u044c\u0442\u0440\u044b \u043f\u0430\u043f\u043a\u0438 \u0432\u0438\u0434\u0436\u0435\u0442"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->matchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u041e\u0433\u043e\u043d\u044c\u043a\u0438 1-\u043d\u0430-1 \u0438 \u0444\u0438\u043b\u044c\u0442\u0440\u044b \u0447\u0430\u0442\u043e\u0432"

    const-string v0, "\u0412\u0437\u0430\u0438\u043c\u043d\u044b\u0435 \u0441\u0435\u0440\u0438\u0438, \u0431\u044b\u0441\u0442\u0440\u044b\u0435 \u0447\u0438\u043f\u044b \u043f\u0430\u043f\u043e\u043a \u0438 \u0432\u0438\u0434\u0436\u0435\u0442 \u043d\u0430 \u0440\u0430\u0431\u043e\u0447\u0438\u0439 \u0441\u0442\u043e\u043b"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    nop

    const-string v0, "chat_filter_chips"

    const/4 v8, 0x1

    invoke-static {p0, v0, v8}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v6

    new-instance v7, Lher/mod/SettingsActivity$73;

    invoke-direct {v7, p0}, Lher/mod/SettingsActivity$73;-><init>(Lher/mod/SettingsActivity;)V

    const-string v3, "\u041f\u043e\u043b\u043e\u0441\u0430 \u0447\u0438\u043f\u043e\u0432-\u0444\u0438\u043b\u044c\u0442\u0440\u043e\u0432 \u043d\u0430\u0434 \u0447\u0430\u0442\u0430\u043c\u0438"

    const-string v4, "\u0412\u0441\u0435, \u041d\u0435\u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043d\u043d\u044b\u0435, \u041b\u0438\u0447\u043d\u044b\u0435, \u0413\u0440\u0443\u043f\u043f\u044b \u0438 \u041e\u0433\u043e\u043d\u044c\u043a\u0438 \u0441 \u043f\u0440\u0443\u0436\u0438\u043d\u043d\u044b\u043c \u0438\u043d\u0434\u0438\u043a\u0430\u0442\u043e\u0440\u043e\u043c"

    const-string v5, "chat_filter_chips"

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    nop

    const-string v0, "streaks_enabled"

    invoke-static {p0, v0, v8}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v6

    new-instance v7, Lher/mod/SettingsActivity$74;

    invoke-direct {v7, p0}, Lher/mod/SettingsActivity$74;-><init>(Lher/mod/SettingsActivity;)V

    const-string v3, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u043e\u0433\u043e\u043d\u044c\u043a\u0438 \u0432 \u043b\u0438\u0447\u043d\u044b\u0445 \u0447\u0430\u0442\u0430\u0445"

    const-string v4, "\u041f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0435\u0442 \u0441\u0435\u0440\u0438\u044e \u043f\u043e\u0441\u043b\u0435 3 \u0434\u043d\u0435\u0439 \u0432\u0437\u0430\u0438\u043c\u043d\u043e\u0439 \u043f\u0435\u0440\u0435\u043f\u0438\u0441\u043a\u0438"

    const-string v5, "streaks_enabled"

    invoke-direct/range {v1 .. v7}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    nop

    const-string v0, "show_streak_banner"

    invoke-static {p0, v0, v8}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v6

    new-instance v7, Lher/mod/SettingsActivity$75;

    invoke-direct {v7, p0}, Lher/mod/SettingsActivity$75;-><init>(Lher/mod/SettingsActivity;)V

    const-string v3, "\u041f\u043b\u0430\u0448\u043a\u0430 \u043e\u0433\u043e\u043d\u044c\u043a\u043e\u0432 \u0432 \u0441\u043f\u0438\u0441\u043a\u0435 \u0447\u0430\u0442\u043e\u0432"

    const-string v4, "\u041a\u043e\u043c\u043f\u0430\u043a\u0442\u043d\u044b\u0439 \u0431\u0430\u043d\u043d\u0435\u0440 \u043d\u0430\u0434 \u0441\u043f\u0438\u0441\u043a\u043e\u043c \u0434\u0438\u0430\u043b\u043e\u0433\u043e\u0432"

    const-string v5, "show_streak_banner"

    invoke-direct/range {v1 .. v7}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    invoke-static {p0}, Lher/mod/ModStreaksV2;->getFreezeCount(Landroid/content/Context;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0414\u043e\u0441\u0442\u0443\u043f\u043d\u043e \u0437\u0430\u043c\u043e\u0440\u043e\u0437\u043e\u043a \u043d\u0430 24 \u0447\u0430\u0441\u0430: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lher/mod/SettingsActivity$76;

    invoke-direct {v6, p0}, Lher/mod/SettingsActivity$76;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v3, 0xa

    const-string v4, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u0445\u0430\u0431 \u043e\u0433\u043e\u043d\u044c\u043a\u043e\u0432 \u0438 \u0437\u0430\u043c\u043e\u0440\u043e\u0437\u043a\u0438"

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    new-instance v6, Lher/mod/SettingsActivity$77;

    invoke-direct {v6, p0}, Lher/mod/SettingsActivity$77;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v3, 0x2d

    const-string v4, "\u0412\u0438\u0434\u0436\u0435\u0442 \u00abHerMax \u041e\u0433\u043e\u043d\u044c\u043a\u0438\u00bb \u043d\u0430 \u0433\u043b\u0430\u0432\u043d\u044b\u0439 \u044d\u043a\u0440\u0430\u043d"

    const-string v5, "\u0417\u0430\u0436\u043c\u0438\u0442\u0435 \u0440\u0430\u0431\u043e\u0447\u0438\u0439 \u0441\u0442\u043e\u043b \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430 Android \u2192 \u0412\u0438\u0434\u0436\u0435\u0442\u044b \u2192 MAX (HerMax \u041e\u0433\u043e\u043d\u044c\u043a\u0438)"

    invoke-direct/range {v1 .. v6}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private renderSystemSection(Ljava/lang/String;)V
    .locals 10

    const-string v0, "\u043f\u0430\u043d\u0435\u043b\u044c \u0434\u043e\u043a \u0432\u043a\u043b\u0430\u0434\u043a\u0438 \u0437\u0432\u043e\u043d\u043a\u0438 \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u044b \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0435\u043d\u0438\u0435 \u0441\u0435\u0442\u044c \u043f\u0440\u043e\u043a\u0441\u0438"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->matchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u041d\u0438\u0436\u043d\u044f\u044f \u043f\u0430\u043d\u0435\u043b\u044c \u0438 \u0437\u0432\u043e\u043d\u043a\u0438"

    const-string v1, "\u041a\u0430\u043f\u0441\u0443\u043b\u0430 M3, \u0432\u043a\u043b\u0430\u0434\u043a\u0438 \u0438 \u0437\u0430\u0449\u0438\u0442\u0430 \u043e\u0442 \u0441\u043b\u0443\u0447\u0430\u0439\u043d\u043e\u0433\u043e \u0432\u044b\u0437\u043e\u0432\u0430"

    invoke-direct {p0, v0, v1}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u0421\u0442\u0438\u043b\u044c \u043d\u0438\u0436\u043d\u0435\u0439 \u043f\u0430\u043d\u0435\u043b\u0438 (Dock)"

    invoke-direct {p0, v0, v1}, Lher/mod/SettingsActivity;->addSubLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    const-string v1, "\u041a\u0430\u043f\u0441\u0443\u043b\u0430 M3"

    const-string v2, "Liquid Glass"

    const-string v3, "\u0421\u0442\u0430\u043d\u0434\u0430\u0440\u0442"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {p0}, Lher/mod/ModPrefs;->getBarStyle(Landroid/content/Context;)I

    move-result v6

    new-instance v7, Lher/mod/SettingsActivity$89;

    invoke-direct {v7, p0}, Lher/mod/SettingsActivity$89;-><init>(Lher/mod/SettingsActivity;)V

    move-object v2, p0

    move-object v3, v0

    move-object v4, v5

    invoke-direct/range {v2 .. v7}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    nop

    const-string v1, "hide_calls_tab"

    const/4 v9, 0x0

    invoke-static {p0, v1, v9}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v7

    new-instance v8, Lher/mod/SettingsActivity$90;

    invoke-direct {v8, p0}, Lher/mod/SettingsActivity$90;-><init>(Lher/mod/SettingsActivity;)V

    const-string v4, "\u0421\u043a\u0440\u044b\u0442\u044c \u0432\u043a\u043b\u0430\u0434\u043a\u0443 \u00ab\u0417\u0432\u043e\u043d\u043a\u0438\u00bb"

    const-string v5, "\u0423\u0431\u0438\u0440\u0430\u0435\u0442 \u043b\u0438\u0448\u043d\u044e\u044e \u0432\u043a\u043b\u0430\u0434\u043a\u0443 \u0438\u0437 \u043d\u0438\u0436\u043d\u0435\u0439 \u043f\u0430\u043d\u0435\u043b\u0438"

    const-string v6, "hide_calls_tab"

    invoke-direct/range {v2 .. v8}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    invoke-direct {p0, v0}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    nop

    const-string v1, "hide_contacts_tab"

    invoke-static {p0, v1, v9}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v7

    new-instance v8, Lher/mod/SettingsActivity$91;

    invoke-direct {v8, p0}, Lher/mod/SettingsActivity$91;-><init>(Lher/mod/SettingsActivity;)V

    const-string v4, "\u0421\u043a\u0440\u044b\u0442\u044c \u0432\u043a\u043b\u0430\u0434\u043a\u0443 \u00ab\u041a\u043e\u043d\u0442\u0430\u043a\u0442\u044b\u00bb"

    const-string v5, "\u0414\u0435\u043b\u0430\u0435\u0442 \u0434\u043e\u043a \u043a\u043e\u043c\u043f\u0430\u043a\u0442\u043d\u0435\u0435"

    const-string v6, "hide_contacts_tab"

    invoke-direct/range {v2 .. v8}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    invoke-direct {p0, v0}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    nop

    const-string v1, "confirm_call"

    invoke-static {p0, v1, v9}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v7

    const-string v4, "\u041f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0430\u0442\u044c \u0438\u0441\u0445\u043e\u0434\u044f\u0449\u0438\u0439 \u0437\u0432\u043e\u043d\u043e\u043a"

    const-string v5, "\u0417\u0430\u0449\u0438\u0442\u0430 \u043e\u0442 \u0441\u043b\u0443\u0447\u0430\u0439\u043d\u043e\u0433\u043e \u043d\u0430\u0436\u0430\u0442\u0438\u044f \u0432 \u0447\u0430\u0442\u0435 \u0438 \u043f\u0440\u043e\u0444\u0438\u043b\u0435"

    const-string v6, "confirm_call"

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v8}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    invoke-direct {p0, v0}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    nop

    const-string v1, "hide_calls"

    invoke-static {p0, v1, v9}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v7

    new-instance v8, Lher/mod/SettingsActivity$92;

    invoke-direct {v8, p0}, Lher/mod/SettingsActivity$92;-><init>(Lher/mod/SettingsActivity;)V

    const-string v4, "\u0421\u043a\u0440\u044b\u0442\u044c \u043a\u043d\u043e\u043f\u043a\u0438 \u0437\u0432\u043e\u043d\u043a\u0430"

    const-string v5, "\u0423\u0431\u0438\u0440\u0430\u0435\u0442 \u043a\u043d\u043e\u043f\u043a\u0438 \u0432\u044b\u0437\u043e\u0432\u0430 \u0432\u043d\u0443\u0442\u0440\u0438 \u0447\u0430\u0442\u043e\u0432 \u0438 \u043f\u0440\u043e\u0444\u0438\u043b\u0435\u0439"

    const-string v6, "hide_calls"

    invoke-direct/range {v2 .. v8}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    iget-object v1, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    const-string v0, "\u0441\u0435\u0442\u044c \u043f\u0440\u043e\u043a\u0441\u0438 \u0437\u0432\u043e\u043d\u043a\u0438 \u0437\u0432\u0443\u043a \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f ota \u0441\u0430\u0439\u0442 herstore \u0431\u044d\u043a\u0430\u043f \u043a\u044d\u0448 \u0441\u0431\u0440\u043e\u0441 \u0430\u043d\u0438\u043c\u0430\u0446\u0438\u0438"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->matchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "\u0421\u0435\u0442\u044c, \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0438 \u0441\u0438\u0441\u0442\u0435\u043c\u0430"

    const-string v0, "\u0421\u0435\u0442\u0435\u0432\u043e\u0439 \u043e\u0431\u0445\u043e\u0434, OTA HerStore, \u0431\u044d\u043a\u0430\u043f \u0438 \u043e\u0447\u0438\u0441\u0442\u043a\u0430 \u043a\u044d\u0448\u0430"

    invoke-direct {p0, p1, v0}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    nop

    const-string v0, "bypass_vpn"

    const/4 v8, 0x1

    invoke-static {p0, v0, v8}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v6

    new-instance v7, Lher/mod/SettingsActivity$93;

    invoke-direct {v7, p0}, Lher/mod/SettingsActivity$93;-><init>(Lher/mod/SettingsActivity;)V

    const-string v3, "\u041e\u0431\u0445\u043e\u0434 \u043e\u0433\u0440\u0430\u043d\u0438\u0447\u0435\u043d\u0438\u0439 \u0441\u0435\u0442\u0438"

    const-string v4, "\u041e\u0442\u043a\u043b\u044e\u0447\u0430\u0435\u0442 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u0443\u044e \u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u043a\u0443 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0439 \u0438 \u0437\u0432\u043e\u043d\u043a\u043e\u0432 \u043f\u0440\u0438 \u043f\u0440\u043e\u043a\u0441\u0438-\u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f\u0445"

    const-string v5, "bypass_vpn"

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    nop

    invoke-static {p0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v6

    const-string v3, "\u042d\u043a\u043e-\u0440\u0435\u0436\u0438\u043c (\u0441\u043b\u0430\u0431\u044b\u0439 \u0442\u0435\u043b\u0435\u0444\u043e\u043d)"

    const-string v4, "\u041e\u0442\u043a\u043b\u044e\u0447\u0430\u0435\u0442 \u043b\u0438\u0448\u043d\u0438\u0435 spring-\u0430\u043d\u0438\u043c\u0430\u0446\u0438\u0438 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430"

    const-string v5, "reduce_anim"

    const/4 v7, 0x0

    invoke-direct/range {v1 .. v7}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    nop

    const-string v0, "auto_update"

    invoke-static {p0, v0, v8}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v6

    const-string v3, "\u0410\u0432\u0442\u043e\u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0439"

    const-string v4, "\u0418\u0441\u043a\u0430\u0442\u044c \u043d\u043e\u0432\u044b\u0435 \u0441\u0431\u043e\u0440\u043a\u0438 HerMax \u0447\u0435\u0440\u0435\u0437 HerStore"

    const-string v5, "auto_update"

    invoke-direct/range {v1 .. v7}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    nop

    invoke-static {}, Lher/mod/ModUpdater;->getDevicePrimaryAbi()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0422\u0435\u043a\u0443\u0449\u0430\u044f \u0441\u0431\u043e\u0440\u043a\u0430: HerMax v2.7.1 \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lher/mod/SettingsActivity$94;

    invoke-direct {v6, p0}, Lher/mod/SettingsActivity$94;-><init>(Lher/mod/SettingsActivity;)V

    const/4 v3, 0x6

    const-string v4, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0441\u0435\u0439\u0447\u0430\u0441"

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    new-instance v6, Lher/mod/SettingsActivity$95;

    invoke-direct {v6, p0}, Lher/mod/SettingsActivity$95;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v3, 0x8

    const-string v4, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c HerMax \u0432 HerStore"

    const-string v5, "\u041a\u0430\u0442\u0430\u043b\u043e\u0433, \u0437\u043d\u0430\u0447\u043a\u0438 \u0438 \u0441\u0432\u0435\u0436\u0438\u0435 \u0440\u0435\u043b\u0438\u0437\u044b"

    invoke-direct/range {v1 .. v6}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    new-instance v6, Lher/mod/SettingsActivity$96;

    invoke-direct {v6, p0}, Lher/mod/SettingsActivity$96;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v3, 0x16

    const-string v4, "\u042d\u043a\u0441\u043f\u043e\u0440\u0442 \u0438 \u0438\u043c\u043f\u043e\u0440\u0442 \u043a\u043e\u043d\u0444\u0438\u0433\u0443\u0440\u0430\u0446\u0438\u0438"

    const-string v5, "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0438\u043b\u0438 \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0447\u0435\u0440\u0435\u0437 \u0431\u0443\u0444\u0435\u0440 \u043e\u0431\u043c\u0435\u043d\u0430"

    invoke-direct/range {v1 .. v6}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    invoke-static {p0}, Lher/mod/ModCore;->measureCacheBytes(Landroid/content/Context;)J

    move-result-wide v0

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-float v0, v0

    const/high16 v1, 0x49800000    # 1048576.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "\u0417\u0430\u043d\u044f\u0442\u043e: %.1f \u041c\u0411"

    invoke-static {v2, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lher/mod/SettingsActivity$97;

    invoke-direct {v6, p0}, Lher/mod/SettingsActivity$97;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v3, 0x1e

    const-string v4, "\u041e\u0447\u0438\u0441\u0442\u0438\u0442\u044c \u043a\u044d\u0448 MAX"

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    new-instance v6, Lher/mod/SettingsActivity$98;

    invoke-direct {v6, p0}, Lher/mod/SettingsActivity$98;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v3, 0x22

    const-string v4, "\u041f\u0430\u0441\u0445\u0430\u043b\u043a\u0430 HerMax"

    const-string v5, "\u041f\u043e\u0433\u043b\u0430\u0434\u0438\u0442\u044c \u0442\u0430\u043b\u0438\u0441\u043c\u0430\u043d\u0430 \u043f\u0440\u043e\u0435\u043a\u0442\u0430"

    invoke-direct/range {v1 .. v6}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, p1}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    new-instance v6, Lher/mod/SettingsActivity$99;

    invoke-direct {v6, p0}, Lher/mod/SettingsActivity$99;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v3, 0x21

    const-string v4, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u0432\u0441\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 HerMax"

    const-string v5, "\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u043f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u044b \u043c\u043e\u0434\u0430 \u0432 \u0438\u0441\u0445\u043e\u0434\u043d\u043e\u0435 \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435"

    invoke-direct/range {v1 .. v6}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1
    return-void
.end method

.method private renderTabsStrip()V
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lher/mod/SettingsActivity;->tabsHost:Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v0, Lher/mod/SettingsActivity;->tabsHost:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v1, v0, Lher/mod/SettingsActivity;->searchQuery:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/16 v2, 0x8

    if-nez v1, :cond_1

    iget-object v1, v0, Lher/mod/SettingsActivity;->tabsHost:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    :cond_1
    iget-object v1, v0, Lher/mod/SettingsActivity;->tabsHost:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v3}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v8

    invoke-direct {v0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v9

    invoke-virtual {v4, v6, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v6, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->surfaceCard:I

    iget-object v7, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v8

    const/high16 v9, 0x41880000    # 17.0f

    invoke-direct {v0, v9}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v9

    int-to-float v9, v9

    invoke-static {v6, v7, v8, v9}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v13, "ayu"

    const-string v14, "system"

    const/4 v7, 0x0

    const-string v8, "store"

    const-string v9, "profile"

    const-string v10, "theme"

    const-string v11, "fonts"

    const-string v12, "streaks"

    filled-new-array/range {v7 .. v14}, [Ljava/lang/String;

    move-result-object v6

    const-string v13, "\u041f\u0440\u0438\u0432\u0430\u0442\u043d\u043e\u0441\u0442\u044c"

    const-string v14, "\u0421\u0438\u0441\u0442\u0435\u043c\u0430"

    const-string v7, "\u041e\u0431\u0437\u043e\u0440"

    const-string v8, "\u041a\u0430\u0442\u0430\u043b\u043e\u0433"

    const-string v9, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c"

    const-string v10, "\u0414\u0438\u0437\u0430\u0439\u043d"

    const-string v11, "\u0428\u0440\u0438\u0444\u0442\u044b"

    const-string v12, "\u041e\u0433\u043e\u043d\u044c\u043a\u0438"

    filled-new-array/range {v7 .. v14}, [Ljava/lang/String;

    move-result-object v7

    move v8, v3

    :goto_0
    const/4 v9, -0x2

    if-ge v8, v2, :cond_8

    aget-object v10, v6, v8

    const/4 v11, 0x1

    if-nez v10, :cond_2

    iget-object v12, v0, Lher/mod/SettingsActivity;->currentSection:Ljava/lang/String;

    if-eqz v12, :cond_3

    :cond_2
    if-eqz v10, :cond_4

    iget-object v12, v0, Lher/mod/SettingsActivity;->currentSection:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    :cond_3
    move v12, v11

    goto :goto_1

    :cond_4
    move v12, v3

    :goto_1
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v14, v7, v8

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v11, 0x41480000    # 12.5f

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v14, "sans-serif-medium"

    invoke-static {v14, v12}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v14, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    if-eqz v12, :cond_5

    iget v14, v14, Lher/mod/HerTheme;->onPrimaryAccent:I

    goto :goto_2

    :cond_5
    iget v14, v14, Lher/mod/HerTheme;->textSecondary:I

    :goto_2
    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x41400000    # 12.0f

    invoke-direct {v0, v14}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v15

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-direct {v0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    invoke-direct {v0, v14}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    invoke-virtual {v13, v15, v5, v14, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    nop

    if-eqz v12, :cond_6

    iget-object v2, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_3

    :cond_6
    move v2, v3

    :goto_3
    iget-object v5, v0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->primaryContainer:I

    invoke-direct {v0, v11}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    int-to-float v11, v11

    invoke-static {v2, v5, v3, v3, v11}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v13}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v2, Lher/mod/SettingsActivity$12;

    invoke-direct {v2, v0, v10}, Lher/mod/SettingsActivity$12;-><init>(Lher/mod/SettingsActivity;Ljava/lang/String;)V

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-lez v8, :cond_7

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v0, v5}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v9

    iput v9, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    goto :goto_4

    :cond_7
    const/high16 v5, 0x40800000    # 4.0f

    :goto_4
    invoke-virtual {v4, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v8, 0x1

    const/16 v2, 0x8

    goto/16 :goto_0

    :cond_8
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {v0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v5

    invoke-direct {v0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {v0, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-virtual {v2, v5, v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    iget-object v3, v0, Lher/mod/SettingsActivity;->tabsHost:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private renderThemeSection(Ljava/lang/String;)V
    .locals 20

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    const-string v0, "\u0438\u043a\u043e\u043d\u043a\u0430 \u043e\u0431\u043b\u043e\u0436\u043a\u0430 \u044f\u0440\u043b\u044b\u043a \u043e\u0431\u043e\u0438 \u0444\u043e\u043d \u0447\u0430\u0442 \u0441\u043d\u0435\u0433 \u0441\u043d\u0435\u0436\u0438\u043d\u043a\u0438 \u043f\u043e\u0434\u0441\u0432\u0435\u0442\u043a\u0430 \u0433\u0438\u0440\u043b\u044f\u043d\u0434\u0430 \u043d\u043e\u0432\u044b\u0439 \u0433\u043e\u0434 \u043a\u043e\u0442\u0438\u043a \u043a\u043e\u0442 \u043f\u0438\u0442\u043e\u043c\u0435\u0446 \u0432\u0445\u043e\u0434 \u043b\u043e\u0433\u0438\u043d \u043a\u0430\u0441\u0442\u043e\u043c \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u043f\u043e\u0437\u0438\u0446\u0438\u044f \u043e\u0441\u0442\u0440\u043e\u0432\u043e\u043a \u043d\u0430\u0431\u043e\u0440 \u043f\u0440\u0435\u0441\u0435\u0442 \u0438\u043d\u0435\u0439 \u0443\u0433\u043e\u043b\u044c\u043a\u0438 \u044d\u043a\u043e \u0444\u043e\u0440\u043c\u0430 \u0430\u0432\u0430\u0442\u0430\u0440 \u043a\u0440\u0443\u0433 \u0441\u043a\u0432\u0438\u0440\u043a\u043b \u043a\u043b\u0435\u0432\u0435\u0440 \u043f\u0435\u0447\u0435\u043d\u044c\u043a\u0430 \u0440\u043e\u043c\u0431 \u0441\u043e\u0442\u044b \u043b\u043e\u0430\u0434\u0435\u0440 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 expressive m3"

    invoke-direct {v7, v8, v0}, Lher/mod/SettingsActivity;->matchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const-string v9, "\u0421\u0442\u0438\u043b\u044c: "

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz v0, :cond_5

    const-string v0, "\u0412\u043d\u0435\u0448\u043d\u0438\u0439 \u0432\u0438\u0434, \u044d\u0444\u0444\u0435\u043a\u0442\u044b \u0438 \u0432\u0445\u043e\u0434"

    const-string v1, "\u041d\u0430\u0431\u043e\u0440\u044b \u0432 1 \u0442\u0430\u043f, \u0440\u0435\u0434\u0430\u043a\u0442\u043e\u0440 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0438, \u0433\u0438\u0440\u043b\u044f\u043d\u0434\u0430, \u0441\u043d\u0435\u0433, \u043e\u0431\u043e\u0438 \u0438 \u043a\u043e\u0442\u0438\u043a\u0438 2.0"

    invoke-direct {v7, v0, v1}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v12

    new-instance v5, Lher/mod/SettingsActivity$43;

    invoke-direct {v5, v7}, Lher/mod/SettingsActivity$43;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v2, 0xb

    const-string v3, "\u0410\u0442\u043c\u043e\u0441\u0444\u0435\u0440\u0430 \u0432 1 \u0442\u0430\u043f (5 \u043d\u0430\u0431\u043e\u0440\u043e\u0432)"

    const-string v4, "\u042d\u0434\u0438\u0441\u043e\u043d \u041a\u0430\u0444\u0435, \u0417\u0438\u043c\u0430 Her, \u041a\u0438\u0431\u0435\u0440 \u041b\u0430\u0432\u0430\u043d\u0434\u0430, \u0421\u043a\u0430\u043d\u0434\u0438 \u041d\u043e\u0447\u044c + \u043a\u043e\u0434 HMX2"

    move-object/from16 v0, p0

    move-object v1, v12

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    new-instance v5, Lher/mod/SettingsActivity$44;

    invoke-direct {v5, v7}, Lher/mod/SettingsActivity$44;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v2, 0xc

    const-string v3, "\u0420\u0435\u0434\u0430\u043a\u0442\u043e\u0440 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0438 (\u0447\u0442\u043e\u0431\u044b \u043d\u0435 \u043c\u0435\u0448\u0430\u043b\u043e)"

    const-string v4, "\u041e\u0442\u0441\u0442\u0443\u043f, \u0440\u0430\u0437\u043c\u0435\u0440 \u0438 \u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c \u043b\u0435\u043d\u0442\u044b, \u043e\u0441\u0442\u0440\u043e\u0432\u043a\u0430, \u043a\u043e\u0442\u0438\u043a\u0430, \u0443\u0433\u043e\u043b\u044c\u043a\u0438, \u0438\u043d\u0435\u0439 \u0438 60 \u0413\u0446"

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    nop

    invoke-static/range {p0 .. p0}, Lher/mod/HerAppIcons;->getCurrentLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0422\u0435\u043a\u0443\u0449\u0430\u044f: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 8 \u0430\u0434\u0430\u043f\u0442\u0438\u0432\u043d\u044b\u0445 \u043e\u0431\u043b\u043e\u0436\u0435\u043a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lher/mod/SettingsActivity$45;

    invoke-direct {v5, v7}, Lher/mod/SettingsActivity$45;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v2, 0x22

    const-string v3, "\u0418\u043a\u043e\u043d\u043a\u0430 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f"

    move-object/from16 v0, p0

    move-object v1, v12

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    nop

    invoke-static/range {p0 .. p0}, Lher/mod/HerAvatarShape;->getCurrentLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0421\u0435\u0439\u0447\u0430\u0441: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 \u043a\u0440\u0443\u0433, \u0441\u043a\u0432\u0438\u0440\u043a\u043b, \u0432\u043e\u043b\u043d\u044b, \u0441\u043e\u0442\u044b, \u043a\u043b\u0435\u0432\u0435\u0440, \u0440\u043e\u043c\u0431, \u043f\u0435\u0447\u0435\u043d\u044c\u043a\u0430"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lher/mod/SettingsActivity$46;

    invoke-direct {v5, v7}, Lher/mod/SettingsActivity$46;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v2, 0x29

    const-string v3, "\u0424\u043e\u0440\u043c\u0430 \u0430\u0432\u0430\u0442\u0430\u0440\u043e\u043a (M3 Expressive)"

    move-object/from16 v0, p0

    move-object v1, v12

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    sget-object v0, Lher/mod/HerExpressiveLoader;->STYLE_NAMES:[Ljava/lang/String;

    invoke-static/range {p0 .. p0}, Lher/mod/HerExpressiveLoader;->getStyle(Landroid/content/Context;)I

    move-result v1

    aget-object v0, v0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 \u043c\u043e\u0440\u0444\u0438\u043d\u0433 \u0444\u0438\u0433\u0443\u0440 m3.material.io"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lher/mod/SettingsActivity$47;

    invoke-direct {v5, v7}, Lher/mod/SettingsActivity$47;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v2, 0x21

    const-string v3, "\u0410\u043d\u0438\u043c\u0430\u0446\u0438\u044f \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438 (M3 Expressive)"

    move-object/from16 v0, p0

    move-object v1, v12

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-static/range {p0 .. p0}, Lher/mod/HerWallpaper;->getMode(Landroid/content/Context;)I

    move-result v0

    sget-object v1, Lher/mod/HerWallpaper;->MODE_LABELS:[Ljava/lang/String;

    sget-object v2, Lher/mod/HerWallpaper;->MODE_LABELS:[Ljava/lang/String;

    array-length v2, v2

    sub-int/2addr v2, v11

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aget-object v0, v1, v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 \u043f\u0430\u0440\u0430\u043b\u043b\u0430\u043a\u0441, \u0443\u0437\u043e\u0440, \u0437\u0430\u0442\u0435\u043c\u043d\u0435\u043d\u0438\u0435, \u0440\u0430\u0437\u043c\u044b\u0442\u0438\u0435 \u0438 \u0444\u043e\u0442\u043e"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lher/mod/SettingsActivity$48;

    invoke-direct {v5, v7}, Lher/mod/SettingsActivity$48;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v2, 0xb

    const-string v3, "\u041e\u0431\u043e\u0438 \u0447\u0430\u0442\u043e\u0432"

    move-object/from16 v0, p0

    move-object v1, v12

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    nop

    invoke-static/range {p0 .. p0}, Lher/mod/HerSceneFX;->isSnowEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u0412\u043a\u043b\u044e\u0447\u0451\u043d \u00b7 \u043f\u043b\u043e\u0442\u043d\u043e\u0441\u0442\u044c, \u0441\u043a\u043e\u0440\u043e\u0441\u0442\u044c, \u0444\u043e\u0440\u043c\u0430 \u0438 \u0437\u043e\u043d\u0430"

    goto :goto_0

    :cond_0
    const-string v0, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d \u00b7 \u0441\u043d\u0435\u0436\u0438\u043d\u043a\u0438 \u0432 \u043c\u0435\u043d\u044e \u0438 \u0447\u0430\u0442\u0430\u0445"

    :goto_0
    move-object v4, v0

    new-instance v5, Lher/mod/SettingsActivity$49;

    invoke-direct {v5, v7}, Lher/mod/SettingsActivity$49;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v2, 0x22

    const-string v3, "\u041f\u0440\u0438\u043d\u0443\u0434\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0439 \u0441\u043d\u0435\u0433"

    move-object/from16 v0, p0

    move-object v1, v12

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    nop

    invoke-static/range {p0 .. p0}, Lher/mod/HerSceneFX;->isGlowEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static/range {p0 .. p0}, Lher/mod/HerSceneFX;->isGarlandOn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const-string v0, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u0430 \u00b7 \u0441\u0432\u0435\u0442 \u0432 \u0447\u0430\u0442\u0430\u0445 \u0438 \u0433\u0438\u0440\u043b\u044f\u043d\u0434\u0430 \u0441\u0432\u0435\u0440\u0445\u0443"

    move-object v4, v0

    goto :goto_3

    :cond_2
    :goto_1
    invoke-static/range {p0 .. p0}, Lher/mod/HerSceneFX;->isGlowEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static/range {p0 .. p0}, Lher/mod/HerSceneFX;->getGlowHeight(Landroid/content/Context;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "% \u0447\u0430\u0442\u043e\u0432"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_3
    const-string v0, "4 \u0441\u0442\u0438\u043b\u044f \u042d\u0434\u0438\u0441\u043e\u043d/\u0420\u043e\u0441\u0430/\u0421\u043a\u0430\u043d\u0434\u0438/\u041b\u0430\u0432\u0430\u043d\u0434\u0430"

    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0412\u043a\u043b \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    :goto_3
    new-instance v5, Lher/mod/SettingsActivity$50;

    invoke-direct {v5, v7}, Lher/mod/SettingsActivity$50;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v2, 0xa

    const-string v3, "\u041d\u043e\u0432\u043e\u0433\u043e\u0434\u043d\u044f\u044f \u043f\u043e\u0434\u0441\u0432\u0435\u0442\u043a\u0430 \u0438 \u0433\u0438\u0440\u043b\u044f\u043d\u0434\u0430"

    move-object/from16 v0, p0

    move-object v1, v12

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    nop

    invoke-static/range {p0 .. p0}, Lher/mod/HerCatsOverlay;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static/range {p0 .. p0}, Lher/mod/HerCatsOverlay;->getLevel(Landroid/content/Context;)I

    move-result v0

    invoke-static/range {p0 .. p0}, Lher/mod/HerCatsOverlay;->getFriendshipTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Lher/mod/HerCatsOverlay;->getSkin(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Lv."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 \u0441\u043a\u0438\u043d: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    goto :goto_4

    :cond_4
    const-string v0, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u044b \u00b7 \u043f\u0440\u043e\u0433\u0443\u043b\u043a\u0438, \u0441\u043e\u043d, \u0430\u043a\u0441\u0435\u0441\u0441\u0443\u0430\u0440\u044b \u0438 \u043c\u0435\u043d\u044e"

    move-object v4, v0

    :goto_4
    new-instance v5, Lher/mod/SettingsActivity$51;

    invoke-direct {v5, v7}, Lher/mod/SettingsActivity$51;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v2, 0x23

    const-string v3, "\u041a\u043e\u0442\u0438\u043a\u0438 \u0432 \u0447\u0430\u0442\u0430\u0445 2.0"

    move-object/from16 v0, p0

    move-object v1, v12

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    nop

    invoke-static/range {p0 .. p0}, Lher/mod/HerLayoutEditor;->isIslandOn(Landroid/content/Context;)Z

    move-result v5

    new-instance v6, Lher/mod/SettingsActivity$52;

    invoke-direct {v6, v7}, Lher/mod/SettingsActivity$52;-><init>(Lher/mod/SettingsActivity;)V

    const-string v2, "\u041e\u0441\u0442\u0440\u043e\u0432\u043e\u043a \u00ab\u0421\u0435\u0439\u0447\u0430\u0441 \u0438\u0433\u0440\u0430\u0435\u0442\u00bb"

    const-string v3, "\u041f\u043b\u0430\u0432\u0430\u044e\u0449\u0438\u0439 \u043a\u043e\u043c\u043f\u0430\u043a\u0442\u043d\u044b\u0439 \u043f\u043b\u0435\u0435\u0440 \u0441\u0432\u0435\u0440\u0445\u0443 (\u043f\u043e\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u043c\u0435\u043d\u044f\u0435\u0442\u0441\u044f \u0432 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0435)"

    const-string v4, "her_island_enabled"

    invoke-direct/range {v0 .. v6}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    nop

    invoke-static/range {p0 .. p0}, Lher/mod/HerLoginCustom;->isEnabled(Landroid/content/Context;)Z

    move-result v5

    const-string v2, "\u041e\u0444\u043e\u0440\u043c\u043b\u0435\u043d\u0438\u0435 \u044d\u043a\u0440\u0430\u043d\u0430 \u0432\u0445\u043e\u0434\u0430"

    const-string v3, "\u0411\u044b\u0441\u0442\u0440\u044b\u0439 \u0432\u044b\u0431\u043e\u0440 \u0442\u0435\u043c\u044b, \u0441\u043d\u0435\u0433\u0430, \u0438\u043a\u043e\u043d\u043a\u0438 \u0438 \u043f\u043e\u0434\u0441\u043a\u0430\u0437\u043a\u0430 \u043f\u043e SMS \u0435\u0449\u0451 \u0434\u043e \u0430\u0432\u0442\u043e\u0440\u0438\u0437\u0430\u0446\u0438\u0438"

    const-string v4, "her_login_custom"

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    new-instance v5, Lher/mod/SettingsActivity$53;

    invoke-direct {v5, v7}, Lher/mod/SettingsActivity$53;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v2, 0x22

    const-string v3, "\u0427\u0442\u043e \u043d\u043e\u0432\u043e\u0433\u043e \u0432 HerMax 2.7"

    const-string v4, "\u041f\u043e\u043a\u0430\u0437\u0430\u0442\u044c \u0438\u043d\u0442\u0435\u0440\u0430\u043a\u0442\u0438\u0432\u043d\u044b\u0439 \u043e\u0431\u0437\u043e\u0440 \u0432\u0441\u0435\u0445 \u043d\u043e\u0432\u044b\u0445 \u0444\u0443\u043d\u043a\u0446\u0438\u0439"

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    iget-object v0, v7, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_5
    const-string v0, "\u0440\u0435\u0436\u0438\u043c \u0442\u0451\u043c\u043d\u0430\u044f \u0441\u0432\u0435\u0442\u043b\u0430\u044f amoled \u0442\u0435\u043c\u0430 \u043f\u043e\u043b\u044f\u0440\u043d\u043e\u0441\u0442\u044c"

    invoke-direct {v7, v8, v0}, Lher/mod/SettingsActivity;->matchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v6, 0x4

    if-eqz v0, :cond_8

    const-string v0, "\u0420\u0435\u0436\u0438\u043c \u043f\u043e\u0432\u0435\u0440\u0445\u043d\u043e\u0441\u0442\u0438"

    const-string v1, "\u0421\u0432\u0435\u0442\u043b\u044b\u0439 \u043a\u0440\u0435\u043c, Pixel Dark \u0438\u043b\u0438 \u0447\u0438\u0441\u0442\u044b\u0439 \u0447\u0451\u0440\u043d\u044b\u0439 AMOLED"

    invoke-direct {v7, v0, v1}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v12

    const-string v0, "light"

    const-string v1, "amoled"

    const-string v2, "auto"

    const-string v3, "dark"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u0421\u0432\u0435\u0442\u043b\u0430\u044f"

    const-string v2, "AMOLED"

    const-string v3, "\u0410\u0432\u0442\u043e"

    const-string v4, "\u0422\u0451\u043c\u043d\u0430\u044f"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v3

    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->getPolarityMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    nop

    move v2, v10

    move v4, v2

    :goto_5
    if-ge v2, v6, :cond_7

    aget-object v5, v0, v2

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    move v4, v2

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_7
    new-instance v5, Lher/mod/SettingsActivity$54;

    invoke-direct {v5, v7, v0}, Lher/mod/SettingsActivity$54;-><init>(Lher/mod/SettingsActivity;[Ljava/lang/String;)V

    move-object/from16 v0, p0

    move-object v1, v12

    move-object v2, v3

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    new-instance v5, Lher/mod/SettingsActivity$55;

    invoke-direct {v5, v7}, Lher/mod/SettingsActivity$55;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v2, 0xb

    const-string v3, "\u0417\u0430\u0434\u0430\u0442\u044c \u0441\u0432\u043e\u0439 Monet HEX \u0446\u0432\u0435\u0442"

    const-string v4, "\u0413\u0435\u043d\u0435\u0440\u0438\u0440\u0443\u0435\u0442 \u043d\u0435\u0439\u0442\u0440\u0430\u043b\u044c\u043d\u044b\u0435 \u043f\u043e\u0432\u0435\u0440\u0445\u043d\u043e\u0441\u0442\u0438 \u0438 \u0430\u043a\u0446\u0435\u043d\u0442 \u0438\u0437 \u043e\u0434\u043d\u043e\u0433\u043e \u0446\u0432\u0435\u0442\u0430"

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    new-instance v5, Lher/mod/SettingsActivity$56;

    invoke-direct {v5, v7}, Lher/mod/SettingsActivity$56;-><init>(Lher/mod/SettingsActivity;)V

    const/16 v2, 0x2b

    const-string v3, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f \u0441\u0432\u043e\u0438\u043c \u0441\u0442\u0438\u043b\u0435\u043c (hermax://theme)"

    const-string v4, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u0433\u043e\u0442\u043e\u0432\u0443\u044e \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u0432\u0430\u0448\u0443 \u0442\u0435\u043c\u0443, \u043f\u0443\u0437\u044b\u0440\u0438 \u0438 \u0440\u0430\u043c\u043a\u0443 \u0434\u0440\u0443\u0433\u0443"

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addActionRow(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    iget-object v0, v7, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_8
    const-string v0, "\u043f\u0443\u0437\u044b\u0440\u0438 bubble studio \u0447\u0430\u0442 liquid glass \u043f\u043e\u043b\u0435 \u0432\u0432\u043e\u0434\u0430 \u0448\u0430\u043f\u043a\u0430 \u0445\u0432\u043e\u0441\u0442\u0438\u043a\u0438 \u0433\u0440\u0430\u0434\u0438\u0435\u043d\u0442 aurora"

    invoke-direct {v7, v8, v0}, Lher/mod/SettingsActivity;->matchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "Bubble Studio \u0438 Liquid Glass \u0432 \u0447\u0430\u0442\u0435"

    const-string v1, "\u0416\u0438\u0432\u0430\u044f \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430 \u043f\u0443\u0437\u044b\u0440\u0435\u0439 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0439, \u043a\u0430\u043f\u0441\u0443\u043b\u044b \u0432\u0432\u043e\u0434\u0430 \u0438 \u0448\u0430\u043f\u043a\u0438"

    invoke-direct {v7, v0, v1}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v13

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {v7, v1}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {v7, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    invoke-direct {v7, v1}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v1

    invoke-direct {v7, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v1, v7, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->bgCanvas:I

    iget-object v2, v7, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v3

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {v7, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-static {v1, v2, v3, v4}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v1, "bubble_radius_dp"

    const/16 v2, 0x12

    invoke-static {v7, v1, v2}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    const-string v2, "bubble_style"

    invoke-static {v7, v2, v10}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    const-string v2, "bubble_tails"

    invoke-static {v7, v2, v11}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v14

    int-to-float v2, v1

    invoke-direct {v7, v2}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    if-eqz v14, :cond_9

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {v7, v3}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    goto :goto_6

    :cond_9
    move v3, v2

    :goto_6
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v15, "\u041f\u0440\u0438\u0432\u0435\u0442! \u041e\u0446\u0435\u043d\u0438 \u043d\u043e\u0432\u044b\u0435 \u0441\u0442\u0435\u043a\u043b\u044f\u043d\u043d\u044b\u0435 \u043f\u0443\u0437\u044b\u0440\u0438"

    invoke-virtual {v5, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v15, v7, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v15, v15, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v5, v15}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v15, 0x41580000    # 13.5f

    invoke-virtual {v5, v15}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v15, 0x41500000    # 13.0f

    invoke-direct {v7, v15}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v12

    const/high16 v6, 0x41100000    # 9.0f

    invoke-direct {v7, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    invoke-direct {v7, v15}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v10

    invoke-direct {v7, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v15

    invoke-virtual {v5, v12, v11, v10, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v10}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget-object v11, v7, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v11, v11, Lher/mod/HerTheme;->surfaceElevated:I

    invoke-virtual {v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v11, 0x8

    new-array v12, v11, [F

    const/4 v15, 0x0

    aput v2, v12, v15

    const/4 v15, 0x1

    aput v2, v12, v15

    const/4 v15, 0x2

    aput v2, v12, v15

    const/4 v11, 0x3

    aput v2, v12, v11

    const/16 v17, 0x4

    aput v2, v12, v17

    const/16 v18, 0x5

    aput v2, v12, v18

    const/16 v16, 0x6

    aput v3, v12, v16

    const/16 v19, 0x7

    aput v3, v12, v19

    invoke-virtual {v10, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v12

    iget-object v11, v7, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v11, v11, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-virtual {v10, v12, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v5}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    const/4 v10, 0x1

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setClickable(Z)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v10, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const v12, 0x800003

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/high16 v12, 0x41000000    # 8.0f

    invoke-direct {v7, v12}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {v4}, Lher/mod/ModGlass;->bubbleStyleName(I)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u00b7 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, "dp"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v7, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41580000    # 13.5f

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-direct {v7, v1}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v9

    invoke-direct {v7, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v10

    invoke-direct {v7, v1}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v1

    invoke-direct {v7, v6}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v6

    invoke-virtual {v5, v9, v10, v1, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    if-ne v4, v15, :cond_a

    iget-object v1, v7, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->primaryAccent:I

    const v6, -0xb03c09

    const v9, 0x3ec28f5c    # 0.38f

    invoke-static {v1, v6, v9}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v1

    goto :goto_8

    :cond_a
    iget-object v1, v7, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->primaryAccent:I

    iget-object v6, v7, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->primaryContainer:I

    if-nez v4, :cond_b

    const/4 v9, 0x0

    goto :goto_7

    :cond_b
    const v9, 0x3e99999a    # 0.3f

    :goto_7
    invoke-static {v1, v6, v9}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v1

    :goto_8
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget-object v10, v7, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v10, v10, Lher/mod/HerTheme;->primaryAccent:I

    filled-new-array {v10, v1}, [I

    move-result-object v1

    invoke-direct {v6, v9, v1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v1, 0x8

    new-array v1, v1, [F

    const/4 v9, 0x0

    aput v2, v1, v9

    const/4 v9, 0x1

    aput v2, v1, v9

    aput v2, v1, v15

    const/4 v9, 0x3

    aput v2, v1, v9

    const/4 v10, 0x4

    aput v3, v1, v10

    aput v3, v1, v18

    const/4 v3, 0x6

    aput v2, v1, v3

    aput v2, v1, v19

    invoke-virtual {v6, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    if-ne v4, v9, :cond_c

    invoke-direct/range {p0 .. p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v1

    const v2, 0x66ffffff

    invoke-virtual {v6, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_c
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v5}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    const/4 v1, 0x1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setClickable(Z)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const v3, 0x800005

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v0, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {v7, v12}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v13, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u0428\u0435\u0439\u0434\u0435\u0440 \u0438\u0441\u0445\u043e\u0434\u044f\u0449\u0438\u0445 \u043f\u0443\u0437\u044b\u0440\u0435\u0439"

    invoke-direct {v7, v13, v0}, Lher/mod/SettingsActivity;->addSubLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    const-string v0, "Aurora"

    const-string v1, "Liquid Glass"

    const-string v2, "\u041a\u043b\u0430\u0441\u0441\u0438\u043a\u0430"

    const-string v3, "Tonal"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lher/mod/SettingsActivity$57;

    invoke-direct {v5, v7}, Lher/mod/SettingsActivity$57;-><init>(Lher/mod/SettingsActivity;)V

    move-object/from16 v0, p0

    move-object v1, v13

    move-object v2, v3

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    new-instance v6, Lher/mod/SettingsActivity$58;

    invoke-direct {v6, v7}, Lher/mod/SettingsActivity$58;-><init>(Lher/mod/SettingsActivity;)V

    const-string v2, "\u0425\u0432\u043e\u0441\u0442\u0438\u043a\u0438 \u0443 \u043f\u0443\u0437\u044b\u0440\u0435\u0439 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0439"

    const-string v3, "\u041e\u0441\u0442\u0440\u044b\u0439 \u0443\u0433\u043e\u043b\u043e\u043a \u0441\u043e \u0441\u0442\u043e\u0440\u043e\u043d\u044b \u0430\u0432\u0442\u043e\u0440\u0430 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f"

    const-string v4, "bubble_tails"

    move v5, v14

    invoke-direct/range {v0 .. v6}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    nop

    const-string v0, "chat_liquid_input"

    const/4 v1, 0x1

    invoke-static {v7, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v5

    new-instance v6, Lher/mod/SettingsActivity$59;

    invoke-direct {v6, v7}, Lher/mod/SettingsActivity$59;-><init>(Lher/mod/SettingsActivity;)V

    const-string v2, "\u041f\u0430\u0440\u044f\u0449\u0430\u044f \u043a\u0430\u043f\u0441\u0443\u043b\u0430 \u0432\u0432\u043e\u0434\u0430 Liquid Glass"

    const-string v3, "\u041e\u0442\u0434\u0435\u043b\u0451\u043d\u043d\u043e\u0435 \u0441\u0442\u0435\u043a\u043b\u044f\u043d\u043d\u043e\u0435 \u043f\u043e\u043b\u0435 \u043d\u0430\u0431\u043e\u0440\u0430 \u0442\u0435\u043a\u0441\u0442\u0430 \u0441 \u043f\u043e\u0434\u0441\u0432\u0435\u0442\u043a\u043e\u0439 \u0444\u043e\u043a\u0443\u0441\u0430"

    const-string v4, "chat_liquid_input"

    move-object/from16 v0, p0

    move-object v1, v13

    invoke-direct/range {v0 .. v6}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    nop

    const-string v0, "chat_liquid_header"

    const/4 v1, 0x1

    invoke-static {v7, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v5

    new-instance v6, Lher/mod/SettingsActivity$60;

    invoke-direct {v6, v7}, Lher/mod/SettingsActivity$60;-><init>(Lher/mod/SettingsActivity;)V

    const-string v2, "\u041c\u0430\u0442\u043e\u0432\u0430\u044f \u0448\u0430\u043f\u043a\u0430 \u0434\u0438\u0430\u043b\u043e\u0433\u0430"

    const-string v3, "\u041f\u043e\u043b\u0443\u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u0430\u044f \u0432\u0435\u0440\u0445\u043d\u044f\u044f \u043f\u0430\u043d\u0435\u043b\u044c \u0432\u043d\u0443\u0442\u0440\u0438 \u043e\u0442\u043a\u0440\u044b\u0442\u043e\u0433\u043e \u0447\u0430\u0442\u0430"

    const-string v4, "chat_liquid_header"

    move-object/from16 v0, p0

    move-object v1, v13

    invoke-direct/range {v0 .. v6}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    iget-object v0, v7, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_d
    const-string v0, "\u0441\u0442\u0435\u043a\u043b\u043e total glass \u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c \u0441\u043a\u0440\u0443\u0433\u043b\u0435\u043d\u0438\u0435 \u043f\u0443\u0437\u044b\u0440\u0438 \u043c\u0430\u0441\u0448\u0442\u0430\u0431 ui zoom"

    invoke-direct {v7, v8, v0}, Lher/mod/SettingsActivity;->matchesQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string v0, "\u0421\u0442\u0435\u043a\u043b\u043e, \u0433\u0435\u043e\u043c\u0435\u0442\u0440\u0438\u044f \u0438 \u043c\u0430\u0441\u0448\u0442\u0430\u0431"

    const-string v1, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430 \u043a\u0430\u0440\u0442\u043e\u0447\u0435\u043a, \u043f\u0443\u0437\u044b\u0440\u0435\u0439 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0439 \u0438 UI Zoom"

    invoke-direct {v7, v0, v1}, Lher/mod/SettingsActivity;->makeGroupCard(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v8

    nop

    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->isTotalGlass(Landroid/content/Context;)Z

    move-result v5

    new-instance v6, Lher/mod/SettingsActivity$61;

    invoke-direct {v6, v7}, Lher/mod/SettingsActivity$61;-><init>(Lher/mod/SettingsActivity;)V

    const-string v2, "\u0420\u0435\u0436\u0438\u043c Total Glass"

    const-string v3, "\u041f\u043e\u043b\u0443\u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u044b\u0435 \u043e\u0431\u0432\u043e\u0434\u043a\u0438 \u0432 \u0441\u0442\u0438\u043b\u0435 Liquid Glass"

    const-string v4, "total_glass"

    move-object/from16 v0, p0

    move-object v1, v8

    invoke-direct/range {v0 .. v6}, Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V

    invoke-direct {v7, v8}, Lher/mod/SettingsActivity;->addGroupDivider(Landroid/widget/LinearLayout;)V

    const-string v0, "\u041f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c \u043f\u0430\u043d\u0435\u043b\u0435\u0439"

    invoke-direct {v7, v8, v0}, Lher/mod/SettingsActivity;->addSubLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    const/16 v0, 0xe1

    const/16 v1, 0xff

    const/16 v2, 0x9b

    const/16 v3, 0xc3

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    const-string v1, "88%"

    const-string v2, "100%"

    const-string v3, "60%"

    const-string v4, "76%"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v3

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0, v1}, Lher/mod/SettingsActivity;->closestIdx([II)I

    move-result v4

    new-instance v5, Lher/mod/SettingsActivity$62;

    invoke-direct {v5, v7, v0}, Lher/mod/SettingsActivity$62;-><init>(Lher/mod/SettingsActivity;[I)V

    move-object/from16 v0, p0

    move-object v1, v8

    move-object v2, v3

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    const-string v0, "\u0421\u043a\u0440\u0443\u0433\u043b\u0435\u043d\u0438\u0435 \u043f\u0443\u0437\u044b\u0440\u0435\u0439 \u0447\u0430\u0442\u0430"

    invoke-direct {v7, v8, v0}, Lher/mod/SettingsActivity;->addSubLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    const/16 v0, 0x14

    const/16 v1, 0x1a

    const/16 v2, 0xa

    const/16 v3, 0x10

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    const-string v1, "20dp"

    const-string v2, "26dp"

    const-string v3, "10dp"

    const-string v4, "16dp"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v3

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getBubbleRadiusDp(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0, v1}, Lher/mod/SettingsActivity;->closestIdx([II)I

    move-result v4

    new-instance v5, Lher/mod/SettingsActivity$63;

    invoke-direct {v5, v7, v0}, Lher/mod/SettingsActivity$63;-><init>(Lher/mod/SettingsActivity;[I)V

    move-object/from16 v0, p0

    move-object v1, v8

    move-object v2, v3

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    const-string v0, "\u041c\u0430\u0441\u0448\u0442\u0430\u0431 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430 (UI Zoom)"

    invoke-direct {v7, v8, v0}, Lher/mod/SettingsActivity;->addSubLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    const-string v5, "115%"

    const-string v6, "125%"

    const-string v1, "85%"

    const-string v2, "92%"

    const-string v3, "100%"

    const-string v4, "108%"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v3

    invoke-static/range {p0 .. p0}, Lher/mod/ModZoom;->getZoomPercent(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0, v1}, Lher/mod/SettingsActivity;->closestIdx([II)I

    move-result v4

    new-instance v5, Lher/mod/SettingsActivity$64;

    invoke-direct {v5, v7, v0}, Lher/mod/SettingsActivity$64;-><init>(Lher/mod/SettingsActivity;[I)V

    move-object/from16 v0, p0

    move-object v1, v8

    move-object v2, v3

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    const-string v0, "\u041f\u043b\u043e\u0442\u043d\u043e\u0441\u0442\u044c \u043e\u0442\u0441\u0442\u0443\u043f\u043e\u0432 \u0432 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0435"

    invoke-direct {v7, v8, v0}, Lher/mod/SettingsActivity;->addSubLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    const-string v0, "\u0423\u044e\u0442\u043d\u044b\u0435"

    const-string v1, "\u041a\u043e\u043c\u043f\u0430\u043a\u0442\u043d\u044b\u0435"

    const-string v2, "\u041e\u0431\u044b\u0447\u043d\u044b\u0435"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v3

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getPaddingMode(Landroid/content/Context;)I

    move-result v4

    new-instance v5, Lher/mod/SettingsActivity$65;

    invoke-direct {v5, v7}, Lher/mod/SettingsActivity$65;-><init>(Lher/mod/SettingsActivity;)V

    move-object/from16 v0, p0

    move-object v1, v8

    move-object v2, v3

    invoke-direct/range {v0 .. v5}, Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V

    iget-object v0, v7, Lher/mod/SettingsActivity;->stageHost:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_e
    return-void

    nop

    :array_0
    .array-data 4
        0x55
        0x5c
        0x64
        0x6c
        0x73
        0x7d
    .end array-data
.end method

.method private restackIslandChildren(Landroid/widget/LinearLayout;)V
    .locals 13

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_0

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v6, 0x7f610099

    invoke-virtual {v4, v6}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    move v1, v2

    :goto_1
    if-ge v1, p1, :cond_4

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    iget-object v4, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v5, v4, Lher/mod/HerTheme;->surfaceCard:I

    iget-object v4, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    iget v6, v4, Lher/mod/HerTheme;->primaryContainer:I

    invoke-direct {p0}, Lher/mod/SettingsActivity;->cardStroke()I

    move-result v7

    invoke-direct {p0}, Lher/mod/SettingsActivity;->hairlinePx()I

    move-result v8

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    int-to-float v11, v4

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    int-to-float v12, v4

    move-object v4, v3

    move v9, v1

    move v10, p1

    invoke-static/range {v4 .. v12}, Lher/mod/HerShapes;->applyExpressiveIslandRow(Landroid/view/View;IIIIIIFF)Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    instance-of v4, v3, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v4, :cond_3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    add-int/lit8 v4, p1, -0x1

    if-ge v1, v4, :cond_2

    const/high16 v4, 0x40200000    # 2.5f

    invoke-direct {p0, v4}, Lher/mod/SettingsActivity;->dp(F)I

    move-result v4

    goto :goto_2

    :cond_2
    move v4, v2

    :goto_2
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    return-void
.end method

.method private restartAppNow()V
    .locals 2

    :try_start_0
    invoke-virtual {p0}, Lher/mod/SettingsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lher/mod/SettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    const v1, 0x10008000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lher/mod/SettingsActivity;->startActivity(Landroid/content/Intent;)V

    :cond_0
    invoke-virtual {p0}, Lher/mod/SettingsActivity;->finish()V

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exit(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lher/mod/SettingsActivity;->finish()V

    :goto_0
    return-void
.end method

.method private restyleKeepingScroll()V
    .locals 1

    iget-object v0, p0, Lher/mod/SettingsActivity;->mainScroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/SettingsActivity;->mainScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput v0, p0, Lher/mod/SettingsActivity;->savedScrollY:I

    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildShell()V

    return-void
.end method

.method private static sectionTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "store"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "\u041a\u0430\u0442\u0430\u043b\u043e\u0433 HerStore"

    return-object p0

    :cond_0
    const-string v0, "profile"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u0438 \u0437\u043d\u0430\u0447\u043a\u0438"

    return-object p0

    :cond_1
    const-string v0, "theme"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "\u0422\u0435\u043c\u044b \u0438 \u043f\u0430\u043b\u0438\u0442\u0440\u0430"

    return-object p0

    :cond_2
    const-string v0, "fonts"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "\u0428\u0440\u0438\u0444\u0442\u044b"

    return-object p0

    :cond_3
    const-string v0, "streaks"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "\u041e\u0433\u043e\u043d\u044c\u043a\u0438 1-\u043d\u0430-1"

    return-object p0

    :cond_4
    const-string v0, "ayu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    const-string p0, "\u041f\u0440\u0438\u0432\u0430\u0442\u043d\u043e\u0441\u0442\u044c \u0438 Ayu"

    return-object p0

    :cond_5
    const-string p0, "\u041f\u0430\u043d\u0435\u043b\u044c \u0438 \u0441\u0438\u0441\u0442\u0435\u043c\u0430"

    return-object p0
.end method

.method private showBackupSheet()V
    .locals 10

    invoke-direct {p0}, Lher/mod/SettingsActivity;->exportConfigJson()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v1, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    const-string v2, "JSON \u043a\u043e\u043d\u0444\u0438\u0433\u0443\u0440\u0430\u0446\u0438\u0438"

    invoke-static {p0, v1, v2, v0}, Lher/mod/HerSheet;->makeMaterialInput(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v2, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    new-instance v7, Lher/mod/SettingsActivity$102;

    invoke-direct {v7, p0, v1}, Lher/mod/SettingsActivity$102;-><init>(Lher/mod/SettingsActivity;Landroid/widget/EditText;)V

    new-instance v9, Lher/mod/SettingsActivity$103;

    invoke-direct {v9, p0, v0}, Lher/mod/SettingsActivity$103;-><init>(Lher/mod/SettingsActivity;Ljava/lang/String;)V

    const-string v3, "\u0411\u044d\u043a\u0430\u043f \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a"

    const-string v4, "\u0421\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 JSON \u0438\u043b\u0438 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d\u043d\u0443\u044e \u043a\u043e\u043d\u0444\u0438\u0433\u0443\u0440\u0430\u0446\u0438\u044e \u043d\u0438\u0436\u0435"

    const-string v6, "\u0418\u043c\u043f\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u0430\u0442\u044c JSON"

    const-string v8, "\u041a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043c\u043e\u0439 JSON"

    move-object v1, p0

    invoke-static/range {v1 .. v9}, Lher/mod/HerSheet;->showBottomSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/app/Dialog;

    return-void
.end method

.method private showCustomMonetPickerSheet()V
    .locals 11

    invoke-static {p0}, Lher/mod/HerTheme;->getCustomSeed(Landroid/content/Context;)I

    move-result v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const v2, 0xffffff

    and-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "#%06X"

    invoke-static {v1, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    iget-object v4, p0, Lher/mod/SettingsActivity;->theme:Lher/mod/HerTheme;

    new-instance v10, Lher/mod/SettingsActivity$42;

    invoke-direct {v10, p0}, Lher/mod/SettingsActivity$42;-><init>(Lher/mod/SettingsActivity;)V

    const-string v5, "\u0421\u0432\u043e\u0439 \u0446\u0432\u0435\u0442 Monet (RGB HEX)"

    const-string v6, "\u0423\u043a\u0430\u0436\u0438\u0442\u0435 HEX-\u0446\u0432\u0435\u0442, \u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 #CBE96B (Lime), #F2B8B5 (Blossom) \u0438\u043b\u0438 #64B5F6"

    const-string v7, "#RRGGBB"

    const-string v9, "\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c"

    move-object v3, p0

    invoke-static/range {v3 .. v10}, Lher/mod/HerSheet;->showInputSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lher/mod/HerSheet$OnTextSubmitListener;)Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_b

    if-eqz p3, :cond_b

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_0

    goto/16 :goto_6

    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    const/16 p3, 0x1005

    const/4 v0, 0x0

    if-ne p1, p3, :cond_6

    :try_start_0
    invoke-virtual {p0}, Lher/mod/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-boolean p2, p0, Lher/mod/SettingsActivity;->fontImportForNickOnly:Z

    if-nez p2, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    move p2, v0

    :goto_0
    invoke-static {p0, p1, p2}, Lher/mod/ModFonts;->importFontFromStream(Landroid/content/Context;Ljava/io/InputStream;Z)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-boolean p2, p0, Lher/mod/SettingsActivity;->fontImportForNickOnly:Z

    const/4 p3, 0x4

    if-eqz p2, :cond_2

    const-string p2, "nick_style"

    invoke-static {p0, p2, p3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    goto :goto_1

    :cond_2
    const-string p2, "font_preset"

    invoke-static {p0, p2, p3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :goto_1
    invoke-static {}, Lher/mod/ModFonts;->invalidateCache()V

    invoke-direct {p0}, Lher/mod/SettingsActivity;->markNeedsRestart()V

    const-string p2, "\u0428\u0440\u0438\u0444\u0442 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d"

    invoke-static {p0, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    invoke-direct {p0}, Lher/mod/SettingsActivity;->restyleKeepingScroll()V

    goto :goto_2

    :cond_3
    const-string p2, "\u041d\u0435\u0432\u0435\u0440\u043d\u044b\u0439 .ttf / .otf \u0444\u0430\u0439\u043b"

    invoke-static {p0, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_2
    if-eqz p1, :cond_5

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    :catchall_0
    move-exception p2

    if-eqz p1, :cond_4

    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_3
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    const-string p1, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0447\u0442\u0435\u043d\u0438\u044f \u0448\u0440\u0438\u0444\u0442\u0430"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_5
    :goto_4
    goto :goto_5

    :cond_6
    const/16 p3, 0x1006

    if-ne p1, p3, :cond_8

    invoke-static {p0, p2}, Lher/mod/ModMusic;->importTrack(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-direct {p0}, Lher/mod/SettingsActivity;->markNeedsRestart()V

    const-string p1, "\u0422\u0440\u0435\u043a \u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u044c"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    invoke-direct {p0}, Lher/mod/SettingsActivity;->restyleKeepingScroll()V

    goto :goto_5

    :cond_7
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0438\u043c\u043f\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0430\u0443\u0434\u0438\u043e"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_5

    :cond_8
    const/16 p3, 0x1007

    if-ne p1, p3, :cond_a

    invoke-static {p0, p2}, Lher/mod/HerWallpaper;->importCustomWallpaper(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p1, "\u041e\u0431\u043e\u0438 \u0447\u0430\u0442\u043e\u0432 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u044b"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    invoke-direct {p0}, Lher/mod/SettingsActivity;->restyleKeepingScroll()V

    goto :goto_5

    :cond_9
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0438\u0437\u043e\u0431\u0440\u0430\u0436\u0435\u043d\u0438\u0435"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_a
    :goto_5
    return-void

    :cond_b
    :goto_6
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    iget-object v0, p0, Lher/mod/SettingsActivity;->searchQuery:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lher/mod/SettingsActivity;->searchInput:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_0
    iget-object v0, p0, Lher/mod/SettingsActivity;->currentSection:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lher/mod/SettingsActivity;->navigateBackToHub()V

    return-void

    :cond_1
    invoke-virtual {p0}, Lher/mod/SettingsActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0, v0}, Lher/mod/SettingsActivity;->requestWindowFeature(I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    const v0, 0x1030129

    :try_start_1
    invoke-virtual {p0, v0}, Lher/mod/SettingsActivity;->setTheme(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :goto_1
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    :try_start_2
    invoke-virtual {p0}, Lher/mod/SettingsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lher/mod/SettingsActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/ActionBar;->hide()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p1

    :cond_0
    :goto_2
    invoke-static {}, Lher/mod/ModPrefs;->getConfigVersion()I

    move-result p1

    iput p1, p0, Lher/mod/SettingsActivity;->initialConfigVer:I

    invoke-static {p0}, Lher/mod/ModAyu;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {p0}, Lher/mod/HerAyuPro;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {p0}, Lher/mod/HerPrivacy;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {p0}, Lher/mod/ModStreaks;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {p0}, Lher/mod/ModBadges;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {p0}, Lher/mod/HerBadgesV3;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {p0}, Lher/mod/ModCloud;->ensureLoaded(Landroid/content/Context;)V

    new-instance p1, Lher/mod/SettingsActivity$1;

    invoke-direct {p1, p0}, Lher/mod/SettingsActivity$1;-><init>(Lher/mod/SettingsActivity;)V

    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lher/mod/HerBadgesV3;->syncAllAsync(Landroid/content/Context;ZLjava/lang/Runnable;)V

    invoke-static {p0}, Lher/mod/ModCloud;->fetchKnownPeersAsync(Landroid/content/Context;)V

    invoke-direct {p0}, Lher/mod/SettingsActivity;->buildShell()V

    return-void
.end method
