.class public final Lher/mod/HerPrivacy;
.super Ljava/lang/Object;
.source "HerPrivacy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerPrivacy$HiddenChatSummary;
    }
.end annotation


# static fields
.field private static final HIDDEN_CHATS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final HIDDEN_SUMMARIES:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Lher/mod/HerPrivacy$HiddenChatSummary;",
            ">;"
        }
    .end annotation
.end field

.field private static final PIN_SALT:Ljava/lang/String; = "HerMaxVault_v25_Salt!"

.field private static final PREF_HIDDEN:Ljava/lang/String; = "hidden_chats_csv"

.field private static final PREF_HIDDEN_META:Ljava/lang/String; = "hidden_chats_meta_json"

.field private static final PREF_VAULT_PIN_HASH:Ljava/lang/String; = "vault_pin_sha256"

.field private static final PREF_WHITELIST:Ljava/lang/String; = "ghost_whitelist_csv"

.field private static final WHITELIST:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile loaded:Z


# direct methods
.method static bridge synthetic -$$Nest$smsha256(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lher/mod/HerPrivacy;->sha256(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lher/mod/HerPrivacy;->WHITELIST:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lher/mod/HerPrivacy;->HIDDEN_CHATS:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/HerPrivacy;->HIDDEN_SUMMARIES:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v0, 0x0

    sput-boolean v0, Lher/mod/HerPrivacy;->loaded:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ensureLoaded(Landroid/content/Context;)V
    .locals 3

    sget-boolean v0, Lher/mod/HerPrivacy;->loaded:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    const-class v0, Lher/mod/HerPrivacy;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lher/mod/HerPrivacy;->loaded:Z

    if-eqz v1, :cond_2

    monitor-exit v0

    return-void

    :cond_2
    const-string v1, "ghost_whitelist_csv"

    const-string v2, ""

    invoke-static {p0, v1, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lher/mod/HerPrivacy;->WHITELIST:Ljava/util/Set;

    invoke-static {v1, v2}, Lher/mod/HerPrivacy;->parseCsvInto(Ljava/lang/String;Ljava/util/Set;)V

    const-string v1, "hidden_chats_csv"

    const-string v2, ""

    invoke-static {p0, v1, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lher/mod/HerPrivacy;->HIDDEN_CHATS:Ljava/util/Set;

    invoke-static {v1, v2}, Lher/mod/HerPrivacy;->parseCsvInto(Ljava/lang/String;Ljava/util/Set;)V

    invoke-static {p0}, Lher/mod/HerPrivacy;->loadHiddenMeta(Landroid/content/Context;)V

    const/4 p0, 0x1

    sput-boolean p0, Lher/mod/HerPrivacy;->loaded:Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static getAllKnownChatSummaries()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lher/mod/HerPrivacy$HiddenChatSummary;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lher/mod/HerPrivacy;->HIDDEN_SUMMARIES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public static getChatSummary(J)Lher/mod/HerPrivacy$HiddenChatSummary;
    .locals 7

    sget-object v0, Lher/mod/HerPrivacy;->HIDDEN_SUMMARIES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lher/mod/HerPrivacy$HiddenChatSummary;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Lher/mod/HerPrivacy$HiddenChatSummary;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0427\u0430\u0442 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    const/4 v6, 0x0

    move-wide v2, p0

    invoke-direct/range {v1 .. v6}, Lher/mod/HerPrivacy$HiddenChatSummary;-><init>(JLjava/lang/String;Ljava/lang/String;I)V

    move-object v0, v1

    :goto_0
    return-object v0
.end method

.method public static getHiddenCount(Landroid/content/Context;)I
    .locals 0

    invoke-static {p0}, Lher/mod/HerPrivacy;->ensureLoaded(Landroid/content/Context;)V

    sget-object p0, Lher/mod/HerPrivacy;->HIDDEN_CHATS:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    return p0
.end method

.method public static getWhitelistedIds(Landroid/content/Context;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Lher/mod/HerPrivacy;->ensureLoaded(Landroid/content/Context;)V

    new-instance p0, Ljava/util/ArrayList;

    sget-object v0, Lher/mod/HerPrivacy;->WHITELIST:Ljava/util/Set;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method public static hasVaultPin(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "vault_pin_sha256"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isChatHidden(Landroid/content/Context;J)Z
    .locals 2

    invoke-static {p0}, Lher/mod/HerPrivacy;->ensureLoaded(Landroid/content/Context;)V

    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-eqz p0, :cond_0

    sget-object p0, Lher/mod/HerPrivacy;->HIDDEN_CHATS:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isGlobalHideTyping(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "hide_typing"

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "notyping"

    invoke-static {p0, v1}, Lher/mod/HerPrivacy;->readLegacyModsFlag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public static isGlobalNoRead(Landroid/content/Context;)Z
    .locals 3

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "noread"

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {p0, v1}, Lher/mod/HerPrivacy;->readLegacyModsFlag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public static isWhitelisted(Landroid/content/Context;J)Z
    .locals 2

    invoke-static {p0}, Lher/mod/HerPrivacy;->ensureLoaded(Landroid/content/Context;)V

    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-eqz p0, :cond_0

    sget-object p0, Lher/mod/HerPrivacy;->WHITELIST:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static loadHiddenMeta(Landroid/content/Context;)V
    .locals 10

    :try_start_0
    const-string v0, "hidden_chats_meta_json"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p0, v1, :cond_4

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const-string v2, "c"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    const-wide/16 v2, 0x0

    cmp-long v2, v4, v2

    if-eqz v2, :cond_2

    sget-object v2, Lher/mod/HerPrivacy;->HIDDEN_SUMMARIES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    new-instance v3, Lher/mod/HerPrivacy$HiddenChatSummary;

    const-string v6, "t"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "s"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v8}, Lher/mod/HerPrivacy$HiddenChatSummary;-><init>(JLjava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v2, v9, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :goto_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void

    :catchall_0
    move-exception v0

    :cond_4
    nop

    return-void
.end method

.method private static parseCsvInto(Ljava/lang/String;Ljava/util/Set;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    :try_start_0
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-eqz v4, :cond_1

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    :cond_1
    :goto_1
    nop

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void

    :cond_3
    :goto_2
    return-void
.end method

.method private static readLegacyModsFlag(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "mods"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :catchall_0
    move-exception p0

    return v0
.end method

.method private static saveHiddenMeta(Landroid/content/Context;)V
    .locals 7

    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    sget-object v1, Lher/mod/HerPrivacy;->HIDDEN_CHATS:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    sget-object v3, Lher/mod/HerPrivacy;->HIDDEN_SUMMARIES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lher/mod/HerPrivacy$HiddenChatSummary;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "c"

    iget-wide v5, v2, Lher/mod/HerPrivacy$HiddenChatSummary;->chatId:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v4, "t"

    iget-object v5, v2, Lher/mod/HerPrivacy$HiddenChatSummary;->title:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "s"

    iget-object v2, v2, Lher/mod/HerPrivacy$HiddenChatSummary;->subtitle:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_1
    const-string v1, "hidden_chats_meta_json"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :goto_1
    nop

    return-void
.end method

.method public static setChatHidden(Landroid/content/Context;JZLjava/lang/String;Ljava/lang/String;)V
    .locals 7

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_3

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0}, Lher/mod/HerPrivacy;->ensureLoaded(Landroid/content/Context;)V

    if-eqz p3, :cond_1

    sget-object p3, Lher/mod/HerPrivacy;->HIDDEN_CHATS:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    if-eqz p4, :cond_2

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_2

    sget-object p3, Lher/mod/HerPrivacy;->HIDDEN_SUMMARIES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-instance v1, Lher/mod/HerPrivacy$HiddenChatSummary;

    const/4 v6, 0x0

    move-wide v2, p1

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v1 .. v6}, Lher/mod/HerPrivacy$HiddenChatSummary;-><init>(JLjava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p3, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    move-wide v2, p1

    sget-object p1, Lher/mod/HerPrivacy;->HIDDEN_CHATS:Ljava/util/Set;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    sget-object p1, Lher/mod/HerPrivacy;->HIDDEN_CHATS:Ljava/util/Set;

    invoke-static {p1}, Lher/mod/HerPrivacy;->toCsv(Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "hidden_chats_csv"

    invoke-static {p0, p2, p1}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lher/mod/HerPrivacy;->saveHiddenMeta(Landroid/content/Context;)V

    invoke-static {}, Lher/mod/HerChatsHeader;->requestRefreshActiveList()V

    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public static setGlobalHideTyping(Landroid/content/Context;Z)V
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, "hide_typing"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :try_start_0
    const-string v0, "mods"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "notyping"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void
.end method

.method public static setGlobalNoRead(Landroid/content/Context;Z)V
    .locals 3

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, "noread"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :try_start_0
    const-string v1, "mods"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void
.end method

.method private static sha256(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HerMaxVault_v25_Salt!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-byte v4, v0, v3

    const-string v5, "%02x"

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static shouldBlockReadMark(J)Z
    .locals 5

    const-string v0, "noread"

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    invoke-static {v1}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    return v2

    :cond_0
    invoke-static {v1}, Lher/mod/HerPrivacy;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {v1, v0, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_2

    invoke-static {v1, v0}, Lher/mod/HerPrivacy;->readLegacyModsFlag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v2

    goto :goto_1

    :cond_2
    :goto_0
    move v0, v4

    :goto_1
    if-nez v0, :cond_3

    return v2

    :cond_3
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-eqz v0, :cond_4

    sget-object v0, Lher/mod/HerPrivacy;->WHITELIST:Ljava/util/Set;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_4

    return v2

    :cond_4
    return v4

    :catchall_0
    move-exception p0

    return v2
.end method

.method public static shouldBlockTyping(J)Z
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {v0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-static {v0}, Lher/mod/HerPrivacy;->ensureLoaded(Landroid/content/Context;)V

    const-string v2, "hide_typing"

    invoke-static {v0, v2, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_2

    const-string v2, "notyping"

    invoke-static {v0, v2}, Lher/mod/HerPrivacy;->readLegacyModsFlag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    :goto_0
    move v0, v3

    :goto_1
    if-nez v0, :cond_3

    return v1

    :cond_3
    const-wide/16 v4, 0x0

    cmp-long v0, p0, v4

    if-eqz v0, :cond_4

    sget-object v0, Lher/mod/HerPrivacy;->WHITELIST:Ljava/util/Set;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_4

    return v1

    :cond_4
    return v3

    :catchall_0
    move-exception p0

    return v1
.end method

.method public static showChatPickerSheet(Landroid/app/Activity;ZLjava/lang/Runnable;)V
    .locals 13

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-static {p0}, Lher/mod/HerPrivacy;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v2

    invoke-static {}, Lher/mod/HerPrivacy;->getAllKnownChatSummaries()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    const-string p1, "\u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0432\u043a\u043b\u0430\u0434\u043a\u0443 \u00ab\u0427\u0430\u0442\u044b\u00bb, \u0447\u0442\u043e\u0431\u044b \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0441\u043f\u0438\u0441\u043e\u043a \u0434\u0438\u0430\u043b\u043e\u0433\u043e\u0432"

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v6, v1, [Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v8, v1, [J

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v11, v1, [Ljava/lang/String;

    nop

    nop

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_4

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lher/mod/HerPrivacy$HiddenChatSummary;

    iget-wide v4, v1, Lher/mod/HerPrivacy$HiddenChatSummary;->chatId:J

    aput-wide v4, v8, v3

    iget-object v4, v1, Lher/mod/HerPrivacy$HiddenChatSummary;->title:Ljava/lang/String;

    aput-object v4, v11, v3

    iget-wide v4, v1, Lher/mod/HerPrivacy$HiddenChatSummary;->chatId:J

    if-eqz p1, :cond_2

    invoke-static {p0, v4, v5}, Lher/mod/HerPrivacy;->isChatHidden(Landroid/content/Context;J)Z

    move-result v4

    goto :goto_1

    :cond_2
    invoke-static {p0, v4, v5}, Lher/mod/HerPrivacy;->isWhitelisted(Landroid/content/Context;J)Z

    move-result v4

    :goto_1
    if-eqz v4, :cond_3

    const-string v4, "\u2713 "

    goto :goto_2

    :cond_3
    const-string v4, ""

    :goto_2
    iget-object v5, v1, Lher/mod/HerPrivacy$HiddenChatSummary;->title:Ljava/lang/String;

    iget-wide v9, v1, Lher/mod/HerPrivacy$HiddenChatSummary;->chatId:J

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "  (ID "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ")"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v6, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    nop

    if-eqz p1, :cond_5

    const-string v0, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0447\u0430\u0442 \u0434\u043b\u044f \u0421\u0435\u0439\u0444\u0430"

    goto :goto_3

    :cond_5
    const-string v0, "\u0414\u043e\u0432\u0435\u0440\u0435\u043d\u043d\u044b\u0435 \u0447\u0430\u0442\u044b (Ghost-\u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f)"

    :goto_3
    move-object v3, v0

    if-eqz p1, :cond_6

    const-string v0, "\u041e\u0442\u043c\u0435\u0447\u0435\u043d\u043d\u044b\u0435 \u0434\u0438\u0430\u043b\u043e\u0433\u0438 \u0431\u0443\u0434\u0443\u0442 \u0441\u043a\u0440\u044b\u0442\u044b \u0438\u0437 \u0441\u043f\u0438\u0441\u043a\u0430"

    goto :goto_4

    :cond_6
    const-string v0, "\u0414\u043b\u044f \u043e\u0442\u043c\u0435\u0447\u0435\u043d\u043d\u044b\u0445 \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u043e\u0432 \u0432\u0438\u0434\u043d\u044b \u043f\u0440\u043e\u0447\u0442\u0435\u043d\u0438\u0435 \u0438 \u043f\u0435\u0447\u0430\u0442\u044c"

    :goto_4
    move-object v4, v0

    new-instance v7, Lher/mod/HerPrivacy$10;

    move-object v10, p0

    move v9, p1

    move-object v12, p2

    invoke-direct/range {v7 .. v12}, Lher/mod/HerPrivacy$10;-><init>([JZLandroid/app/Activity;[Ljava/lang/String;Ljava/lang/Runnable;)V

    move-object v1, v10

    const/4 v5, 0x0

    move-object v9, v7

    const/4 v7, 0x0

    const/4 v8, -0x1

    invoke-static/range {v1 .. v9}, Lher/mod/HerSheet;->showBottomListSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/app/Dialog;

    return-void

    :cond_7
    :goto_5
    return-void
.end method

.method public static showHiddenVaultSheet(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 25

    move-object/from16 v1, p0

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {v1}, Lher/mod/HerPrivacy;->ensureLoaded(Landroid/content/Context;)V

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

    const/4 v0, 0x1

    invoke-static {v1, v0}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v4

    invoke-static {v1, v6, v0}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v2

    sget-object v3, Lher/mod/HerPrivacy;->HIDDEN_CHATS:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0421\u043a\u0440\u044b\u0442\u043e \u0434\u0438\u0430\u043b\u043e\u0433\u043e\u0432: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " \u00b7 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u0434\u043b\u044f \u043e\u0442\u043a\u0440\u044b\u0442\u0438\u044f, \u0443\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0439\u0442\u0435 \u0434\u043b\u044f \u0432\u043e\u0437\u0432\u0440\u0430\u0442\u0430"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "\u0421\u0435\u0439\u0444 \u0441\u043a\u0440\u044b\u0442\u044b\u0445 \u0447\u0430\u0442\u043e\u0432"

    invoke-static {v2, v6, v5, v3}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v5, Ljava/util/ArrayList;

    sget-object v8, Lher/mod/HerPrivacy;->HIDDEN_CHATS:Ljava/util/Set;

    invoke-direct {v5, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v8

    const/high16 v17, 0x41900000    # 18.0f

    const/high16 v18, 0x41600000    # 14.0f

    const/4 v13, 0x0

    if-eqz v8, :cond_1

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "\u0421\u043a\u0440\u044b\u0442\u044b\u0445 \u0447\u0430\u0442\u043e\u0432 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0447\u0430\u0442 \u0432 \u0421\u0435\u0439\u0444\u00bb \u043d\u0438\u0436\u0435, \u0447\u0442\u043e\u0431\u044b \u0441\u043f\u0440\u044f\u0442\u0430\u0442\u044c \u043f\u0435\u0440\u0435\u043f\u0438\u0441\u043a\u0443 \u0438\u0437 \u043e\u0431\u0449\u0435\u0433\u043e \u0441\u043f\u0438\u0441\u043a\u0430."

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v8, v6, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41580000    # 13.5f

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextSize(F)V

    mul-float v8, v7, v18

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v14

    const/high16 v15, 0x41800000    # 16.0f

    mul-float/2addr v15, v7

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-virtual {v5, v14, v9, v8, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v8, v6, Lher/mod/HerTheme;->surfaceElevated:I

    iget v9, v6, Lher/mod/HerTheme;->strokeSubtle:I

    mul-float v14, v7, v17

    invoke-static {v8, v9, v12, v14}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v9, v3

    move/from16 v21, v7

    const/4 v11, -0x2

    move-object v7, v2

    const/4 v2, -0x1

    goto/16 :goto_2

    :cond_1
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v14

    move v8, v13

    :goto_0
    if-ge v8, v14, :cond_4

    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v19

    invoke-static/range {v19 .. v20}, Lher/mod/HerPrivacy;->getChatSummary(J)Lher/mod/HerPrivacy$HiddenChatSummary;

    move-result-object v9

    move v15, v8

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    mul-float v10, v7, v18

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v11

    const/high16 v23, 0x41400000    # 12.0f

    mul-float v23, v23, v7

    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v8, v11, v13, v10, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    move-object v0, v9

    iget v9, v6, Lher/mod/HerTheme;->surfaceElevated:I

    iget v10, v6, Lher/mod/HerTheme;->primaryContainer:I

    iget v11, v6, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v13, 0x41b00000    # 22.0f

    mul-float/2addr v13, v7

    const/high16 v24, 0x40c00000    # 6.0f

    mul-float v24, v24, v7

    move/from16 v16, v15

    move v15, v13

    move/from16 v13, v16

    move-object/from16 v22, v2

    move/from16 v21, v7

    move/from16 v16, v24

    const/4 v2, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static/range {v8 .. v16}, Lher/mod/HerShapes;->applyExpressiveIslandRow(Landroid/view/View;IIIIIIFF)Landroid/graphics/drawable/Drawable;

    move v15, v13

    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v10, Lher/mod/HerShapes$SoftEmblemDrawable;

    iget v11, v6, Lher/mod/HerTheme;->primaryContainer:I

    const/4 v13, 0x1

    invoke-direct {v10, v11, v2, v13}, Lher/mod/HerShapes$SoftEmblemDrawable;-><init>(IIZ)V

    invoke-virtual {v9, v10}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v11, Lher/mod/HerShapes$GlyphDrawable;

    const/16 v13, 0x27

    iget v2, v6, Lher/mod/HerTheme;->primaryAccent:I

    invoke-direct {v11, v13, v2}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    mul-float v11, v21, v17

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    const/16 v7, 0x11

    invoke-direct {v2, v13, v11, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v9, v10, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42180000    # 38.0f

    mul-float v7, v7, v21

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-direct {v2, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x1

    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    const/4 v11, 0x0

    invoke-direct {v7, v11, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->round(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v11, v0, Lher/mod/HerPrivacy$HiddenChatSummary;->title:Ljava/lang/String;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v11, v6, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v11, 0x41700000    # 15.0f

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v13, 0x1

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const-string v11, "sans-serif-medium"

    invoke-static {v11, v13}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v9, v0, Lher/mod/HerPrivacy$HiddenChatSummary;->subtitle:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_2

    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v10, v0, Lher/mod/HerPrivacy$HiddenChatSummary;->subtitle:Ljava/lang/String;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v10, v6, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x41480000    # 12.5f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v13, 0x1

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_2
    invoke-virtual {v8, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget v2, v0, Lher/mod/HerPrivacy$HiddenChatSummary;->unread:I

    if-lez v2, :cond_3

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget v0, v0, Lher/mod/HerPrivacy$HiddenChatSummary;->unread:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x41380000    # 11.5f

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    iget v0, v6, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v13, 0x1

    invoke-static {v11, v13}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v0, 0x41000000    # 8.0f

    mul-float v7, v21, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/high16 v9, 0x40400000    # 3.0f

    mul-float v9, v9, v21

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v2, v0, v10, v7, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v0, v6, Lher/mod/HerTheme;->primaryAccent:I

    const v7, 0x4479c000    # 999.0f

    mul-float v7, v7, v21

    const/4 v11, 0x0

    invoke-static {v0, v11, v11, v7}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    :cond_3
    const/4 v11, 0x0

    const/4 v13, 0x1

    :goto_1
    new-instance v0, Lher/mod/HerPrivacy$7;

    move-object v2, v1

    move-object v9, v3

    move-object v1, v4

    move-object v10, v5

    move v13, v11

    move-wide/from16 v4, v19

    move-object/from16 v7, v22

    const/4 v11, -0x2

    move-object/from16 v3, p1

    invoke-direct/range {v0 .. v5}, Lher/mod/HerPrivacy$7;-><init>(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/Object;J)V

    move-wide v2, v4

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lher/mod/HerPrivacy$8;

    move-object/from16 v5, p1

    move-object v4, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lher/mod/HerPrivacy$8;-><init>(Landroid/app/Activity;JLandroid/app/Dialog;Ljava/lang/Object;)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x40200000    # 2.5f

    mul-float v3, v3, v21

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v9, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v15, 0x1

    move-object v2, v7

    move-object v3, v9

    move-object v5, v10

    move/from16 v7, v21

    const/4 v0, 0x1

    goto/16 :goto_0

    :cond_4
    move-object v9, v3

    move/from16 v21, v7

    const/4 v11, -0x2

    move-object v7, v2

    const/4 v2, -0x1

    :goto_2
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    mul-float v2, v21, v18

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v7, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Lher/mod/HerPrivacy$9;

    move-object/from16 v3, p1

    invoke-direct {v2, v4, v1, v3}, Lher/mod/HerPrivacy$9;-><init>(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/Object;)V

    const-string v3, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0447\u0430\u0442 \u0432 \u0421\u0435\u0439\u0444"

    const/4 v5, 0x1

    invoke-static {v1, v6, v3, v5, v2}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v2, v13, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v7}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    invoke-static {v4, v7, v5}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_5
    :goto_3
    return-void
.end method

.method public static showPinSetupOrVerifySheet(Landroid/app/Activity;ZLjava/lang/Runnable;)V
    .locals 26

    move-object/from16 v5, p0

    if-eqz v5, :cond_7

    invoke-virtual {v5}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_6

    :cond_0
    invoke-static {v5}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v8

    invoke-virtual {v5}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v9, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v10, 0x1

    invoke-static {v5, v10}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v6

    invoke-static {v5, v8, v10}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v11

    nop

    if-eqz p1, :cond_1

    const-string v0, "\u0421\u043e\u0437\u0434\u0430\u0439\u0442\u0435 PIN-\u043a\u043e\u0434 \u0421\u0435\u0439\u0444\u0430"

    goto :goto_0

    :cond_1
    const-string v0, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 PIN-\u043a\u043e\u0434 \u0421\u0435\u0439\u0444\u0430"

    :goto_0
    if-eqz p1, :cond_2

    const-string v1, "4 \u0446\u0438\u0444\u0440\u044b \u0434\u043b\u044f \u0437\u0430\u0449\u0438\u0442\u044b \u0441\u043a\u0440\u044b\u0442\u044b\u0445 \u0434\u0438\u0430\u043b\u043e\u0433\u043e\u0432 (+ \u043e\u0442\u043f\u0435\u0447\u0430\u0442\u043e\u043a \u043f\u0430\u043b\u044c\u0446\u0430)"

    goto :goto_1

    :cond_2
    const-string v1, "\u0414\u043e\u0441\u0442\u0443\u043f \u043a \u0441\u043a\u0440\u044b\u0442\u044b\u043c \u0447\u0430\u0442\u0430\u043c HerMax"

    :goto_1
    invoke-static {v11, v8, v0, v1}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x0

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x11

    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v2, v9

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v12, v1, v12, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v14, 0x4

    new-array v1, v14, [Landroid/view/View;

    move v2, v12

    :goto_2
    const/4 v3, 0x2

    if-ge v2, v14, :cond_3

    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget v7, v8, Lher/mod/HerTheme;->surfaceElevated:I

    const/high16 v16, 0x41000000    # 8.0f

    iget v15, v8, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v3, v10}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v7, v15, v3}, Lher/mod/HerShapes;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x41800000    # 16.0f

    mul-float/2addr v7, v9

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-direct {v3, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    mul-float v15, v9, v16

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    aput-object v4, v1, v2

    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    const/4 v10, 0x1

    goto :goto_2

    :cond_3
    const/high16 v16, 0x41000000    # 8.0f

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v0, Lher/mod/HerPrivacy$5;

    invoke-direct {v0, v2, v1, v8, v9}, Lher/mod/HerPrivacy$5;-><init>(Ljava/lang/StringBuilder;[Landroid/view/View;Lher/mod/HerTheme;F)V

    const-string v1, "2"

    const-string v4, "3"

    const-string v7, "1"

    filled-new-array {v7, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v4, "5"

    const-string v7, "6"

    const-string v10, "4"

    filled-new-array {v10, v4, v7}, [Ljava/lang/String;

    move-result-object v4

    const-string v7, "8"

    const-string v10, "9"

    const-string v15, "7"

    filled-new-array {v15, v7, v10}, [Ljava/lang/String;

    move-result-object v7

    const-string v10, "0"

    const-string v15, "\u232b"

    const-string v3, ""

    filled-new-array {v3, v10, v15}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v4, v7, v3}, [[Ljava/lang/String;

    move-result-object v10

    move v15, v12

    :goto_3
    if-ge v15, v14, :cond_6

    aget-object v1, v10, v15

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v12, -0x2

    invoke-direct {v4, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    mul-float v7, v9, v16

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    array-length v12, v1

    const/4 v7, 0x0

    :goto_4
    if-ge v7, v12, :cond_5

    move-object/from16 v18, v1

    aget-object v1, v18, v7

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v19

    const/high16 v20, 0x42680000    # 58.0f

    if-eqz v19, :cond_4

    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v21, 0x42940000    # 74.0f

    mul-float v21, v21, v9

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v13

    mul-float v20, v20, v9

    move-object/from16 v21, v0

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {v14, v13, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v14, v3

    move-object/from16 v17, v8

    move-object/from16 v3, v21

    const/16 v22, 0x2

    move-object v8, v4

    move/from16 v21, v7

    goto/16 :goto_5

    :cond_4
    move-object/from16 v21, v0

    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v14, 0x11

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setTextSize(F)V

    move/from16 v22, v0

    iget v0, v8, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v0, "sans-serif-medium"

    const/4 v14, 0x1

    invoke-static {v0, v14}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v0, v8, Lher/mod/HerTheme;->surfaceElevated:I

    iget v14, v8, Lher/mod/HerTheme;->primaryContainer:I

    move-object/from16 v23, v1

    iget v1, v8, Lher/mod/HerTheme;->strokeSubtle:I

    move-object/from16 v24, v2

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v2

    move-object/from16 v25, v3

    const/4 v3, 0x2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    mul-float v3, v9, v22

    invoke-static {v0, v14, v1, v2, v3}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v13}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v0, Lher/mod/HerPrivacy$6;

    move-object/from16 v17, v8

    move-object/from16 v3, v21

    move-object/from16 v1, v23

    move-object/from16 v2, v24

    move-object/from16 v14, v25

    const/16 v22, 0x2

    move-object v8, v4

    move/from16 v21, v7

    move/from16 v4, p1

    move-object/from16 v7, p2

    invoke-direct/range {v0 .. v7}, Lher/mod/HerPrivacy$6;-><init>(Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/lang/Runnable;ZLandroid/app/Activity;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42a00000    # 80.0f

    mul-float/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    mul-float v20, v20, v9

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {v0, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v14, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_5
    add-int/lit8 v7, v21, 0x1

    move-object/from16 v5, p0

    move-object v0, v3

    move-object v4, v8

    move-object v3, v14

    move-object/from16 v8, v17

    move-object/from16 v1, v18

    const/16 v13, 0x11

    const/4 v14, 0x4

    goto/16 :goto_4

    :cond_5
    move-object v14, v3

    move-object/from16 v17, v8

    const/16 v22, 0x2

    move-object v3, v0

    move-object v8, v4

    invoke-virtual {v11, v14, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v5, p0

    move-object/from16 v8, v17

    const/4 v12, 0x0

    const/16 v13, 0x11

    const/4 v14, 0x4

    goto/16 :goto_3

    :cond_6
    invoke-static {v11}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    const/4 v14, 0x1

    invoke-static {v6, v11, v14}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_7
    :goto_6
    return-void
.end method

.method private static toCsv(Ljava/util/Set;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0, p0}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_0

    const/16 v2, 0x2c

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toggleWhitelist(Landroid/content/Context;JLjava/lang/String;)V
    .locals 8

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_3

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0}, Lher/mod/HerPrivacy;->ensureLoaded(Landroid/content/Context;)V

    sget-object v0, Lher/mod/HerPrivacy;->WHITELIST:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p3, Lher/mod/HerPrivacy;->WHITELIST:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    sget-object v0, Lher/mod/HerPrivacy;->WHITELIST:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    if-eqz p3, :cond_2

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lher/mod/HerPrivacy;->HIDDEN_SUMMARIES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    new-instance v2, Lher/mod/HerPrivacy$HiddenChatSummary;

    const-string v6, ""

    const/4 v7, 0x0

    move-wide v3, p1

    move-object v5, p3

    invoke-direct/range {v2 .. v7}, Lher/mod/HerPrivacy$HiddenChatSummary;-><init>(JLjava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lher/mod/HerPrivacy;->saveHiddenMeta(Landroid/content/Context;)V

    :cond_2
    :goto_0
    sget-object p1, Lher/mod/HerPrivacy;->WHITELIST:Ljava/util/Set;

    invoke-static {p1}, Lher/mod/HerPrivacy;->toCsv(Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "ghost_whitelist_csv"

    invoke-static {p0, p2, p1}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public static unlockAndOpenVault(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 4

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lher/mod/HerPrivacy;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {p0}, Lher/mod/HerPrivacy;->hasVaultPin(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    new-instance v0, Lher/mod/HerPrivacy$1;

    invoke-direct {v0, p0, p1}, Lher/mod/HerPrivacy$1;-><init>(Landroid/app/Activity;Ljava/lang/Object;)V

    invoke-static {p0, v1, v0}, Lher/mod/HerPrivacy;->showPinSetupOrVerifySheet(Landroid/app/Activity;ZLjava/lang/Runnable;)V

    return-void

    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v0, v2, :cond_2

    const-string v0, "vault_use_biometric"

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    :try_start_0
    new-instance v0, Landroid/hardware/biometrics/BiometricPrompt$Builder;

    invoke-direct {v0, p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u0421\u0435\u0439\u0444 \u0447\u0430\u0442\u043e\u0432 HerMax"

    invoke-virtual {v0, v1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object v0

    const-string v1, "\u041f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0442\u0435 \u043b\u0438\u0447\u043d\u043e\u0441\u0442\u044c \u0434\u043b\u044f \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u0441\u043a\u0440\u044b\u0442\u044b\u043c \u043f\u0435\u0440\u0435\u043f\u0438\u0441\u043a\u0430\u043c"

    invoke-virtual {v0, v1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setSubtitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object v0

    const-string v1, "\u0412\u0432\u0435\u0441\u0442\u0438 PIN"

    invoke-virtual {p0}, Landroid/app/Activity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lher/mod/HerPrivacy$2;

    invoke-direct {v3, p0, p1}, Lher/mod/HerPrivacy$2;-><init>(Landroid/app/Activity;Ljava/lang/Object;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setNegativeButton(Ljava/lang/CharSequence;Ljava/util/concurrent/Executor;Landroid/content/DialogInterface$OnClickListener;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->build()Landroid/hardware/biometrics/BiometricPrompt;

    move-result-object v0

    new-instance v1, Landroid/os/CancellationSignal;

    invoke-direct {v1}, Landroid/os/CancellationSignal;-><init>()V

    invoke-virtual {p0}, Landroid/app/Activity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Lher/mod/HerPrivacy$3;

    invoke-direct {v3, p0, p1}, Lher/mod/HerPrivacy$3;-><init>(Landroid/app/Activity;Ljava/lang/Object;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/biometrics/BiometricPrompt;->authenticate(Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    :cond_2
    new-instance v0, Lher/mod/HerPrivacy$4;

    invoke-direct {v0, p0, p1}, Lher/mod/HerPrivacy$4;-><init>(Landroid/app/Activity;Ljava/lang/Object;)V

    const/4 p1, 0x0

    invoke-static {p0, p1, v0}, Lher/mod/HerPrivacy;->showPinSetupOrVerifySheet(Landroid/app/Activity;ZLjava/lang/Runnable;)V

    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method public static updateChatSummaryFromQh3(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 6

    invoke-static {p1}, Lher/mod/HerCoreV3;->getQh3ChatId(Ljava/lang/Object;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lher/mod/HerCoreV3;->getQh3Title(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1}, Lher/mod/HerCoreV3;->getQh3Subtitle(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1}, Lher/mod/HerCoreV3;->getQh3Unread(Ljava/lang/Object;)I

    move-result v5

    sget-object p0, Lher/mod/HerPrivacy;->HIDDEN_SUMMARIES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    new-instance v0, Lher/mod/HerPrivacy$HiddenChatSummary;

    invoke-direct/range {v0 .. v5}, Lher/mod/HerPrivacy$HiddenChatSummary;-><init>(JLjava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
