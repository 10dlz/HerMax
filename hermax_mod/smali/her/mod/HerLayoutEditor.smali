.class public final Lher/mod/HerLayoutEditor;
.super Ljava/lang/Object;
.source "HerLayoutEditor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerLayoutEditor$OnVal;
    }
.end annotation


# static fields
.field public static final PREF_CAT_ALPHA:Ljava/lang/String; = "her_ly_cat_al"

.field public static final PREF_CAT_LOCKED:Ljava/lang/String; = "her_ly_cat_lock"

.field public static final PREF_CAT_SCALE:Ljava/lang/String; = "her_ly_cat_sc"

.field public static final PREF_ECO_FPS:Ljava/lang/String; = "her_eco_fps"

.field public static final PREF_EMBERS_ALPHA:Ljava/lang/String; = "her_ly_embers_al"

.field public static final PREF_EMBERS_ON:Ljava/lang/String; = "her_embers_enabled"

.field public static final PREF_FROST_ALPHA:Ljava/lang/String; = "her_ly_frost_al"

.field public static final PREF_FROST_ON:Ljava/lang/String; = "her_frost_enabled"

.field public static final PREF_GARLAND_ALPHA:Ljava/lang/String; = "her_ly_garland_al"

.field public static final PREF_GARLAND_HIDE_CHAT:Ljava/lang/String; = "her_ly_garland_hc"

.field public static final PREF_GARLAND_OFFSET_Y:Ljava/lang/String; = "her_ly_garland_y"

.field public static final PREF_GARLAND_SCALE:Ljava/lang/String; = "her_ly_garland_sc"

.field public static final PREF_ISLAND_ALPHA:Ljava/lang/String; = "her_ly_island_al"

.field public static final PREF_ISLAND_DOCK:Ljava/lang/String; = "her_ly_island_dock"

.field public static final PREF_ISLAND_OFFSET_Y:Ljava/lang/String; = "her_ly_island_y"

.field public static final PREF_ISLAND_ON:Ljava/lang/String; = "her_island_enabled"

.field public static final PREF_ISLAND_X_PCT:Ljava/lang/String; = "her_ly_island_x"

.field public static final PREF_SNOW_ALPHA:Ljava/lang/String; = "her_ly_snow_al"

.field private static final TAG_DRAG_OVERLAY:I = 0x7f6100e1


# direct methods
.method static bridge synthetic -$$Nest$smclamp(III)I
    .locals 0

    invoke-static {p0, p1, p2}, Lher/mod/HerLayoutEditor;->clamp(III)I

    move-result p0

    return p0
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyAll()V
    .locals 0

    invoke-static {}, Lher/mod/HerSceneFX;->refreshAll()V

    invoke-static {}, Lher/mod/HerCatsOverlay;->refreshAll()V

    invoke-static {}, Lher/mod/HerMusicIsland;->refreshAll()V

    return-void
.end method

.method private static clamp(III)I
    .locals 0

    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getCatAlphaPct(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_ly_cat_al"

    const/16 v1, 0x64

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x23

    invoke-static {p0, v0, v1}, Lher/mod/HerLayoutEditor;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getCatScalePct(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_ly_cat_sc"

    const/16 v1, 0x64

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x37

    const/16 v1, 0x87

    invoke-static {p0, v0, v1}, Lher/mod/HerLayoutEditor;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getEmbersAlphaPct(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_ly_embers_al"

    const/16 v1, 0x50

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x14

    const/16 v1, 0x64

    invoke-static {p0, v0, v1}, Lher/mod/HerLayoutEditor;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getFrostAlphaPct(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_ly_frost_al"

    const/16 v1, 0x44

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0xf

    const/16 v1, 0x64

    invoke-static {p0, v0, v1}, Lher/mod/HerLayoutEditor;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getGarlandAlphaPct(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_ly_garland_al"

    const/16 v1, 0x64

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0xf

    invoke-static {p0, v0, v1}, Lher/mod/HerLayoutEditor;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getGarlandOffsetYDp(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_ly_garland_y"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/16 v0, -0x20

    const/16 v1, 0x5a

    invoke-static {p0, v0, v1}, Lher/mod/HerLayoutEditor;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getGarlandScalePct(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_ly_garland_sc"

    const/16 v1, 0x64

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x32

    const/16 v1, 0x82

    invoke-static {p0, v0, v1}, Lher/mod/HerLayoutEditor;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getIslandAlphaPct(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_ly_island_al"

    const/16 v1, 0x5f

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x23

    const/16 v1, 0x64

    invoke-static {p0, v0, v1}, Lher/mod/HerLayoutEditor;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getIslandDock(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_ly_island_dock"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    invoke-static {p0, v1, v0}, Lher/mod/HerLayoutEditor;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getIslandOffsetYDp(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_ly_island_y"

    const/4 v1, 0x4

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x0

    const/16 v1, 0x8c

    invoke-static {p0, v0, v1}, Lher/mod/HerLayoutEditor;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getIslandXPct(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_ly_island_x"

    const/16 v1, 0x32

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0xc

    const/16 v1, 0x58

    invoke-static {p0, v0, v1}, Lher/mod/HerLayoutEditor;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getSnowAlphaPct(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_ly_snow_al"

    const/16 v1, 0x64

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0xf

    invoke-static {p0, v0, v1}, Lher/mod/HerLayoutEditor;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static isCatLocked(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_ly_cat_lock"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isEcoMode(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_eco_fps"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isEmbersOn(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_embers_enabled"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isFrostOn(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_frost_enabled"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isGarlandHiddenInChat(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_ly_garland_hc"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isIslandOn(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_island_enabled"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static makeSectionLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p0, p1, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const p0, 0x41433333    # 12.2f

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p0, "sans-serif-medium"

    const/4 p1, 0x1

    invoke-static {p0, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p0, 0x41400000    # 12.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/high16 p1, 0x40800000    # 4.0f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 p2, 0x0

    invoke-virtual {v1, p2, p0, p2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v1
.end method

.method private static makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IIILjava/lang/String;Lher/mod/HerLayoutEditor$OnVal;)Landroid/view/View;
    .locals 7

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    move-object v2, p1

    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    add-int v3, p3, p5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, v2, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const v2, 0x41433333    # 12.2f

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v2, 0x40800000    # 4.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p1, v4, v4, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/SeekBar;

    invoke-direct {v2, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/high16 p0, 0x42000000    # 32.0f

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/SeekBar;->setMinimumHeight(I)V

    invoke-virtual {v2, p4}, Landroid/widget/SeekBar;->setMax(I)V

    invoke-static {p3, v4, p4}, Lher/mod/HerLayoutEditor;->clamp(III)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/SeekBar;->setProgress(I)V

    new-instance p0, Lher/mod/HerLayoutEditor$26;

    move p3, p5

    move-object p4, p6

    move-object p5, p7

    invoke-direct/range {p0 .. p5}, Lher/mod/HerLayoutEditor$26;-><init>(Landroid/widget/TextView;Ljava/lang/String;ILjava/lang/String;Lher/mod/HerLayoutEditor$OnVal;)V

    invoke-virtual {v2, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method private static makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;
    .locals 9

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

    const/high16 v4, 0x41500000    # 13.0f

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

    move-result v8

    invoke-virtual {v2, v5, v7, v4, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v4, p1, Lher/mod/HerTheme;->surfaceElevated:I

    iget v5, p1, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v7, 0x41800000    # 16.0f

    mul-float/2addr v7, v0

    invoke-static {v4, v5, v1, v7}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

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

    const p3, 0x4134cccd    # 11.3f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {p2, v3, v4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x42480000    # 50.0f

    mul-float/2addr p3, v0

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    const/high16 v1, 0x41f00000    # 30.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {p2, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    new-instance p3, Lher/mod/HerSwitch;

    invoke-direct {p3, p0, p1, p4}, Lher/mod/HerSwitch;-><init>(Landroid/content/Context;Lher/mod/HerTheme;Z)V

    invoke-virtual {p3, p5}, Lher/mod/HerSwitch;->setOnCheckedChangeListener(Lher/mod/HerSwitch$OnCheckedChangeListener;)V

    invoke-virtual {v2, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p1, -0x1

    invoke-direct {p0, p1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p1, 0x40800000    # 4.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 p1, 0x40c00000    # 6.0f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method

.method public static resetAll(Landroid/content/Context;)V
    .locals 4

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_ly_garland_y"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const-string v0, "her_ly_garland_sc"

    const/16 v2, 0x64

    invoke-static {p0, v0, v2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const-string v0, "her_ly_garland_al"

    invoke-static {p0, v0, v2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const-string v0, "her_ly_garland_hc"

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    const-string v0, "her_ly_snow_al"

    invoke-static {p0, v0, v2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const-string v0, "her_ly_embers_al"

    const/16 v3, 0x50

    invoke-static {p0, v0, v3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const-string v0, "her_ly_frost_al"

    const/16 v3, 0x44

    invoke-static {p0, v0, v3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const-string v0, "her_ly_cat_sc"

    invoke-static {p0, v0, v2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const-string v0, "her_ly_cat_al"

    invoke-static {p0, v0, v2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const-string v0, "her_ly_cat_lock"

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    const-string v0, "her_ly_island_dock"

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const-string v0, "her_ly_island_y"

    const/4 v2, 0x4

    invoke-static {p0, v0, v2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const-string v0, "her_ly_island_x"

    const/16 v2, 0x32

    invoke-static {p0, v0, v2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const-string v0, "her_ly_island_al"

    const/16 v2, 0x5f

    invoke-static {p0, v0, v2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const-string v0, "her_eco_fps"

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    invoke-static {}, Lher/mod/HerLayoutEditor;->applyAll()V

    return-void
.end method

.method public static show(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-static {v0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v1

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v9, v2, Landroid/util/DisplayMetrics;->density:F

    const/4 v10, 0x1

    invoke-static {v0, v10}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v11

    invoke-virtual {v11}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "one.me.android.MainActivity"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const v3, 0x3e3851ec    # 0.18f

    invoke-virtual {v2, v3}, Landroid/view/Window;->setDimAmount(F)V

    :cond_1
    invoke-static {v0, v1, v10}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v12

    const-string v2, "\u0420\u0435\u0434\u0430\u043a\u0442\u043e\u0440 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0438"

    const-string v3, "\u041f\u043e\u0434\u0433\u043e\u043d\u0438\u0442\u0435 \u043e\u0442\u0441\u0442\u0443\u043f, \u0440\u0430\u0437\u043c\u0435\u0440 \u0438 \u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c \u043b\u0435\u043d\u0442\u044b, \u043a\u043e\u0442\u0438\u043a\u0430, \u043e\u0441\u0442\u0440\u043e\u0432\u043a\u0430 \u043c\u0443\u0437\u044b\u043a\u0438 \u0438 \u044d\u0444\u0444\u0435\u043a\u0442\u043e\u0432 \u2014 \u0447\u0442\u043e\u0431\u044b \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u043c\u0435\u0448\u0430\u043b\u043e \u043a\u043d\u043e\u043f\u043a\u0430\u043c."

    invoke-static {v12, v1, v2, v3}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v13, Landroid/widget/ScrollView;

    invoke-direct {v13, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Lher/mod/HerLayoutEditor$1;

    invoke-direct {v2, v11, v0}, Lher/mod/HerLayoutEditor$1;-><init>(Landroid/app/Dialog;Landroid/app/Activity;)V

    const-string v3, "\u0414\u0432\u0438\u0433\u0430\u0442\u044c \u043f\u0430\u043b\u044c\u0446\u0435\u043c \u043d\u0430 \u0433\u043b\u0430\u0432\u043d\u043e\u043c \u044d\u043a\u0440\u0430\u043d\u0435"

    invoke-static {v0, v1, v3, v10, v2}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr v6, v9

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v15, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "\u0413\u0438\u0440\u043b\u044f\u043d\u0434\u0430 (\u043b\u0435\u043d\u0442\u0430 \u0441\u0432\u0435\u0440\u0445\u0443)"

    invoke-static {v0, v1, v2}, Lher/mod/HerLayoutEditor;->makeSectionLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getGarlandOffsetYDp(Landroid/content/Context;)I

    move-result v2

    add-int/lit8 v3, v2, 0x18

    new-instance v7, Lher/mod/HerLayoutEditor$2;

    invoke-direct {v7, v0}, Lher/mod/HerLayoutEditor$2;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u0421\u043c\u0435\u0449\u0435\u043d\u0438\u0435 \u0432\u043d\u0438\u0437"

    move v6, v4

    const/16 v4, 0x86

    move/from16 v16, v5

    const/16 v5, -0x18

    move/from16 v17, v6

    const-string v6, " dp"

    move/from16 v10, v17

    invoke-static/range {v0 .. v7}, Lher/mod/HerLayoutEditor;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IIILjava/lang/String;Lher/mod/HerLayoutEditor$OnVal;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getGarlandScalePct(Landroid/content/Context;)I

    move-result v2

    add-int/lit8 v3, v2, -0x32

    new-instance v7, Lher/mod/HerLayoutEditor$3;

    invoke-direct {v7, v0}, Lher/mod/HerLayoutEditor$3;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u0420\u0430\u0437\u043c\u0435\u0440 \u043b\u0435\u043d\u0442\u044b"

    const/16 v4, 0x50

    const/16 v5, 0x32

    const-string v6, "%"

    invoke-static/range {v0 .. v7}, Lher/mod/HerLayoutEditor;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IIILjava/lang/String;Lher/mod/HerLayoutEditor$OnVal;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getGarlandAlphaPct(Landroid/content/Context;)I

    move-result v2

    add-int/lit8 v3, v2, -0xf

    new-instance v7, Lher/mod/HerLayoutEditor$4;

    invoke-direct {v7, v0}, Lher/mod/HerLayoutEditor$4;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u041f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c \u043b\u0435\u043d\u0442\u044b"

    const/16 v4, 0x55

    const/16 v5, 0xf

    const-string v6, "%"

    invoke-static/range {v0 .. v7}, Lher/mod/HerLayoutEditor;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IIILjava/lang/String;Lher/mod/HerLayoutEditor$OnVal;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->isGarlandHiddenInChat(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerLayoutEditor$5;

    invoke-direct {v5, v0}, Lher/mod/HerLayoutEditor$5;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u0421\u043a\u0440\u044b\u0432\u0430\u0442\u044c \u043b\u0435\u043d\u0442\u0443 \u0432\u043d\u0443\u0442\u0440\u0438 \u0447\u0430\u0442\u0430"

    const-string v3, "\u0412\u044b\u043a\u043b \u2014 \u0443\u043b\u044c\u0442\u0440\u0430\u0442\u043e\u043d\u043a\u0430\u044f \u043b\u0435\u043d\u0442\u0430 \u0441\u0432\u0435\u0440\u0445\u0443 \u0431\u0435\u0437 \u043f\u0435\u0440\u0435\u043a\u0440\u044b\u0442\u0438\u044f \u043a\u043d\u043e\u043f\u043e\u043a"

    invoke-static/range {v0 .. v5}, Lher/mod/HerLayoutEditor;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u041e\u0441\u0442\u0440\u043e\u0432\u043e\u043a \u00ab\u0421\u0435\u0439\u0447\u0430\u0441 \u0438\u0433\u0440\u0430\u0435\u0442\u00bb"

    invoke-static {v0, v1, v2}, Lher/mod/HerLayoutEditor;->makeSectionLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->isIslandOn(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerLayoutEditor$6;

    invoke-direct {v5, v0}, Lher/mod/HerLayoutEditor$6;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u041f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c \u043e\u0441\u0442\u0440\u043e\u0432\u043e\u043a"

    const-string v3, "\u041a\u043e\u043c\u043f\u0430\u043a\u0442\u043d\u044b\u0439 \u043c\u0438\u043d\u0438-\u043f\u043b\u0435\u0435\u0440 (\u0442\u043e\u043b\u044c\u043a\u043e \u043a\u043e\u0433\u0434\u0430 \u0438\u0433\u0440\u0430\u0435\u0442 \u043c\u0443\u0437\u044b\u043a\u0430)"

    invoke-static/range {v0 .. v5}, Lher/mod/HerLayoutEditor;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getIslandDock(Landroid/content/Context;)I

    move-result v2

    if-nez v2, :cond_2

    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    move v4, v14

    :goto_0
    new-instance v5, Lher/mod/HerLayoutEditor$7;

    invoke-direct {v5, v0}, Lher/mod/HerLayoutEditor$7;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u041e\u0441\u0442\u0440\u043e\u0432\u043e\u043a \u0432\u043d\u0438\u0437\u0443 (\u043d\u0430\u0434 \u043f\u0430\u043d\u0435\u043b\u044c\u044e)"

    const-string v3, "\u0412\u044b\u043a\u043b \u2014 \u0432\u0432\u0435\u0440\u0445\u0443 (\u0447\u0442\u043e\u0431\u044b \u043d\u0435 \u043f\u0435\u0440\u0435\u043a\u0440\u044b\u0432\u0430\u043b \u00ab\u0427\u0430\u0442\u044b\u00bb)"

    invoke-static/range {v0 .. v5}, Lher/mod/HerLayoutEditor;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getIslandOffsetYDp(Landroid/content/Context;)I

    move-result v3

    new-instance v7, Lher/mod/HerLayoutEditor$8;

    invoke-direct {v7, v0}, Lher/mod/HerLayoutEditor$8;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u041e\u0442\u0441\u0442\u0443\u043f \u043e\u0441\u0442\u0440\u043e\u0432\u043a\u0430"

    const/16 v4, 0x8c

    const/4 v5, 0x0

    const-string v6, " dp"

    invoke-static/range {v0 .. v7}, Lher/mod/HerLayoutEditor;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IIILjava/lang/String;Lher/mod/HerLayoutEditor$OnVal;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getIslandAlphaPct(Landroid/content/Context;)I

    move-result v2

    add-int/lit8 v3, v2, -0x23

    new-instance v7, Lher/mod/HerLayoutEditor$9;

    invoke-direct {v7, v0}, Lher/mod/HerLayoutEditor$9;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u041f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c \u043e\u0441\u0442\u0440\u043e\u0432\u043a\u0430"

    const/16 v4, 0x41

    const/16 v5, 0x23

    const-string v6, "%"

    invoke-static/range {v0 .. v7}, Lher/mod/HerLayoutEditor;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IIILjava/lang/String;Lher/mod/HerLayoutEditor$OnVal;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u041a\u043e\u0442\u0438\u043a Her"

    invoke-static {v0, v1, v2}, Lher/mod/HerLayoutEditor;->makeSectionLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->isCatLocked(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerLayoutEditor$10;

    invoke-direct {v5, v0}, Lher/mod/HerLayoutEditor$10;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u0417\u0430\u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043f\u043e\u0437\u0438\u0446\u0438\u044e \u043a\u043e\u0442\u0438\u043a\u0430"

    const-string v3, "\u0421\u043b\u0443\u0447\u0430\u0439\u043d\u044b\u0439 \u0441\u043a\u0440\u043e\u043b\u043b \u043d\u0435 \u0441\u0445\u0432\u0430\u0442\u0438\u0442 \u043f\u0438\u0442\u043e\u043c\u0446\u0430"

    invoke-static/range {v0 .. v5}, Lher/mod/HerLayoutEditor;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getCatScalePct(Landroid/content/Context;)I

    move-result v2

    add-int/lit8 v3, v2, -0x37

    new-instance v7, Lher/mod/HerLayoutEditor$11;

    invoke-direct {v7, v0}, Lher/mod/HerLayoutEditor$11;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u0420\u0430\u0437\u043c\u0435\u0440 \u043a\u043e\u0442\u0438\u043a\u0430"

    const/16 v4, 0x50

    const/16 v5, 0x37

    const-string v6, "%"

    invoke-static/range {v0 .. v7}, Lher/mod/HerLayoutEditor;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IIILjava/lang/String;Lher/mod/HerLayoutEditor$OnVal;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getCatAlphaPct(Landroid/content/Context;)I

    move-result v2

    add-int/lit8 v3, v2, -0x23

    new-instance v7, Lher/mod/HerLayoutEditor$12;

    invoke-direct {v7, v0}, Lher/mod/HerLayoutEditor$12;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u041f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c \u043a\u043e\u0442\u0438\u043a\u0430"

    const/16 v4, 0x41

    const/16 v5, 0x23

    const-string v6, "%"

    invoke-static/range {v0 .. v7}, Lher/mod/HerLayoutEditor;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IIILjava/lang/String;Lher/mod/HerLayoutEditor$OnVal;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u0410\u0442\u043c\u043e\u0441\u0444\u0435\u0440\u0430 \u0438 \u043f\u043b\u0430\u0432\u043d\u043e\u0441\u0442\u044c"

    invoke-static {v0, v1, v2}, Lher/mod/HerLayoutEditor;->makeSectionLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getSnowAlphaPct(Landroid/content/Context;)I

    move-result v2

    add-int/lit8 v3, v2, -0xf

    new-instance v7, Lher/mod/HerLayoutEditor$13;

    invoke-direct {v7, v0}, Lher/mod/HerLayoutEditor$13;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u041f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c \u0441\u043d\u0435\u0433\u0430"

    const/16 v4, 0x55

    const/16 v5, 0xf

    const-string v6, "%"

    invoke-static/range {v0 .. v7}, Lher/mod/HerLayoutEditor;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IIILjava/lang/String;Lher/mod/HerLayoutEditor$OnVal;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->isEmbersOn(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerLayoutEditor$14;

    invoke-direct {v5, v0}, Lher/mod/HerLayoutEditor$14;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u0423\u0433\u043e\u043b\u044c\u043a\u0438 \u043a\u0430\u043c\u0438\u043d\u0430 \u0441\u043d\u0438\u0437\u0443"

    const-string v3, "\u041c\u044f\u0433\u043a\u0438\u0435 \u0442\u0451\u043f\u043b\u044b\u0435 \u0438\u0441\u043a\u0440\u044b \u0443 \u043d\u0438\u0436\u043d\u0435\u0433\u043e \u043a\u0440\u0430\u044f \u044d\u043a\u0440\u0430\u043d\u0430"

    invoke-static/range {v0 .. v5}, Lher/mod/HerLayoutEditor;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getEmbersAlphaPct(Landroid/content/Context;)I

    move-result v2

    add-int/lit8 v3, v2, -0x14

    new-instance v7, Lher/mod/HerLayoutEditor$15;

    invoke-direct {v7, v0}, Lher/mod/HerLayoutEditor$15;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u042f\u0440\u043a\u043e\u0441\u0442\u044c \u0443\u0433\u043e\u043b\u044c\u043a\u043e\u0432"

    const/16 v4, 0x50

    const/16 v5, 0x14

    const-string v6, "%"

    invoke-static/range {v0 .. v7}, Lher/mod/HerLayoutEditor;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IIILjava/lang/String;Lher/mod/HerLayoutEditor$OnVal;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->isFrostOn(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerLayoutEditor$16;

    invoke-direct {v5, v0}, Lher/mod/HerLayoutEditor$16;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u041c\u043e\u0440\u043e\u0437\u043d\u044b\u0439 \u0438\u043d\u0435\u0439 \u043f\u043e \u0443\u0433\u043b\u0430\u043c"

    const-string v3, "\u0422\u043e\u043d\u043a\u0438\u0435 \u0443\u0437\u043e\u0440\u044b \u0438\u043d\u0435\u044f \u043f\u043e \u043a\u0440\u0430\u044f\u043c \u044d\u043a\u0440\u0430\u043d\u0430"

    invoke-static/range {v0 .. v5}, Lher/mod/HerLayoutEditor;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getFrostAlphaPct(Landroid/content/Context;)I

    move-result v2

    add-int/lit8 v3, v2, -0xf

    new-instance v7, Lher/mod/HerLayoutEditor$17;

    invoke-direct {v7, v0}, Lher/mod/HerLayoutEditor$17;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u041f\u043b\u043e\u0442\u043d\u043e\u0441\u0442\u044c \u0438\u043d\u0435\u044f"

    const/16 v4, 0x55

    const/16 v5, 0xf

    const-string v6, "%"

    invoke-static/range {v0 .. v7}, Lher/mod/HerLayoutEditor;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IIILjava/lang/String;Lher/mod/HerLayoutEditor$OnVal;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->isEcoMode(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerLayoutEditor$18;

    invoke-direct {v5, v0}, Lher/mod/HerLayoutEditor$18;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u042d\u043a\u043e-\u0440\u0435\u0436\u0438\u043c 60 \u0413\u0446"

    const-string v3, "\u0421\u043d\u0438\u0436\u0430\u0435\u0442 \u043d\u0430\u0433\u0440\u0443\u0437\u043a\u0443 \u0438 \u0440\u0430\u0441\u0445\u043e\u0434 \u0431\u0430\u0442\u0430\u0440\u0435\u0438 \u043d\u0430 \u0431\u044e\u0434\u0436\u0435\u0442\u043d\u044b\u0445 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430\u0445"

    invoke-static/range {v0 .. v5}, Lher/mod/HerLayoutEditor;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v13, v15}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0xfa

    invoke-static {v0, v3}, Lher/mod/HerSheet;->resolveMaxBodyHeight(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v2, v10, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41400000    # 12.0f

    mul-float/2addr v3, v9

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v12, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Lher/mod/HerLayoutEditor$19;

    invoke-direct {v3, v0, v11, v8}, Lher/mod/HerLayoutEditor$19;-><init>(Landroid/app/Activity;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    const-string v4, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c"

    const/4 v5, 0x2

    invoke-static {v0, v1, v4, v5, v3}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lher/mod/HerLayoutEditor$20;

    invoke-direct {v4, v11, v8}, Lher/mod/HerLayoutEditor$20;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    const-string v5, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const/4 v6, 0x1

    invoke-static {v0, v1, v5, v6, v4}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v1, v14, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x41000000    # 8.0f

    mul-float/2addr v9, v6

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v14, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v12}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    const/4 v6, 0x1

    invoke-static {v11, v12, v6}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public static showDragOverlay(Landroid/app/Activity;)V
    .locals 21

    move-object/from16 v1, p0

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    instance-of v2, v0, Landroid/widget/FrameLayout;

    if-nez v2, :cond_2

    return-void

    :cond_2
    move-object v6, v0

    check-cast v6, Landroid/widget/FrameLayout;

    invoke-virtual {v6}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    const/4 v9, 0x1

    sub-int/2addr v0, v9

    :goto_1
    const v2, 0x7f6100e1

    if-ltz v0, :cond_4

    invoke-virtual {v6, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v6, v3}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_3
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_4
    invoke-static {v1}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v10

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v1}, Lher/mod/HerSheet;->resolveStatusBarHeight(Landroid/content/Context;)I

    move-result v4

    move-object v7, v6

    invoke-static {v1}, Lher/mod/HerSheet;->resolveNavBarHeight(Landroid/content/Context;)I

    move-result v6

    const/4 v3, 0x2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v11

    new-instance v12, Landroid/widget/FrameLayout;

    invoke-direct {v12, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v12, v2, v3}, Landroid/widget/FrameLayout;->setTag(ILjava/lang/Object;)V

    const v2, 0x36080510

    invoke-virtual {v12, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/high16 v2, 0x44960000    # 1200.0f

    invoke-virtual {v12, v2}, Landroid/widget/FrameLayout;->setElevation(F)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lher/mod/HerLayoutEditor;->getGarlandOffsetYDp(Landroid/content/Context;)I

    move-result v2

    invoke-static {v1}, Lher/mod/HerLayoutEditor;->getGarlandScalePct(Landroid/content/Context;)I

    move-result v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u2195 \u041b\u0435\u043d\u0442\u0430 ("

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v8, " dp \u00b7 "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "%)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v13, -0x1

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x41400000    # 12.0f

    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v15, 0x11

    invoke-virtual {v5, v15}, Landroid/widget/TextView;->setGravity(I)V

    const-string v8, "sans-serif-medium"

    invoke-static {v8, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v2, 0x4479c000    # 999.0f

    mul-float/2addr v2, v0

    const v3, -0x47dee5cd

    move/from16 v16, v14

    const v14, -0x33003586

    invoke-static {v3, v14, v11, v2}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    move v14, v3

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v17, 0x435c0000    # 220.0f

    mul-float v17, v17, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v14

    const/high16 v17, 0x42080000    # 34.0f

    mul-float v17, v17, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v9

    const/16 v15, 0x31

    invoke-direct {v3, v14, v9, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-static {v1}, Lher/mod/HerLayoutEditor;->getGarlandOffsetYDp(Landroid/content/Context;)I

    move-result v9

    const/4 v14, 0x0

    invoke-static {v14, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    add-int/lit8 v9, v9, 0x8

    int-to-float v9, v9

    mul-float/2addr v9, v0

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    add-int/2addr v9, v4

    iput v9, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v12, v5, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v9, v2

    move v2, v0

    new-instance v0, Lher/mod/HerLayoutEditor$21;

    const v15, -0x47dee5cd

    invoke-direct/range {v0 .. v5}, Lher/mod/HerLayoutEditor$21;-><init>(Landroid/app/Activity;FLandroid/widget/FrameLayout$LayoutParams;ILandroid/widget/TextView;)V

    move-object v3, v0

    move-object v0, v5

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lher/mod/HerLayoutEditor;->getIslandOffsetYDp(Landroid/content/Context;)I

    move-result v5

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "\u2725 \u041e\u0441\u0442\u0440\u043e\u0432\u043e\u043a \u043c\u0443\u0437\u044b\u043a\u0438 ("

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v14, " dp)"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTextColor(I)V

    const v5, 0x413ccccd    # 11.8f

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v5, 0x11

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v5, 0x1

    invoke-static {v8, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v5, -0x33324a01

    const v15, -0x47dee5cd

    invoke-static {v15, v5, v11, v9}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v1}, Lher/mod/HerLayoutEditor;->getIslandDock(Landroid/content/Context;)I

    move-result v5

    if-nez v5, :cond_5

    const/4 v5, 0x1

    goto :goto_2

    :cond_5
    const/4 v5, 0x0

    :goto_2
    move v8, v5

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v9, 0x43520000    # 210.0f

    mul-float/2addr v9, v2

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    const/high16 v14, 0x42000000    # 32.0f

    mul-float/2addr v14, v2

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    if-eqz v8, :cond_6

    const/16 v19, 0x50

    goto :goto_3

    :cond_6
    const/16 v19, 0x30

    :goto_3
    const/16 v18, 0x1

    or-int/lit8 v13, v19, 0x1

    invoke-direct {v5, v9, v14, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    if-eqz v8, :cond_7

    invoke-static {v1}, Lher/mod/HerLayoutEditor;->getIslandOffsetYDp(Landroid/content/Context;)I

    move-result v9

    add-int/lit8 v9, v9, 0x56

    int-to-float v9, v9

    mul-float/2addr v9, v2

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    add-int/2addr v9, v6

    iput v9, v5, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    goto :goto_4

    :cond_7
    invoke-static {v1}, Lher/mod/HerLayoutEditor;->getIslandOffsetYDp(Landroid/content/Context;)I

    move-result v9

    add-int/lit8 v9, v9, 0x34

    int-to-float v9, v9

    mul-float/2addr v9, v2

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    add-int/2addr v9, v4

    iput v9, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    :goto_4
    invoke-virtual {v12, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v9, v0

    new-instance v0, Lher/mod/HerLayoutEditor$22;

    move/from16 v20, v8

    move-object v8, v3

    move/from16 v3, v20

    move-object/from16 v20, v7

    move v7, v4

    move-object/from16 v4, v20

    invoke-direct/range {v0 .. v8}, Lher/mod/HerLayoutEditor$22;-><init>(Landroid/app/Activity;FZLandroid/widget/FrameLayout;Landroid/widget/FrameLayout$LayoutParams;IILandroid/widget/TextView;)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v5

    mul-float v7, v2, v16

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v0, v5, v8, v13, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v5, v10, Lher/mod/HerTheme;->surfaceCard:I

    iget v7, v10, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v8, 0x41c00000    # 24.0f

    mul-float/2addr v8, v2

    invoke-static {v5, v7, v11, v8}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "\u041f\u0435\u0440\u0435\u0442\u0430\u0449\u0438\u0442\u0435 \u043f\u043b\u0430\u0448\u043a\u0438 \u0432\u0432\u0435\u0440\u0445/\u0432\u043d\u0438\u0437. \u041a\u043e\u0442\u0438\u043a \u0442\u043e\u0436\u0435 \u0434\u0432\u0438\u0433\u0430\u0435\u0442\u0441\u044f \u043f\u0440\u044f\u043c\u043e \u043f\u043e \u044d\u043a\u0440\u0430\u043d\u0443."

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v7, v10, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    move/from16 v7, v16

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v7, 0x11

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v7, 0x41000000    # 8.0f

    mul-float/2addr v7, v2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v5, v8, v8, v8, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v7, Lher/mod/HerLayoutEditor$23;

    invoke-direct {v7, v1, v9}, Lher/mod/HerLayoutEditor$23;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    const-string v11, "\u041b\u0435\u043d\u0442\u0430 \u2212"

    invoke-static {v1, v10, v11, v8, v7}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    new-instance v11, Lher/mod/HerLayoutEditor$24;

    invoke-direct {v11, v1, v9}, Lher/mod/HerLayoutEditor$24;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    const-string v9, "\u041b\u0435\u043d\u0442\u0430 +"

    invoke-static {v1, v10, v9, v8, v11}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v9

    new-instance v11, Lher/mod/HerLayoutEditor$25;

    invoke-direct {v11, v4, v12, v1}, Lher/mod/HerLayoutEditor$25;-><init>(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/app/Activity;)V

    const-string v13, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const/4 v14, 0x1

    invoke-static {v1, v10, v13, v14, v11}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v10, v8, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v14, 0x40c00000    # 6.0f

    mul-float/2addr v14, v2

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v15

    iput v15, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v8, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v13

    iput v13, v15, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v5, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v5, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const v9, 0x3f8ccccd    # 1.1f

    invoke-direct {v7, v8, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x50

    const/4 v7, -0x1

    invoke-direct {v1, v7, v11, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v5, 0x41600000    # 14.0f

    mul-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v6, v2

    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v12, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v1, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v12, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v0}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    return-void

    :cond_8
    :goto_5
    return-void
.end method
