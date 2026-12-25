.class public final Lher/mod/HerAddonsStore;
.super Ljava/lang/Object;
.source "HerAddonsStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerAddonsStore$AddonEntry;
    }
.end annotation


# static fields
.field public static final ADDONS_URL:Ljava/lang/String; = "https://herstore.fun/addons.json"

.field private static final MAIN:Landroid/os/Handler;

.field private static final POOL:Ljava/util/concurrent/ExecutorService;

.field private static volatile cachedRemote:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lher/mod/HerAddonsStore$AddonEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lher/mod/HerAddonsStore;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputcachedRemote(Ljava/util/List;)V
    .locals 0

    sput-object p0, Lher/mod/HerAddonsStore;->cachedRemote:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic -$$Nest$smdownloadBytes(Ljava/lang/String;)[B
    .locals 0

    invoke-static {p0}, Lher/mod/HerAddonsStore;->downloadBytes(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smfetchRemoteAddons()Ljava/util/List;
    .locals 1

    invoke-static {}, Lher/mod/HerAddonsStore;->fetchRemoteAddons()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sminstallAddon(Landroid/app/Activity;Lher/mod/HerAddonsStore$AddonEntry;Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lher/mod/HerAddonsStore;->installAddon(Landroid/app/Activity;Lher/mod/HerAddonsStore$AddonEntry;Landroid/widget/TextView;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrenderAddonItems(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lher/mod/HerAddonsStore;->renderAddonItems(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/Runnable;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lher/mod/HerAddonsStore;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lher/mod/HerAddonsStore;->POOL:Ljava/util/concurrent/ExecutorService;

    const/4 v0, 0x0

    sput-object v0, Lher/mod/HerAddonsStore;->cachedRemote:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static downloadBytes(Ljava/lang/String;)[B
    .locals 6

    nop

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    const/16 v1, 0x1f40

    :try_start_1
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x3a98

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-lt v1, v2, :cond_5

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0x12c

    if-lt v1, v2, :cond_0

    goto :goto_4

    :cond_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    :try_start_2
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const/16 v3, 0x4000

    :try_start_3
    new-array v3, v3, [B

    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_1

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz v1, :cond_2

    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    :cond_2
    if-eqz p0, :cond_3

    :try_start_6
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :cond_3
    :goto_1
    return-object v3

    :catchall_1
    move-exception v3

    :try_start_7
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v2

    :try_start_8
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception v2

    if-eqz v1, :cond_4

    :try_start_9
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception v1

    :try_start_a
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_3
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    :cond_5
    :goto_4
    if-eqz p0, :cond_6

    :try_start_b
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception p0

    :cond_6
    :goto_5
    return-object v0

    :catchall_6
    move-exception v1

    goto :goto_6

    :catchall_7
    move-exception p0

    move-object p0, v0

    :goto_6
    nop

    if-eqz p0, :cond_7

    :try_start_c
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    goto :goto_7

    :catchall_8
    move-exception p0

    :cond_7
    :goto_7
    return-object v0
.end method

.method private static fetchRemoteAddons()Ljava/util/List;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lher/mod/HerAddonsStore$AddonEntry;",
            ">;"
        }
    .end annotation

    nop

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    const-string v2, "https://herstore.fun/addons.json"

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    const/16 v2, 0x1388

    :try_start_1
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x1964

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    const/16 v3, 0xc8

    if-eq v2, v3, :cond_1

    if-eqz v1, :cond_0

    :try_start_2
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    :try_start_3
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_8

    :try_start_4
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    const/16 v4, 0x1000

    :try_start_5
    new-array v4, v4, [B

    :goto_1
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, 0x0

    if-lez v5, :cond_2

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    :cond_2
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :try_start_6
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    if-eqz v2, :cond_3

    :try_start_7
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_3
    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "addons"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_4

    goto :goto_6

    :cond_4
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    nop

    :goto_2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v6, v4, :cond_6

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    if-nez v4, :cond_5

    goto :goto_4

    :cond_5
    nop

    :try_start_8
    const-string v5, "color"

    const-string v7, "#D0BCFF"

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v5

    const v5, -0x2f4301

    :goto_3
    move v13, v5

    :try_start_9
    new-instance v5, Lher/mod/HerAddonsStore$AddonEntry;

    const-string v7, "id"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v7, "kind"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v7, "title"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v7, "subtitle"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v7, "tag"

    const-string v12, "\u0414\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u0435"

    invoke-virtual {v4, v7, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v7, "payload"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object v7, v5

    invoke-direct/range {v7 .. v14}, Lher/mod/HerAddonsStore$AddonEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_6
    nop

    if-eqz v1, :cond_7

    :try_start_a
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v0

    :cond_7
    :goto_5
    return-object v3

    :cond_8
    :goto_6
    if-eqz v1, :cond_9

    :try_start_b
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception v1

    :cond_9
    :goto_7
    return-object v0

    :catchall_4
    move-exception v4

    :try_start_c
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    goto :goto_8

    :catchall_5
    move-exception v3

    :try_start_d
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8
    throw v4
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    :catchall_6
    move-exception v3

    if-eqz v2, :cond_a

    :try_start_e
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    goto :goto_9

    :catchall_7
    move-exception v2

    :try_start_f
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    :goto_9
    throw v3
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    :catchall_8
    move-exception v2

    goto :goto_a

    :catchall_9
    move-exception v1

    move-object v1, v0

    :goto_a
    nop

    if-eqz v1, :cond_b

    :try_start_10
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_a

    goto :goto_b

    :catchall_a
    move-exception v1

    :cond_b
    :goto_b
    return-object v0
.end method

.method public static getCuratedCatalog()Ljava/util/List;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lher/mod/HerAddonsStore$AddonEntry;",
            ">;"
        }
    .end annotation

    sget-object v0, Lher/mod/HerAddonsStore;->cachedRemote:Ljava/util/List;

    if-eqz v0, :cond_0

    sget-object v0, Lher/mod/HerAddonsStore;->cachedRemote:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lher/mod/HerAddonsStore;->cachedRemote:Ljava/util/List;

    return-object v0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v9, Lher/mod/HerAddonsStore$AddonEntry;

    const v7, -0x2f4301

    const-string v8, "{\"tm\":\"violet\",\"dk\":true,\"am\":true,\"hx\":\"#B69DF8\",\"bs\":2,\"fs\":3,\"br\":22,\"by\":3,\"bt\":false,\"li\":true}"

    const-string v2, "theme_obsidian_iris"

    const-string v3, "theme"

    const-string v4, "Obsidian Iris \u00b7 Liquid Glass"

    const-string v5, "\u0413\u043b\u0443\u0431\u043e\u043a\u0438\u0439 AMOLED \u0441 \u0438\u0440\u0438\u0441\u043e\u0432\u044b\u043c \u0430\u043a\u0446\u0435\u043d\u0442\u043e\u043c, \u0441\u0442\u0435\u043a\u043b\u044f\u043d\u043d\u044b\u043c\u0438 \u043f\u0443\u0437\u044b\u0440\u044f\u043c\u0438 \u0438 \u043f\u0430\u0440\u044f\u0449\u0438\u043c \u0434\u043e\u043a\u043e\u043c"

    const-string v6, "\u0422\u0435\u043c\u0430"

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Lher/mod/HerAddonsStore$AddonEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lher/mod/HerAddonsStore$AddonEntry;

    const v16, -0x733401

    const-string v17, "{\"tm\":\"ocean\",\"dk\":true,\"am\":false,\"hx\":\"#6BB8FF\",\"bs\":2,\"fs\":5,\"br\":20,\"by\":2,\"bt\":false,\"li\":true}"

    const-string v11, "theme_nordic_glacier"

    const-string v12, "theme"

    const-string v13, "Nordic Glacier \u00b7 Aurora"

    const-string v14, "\u0425\u043e\u043b\u043e\u0434\u043d\u044b\u0439 \u043e\u043a\u0435\u0430\u043d\u0438\u0447\u0435\u0441\u043a\u0438\u0439 \u0442\u043e\u043d, \u043f\u0435\u0440\u0435\u043b\u0438\u0432\u0430\u044e\u0449\u0438\u0435\u0441\u044f Aurora-\u043f\u0443\u0437\u044b\u0440\u0438 \u0431\u0435\u0437 \u0445\u0432\u043e\u0441\u0442\u0438\u043a\u043e\u0432"

    const-string v15, "\u0422\u0435\u043c\u0430"

    move-object v10, v1

    invoke-direct/range {v10 .. v17}, Lher/mod/HerAddonsStore$AddonEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lher/mod/HerAddonsStore$AddonEntry;

    const v8, -0xd194b2

    const-string v9, "{\"tm\":\"emerald\",\"dk\":false,\"am\":false,\"hx\":\"#2E6B4E\",\"bs\":2,\"fs\":2,\"br\":21,\"by\":1,\"bt\":true,\"li\":true}"

    const-string v3, "theme_matcha_paper"

    const-string v4, "theme"

    const-string v5, "Matcha Paper \u00b7 \u0421\u0432\u0435\u0442\u043b\u0430\u044f"

    const-string v6, "\u041c\u044f\u0433\u043a\u0430\u044f \u0431\u0443\u043c\u0430\u0436\u043d\u0430\u044f \u0441\u0432\u0435\u0442\u043b\u0430\u044f \u043f\u0430\u043b\u0438\u0442\u0440\u0430 Sage \u0441 \u0442\u043e\u043d\u0430\u043b\u044c\u043d\u044b\u043c\u0438 \u0441\u043a\u0440\u0443\u0433\u043b\u0451\u043d\u043d\u044b\u043c\u0438 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f\u043c\u0438"

    const-string v7, "\u0422\u0435\u043c\u0430"

    move-object v2, v1

    invoke-direct/range {v2 .. v9}, Lher/mod/HerAddonsStore$AddonEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lher/mod/HerAddonsStore$AddonEntry;

    const/16 v16, -0x4e38

    const-string v17, "{\"tm\":\"blossom\",\"dk\":true,\"am\":false,\"hx\":\"#FF8EB2\",\"bs\":2,\"fs\":4,\"br\":23,\"by\":2,\"bt\":true,\"li\":true}"

    const-string v11, "theme_rose_quartz"

    const-string v12, "theme"

    const-string v13, "Rose Quartz \u00b7 Expressive"

    const-string v14, "\u0422\u0451\u043f\u043b\u044b\u0439 \u043a\u0432\u0430\u0440\u0446\u0435\u0432\u044b\u0439 \u0433\u0440\u0430\u0434\u0438\u0435\u043d\u0442 \u0434\u043b\u044f \u0447\u0430\u0442\u043e\u0432, \u0432\u043e\u043b\u043d\u0438\u0441\u0442\u0430\u044f \u0440\u0430\u043c\u043a\u0430 \u043f\u0440\u043e\u0444\u0438\u043b\u044f \u0438 \u043c\u044f\u0433\u043a\u043e\u0435 \u0441\u0442\u0435\u043a\u043b\u043e"

    const-string v15, "\u0422\u0435\u043c\u0430"

    move-object v10, v1

    invoke-direct/range {v10 .. v17}, Lher/mod/HerAddonsStore$AddonEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lher/mod/HerAddonsStore$AddonEntry;

    const v8, -0x634601

    const-string v9, "https://raw.githubusercontent.com/google/fonts/main/ofl/manrope/Manrope%5Bwght%5D.ttf"

    const-string v3, "font_manrope"

    const-string v4, "font"

    const-string v5, "Manrope Medium"

    const-string v6, "\u0421\u043e\u0432\u0440\u0435\u043c\u0435\u043d\u043d\u044b\u0439 \u0433\u0435\u043e\u043c\u0435\u0442\u0440\u0438\u0447\u0435\u0441\u043a\u0438\u0439 \u0433\u0440\u043e\u0442\u0435\u0441\u043a \u0441 \u0432\u044b\u0441\u043e\u043a\u043e\u0439 \u0447\u0438\u0442\u0430\u0435\u043c\u043e\u0441\u0442\u044c\u044e \u0432 \u043f\u0435\u0440\u0435\u043f\u0438\u0441\u043a\u0435"

    const-string v7, "\u0428\u0440\u0438\u0444\u0442 .TTF"

    move-object v2, v1

    invoke-direct/range {v2 .. v9}, Lher/mod/HerAddonsStore$AddonEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lher/mod/HerAddonsStore$AddonEntry;

    const v16, -0x47178e

    const-string v17, "https://raw.githubusercontent.com/google/fonts/main/ofl/jetbrainsmono/JetBrainsMono%5Bwght%5D.ttf"

    const-string v11, "font_jetbrains_mono"

    const-string v12, "font"

    const-string v13, "JetBrains Mono"

    const-string v14, "\u0424\u0438\u0440\u043c\u0435\u043d\u043d\u044b\u0439 \u0438\u043d\u0436\u0435\u043d\u0435\u0440\u043d\u044b\u0439 \u043c\u043e\u043d\u043e\u0448\u0438\u0440\u0438\u043d\u043d\u044b\u0439 \u0448\u0440\u0438\u0444\u0442 \u0441 \u0447\u0451\u0442\u043a\u0438\u043c\u0438 \u0446\u0438\u0444\u0440\u0430\u043c\u0438 \u0438 \u043a\u0438\u0440\u0438\u043b\u043b\u0438\u0446\u0435\u0439"

    const-string v15, "\u0428\u0440\u0438\u0444\u0442 .TTF"

    move-object v10, v1

    invoke-direct/range {v10 .. v17}, Lher/mod/HerAddonsStore$AddonEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lher/mod/HerAddonsStore$AddonEntry;

    const/16 v8, -0x2a80

    const-string v9, "https://raw.githubusercontent.com/google/fonts/main/ofl/rubik/Rubik%5Bwght%5D.ttf"

    const-string v3, "font_rubik"

    const-string v4, "font"

    const-string v5, "Rubik Rounded"

    const-string v6, "\u0414\u0440\u0443\u0436\u0435\u043b\u044e\u0431\u043d\u044b\u0439 \u0448\u0440\u0438\u0444\u0442 \u0441\u043e \u0441\u043b\u0435\u0433\u043a\u0430 \u0441\u043a\u0440\u0443\u0433\u043b\u0451\u043d\u043d\u044b\u043c\u0438 \u0443\u0433\u043b\u0430\u043c\u0438 \u0448\u0442\u0440\u0438\u0445\u043e\u0432 \u043f\u043e\u0434 M3 Expressive"

    const-string v7, "\u0428\u0440\u0438\u0444\u0442 .TTF"

    move-object v2, v1

    invoke-direct/range {v2 .. v9}, Lher/mod/HerAddonsStore$AddonEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lher/mod/HerAddonsStore$AddonEntry;

    const v16, -0x1a4701

    const-string v17, "https://raw.githubusercontent.com/google/fonts/main/ofl/comfortaa/Comfortaa%5Bwght%5D.ttf"

    const-string v11, "font_comfortaa"

    const-string v12, "font"

    const-string v13, "Comfortaa Geometric"

    const-string v14, "\u041c\u044f\u0433\u043a\u0438\u0439 \u043e\u043a\u0440\u0443\u0433\u043b\u044b\u0439 \u0430\u043a\u0446\u0435\u043d\u0442\u043d\u044b\u0439 \u0448\u0440\u0438\u0444\u0442 \u0434\u043b\u044f \u043d\u0435\u0441\u0442\u0430\u043d\u0434\u0430\u0440\u0442\u043d\u043e\u0433\u043e \u0432\u0438\u0434\u0430 \u0447\u0430\u0442\u043e\u0432 \u0438 \u0437\u0430\u0433\u043e\u043b\u043e\u0432\u043a\u043e\u0432"

    const-string v15, "\u0428\u0440\u0438\u0444\u0442 .TTF"

    move-object v10, v1

    invoke-direct/range {v10 .. v17}, Lher/mod/HerAddonsStore$AddonEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lher/mod/HerAddonsStore$AddonEntry;

    const v8, -0x2f4301

    const-string v9, "3:24:3"

    const-string v3, "pack_scallop_halo"

    const-string v4, "frame"

    const-string v5, "Scallop Halo \u00b7 12 \u043b\u0435\u043f\u0435\u0441\u0442\u043a\u043e\u0432"

    const-string v6, "\u0424\u0438\u0433\u0443\u0440\u043d\u044b\u0439 \u043a\u043e\u043d\u0442\u0443\u0440 \u0430\u0432\u0430\u0442\u0430\u0440\u0430 \u0432 \u0441\u0442\u0438\u043b\u0435 Android 16 + \u0441\u043a\u0440\u0443\u0433\u043b\u0435\u043d\u0438\u0435 \u043f\u0443\u0437\u044b\u0440\u0435\u0439 24dp"

    const-string v7, "\u0420\u0430\u043c\u043a\u0430 + \u0427\u0430\u0442"

    move-object v2, v1

    invoke-direct/range {v2 .. v9}, Lher/mod/HerAddonsStore$AddonEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private static installAddon(Landroid/app/Activity;Lher/mod/HerAddonsStore$AddonEntry;Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 3

    const-string v0, "theme"

    iget-object v1, p1, Lher/mod/HerAddonsStore$AddonEntry;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    :try_start_0
    new-instance p2, Lorg/json/JSONObject;

    iget-object v0, p1, Lher/mod/HerAddonsStore$AddonEntry;->payload:Ljava/lang/String;

    invoke-direct {p2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p2}, Lher/mod/HerThemeShare;->applyDecodedStyle(Landroid/content/Context;Lorg/json/JSONObject;)V

    iget-object p1, p1, Lher/mod/HerAddonsStore$AddonEntry;->title:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u041f\u0440\u0438\u043c\u0435\u043d\u0435\u043d\u043e: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    if-eqz p3, :cond_0

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    return-void

    :cond_1
    const-string v0, "frame"

    iget-object v2, p1, Lher/mod/HerAddonsStore$AddonEntry;->kind:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :try_start_1
    iget-object p1, p1, Lher/mod/HerAddonsStore$AddonEntry;->payload:Ljava/lang/String;

    const-string p2, ":"

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const-string p2, "frames_enabled"

    const/4 v0, 0x1

    invoke-static {p0, p2, v0}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    const-string p2, "frame_style"

    aget-object v2, p1, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {p0, p2, v2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const-string p2, "bubble_radius_dp"

    aget-object v0, p1, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {p0, p2, v0}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const-string p2, "bubble_style"

    const/4 v0, 0x2

    aget-object p1, p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p0, p2, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {}, Lher/mod/ModFrames;->invalidateCache()V

    invoke-static {}, Lher/mod/ModPrefs;->bumpConfigVersion()V

    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    const-string p1, "\u041d\u0430\u0431\u043e\u0440 \u043f\u0440\u0438\u043c\u0435\u043d\u0451\u043d!"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    if-eqz p3, :cond_2

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :cond_2
    :goto_1
    nop

    return-void

    :cond_3
    const-string v0, "font"

    iget-object v2, p1, Lher/mod/HerAddonsStore$AddonEntry;->kind:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    sget-object v0, Lher/mod/HerAddonsStore;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lher/mod/HerAddonsStore$4;

    invoke-direct {v1, p1, p0, p2, p3}, Lher/mod/HerAddonsStore$4;-><init>(Lher/mod/HerAddonsStore$AddonEntry;Landroid/app/Activity;Landroid/widget/TextView;Ljava/lang/Runnable;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_4
    return-void
.end method

.method public static populateStoreSection(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 10

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/4 v2, 0x2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v8

    iget v2, v0, Lher/mod/HerTheme;->surfaceCard:I

    iget v3, v0, Lher/mod/HerTheme;->primaryContainer:I

    const v4, 0x3f051eb8    # 0.52f

    invoke-static {v2, v3, v4}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v5

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41900000    # 18.0f

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/high16 v7, 0x41800000    # 16.0f

    mul-float/2addr v7, v1

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v2, v6, v9, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v4, v0, Lher/mod/HerTheme;->surfaceCard:I

    iget v6, v0, Lher/mod/HerTheme;->primaryAccent:I

    iget v7, v0, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v9, 0x41c00000    # 24.0f

    mul-float/2addr v9, v1

    invoke-static/range {v4 .. v9}, Lher/mod/HerShapes;->storefrontHeroDrawable(IIIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u041a\u0430\u0442\u0430\u043b\u043e\u0433 \u0434\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u0439 HerStore"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v5, v0, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x418c0000    # 17.5f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v5, "sans-serif-medium"

    invoke-static {v5, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u0413\u043e\u0442\u043e\u0432\u044b\u0435 \u0441\u0431\u043e\u0440\u043a\u0438 \u0441\u0442\u0438\u043b\u0435\u0439, \u043a\u0438\u0440\u0438\u043b\u043b\u0438\u0447\u0435\u0441\u043a\u0438\u0435 .TTF \u0448\u0440\u0438\u0444\u0442\u044b \u0438 \u043d\u0430\u0431\u043e\u0440\u044b \u043e\u0444\u043e\u0440\u043c\u043b\u0435\u043d\u0438\u044f \u0441 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u043e\u0439 \u0432 \u043e\u0434\u0438\u043d \u0442\u0430\u043f \u043f\u0440\u044f\u043c\u043e \u0432\u043d\u0443\u0442\u0440\u0438 \u043a\u043b\u0438\u0435\u043d\u0442\u0430."

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v5, v0, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v5, 0x40800000    # 4.0f

    mul-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/high16 v6, 0x41400000    # 12.0f

    mul-float/2addr v6, v1

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v4, v7, v5, v7, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v5, Lher/mod/HerAddonsStore$1;

    invoke-direct {v5, p0}, Lher/mod/HerAddonsStore$1;-><init>(Landroid/app/Activity;)V

    const-string v6, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f \u0441\u0432\u043e\u0438\u043c \u0441\u0442\u0438\u043b\u0435\u043c"

    invoke-static {p0, v0, v6, v3, v5}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v0, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41600000    # 14.0f

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {}, Lher/mod/HerAddonsStore;->getCuratedCatalog()Ljava/util/List;

    move-result-object p1

    invoke-static {p0, v0, p1, p2}, Lher/mod/HerAddonsStore;->renderAddonItems(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/Runnable;)V

    sget-object p1, Lher/mod/HerAddonsStore;->cachedRemote:Ljava/util/List;

    if-nez p1, :cond_1

    sget-object p1, Lher/mod/HerAddonsStore;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lher/mod/HerAddonsStore$2;

    invoke-direct {v1, p0, v0, p2}, Lher/mod/HerAddonsStore$2;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    invoke-interface {p1, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method private static renderAddonItems(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/Runnable;)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Lher/mod/HerAddonsStore$AddonEntry;",
            ">;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v4, 0x2

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v14

    const/4 v15, 0x0

    move v13, v15

    :goto_0
    if-ge v13, v14, :cond_4

    move-object/from16 v12, p2

    invoke-interface {v12, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v11, v5

    check-cast v11, Lher/mod/HerAddonsStore$AddonEntry;

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v9, 0x41700000    # 15.0f

    mul-float v5, v2, v9

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/high16 v6, 0x41500000    # 13.0f

    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/high16 v8, 0x41600000    # 14.0f

    mul-float/2addr v8, v2

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v10, v5, v7, v8, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v8, 0x1

    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setClickable(Z)V

    iget v6, v1, Lher/mod/HerTheme;->surfaceCard:I

    iget v7, v1, Lher/mod/HerTheme;->primaryContainer:I

    iget v5, v1, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v16, 0x41c00000    # 24.0f

    mul-float v16, v16, v2

    const/high16 v17, 0x40c00000    # 6.0f

    mul-float v17, v17, v2

    move/from16 v18, v5

    move-object v5, v10

    move v4, v8

    move/from16 v8, v18

    move v9, v3

    move-object v4, v10

    move v10, v13

    move-object v15, v11

    move v11, v14

    move/from16 v12, v16

    move/from16 v16, v13

    move/from16 v13, v17

    invoke-static/range {v5 .. v13}, Lher/mod/HerShapes;->applyExpressiveIslandRow(Landroid/view/View;IIIIIIFF)Landroid/graphics/drawable/Drawable;

    iget-object v5, v15, Lher/mod/HerAddonsStore$AddonEntry;->kind:Ljava/lang/String;

    const-string v6, "font"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/16 v5, 0xc

    goto :goto_1

    :cond_0
    const-string v5, "frame"

    iget-object v7, v15, Lher/mod/HerAddonsStore$AddonEntry;->kind:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v5, 0x22

    goto :goto_1

    :cond_1
    const/16 v5, 0xb

    :goto_1
    new-instance v7, Landroid/widget/FrameLayout;

    invoke-direct {v7, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget v8, v1, Lher/mod/HerTheme;->surfaceElevated:I

    iget v9, v15, Lher/mod/HerAddonsStore$AddonEntry;->accentColor:I

    iget-boolean v10, v1, Lher/mod/HerTheme;->isDark:Z

    if-eqz v10, :cond_2

    const/high16 v10, 0x3e800000    # 0.25f

    goto :goto_2

    :cond_2
    const v10, 0x3e3851ec    # 0.18f

    :goto_2
    invoke-static {v8, v9, v10}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v8

    new-instance v9, Lher/mod/HerShapes$SoftEmblemDrawable;

    const/4 v10, 0x0

    invoke-direct {v9, v8, v10, v10}, Lher/mod/HerShapes$SoftEmblemDrawable;-><init>(IIZ)V

    invoke-virtual {v7, v9}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v9, Lher/mod/HerShapes$GlyphDrawable;

    iget v10, v15, Lher/mod/HerAddonsStore$AddonEntry;->accentColor:I

    invoke-direct {v9, v5, v10}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v9, 0x41a00000    # 20.0f

    mul-float/2addr v9, v2

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    const/16 v11, 0x11

    invoke-direct {v5, v10, v9, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v7, v8, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42280000    # 42.0f

    mul-float/2addr v8, v2

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-direct {v5, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, -0x2

    const/4 v10, 0x0

    invoke-direct {v7, v10, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v8, 0x41400000    # 12.0f

    mul-float v10, v2, v8

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v11

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v11, 0x41200000    # 10.0f

    mul-float/2addr v11, v2

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v12, v15, Lher/mod/HerAddonsStore$AddonEntry;->title:Ljava/lang/String;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v12, v1, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v12, 0x41700000    # 15.0f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const-string v13, "sans-serif-medium"

    invoke-static {v13, v12}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v11, v15, Lher/mod/HerAddonsStore$AddonEntry;->subtitle:Ljava/lang/String;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v11, v1, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const v11, 0x41433333    # 12.2f

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v11, 0x2

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v12, 0x40000000    # 2.0f

    mul-float/2addr v12, v2

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    const/4 v11, 0x0

    invoke-virtual {v9, v11, v12, v11, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v7, v15, Lher/mod/HerAddonsStore$AddonEntry;->kind:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    goto :goto_3

    :cond_3
    const-string v6, "\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c"

    :goto_3
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextSize(F)V

    iget v6, v1, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v6, 0x1

    invoke-static {v13, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/high16 v7, 0x40e00000    # 7.0f

    mul-float/2addr v7, v2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v5, v6, v8, v9, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v6, v1, Lher/mod/HerTheme;->primaryAccent:I

    const v7, 0x4479c000    # 999.0f

    mul-float/2addr v7, v2

    const/4 v8, 0x0

    invoke-static {v6, v8, v8, v7}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Lher/mod/HerAddonsStore$3;

    move-object/from16 v7, p3

    invoke-direct {v6, v0, v15, v5, v7}, Lher/mod/HerAddonsStore$3;-><init>(Landroid/app/Activity;Lher/mod/HerAddonsStore$AddonEntry;Landroid/widget/TextView;Ljava/lang/Runnable;)V

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v9, -0x2

    invoke-direct {v5, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x40200000    # 2.5f

    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    move-object/from16 v6, p1

    invoke-virtual {v6, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v13, v16, 0x1

    move v15, v8

    const/4 v4, 0x2

    goto/16 :goto_0

    :cond_4
    return-void
.end method
