.class public final Lher/mod/ModCloud;
.super Ljava/lang/Object;
.source "ModCloud.java"


# static fields
.field private static final FETCH_COOLDOWN_MS:J = 0xafc8L

.field public static final KEY_FRAME_COLOR:Ljava/lang/String; = "frame_color"

.field public static final KEY_MUSIC_ART_URL:Ljava/lang/String; = "music_art_url"

.field public static final KEY_MUSIC_PREVIEW_URL:Ljava/lang/String; = "music_preview_url"

.field public static final KEY_NICK_COLOR:Ljava/lang/String; = "nick_color"

.field public static final KEY_SELF_VIBE:Ljava/lang/String; = "self_vibe"

.field private static final LAST_FETCH_MS:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public static final PEER_FRAME_COLORS:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final PEER_NICK_COLORS:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final PEER_PREVIEWS:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final PEER_VIBES:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final POOL:Ljava/util/concurrent/ExecutorService;

.field private static final PREF_CLOUD:Ljava/lang/String; = "hermax_cloud_v1"

.field public static final RTDB_BASE:Ljava/lang/String; = "https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app/hermax"

.field private static volatile cacheLoaded:Z

.field private static volatile cloudStatus:Ljava/lang/String;

.field private static volatile lastUploadedSig:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModCloud;->PEER_PREVIEWS:Ljava/util/concurrent/ConcurrentHashMap;

    .line 36
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModCloud;->PEER_VIBES:Ljava/util/concurrent/ConcurrentHashMap;

    .line 37
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModCloud;->PEER_FRAME_COLORS:Ljava/util/concurrent/ConcurrentHashMap;

    .line 38
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModCloud;->PEER_NICK_COLORS:Ljava/util/concurrent/ConcurrentHashMap;

    .line 40
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModCloud;->LAST_FETCH_MS:Ljava/util/concurrent/ConcurrentHashMap;

    .line 41
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lher/mod/ModCloud;->POOL:Ljava/util/concurrent/ExecutorService;

    .line 42
    const/4 v0, 0x0

    sput-boolean v0, Lher/mod/ModCloud;->cacheLoaded:Z

    .line 43
    const-string v0, ""

    sput-object v0, Lher/mod/ModCloud;->lastUploadedSig:Ljava/lang/String;

    .line 44
    const-string v0, "\u0413\u043e\u0442\u043e\u0432\u043e"

    sput-object v0, Lher/mod/ModCloud;->cloudStatus:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ensureLoaded(Landroid/content/Context;)V
    .locals 9

    .line 53
    sget-boolean v0, Lher/mod/ModCloud;->cacheLoaded:Z

    if-eqz v0, :cond_0

    return-void

    .line 54
    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 55
    if-nez p0, :cond_1

    return-void

    .line 56
    :cond_1
    const-class v0, Lher/mod/ModCloud;

    monitor-enter v0

    .line 57
    :try_start_0
    sget-boolean v1, Lher/mod/ModCloud;->cacheLoaded:Z

    if-eqz v1, :cond_2

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    return-void

    .line 59
    :cond_2
    :try_start_1
    const-string v1, "hermax_cloud_v1"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 60
    const-string v1, "extras_json"

    const-string v3, ""

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 61
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    .line 62
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 63
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    .line 64
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    .line 65
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 67
    :try_start_2
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 68
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 69
    if-nez v3, :cond_3

    goto :goto_0

    .line 70
    :cond_3
    const-string v6, "mp"

    const-string v7, ""

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 71
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4

    sget-object v7, Lher/mod/ModCloud;->PEER_PREVIEWS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v7, v8, v6}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    :cond_4
    const-string v6, "vb"

    const-string v7, ""

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 73
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_5

    sget-object v7, Lher/mod/ModCloud;->PEER_VIBES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v7, v8, v6}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    :cond_5
    const-string v6, "fc"

    invoke-virtual {v3, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 75
    if-eqz v6, :cond_6

    sget-object v7, Lher/mod/ModCloud;->PEER_FRAME_COLORS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v8, v6}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    :cond_6
    const-string v6, "nc"

    invoke-virtual {v3, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    .line 77
    if-eqz v3, :cond_7

    sget-object v6, Lher/mod/ModCloud;->PEER_NICK_COLORS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v6, v4, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 78
    :catchall_0
    move-exception v3

    :cond_7
    :goto_1
    nop

    .line 79
    goto :goto_0

    .line 81
    :catchall_1
    move-exception p0

    :cond_8
    nop

    .line 82
    const/4 p0, 0x1

    :try_start_3
    sput-boolean p0, Lher/mod/ModCloud;->cacheLoaded:Z

    .line 83
    monitor-exit v0

    .line 84
    return-void

    .line 83
    :catchall_2
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p0
.end method

.method private static fetchGrantOnly(Landroid/content/Context;J)V
    .locals 3

    .line 238
    :try_start_0
    const-string p0, "GET"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app/hermax/grants/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".json"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModCloud;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 239
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "null"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 240
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 241
    const-string p0, "tok"

    const-string v1, ""

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 242
    const-string v1, "m"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 243
    if-eqz v0, :cond_2

    invoke-static {p1, p2, v0, p0}, Lher/mod/ModCloud;->verifyGrant(JILjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 244
    sget-object p0, Lher/mod/ModBadges;->OFFICIAL_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    or-int/lit8 p2, v0, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 245
    invoke-static {}, Lher/mod/ModBadges;->invalidateCache()V

    .line 246
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 239
    :cond_1
    :goto_0
    return-void

    .line 248
    :catchall_0
    move-exception p0

    :cond_2
    :goto_1
    nop

    .line 249
    return-void
.end method

.method public static fetchKnownPeersAsync(Landroid/content/Context;)V
    .locals 2

    .line 217
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 218
    if-nez p0, :cond_0

    return-void

    .line 219
    :cond_0
    sget-object v0, Lher/mod/ModCloud;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lher/mod/ModCloud$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lher/mod/ModCloud$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 234
    return-void
.end method

.method public static fetchPeerBlocking(Landroid/content/Context;J)V
    .locals 21

    .line 253
    move-wide/from16 v1, p1

    const-string v3, ".json"

    const-string v4, "GET"

    :try_start_0
    invoke-static/range {p0 .. p0}, Lher/mod/ModCloud;->ensureLoaded(Landroid/content/Context;)V

    .line 254
    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->ensureLoaded(Landroid/content/Context;)V

    invoke-static/range {p0 .. p2}, Lher/mod/HerBadgesV3;->fetchPeerBlocking(Landroid/content/Context;J)V

    .line 256
    nop

    .line 257
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app/hermax/grants/"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x0

    invoke-static {v4, v0, v5}, Lher/mod/ModCloud;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 258
    const-string v6, "null"

    const-string v7, ""

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v0, :cond_1

    :try_start_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_1

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-nez v10, :cond_1

    .line 260
    :try_start_2
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 261
    const-string v0, "tok"

    invoke-virtual {v10, v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 262
    const-string v11, "m"

    invoke-virtual {v10, v11, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    .line 263
    if-eqz v10, :cond_0

    invoke-static {v1, v2, v10, v0}, Lher/mod/ModCloud;->verifyGrant(JILjava/lang/String;)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_0

    .line 264
    or-int/2addr v10, v9

    .line 265
    :try_start_3
    sget-object v0, Lher/mod/ModBadges;->OFFICIAL_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v0, v11, v12}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 267
    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    :cond_0
    move v10, v8

    :goto_0
    move v12, v10

    goto :goto_1

    .line 270
    :cond_1
    move v12, v8

    :goto_1
    :try_start_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app/hermax/users/"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0, v5}, Lher/mod/ModCloud;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 271
    nop

    .line 272
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_15

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    .line 273
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 274
    const-string v0, "t"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v0, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 275
    const-string v0, "f"

    invoke-virtual {v3, v0, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v15

    .line 276
    const-string v0, "fc"

    invoke-virtual {v3, v0, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 277
    const-string v6, "nc"

    invoke-virtual {v3, v6, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 278
    const-string v10, "mt"

    invoke-virtual {v3, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 279
    const-string v11, "ma"

    invoke-virtual {v3, v11, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 280
    const-string v13, "mi"

    const/16 v14, 0xf

    invoke-virtual {v3, v13, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    .line 281
    const-string v13, "mp"

    invoke-virtual {v3, v13, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 282
    const-string v8, "vb"

    invoke-virtual {v3, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 284
    or-int/lit8 v7, v12, 0x1

    .line 285
    sget-object v8, Lher/mod/ModBadges;->OFFICIAL_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    .line 286
    if-eqz v8, :cond_2

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    or-int/2addr v7, v8

    .line 288
    :cond_2
    sget-object v8, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lher/mod/ModBadges$PeerMeta;

    .line 289
    if-nez v8, :cond_3

    .line 290
    sget-object v8, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    new-instance v9, Lher/mod/ModBadges$PeerMeta;

    move-object v1, v13

    move-object v13, v9

    move v2, v14

    move v14, v7

    move/from16 v16, v2

    move-object/from16 v17, v10

    move-object/from16 v18, v11

    move-wide/from16 v19, v4

    invoke-direct/range {v13 .. v20}, Lher/mod/ModBadges$PeerMeta;-><init>(IIILjava/lang/String;Ljava/lang/String;J)V

    invoke-virtual {v8, v12, v9}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    const/16 v16, 0x1

    goto :goto_3

    .line 293
    :cond_3
    move-object v1, v13

    move v2, v14

    iget v9, v8, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    iget v12, v8, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    or-int/2addr v12, v7

    if-eq v9, v12, :cond_4

    .line 294
    iget v9, v8, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    or-int/2addr v7, v9

    iput v7, v8, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    .line 295
    const/16 v16, 0x1

    goto :goto_2

    .line 293
    :cond_4
    const/16 v16, 0x0

    .line 297
    :goto_2
    iget-wide v12, v8, Lher/mod/ModBadges$PeerMeta;->updatedAtMs:J

    cmp-long v7, v4, v12

    if-gez v7, :cond_5

    iget-object v7, v8, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_a

    .line 298
    :cond_5
    iget v7, v8, Lher/mod/ModBadges$PeerMeta;->frameStyle:I

    if-eq v7, v15, :cond_6

    iput v15, v8, Lher/mod/ModBadges$PeerMeta;->frameStyle:I

    const/16 v16, 0x1

    .line 299
    :cond_6
    iget v7, v8, Lher/mod/ModBadges$PeerMeta;->musicIcon:I

    if-eq v7, v2, :cond_7

    iput v2, v8, Lher/mod/ModBadges$PeerMeta;->musicIcon:I

    const/16 v16, 0x1

    .line 300
    :cond_7
    iget-object v2, v8, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    iput-object v10, v8, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    const/16 v16, 0x1

    .line 301
    :cond_8
    iget-object v2, v8, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    invoke-virtual {v11, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    iput-object v11, v8, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    const/16 v16, 0x1

    .line 302
    :cond_9
    iget-wide v9, v8, Lher/mod/ModBadges$PeerMeta;->updatedAtMs:J

    cmp-long v2, v4, v9

    if-lez v2, :cond_a

    iput-wide v4, v8, Lher/mod/ModBadges$PeerMeta;->updatedAtMs:J

    .line 305
    :cond_a
    :goto_3
    sget-object v2, Lher/mod/ModCloud;->PEER_PREVIEWS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    .line 306
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    sget-object v1, Lher/mod/ModCloud;->PEER_PREVIEWS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_b
    sget-object v2, Lher/mod/ModCloud;->PEER_PREVIEWS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2, v4, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    :goto_4
    const/16 v16, 0x1

    .line 309
    :cond_c
    sget-object v1, Lher/mod/ModCloud;->PEER_VIBES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 310
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    sget-object v1, Lher/mod/ModCloud;->PEER_VIBES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_d
    sget-object v1, Lher/mod/ModCloud;->PEER_VIBES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 311
    :goto_5
    const/16 v16, 0x1

    .line 313
    :cond_e
    sget-object v1, Lher/mod/ModCloud;->PEER_FRAME_COLORS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 314
    if-eqz v1, :cond_f

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v1, v0, :cond_11

    .line 315
    :cond_f
    if-nez v0, :cond_10

    sget-object v0, Lher/mod/ModCloud;->PEER_FRAME_COLORS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_10
    sget-object v1, Lher/mod/ModCloud;->PEER_FRAME_COLORS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    :goto_6
    const/16 v16, 0x1

    .line 318
    :cond_11
    sget-object v0, Lher/mod/ModCloud;->PEER_NICK_COLORS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 319
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, v6, :cond_12

    goto :goto_7

    :cond_12
    move/from16 v8, v16

    goto :goto_9

    .line 320
    :cond_13
    :goto_7
    if-nez v6, :cond_14

    sget-object v0, Lher/mod/ModCloud;->PEER_NICK_COLORS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    :cond_14
    sget-object v0, Lher/mod/ModCloud;->PEER_NICK_COLORS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 321
    :goto_8
    const/4 v8, 0x1

    .line 323
    :goto_9
    goto :goto_a

    :cond_15
    if-eqz v12, :cond_17

    .line 324
    sget-object v0, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lher/mod/ModBadges$PeerMeta;

    .line 325
    if-nez v0, :cond_16

    .line 326
    sget-object v0, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    new-instance v2, Lher/mod/ModBadges$PeerMeta;

    const-string v15, ""

    const-string v16, ""

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    const/4 v13, 0x1

    const/16 v14, 0xf

    move-object v11, v2

    invoke-direct/range {v11 .. v18}, Lher/mod/ModBadges$PeerMeta;-><init>(IIILjava/lang/String;Ljava/lang/String;J)V

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    const/4 v8, 0x1

    goto :goto_a

    .line 328
    :cond_16
    iget v1, v0, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    and-int/2addr v1, v12

    if-eq v1, v12, :cond_17

    .line 329
    iget v1, v0, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    or-int/2addr v1, v12

    iput v1, v0, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    .line 330
    const/4 v8, 0x1

    goto :goto_a

    .line 334
    :cond_17
    const/4 v8, 0x0

    :goto_a
    if-eqz v8, :cond_18

    .line 335
    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->persistPeers(Landroid/content/Context;)V

    .line 336
    invoke-static/range {p0 .. p0}, Lher/mod/ModCloud;->persistExtras(Landroid/content/Context;)V

    .line 337
    invoke-static {}, Lher/mod/ModBadges;->invalidateCache()V

    .line 338
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 339
    const-string v0, "\u0421\u0438\u043d\u0445\u0440\u043e\u043d\u0438\u0437\u0430\u0446\u0438\u044f \u041e\u041a"

    sput-object v0, Lher/mod/ModCloud;->cloudStatus:Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_b

    .line 341
    :catchall_2
    move-exception v0

    :cond_18
    :goto_b
    nop

    .line 342
    return-void
.end method

.method public static getPeerPreviewUrl(Landroid/content/Context;JZ)Ljava/lang/String;
    .locals 1

    .line 111
    const-string v0, ""

    if-eqz p3, :cond_0

    const-string p1, "music_preview_url"

    invoke-static {p0, p1, v0}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 112
    :cond_0
    invoke-static {p0}, Lher/mod/ModCloud;->ensureLoaded(Landroid/content/Context;)V

    .line 113
    sget-object p0, Lher/mod/ModCloud;->PEER_PREVIEWS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 114
    if-eqz p0, :cond_1

    move-object v0, p0

    :cond_1
    return-object v0
.end method

.method public static getStatusText()Ljava/lang/String;
    .locals 1

    .line 49
    sget-object v0, Lher/mod/ModCloud;->cloudStatus:Ljava/lang/String;

    return-object v0
.end method

.method public static getUserFrameColor(Landroid/content/Context;JZ)I
    .locals 1

    .line 125
    const/4 v0, 0x0

    if-eqz p3, :cond_0

    const-string p1, "frame_color"

    invoke-static {p0, p1, v0}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 126
    :cond_0
    invoke-static {p0}, Lher/mod/ModCloud;->ensureLoaded(Landroid/content/Context;)V

    .line 127
    sget-object p0, Lher/mod/ModCloud;->PEER_FRAME_COLORS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    .line 128
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_1
    return v0
.end method

.method public static getUserNickColor(Landroid/content/Context;JZ)I
    .locals 1

    .line 132
    const/4 v0, 0x0

    if-eqz p3, :cond_0

    const-string p1, "nick_color"

    invoke-static {p0, p1, v0}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 133
    :cond_0
    invoke-static {p0}, Lher/mod/ModCloud;->ensureLoaded(Landroid/content/Context;)V

    .line 134
    sget-object p0, Lher/mod/ModCloud;->PEER_NICK_COLORS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    .line 135
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_1
    return v0
.end method

.method public static getUserVibe(Landroid/content/Context;JZ)Ljava/lang/String;
    .locals 1

    .line 118
    const-string v0, ""

    if-eqz p3, :cond_0

    const-string p1, "self_vibe"

    invoke-static {p0, p1, v0}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 119
    :cond_0
    invoke-static {p0}, Lher/mod/ModCloud;->ensureLoaded(Landroid/content/Context;)V

    .line 120
    sget-object p0, Lher/mod/ModCloud;->PEER_VIBES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 121
    if-eqz p0, :cond_1

    move-object v0, p0

    :cond_1
    return-object v0
.end method

.method public static httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 399
    nop

    .line 401
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    .line 402
    :try_start_1
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 403
    const/16 p0, 0x1194

    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 404
    const/16 p0, 0x157c

    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 405
    const-string p0, "Accept"

    const-string v1, "application/json"

    invoke-virtual {p1, p0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 406
    const-string p0, "User-Agent"

    const-string v1, "HerMax/26.34.1-v2"

    invoke-virtual {p1, p0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 407
    if-eqz p2, :cond_1

    .line 408
    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 409
    const-string p0, "Content-Type"

    const-string v1, "application/json; charset=UTF-8"

    invoke-virtual {p1, p0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 411
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    .line 412
    :try_start_2
    invoke-virtual {p2, p0}, Ljava/io/OutputStream;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 413
    if-eqz p2, :cond_1

    :try_start_3
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_8

    goto :goto_1

    .line 411
    :catchall_0
    move-exception p0

    if-eqz p2, :cond_0

    :try_start_4
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p2

    :try_start_5
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw p0

    .line 415
    :cond_1
    :goto_1
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0

    .line 416
    const/16 p2, 0xc8

    if-lt p0, p2, :cond_7

    const/16 p2, 0x12c

    if-lt p0, p2, :cond_2

    goto :goto_6

    .line 417
    :cond_2
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_8

    .line 418
    :try_start_6
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 419
    const/16 v1, 0x1000

    :try_start_7
    new-array v1, v1, [B

    .line 421
    :goto_2
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_3

    .line 422
    const/4 v3, 0x0

    invoke-virtual {p2, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_2

    .line 424
    :cond_3
    new-instance v1, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 425
    :try_start_8
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    if-eqz p0, :cond_4

    :try_start_9
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    .line 429
    :cond_4
    if-eqz p1, :cond_5

    .line 430
    :try_start_a
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p0

    .line 424
    :cond_5
    :goto_3
    return-object v1

    .line 417
    :catchall_3
    move-exception v1

    :try_start_b
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception p2

    :try_start_c
    invoke-virtual {v1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_5
    move-exception p2

    if-eqz p0, :cond_6

    :try_start_d
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    goto :goto_5

    :catchall_6
    move-exception p0

    :try_start_e
    invoke-virtual {p2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_5
    throw p2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    .line 429
    :cond_7
    :goto_6
    if-eqz p1, :cond_8

    .line 430
    :try_start_f
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    goto :goto_7

    :catchall_7
    move-exception p0

    .line 416
    :cond_8
    :goto_7
    return-object v0

    .line 426
    :catchall_8
    move-exception p0

    goto :goto_8

    :catchall_9
    move-exception p0

    move-object p1, v0

    .line 427
    :goto_8
    nop

    .line 429
    if-eqz p1, :cond_9

    .line 430
    :try_start_10
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_a

    goto :goto_9

    :catchall_a
    move-exception p0

    .line 427
    :cond_9
    :goto_9
    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1

    .line 139
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 140
    if-nez p0, :cond_0

    return-void

    .line 141
    :cond_0
    invoke-static {p0}, Lher/mod/ModCloud;->ensureLoaded(Landroid/content/Context;)V

    .line 143
    invoke-static {p0}, Lher/mod/ModCloud;->fetchKnownPeersAsync(Landroid/content/Context;)V

    invoke-static {p0}, Lher/mod/HerBadgesV3;->syncAllAsync(Landroid/content/Context;)V

    .line 144
    return-void
.end method

.method static synthetic lambda$fetchKnownPeersAsync$2(Landroid/content/Context;)V
    .locals 7

    .line 221
    :try_start_0
    invoke-static {p0}, Lher/mod/ModBadges;->ensureLoaded(Landroid/content/Context;)V

    .line 222
    nop

    .line 223
    sget-object v0, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 224
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    cmp-long v5, v5, v3

    if-gtz v5, :cond_1

    goto :goto_0

    .line 225
    :cond_1
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-static {p0, v5, v6}, Lher/mod/ModCloud;->fetchPeerBlocking(Landroid/content/Context;J)V

    .line 226
    add-int/lit8 v1, v1, 0x1

    const/16 v2, 0x19

    if-lt v1, v2, :cond_2

    goto :goto_1

    .line 227
    :cond_2
    goto :goto_0

    .line 228
    :cond_3
    :goto_1
    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v0

    .line 229
    cmp-long v2, v0, v3

    if-lez v2, :cond_4

    .line 230
    invoke-static {p0, v0, v1}, Lher/mod/ModCloud;->fetchGrantOnly(Landroid/content/Context;J)V
    :cond_4
    invoke-static {p0}, Lher/mod/HerBadgesV3;->syncAllBlocking(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 232
    :catchall_0
    move-exception p0

    goto :goto_2

    :goto_2
    nop

    .line 233
    return-void
.end method

.method static synthetic lambda$pushOwnerGrantAsync$3(Landroid/content/Context;IJLjava/lang/Runnable;)V
    .locals 11

    .line 352
    :try_start_0
    invoke-static {p0}, Lher/mod/ModBadges;->isDeveloper(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 353
    :cond_0
    invoke-static {p0}, Lher/mod/ModBadges;->ensureLoaded(Landroid/content/Context;)V

    .line 354
    or-int/lit8 p1, p1, 0x1

    .line 357
    sget-object v0, Lher/mod/ModBadges;->OFFICIAL_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 358
    sget-object v0, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lher/mod/ModBadges$PeerMeta;

    .line 359
    if-nez v0, :cond_1

    .line 360
    sget-object v0, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    new-instance v10, Lher/mod/ModBadges$PeerMeta;

    const-string v5, ""

    const-string v6, ""

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const/4 v3, 0x1

    const/16 v4, 0xf

    move-object v1, v10

    move v2, p1

    invoke-direct/range {v1 .. v8}, Lher/mod/ModBadges$PeerMeta;-><init>(IIILjava/lang/String;Ljava/lang/String;J)V

    invoke-virtual {v0, v9, v10}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 362
    :cond_1
    iput p1, v0, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    .line 364
    :goto_0
    invoke-static {p0}, Lher/mod/ModBadges;->persistPeers(Landroid/content/Context;)V

    .line 365
    invoke-static {}, Lher/mod/ModBadges;->invalidateCache()V

    .line 366
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 368
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "HMX1-"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "-"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lher/mod/ModBadges;->signPayloadHmac16(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 369
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 370
    const-string v1, "tok"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 371
    const-string p0, "m"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 372
    const-string p0, "by"

    const-wide/32 v1, 0x7c638e2

    invoke-virtual {v0, p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 373
    const-string p0, "t"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 375
    const-string p0, "PUT"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app/hermax/grants/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ".json"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lher/mod/ModCloud;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 376
    if-eqz p0, :cond_2

    .line 377
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u0417\u043d\u0430\u0447\u043e\u043a \u0432\u044b\u0434\u0430\u043d \u0432 \u043e\u0431\u043b\u0430\u043a\u043e UID "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lher/mod/ModCloud;->cloudStatus:Ljava/lang/String;

    .line 379
    :cond_2
    if-eqz p4, :cond_3

    .line 380
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {p0, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 382
    :catchall_0
    move-exception p0

    :cond_3
    :goto_1
    nop

    .line 383
    return-void
.end method

.method static synthetic lambda$scheduleFetchPeer$1(Landroid/content/Context;J)V
    .locals 0

    .line 213
    invoke-static {p0, p1, p2}, Lher/mod/ModCloud;->fetchPeerBlocking(Landroid/content/Context;J)V

    return-void
.end method

.method static synthetic lambda$uploadSelfStateAsync$0(Landroid/content/Context;Z)V
    .locals 16

    .line 151
    move-object/from16 v0, p0

    const-string v1, ""

    const-string v2, "|"

    :try_start_0
    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v3

    .line 152
    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-gtz v5, :cond_0

    return-void

    .line 154
    :cond_0
    const-string v5, "cloud_profile_sync"

    const/4 v6, 0x1

    invoke-static {v0, v5, v6}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_sync_ok

    return-void

    :cond_sync_ok
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->isFramesEnabled(Landroid/content/Context;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_1

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getFrameStyle(Landroid/content/Context;)I

    move-result v5

    goto :goto_0

    :cond_1
    move v5, v6

    .line 155
    :goto_0
    const-string v7, "frame_color"

    invoke-static {v0, v7, v6}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v7

    .line 156
    const-string v8, "nick_color"

    invoke-static {v0, v8, v6}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    .line 157
    const-string v8, "self_vibe"

    invoke-static {v0, v8, v1}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x30

    invoke-static {v8, v9}, Lher/mod/ModCloud;->safeStr(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    .line 159
    const-string v10, "music_enabled"

    const/4 v11, 0x1

    invoke-static {v0, v10, v11}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v10

    .line 160
    nop

    .line 161
    nop

    .line 162
    const/16 v12, 0xf

    if-eqz v10, :cond_3

    .line 163
    invoke-static/range {p0 .. p0}, Lher/mod/ModMusic;->getPlaylist(Landroid/content/Context;)Ljava/util/List;

    move-result-object v10

    .line 164
    if-eqz v10, :cond_2

    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_2

    .line 165
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v13

    invoke-static {v0, v13}, Lher/mod/ModMusic;->getActiveIndex(Landroid/content/Context;I)I

    move-result v13

    .line 166
    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lher/mod/ModMusic$TrackItem;

    .line 167
    if-eqz v10, :cond_2

    .line 168
    iget-object v13, v10, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    const/16 v14, 0x40

    invoke-static {v13, v14}, Lher/mod/ModCloud;->safeStr(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v13

    .line 169
    iget-object v14, v10, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    invoke-static {v14, v9}, Lher/mod/ModCloud;->safeStr(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    .line 170
    iget v10, v10, Lher/mod/ModMusic$TrackItem;->iconIdx:I

    and-int/2addr v12, v10

    goto :goto_1

    .line 173
    :cond_2
    move-object v9, v1

    move-object v13, v9

    :goto_1
    const-string v10, "music_preview_url"

    invoke-static {v0, v10, v1}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v10, 0x118

    invoke-static {v1, v10}, Lher/mod/ModCloud;->safeStr(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    move-object v10, v1

    move-object v1, v13

    goto :goto_2

    .line 162
    :cond_3
    move-object v9, v1

    move-object v10, v9

    .line 176
    :goto_2
    invoke-static {v0, v3, v4, v11}, Lher/mod/ModBadges;->getBadgesForUser(Landroid/content/Context;JZ)I

    move-result v0

    .line 177
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 178
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_has_custom

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_has_custom

    if-nez v7, :cond_has_custom

    if-nez v6, :cond_has_custom

    return-void

    :cond_has_custom
    if-nez p1, :cond_4

    sget-object v13, Lher/mod/ModCloud;->lastUploadedSig:Ljava/lang/String;

    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_4

    return-void

    .line 180
    :cond_4
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    .line 181
    const-string v14, "u"

    invoke-virtual {v13, v14, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 182
    const-string v14, "t"

    move v15, v12

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v13, v14, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 183
    const-string v11, "f"

    invoke-virtual {v13, v11, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 184
    const-string v5, "fc"

    invoke-virtual {v13, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 185
    const-string v5, "mt"

    invoke-virtual {v13, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 186
    const-string v1, "ma"

    invoke-virtual {v13, v1, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 187
    const-string v1, "mi"

    move v12, v15

    invoke-virtual {v13, v1, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 188
    const-string v1, "mp"

    invoke-virtual {v13, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 189
    const-string v1, "vb"

    invoke-virtual {v13, v1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 190
    const-string v1, "nc"

    invoke-virtual {v13, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 191
    const-string v1, "bm"

    const/4 v5, 0x1

    and-int/2addr v0, v5

    invoke-virtual {v13, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 193
    const-string v0, "PUT"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app/hermax/users/"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ".json"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v1, v5}, Lher/mod/ModCloud;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 194
    if-eqz v0, :cond_5

    .line 195
    sput-object v2, Lher/mod/ModCloud;->lastUploadedSig:Ljava/lang/String;

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0421\u0438\u043d\u0445\u0440\u043e\u043d\u0438\u0437\u0438\u0440\u043e\u0432\u0430\u043d\u043e (UID "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lher/mod/ModCloud;->cloudStatus:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    .line 198
    :catchall_0
    move-exception v0

    :cond_5
    :goto_3
    nop

    .line 199
    return-void
.end method

.method private static persistExtras(Landroid/content/Context;)V
    .locals 9

    .line 88
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 89
    if-nez p0, :cond_0

    return-void

    .line 90
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 91
    sget-object v1, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 92
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-gtz v3, :cond_2

    goto :goto_0

    .line 93
    :cond_2
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 94
    sget-object v4, Lher/mod/ModCloud;->PEER_PREVIEWS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 95
    sget-object v5, Lher/mod/ModCloud;->PEER_VIBES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v5, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 96
    sget-object v6, Lher/mod/ModCloud;->PEER_FRAME_COLORS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v6, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    .line 97
    sget-object v7, Lher/mod/ModCloud;->PEER_NICK_COLORS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v7, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    .line 98
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_6

    :cond_3
    if-eqz v5, :cond_4

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_6

    :cond_4
    if-eqz v6, :cond_5

    .line 99
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-nez v8, :cond_6

    :cond_5
    if-eqz v7, :cond_1

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-nez v8, :cond_6

    goto :goto_0

    .line 100
    :cond_6
    if-eqz v4, :cond_7

    const-string v8, "mp"

    invoke-virtual {v3, v8, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 101
    :cond_7
    if-eqz v5, :cond_8

    const-string v4, "vb"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 102
    :cond_8
    if-eqz v6, :cond_9

    const-string v4, "fc"

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 103
    :cond_9
    if-eqz v7, :cond_a

    const-string v4, "nc"

    invoke-virtual {v3, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 104
    :cond_a
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 105
    goto/16 :goto_0

    .line 106
    :cond_b
    const-string v1, "hermax_cloud_v1"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "extras_json"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 107
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 108
    return-void
.end method

.method public static pushOwnerGrantAsync(Landroid/content/Context;JILjava/lang/Runnable;)V
    .locals 7

    .line 348
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    .line 349
    if-eqz v1, :cond_1

    const-wide/16 v2, 0x0

    cmp-long p0, p1, v2

    if-gtz p0, :cond_0

    goto :goto_0

    .line 350
    :cond_0
    sget-object p0, Lher/mod/ModCloud;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v6, Lher/mod/ModCloud$$ExternalSyntheticLambda3;

    move-object v0, v6

    move v2, p3

    move-wide v3, p1

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lher/mod/ModCloud$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;IJLjava/lang/Runnable;)V

    invoke-interface {p0, v6}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 384
    return-void

    .line 349
    :cond_1
    :goto_0
    return-void
.end method

.method private static safeStr(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 393
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 394
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 395
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method public static scheduleFetchPeer(Landroid/content/Context;J)V
    .locals 6

    .line 203
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    return-void

    .line 204
    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 205
    if-nez p0, :cond_1

    return-void

    .line 206
    :cond_1
    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v0

    .line 207
    cmp-long v0, p1, v0

    if-nez v0, :cond_2

    return-void

    .line 208
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 209
    sget-object v2, Lher/mod/ModCloud;->LAST_FETCH_MS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 210
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/32 v4, 0xafc8

    cmp-long v2, v2, v4

    if-gez v2, :cond_3

    return-void

    .line 211
    :cond_3
    sget-object v2, Lher/mod/ModCloud;->LAST_FETCH_MS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    sget-object v0, Lher/mod/ModCloud;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lher/mod/ModCloud$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lher/mod/ModCloud$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;J)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 214
    return-void
.end method

.method public static uploadSelfStateAsync(Landroid/content/Context;Z)V
    .locals 2

    .line 147
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 148
    if-nez p0, :cond_0

    return-void

    .line 149
    :cond_0
    sget-object v0, Lher/mod/ModCloud;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lher/mod/ModCloud$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lher/mod/ModCloud$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Z)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 200
    return-void
.end method

.method private static verifyGrant(JILjava/lang/String;)Z
    .locals 2

    .line 387
    if-eqz p3, :cond_1

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 388
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HMX1-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "-"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lher/mod/ModBadges;->signPayloadHmac16(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 389
    invoke-virtual {p3, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 387
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method
