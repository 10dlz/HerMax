.class public final Lher/mod/HerCatsOverlay;
.super Ljava/lang/Object;
.source "HerCatsOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerCatsOverlay$CatStageView;,
        Lher/mod/HerCatsOverlay$FishTreat;,
        Lher/mod/HerCatsOverlay$Particle;,
        Lher/mod/HerCatsOverlay$CatEntity;
    }
.end annotation


# static fields
.field public static final ACC_NAMES:[Ljava/lang/String;

.field public static final PREF_CATS_MODE:Ljava/lang/String; = "her_cats_mode"

.field public static final PREF_CATS_ON:Ljava/lang/String; = "her_cats_enabled"

.field public static final PREF_CATS_SIZE:Ljava/lang/String; = "her_cats_size"

.field public static final PREF_CATS_SKIN:Ljava/lang/String; = "her_cats_skin"

.field public static final PREF_CATS_SOUND:Ljava/lang/String; = "her_cats_sound"

.field public static final PREF_CAT_ACC:Ljava/lang/String; = "her_cat_acc"

.field public static final PREF_CAT_ROAM:Ljava/lang/String; = "her_cat_roam"

.field public static final PREF_CAT_X:Ljava/lang/String; = "her_cat_pos_x_frac"

.field public static final PREF_CAT_XP:Ljava/lang/String; = "her_cat_xp"

.field public static final PREF_CAT_Y:Ljava/lang/String; = "her_cat_pos_y_frac"

.field public static final SKINS:[Ljava/lang/String;

.field public static final SKIN_NAMES:[Ljava/lang/String;

.field private static final STAGES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Lher/mod/HerCatsOverlay$CatStageView;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final TAG_CATS_OVERLAY:I = 0x7f6100d1

.field private static volatile cachedSkin:Ljava/lang/String;

.field private static volatile cachedSprite:Landroid/graphics/Bitmap;


# direct methods
.method static bridge synthetic -$$Nest$smclampF(FFF)F
    .locals 0

    invoke-static {p0, p1, p2}, Lher/mod/HerCatsOverlay;->clampF(FFF)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smstyleChip(Landroid/widget/TextView;Lher/mod/HerTheme;IFZ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lher/mod/HerCatsOverlay;->styleChip(Landroid/widget/TextView;Lher/mod/HerTheme;IFZ)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 10

    const-string v4, "\u041e\u0447\u043a\u0438"

    const-string v5, "\u041a\u043e\u0440\u043e\u043d\u0430*"

    const-string v0, "\u041d\u0435\u0442"

    const-string v1, "\u041a\u043e\u043b\u043f\u0430\u043a"

    const-string v2, "\u0428\u0430\u0440\u0444"

    const-string v3, "\u041d\u0430\u0443\u0448\u043d\u0438\u043a\u0438"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lher/mod/HerCatsOverlay;->ACC_NAMES:[Ljava/lang/String;

    const-string v8, "rainbow"

    const-string v9, "gold"

    const-string v1, "classic"

    const-string v2, "purple"

    const-string v3, "music"

    const-string v4, "send"

    const-string v5, "mint"

    const-string v6, "rose"

    const-string v7, "ice"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lher/mod/HerCatsOverlay;->SKINS:[Ljava/lang/String;

    const-string v8, "\u0420\u0430\u0434\u0443\u0433\u0430*"

    const-string v9, "\u0417\u043e\u043b\u043e\u0442\u043e\u0439*"

    const-string v1, "Her"

    const-string v2, "\u0424\u0438\u043e\u043b\u0435\u0442"

    const-string v3, "\u0414\u0438\u0434\u0436\u0435\u0439"

    const-string v4, "\u041f\u043e\u0447\u0442\u0430\u043b\u044c\u043e\u043d"

    const-string v5, "\u041c\u044f\u0442\u0430"

    const-string v6, "\u0421\u0430\u043a\u0443\u0440\u0430"

    const-string v7, "\u0417\u0438\u043c\u0430"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lher/mod/HerCatsOverlay;->SKIN_NAMES:[Ljava/lang/String;

    const-string v0, ""

    sput-object v0, Lher/mod/HerCatsOverlay;->cachedSkin:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lher/mod/HerCatsOverlay;->STAGES:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addQuickBtn(Landroid/app/Activity;Lher/mod/HerTheme;FLandroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p4, v0, p5}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p0

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p4, -0x1

    const/4 p5, -0x2

    invoke-direct {p1, p4, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p4, 0x40e00000    # 7.0f

    mul-float/2addr p2, p4

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p3, p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static addXp(Landroid/content/Context;I)V
    .locals 3

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_2

    if-gtz p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lher/mod/HerCatsOverlay;->getLevel(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0}, Lher/mod/HerCatsOverlay;->getXp(Landroid/content/Context;)I

    move-result v1

    add-int/2addr v1, p1

    const-string p1, "her_cat_xp"

    invoke-static {p0, p1, v1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    div-int/lit8 v1, v1, 0x19

    add-int/lit8 v1, v1, 0x1

    const/16 p1, 0x63

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    if-le p1, v0, :cond_1

    invoke-static {p0}, Lher/mod/HerCatsOverlay;->getFriendshipTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041a\u043e\u0442\u0438\u043a Her \u0432\u044b\u0440\u043e\u0441 \u0434\u043e Lv."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u00b7 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "!"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_1
    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public static bringToFront(Landroid/widget/FrameLayout;)V
    .locals 0

    invoke-static {p0}, Lher/mod/HerCatsOverlay;->findStage(Landroid/widget/FrameLayout;)Lher/mod/HerCatsOverlay$CatStageView;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->bringToFront()V

    :cond_0
    return-void
.end method

.method private static clampF(FFF)F
    .locals 0

    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private static findStage(Landroid/widget/FrameLayout;)Lher/mod/HerCatsOverlay$CatStageView;
    .locals 3

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Lher/mod/HerCatsOverlay$CatStageView;

    if-eqz v2, :cond_0

    const v2, 0x7f6100d1

    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    check-cast v1, Lher/mod/HerCatsOverlay$CatStageView;

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getAccessory(Landroid/content/Context;)I
    .locals 4

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "her_cat_acc"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    invoke-static {p0}, Lher/mod/HerBadgePerks;->hasKittyPerk(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-static {p0}, Lher/mod/HerBadgePerks;->hasVipCosmetics(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_0

    return v2

    :cond_0
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getFriendshipTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lher/mod/HerCatsOverlay;->getLevel(Landroid/content/Context;)I

    move-result p0

    const/16 v0, 0x14

    if-lt p0, v0, :cond_0

    const-string p0, "\u041b\u0435\u0433\u0435\u043d\u0434\u0430 Her"

    return-object p0

    :cond_0
    const/16 v0, 0xc

    if-lt p0, v0, :cond_1

    const-string p0, "\u0425\u0440\u0430\u043d\u0438\u0442\u0435\u043b\u044c"

    return-object p0

    :cond_1
    const/4 v0, 0x7

    if-lt p0, v0, :cond_2

    const-string p0, "\u041c\u0443\u0440\u043b\u044b\u043a\u0430"

    return-object p0

    :cond_2
    const/4 v0, 0x4

    if-lt p0, v0, :cond_3

    const-string p0, "\u041f\u0443\u0448\u0438\u0441\u0442\u0438\u043a"

    return-object p0

    :cond_3
    const/4 v0, 0x2

    if-lt p0, v0, :cond_4

    const-string p0, "\u0414\u0440\u0443\u0436\u043e\u043a"

    return-object p0

    :cond_4
    const-string p0, "\u041a\u043e\u0442\u0451\u043d\u043e\u043a"

    return-object p0
.end method

.method public static getLevel(Landroid/content/Context;)I
    .locals 1

    invoke-static {p0}, Lher/mod/HerCatsOverlay;->getXp(Landroid/content/Context;)I

    move-result p0

    div-int/lit8 p0, p0, 0x19

    add-int/lit8 p0, p0, 0x1

    const/16 v0, 0x63

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method public static getMode(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_cats_mode"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static getSize(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_cats_size"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static getSkin(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "her_cats_skin"

    const-string v2, "classic"

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "gold"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lher/mod/HerBadgePerks;->hasVipCosmetics(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    const-string v1, "rainbow"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Lher/mod/HerBadgePerks;->hasKittyPerk(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_1

    return-object v2

    :cond_1
    sget-object p0, Lher/mod/HerCatsOverlay;->SKINS:[Ljava/lang/String;

    array-length v1, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, p0, v3

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    return-object v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-object v2
.end method

.method public static getXp(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_cat_xp"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static isEnabled(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_cats_enabled"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isRoamOn(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_cat_roam"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isSoundOn(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_cats_sound"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static loadSprite(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 3

    invoke-static {p0}, Lher/mod/HerCatsOverlay;->getSkin(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lher/mod/HerCatsOverlay;->cachedSprite:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    sget-object v1, Lher/mod/HerCatsOverlay;->cachedSprite:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lher/mod/HerCatsOverlay;->cachedSkin:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object p0, Lher/mod/HerCatsOverlay;->cachedSprite:Landroid/graphics/Bitmap;

    return-object p0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hermax_cats/her_kitty_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_2

    sput-object v2, Lher/mod/HerCatsOverlay;->cachedSprite:Landroid/graphics/Bitmap;

    sput-object v0, Lher/mod/HerCatsOverlay;->cachedSkin:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    nop

    if-eqz v1, :cond_1

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_1
    return-object v2

    :cond_2
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception v2

    if-eqz v1, :cond_3

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v1

    :cond_4
    :goto_1
    const-string v1, "classic"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "hermax_cats/her_kitty_classic.png"

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    :try_start_6
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lher/mod/HerCatsOverlay;->cachedSprite:Landroid/graphics/Bitmap;

    sput-object v1, Lher/mod/HerCatsOverlay;->cachedSkin:Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    nop

    if-eqz p0, :cond_5

    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    :cond_5
    return-object v0

    :catchall_3
    move-exception v0

    if-eqz p0, :cond_6

    :try_start_8
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_2

    :catchall_4
    move-exception p0

    :try_start_9
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_2
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    :catchall_5
    move-exception p0

    :cond_7
    const/4 p0, 0x0

    return-object p0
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
    invoke-static {v11, p1, v5, v6, v2}, Lher/mod/HerCatsOverlay;->styleChip(Landroid/widget/TextView;Lher/mod/HerTheme;IFZ)V

    new-instance v2, Lher/mod/HerCatsOverlay$17;

    move-object v4, p1

    move-object/from16 v8, p4

    invoke-direct/range {v2 .. v8}, Lher/mod/HerCatsOverlay$17;-><init>([Landroid/widget/TextView;Lher/mod/HerTheme;IFILher/mod/HerSheet$OnPickListener;)V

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

    const/high16 p0, 0x41000000    # 8.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/high16 p1, 0x40a00000    # 5.0f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 p2, 0x0

    invoke-virtual {v1, p2, p0, p2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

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

.method public static onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    instance-of v0, p0, Landroid/widget/FrameLayout;

    if-nez v0, :cond_2

    return-void

    :cond_2
    check-cast p0, Landroid/widget/FrameLayout;

    invoke-static {p0}, Lher/mod/HerCatsOverlay;->findStage(Landroid/widget/FrameLayout;)Lher/mod/HerCatsOverlay$CatStageView;

    move-result-object p0

    if-eqz p0, :cond_3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lher/mod/HerCatsOverlay$CatStageView;->setRunning(Z)V

    :cond_3
    return-void
.end method

.method public static onActivityResumed(Landroid/app/Activity;)V
    .locals 3

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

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

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->findStage(Landroid/widget/FrameLayout;)Lher/mod/HerCatsOverlay$CatStageView;

    move-result-object v1

    invoke-static {p0}, Lher/mod/HerCatsOverlay;->isEnabled(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_4

    if-eqz v1, :cond_3

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_3
    return-void

    :cond_4
    if-nez v1, :cond_5

    new-instance v1, Lher/mod/HerCatsOverlay$CatStageView;

    invoke-direct {v1, p0}, Lher/mod/HerCatsOverlay$CatStageView;-><init>(Landroid/content/Context;)V

    const p0, 0x7f6100d1

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0, v2}, Lher/mod/HerCatsOverlay$CatStageView;->setTag(ILjava/lang/Object;)V

    const p0, 0x4478c000    # 995.0f

    invoke-virtual {v1, p0}, Lher/mod/HerCatsOverlay$CatStageView;->setElevation(F)V

    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object p0, Lher/mod/HerCatsOverlay;->STAGES:Ljava/util/List;

    monitor-enter p0

    :try_start_0
    sget-object v0, Lher/mod/HerCatsOverlay;->STAGES:Ljava/util/List;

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
    invoke-virtual {v1}, Lher/mod/HerCatsOverlay$CatStageView;->reloadConfig()V

    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Lher/mod/HerCatsOverlay$CatStageView;->setRunning(Z)V

    invoke-virtual {v1}, Lher/mod/HerCatsOverlay$CatStageView;->bringToFront()V

    return-void

    :cond_6
    :goto_2
    return-void
.end method

.method public static playMeow(Landroid/content/Context;)V
    .locals 5

    invoke-static {p0}, Lher/mod/HerCatsOverlay;->isSoundOn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "hermax_meow.ogg"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x64

    cmp-long v1, v1, v3

    if-gez v1, :cond_3

    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v1, "hermax_cats/meow.ogg"

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v2, 0x1000

    :try_start_2
    new-array v2, v2, [B

    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_2

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :cond_2
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p0, :cond_3

    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_4

    return-void

    :cond_4
    new-instance p0, Landroid/media/MediaPlayer;

    invoke-direct {p0}, Landroid/media/MediaPlayer;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    const v0, 0x3f0ccccd    # 0.55f

    invoke-virtual {p0, v0, v0}, Landroid/media/MediaPlayer;->setVolume(FF)V

    new-instance v0, Lher/mod/HerCatsOverlay$1;

    invoke-direct {v0}, Lher/mod/HerCatsOverlay$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    new-instance v0, Lher/mod/HerCatsOverlay$2;

    invoke-direct {v0}, Lher/mod/HerCatsOverlay$2;-><init>()V

    invoke-virtual {p0, v0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    invoke-virtual {p0}, Landroid/media/MediaPlayer;->prepare()V

    invoke-virtual {p0}, Landroid/media/MediaPlayer;->start()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_3

    :catchall_0
    move-exception v0

    :try_start_5
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p0, :cond_5

    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    :try_start_8
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception p0

    :goto_3
    nop

    return-void
.end method

.method public static refreshAll()V
    .locals 4

    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->onActivityResumed(Landroid/app/Activity;)V

    :cond_0
    sget-object v0, Lher/mod/HerCatsOverlay;->STAGES:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lher/mod/HerCatsOverlay;->STAGES:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_3

    sget-object v2, Lher/mod/HerCatsOverlay;->STAGES:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lher/mod/HerCatsOverlay$CatStageView;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lher/mod/HerCatsOverlay$CatStageView;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Lher/mod/HerCatsOverlay$CatStageView;->reloadConfig()V

    goto :goto_2

    :cond_2
    :goto_1
    sget-object v2, Lher/mod/HerCatsOverlay;->STAGES:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :goto_2
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_3
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static showCatsSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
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

    move-result v6

    const/4 v10, 0x1

    invoke-static {v0, v10}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v11

    invoke-static {v0, v1, v10}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v12

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->getLevel(Landroid/content/Context;)I

    move-result v2

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->getFriendshipTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u041a\u043e\u0442\u0438\u043a\u0438 \u0432 \u0447\u0430\u0442\u0430\u0445 \u00b7 Lv."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->getXp(Landroid/content/Context;)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0422\u0430\u043f \u2014 \u043f\u043e\u0433\u043b\u0430\u0434\u0438\u0442\u044c, \u0434\u0432\u043e\u0439\u043d\u043e\u0439 \u2014 \u0440\u044b\u0431\u043a\u0430, \u0437\u0430\u0436\u0430\u0442\u0438\u0435 \u2014 \u043c\u0435\u043d\u044e, \u043f\u0435\u0440\u0435\u0442\u0430\u0449\u0438\u0442\u044c \u0438\u043b\u0438 \u043a\u0438\u043d\u0443\u0442\u044c. \u041e\u043f\u044b\u0442: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " XP."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v1, v2, v3}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v13, Landroid/widget/ScrollView;

    invoke-direct {v13, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    nop

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->isEnabled(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerCatsOverlay$8;

    invoke-direct {v5, v0, v9}, Lher/mod/HerCatsOverlay$8;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    const-string v2, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u043a\u043e\u0442\u0438\u043a\u0430"

    const-string v3, "\u0416\u0438\u0432\u043e\u0439 \u043f\u0438\u0442\u043e\u043c\u0435\u0446 \u043f\u043e\u0432\u0435\u0440\u0445 \u0447\u0430\u0442\u043e\u0432 \u0438 \u043c\u0435\u043d\u044e"

    invoke-static/range {v0 .. v5}, Lher/mod/HerCatsOverlay;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->isSoundOn(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerCatsOverlay$9;

    invoke-direct {v5, v0}, Lher/mod/HerCatsOverlay$9;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u0417\u0432\u0443\u043a \u00ab\u043c\u044f\u0443\u00bb"

    const-string v3, "\u041a\u043e\u0440\u043e\u0442\u043a\u043e\u0435 \u043c\u044f\u0443\u043a\u0430\u043d\u044c\u0435 \u043f\u0440\u0438 \u043d\u0430\u0436\u0430\u0442\u0438\u0438"

    invoke-static/range {v0 .. v5}, Lher/mod/HerCatsOverlay;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->isRoamOn(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerCatsOverlay$10;

    invoke-direct {v5, v0}, Lher/mod/HerCatsOverlay$10;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u0416\u0438\u0432\u044b\u0435 \u043f\u0440\u043e\u0433\u0443\u043b\u043a\u0438"

    const-string v3, "\u041a\u043e\u0442\u0438\u043a \u0441\u0430\u043c \u0433\u0443\u043b\u044f\u0435\u0442 \u0438 \u0437\u0430\u0441\u044b\u043f\u0430\u0435\u0442 (zZ) \u043f\u0440\u0438 \u043f\u0440\u043e\u0441\u0442\u043e\u0435"

    invoke-static/range {v0 .. v5}, Lher/mod/HerCatsOverlay;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->isCatLocked(Landroid/content/Context;)Z

    move-result v4

    new-instance v5, Lher/mod/HerCatsOverlay$11;

    invoke-direct {v5, v0}, Lher/mod/HerCatsOverlay$11;-><init>(Landroid/app/Activity;)V

    const-string v2, "\u0417\u0430\u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043f\u043e\u0437\u0438\u0446\u0438\u044e"

    const-string v3, "\u0421\u043b\u0443\u0447\u0430\u0439\u043d\u044b\u0439 \u0441\u043a\u0440\u043e\u043b\u043b \u043d\u0435 \u0441\u0434\u0432\u0438\u043d\u0435\u0442 \u043a\u043e\u0442\u0438\u043a\u0430"

    invoke-static/range {v0 .. v5}, Lher/mod/HerCatsOverlay;->makeSwitchRow(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;ZLher/mod/HerSwitch$OnCheckedChangeListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u0410\u043a\u0441\u0435\u0441\u0441\u0443\u0430\u0440"

    invoke-static {v0, v1, v2}, Lher/mod/HerCatsOverlay;->makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    sget-object v2, Lher/mod/HerCatsOverlay;->ACC_NAMES:[Ljava/lang/String;

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->getAccessory(Landroid/content/Context;)I

    move-result v3

    new-instance v4, Lher/mod/HerCatsOverlay$12;

    invoke-direct {v4, v0}, Lher/mod/HerCatsOverlay$12;-><init>(Landroid/app/Activity;)V

    invoke-static {v0, v1, v2, v3, v4}, Lher/mod/HerCatsOverlay;->makeChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u0420\u0435\u0436\u0438\u043c"

    invoke-static {v0, v1, v2}, Lher/mod/HerCatsOverlay;->makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u041e\u0434\u0438\u043d \u043f\u0438\u0442\u043e\u043c\u0435\u0446"

    const-string v3, "\u0411\u0435\u0433\u0443\u043d\u044b (2)"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->getMode(Landroid/content/Context;)I

    move-result v3

    new-instance v4, Lher/mod/HerCatsOverlay$13;

    invoke-direct {v4, v0}, Lher/mod/HerCatsOverlay$13;-><init>(Landroid/app/Activity;)V

    invoke-static {v0, v1, v2, v3, v4}, Lher/mod/HerCatsOverlay;->makeChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u0420\u0430\u0437\u043c\u0435\u0440"

    invoke-static {v0, v1, v2}, Lher/mod/HerCatsOverlay;->makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u0421\u0440\u0435\u0434\u043d\u0438\u0439"

    const-string v3, "\u041a\u0440\u0443\u043f\u043d\u044b\u0439"

    const-string v4, "\u041c\u0430\u043b\u0435\u043d\u044c\u043a\u0438\u0439"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->getSize(Landroid/content/Context;)I

    move-result v3

    new-instance v4, Lher/mod/HerCatsOverlay$14;

    invoke-direct {v4, v0}, Lher/mod/HerCatsOverlay$14;-><init>(Landroid/app/Activity;)V

    invoke-static {v0, v1, v2, v3, v4}, Lher/mod/HerCatsOverlay;->makeChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u0421\u043a\u0438\u043d \u043a\u043e\u0442\u0438\u043a\u0430 (* \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442\u0441\u044f \u0437\u043d\u0430\u0447\u043a\u043e\u043c)"

    invoke-static {v0, v1, v2}, Lher/mod/HerCatsOverlay;->makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v14}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->getSkin(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0}, Lher/mod/HerBadgePerks;->hasVipCosmetics(Landroid/content/Context;)Z

    move-result v16

    invoke-static {v0}, Lher/mod/HerBadgePerks;->hasKittyPerk(Landroid/content/Context;)Z

    move-result v17

    sget-object v5, Lher/mod/HerCatsOverlay;->SKINS:[Ljava/lang/String;

    array-length v5, v5

    new-array v5, v5, [Landroid/widget/TextView;

    move v8, v14

    :goto_0
    sget-object v14, Lher/mod/HerCatsOverlay;->SKINS:[Ljava/lang/String;

    array-length v14, v14

    if-ge v8, v14, :cond_5

    nop

    sget-object v14, Lher/mod/HerCatsOverlay;->SKINS:[Ljava/lang/String;

    aget-object v14, v14, v8

    const-string v10, "gold"

    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    if-eqz v16, :cond_2

    :cond_1
    const-string v10, "rainbow"

    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    if-nez v17, :cond_3

    :cond_2
    const/4 v10, 0x1

    goto :goto_1

    :cond_3
    const/4 v10, 0x0

    :goto_1
    move/from16 v19, v10

    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sget-object v20, Lher/mod/HerCatsOverlay;->SKIN_NAMES:[Ljava/lang/String;

    aget-object v0, v20, v8

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextSize(F)V

    mul-float/2addr v0, v7

    move/from16 v18, v0

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/high16 v20, 0x40e00000    # 7.0f

    mul-float v20, v20, v7

    move-object/from16 v21, v2

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v2

    move-object/from16 v22, v3

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    move-result v3

    move-object/from16 v18, v5

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v10, v0, v2, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v10, v1, v6, v7, v0}, Lher/mod/HerCatsOverlay;->styleChip(Landroid/widget/TextView;Lher/mod/HerTheme;IFZ)V

    if-eqz v19, :cond_4

    const v0, 0x3f0ccccd    # 0.55f

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setAlpha(F)V

    :cond_4
    new-instance v0, Lher/mod/HerCatsOverlay$15;

    move-object/from16 v2, p0

    move-object v5, v1

    move-object v3, v14

    move/from16 v1, v19

    move-object/from16 v14, v21

    move-object/from16 v9, v22

    move-object/from16 v19, v4

    move-object/from16 v4, v18

    invoke-direct/range {v0 .. v8}, Lher/mod/HerCatsOverlay$15;-><init>(ZLandroid/app/Activity;Ljava/lang/String;[Landroid/widget/TextView;Lher/mod/HerTheme;IFI)V

    move-object v1, v2

    move-object v2, v0

    move-object v0, v1

    move-object v1, v5

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    aput-object v10, v4, v8

    invoke-virtual {v9, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v8, 0x1

    move-object v5, v4

    move-object v3, v9

    move-object v2, v14

    move-object/from16 v4, v19

    const/4 v10, 0x1

    const/4 v14, 0x0

    move-object/from16 v9, p1

    goto/16 :goto_0

    :cond_5
    move-object v14, v2

    move-object v9, v3

    invoke-virtual {v14, v9}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v15, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v13, v15}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0xe6

    invoke-static {v0, v3}, Lher/mod/HerSheet;->resolveMaxBodyHeight(Landroid/content/Context;I)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v18, 0x41400000    # 12.0f

    mul-float v7, v7, v18

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v12, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lher/mod/HerCatsOverlay$16;

    move-object/from16 v9, p1

    invoke-direct {v2, v11, v9}, Lher/mod/HerCatsOverlay$16;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    const-string v3, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const/4 v4, 0x1

    invoke-static {v0, v1, v3, v4, v2}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v12}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    invoke-static {v11, v12, v4}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_6
    :goto_2
    return-void
.end method

.method public static showQuickMenu(Landroid/app/Activity;)V
    .locals 9

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v2

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v3, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v7

    invoke-static {p0, v2, v0}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v8

    nop

    invoke-static {p0}, Lher/mod/HerCatsOverlay;->getLevel(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0}, Lher/mod/HerCatsOverlay;->getFriendshipTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041a\u043e\u0442\u0438\u043a Her \u00b7 Lv."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lher/mod/HerCatsOverlay;->getXp(Landroid/content/Context;)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041e\u043f\u044b\u0442 \u0434\u0440\u0443\u0436\u0431\u044b: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " XP \u00b7 \u0431\u044b\u0441\u0442\u0440\u044b\u0435 \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u044f."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v2, v1, v4}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {p0}, Lher/mod/HerMusicIsland;->isAnyPlaying(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u041f\u0430\u0443\u0437\u0430 \u043c\u0443\u0437\u044b\u043a\u0438"

    goto :goto_0

    :cond_1
    const-string v1, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u043c\u0443\u0437\u044b\u043a\u0443"

    :goto_0
    move-object v5, v1

    new-instance v6, Lher/mod/HerCatsOverlay$3;

    invoke-direct {v6, p0, v7}, Lher/mod/HerCatsOverlay$3;-><init>(Landroid/app/Activity;Landroid/app/Dialog;)V

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lher/mod/HerCatsOverlay;->addQuickBtn(Landroid/app/Activity;Lher/mod/HerTheme;FLandroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-static {v1}, Lher/mod/HerSceneFX;->isGarlandOn(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "\u0421\u043a\u0440\u044b\u0442\u044c \u0433\u0438\u0440\u043b\u044f\u043d\u0434\u0443"

    goto :goto_1

    :cond_2
    const-string p0, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0433\u0438\u0440\u043b\u044f\u043d\u0434\u0443"

    :goto_1
    move-object v5, p0

    new-instance v6, Lher/mod/HerCatsOverlay$4;

    invoke-direct {v6, v1, v7}, Lher/mod/HerCatsOverlay$4;-><init>(Landroid/app/Activity;Landroid/app/Dialog;)V

    invoke-static/range {v1 .. v6}, Lher/mod/HerCatsOverlay;->addQuickBtn(Landroid/app/Activity;Lher/mod/HerTheme;FLandroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-static {v1}, Lher/mod/HerSceneFX;->isSnowEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "\u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0441\u043d\u0435\u0433"

    goto :goto_2

    :cond_3
    const-string p0, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0441\u043d\u0435\u0433"

    :goto_2
    move-object v5, p0

    new-instance v6, Lher/mod/HerCatsOverlay$5;

    invoke-direct {v6, v1, v7}, Lher/mod/HerCatsOverlay$5;-><init>(Landroid/app/Activity;Landroid/app/Dialog;)V

    invoke-static/range {v1 .. v6}, Lher/mod/HerCatsOverlay;->addQuickBtn(Landroid/app/Activity;Lher/mod/HerTheme;FLandroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    new-instance v6, Lher/mod/HerCatsOverlay$6;

    invoke-direct {v6, v7, v1}, Lher/mod/HerCatsOverlay$6;-><init>(Landroid/app/Dialog;Landroid/app/Activity;)V

    const-string v5, "\u0420\u0435\u0434\u0430\u043a\u0442\u043e\u0440 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0438 (\u0434\u0432\u0438\u0433\u0430\u0442\u044c \u0432\u0441\u0451)"

    invoke-static/range {v1 .. v6}, Lher/mod/HerCatsOverlay;->addQuickBtn(Landroid/app/Activity;Lher/mod/HerTheme;FLandroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    new-instance v6, Lher/mod/HerCatsOverlay$7;

    invoke-direct {v6, v7, v1}, Lher/mod/HerCatsOverlay$7;-><init>(Landroid/app/Dialog;Landroid/app/Activity;)V

    const-string v5, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043a\u043e\u0442\u0438\u043a\u0430 \u0438 \u0430\u043a\u0441\u0435\u0441\u0441\u0443\u0430\u0440\u044b"

    invoke-static/range {v1 .. v6}, Lher/mod/HerCatsOverlay;->addQuickBtn(Landroid/app/Activity;Lher/mod/HerTheme;FLandroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v8}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    invoke-static {v7, v8, v0}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_4
    :goto_3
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
