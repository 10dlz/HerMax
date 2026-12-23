.class public final Lher/mod/HerBadgePerks;
.super Ljava/lang/Object;
.source "HerBadgePerks.java"


# static fields
.field public static final PREF_PRIMARY_BADGE:Ljava/lang/String; = "her_primary_badge"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getPerkSummary(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-static {p0}, Lher/mod/HerBadgesCatalog;->normalizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const-string p0, "\u0412\u044b\u0434\u0435\u043b\u044f\u0435\u0442 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0432 \u0447\u0430\u0442\u0430\u0445 \u0438 \u0441\u043f\u0438\u0441\u043a\u0430\u0445"

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_1
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "bug_hunter"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xc

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "designer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xd

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "sound"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "owner"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "night"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "music"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "media"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x13

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "kitty"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "ghost"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x15

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "flame"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x8

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "early"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xe

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "donor"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x5

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "booster"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "team"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x18

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "beta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xb

    goto/16 :goto_1

    :sswitch_f
    const-string v0, "vip"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_10
    const-string v0, "dev"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_11
    const-string v0, "dj"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x11

    goto :goto_1

    :sswitch_12
    const-string v0, "supporter"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_13
    const-string v0, "partner"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x17

    goto :goto_1

    :sswitch_14
    const-string v0, "trophy"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x9

    goto :goto_1

    :sswitch_15
    const-string v0, "legend"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xf

    goto :goto_1

    :sswitch_16
    const-string v0, "friend"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x7

    goto :goto_1

    :sswitch_17
    const-string v0, "verified"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x16

    goto :goto_1

    :sswitch_18
    const-string v0, "sponsor"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x4

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    invoke-static {p0}, Lher/mod/HerBadgesCatalog;->get(Ljava/lang/String;)Lher/mod/HerBadgesCatalog$BadgeDef;

    move-result-object p0

    iget-object p0, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0422\u0438\u0442\u0443\u043b \u00ab"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u00bb, \u043f\u0440\u043e\u0433\u0440\u0435\u0441\u0441 \u043a\u043e\u043b\u043b\u0435\u043a\u0446\u0438\u0438 \u0438 \u0432\u044b\u0431\u043e\u0440 \u0433\u043b\u0430\u0432\u043d\u044b\u043c \u0437\u043d\u0430\u0447\u043a\u043e\u043c"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    const-string p0, "\u041e\u0442\u043c\u0435\u0442\u043a\u0430 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0451\u043d\u043d\u043e\u0433\u043e \u043f\u0440\u043e\u0444\u0438\u043b\u044f/\u043a\u0430\u043d\u0430\u043b\u0430 \u0440\u044f\u0434\u043e\u043c \u0441 \u0438\u043c\u0435\u043d\u0435\u043c \u0432 \u0441\u043f\u0438\u0441\u043a\u0430\u0445 \u0438 \u0448\u0430\u043f\u043a\u0435"

    return-object p0

    :pswitch_1
    const-string p0, "\u0422\u0438\u0442\u0443\u043b \u00ab\u041d\u0435\u0432\u0438\u0434\u0438\u043c\u043a\u0430\u00bb \u0438 \u0431\u044b\u0441\u0442\u0440\u044b\u0439 \u0430\u043a\u0446\u0435\u043d\u0442 \u0440\u0430\u0437\u0434\u0435\u043b\u0430 \u0421\u0435\u0439\u0444\u0430"

    return-object p0

    :pswitch_2
    const-string p0, "AMOLED-\u0430\u043a\u0446\u0435\u043d\u0442 \u0432 \u043f\u043e\u0434\u0441\u0432\u0435\u0442\u043a\u0435 \u0447\u0430\u0442\u043e\u0432 \u0438 \u043a\u043e\u043d\u0442\u0440\u0430\u0441\u0442\u043d\u0430\u044f \u0440\u0430\u043c\u043a\u0430"

    return-object p0

    :pswitch_3
    const-string p0, "\u0421\u0432\u0435\u0442\u044f\u0449\u0438\u0439\u0441\u044f \u0430\u043a\u0446\u0435\u043d\u0442 \u043a\u0430\u0440\u0442\u043e\u0447\u043a\u0438 \u043c\u0443\u0437\u044b\u043a\u0438 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435 \u0438 \u0442\u0438\u0442\u0443\u043b \u043c\u0435\u043b\u043e\u043c\u0430\u043d\u0430"

    return-object p0

    :pswitch_4
    const-string p0, "\u041e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442 \u0444\u043e\u0440\u043c\u0443 \u0441\u043d\u0435\u0436\u0438\u043d\u043e\u043a \u00ab\u041a\u0440\u0438\u0441\u0442\u0430\u043b\u043b\u044b / \u0417\u0432\u0451\u0437\u0434\u044b\u00bb \u0438 \u0440\u0435\u0434\u043a\u0443\u044e \u0430\u0443\u0440\u0443 \u043a\u0430\u0440\u0442\u043e\u0447\u043a\u0438"

    return-object p0

    :pswitch_5
    const-string p0, "\u041e\u0433\u043d\u0435\u043d\u043d\u0430\u044f \u043f\u043e\u0434\u0441\u0432\u0435\u0442\u043a\u0430 \u043e\u0433\u043e\u043d\u044c\u043a\u043e\u0432 \u0438 \u044f\u0440\u043a\u0438\u0439 \u0430\u043a\u0446\u0435\u043d\u0442 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435"

    return-object p0

    :pswitch_6
    const-string p0, "\u041e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442 \u0447\u0430\u0441\u0442\u0438\u0446\u044b \u043b\u0430\u043f\u043e\u043a \u043f\u0440\u0438 \u043f\u043e\u0433\u043b\u0430\u0436\u0438\u0432\u0430\u043d\u0438\u0438 \u043a\u043e\u0442\u0438\u043a\u0430 \u0438 \u0431\u043e\u043d\u0443\u0441\u043d\u0443\u044e \u043a\u043e\u0440\u043e\u043d\u0443"

    return-object p0

    :pswitch_7
    const-string p0, "\u041e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442 \u0437\u043e\u043b\u043e\u0442\u0443\u044e \u0438\u043a\u043e\u043d\u043a\u0443 HerMax, \u0437\u043e\u043b\u043e\u0442\u043e\u0439 \u0441\u043a\u0438\u043d \u043a\u043e\u0442\u0438\u043a\u0430 \u0438 \u0441\u0432\u0435\u0447\u0435\u043d\u0438\u0435 \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    return-object p0

    :pswitch_8
    const-string p0, "\u041e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442 \u0432\u0441\u0435 \u043a\u043e\u0441\u043c\u0435\u0442\u0438\u0447\u0435\u0441\u043a\u0438\u0435 \u0431\u043e\u043d\u0443\u0441\u044b: \u0437\u043e\u043b\u043e\u0442\u0443\u044e \u0438\u043a\u043e\u043d\u043a\u0443, \u0437\u043e\u043b\u043e\u0442\u043e\u0433\u043e \u043a\u043e\u0442\u0438\u043a\u0430, \u043b\u0430\u043f\u043a\u0438 \u0438 \u0430\u0443\u0440\u0443"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7724ace6 -> :sswitch_18
        -0x76dfe138 -> :sswitch_17
        -0x4b79f562 -> :sswitch_16
        -0x41f4fbf3 -> :sswitch_15
        -0x339339d0 -> :sswitch_14
        -0x2f432338 -> :sswitch_13
        -0x12e2b44 -> :sswitch_12
        0xc86 -> :sswitch_11
        0x18415 -> :sswitch_10
        0x1c81d -> :sswitch_f
        0x2e15f0 -> :sswitch_e
        0x36425d -> :sswitch_d
        0x3ded390 -> :sswitch_c
        0x5b54e66 -> :sswitch_b
        0x5bd1763 -> :sswitch_a
        0x5cfef33 -> :sswitch_9
        0x5dc6a8f -> :sswitch_8
        0x6154fdb -> :sswitch_7
        0x62f6fe4 -> :sswitch_6
        0x636ee25 -> :sswitch_5
        0x63f6418 -> :sswitch_4
        0x653f2b3 -> :sswitch_3
        0x688c90f -> :sswitch_2
        0x3d0056eb -> :sswitch_1
        0x6c8993ab -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static getPrimaryBadgeId(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "her_primary_badge"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerBadgesCatalog;->normalizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lher/mod/HerBadgePerks;->getSelfOwnedSet(Landroid/content/Context;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    return-object v2
.end method

.method public static getSelfOwnedSet(Landroid/content/Context;)Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {p0, v1, v2, v3, v4}, Lher/mod/HerBadgesV3;->getOrderedBadgeIds(Landroid/content/Context;JZI)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lher/mod/HerBadgesCatalog;->normalizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_2
    nop

    return-object v0
.end method

.method public static varargs hasAny(Landroid/content/Context;[Ljava/lang/String;)Z
    .locals 4

    invoke-static {p0}, Lher/mod/HerBadgePerks;->getSelfOwnedSet(Landroid/content/Context;)Ljava/util/Set;

    move-result-object p0

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    invoke-interface {p0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static hasCrystalSnowPerk(Landroid/content/Context;)Z
    .locals 7

    const-string v5, "early"

    const-string v6, "legend"

    const-string v0, "owner"

    const-string v1, "dev"

    const-string v2, "beta"

    const-string v3, "bug_hunter"

    const-string v4, "designer"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lher/mod/HerBadgePerks;->hasAny(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static hasFlamePerk(Landroid/content/Context;)Z
    .locals 5

    const-string v0, "trophy"

    const-string v1, "booster"

    const-string v2, "owner"

    const-string v3, "flame"

    const-string v4, "legend"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lher/mod/HerBadgePerks;->hasAny(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static hasKittyPerk(Landroid/content/Context;)Z
    .locals 5

    const-string v0, "friend"

    const-string v1, "supporter"

    const-string v2, "owner"

    const-string v3, "dev"

    const-string v4, "kitty"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lher/mod/HerBadgePerks;->hasAny(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static hasMusicAccentPerk(Landroid/content/Context;)Z
    .locals 5

    const-string v0, "sound"

    const-string v1, "media"

    const-string v2, "owner"

    const-string v3, "music"

    const-string v4, "dj"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lher/mod/HerBadgePerks;->hasAny(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static hasVipCosmetics(Landroid/content/Context;)Z
    .locals 6

    const-string v4, "sponsor"

    const-string v5, "donor"

    const-string v0, "owner"

    const-string v1, "dev"

    const-string v2, "supporter"

    const-string v3, "vip"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lher/mod/HerBadgePerks;->hasAny(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static resolveAuraColor(Landroid/content/Context;JZ)I
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lher/mod/HerBadgesV3;->getOrderedBadgeIds(Landroid/content/Context;JZI)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p3, :cond_1

    invoke-static {p0}, Lher/mod/HerBadgePerks;->getPrimaryBadgeId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    const-string p0, ""

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    :cond_2
    invoke-static {p0}, Lher/mod/HerBadgesCatalog;->get(Ljava/lang/String;)Lher/mod/HerBadgesCatalog$BadgeDef;

    move-result-object p0

    if-eqz p0, :cond_3

    iget v0, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->bg:I

    :cond_3
    return v0

    :cond_4
    :goto_1
    return v0
.end method

.method public static setPrimaryBadgeId(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lher/mod/HerBadgesCatalog;->normalizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p1, ""

    :cond_1
    const-string v0, "her_primary_badge"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    return-void
.end method

.method public static showPerksSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 38

    move-object/from16 v1, p0

    if-eqz v1, :cond_15

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_a

    :cond_0
    invoke-static {v1}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v6

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v7, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v0, 0x2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-static {v1}, Lher/mod/HerBadgePerks;->getSelfOwnedSet(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    sget-object v2, Lher/mod/HerBadgesCatalog;->BADGES:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->size()I

    move-result v2

    invoke-static {v1}, Lher/mod/HerBadgePerks;->getPrimaryBadgeId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {v1, v4}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v5

    invoke-static {v1, v6, v4}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v8

    nop

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u0421\u043e\u0431\u0440\u0430\u043d\u043e: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u0438\u0437 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, " \u00b7 \u0437\u043d\u0430\u0447\u043a\u0438 \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u044e\u0442 \u0436\u0438\u0432\u044b\u0435 \u044d\u0444\u0444\u0435\u043a\u0442\u044b \u0438 \u043a\u0430\u0441\u0442\u043e\u043c"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v9, "\u041f\u043e\u043b\u044c\u0437\u0430 \u0438 \u0431\u043e\u043d\u0443\u0441\u044b \u0437\u043d\u0430\u0447\u043a\u043e\u0432"

    invoke-static {v8, v6, v9, v2}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v9, 0x41600000    # 14.0f

    mul-float/2addr v9, v7

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    const/high16 v11, 0x41400000    # 12.0f

    mul-float v17, v7, v11

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-virtual {v2, v10, v11, v9, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v9, v6, Lher/mod/HerTheme;->surfaceElevated:I

    iget v10, v6, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v11, 0x41900000    # 18.0f

    mul-float v15, v7, v11

    invoke-static {v9, v10, v12, v15}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    const/4 v11, -0x2

    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41200000    # 10.0f

    mul-float v18, v7, v13

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    move-result v13

    iput v13, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v14, "\u0410\u043a\u0442\u0438\u0432\u043d\u044b\u0435 \u0431\u043e\u043d\u0443\u0441\u044b \u043d\u0430 \u044d\u0442\u043e\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435"

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v14, v6, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x41580000    # 13.5f

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v14, "sans-serif-medium"

    invoke-static {v14, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Lher/mod/HerBadgePerks;->hasVipCosmetics(Landroid/content/Context;)Z

    move-result v13

    if-eqz v13, :cond_1

    const-string v13, "\u2022 \u0417\u043e\u043b\u043e\u0442\u0430\u044f \u0438\u043a\u043e\u043d\u043a\u0430 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0438 \u0437\u043e\u043b\u043e\u0442\u043e\u0439 \u043a\u043e\u0442\u0438\u043a\n"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    invoke-static {v1}, Lher/mod/HerBadgePerks;->hasKittyPerk(Landroid/content/Context;)Z

    move-result v13

    if-eqz v13, :cond_2

    const-string v13, "\u2022 \u041e\u0441\u043e\u0431\u044b\u0435 \u0447\u0430\u0441\u0442\u0438\u0446\u044b \u043b\u0430\u043f\u043e\u043a \u043f\u0440\u0438 \u0433\u043b\u0430\u0436\u043a\u0435 \u043a\u043e\u0442\u0438\u043a\u0430\n"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    invoke-static {v1}, Lher/mod/HerBadgePerks;->hasCrystalSnowPerk(Landroid/content/Context;)Z

    move-result v13

    if-eqz v13, :cond_3

    const-string v13, "\u2022 \u0421\u043d\u0435\u0436\u0438\u043d\u043a\u0438-\u043a\u0440\u0438\u0441\u0442\u0430\u043b\u043b\u044b \u0432 \u044d\u0444\u0444\u0435\u043a\u0442\u0435 \u0441\u043d\u0435\u0433\u0430\n"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    invoke-static {v1}, Lher/mod/HerBadgePerks;->hasMusicAccentPerk(Landroid/content/Context;)Z

    move-result v13

    if-eqz v13, :cond_4

    const-string v13, "\u2022 \u041d\u0435\u043e\u043d\u043e\u0432\u0430\u044f \u043e\u043a\u0430\u043d\u0442\u043e\u0432\u043a\u0430 \u043a\u0430\u0440\u0442\u043e\u0447\u043a\u0438 \u043c\u0443\u0437\u044b\u043a\u0438\n"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    invoke-static {v1}, Lher/mod/HerBadgePerks;->hasFlamePerk(Landroid/content/Context;)Z

    move-result v13

    if-eqz v13, :cond_5

    const-string v13, "\u2022 \u0422\u0451\u043f\u043b\u0430\u044f \u0430\u0443\u0440\u0430 \u043e\u0433\u043e\u043d\u044c\u043a\u043e\u0432 \u0438 \u043f\u0440\u043e\u0444\u0438\u043b\u044f\n"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->length()I

    move-result v13

    if-nez v13, :cond_6

    const-string v13, "\u0411\u0430\u0437\u043e\u0432\u044b\u0435 \u0444\u0443\u043d\u043a\u0446\u0438\u0438 (\u043e\u0431\u043e\u0438, \u0441\u043d\u0435\u0433, \u043f\u043e\u0434\u0441\u0432\u0435\u0442\u043a\u0430, 7 \u0438\u043a\u043e\u043d\u043e\u043a, \u043a\u043e\u0442\u0438\u043a\u0438) \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b \u0432\u0441\u0435\u043c.\n"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v11, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u0443\u0439\u0442\u0435 \u043a\u043e\u0434 \u0437\u043d\u0430\u0447\u043a\u0430, \u0447\u0442\u043e\u0431\u044b \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u044d\u043a\u0441\u043a\u043b\u044e\u0437\u0438\u0432\u043d\u044b\u0435 \u044d\u0444\u0444\u0435\u043a\u0442\u044b."

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v10, v6, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const v10, 0x41433333    # 12.2f

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v10, 0x3fa00000    # 1.25f

    const/4 v13, 0x0

    invoke-virtual {v11, v13, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v10, 0x40800000    # 4.0f

    mul-float v21, v7, v10

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v10

    move-object/from16 v22, v14

    const/4 v14, 0x0

    invoke-virtual {v11, v14, v10, v14, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v14}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v33, "legend"

    const-string v34, "owner"

    const-string v23, "supporter"

    const-string v24, "vip"

    const-string v25, "kitty"

    const-string v26, "flame"

    const-string v27, "beta"

    const-string v28, "bug_hunter"

    const-string v29, "music"

    const-string v30, "night"

    const-string v31, "ghost"

    const-string v32, "verified"

    filled-new-array/range {v23 .. v34}, [Ljava/lang/String;

    move-result-object v23

    move v10, v13

    move v13, v14

    :goto_0
    const/high16 v24, 0x41000000    # 8.0f

    const/16 v10, 0xc

    if-ge v13, v10, :cond_14

    move-object/from16 v26, v2

    aget-object v2, v23, v13

    invoke-static {v2}, Lher/mod/HerBadgesCatalog;->get(Ljava/lang/String;)Lher/mod/HerBadgesCatalog$BadgeDef;

    move-result-object v4

    if-nez v4, :cond_7

    move-object/from16 v34, v0

    move-object/from16 v20, v3

    move-object v4, v5

    move/from16 v19, v7

    move-object/from16 v35, v8

    move-object v3, v9

    move v7, v12

    move-object/from16 v14, v22

    move-object/from16 v9, v26

    const/4 v2, -0x1

    const/4 v10, -0x2

    const/4 v11, 0x1

    goto/16 :goto_9

    :cond_7
    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v28

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v29

    move-object/from16 v30, v8

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v14

    move-object/from16 v34, v0

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v8, v10, v11, v14, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    nop

    iget v0, v6, Lher/mod/HerTheme;->surfaceElevated:I

    if-eqz v28, :cond_8

    iget v10, v4, Lher/mod/HerBadgesCatalog$BadgeDef;->bg:I

    const v11, 0x3e0f5c29    # 0.14f

    invoke-static {v0, v10, v11}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v0

    :cond_8
    iget v10, v6, Lher/mod/HerTheme;->primaryContainer:I

    iget v11, v6, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v14, 0x40c00000    # 6.0f

    mul-float/2addr v14, v7

    move-object/from16 v20, v3

    move/from16 v19, v7

    move-object/from16 v36, v9

    move/from16 v16, v14

    move-object/from16 v37, v22

    move-object/from16 v35, v30

    const/4 v3, -0x2

    const/4 v7, 0x0

    const/16 v14, 0xc

    move v9, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static/range {v8 .. v16}, Lher/mod/HerShapes;->applyExpressiveIslandRow(Landroid/view/View;IIIIIIFF)Landroid/graphics/drawable/Drawable;

    new-instance v9, Landroid/widget/ImageView;

    invoke-direct {v9, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/high16 v10, 0x42100000    # 36.0f

    mul-float v10, v10, v19

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v2, v10}, Lher/mod/HerBadgesV3;->createBadgeDrawable(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    if-eqz v28, :cond_9

    move v11, v0

    goto :goto_1

    :cond_9
    const v11, 0x3ed70a3d    # 0.42f

    :goto_1
    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setAlpha(F)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v7, v3, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v0, 0x41300000    # 11.0f

    mul-float v0, v0, v19

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    mul-float v0, v19, v24

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v14, v4, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    if-eqz v29, :cond_a

    const-string v22, " \u00b7 \u0413\u043b\u0430\u0432\u043d\u044b\u0439"

    goto :goto_2

    :cond_a
    const-string v22, ""

    :goto_2
    move-object/from16 v3, v22

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v3, v6, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41580000    # 13.5f

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v14, v37

    const/4 v3, 0x1

    invoke-static {v14, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {v2}, Lher/mod/HerBadgePerks;->getPerkSummary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v7, v6, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const v7, 0x4139999a    # 11.6f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const v7, 0x3f970a3d    # 1.18f

    const/4 v11, 0x0

    invoke-virtual {v3, v11, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v29, :cond_b

    const-string v7, "\u0412\u044b\u0431\u0440\u0430\u043d"

    goto :goto_3

    :cond_b
    if-eqz v28, :cond_c

    const-string v7, "\u041e\u0442\u043a\u0440\u044b\u0442\u043e"

    goto :goto_3

    :cond_c
    const-string v7, "\u0417\u0430\u043a\u0440\u044b\u0442\u043e"

    :goto_3
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v10, 0x1

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v7, 0x41280000    # 10.5f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v14, v10}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz v28, :cond_d

    iget v7, v6, Lher/mod/HerTheme;->onPrimaryAccent:I

    goto :goto_4

    :cond_d
    iget v7, v6, Lher/mod/HerTheme;->textSecondary:I

    :goto_4
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {v3, v7, v9, v0, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    nop

    if-eqz v28, :cond_f

    if-eqz v29, :cond_e

    iget v0, v4, Lher/mod/HerBadgesCatalog$BadgeDef;->bg:I

    goto :goto_5

    :cond_e
    iget v0, v6, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_5

    :cond_f
    iget v0, v6, Lher/mod/HerTheme;->surfaceCard:I

    :goto_5
    if-eqz v28, :cond_10

    const/4 v7, 0x0

    goto :goto_6

    :cond_10
    iget v7, v6, Lher/mod/HerTheme;->strokeSubtle:I

    :goto_6
    const v9, 0x4479c000    # 999.0f

    mul-float v9, v9, v19

    invoke-static {v0, v7, v12, v9}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v29, :cond_11

    iget v0, v4, Lher/mod/HerBadgesCatalog$BadgeDef;->bg:I

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-double v9, v0

    const-wide v29, 0x3fd322d0e5604189L    # 0.299

    mul-double v9, v9, v29

    iget v0, v4, Lher/mod/HerBadgesCatalog$BadgeDef;->bg:I

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v0

    move v7, v12

    int-to-double v11, v0

    const-wide v29, 0x3fe2c8b439581062L    # 0.587

    mul-double v11, v11, v29

    add-double/2addr v9, v11

    iget v0, v4, Lher/mod/HerBadgesCatalog$BadgeDef;->bg:I

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    int-to-double v11, v0

    const-wide v29, 0x3fbd2f1a9fbe76c9L    # 0.114

    mul-double v11, v11, v29

    add-double/2addr v9, v11

    const-wide v11, 0x4064a00000000000L    # 165.0

    cmpl-double v0, v9, v11

    if-lez v0, :cond_12

    const v0, -0xe5e9db

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_7

    :cond_11
    move v7, v12

    :cond_12
    :goto_7
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v28, :cond_13

    const/4 v10, 0x1

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-static {v8}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v0, Lher/mod/HerBadgePerks$1;

    move-object v3, v4

    move-object v4, v5

    move v11, v10

    move-object/from16 v9, v26

    const/4 v10, -0x2

    move-object/from16 v5, p1

    invoke-direct/range {v0 .. v5}, Lher/mod/HerBadgePerks$1;-><init>(Landroid/app/Activity;Ljava/lang/String;Lher/mod/HerBadgesCatalog$BadgeDef;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_8

    :cond_13
    move-object v4, v5

    move-object/from16 v9, v26

    const/4 v10, -0x2

    const/4 v11, 0x1

    :goto_8
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    move-object/from16 v3, v36

    invoke-virtual {v3, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_9
    add-int/lit8 v13, v13, 0x1

    move-object v5, v4

    move v12, v7

    move-object v2, v9

    move v4, v11

    move-object/from16 v22, v14

    move/from16 v7, v19

    move-object/from16 v0, v34

    move-object/from16 v8, v35

    const/4 v10, 0x0

    const/4 v14, 0x0

    move-object v9, v3

    move-object/from16 v3, v20

    goto/16 :goto_0

    :cond_14
    move v11, v4

    move-object v4, v5

    move/from16 v19, v7

    move-object/from16 v35, v8

    move-object v3, v9

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    move-object v9, v2

    const/4 v2, -0x1

    invoke-virtual {v9, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x12c

    invoke-static {v1, v5}, Lher/mod/HerSheet;->resolveMaxBodyHeight(Landroid/content/Context;I)I

    move-result v5

    invoke-direct {v3, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v2, v35

    invoke-virtual {v2, v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v3, v7, v5, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v5, Lher/mod/HerBadgePerks$2;

    move-object/from16 v8, p1

    invoke-direct {v5, v4, v1, v8}, Lher/mod/HerBadgePerks$2;-><init>(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/Runnable;)V

    const-string v8, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043a\u043e\u0434"

    invoke-static {v1, v6, v8, v11, v5}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    new-instance v8, Lher/mod/HerBadgePerks$3;

    invoke-direct {v8, v4}, Lher/mod/HerBadgePerks$3;-><init>(Landroid/app/Dialog;)V

    const-string v9, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-static {v1, v6, v9, v7, v8}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v10, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    mul-float v8, v19, v24

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v10, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v2}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    invoke-static {v4, v2, v11}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_15
    :goto_a
    return-void
.end method
