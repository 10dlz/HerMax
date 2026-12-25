.class public final Lher/mod/HerBadgesV3;
.super Ljava/lang/Object;
.source "HerBadgesV3.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerBadgesV3$CenteredBadgeSpan;,
        Lher/mod/HerBadgesV3$InspectCallback;,
        Lher/mod/HerBadgesV3$CodeInfo;,
        Lher/mod/HerBadgesV3$RedeemCallback;,
        Lher/mod/HerBadgesV3$RedeemResult;
    }
.end annotation


# static fields
.field private static final BULK_COOLDOWN_MS:J = 0xea60L

.field private static final CLOUD_BADGES:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final CREATOR_UID:J = 0x7c638e2L

.field private static final ICON_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private static final LAST_PEER_FETCH_MS:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX_INLINE_BADGES:I = 0x3

.field private static final PEER_COOLDOWN_MS:J = 0xafc8L

.field private static final POOL:Ljava/util/concurrent/ExecutorService;

.field private static final PREF_CLOUD_MAP:Ljava/lang/String; = "cloud_badges_v3_json"

.field private static final PREF_LAST_CHAT:Ljava/lang/String; = "her_last_chat_id"

.field private static final REDEEM_API_FALLBACK_URL:Ljava/lang/String; = "https://herstore.pages.dev/api/redeem"

.field private static final REDEEM_API_URL:Ljava/lang/String; = "https://api.herstore.fun/api/redeem"

.field private static final RTDB_CLOUD_BADGES:Ljava/lang/String; = "https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app/hermax/cloudBadges"

.field private static final SCALLOP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Path;",
            ">;"
        }
    .end annotation
.end field

.field private static final USER_AGENT:Ljava/lang/String; = "HerMax/2.7.1 (Android)"

.field private static final VPS_CLOUD_BADGES:Ljava/lang/String; = "https://api.herstore.fun/api/hermax-badges"

.field private static volatile cacheLoaded:Z

.field private static volatile lastBulkSyncMs:J

.field private static volatile lastViewedChatId:J


# direct methods
.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lher/mod/HerBadgesV3;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/HerBadgesV3;->CLOUD_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/HerBadgesV3;->LAST_PEER_FETCH_MS:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/HerBadgesV3;->ICON_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/HerBadgesV3;->SCALLOP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lher/mod/HerBadgesV3;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lher/mod/HerBadgesV3;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x0

    sput-boolean v0, Lher/mod/HerBadgesV3;->cacheLoaded:Z

    const-wide/16 v0, 0x0

    sput-wide v0, Lher/mod/HerBadgesV3;->lastBulkSyncMs:J

    sput-wide v0, Lher/mod/HerBadgesV3;->lastViewedChatId:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addSplitPresets(Ljava/util/List;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const-string v0, "[,\\s]+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public static appendBadgesToSpannable(Landroid/content/Context;Landroid/text/SpannableStringBuilder;JZII)V
    .locals 3

    if-eqz p0, :cond_5

    if-eqz p1, :cond_5

    invoke-static {p0}, Lher/mod/HerBadgesV3;->isShowBadgesEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-static {p0, p2, p3, p4, p6}, Lher/mod/HerBadgesV3;->getOrderedBadgeIds(Landroid/content/Context;JZI)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_1

    return-void

    :cond_1
    if-gtz p5, :cond_2

    const/high16 p3, 0x41700000    # 15.0f

    invoke-static {p0, p3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p5

    :cond_2
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    const/4 p4, 0x3

    invoke-static {p3, p4}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 p4, 0x0

    :goto_0
    if-ge p4, p3, :cond_4

    invoke-interface {p2, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Ljava/lang/String;

    invoke-static {p0, p6, p5}, Lher/mod/HerBadgesV3;->getBadgeDrawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object p6

    if-nez p6, :cond_3

    goto :goto_1

    :cond_3
    const-string v0, " \u200b"

    invoke-virtual {p1, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    new-instance v1, Lher/mod/HerBadgesV3$CenteredBadgeSpan;

    invoke-direct {v1, p6}, Lher/mod/HerBadgesV3$CenteredBadgeSpan;-><init>(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p6

    const/16 v2, 0x21

    invoke-virtual {p1, v1, v0, p6, v2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :goto_1
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_4
    return-void

    :cond_5
    :goto_2
    return-void
.end method

.method public static checkActivityIntent(Landroid/app/Activity;)V
    .locals 7

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    instance-of v0, p0, Lher/mod/RedeemActivity;

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    const/4 v1, 0x0

    const-string v2, "her_redeem_handled"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3

    return-void

    :cond_3
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_4

    return-void

    :cond_4
    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_5

    const-string v3, ""

    goto :goto_0

    :cond_5
    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    :goto_0
    const-string v4, "theme"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_9

    const-string v3, "d"

    invoke-virtual {v1, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_6

    goto :goto_2

    :cond_6
    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lher/mod/HerBadgesV3;->extractCodeFromInput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_7

    return-void

    :cond_7
    invoke-virtual {v0, v2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    nop

    const-wide/16 v5, 0x0

    :try_start_0
    const-string v0, "peer"

    invoke-virtual {v1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v5, v0

    goto :goto_1

    :catchall_0
    move-exception v0

    :cond_8
    :goto_1
    nop

    invoke-static {p0, v3, v5, v6, v4}, Lher/mod/HerBadgesUI;->showRedeemModal(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/Runnable;)V

    return-void

    :cond_9
    :goto_2
    invoke-virtual {v0, v2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v4}, Lher/mod/HerThemeShare;->showImportThemeSheet(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :cond_a
    :goto_3
    return-void
.end method

.method public static createBadgeDrawable(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-static {v0, p0, p1}, Lher/mod/HerBadgesV3;->getBadgeDrawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static ensureLoaded(Landroid/content/Context;)V
    .locals 8

    sget-boolean v0, Lher/mod/HerBadgesV3;->cacheLoaded:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    const-class v0, Lher/mod/HerBadgesV3;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lher/mod/HerBadgesV3;->cacheLoaded:Z

    if-eqz v1, :cond_2

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-void

    :cond_2
    :try_start_1
    const-string v1, "cloud_badges_v3_json"

    const-string v2, ""

    invoke-static {p0, v1, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lher/mod/HerBadgesV3;->parseAndApplyBulkJson(Ljava/lang/String;Z)Z

    :cond_3
    const-string v1, "her_last_chat_id"

    const-wide/16 v2, 0x0

    invoke-static {p0, v1, v2, v3}, Lher/mod/ModPrefs;->getLong(Landroid/content/Context;Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long p0, v4, v2

    if-eqz p0, :cond_4

    sget-wide v6, Lher/mod/HerBadgesV3;->lastViewedChatId:J

    cmp-long p0, v6, v2

    if-nez p0, :cond_4

    sput-wide v4, Lher/mod/HerBadgesV3;->lastViewedChatId:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_4
    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    const/4 p0, 0x1

    :try_start_2
    sput-boolean p0, Lher/mod/HerBadgesV3;->cacheLoaded:Z

    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public static extractCodeFromInput(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const-string v0, "code="

    const-string v1, "hermax-code="

    const-string v2, "redeem="

    const-string v3, ""

    if-nez p0, :cond_0

    return-object v3

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    :try_start_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    const/16 v5, 0x26

    const/4 v6, 0x0

    if-eqz v4, :cond_3

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_2

    invoke-virtual {v0, v6, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_2
    invoke-static {v0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :cond_3
    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_4

    invoke-virtual {v0, v6, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_4
    invoke-static {v0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_5
    goto/16 :goto_0

    :cond_6
    const-string v1, "hermax://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "http://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "https://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_7
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v4, "code"

    invoke-virtual {v1, v4}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_8

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_8

    move-object p0, v4

    goto/16 :goto_0

    :cond_8
    invoke-virtual {v1}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_a

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-virtual {v4, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x5

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_9

    invoke-virtual {v0, v6, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_9
    invoke-static {v0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_a
    if-eqz v4, :cond_d

    invoke-virtual {v4, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {v4, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x7

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_b

    invoke-virtual {v0, v6, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_b
    invoke-static {v0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_c
    goto :goto_0

    :cond_d
    const-string v0, "redeem"

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {v1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {v1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object p0, v0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    nop

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    const-string v0, "[^A-Z0-9_-]"

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static extractPresetList(Lorg/json/JSONObject;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "badges"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lorg/json/JSONArray;

    const-string v3, "preset"

    const/4 v4, 0x0

    if-eqz v2, :cond_4

    check-cast v1, Lorg/json/JSONArray;

    move v2, v4

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v2, v5, :cond_4

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, Lorg/json/JSONObject;

    if-eqz v6, :cond_1

    check-cast v5, Lorg/json/JSONObject;

    const-string v6, "id"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_2

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    :goto_1
    nop

    :cond_3
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    const-string v1, "p"

    const-string v2, "presets"

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    move v2, v4

    :goto_3
    const/4 v3, 0x3

    if-ge v2, v3, :cond_a

    aget-object v3, v1, v2

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v5, v3, Lorg/json/JSONArray;

    if-eqz v5, :cond_5

    check-cast v3, Lorg/json/JSONArray;

    invoke-static {v3}, Lher/mod/HerBadgesV3;->parseJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_5

    :cond_5
    instance-of v5, v3, Lorg/json/JSONObject;

    if-eqz v5, :cond_8

    check-cast v3, Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v3, v6, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {v3, v6, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    if-eqz v7, :cond_7

    :cond_6
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    goto :goto_4

    :cond_8
    instance-of v5, v3, Ljava/lang/String;

    if-eqz v5, :cond_9

    check-cast v3, Ljava/lang/String;

    invoke-static {v0, v3}, Lher/mod/HerBadgesV3;->addSplitPresets(Ljava/util/List;Ljava/lang/String;)V

    goto :goto_5

    :cond_9
    nop

    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_a
    return-object v0
.end method

.method public static fetchPeerBlocking(Landroid/content/Context;J)V
    .locals 6

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    invoke-static {p0}, Lher/mod/HerBadgesV3;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-object v2, Lher/mod/HerBadgesV3;->LAST_PEER_FETCH_MS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/32 v4, 0xafc8

    cmp-long v2, v2, v4

    if-gez v2, :cond_2

    return-void

    :cond_2
    sget-object v2, Lher/mod/HerBadgesV3;->LAST_PEER_FETCH_MS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://api.herstore.fun/api/hermax-badges?peer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app/hermax/cloudBadges/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".json"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lher/mod/HerBadgesV3;->httpCallBadgesWithFallback(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    const-string v1, "null"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    sget-object v0, Lher/mod/HerBadgesV3;->CLOUD_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_5

    const/4 v2, 0x1

    goto :goto_0

    :cond_4
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lher/mod/HerBadgesV3;->extractPresetList(Lorg/json/JSONObject;)Ljava/util/List;

    move-result-object v0

    const-string v3, "m"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {p1, p2, v0, v1}, Lher/mod/HerBadgesV3;->updatePeerEntry(JLjava/util/List;I)Z

    move-result v2

    :cond_5
    :goto_0
    if-eqz v2, :cond_7

    invoke-static {p0}, Lher/mod/HerBadgesV3;->persistCloudMap(Landroid/content/Context;)V

    invoke-static {}, Lher/mod/HerBadgesV3;->refreshCaches()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_6
    :goto_1
    return-void

    :catchall_0
    move-exception p0

    :cond_7
    :goto_2
    nop

    return-void
.end method

.method public static getBadgeDrawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    .locals 20

    invoke-static/range {p1 .. p1}, Lher/mod/HerBadgesCatalog;->get(Ljava/lang/String;)Lher/mod/HerBadgesCatalog$BadgeDef;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    if-gtz p2, :cond_1

    const/high16 v1, 0x41800000    # 16.0f

    move-object/from16 v2, p0

    invoke-static {v2, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    goto :goto_0

    :cond_1
    move-object/from16 v2, p0

    move/from16 v1, p2

    :goto_0
    iget-object v3, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lher/mod/HerBadgesV3;->ICON_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/drawable/Drawable;

    if-eqz v4, :cond_2

    return-object v4

    :cond_2
    sget-object v4, Lher/mod/HerBadgesV3;->ICON_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v4

    const/16 v5, 0xf0

    if-le v4, v5, :cond_3

    sget-object v4, Lher/mod/HerBadgesV3;->ICON_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    :cond_3
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-static {v1}, Lher/mod/HerBadgesV3;->getScallopPath(I)Landroid/graphics/Path;

    move-result-object v6

    new-instance v7, Landroid/graphics/Paint;

    const/4 v8, 0x1

    invoke-direct {v7, v8}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v9, Landroid/graphics/LinearGradient;

    int-to-float v15, v1

    iget v14, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->bg:I

    iget v13, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->bgEnd:I

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v10, v9

    move/from16 v16, v13

    move v13, v15

    move/from16 v18, v14

    move v14, v15

    move/from16 v19, v15

    move/from16 v15, v18

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v5}, Landroid/graphics/Canvas;->save()I

    move-result v7

    invoke-virtual {v5, v6}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v8}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v10, Landroid/graphics/RadialGradient;

    const v11, 0x3e8f5c29    # 0.28f

    move/from16 v15, v19

    mul-float v14, v15, v11

    const v11, 0x3e3851ec    # 0.18f

    mul-float v13, v15, v11

    const v11, 0x3f1eb852    # 0.62f

    mul-float v12, v15, v11

    const v16, 0xffffff

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v18, 0x36ffffff

    move-object v11, v10

    move/from16 p1, v12

    move v12, v14

    move/from16 p2, v13

    move v8, v14

    move/from16 v14, p1

    move v2, v15

    move/from16 v15, v18

    invoke-direct/range {v11 .. v17}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move/from16 v10, p1

    move/from16 v15, p2

    invoke-virtual {v5, v8, v15, v10, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v5, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    const/16 v7, 0x14

    if-lt v1, v7, :cond_5

    new-instance v7, Landroid/graphics/Paint;

    const/4 v8, 0x1

    invoke-direct {v7, v8}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v8, 0x3d1374bc    # 0.036f

    mul-float v15, v2, v8

    const v8, 0x3f8ccccd    # 1.1f

    invoke-static {v8, v15}, Ljava/lang/Math;->max(FF)F

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v8, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->tier:I

    const/4 v9, 0x3

    if-lt v8, v9, :cond_4

    const v8, 0x58ffffff

    goto :goto_1

    :cond_4
    const v8, 0x34ffffff

    :goto_1
    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_5
    iget-object v6, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->fgSpec:Ljava/lang/String;

    iget v7, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->trans512:F

    iget v8, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->scale512:F

    invoke-static {v6, v2, v2, v7, v8}, Lher/mod/HerSvgPath;->buildPath(Ljava/lang/String;FFFF)Landroid/graphics/Path;

    move-result-object v6

    const/16 v7, 0x18

    if-lt v1, v7, :cond_6

    new-instance v7, Landroid/graphics/Paint;

    const/4 v8, 0x1

    invoke-direct {v7, v8}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v8, 0x28000000

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v5}, Landroid/graphics/Canvas;->save()I

    const v8, 0x3ccccccd    # 0.025f

    mul-float v15, v2, v8

    const v2, 0x3f4ccccd    # 0.8f

    invoke-static {v2, v15}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/4 v8, 0x0

    invoke-virtual {v5, v8, v2}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v5}, Landroid/graphics/Canvas;->restore()V

    :cond_6
    new-instance v2, Landroid/graphics/Paint;

    const/4 v7, 0x1

    invoke-direct {v2, v7}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget v0, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->fg:I

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v5, v6, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v0, v2, v4}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1, v1}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(IIII)V

    sget-object v1, Lher/mod/HerBadgesV3;->ICON_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v3, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static getLastViewedChatId(Landroid/content/Context;)J
    .locals 2

    invoke-static {p0}, Lher/mod/HerBadgesV3;->ensureLoaded(Landroid/content/Context;)V

    sget-wide v0, Lher/mod/HerBadgesV3;->lastViewedChatId:J

    return-wide v0
.end method

.method public static getLoadedCloudPeerCount(Landroid/content/Context;)I
    .locals 0

    invoke-static {p0}, Lher/mod/HerBadgesV3;->ensureLoaded(Landroid/content/Context;)V

    sget-object p0, Lher/mod/HerBadgesV3;->CLOUD_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result p0

    return p0
.end method

.method public static getOrderedBadgeIds(Landroid/content/Context;JZI)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "JZI)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {p0}, Lher/mod/HerBadgesV3;->ensureLoaded(Landroid/content/Context;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Lher/mod/HerBadgesV3;->syncAllAsync(Landroid/content/Context;ZLjava/lang/Runnable;)V

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    const-wide/32 v2, 0x7c638e2

    cmp-long v2, p1, v2

    const-string v3, "friend"

    const-string v4, "verified"

    const-string v5, "hermax"

    if-nez v2, :cond_1

    const-string v2, "owner"

    invoke-virtual {v0, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    const-string v2, "dev"

    invoke-virtual {v0, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_1
    const-wide/16 v6, 0x0

    cmp-long v2, p1, v6

    if-eqz v2, :cond_2

    sget-object v6, Lher/mod/HerBadgesV3;->CLOUD_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    if-eqz v6, :cond_2

    invoke-virtual {v0, v6}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    :cond_2
    if-nez p4, :cond_3

    if-eqz v2, :cond_3

    invoke-static {p0, p1, p2, p3}, Lher/mod/ModBadges;->getBadgesForUser(Landroid/content/Context;JZ)I

    move-result p4

    :cond_3
    and-int/lit8 p1, p4, 0x2

    if-eqz p1, :cond_4

    invoke-virtual {v0, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_4
    and-int/lit8 p1, p4, 0x4

    if-eqz p1, :cond_5

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_5
    const/4 p1, 0x1

    and-int/lit8 p2, p4, 0x1

    if-eqz p2, :cond_6

    invoke-virtual {v0, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_6
    if-eqz p3, :cond_7

    const-string p2, "badge_show_hermax"

    invoke-static {p0, p2, p1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-virtual {v0, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_7
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_8
    new-instance p1, Ljava/util/ArrayList;

    invoke-static {v0}, Lher/mod/HerBadgesV3;->sortByPriority(Ljava/util/Set;)Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz p3, :cond_9

    const-string p2, "her_primary_badge"

    const-string p3, ""

    invoke-static {p0, p2, p3}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lher/mod/HerBadgesCatalog;->normalizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_9

    invoke-interface {p1, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9

    invoke-interface {p1, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    invoke-interface {p1, v1, p0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_9
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static getScallopPath(I)Landroid/graphics/Path;
    .locals 4

    sget-object v0, Lher/mod/HerBadgesV3;->SCALLOP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Path;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    int-to-float v0, p0

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const-string v3, "M256.0,12.0 C290.1,12.0 306.7,35.0 331.3,42.1 C357.4,50.0 381.2,38.9 404.9,58.7 C427.9,78.5 419.2,104.7 435.8,127.7 C451.7,149.8 477.8,157.8 487.3,186.3 C496.0,214.0 477.0,232.2 477.0,256.0 C477.0,279.8 496.0,298.0 487.3,325.7 C477.8,354.2 451.7,362.2 435.8,384.3 C419.2,407.3 427.9,433.5 404.9,453.3 C381.2,473.1 357.4,462.0 331.3,469.9 C306.7,477.0 290.1,500.0 256.0,500.0 C221.9,500.0 205.3,477.0 180.7,469.9 C154.6,462.0 130.8,473.1 107.1,453.3 C84.1,433.5 92.8,407.3 76.2,384.3 C60.3,362.2 34.2,354.2 24.7,325.7 C16.0,298.0 35.0,279.8 35.0,256.0 C35.0,232.2 16.0,214.0 24.7,186.3 C34.2,157.8 60.3,149.8 76.2,127.7 C92.8,104.7 84.1,78.5 107.1,58.7 C130.8,38.9 154.6,50.0 180.7,42.1 C205.3,35.0 221.9,12.0 256.0,12.0 Z"

    invoke-static {v3, v0, v0, v1, v2}, Lher/mod/HerSvgPath;->buildPath(Ljava/lang/String;FFFF)Landroid/graphics/Path;

    move-result-object v0

    sget-object v1, Lher/mod/HerBadgesV3;->SCALLOP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v1, p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static hasAnyBadges(Landroid/content/Context;JZ)Z
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lher/mod/HerBadgesV3;->hasAnyBadges(Landroid/content/Context;JZI)Z

    move-result p0

    return p0
.end method

.method public static hasAnyBadges(Landroid/content/Context;JZI)Z
    .locals 4

    const-wide/32 v0, 0x7c638e2

    cmp-long v0, p1, v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    and-int/lit8 p4, p4, 0x7

    if-eqz p4, :cond_1

    return v1

    :cond_1
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const/4 p4, 0x0

    if-nez p0, :cond_2

    return p4

    :cond_2
    invoke-static {p0}, Lher/mod/HerBadgesV3;->ensureLoaded(Landroid/content/Context;)V

    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-eqz v0, :cond_3

    sget-object v0, Lher/mod/HerBadgesV3;->CLOUD_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    return v1

    :cond_3
    if-eqz p3, :cond_4

    const-string p1, "badge_show_hermax"

    invoke-static {p0, p1, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_4

    return v1

    :cond_4
    return p4
.end method

.method public static httpCall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    nop

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    :try_start_1
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 p0, 0x1770

    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 p0, 0x1d4c

    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v1, "Accept"

    const-string v2, "application/json"

    invoke-virtual {p1, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "User-Agent"

    const-string v2, "HerMax/2.7.1 (Android)"

    invoke-virtual {p1, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_1

    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-string p0, "Content-Type"

    const-string v1, "application/json; charset=UTF-8"

    invoke-virtual {p1, p0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    invoke-virtual {p2, p0}, Ljava/io/OutputStream;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p2, :cond_1

    :try_start_3
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    goto :goto_1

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

    :cond_1
    :goto_1
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0

    const/16 p2, 0xc8

    if-lt p0, p2, :cond_2

    const/16 p2, 0x190

    if-ge p0, p2, :cond_2

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :goto_2
    if-nez p0, :cond_4

    if-eqz p1, :cond_3

    :try_start_6
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p0

    :cond_3
    :goto_3
    return-object v0

    :cond_4
    :try_start_7
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    new-array v1, v1, [B

    :goto_4
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_5

    const/4 v3, 0x0

    invoke-virtual {p2, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_4

    :cond_5
    new-instance p0, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, p2, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-eqz p1, :cond_6

    :try_start_8
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception p1

    :cond_6
    :goto_5
    return-object p0

    :catchall_4
    move-exception p0

    goto :goto_6

    :catchall_5
    move-exception p0

    move-object p1, v0

    :goto_6
    nop

    if-eqz p1, :cond_7

    :try_start_9
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception p0

    :cond_7
    :goto_7
    return-object v0
.end method

.method private static httpCallBadgesWithFallback(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "GET"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lher/mod/HerBadgesV3;->httpCall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v2, "null"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "{"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "\"ok\":false"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    return-object p0

    :cond_1
    invoke-static {v0, p1, v1}, Lher/mod/HerBadgesV3;->httpCall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static httpCallJsonWithFallback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-static {p0, p1, p3}, Lher/mod/HerBadgesV3;->httpCall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "{"

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p1

    :cond_0
    invoke-static {p0, p2, p3}, Lher/mod/HerBadgesV3;->httpCall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    return-object p0

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_0

    :cond_2
    move-object p1, p0

    :goto_0
    return-object p1
.end method

.method private static humanizeError(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "CODE_NOT_FOUND"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, "NOT_FOUND"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    const-string v0, "CODE_EXHAUSTED"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "USED_UP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_3

    :cond_1
    const-string v0, "CHATS_NOT_ALLOWED"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "ONLY_USER"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    const-string v0, "INVALID_CODE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "\u041d\u0435\u043a\u043e\u0440\u0440\u0435\u043a\u0442\u043d\u044b\u0439 \u0444\u043e\u0440\u043c\u0430\u0442 \u043a\u043e\u0434\u0430"

    return-object p0

    :cond_3
    const-string v0, "INVALID_PEER"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "\u041d\u0435\u043a\u043e\u0440\u0440\u0435\u043a\u0442\u043d\u044b\u0439 MAX ID \u043f\u043e\u043b\u0443\u0447\u0430\u0442\u0435\u043b\u044f"

    return-object p0

    :cond_4
    const-string v0, "CODE_DISABLED"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "\u041a\u043e\u0434 \u043e\u0442\u043a\u043b\u044e\u0447\u0451\u043d \u0441\u043e\u0437\u0434\u0430\u0442\u0435\u043b\u0435\u043c"

    return-object p0

    :cond_5
    const-string v0, "CODE_EXPIRED"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p0, "\u0421\u0440\u043e\u043a \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u044f \u043a\u043e\u0434\u0430 \u0438\u0441\u0442\u0451\u043a"

    return-object p0

    :cond_6
    const-string v0, "RATE_LIMITED"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "RATE_LIMIT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_1

    :cond_7
    const-string v0, "CONFIG_MISSING"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string p0, "\u0421\u0435\u0440\u0432\u0435\u0440\u043d\u0430\u044f \u0431\u0430\u0437\u0430 RTDB \u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e \u043d\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043d\u0430"

    return-object p0

    :cond_8
    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_0

    :cond_9
    const-string p0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043a\u043e\u0434"

    :goto_0
    return-object p0

    :cond_a
    :goto_1
    const-string p0, "\u0421\u043b\u0438\u0448\u043a\u043e\u043c \u043c\u043d\u043e\u0433\u043e \u043f\u043e\u043f\u044b\u0442\u043e\u043a. \u041f\u043e\u0434\u043e\u0436\u0434\u0438\u0442\u0435 \u043c\u0438\u043d\u0443\u0442\u0443"

    return-object p0

    :cond_b
    :goto_2
    const-string p0, "\u042d\u0442\u043e\u0442 \u043a\u043e\u0434 \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u043b\u0438\u0447\u043d\u044b\u0445 \u043f\u0440\u043e\u0444\u0438\u043b\u0435\u0439 (\u043d\u0435 \u0434\u043b\u044f \u0433\u0440\u0443\u043f\u043f/\u043a\u0430\u043d\u0430\u043b\u043e\u0432)"

    return-object p0

    :cond_c
    :goto_3
    const-string p0, "\u041b\u0438\u043c\u0438\u0442 \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u0439 \u044d\u0442\u043e\u0433\u043e \u043a\u043e\u0434\u0430 \u0438\u0441\u0447\u0435\u0440\u043f\u0430\u043d"

    return-object p0

    :cond_d
    :goto_4
    const-string p0, "\u041a\u043e\u0434 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d \u0438\u043b\u0438 \u043e\u0442\u043e\u0437\u0432\u0430\u043d"

    return-object p0
.end method

.method public static inspectCodeAsync(Ljava/lang/String;Ljava/lang/Runnable;Lher/mod/HerBadgesV3$InspectCallback;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    invoke-static {p0}, Lher/mod/HerBadgesV3;->normalizeCodePreserveLegacy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lher/mod/HerBadgesV3;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lher/mod/HerBadgesV3$2;

    invoke-direct {v0, p0, p2}, Lher/mod/HerBadgesV3$2;-><init>(Ljava/lang/String;Lher/mod/HerBadgesV3$InspectCallback;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static inspectCodeBlocking(Ljava/lang/String;)Lher/mod/HerBadgesV3$CodeInfo;
    .locals 11

    const-string v0, "allow_chats"

    const-string v1, "code"

    const-string v2, "NETWORK_ERROR"

    const-string v3, ""

    new-instance v4, Lher/mod/HerBadgesV3$CodeInfo;

    invoke-direct {v4}, Lher/mod/HerBadgesV3$CodeInfo;-><init>()V

    invoke-static {p0}, Lher/mod/HerBadgesV3;->normalizeCodePreserveLegacy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->code:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    const-string p0, "EMPTY_CODE"

    iput-object p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->error:Ljava/lang/String;

    const-string p0, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043a\u043e\u0434 \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u0438"

    iput-object p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->message:Ljava/lang/String;

    return-object v4

    :cond_0
    const/4 v5, 0x0

    :try_start_0
    const-string v6, "UTF-8"

    invoke-static {p0, v6}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "?code="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "GET"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "https://api.herstore.fun/api/redeem"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "https://herstore.pages.dev/api/redeem"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x0

    invoke-static {v7, v8, v6, v9}, Lher/mod/HerBadgesV3;->httpCallJsonWithFallback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_9

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1

    goto/16 :goto_5

    :cond_1
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v6, "ok"

    invoke-virtual {v7, v6, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    iput-boolean v6, v4, Lher/mod/HerBadgesV3$CodeInfo;->ok:Z

    invoke-virtual {v7, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "error"

    invoke-virtual {v7, v8, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "message"

    invoke-virtual {v7, v9, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-boolean v10, v4, Lher/mod/HerBadgesV3$CodeInfo;->ok:Z

    if-eqz v10, :cond_5

    invoke-virtual {v7, v1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->code:Ljava/lang/String;

    invoke-static {v7}, Lher/mod/HerBadgesV3;->parsePresetsField(Lorg/json/JSONObject;)Ljava/util/List;

    move-result-object p0

    iput-object p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->presets:Ljava/util/List;

    iget-object p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->presets:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "supporter"

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    iput-object p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->presets:Ljava/util/List;

    :cond_2
    const-string p0, "title_ru"

    invoke-virtual {v7, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->titleRu:Ljava/lang/String;

    const-string p0, "about_ru"

    invoke-virtual {v7, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->aboutRu:Ljava/lang/String;

    invoke-virtual {v7, v0, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_4

    invoke-virtual {v7, v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    move p0, v5

    goto :goto_1

    :cond_4
    :goto_0
    const/4 p0, 0x1

    :goto_1
    iput-boolean p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->allowChats:Z

    const-string p0, "used"

    invoke-virtual {v7, p0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->used:I

    const-string p0, "max"

    invoke-virtual {v7, p0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->max:I

    const-string p0, "remaining"

    iget v0, v4, Lher/mod/HerBadgesV3$CodeInfo;->max:I

    iget v1, v4, Lher/mod/HerBadgesV3$CodeInfo;->used:I

    sub-int/2addr v0, v1

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v7, p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->remaining:I

    goto :goto_4

    :cond_5
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_2

    :cond_6
    move-object v6, v8

    :goto_2
    iput-object v6, v4, Lher/mod/HerBadgesV3$CodeInfo;->error:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_7

    move-object v8, v9

    goto :goto_3

    :cond_7
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_8

    iget-object p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->error:Ljava/lang/String;

    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto :goto_3

    :cond_8
    iget-object p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->error:Ljava/lang/String;

    invoke-static {p0}, Lher/mod/HerBadgesV3;->humanizeError(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_3
    iput-object v8, v4, Lher/mod/HerBadgesV3$CodeInfo;->message:Ljava/lang/String;

    :goto_4
    goto :goto_6

    :cond_9
    :goto_5
    iput-object v2, v4, Lher/mod/HerBadgesV3$CodeInfo;->error:Ljava/lang/String;

    const-string p0, "\u041d\u0435\u0442 \u043e\u0442\u0432\u0435\u0442\u0430 \u043e\u0442 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 HerStore"

    iput-object p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->message:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v4

    :catchall_0
    move-exception p0

    iput-boolean v5, v4, Lher/mod/HerBadgesV3$CodeInfo;->ok:Z

    iput-object v2, v4, Lher/mod/HerBadgesV3$CodeInfo;->error:Ljava/lang/String;

    const-string p0, "\u041e\u0448\u0438\u0431\u043a\u0430 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0438 \u043a\u043e\u0434\u0430"

    iput-object p0, v4, Lher/mod/HerBadgesV3$CodeInfo;->message:Ljava/lang/String;

    :goto_6
    return-object v4
.end method

.method public static invalidateDrawableCache()V
    .locals 1

    sget-object v0, Lher/mod/HerBadgesV3;->ICON_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    sget-object v0, Lher/mod/HerBadgesV3;->SCALLOP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    return-void
.end method

.method public static isShowBadgesEnabled(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "badge_show_v3"

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static normalizeCodePreserveLegacy(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HMX1-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-static {p0}, Lher/mod/HerBadgesV3;->extractCodeFromInput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static normalizeList(Ljava/util/List;I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lher/mod/HerBadgesCatalog;->normalizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_0
    goto :goto_0

    :cond_1
    and-int/lit8 p0, p1, 0x2

    if-eqz p0, :cond_2

    const-string p0, "verified"

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_2
    and-int/lit8 p0, p1, 0x4

    if-eqz p0, :cond_3

    const-string p0, "friend"

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_3
    and-int/lit8 p0, p1, 0x1

    if-eqz p0, :cond_4

    const-string p0, "hermax"

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_4
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_5
    invoke-static {v0}, Lher/mod/HerBadgesV3;->sortByPriority(Ljava/util/Set;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static parseAndApplyBulkJson(Ljava/lang/String;Z)Z
    .locals 10

    nop

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance p0, Ljava/util/LinkedHashSet;

    invoke-direct {p0}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move v3, v0

    :goto_0
    :try_start_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    nop

    const-wide/16 v8, 0x0

    cmp-long v8, v6, v8

    if-nez v8, :cond_0

    goto :goto_0

    :cond_0
    :try_start_3
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {p0, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    nop

    instance-of v8, v4, Lorg/json/JSONObject;

    if-eqz v8, :cond_1

    check-cast v4, Lorg/json/JSONObject;

    invoke-static {v4}, Lher/mod/HerBadgesV3;->extractPresetList(Lorg/json/JSONObject;)Ljava/util/List;

    move-result-object v8

    const-string v9, "m"

    invoke-virtual {v4, v9, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    goto :goto_1

    :cond_1
    instance-of v8, v4, Lorg/json/JSONArray;

    if-eqz v8, :cond_2

    check-cast v4, Lorg/json/JSONArray;

    invoke-static {v4}, Lher/mod/HerBadgesV3;->parseJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v8

    move v4, v0

    goto :goto_1

    :cond_2
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v8

    move v4, v0

    :goto_1
    invoke-static {v6, v7, v8, v4}, Lher/mod/HerBadgesV3;->updatePeerEntry(JLjava/util/List;I)Z

    move-result v4

    if-eqz v4, :cond_3

    move v3, v5

    :cond_3
    goto :goto_0

    :catchall_0
    move-exception v4

    goto :goto_0

    :cond_4
    if-eqz p1, :cond_7

    sget-object p1, Lher/mod/HerBadgesV3;->CLOUD_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->iterator()Ljava/util/Iterator;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move v0, v3

    :goto_2
    :try_start_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-interface {p0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->remove()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    move v0, v5

    :cond_5
    goto :goto_2

    :cond_6
    move v3, v0

    :cond_7
    goto :goto_4

    :catchall_1
    move-exception p0

    move v0, v3

    goto :goto_3

    :catchall_2
    move-exception p0

    :goto_3
    move v3, v0

    :goto_4
    return v3
.end method

.method private static parseJsonArray(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_4

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lorg/json/JSONObject;

    if-eqz v3, :cond_2

    check-cast v2, Lorg/json/JSONObject;

    const-string v3, "id"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "preset"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method private static parsePresetsField(Lorg/json/JSONObject;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "presets"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lorg/json/JSONArray;

    if-eqz v2, :cond_1

    check-cast v1, Lorg/json/JSONArray;

    invoke-static {v1}, Lher/mod/HerBadgesV3;->parseJsonArray(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    :cond_1
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_2

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lher/mod/HerBadgesV3;->addSplitPresets(Ljava/util/List;Ljava/lang/String;)V

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "preset"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lher/mod/HerBadgesV3;->addSplitPresets(Ljava/util/List;Ljava/lang/String;)V

    :cond_3
    return-object v0
.end method

.method private static persistCloudMap(Landroid/content/Context;)V
    .locals 6

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sget-object v1, Lher/mod/HerBadgesV3;->CLOUD_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    :cond_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "p"

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_1
    const-string v1, "cloud_badges_v3_json"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    :goto_2
    nop

    return-void
.end method

.method public static redeemCodeAsync(Landroid/content/Context;Ljava/lang/String;JLher/mod/HerBadgesV3$RedeemCallback;)V
    .locals 6

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lher/mod/HerBadgesV3;->redeemCodeAsync(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;Lher/mod/HerBadgesV3$RedeemCallback;)V

    return-void
.end method

.method public static redeemCodeAsync(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;Lher/mod/HerBadgesV3$RedeemCallback;)V
    .locals 7

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    invoke-static {p1}, Lher/mod/HerBadgesV3;->normalizeCodePreserveLegacy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object p0, Lher/mod/HerBadgesV3;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance p1, Lher/mod/HerBadgesV3$3;

    move-object v0, p1

    move-wide v3, p2

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lher/mod/HerBadgesV3$3;-><init>(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;Lher/mod/HerBadgesV3$RedeemCallback;)V

    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static redeemCodeBlocking(Landroid/content/Context;Ljava/lang/String;J)Lher/mod/HerBadgesV3$RedeemResult;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lher/mod/HerBadgesV3;->redeemCodeBlocking(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;)Lher/mod/HerBadgesV3$RedeemResult;

    move-result-object p0

    return-object p0
.end method

.method public static redeemCodeBlocking(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;)Lher/mod/HerBadgesV3$RedeemResult;
    .locals 10

    const-string v0, "NETWORK_ERROR"

    const-string v1, "code"

    const-string v2, ""

    new-instance v3, Lher/mod/HerBadgesV3$RedeemResult;

    invoke-direct {v3}, Lher/mod/HerBadgesV3$RedeemResult;-><init>()V

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p1}, Lher/mod/HerBadgesV3;->normalizeCodePreserveLegacy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Lher/mod/HerBadgesV3$RedeemResult;->code:Ljava/lang/String;

    iput-wide p2, v3, Lher/mod/HerBadgesV3$RedeemResult;->peerId:J

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    const-string p0, "EMPTY_CODE"

    iput-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->error:Ljava/lang/String;

    const-string p0, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043a\u043e\u0434 \u0437\u043d\u0430\u0447\u043a\u0430"

    iput-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->message:Ljava/lang/String;

    return-object v3

    :cond_0
    if-nez p0, :cond_1

    const-string p0, "NO_CONTEXT"

    iput-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->error:Ljava/lang/String;

    const-string p0, "\u041d\u0435\u0442 \u043a\u043e\u043d\u0442\u0435\u043a\u0441\u0442\u0430 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f"

    iput-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->message:Ljava/lang/String;

    return-object v3

    :cond_1
    const-string v4, "HMX1-"

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_4

    invoke-static {p0, p1}, Lher/mod/ModBadges;->redeemToken(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_2

    iput-boolean v5, v3, Lher/mod/HerBadgesV3$RedeemResult;->ok:Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    invoke-static {p1, p0}, Lher/mod/HerBadgesV3;->normalizeList(Ljava/util/List;I)Ljava/util/List;

    move-result-object p0

    iput-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->presets:Ljava/util/List;

    const-string p0, "\u041a\u043e\u0434 \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u043d"

    iput-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->titleRu:Ljava/lang/String;

    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    if-ne p0, p1, :cond_3

    const-string p0, "WRONG_UID"

    iput-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->error:Ljava/lang/String;

    const-string p0, "\u041a\u043e\u0434 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0434\u0440\u0443\u0433\u043e\u043c\u0443 MAX ID"

    iput-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->message:Ljava/lang/String;

    goto :goto_0

    :cond_3
    const-string p0, "BAD_SIG"

    iput-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->error:Ljava/lang/String;

    const-string p0, "\u041d\u0435\u0432\u0435\u0440\u043d\u0430\u044f \u043f\u043e\u0434\u043f\u0438\u0441\u044c \u043a\u043e\u0434\u0430"

    iput-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->message:Ljava/lang/String;

    :goto_0
    return-object v3

    :cond_4
    const-wide/16 v6, 0x0

    cmp-long v4, p2, v6

    if-nez v4, :cond_6

    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide p2

    cmp-long v4, p2, v6

    if-nez v4, :cond_5

    const-string p0, "NO_PEER_ID"

    iput-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->error:Ljava/lang/String;

    const-string p0, "\u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043b\u044e\u0431\u043e\u0439 \u0447\u0430\u0442 \u0438\u043b\u0438 \u0441\u0432\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c, \u0447\u0442\u043e\u0431\u044b \u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0438\u0442\u044c MAX ID"

    iput-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->message:Ljava/lang/String;

    return-object v3

    :cond_5
    nop

    iput-wide p2, v3, Lher/mod/HerBadgesV3$RedeemResult;->peerId:J

    :cond_6
    const/4 v4, 0x0

    :try_start_0
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v8, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v9, "peerId"

    invoke-virtual {v8, v9, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    nop

    if-eqz p4, :cond_7

    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_9

    :cond_7
    cmp-long p4, p2, v6

    if-gez p4, :cond_8

    const-string p4, "chat"

    goto :goto_1

    :cond_8
    const-string p4, "user"

    :cond_9
    :goto_1
    const-string v6, "kind"

    invoke-virtual {v8, v6, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p4, "POST"

    const-string v6, "https://api.herstore.fun/api/redeem"

    const-string v7, "https://herstore.pages.dev/api/redeem"

    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {p4, v6, v7, v8}, Lher/mod/HerBadgesV3;->httpCallJsonWithFallback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    if-eqz p4, :cond_11

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_a

    goto/16 :goto_5

    :cond_a
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p4, "ok"

    invoke-virtual {v6, p4, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p4

    iput-boolean p4, v3, Lher/mod/HerBadgesV3$RedeemResult;->ok:Z

    const-string p4, "already"

    invoke-virtual {v6, p4, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p4

    iput-boolean p4, v3, Lher/mod/HerBadgesV3$RedeemResult;->already:Z

    invoke-virtual {v6, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    const-string v7, "error"

    invoke-virtual {v6, v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "message"

    invoke-virtual {v6, v8, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget-boolean v9, v3, Lher/mod/HerBadgesV3$RedeemResult;->ok:Z

    if-eqz v9, :cond_d

    invoke-virtual {v6, v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Lher/mod/HerBadgesV3$RedeemResult;->code:Ljava/lang/String;

    const-string p1, "title_ru"

    invoke-virtual {v6, p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Lher/mod/HerBadgesV3$RedeemResult;->titleRu:Ljava/lang/String;

    invoke-static {v6}, Lher/mod/HerBadgesV3;->parsePresetsField(Lorg/json/JSONObject;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_b

    const-string p1, "supporter"

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    :cond_b
    new-instance p4, Ljava/util/LinkedHashSet;

    invoke-direct {p4}, Ljava/util/LinkedHashSet;-><init>()V

    sget-object v1, Lher/mod/HerBadgesV3;->CLOUD_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_c

    invoke-virtual {p4, v1}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    :cond_c
    invoke-virtual {p4, p1}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    invoke-static {p4}, Lher/mod/HerBadgesV3;->sortByPriority(Ljava/util/Set;)Ljava/util/List;

    move-result-object p4

    invoke-static {p1, v4}, Lher/mod/HerBadgesV3;->normalizeList(Ljava/util/List;I)Ljava/util/List;

    move-result-object p1

    iput-object p1, v3, Lher/mod/HerBadgesV3$RedeemResult;->presets:Ljava/util/List;

    invoke-static {p2, p3, p4, v4}, Lher/mod/HerBadgesV3;->updatePeerEntry(JLjava/util/List;I)Z

    invoke-static {p0}, Lher/mod/HerBadgesV3;->persistCloudMap(Landroid/content/Context;)V

    invoke-static {}, Lher/mod/HerBadgesV3;->refreshCaches()V

    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    sget-object p1, Lher/mod/HerBadgesV3;->LAST_PEER_FETCH_MS:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-static {p0, v5, p1}, Lher/mod/HerBadgesV3;->syncAllAsync(Landroid/content/Context;ZLjava/lang/Runnable;)V

    goto :goto_4

    :cond_d
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_e

    goto :goto_2

    :cond_e
    move-object p4, v7

    :goto_2
    iput-object p4, v3, Lher/mod/HerBadgesV3$RedeemResult;->error:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_f

    move-object v7, v8

    goto :goto_3

    :cond_f
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_10

    iget-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->error:Ljava/lang/String;

    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_10

    goto :goto_3

    :cond_10
    iget-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->error:Ljava/lang/String;

    invoke-static {p0}, Lher/mod/HerBadgesV3;->humanizeError(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_3
    iput-object v7, v3, Lher/mod/HerBadgesV3$RedeemResult;->message:Ljava/lang/String;

    :goto_4
    goto :goto_6

    :cond_11
    :goto_5
    iput-object v0, v3, Lher/mod/HerBadgesV3$RedeemResult;->error:Ljava/lang/String;

    const-string p0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u0432\u044f\u0437\u0430\u0442\u044c\u0441\u044f \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u0438"

    iput-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->message:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    move-exception p0

    iput-boolean v4, v3, Lher/mod/HerBadgesV3$RedeemResult;->ok:Z

    iput-object v0, v3, Lher/mod/HerBadgesV3$RedeemResult;->error:Ljava/lang/String;

    const-string p0, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0441\u0435\u0442\u0438 \u043f\u0440\u0438 \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u0438 \u043a\u043e\u0434\u0430"

    iput-object p0, v3, Lher/mod/HerBadgesV3$RedeemResult;->message:Ljava/lang/String;

    :goto_6
    return-object v3
.end method

.method private static refreshCaches()V
    .locals 0

    invoke-static {}, Lher/mod/ModBadges;->invalidateCache()V

    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    invoke-static {}, Lher/mod/ModPrefs;->bumpConfigVersion()V

    return-void
.end method

.method public static setLastViewedChatId(Landroid/content/Context;J)V
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sput-wide p1, Lher/mod/HerBadgesV3;->lastViewedChatId:J

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_1

    :try_start_0
    const-string v0, "her_last_chat_id"

    invoke-static {p0, v0, p1, p2}, Lher/mod/ModPrefs;->putLong(Landroid/content/Context;Ljava/lang/String;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    :cond_1
    return-void
.end method

.method public static setShowBadgesEnabled(Landroid/content/Context;Z)V
    .locals 1

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, "badge_show_v3"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    invoke-static {}, Lher/mod/HerBadgesV3;->refreshCaches()V

    return-void
.end method

.method private static sortByPriority(Ljava/util/Set;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    sget-object v1, Lher/mod/HerBadgesCatalog;->PRIORITY_ORDER:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    invoke-interface {p0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    goto :goto_1

    :cond_3
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static syncAllAsync(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/HerBadgesV3;->syncAllAsync(Landroid/content/Context;ZLjava/lang/Runnable;)V

    return-void
.end method

.method public static syncAllAsync(Landroid/content/Context;ZLjava/lang/Runnable;)V
    .locals 6

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_1

    if-eqz p2, :cond_0

    sget-object p0, Lher/mod/HerBadgesV3;->MAIN:Landroid/os/Handler;

    invoke-virtual {p0, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void

    :cond_1
    invoke-static {p0}, Lher/mod/HerBadgesV3;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    if-nez p1, :cond_3

    sget-wide v2, Lher/mod/HerBadgesV3;->lastBulkSyncMs:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-gez v2, :cond_3

    if-eqz p2, :cond_2

    sget-object p0, Lher/mod/HerBadgesV3;->MAIN:Landroid/os/Handler;

    invoke-virtual {p0, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-void

    :cond_3
    sput-wide v0, Lher/mod/HerBadgesV3;->lastBulkSyncMs:J

    sget-object v0, Lher/mod/HerBadgesV3;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lher/mod/HerBadgesV3$1;

    invoke-direct {v1, p0, p1, p2}, Lher/mod/HerBadgesV3$1;-><init>(Landroid/content/Context;ZLjava/lang/Runnable;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static syncAllBlocking(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lher/mod/HerBadgesV3;->syncAllBlocking(Landroid/content/Context;Z)V

    return-void
.end method

.method public static syncAllBlocking(Landroid/content/Context;Z)V
    .locals 6

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lher/mod/HerBadgesV3;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    if-nez p1, :cond_1

    sget-wide v2, Lher/mod/HerBadgesV3;->lastBulkSyncMs:J

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-lez p1, :cond_1

    sget-wide v2, Lher/mod/HerBadgesV3;->lastBulkSyncMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3a98

    cmp-long p1, v2, v4

    if-gez p1, :cond_1

    sget-object p1, Lher/mod/HerBadgesV3;->CLOUD_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    sput-wide v0, Lher/mod/HerBadgesV3;->lastBulkSyncMs:J

    :try_start_0
    const-string p1, "https://api.herstore.fun/api/hermax-badges"

    const-string v0, "https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app/hermax/cloudBadges.json"

    invoke-static {p1, v0}, Lher/mod/HerBadgesV3;->httpCallBadgesWithFallback(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "null"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lher/mod/HerBadgesV3;->parseAndApplyBulkJson(Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p0}, Lher/mod/HerBadgesV3;->persistCloudMap(Landroid/content/Context;)V

    if-eqz p1, :cond_2

    invoke-static {}, Lher/mod/HerBadgesV3;->refreshCaches()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_2
    :goto_0
    nop

    return-void
.end method

.method private static updatePeerEntry(JLjava/util/List;I)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)Z"
        }
    .end annotation

    invoke-static {p2, p3}, Lher/mod/HerBadgesV3;->normalizeList(Ljava/util/List;I)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    sget-object p2, Lher/mod/HerBadgesV3;->CLOUD_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1

    :cond_1
    sget-object v0, Lher/mod/HerBadgesV3;->CLOUD_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_2

    invoke-interface {v0, p2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v2

    :cond_2
    sget-object v0, Lher/mod/HerBadgesV3;->CLOUD_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v3, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_4

    sget-object p2, Lher/mod/ModBadges;->OFFICIAL_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :cond_3
    and-int/lit8 p2, p3, 0x7

    or-int/2addr p2, v2

    sget-object p3, Lher/mod/ModBadges;->OFFICIAL_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p3, p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    return v1
.end method
