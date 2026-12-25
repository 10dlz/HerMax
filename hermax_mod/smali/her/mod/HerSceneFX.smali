.class public final Lher/mod/HerSceneFX;
.super Ljava/lang/Object;
.source "HerSceneFX.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerSceneFX$FrostOverlayView;,
        Lher/mod/HerSceneFX$EmbersView;,
        Lher/mod/HerSceneFX$GarlandTopView;,
        Lher/mod/HerSceneFX$SnowView;,
        Lher/mod/HerSceneFX$ChatGlowView;,
        Lher/mod/HerSceneFX$OnVal;,
        Lher/mod/HerSceneFX$GarlandRenderer;
    }
.end annotation


# static fields
.field private static final CHATS_ROOTS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/ViewGroup;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final DEW_PALETTE:[I

.field private static final EDISON_PALETTE:[I

.field private static final EMBERS_VIEWS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Lher/mod/HerSceneFX$EmbersView;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final FROST_VIEWS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Lher/mod/HerSceneFX$FrostOverlayView;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final GARLAND_STYLE_NAMES:[Ljava/lang/String;

.field public static final GLOW_PRESET_COLORS:[I

.field public static final GLOW_PRESET_NAMES:[Ljava/lang/String;

.field private static final GLOW_VIEWS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Lher/mod/HerSceneFX$ChatGlowView;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final ID_CHAT_GLOW:I = 0x7f6100c2

.field private static final ID_FILTER_BAR_HOST:I = 0x7f610098

.field private static final LAVENDER_PALETTE:[I

.field public static final PREF_GARLAND_BEAT:Ljava/lang/String; = "her_garland_beat"

.field public static final PREF_GARLAND_MULTI:Ljava/lang/String; = "her_garland_multi"

.field public static final PREF_GARLAND_STYLE:Ljava/lang/String; = "her_garland_style"

.field public static final PREF_GARLAND_TOP:Ljava/lang/String; = "her_garland_top"

.field public static final PREF_GLOW_COLOR:Ljava/lang/String; = "her_glow_color"

.field public static final PREF_GLOW_GARLAND:Ljava/lang/String; = "her_glow_garland"

.field public static final PREF_GLOW_HEIGHT:Ljava/lang/String; = "her_glow_height"

.field public static final PREF_GLOW_INTENSITY:Ljava/lang/String; = "her_glow_power"

.field public static final PREF_GLOW_MODE:Ljava/lang/String; = "her_glow_mode"

.field public static final PREF_GLOW_ON:Ljava/lang/String; = "her_glow_enabled"

.field public static final PREF_GLOW_POS:Ljava/lang/String; = "her_glow_pos"

.field public static final PREF_SNOW_DENSITY:Ljava/lang/String; = "her_snow_density"

.field public static final PREF_SNOW_ON:Ljava/lang/String; = "her_snow_enabled"

.field public static final PREF_SNOW_SCOPE:Ljava/lang/String; = "her_snow_scope"

.field public static final PREF_SNOW_SIZE:Ljava/lang/String; = "her_snow_size"

.field public static final PREF_SNOW_SPEED:Ljava/lang/String; = "her_snow_speed"

.field public static final PREF_SNOW_STYLE:Ljava/lang/String; = "her_snow_style"

.field private static final SCANDI_PALETTE:[I

.field private static final SNOW_VIEWS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Lher/mod/HerSceneFX$SnowView;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final TAG_EMBERS_OVERLAY:I = 0x7f6100c4

.field private static final TAG_FROST_OVERLAY:I = 0x7f6100c5

.field private static final TAG_GARLAND_TOP:I = 0x7f6100c3

.field private static final TAG_SNOW_OVERLAY:I = 0x7f6100c1

.field private static final TOP_GARLANDS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Lher/mod/HerSceneFX$GarlandTopView;",
            ">;>;"
        }
    .end annotation
.end field

.field private static volatile onLoginScreen:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetGARLAND_STYLE_NAMES()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lher/mod/HerSceneFX;->GARLAND_STYLE_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetonLoginScreen()Z
    .locals 1

    sget-boolean v0, Lher/mod/HerSceneFX;->onLoginScreen:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$smadjustTone(IFF)I
    .locals 0

    invoke-static {p0, p1, p2}, Lher/mod/HerSceneFX;->adjustTone(IFF)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smgetStylePalette(I)[I
    .locals 0

    invoke-static {p0}, Lher/mod/HerSceneFX;->getStylePalette(I)[I

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smmixRgb(IIF)I
    .locals 0

    invoke-static {p0, p1, p2}, Lher/mod/HerSceneFX;->mixRgb(IIF)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smstyleChip(Landroid/widget/TextView;Lher/mod/HerTheme;IFZ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lher/mod/HerSceneFX;->styleChip(Landroid/widget/TextView;Lher/mod/HerTheme;IFZ)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 8

    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lher/mod/HerSceneFX;->GLOW_PRESET_COLORS:[I

    const/16 v0, -0x419c

    const/16 v1, -0xf31

    const/16 v2, -0x1b4b

    const/16 v3, -0x3586

    const/16 v4, -0x2765

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lher/mod/HerSceneFX;->EDISON_PALETTE:[I

    const v0, -0x172201

    const v1, -0x261301

    const/16 v2, -0x91b

    const/16 v3, -0x1942

    const/4 v4, -0x1

    filled-new-array {v2, v3, v0, v1, v4}, [I

    move-result-object v0

    sput-object v0, Lher/mod/HerSceneFX;->DEW_PALETTE:[I

    const/16 v0, -0xf2c

    const v1, -0x17519a

    const v2, -0x278580

    const v3, -0x894f66

    const v4, -0x6a4320

    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v0

    sput-object v0, Lher/mod/HerSceneFX;->SCANDI_PALETTE:[I

    const v0, -0x16510b

    const/16 v1, -0x367e

    const/16 v2, -0x1f5d

    const v3, -0x425f01

    const v4, -0x618701

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lher/mod/HerSceneFX;->LAVENDER_PALETTE:[I

    const-string v0, "\u0421\u043a\u0430\u043d\u0434\u0438"

    const-string v1, "\u041b\u0430\u0432\u0430\u043d\u0434\u0430"

    const-string v2, "\u042d\u0434\u0438\u0441\u043e\u043d"

    const-string v3, "\u0420\u043e\u0441\u0430"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lher/mod/HerSceneFX;->GARLAND_STYLE_NAMES:[Ljava/lang/String;

    const-string v6, "\u0428\u0430\u043c\u043f\u0430\u043d\u044c"

    const-string v7, "\u0411\u0435\u043b\u044b\u0439"

    const-string v1, "\u042d\u0434\u0438\u0441\u043e\u043d"

    const-string v2, "\u0425\u0432\u043e\u044f"

    const-string v3, "\u041b\u0451\u0434"

    const-string v4, "\u0420\u0443\u0431\u0438\u043d"

    const-string v5, "\u041b\u0430\u0432\u0430\u043d\u0434\u0430"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lher/mod/HerSceneFX;->GLOW_PRESET_NAMES:[Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lher/mod/HerSceneFX;->SNOW_VIEWS:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lher/mod/HerSceneFX;->GLOW_VIEWS:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lher/mod/HerSceneFX;->CHATS_ROOTS:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lher/mod/HerSceneFX;->TOP_GARLANDS:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lher/mod/HerSceneFX;->EMBERS_VIEWS:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lher/mod/HerSceneFX;->FROST_VIEWS:Ljava/util/List;

    const/4 v0, 0x0

    sput-boolean v0, Lher/mod/HerSceneFX;->onLoginScreen:Z

    return-void

    :array_0
    .array-data 4
        -0x3586
        -0x894f66
        -0x6a4320
        -0x278580
        -0x324a01
        -0x1b4b
        -0x1
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static adjustTone(IFF)I
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [F

    invoke-static {p0, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 p0, 0x1

    aget v1, v0, p0

    mul-float/2addr v1, p1

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    aput v1, v0, p0

    const/4 p0, 0x2

    aget v1, v0, p0

    mul-float/2addr v1, p2

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    aput p1, v0, p0

    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p0

    return p0
.end method

.method public static attachChatGlow(Landroid/view/View;)V
    .locals 1

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0}, Lher/mod/HerSceneFX;->registerChatsRoot(Landroid/view/ViewGroup;)V

    invoke-static {p0}, Lher/mod/HerSceneFX;->mountOrUpdateChatGlow(Landroid/view/ViewGroup;)V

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

.method private static findEmbers(Landroid/widget/FrameLayout;)Lher/mod/HerSceneFX$EmbersView;
    .locals 3

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Lher/mod/HerSceneFX$EmbersView;

    if-eqz v2, :cond_0

    const v2, 0x7f6100c4

    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    check-cast v1, Lher/mod/HerSceneFX$EmbersView;

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findFrost(Landroid/widget/FrameLayout;)Lher/mod/HerSceneFX$FrostOverlayView;
    .locals 3

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Lher/mod/HerSceneFX$FrostOverlayView;

    if-eqz v2, :cond_0

    const v2, 0x7f6100c5

    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    check-cast v1, Lher/mod/HerSceneFX$FrostOverlayView;

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findSnowView(Landroid/widget/FrameLayout;)Lher/mod/HerSceneFX$SnowView;
    .locals 3

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Lher/mod/HerSceneFX$SnowView;

    if-eqz v2, :cond_0

    const v2, 0x7f6100c1

    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    check-cast v1, Lher/mod/HerSceneFX$SnowView;

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findTopGarland(Landroid/widget/FrameLayout;)Lher/mod/HerSceneFX$GarlandTopView;
    .locals 3

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Lher/mod/HerSceneFX$GarlandTopView;

    if-eqz v2, :cond_0

    const v2, 0x7f6100c3

    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    check-cast v1, Lher/mod/HerSceneFX$GarlandTopView;

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getGarlandStyle(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_garland_style"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x3

    invoke-static {p0, v1, v0}, Lher/mod/HerSceneFX;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getGlowColor(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    sget-object v0, Lher/mod/HerSceneFX;->GLOW_PRESET_COLORS:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const-string v1, "her_glow_color"

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    return p0
.end method

.method public static getGlowHeight(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_glow_height"

    const/16 v1, 0x32

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x19

    const/16 v1, 0x55

    invoke-static {p0, v0, v1}, Lher/mod/HerSceneFX;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getGlowIntensity(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_glow_power"

    const/16 v1, 0x3a

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0xa

    const/16 v1, 0x64

    invoke-static {p0, v0, v1}, Lher/mod/HerSceneFX;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getGlowMode(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_glow_mode"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, v0, v1}, Lher/mod/HerSceneFX;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getGlowPos(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_glow_pos"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x2

    invoke-static {p0, v1, v0}, Lher/mod/HerSceneFX;->clamp(III)I

    move-result p0

    return p0
.end method

.method private static getStylePalette(I)[I
    .locals 0

    packed-switch p0, :pswitch_data_0

    sget-object p0, Lher/mod/HerSceneFX;->EDISON_PALETTE:[I

    return-object p0

    :pswitch_0
    sget-object p0, Lher/mod/HerSceneFX;->LAVENDER_PALETTE:[I

    return-object p0

    :pswitch_1
    sget-object p0, Lher/mod/HerSceneFX;->SCANDI_PALETTE:[I

    return-object p0

    :pswitch_2
    sget-object p0, Lher/mod/HerSceneFX;->DEW_PALETTE:[I

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static isGarlandBeatOn(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_garland_beat"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isGarlandMulti(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_garland_multi"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isGarlandOn(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_glow_garland"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isGarlandTopOn(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_garland_top"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isGlowEnabled(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_glow_enabled"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isSnowEnabled(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_snow_enabled"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static makeChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;
    .locals 14

    move-object/from16 v0, p2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v6, v1, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v5

    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    invoke-virtual {v1, v9}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    array-length v2, v0

    new-array v3, v2, [Landroid/widget/TextView;

    move v7, v9

    :goto_0
    array-length v2, v0

    if-ge v7, v2, :cond_2

    nop

    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v2, v0, v7

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v2, 0x11

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v8, 0x41000000    # 8.0f

    mul-float/2addr v8, v6

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v11, v4, v13, v2, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    move/from16 v13, p3

    if-ne v7, v13, :cond_0

    move v2, v12

    goto :goto_1

    :cond_0
    move v2, v9

    :goto_1
    invoke-static {v11, p1, v5, v6, v2}, Lher/mod/HerSceneFX;->styleChip(Landroid/widget/TextView;Lher/mod/HerTheme;IFZ)V

    new-instance v2, Lher/mod/HerSceneFX$23;

    move-object v4, p1

    move-object/from16 v8, p4

    invoke-direct/range {v2 .. v8}, Lher/mod/HerSceneFX$23;-><init>([Landroid/widget/TextView;Lher/mod/HerTheme;IFILher/mod/HerSheet$OnPickListener;)V

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    array-length v4, v0

    sub-int/2addr v4, v12

    if-ge v7, v4, :cond_1

    const/high16 v4, 0x40e00000    # 7.0f

    mul-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    :cond_1
    aput-object v11, v3, v7

    invoke-virtual {v10, v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v1, v10}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method private static makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p0, p1, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p0, 0x41400000    # 12.0f

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p0, "sans-serif-medium"

    const/4 p1, 0x1

    invoke-static {p0, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p0, 0x41200000    # 10.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/high16 p1, 0x40c00000    # 6.0f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 p2, 0x0

    invoke-virtual {v1, p2, p0, p2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v1
.end method

.method private static makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IIILjava/lang/String;Lher/mod/HerSceneFX$OnVal;)Landroid/view/View;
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

    const/high16 v2, 0x41000000    # 8.0f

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

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p1, v4, v4, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/SeekBar;

    invoke-direct {v2, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/high16 p0, 0x42080000    # 34.0f

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/SeekBar;->setMinimumHeight(I)V

    invoke-virtual {v2, p4}, Landroid/widget/SeekBar;->setMax(I)V

    invoke-static {p3, v4, p4}, Lher/mod/HerSceneFX;->clamp(III)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/SeekBar;->setProgress(I)V

    new-instance p0, Lher/mod/HerSceneFX$24;

    move p3, p5

    move-object p4, p6

    move-object p5, p7

    invoke-direct/range {p0 .. p5}, Lher/mod/HerSceneFX$24;-><init>(Landroid/widget/TextView;Ljava/lang/String;ILjava/lang/String;Lher/mod/HerSceneFX$OnVal;)V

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

    const/high16 v4, 0x41600000    # 14.0f

    mul-float v5, v0, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/high16 v7, 0x41300000    # 11.0f

    mul-float/2addr v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v2, v6, v8, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v5, p1, Lher/mod/HerTheme;->surfaceElevated:I

    iget v6, p1, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v7, 0x41900000    # 18.0f

    mul-float/2addr v7, v0

    invoke-static {v5, v6, v1, v7}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p2, p1, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p2, "sans-serif-medium"

    invoke-static {p2, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p3, p1, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const p3, 0x413ccccd    # 11.8f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {p2, v3, v4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x42500000    # 52.0f

    mul-float/2addr p3, v0

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    const/high16 v1, 0x42000000    # 32.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {p2, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p3, 0x41400000    # 12.0f

    mul-float/2addr p3, v0

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    new-instance p3, Lher/mod/HerSwitch;

    invoke-direct {p3, p0, p1, p4}, Lher/mod/HerSwitch;-><init>(Landroid/content/Context;Lher/mod/HerTheme;Z)V

    invoke-virtual {p3, p5}, Lher/mod/HerSwitch;->setOnCheckedChangeListener(Lher/mod/HerSwitch$OnCheckedChangeListener;)V

    invoke-virtual {v2, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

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

.method private static mixRgb(IIF)I
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-float v1, v1

    mul-float/2addr v1, v0

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, v0

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    mul-float/2addr p0, v0

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    shl-int/lit8 p1, v1, 0x10

    shl-int/lit8 p2, v2, 0x8

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method

.method private static mountOrUpdateChatGlow(Landroid/view/ViewGroup;)V
    .locals 6

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f6100c2

    :try_start_0
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGlowEnabled(Landroid/content/Context;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_2

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandOn(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandTopOn(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    move v3, v4

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v3, 0x1

    :goto_1
    if-nez v3, :cond_4

    if-eqz v2, :cond_3

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_3
    return-void

    :cond_4
    instance-of v3, v2, Lher/mod/HerSceneFX$ChatGlowView;

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v3, :cond_5

    move-object p0, v2

    check-cast p0, Lher/mod/HerSceneFX$ChatGlowView;

    invoke-virtual {p0}, Lher/mod/HerSceneFX$ChatGlowView;->reloadConfig()V

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, v5

    invoke-virtual {v2, p0}, Landroid/view/View;->setElevation(F)V

    return-void

    :cond_5
    new-instance v2, Lher/mod/HerSceneFX$ChatGlowView;

    invoke-direct {v2, v0}, Lher/mod/HerSceneFX$ChatGlowView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Lher/mod/HerSceneFX$ChatGlowView;->setId(I)V

    invoke-virtual {v2, v4}, Lher/mod/HerSceneFX$ChatGlowView;->setClickable(Z)V

    invoke-virtual {v2, v4}, Lher/mod/HerSceneFX$ChatGlowView;->setFocusable(Z)V

    const/4 v1, 0x2

    invoke-virtual {v2, v1}, Lher/mod/HerSceneFX$ChatGlowView;->setImportantForAccessibility(I)V

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v5

    invoke-virtual {v2, v0}, Lher/mod/HerSceneFX$ChatGlowView;->setElevation(F)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object p0, Lher/mod/HerSceneFX;->GLOW_VIEWS:Ljava/util/List;

    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget-object v0, Lher/mod/HerSceneFX;->GLOW_VIEWS:Ljava/util/List;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit p0

    goto :goto_2

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p0

    :goto_2
    nop

    return-void
.end method

.method public static onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, v0}, Lher/mod/HerSceneFX;->syncEmbersOnActivity(Landroid/app/Activity;Z)V

    invoke-static {p0, v0}, Lher/mod/HerSceneFX;->syncSnowOnActivity(Landroid/app/Activity;Z)V

    invoke-static {p0, v0}, Lher/mod/HerSceneFX;->syncTopGarlandOnActivity(Landroid/app/Activity;Z)V

    invoke-static {p0, v0}, Lher/mod/HerMusicIsland;->syncOnActivity(Landroid/app/Activity;Z)V

    invoke-static {p0}, Lher/mod/HerCatsOverlay;->onActivityPaused(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void
.end method

.method public static onActivityResumed(Landroid/app/Activity;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-static {p0}, Lher/mod/HerSceneFX;->syncFrostOnActivity(Landroid/app/Activity;)V

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lher/mod/HerSceneFX;->syncEmbersOnActivity(Landroid/app/Activity;Z)V

    invoke-static {p0, v0}, Lher/mod/HerSceneFX;->syncSnowOnActivity(Landroid/app/Activity;Z)V

    invoke-static {p0, v0}, Lher/mod/HerSceneFX;->syncTopGarlandOnActivity(Landroid/app/Activity;Z)V

    invoke-static {}, Lher/mod/HerSceneFX;->syncAllChatsRoots()V

    invoke-static {p0, v0}, Lher/mod/HerMusicIsland;->syncOnActivity(Landroid/app/Activity;Z)V

    invoke-static {p0}, Lher/mod/HerCatsOverlay;->onActivityResumed(Landroid/app/Activity;)V

    invoke-static {p0}, Lher/mod/HerWhatsNew;->maybeShow(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void

    :cond_1
    :goto_1
    return-void
.end method

.method public static refreshAll()V
    .locals 5

    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v0}, Lher/mod/HerSceneFX;->syncFrostOnActivity(Landroid/app/Activity;)V

    invoke-static {v0, v1}, Lher/mod/HerSceneFX;->syncEmbersOnActivity(Landroid/app/Activity;Z)V

    invoke-static {v0, v1}, Lher/mod/HerSceneFX;->syncSnowOnActivity(Landroid/app/Activity;Z)V

    invoke-static {v0, v1}, Lher/mod/HerSceneFX;->syncTopGarlandOnActivity(Landroid/app/Activity;Z)V

    :cond_0
    invoke-static {}, Lher/mod/HerSceneFX;->syncAllChatsRoots()V

    sget-object v0, Lher/mod/HerSceneFX;->FROST_VIEWS:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    sget-object v2, Lher/mod/HerSceneFX;->FROST_VIEWS:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    :goto_0
    if-ltz v2, :cond_3

    sget-object v3, Lher/mod/HerSceneFX;->FROST_VIEWS:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lher/mod/HerSceneFX$FrostOverlayView;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lher/mod/HerSceneFX$FrostOverlayView;->isAttachedToWindow()Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Lher/mod/HerSceneFX$FrostOverlayView;->reloadConfig()V

    goto :goto_2

    :cond_2
    :goto_1
    sget-object v3, Lher/mod/HerSceneFX;->FROST_VIEWS:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :goto_2
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    sget-object v2, Lher/mod/HerSceneFX;->EMBERS_VIEWS:Ljava/util/List;

    monitor-enter v2

    :try_start_1
    sget-object v0, Lher/mod/HerSceneFX;->EMBERS_VIEWS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v1

    :goto_3
    if-ltz v0, :cond_6

    sget-object v3, Lher/mod/HerSceneFX;->EMBERS_VIEWS:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lher/mod/HerSceneFX$EmbersView;

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Lher/mod/HerSceneFX$EmbersView;->isAttachedToWindow()Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_4

    :cond_4
    invoke-virtual {v3}, Lher/mod/HerSceneFX$EmbersView;->reloadConfig()V

    goto :goto_5

    :cond_5
    :goto_4
    sget-object v3, Lher/mod/HerSceneFX;->EMBERS_VIEWS:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :goto_5
    add-int/lit8 v0, v0, -0x1

    goto :goto_3

    :cond_6
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    sget-object v0, Lher/mod/HerSceneFX;->SNOW_VIEWS:Ljava/util/List;

    monitor-enter v0

    :try_start_2
    sget-object v2, Lher/mod/HerSceneFX;->SNOW_VIEWS:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    :goto_6
    if-ltz v2, :cond_9

    sget-object v3, Lher/mod/HerSceneFX;->SNOW_VIEWS:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lher/mod/HerSceneFX$SnowView;

    if-eqz v3, :cond_8

    invoke-virtual {v3}, Lher/mod/HerSceneFX$SnowView;->isAttachedToWindow()Z

    move-result v4

    if-nez v4, :cond_7

    goto :goto_7

    :cond_7
    invoke-virtual {v3}, Lher/mod/HerSceneFX$SnowView;->reloadConfig()V

    goto :goto_8

    :cond_8
    :goto_7
    sget-object v3, Lher/mod/HerSceneFX;->SNOW_VIEWS:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :goto_8
    add-int/lit8 v2, v2, -0x1

    goto :goto_6

    :cond_9
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    sget-object v2, Lher/mod/HerSceneFX;->TOP_GARLANDS:Ljava/util/List;

    monitor-enter v2

    :try_start_3
    sget-object v0, Lher/mod/HerSceneFX;->TOP_GARLANDS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v1

    :goto_9
    if-ltz v0, :cond_c

    sget-object v3, Lher/mod/HerSceneFX;->TOP_GARLANDS:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lher/mod/HerSceneFX$GarlandTopView;

    if-eqz v3, :cond_b

    invoke-virtual {v3}, Lher/mod/HerSceneFX$GarlandTopView;->isAttachedToWindow()Z

    move-result v4

    if-nez v4, :cond_a

    goto :goto_a

    :cond_a
    invoke-virtual {v3}, Lher/mod/HerSceneFX$GarlandTopView;->reloadConfig()V

    goto :goto_b

    :cond_b
    :goto_a
    sget-object v3, Lher/mod/HerSceneFX;->TOP_GARLANDS:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :goto_b
    add-int/lit8 v0, v0, -0x1

    goto :goto_9

    :cond_c
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    sget-object v0, Lher/mod/HerSceneFX;->GLOW_VIEWS:Ljava/util/List;

    monitor-enter v0

    :try_start_4
    sget-object v2, Lher/mod/HerSceneFX;->GLOW_VIEWS:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    :goto_c
    if-ltz v2, :cond_f

    sget-object v1, Lher/mod/HerSceneFX;->GLOW_VIEWS:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lher/mod/HerSceneFX$ChatGlowView;

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Lher/mod/HerSceneFX$ChatGlowView;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_d

    goto :goto_d

    :cond_d
    invoke-virtual {v1}, Lher/mod/HerSceneFX$ChatGlowView;->reloadConfig()V

    goto :goto_e

    :cond_e
    :goto_d
    sget-object v1, Lher/mod/HerSceneFX;->GLOW_VIEWS:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :goto_e
    add-int/lit8 v2, v2, -0x1

    goto :goto_c

    :cond_f
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v1

    :catchall_1
    move-exception v0

    :try_start_5
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0

    :catchall_2
    move-exception v1

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw v1

    :catchall_3
    move-exception v0

    :try_start_7
    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    throw v0

    :catchall_4
    move-exception v1

    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    throw v1
.end method

.method private static registerChatsRoot(Landroid/view/ViewGroup;)V
    .locals 5

    sget-object v0, Lher/mod/HerSceneFX;->CHATS_ROOTS:Ljava/util/List;

    monitor-enter v0

    nop

    :try_start_0
    sget-object v1, Lher/mod/HerSceneFX;->CHATS_ROOTS:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    :goto_0
    if-ltz v1, :cond_2

    sget-object v4, Lher/mod/HerSceneFX;->CHATS_ROOTS:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    if-nez v4, :cond_0

    sget-object v4, Lher/mod/HerSceneFX;->CHATS_ROOTS:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    if-ne v4, p0, :cond_1

    move v3, v2

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_2
    if-nez v3, :cond_3

    sget-object v1, Lher/mod/HerSceneFX;->CHATS_ROOTS:Ljava/util/List;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static setLoginScreenActive(Z)V
    .locals 0

    sput-boolean p0, Lher/mod/HerSceneFX;->onLoginScreen:Z

    invoke-static {}, Lher/mod/HerSceneFX;->refreshAll()V

    return-void
.end method

.method public static shouldShowAnyChatFx(Landroid/content/Context;)Z
    .locals 1

    invoke-static {p0}, Lher/mod/HerSceneFX;->isGlowEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lher/mod/HerSceneFX;->isGarlandOn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lher/mod/HerSceneFX;->isGlowEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static showGlowSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    if-eqz v0, :cond_2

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

    const/4 v2, 0x2

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/4 v10, 0x1

    invoke-static {v0, v10}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v11

    invoke-static {v0, v1, v10}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v12

    const-string v2, "\u041d\u043e\u0432\u043e\u0433\u043e\u0434\u043d\u044f\u044f \u043f\u043e\u0434\u0441\u0432\u0435\u0442\u043a\u0430 \u0447\u0430\u0442\u043e\u0432"

    const-string v3, "\u041e\u0441\u0432\u0435\u0449\u0430\u0435\u0442 \u043f\u043e\u043b\u043e\u0432\u0438\u043d\u0443 \u0441\u043f\u0438\u0441\u043a\u0430 \u0447\u0430\u0442\u043e\u0432 \u043d\u0430\u0441\u0442\u0440\u0430\u0438\u0432\u0430\u0435\u043c\u044b\u043c \u0441\u0432\u0435\u0447\u0435\u043d\u0438\u0435\u043c \u0438 \u043c\u044f\u0433\u043a\u043e\u0439 \u0433\u0438\u0440\u043b\u044f\u043d\u0434\u043e\u0439."

    invoke-static {v12, v1, v2, v3}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget v3, v1, Lher/mod/HerTheme;->surfaceElevated:I

    iget v4, v1, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v5, 0x41800000    # 16.0f

    mul-float/2addr v5, v9

    invoke-static {v3, v4, v6, v5}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v13, Lher/mod/HerSceneFX$ChatGlowView;

    invoke-direct {v13, v0}, Lher/mod/HerSceneFX$ChatGlowView;-><init>(Landroid/content/Context;)V

    invoke-static {v13, v10}, Lher/mod/HerSceneFX$ChatGlowView;->-$$Nest$fputpreviewMode(Lher/mod/HerSceneFX$ChatGlowView;Z)V

    invoke-virtual {v13}, Lher/mod/HerSceneFX$ChatGlowView;->reloadConfig()V

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x42b80000    # 92.0f

    mul-float/2addr v5, v9

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/4 v14, -0x1

    invoke-direct {v4, v14, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {v2, v14, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v13, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {v2, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v4, v9

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v12, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v15, Landroid/widget/ScrollView;

    invoke-direct {v15, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    invoke-virtual {v15, v7}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    nop

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGlowEnabled(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerSceneFX$8;

    invoke-direct {v5, v0, v13, v8}, Lher/mod/HerSceneFX$8;-><init>(Landroid/app/Activity;Lher/mod/HerSceneFX$ChatGlowView;Ljava/lang/Runnable;)V

    move-object v3, v2

    const-string v2, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u043f\u043e\u0434\u0441\u0432\u0435\u0442\u043a\u0443"

    move-object/from16 v16, v3

    const-string v3, "\u0421\u0432\u0435\u0447\u0435\u043d\u0438\u0435 \u0432 \u0441\u043f\u0438\u0441\u043a\u0435 \u0447\u0430\u0442\u043e\u0432"

    move-object/from16 v10, v16

    invoke-static/range {v0 .. v5}, Lher/mod/HerSceneFX;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandOn(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerSceneFX$9;

    invoke-direct {v5, v0, v13}, Lher/mod/HerSceneFX$9;-><init>(Landroid/app/Activity;Lher/mod/HerSceneFX$ChatGlowView;)V

    const-string v2, "\u0413\u0438\u0440\u043b\u044f\u043d\u0434\u0430 \u043e\u0433\u043e\u043d\u044c\u043a\u043e\u0432"

    const-string v3, "\u0421\u0432\u0435\u0442\u044f\u0449\u0438\u0435\u0441\u044f \u043b\u0430\u043c\u043f\u043e\u0447\u043a\u0438 \u043d\u0430 \u0434\u0443\u0433\u0435 \u043f\u0440\u043e\u0432\u043e\u0434\u0430"

    invoke-static/range {v0 .. v5}, Lher/mod/HerSceneFX;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandTopOn(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerSceneFX$10;

    invoke-direct {v5, v0, v13}, Lher/mod/HerSceneFX$10;-><init>(Landroid/app/Activity;Lher/mod/HerSceneFX$ChatGlowView;)V

    const-string v2, "\u0413\u0438\u0440\u043b\u044f\u043d\u0434\u0430 \u043f\u043e\u0432\u0435\u0440\u0445 \u0448\u0430\u043f\u043a\u0438"

    const-string v3, "\u041e\u0442\u043e\u0431\u0440\u0430\u0436\u0430\u0442\u044c \u043b\u0430\u043c\u043f\u043e\u0447\u043a\u0438 \u0432 \u0441\u0430\u043c\u043e\u043c \u0432\u0435\u0440\u0445\u0443 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f"

    invoke-static/range {v0 .. v5}, Lher/mod/HerSceneFX;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandMulti(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerSceneFX$11;

    invoke-direct {v5, v0, v13}, Lher/mod/HerSceneFX$11;-><init>(Landroid/app/Activity;Lher/mod/HerSceneFX$ChatGlowView;)V

    const-string v2, "\u041f\u0430\u043b\u0438\u0442\u0440\u0430 \u0441\u0442\u0438\u043b\u044f"

    const-string v3, "\u0418\u0441\u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u044c \u043e\u0442\u0442\u0435\u043d\u043a\u0438 \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u043e\u0433\u043e \u0441\u0442\u0438\u043b\u044f \u0432\u043c\u0435\u0441\u0442\u043e \u043e\u0434\u043d\u043e\u0433\u043e \u0446\u0432\u0435\u0442\u0430"

    invoke-static/range {v0 .. v5}, Lher/mod/HerSceneFX;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandBeatOn(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerSceneFX$12;

    invoke-direct {v5, v0, v13}, Lher/mod/HerSceneFX$12;-><init>(Landroid/app/Activity;Lher/mod/HerSceneFX$ChatGlowView;)V

    const-string v2, "\u041f\u0443\u043b\u044c\u0441\u0430\u0446\u0438\u044f \u043f\u043e\u0434 \u043c\u0443\u0437\u044b\u043a\u0443"

    const-string v3, "\u041c\u044f\u0433\u043a\u043e\u0435 \u0434\u044b\u0445\u0430\u043d\u0438\u0435 \u043b\u0430\u043c\u043f\u043e\u0447\u0435\u043a, \u043a\u043e\u0433\u0434\u0430 \u0438\u0433\u0440\u0430\u0435\u0442 \u0442\u0440\u0435\u043a"

    invoke-static/range {v0 .. v5}, Lher/mod/HerSceneFX;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->isEmbersOn(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerSceneFX$13;

    invoke-direct {v5, v0}, Lher/mod/HerSceneFX$13;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u0423\u0433\u043e\u043b\u044c\u043a\u0438 \u043a\u0430\u043c\u0438\u043d\u0430 \u0441\u043d\u0438\u0437\u0443"

    const-string v3, "\u0422\u0451\u043f\u043b\u044b\u0435 \u0438\u0441\u043a\u0440\u044b \u0443 \u043d\u0438\u0436\u043d\u0435\u0433\u043e \u043a\u0440\u0430\u044f \u044d\u043a\u0440\u0430\u043d\u0430"

    invoke-static/range {v0 .. v5}, Lher/mod/HerSceneFX;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Lher/mod/HerSceneFX$14;

    invoke-direct {v2, v11, v0, v8}, Lher/mod/HerSceneFX$14;-><init>(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/Runnable;)V

    const-string v3, "\u041f\u043e\u0437\u0438\u0446\u0438\u044f, \u0440\u0430\u0437\u043c\u0435\u0440 \u0438 \u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c \u043b\u0435\u043d\u0442\u044b"

    invoke-static {v0, v1, v3, v7, v2}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40800000    # 4.0f

    mul-float/2addr v5, v9

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v14

    iput v14, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v14, 0x41000000    # 8.0f

    mul-float/2addr v14, v9

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v10, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "\u0421\u0442\u0438\u043b\u044c \u0433\u0438\u0440\u043b\u044f\u043d\u0434\u044b"

    invoke-static {v0, v1, v2}, Lher/mod/HerSceneFX;->makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    sget-object v2, Lher/mod/HerSceneFX;->GARLAND_STYLE_NAMES:[Ljava/lang/String;

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGarlandStyle(Landroid/content/Context;)I

    move-result v3

    new-instance v4, Lher/mod/HerSceneFX$15;

    invoke-direct {v4, v0, v13}, Lher/mod/HerSceneFX$15;-><init>(Landroid/app/Activity;Lher/mod/HerSceneFX$ChatGlowView;)V

    invoke-static {v0, v1, v2, v3, v4}, Lher/mod/HerSceneFX;->makeChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u0426\u0432\u0435\u0442 \u043f\u043e\u0434\u0441\u0432\u0435\u0442\u043a\u0438"

    invoke-static {v0, v1, v2}, Lher/mod/HerSceneFX;->makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v7}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v3, v7, v4, v7, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    move v4, v7

    :goto_0
    sget-object v5, Lher/mod/HerSceneFX;->GLOW_PRESET_COLORS:[I

    array-length v5, v5

    const/high16 v17, 0x42100000    # 36.0f

    if-ge v4, v5, :cond_1

    sget-object v5, Lher/mod/HerSceneFX;->GLOW_PRESET_COLORS:[I

    aget v5, v5, v4

    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    move/from16 v18, v4

    const v4, 0x55ffffff    # 3.518437E13f

    invoke-static {v5, v4, v6}, Lher/mod/HerShapes;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v7, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    mul-float v17, v17, v9

    move/from16 v19, v6

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v6

    move/from16 v20, v9

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-direct {v4, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-static {v7}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v6, Lher/mod/HerSceneFX$16;

    invoke-direct {v6, v0, v5, v13}, Lher/mod/HerSceneFX$16;-><init>(Landroid/app/Activity;ILher/mod/HerSceneFX$ChatGlowView;)V

    invoke-virtual {v7, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v18, 0x1

    move/from16 v6, v19

    move/from16 v9, v20

    const/4 v7, 0x0

    goto :goto_0

    :cond_1
    move/from16 v20, v9

    new-instance v4, Lher/mod/HerSceneFX$17;

    invoke-direct {v4, v0, v1, v13}, Lher/mod/HerSceneFX$17;-><init>(Landroid/app/Activity;Lher/mod/HerTheme;Lher/mod/HerSceneFX$ChatGlowView;)V

    const-string v5, "HEX"

    const/4 v6, 0x0

    invoke-static {v0, v1, v5, v6, v4}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x41600000    # 14.0f

    mul-float v9, v20, v5

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v4, v5, v6, v7, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v5, 0x41480000    # 12.5f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    mul-float v9, v20, v17

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/4 v7, -0x2

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u041f\u043e\u0437\u0438\u0446\u0438\u044f \u0438 \u0440\u0435\u0436\u0438\u043c"

    invoke-static {v0, v1, v2}, Lher/mod/HerSceneFX;->makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u0421\u043d\u0438\u0437\u0443"

    const-string v3, "\u0421 \u043e\u0431\u0435\u0438\u0445"

    const-string v4, "\u0421\u0432\u0435\u0440\u0445\u0443"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGlowPos(Landroid/content/Context;)I

    move-result v3

    new-instance v4, Lher/mod/HerSceneFX$18;

    invoke-direct {v4, v0, v13}, Lher/mod/HerSceneFX$18;-><init>(Landroid/app/Activity;Lher/mod/HerSceneFX$ChatGlowView;)V

    invoke-static {v0, v1, v2, v3, v4}, Lher/mod/HerSceneFX;->makeChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float v9, v20, v4

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v5, 0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "\u0414\u044b\u0445\u0430\u043d\u0438\u0435"

    const-string v3, "\u041f\u0435\u0440\u0435\u043b\u0438\u0432"

    const-string v4, "\u0421\u0442\u0430\u0442\u0438\u043a\u0430"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGlowMode(Landroid/content/Context;)I

    move-result v3

    new-instance v4, Lher/mod/HerSceneFX$19;

    invoke-direct {v4, v0, v13}, Lher/mod/HerSceneFX$19;-><init>(Landroid/app/Activity;Lher/mod/HerSceneFX$ChatGlowView;)V

    invoke-static {v0, v1, v2, v3, v4}, Lher/mod/HerSceneFX;->makeChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGlowIntensity(Landroid/content/Context;)I

    move-result v2

    add-int/lit8 v3, v2, -0xa

    new-instance v7, Lher/mod/HerSceneFX$20;

    invoke-direct {v7, v0, v13}, Lher/mod/HerSceneFX$20;-><init>(Landroid/app/Activity;Lher/mod/HerSceneFX$ChatGlowView;)V

    const-string v2, "\u042f\u0440\u043a\u043e\u0441\u0442\u044c"

    const/16 v4, 0x5a

    const/16 v5, 0xa

    const-string v6, "%"

    invoke-static/range {v0 .. v7}, Lher/mod/HerSceneFX;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IIILjava/lang/String;Lher/mod/HerSceneFX$OnVal;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGlowHeight(Landroid/content/Context;)I

    move-result v2

    add-int/lit8 v3, v2, -0x19

    new-instance v7, Lher/mod/HerSceneFX$21;

    invoke-direct {v7, v0, v13}, Lher/mod/HerSceneFX$21;-><init>(Landroid/app/Activity;Lher/mod/HerSceneFX$ChatGlowView;)V

    const-string v2, "\u041e\u0441\u0432\u0435\u0449\u0430\u0435\u043c\u0430\u044f \u0437\u043e\u043d\u0430"

    const/16 v4, 0x3c

    const/16 v5, 0x19

    const-string v6, "% \u044d\u043a\u0440\u0430\u043d\u0430"

    invoke-static/range {v0 .. v7}, Lher/mod/HerSceneFX;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IIILjava/lang/String;Lher/mod/HerSceneFX$OnVal;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v15, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x13b

    invoke-static {v0, v3}, Lher/mod/HerSheet;->resolveMaxBodyHeight(Landroid/content/Context;I)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41400000    # 12.0f

    mul-float v9, v20, v3

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v12, v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lher/mod/HerSceneFX$22;

    invoke-direct {v2, v11, v8}, Lher/mod/HerSceneFX$22;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    const-string v3, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const/4 v5, 0x1

    invoke-static {v0, v1, v3, v5, v2}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v12}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    invoke-static {v11, v12, v5}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public static showSnowSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 13

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v2

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v7, 0x1

    invoke-static {p0, v7}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v8

    invoke-static {p0, v2, v7}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v9

    const-string v1, "\u041f\u0440\u0438\u043d\u0443\u0434\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0439 \u0441\u043d\u0435\u0433"

    const-string v3, "\u041b\u0451\u0433\u043a\u0438\u0439 Canvas-\u043e\u0432\u0435\u0440\u043b\u0435\u0439 60\u2013120 \u0413\u0446, \u043d\u0435 \u0431\u043b\u043e\u043a\u0438\u0440\u0443\u0435\u0442 \u043d\u0430\u0436\u0430\u0442\u0438\u044f \u0432 \u0447\u0430\u0442\u0430\u0445 \u0438 \u043c\u0435\u043d\u044e."

    invoke-static {v9, v2, v1, v3}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v10, Landroid/widget/ScrollView;

    invoke-direct {v10, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    nop

    invoke-static {p0}, Lher/mod/HerSceneFX;->isSnowEnabled(Landroid/content/Context;)Z

    move-result v5

    new-instance v6, Lher/mod/HerSceneFX$1;

    invoke-direct {v6, p0, p1}, Lher/mod/HerSceneFX$1;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    const-string v3, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0441\u043d\u0435\u0433\u043e\u043f\u0430\u0434"

    const-string v4, "\u041b\u0435\u0442\u044f\u0442 \u0441\u043d\u0435\u0436\u0438\u043d\u043a\u0438 \u043f\u043e\u0432\u0435\u0440\u0445 \u044d\u043a\u0440\u0430\u043d\u0430"

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lher/mod/HerSceneFX;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v12, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p0, "\u041f\u043b\u043e\u0442\u043d\u043e\u0441\u0442\u044c"

    invoke-static {v1, v2, p0}, Lher/mod/HerSceneFX;->makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v12, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p0, "\u0421\u0440\u0435\u0434\u043d\u0438\u0439"

    const-string v3, "\u0421\u043d\u0435\u0433\u043e\u043f\u0430\u0434"

    const-string v4, "\u0421\u043b\u0430\u0431\u044b\u0439"

    filled-new-array {v4, p0, v3}, [Ljava/lang/String;

    move-result-object p0

    const-string v3, "her_snow_density"

    invoke-static {v1, v3, v7}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    new-instance v4, Lher/mod/HerSceneFX$2;

    invoke-direct {v4, v1}, Lher/mod/HerSceneFX$2;-><init>(Landroid/app/Activity;)V

    invoke-static {v1, v2, p0, v3, v4}, Lher/mod/HerSceneFX;->makeChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v12, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p0, "\u0421\u043a\u043e\u0440\u043e\u0441\u0442\u044c"

    invoke-static {v1, v2, p0}, Lher/mod/HerSceneFX;->makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v12, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p0, "\u041e\u0431\u044b\u0447\u043d\u043e"

    const-string v3, "\u041c\u0435\u0442\u0435\u043b\u044c"

    const-string v4, "\u0422\u0438\u0445\u043e"

    filled-new-array {v4, p0, v3}, [Ljava/lang/String;

    move-result-object p0

    const-string v3, "her_snow_speed"

    invoke-static {v1, v3, v7}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    new-instance v4, Lher/mod/HerSceneFX$3;

    invoke-direct {v4, v1}, Lher/mod/HerSceneFX$3;-><init>(Landroid/app/Activity;)V

    invoke-static {v1, v2, p0, v3, v4}, Lher/mod/HerSceneFX;->makeChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v12, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p0, "\u0420\u0430\u0437\u043c\u0435\u0440 \u0441\u043d\u0435\u0436\u0438\u043d\u043e\u043a"

    invoke-static {v1, v2, p0}, Lher/mod/HerSceneFX;->makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v12, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p0, "\u0421\u0440\u0435\u0434\u043d\u0438\u0435"

    const-string v3, "\u041a\u0440\u0443\u043f\u043d\u044b\u0435"

    const-string v4, "\u041c\u0435\u043b\u043a\u0438\u0435"

    filled-new-array {v4, p0, v3}, [Ljava/lang/String;

    move-result-object p0

    const-string v3, "her_snow_size"

    invoke-static {v1, v3, v7}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    new-instance v4, Lher/mod/HerSceneFX$4;

    invoke-direct {v4, v1}, Lher/mod/HerSceneFX$4;-><init>(Landroid/app/Activity;)V

    invoke-static {v1, v2, p0, v3, v4}, Lher/mod/HerSceneFX;->makeChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v12, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v1}, Lher/mod/HerBadgePerks;->hasCrystalSnowPerk(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string v3, "\u0424\u043e\u0440\u043c\u0430 (\u043a\u0440\u0438\u0441\u0442\u0430\u043b\u043b\u044b \u043e\u0442\u043a\u0440\u044b\u0442\u044b)"

    goto :goto_0

    :cond_1
    const-string v3, "\u0424\u043e\u0440\u043c\u0430 (\u043a\u0440\u0438\u0441\u0442\u0430\u043b\u043b\u044b \u0437\u0430 \u0440\u0435\u0434\u043a\u0438\u0439 \u0437\u043d\u0430\u0447\u043e\u043a)"

    :goto_0
    invoke-static {v1, v2, v3}, Lher/mod/HerSceneFX;->makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "\u041a\u0440\u0438\u0441\u0442\u0430\u043b\u043b\u044b*"

    const-string v4, "\u041c\u0438\u043a\u0441*"

    const-string v5, "\u0425\u043b\u043e\u043f\u044c\u044f"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    if-eqz p0, :cond_2

    const-string v4, "her_snow_style"

    invoke-static {v1, v4, v11}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    goto :goto_1

    :cond_2
    move v4, v11

    :goto_1
    new-instance v5, Lher/mod/HerSceneFX$5;

    invoke-direct {v5, p0, v1}, Lher/mod/HerSceneFX$5;-><init>(ZLandroid/app/Activity;)V

    invoke-static {v1, v2, v3, v4, v5}, Lher/mod/HerSceneFX;->makeChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v12, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p0, "\u0413\u0434\u0435 \u043f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c"

    invoke-static {v1, v2, p0}, Lher/mod/HerSceneFX;->makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v12, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p0, "\u0412\u0435\u0437\u0434\u0435"

    const-string v3, "\u0411\u0435\u0437 \u0432\u0445\u043e\u0434\u0430"

    filled-new-array {p0, v3}, [Ljava/lang/String;

    move-result-object p0

    const-string v3, "her_snow_scope"

    invoke-static {v1, v3, v11}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    new-instance v4, Lher/mod/HerSceneFX$6;

    invoke-direct {v4, v1}, Lher/mod/HerSceneFX$6;-><init>(Landroid/app/Activity;)V

    invoke-static {v1, v2, p0, v3, v4}, Lher/mod/HerSceneFX;->makeChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v12, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v12}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0xe6

    invoke-static {v1, v3}, Lher/mod/HerSheet;->resolveMaxBodyHeight(Landroid/content/Context;I)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {p0, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41400000    # 12.0f

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v9, v10, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Lher/mod/HerSceneFX$7;

    invoke-direct {p0, v8, p1}, Lher/mod/HerSceneFX$7;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    const-string p1, "\u0413\u043e\u0442\u043e\u0432\u043e"

    invoke-static {v1, v2, p1, v7, p0}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v9, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v9}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    invoke-static {v8, v9, v7}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_3
    :goto_2
    return-void
.end method

.method private static styleChip(Landroid/widget/TextView;Lher/mod/HerTheme;IFZ)V
    .locals 2

    if-eqz p4, :cond_0

    iget v0, p1, Lher/mod/HerTheme;->onPrimaryAccent:I

    goto :goto_0

    :cond_0
    iget v0, p1, Lher/mod/HerTheme;->textPrimary:I

    :goto_0
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v0, "sans-serif-medium"

    invoke-static {v0, p4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    nop

    if-eqz p4, :cond_1

    iget v0, p1, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_1

    :cond_1
    iget v0, p1, Lher/mod/HerTheme;->surfaceElevated:I

    :goto_1
    iget v1, p1, Lher/mod/HerTheme;->primaryContainer:I

    if-eqz p4, :cond_2

    const/4 p1, 0x0

    goto :goto_2

    :cond_2
    iget p1, p1, Lher/mod/HerTheme;->strokeSubtle:I

    :goto_2
    const p4, 0x4479c000    # 999.0f

    mul-float/2addr p3, p4

    invoke-static {v0, v1, p1, p2, p3}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static syncAllChatsRoots()V
    .locals 3

    sget-object v0, Lher/mod/HerSceneFX;->CHATS_ROOTS:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lher/mod/HerSceneFX;->CHATS_ROOTS:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_1

    sget-object v2, Lher/mod/HerSceneFX;->CHATS_ROOTS:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    if-nez v2, :cond_0

    sget-object v2, Lher/mod/HerSceneFX;->CHATS_ROOTS:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    invoke-static {v2}, Lher/mod/HerSceneFX;->mountOrUpdateChatGlow(Landroid/view/ViewGroup;)V

    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static syncEmbersOnActivity(Landroid/app/Activity;Z)V
    .locals 3

    if-eqz p0, :cond_6

    const-string v0, "one.me.android.MainActivity"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    instance-of v1, v0, Landroid/widget/FrameLayout;

    if-nez v1, :cond_2

    return-void

    :cond_2
    check-cast v0, Landroid/widget/FrameLayout;

    invoke-static {v0}, Lher/mod/HerSceneFX;->findEmbers(Landroid/widget/FrameLayout;)Lher/mod/HerSceneFX$EmbersView;

    move-result-object v1

    invoke-static {p0}, Lher/mod/HerLayoutEditor;->isEmbersOn(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_4

    if-eqz v1, :cond_3

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_3
    return-void

    :cond_4
    if-nez v1, :cond_5

    new-instance v1, Lher/mod/HerSceneFX$EmbersView;

    invoke-direct {v1, p0}, Lher/mod/HerSceneFX$EmbersView;-><init>(Landroid/content/Context;)V

    const p0, 0x7f6100c4

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0, v2}, Lher/mod/HerSceneFX$EmbersView;->setTag(ILjava/lang/Object;)V

    const/4 p0, 0x0

    invoke-virtual {v1, p0}, Lher/mod/HerSceneFX$EmbersView;->setClickable(Z)V

    invoke-virtual {v1, p0}, Lher/mod/HerSceneFX$EmbersView;->setFocusable(Z)V

    const/4 p0, 0x2

    invoke-virtual {v1, p0}, Lher/mod/HerSceneFX$EmbersView;->setImportantForAccessibility(I)V

    const/high16 p0, 0x44740000    # 976.0f

    invoke-virtual {v1, p0}, Lher/mod/HerSceneFX$EmbersView;->setElevation(F)V

    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object p0, Lher/mod/HerSceneFX;->EMBERS_VIEWS:Ljava/util/List;

    monitor-enter p0

    :try_start_0
    sget-object v0, Lher/mod/HerSceneFX;->EMBERS_VIEWS:Ljava/util/List;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit p0

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_5
    :goto_1
    invoke-virtual {v1}, Lher/mod/HerSceneFX$EmbersView;->reloadConfig()V

    invoke-virtual {v1, p1}, Lher/mod/HerSceneFX$EmbersView;->setRunning(Z)V

    invoke-virtual {v1}, Lher/mod/HerSceneFX$EmbersView;->bringToFront()V

    return-void

    :cond_6
    :goto_2
    return-void
.end method

.method public static syncFrostOnActivity(Landroid/app/Activity;)V
    .locals 3

    if-eqz p0, :cond_6

    const-string v0, "one.me.android.MainActivity"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    instance-of v1, v0, Landroid/widget/FrameLayout;

    if-nez v1, :cond_2

    return-void

    :cond_2
    check-cast v0, Landroid/widget/FrameLayout;

    invoke-static {v0}, Lher/mod/HerSceneFX;->findFrost(Landroid/widget/FrameLayout;)Lher/mod/HerSceneFX$FrostOverlayView;

    move-result-object v1

    invoke-static {p0}, Lher/mod/HerLayoutEditor;->isFrostOn(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_4

    if-eqz v1, :cond_3

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_3
    return-void

    :cond_4
    if-nez v1, :cond_5

    new-instance v1, Lher/mod/HerSceneFX$FrostOverlayView;

    invoke-direct {v1, p0}, Lher/mod/HerSceneFX$FrostOverlayView;-><init>(Landroid/content/Context;)V

    const p0, 0x7f6100c5

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0, v2}, Lher/mod/HerSceneFX$FrostOverlayView;->setTag(ILjava/lang/Object;)V

    const/4 p0, 0x0

    invoke-virtual {v1, p0}, Lher/mod/HerSceneFX$FrostOverlayView;->setClickable(Z)V

    invoke-virtual {v1, p0}, Lher/mod/HerSceneFX$FrostOverlayView;->setFocusable(Z)V

    const/4 p0, 0x2

    invoke-virtual {v1, p0}, Lher/mod/HerSceneFX$FrostOverlayView;->setImportantForAccessibility(I)V

    const/high16 p0, 0x44730000    # 972.0f

    invoke-virtual {v1, p0}, Lher/mod/HerSceneFX$FrostOverlayView;->setElevation(F)V

    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object p0, Lher/mod/HerSceneFX;->FROST_VIEWS:Ljava/util/List;

    monitor-enter p0

    :try_start_0
    sget-object v0, Lher/mod/HerSceneFX;->FROST_VIEWS:Ljava/util/List;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit p0

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_5
    :goto_1
    invoke-virtual {v1}, Lher/mod/HerSceneFX$FrostOverlayView;->reloadConfig()V

    invoke-virtual {v1}, Lher/mod/HerSceneFX$FrostOverlayView;->bringToFront()V

    return-void

    :cond_6
    :goto_2
    return-void
.end method

.method public static syncSnowOnActivity(Landroid/app/Activity;Z)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    instance-of v1, v0, Landroid/widget/FrameLayout;

    if-nez v1, :cond_2

    return-void

    :cond_2
    check-cast v0, Landroid/widget/FrameLayout;

    invoke-static {v0}, Lher/mod/HerSceneFX;->findSnowView(Landroid/widget/FrameLayout;)Lher/mod/HerSceneFX$SnowView;

    move-result-object v1

    invoke-static {p0}, Lher/mod/HerSceneFX;->isSnowEnabled(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_4

    if-eqz v1, :cond_3

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_3
    return-void

    :cond_4
    if-nez v1, :cond_5

    new-instance v1, Lher/mod/HerSceneFX$SnowView;

    invoke-direct {v1, p0}, Lher/mod/HerSceneFX$SnowView;-><init>(Landroid/content/Context;)V

    const p0, 0x7f6100c1

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0, v2}, Lher/mod/HerSceneFX$SnowView;->setTag(ILjava/lang/Object;)V

    const/4 p0, 0x0

    invoke-virtual {v1, p0}, Lher/mod/HerSceneFX$SnowView;->setClickable(Z)V

    invoke-virtual {v1, p0}, Lher/mod/HerSceneFX$SnowView;->setFocusable(Z)V

    const/4 p0, 0x2

    invoke-virtual {v1, p0}, Lher/mod/HerSceneFX$SnowView;->setImportantForAccessibility(I)V

    const/high16 p0, 0x44750000    # 980.0f

    invoke-virtual {v1, p0}, Lher/mod/HerSceneFX$SnowView;->setElevation(F)V

    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object p0, Lher/mod/HerSceneFX;->SNOW_VIEWS:Ljava/util/List;

    monitor-enter p0

    :try_start_0
    sget-object v2, Lher/mod/HerSceneFX;->SNOW_VIEWS:Ljava/util/List;

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit p0

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_5
    :goto_1
    invoke-virtual {v1}, Lher/mod/HerSceneFX$SnowView;->reloadConfig()V

    invoke-virtual {v1, p1}, Lher/mod/HerSceneFX$SnowView;->setRunning(Z)V

    invoke-virtual {v1}, Lher/mod/HerSceneFX$SnowView;->bringToFront()V

    invoke-static {v0}, Lher/mod/HerSceneFX;->findTopGarland(Landroid/widget/FrameLayout;)Lher/mod/HerSceneFX$GarlandTopView;

    move-result-object p0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->bringToFront()V

    :cond_6
    invoke-static {v0}, Lher/mod/HerCatsOverlay;->bringToFront(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method public static syncTopGarlandOnActivity(Landroid/app/Activity;Z)V
    .locals 8

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, "one.me.android.MainActivity"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    instance-of v1, v0, Landroid/widget/FrameLayout;

    if-nez v1, :cond_3

    return-void

    :cond_3
    check-cast v0, Landroid/widget/FrameLayout;

    invoke-static {v0}, Lher/mod/HerSceneFX;->findTopGarland(Landroid/widget/FrameLayout;)Lher/mod/HerSceneFX$GarlandTopView;

    move-result-object v1

    invoke-static {p0}, Lher/mod/HerSceneFX;->isGarlandOn(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    invoke-static {p0}, Lher/mod/HerSceneFX;->isGarlandTopOn(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x1

    goto :goto_1

    :cond_4
    move v2, v3

    :goto_1
    if-nez v2, :cond_6

    if-eqz v1, :cond_5

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_5
    return-void

    :cond_6
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p0}, Lher/mod/HerLayoutEditor;->getGarlandScalePct(Landroid/content/Context;)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    const/high16 v5, 0x41e00000    # 28.0f

    mul-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/high16 v6, 0x42380000    # 46.0f

    mul-float/2addr v6, v2

    mul-float/2addr v6, v4

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {p0}, Lher/mod/HerSheet;->resolveStatusBarHeight(Landroid/content/Context;)I

    move-result v5

    invoke-static {p0}, Lher/mod/HerLayoutEditor;->getGarlandOffsetYDp(Landroid/content/Context;)I

    move-result v6

    const/4 v7, 0x2

    sub-int/2addr v6, v7

    int-to-float v6, v6

    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v5, v2

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-nez v1, :cond_8

    new-instance v1, Lher/mod/HerSceneFX$GarlandTopView;

    invoke-direct {v1, p0}, Lher/mod/HerSceneFX$GarlandTopView;-><init>(Landroid/content/Context;)V

    const v5, 0x7f6100c3

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v5, v6}, Lher/mod/HerSceneFX$GarlandTopView;->setTag(ILjava/lang/Object;)V

    invoke-virtual {v1, v3}, Lher/mod/HerSceneFX$GarlandTopView;->setClickable(Z)V

    invoke-virtual {v1, v3}, Lher/mod/HerSceneFX$GarlandTopView;->setFocusable(Z)V

    invoke-virtual {v1, v7}, Lher/mod/HerSceneFX$GarlandTopView;->setImportantForAccessibility(I)V

    const v3, 0x44764000    # 985.0f

    invoke-virtual {v1, v3}, Lher/mod/HerSceneFX$GarlandTopView;->setElevation(F)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    const/16 v6, 0x30

    invoke-direct {v3, v5, v4, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v3, Lher/mod/HerSceneFX;->TOP_GARLANDS:Ljava/util/List;

    monitor-enter v3

    :try_start_0
    sget-object v2, Lher/mod/HerSceneFX;->TOP_GARLANDS:Ljava/util/List;

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit v3

    :cond_7
    goto :goto_2

    :catchall_0
    move-exception p0

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_8
    invoke-virtual {v1}, Lher/mod/HerSceneFX$GarlandTopView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    instance-of v3, v3, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v3, :cond_7

    invoke-virtual {v1}, Lher/mod/HerSceneFX$GarlandTopView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    iget v5, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v5, v4, :cond_9

    iget v5, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-eq v5, v2, :cond_a

    :cond_9
    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v1, v3}, Lher/mod/HerSceneFX$GarlandTopView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_a
    :goto_2
    invoke-virtual {v1}, Lher/mod/HerSceneFX$GarlandTopView;->reloadConfig()V

    invoke-virtual {v1, p1}, Lher/mod/HerSceneFX$GarlandTopView;->setRunning(Z)V

    invoke-virtual {v1}, Lher/mod/HerSceneFX$GarlandTopView;->bringToFront()V

    invoke-static {p0, p1}, Lher/mod/HerMusicIsland;->syncOnActivity(Landroid/app/Activity;Z)V

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->bringToFront(Landroid/widget/FrameLayout;)V

    return-void
.end method
