.class public final Lher/mod/ModUpdater;
.super Ljava/lang/Object;
.source "ModUpdater.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/ModUpdater$UpdateInfo;
    }
.end annotation


# static fields
.field public static final BASE_APP_VERSION:Ljava/lang/String; = "26.34.1"

.field public static final CATALOG_FALLBACK_URL:Ljava/lang/String; = "https://herstore.pages.dev/catalog.json"

.field public static final CATALOG_URL:Ljava/lang/String; = "https://herstore.fun/catalog.json"

.field private static final CHECK_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public static final DEFAULT_APK_URL:Ljava/lang/String; = "https://api.herstore.fun/dl/HerMax.apk"

.field public static final GITHUB_API_URL:Ljava/lang/String; = "https://api.github.com/repos/10dlz/HerMax/releases/latest"

.field private static final MAIN:Landroid/os/Handler;

.field public static final MANIFEST_URL:Ljava/lang/String; = "https://herstore.fun/hermax/version.json"

.field public static final MOD_VERSION_CODE:I = 0x10f

.field public static final MOD_VERSION_NAME:Ljava/lang/String; = "2.7.1"

.field private static final POOL:Ljava/util/concurrent/ExecutorService;

.field public static final SITE_URL:Ljava/lang/String; = "https://herstore.fun/#app=hermax"

.field public static final TELEGRAM_URL:Ljava/lang/String; = "https://t.me/HerMaxs"

.field private static volatile dialogShowing:Z

.field private static volatile pendingInstallInfo:Lher/mod/ModUpdater$UpdateInfo;


# direct methods
.method static bridge synthetic -$$Nest$sfgetCHECK_IN_FLIGHT()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    sget-object v0, Lher/mod/ModUpdater;->CHECK_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lher/mod/ModUpdater;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputdialogShowing(Z)V
    .locals 0

    sput-boolean p0, Lher/mod/ModUpdater;->dialogShowing:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smcompareSemver(Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    invoke-static {p0, p1}, Lher/mod/ModUpdater;->compareSemver(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smdownloadAndInstall(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/view/View;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Dialog;Landroid/widget/TextView;)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lher/mod/ModUpdater;->downloadAndInstall(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/view/View;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Dialog;Landroid/widget/TextView;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smfetchBestUpdateInfo()Lher/mod/ModUpdater$UpdateInfo;
    .locals 1

    invoke-static {}, Lher/mod/ModUpdater;->fetchBestUpdateInfo()Lher/mod/ModUpdater$UpdateInfo;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smlaunchApkInstaller(Landroid/app/Activity;Ljava/io/File;)Z
    .locals 0

    invoke-static {p0, p1}, Lher/mod/ModUpdater;->launchApkInstaller(Landroid/app/Activity;Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smsha256File(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lher/mod/ModUpdater;->sha256File(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smshowUpdateModal(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lher/mod/ModUpdater;->showUpdateModal(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smupdatesDir(Landroid/content/Context;)Ljava/io/File;
    .locals 0

    invoke-static {p0}, Lher/mod/ModUpdater;->updatesDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lher/mod/ModUpdater;->MAIN:Landroid/os/Handler;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lher/mod/ModUpdater;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lher/mod/ModUpdater;->CHECK_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;

    sput-boolean v1, Lher/mod/ModUpdater;->dialogShowing:Z

    const/4 v0, 0x0

    sput-object v0, Lher/mod/ModUpdater;->pendingInstallInfo:Lher/mod/ModUpdater$UpdateInfo;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyBestVariant(Lorg/json/JSONObject;Lher/mod/ModUpdater$UpdateInfo;)V
    .locals 8

    if-eqz p0, :cond_b

    if-nez p1, :cond_0

    goto/16 :goto_5

    :cond_0
    const-string v0, "mirrorUrl"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    iput-object v2, p1, Lher/mod/ModUpdater$UpdateInfo;->mirrorUrl:Ljava/lang/String;

    :cond_1
    invoke-static {}, Lher/mod/ModUpdater;->getDevicePrimaryAbi()Ljava/lang/String;

    move-result-object v2

    const-string v3, "universal"

    iput-object v3, p1, Lher/mod/ModUpdater$UpdateInfo;->abiLabel:Ljava/lang/String;

    nop

    const-string v4, "variants"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_3

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    :cond_3
    :goto_0
    const-string v3, "abi"

    if-nez v6, :cond_5

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_5

    const/4 v4, 0x0

    :goto_1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_5

    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {v5, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    nop

    move-object v6, v5

    goto :goto_2

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_5
    :goto_2
    if-eqz v6, :cond_a

    const-string p0, "url"

    invoke-virtual {v6, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v4, "apkUrl"

    invoke-virtual {v6, v4, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_9

    iget-object v4, p1, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, p1, Lher/mod/ModUpdater$UpdateInfo;->mirrorUrl:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6

    iget-object v4, p1, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, p1, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    iput-object v4, p1, Lher/mod/ModUpdater$UpdateInfo;->mirrorUrl:Ljava/lang/String;

    :cond_6
    iput-object p0, p1, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lher/mod/ModUpdater$UpdateInfo;->abiLabel:Ljava/lang/String;

    const-string p0, "sha256"

    invoke-virtual {v6, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x40

    if-ne v2, v3, :cond_7

    goto :goto_3

    :cond_7
    move-object p0, v1

    :goto_3
    iput-object p0, p1, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    const-string p0, "sizeMb"

    invoke-virtual {v6, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    iput-object p0, p1, Lher/mod/ModUpdater$UpdateInfo;->sizeMb:Ljava/lang/String;

    goto :goto_4

    :cond_8
    const-string p0, "size"

    const-wide/16 v2, 0x0

    invoke-virtual {v6, p0, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long p0, v4, v2

    if-lez p0, :cond_9

    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-float v2, v4

    const/high16 v3, 0x49800000    # 1048576.0f

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%.1f \u041c\u0411"

    invoke-static {p0, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lher/mod/ModUpdater$UpdateInfo;->sizeMb:Ljava/lang/String;

    :cond_9
    :goto_4
    invoke-virtual {v6, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    iput-object p0, p1, Lher/mod/ModUpdater$UpdateInfo;->mirrorUrl:Ljava/lang/String;

    :cond_a
    return-void

    :cond_b
    :goto_5
    return-void
.end method

.method public static checkManual(Landroid/app/Activity;)V
    .locals 2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u0435\u043c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f..."

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lher/mod/ModUpdater;->runCheckAsync(Landroid/app/Activity;Z)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static cleanUpdatesDir(Landroid/content/Context;)V
    .locals 4

    :try_start_0
    invoke-static {p0}, Lher/mod/ModUpdater;->updatesDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_1
    nop

    return-void
.end method

.method private static compareSemver(Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    invoke-static {p0}, Lher/mod/ModUpdater;->versionNameToCode(Ljava/lang/String;)I

    move-result p0

    invoke-static {p1}, Lher/mod/ModUpdater;->versionNameToCode(Ljava/lang/String;)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method private static downloadAndInstall(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/view/View;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Dialog;Landroid/widget/TextView;)V
    .locals 12

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v10

    new-instance v11, Lher/mod/ModUpdater$5;

    move-object v0, v11

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object/from16 v6, p5

    move-object/from16 v7, p4

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    invoke-direct/range {v0 .. v9}, Lher/mod/ModUpdater$5;-><init>(Landroid/content/Context;Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/widget/ProgressBar;Landroid/widget/TextView;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/view/View;Landroid/app/Dialog;Landroid/widget/TextView;)V

    invoke-interface {v10, v11}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static fetchBestUpdateInfo()Lher/mod/ModUpdater$UpdateInfo;
    .locals 2

    const-string v0, "https://herstore.fun/catalog.json"

    invoke-static {v0}, Lher/mod/ModUpdater;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v0}, Lher/mod/ModUpdater;->parseCatalogHerMax(Ljava/lang/String;)Lher/mod/ModUpdater$UpdateInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, v0, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, v0, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    if-lez v1, :cond_1

    :cond_0
    return-object v0

    :cond_1
    const-string v0, "https://herstore.fun/hermax/version.json"

    invoke-static {v0}, Lher/mod/ModUpdater;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {v0}, Lher/mod/ModUpdater;->parseManifest(Ljava/lang/String;)Lher/mod/ModUpdater$UpdateInfo;

    move-result-object v0

    if-eqz v0, :cond_2

    return-object v0

    :cond_2
    const-string v0, "https://herstore.pages.dev/catalog.json"

    invoke-static {v0}, Lher/mod/ModUpdater;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {v0}, Lher/mod/ModUpdater;->parseCatalogHerMax(Ljava/lang/String;)Lher/mod/ModUpdater$UpdateInfo;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v1, v0, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    iget v1, v0, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    if-lez v1, :cond_4

    :cond_3
    return-object v0

    :cond_4
    const-string v0, "https://api.github.com/repos/10dlz/HerMax/releases/latest"

    invoke-static {v0}, Lher/mod/ModUpdater;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-static {v0}, Lher/mod/ModUpdater;->parseGithubRelease(Ljava/lang/String;)Lher/mod/ModUpdater$UpdateInfo;

    move-result-object v0

    return-object v0

    :cond_5
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getDevicePrimaryAbi()Ljava/lang/String;
    .locals 7

    :try_start_0
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "armeabi-v7a"

    const-string v2, "arm64-v8a"

    if-eqz v0, :cond_2

    :try_start_1
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v3, v0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v0, v4

    invoke-virtual {v2, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    return-object v2

    :cond_0
    invoke-virtual {v1, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    sget-object v0, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    return-object v2

    :cond_3
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "armeabi"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_5

    :cond_4
    return-object v1

    :catchall_0
    move-exception v0

    :cond_5
    nop

    const-string v0, "universal"

    return-object v0
.end method

.method private static httpGet(Ljava/lang/String;)Ljava/lang/String;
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
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    const/16 v1, 0x1770

    :try_start_1
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x1d4c

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v1, "User-Agent"

    const-string v2, "HerMax-Updater/2.4"

    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const/16 v2, 0x190

    if-lt v1, v2, :cond_1

    if-eqz p0, :cond_0

    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    :try_start_3
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    :try_start_4
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v3, 0x1000

    new-array v3, v3, [B

    :goto_1
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_2

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    :cond_2
    new-instance v3, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v1, :cond_3

    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :cond_3
    if-eqz p0, :cond_4

    :try_start_6
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    :cond_4
    :goto_2
    return-object v3

    :catchall_2
    move-exception v2

    if-eqz v1, :cond_5

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v1

    :try_start_8
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception v1

    goto :goto_4

    :catchall_5
    move-exception p0

    move-object p0, v0

    :goto_4
    nop

    if-eqz p0, :cond_6

    :try_start_9
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    goto :goto_5

    :catchall_6
    move-exception p0

    :cond_6
    :goto_5
    return-object v0
.end method

.method private static launchApkInstaller(Landroid/app/Activity;Ljava/io/File;)Z
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_0

    :cond_0
    nop

    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v2, Lher/mod/ModUpdater$UpdateInfo;

    invoke-direct {v2}, Lher/mod/ModUpdater$UpdateInfo;-><init>()V

    sput-object v2, Lher/mod/ModUpdater;->pendingInstallInfo:Lher/mod/ModUpdater$UpdateInfo;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "package:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const-string v2, "\u0420\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443 \u0438\u0437 HerMax \u2014 \u043f\u043e\u0441\u043b\u0435 \u0432\u043e\u0437\u0432\u0440\u0430\u0442\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f"

    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v2

    :cond_1
    nop

    :try_start_1
    const-string v2, "androidx.core.content.FileProvider"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getUriForFile"

    const-class v4, Landroid/content/Context;

    const-class v5, Ljava/lang/String;

    const-class v6, Ljava/io/File;

    filled-new-array {v4, v5, v6}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".provider"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {p0, v3, p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v3, 0x0

    invoke-virtual {v2, v3, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "application/vnd.android.package-archive"

    invoke-virtual {v2, p1, v3}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const p1, 0x10000001

    invoke-virtual {v2, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return v1

    :catchall_1
    move-exception p1

    const-string p1, "https://herstore.fun/#app=hermax"

    invoke-static {p0, p1}, Lher/mod/ModUpdater;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    return v0

    :cond_2
    :goto_0
    return v0
.end method

.method public static maybeAutoCheck(Landroid/app/Activity;)V
    .locals 4

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v1, "auto_update"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "update_last_check_ts"

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, Lher/mod/ModPrefs;->getLong(Landroid/content/Context;Ljava/lang/String;J)J

    move-result-wide v0

    cmp-long v2, v0, v2

    if-lez v2, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/32 v0, 0x1499700

    cmp-long v0, v2, v0

    if-gez v0, :cond_2

    return-void

    :cond_2
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lher/mod/ModUpdater;->runCheckAsync(Landroid/app/Activity;Z)V

    return-void

    :cond_3
    :goto_0
    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method public static onActivityResumed(Landroid/app/Activity;)V
    .locals 3

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    instance-of v0, p0, Lher/mod/SettingsActivity;

    if-nez v0, :cond_4

    instance-of v0, p0, Lher/mod/RedeemActivity;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    sget-object v0, Lher/mod/ModUpdater;->pendingInstallInfo:Lher/mod/ModUpdater$UpdateInfo;

    if-eqz v0, :cond_3

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    sput-object v0, Lher/mod/ModUpdater;->pendingInstallInfo:Lher/mod/ModUpdater$UpdateInfo;

    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lher/mod/ModUpdater;->updatesDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v2, "HerMax-update.apk"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p0, v0}, Lher/mod/ModUpdater;->launchApkInstaller(Landroid/app/Activity;Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    :cond_2
    nop

    :cond_3
    invoke-static {p0}, Lher/mod/ModUpdater;->maybeAutoCheck(Landroid/app/Activity;)V

    return-void

    :cond_4
    :goto_0
    return-void

    :cond_5
    :goto_1
    return-void
.end method

.method public static openUrl(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    instance-of p1, p0, Landroid/app/Activity;

    if-nez p1, :cond_1

    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0441\u0441\u044b\u043b\u043a\u0443"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method private static parseCatalogHerMax(Ljava/lang/String;)Lher/mod/ModUpdater$UpdateInfo;
    .locals 8

    const-string v0, ""

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "apps"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v1

    :cond_0
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_4

    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_3

    const-string v5, "hermax"

    const-string v6, "id"

    invoke-virtual {v4, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    new-instance p0, Lher/mod/ModUpdater$UpdateInfo;

    invoke-direct {p0}, Lher/mod/ModUpdater$UpdateInfo;-><init>()V

    const-string v3, "version"

    invoke-virtual {v4, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    iget-object v3, p0, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    invoke-static {v3}, Lher/mod/ModUpdater;->versionNameToCode(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    const-string v3, "baseVersion"

    const-string v5, "26.34.1"

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lher/mod/ModUpdater$UpdateInfo;->baseVersion:Ljava/lang/String;

    const-string v3, "apkUrl"

    const-string v5, "https://api.herstore.fun/dl/HerMax.apk"

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    const-string v3, "sha256"

    invoke-virtual {v4, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    const-string v3, "sizeMb"

    invoke-virtual {v4, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lher/mod/ModUpdater$UpdateInfo;->sizeMb:Ljava/lang/String;

    invoke-static {v4, p0}, Lher/mod/ModUpdater;->applyBestVariant(Lorg/json/JSONObject;Lher/mod/ModUpdater$UpdateInfo;)V

    iget-object v3, p0, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0414\u043e\u0441\u0442\u0443\u043f\u0435\u043d HerMax "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lher/mod/ModUpdater$UpdateInfo;->title:Ljava/lang/String;

    iget-object v3, p0, Lher/mod/ModUpdater$UpdateInfo;->baseVersion:Ljava/lang/String;

    const-string v5, "publishedAt"

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0411\u0430\u0437\u0430 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " \u00b7 "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lher/mod/ModUpdater$UpdateInfo;->subtitle:Ljava/lang/String;

    const-string v3, "changelog"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_2

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_2

    const-string v4, "items"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_2

    nop

    :goto_1
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_2

    invoke-virtual {v3, v2, v0}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    iget-object v5, p0, Lher/mod/ModUpdater$UpdateInfo;->changelog:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-object p0

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :catchall_0
    move-exception p0

    :cond_4
    nop

    return-object v1
.end method

.method private static parseGithubRelease(Ljava/lang/String;)Lher/mod/ModUpdater$UpdateInfo;
    .locals 17

    const-string v0, "universal"

    const-string v1, ""

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    move-object/from16 v4, p0

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "tag_name"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "[^0-9.]"

    invoke-virtual {v4, v5, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    return-object v2

    :cond_0
    new-instance v5, Lher/mod/ModUpdater$UpdateInfo;

    invoke-direct {v5}, Lher/mod/ModUpdater$UpdateInfo;-><init>()V

    iput-object v4, v5, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    invoke-static {v4}, Lher/mod/ModUpdater;->versionNameToCode(Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0414\u043e\u0441\u0442\u0443\u043f\u0435\u043d HerMax "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lher/mod/ModUpdater$UpdateInfo;->title:Ljava/lang/String;

    const-string v4, "\u0420\u0435\u043b\u0438\u0437 GitHub"

    iput-object v4, v5, Lher/mod/ModUpdater$UpdateInfo;->subtitle:Ljava/lang/String;

    invoke-static {}, Lher/mod/ModUpdater;->getDevicePrimaryAbi()Ljava/lang/String;

    move-result-object v4

    iput-object v0, v5, Lher/mod/ModUpdater$UpdateInfo;->abiLabel:Ljava/lang/String;

    const-string v6, "https://api.herstore.fun/dl/HerMax.apk"

    iput-object v6, v5, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    const-string v6, "assets"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_9

    nop

    nop

    move-object v9, v1

    move-object v10, v9

    const/4 v8, 0x0

    :goto_0
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v8, v11, :cond_7

    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    if-nez v11, :cond_1

    move-object v15, v3

    move/from16 v16, v8

    goto/16 :goto_3

    :cond_1
    const-string v12, "name"

    invoke-virtual {v11, v12, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, ".apk"

    invoke-virtual {v12, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_2

    move-object v15, v3

    move/from16 v16, v8

    goto/16 :goto_3

    :cond_2
    const-string v13, "browser_download_url"

    invoke-virtual {v11, v13, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "size"

    move-object v15, v3

    const-wide/16 v2, 0x0

    move/from16 v16, v8

    invoke-virtual {v11, v14, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    cmp-long v2, v7, v2

    if-lez v2, :cond_3

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "%.1f \u041c\u0411"

    long-to-float v7, v7

    const/high16 v8, 0x49800000    # 1048576.0f

    div-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v2, v3, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_3
    move-object v2, v1

    :goto_1
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {v12, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    iput-object v13, v5, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    iput-object v4, v5, Lher/mod/ModUpdater$UpdateInfo;->abiLabel:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    iput-object v2, v5, Lher/mod/ModUpdater$UpdateInfo;->sizeMb:Ljava/lang/String;

    goto :goto_3

    :cond_4
    const-string v3, "arm64-v8a"

    invoke-virtual {v12, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "armeabi-v7a"

    invoke-virtual {v12, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    nop

    goto :goto_2

    :cond_5
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    nop

    nop

    :goto_2
    move-object v10, v2

    move-object v9, v13

    :cond_6
    :goto_3
    add-int/lit8 v8, v16, 0x1

    move-object v3, v15

    const/4 v2, 0x0

    goto/16 :goto_0

    :cond_7
    move-object v15, v3

    iget-object v2, v5, Lher/mod/ModUpdater$UpdateInfo;->abiLabel:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    iput-object v9, v5, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    iget-object v0, v5, Lher/mod/ModUpdater$UpdateInfo;->sizeMb:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    iput-object v10, v5, Lher/mod/ModUpdater$UpdateInfo;->sizeMb:Ljava/lang/String;

    goto :goto_4

    :cond_8
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, v5, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    iput-object v9, v5, Lher/mod/ModUpdater$UpdateInfo;->mirrorUrl:Ljava/lang/String;

    goto :goto_4

    :cond_9
    move-object v15, v3

    :cond_a
    :goto_4
    const-string v0, "body"

    move-object v2, v15

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_d

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v7, 0x0

    :goto_5
    if-ge v7, v2, :cond_d

    aget-object v3, v0, v7

    const-string v4, "^[-*\u2022\\s]+"

    invoke-virtual {v3, v4, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_b

    iget-object v4, v5, Lher/mod/ModUpdater$UpdateInfo;->changelog:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b
    iget-object v3, v5, Lher/mod/ModUpdater$UpdateInfo;->changelog:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x6

    if-lt v3, v4, :cond_c

    goto :goto_6

    :cond_c
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_d
    :goto_6
    return-object v5

    :catchall_0
    move-exception v0

    const/4 v1, 0x0

    return-object v1
.end method

.method private static parseManifest(Ljava/lang/String;)Lher/mod/ModUpdater$UpdateInfo;
    .locals 7

    const-string v0, ""

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance p0, Lher/mod/ModUpdater$UpdateInfo;

    invoke-direct {p0}, Lher/mod/ModUpdater$UpdateInfo;-><init>()V

    const-string v2, "modVersionName"

    const-string v3, "version"

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    const-string v2, "modVersionCode"

    iget-object v3, p0, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    invoke-static {v3}, Lher/mod/ModUpdater;->versionNameToCode(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    const-string v2, "baseVersion"

    const-string v3, "26.34.1"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lher/mod/ModUpdater$UpdateInfo;->baseVersion:Ljava/lang/String;

    const-string v2, "apkUrl"

    const-string v3, "url"

    const-string v4, "https://api.herstore.fun/dl/HerMax.apk"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    const-string v2, "sha256"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    const-string v2, "sizeMb"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lher/mod/ModUpdater$UpdateInfo;->sizeMb:Ljava/lang/String;

    invoke-static {v1, p0}, Lher/mod/ModUpdater;->applyBestVariant(Lorg/json/JSONObject;Lher/mod/ModUpdater$UpdateInfo;)V

    const-string v2, "force"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lher/mod/ModUpdater$UpdateInfo;->force:Z

    const-string v2, "title"

    iget-object v4, p0, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "HerMax "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lher/mod/ModUpdater$UpdateInfo;->title:Ljava/lang/String;

    const-string v2, "subtitle"

    const-string v4, "\u0421\u0431\u043e\u0440\u043a\u0430 \u043e\u0442 HerStore"

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lher/mod/ModUpdater$UpdateInfo;->subtitle:Ljava/lang/String;

    const-string v2, "changelog"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_1

    nop

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v3, v2, :cond_1

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, p0, Lher/mod/ModUpdater$UpdateInfo;->changelog:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object p0

    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static runCheckAsync(Landroid/app/Activity;Z)V
    .locals 3

    sget-object v0, Lher/mod/ModUpdater;->CHECK_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lher/mod/ModUpdater;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lher/mod/ModUpdater$1;

    invoke-direct {v2, v0, p0, p1}, Lher/mod/ModUpdater$1;-><init>(Landroid/content/Context;Landroid/app/Activity;Z)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static sha256File(Ljava/io/File;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 p0, 0x4000

    :try_start_0
    new-array p0, p0, [B

    :goto_0
    invoke-virtual {v1, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v2, v3, :cond_0

    invoke-virtual {v0, p0, v4, v2}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    array-length v1, p0

    :goto_1
    if-ge v4, v1, :cond_1

    aget-byte v2, p0, v4

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v5, "%02x"

    invoke-static {v3, v5, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
.end method

.method private static showUpdateModal(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Z)V
    .locals 17

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    sget-boolean v0, Lher/mod/ModUpdater;->dialogShowing:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v10, 0x1

    sput-boolean v10, Lher/mod/ModUpdater;->dialogShowing:Z

    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v7, v10}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v11

    new-instance v2, Lher/mod/ModUpdater$2;

    invoke-direct {v2, v8, v7}, Lher/mod/ModUpdater$2;-><init>(Lher/mod/ModUpdater$UpdateInfo;Landroid/app/Activity;)V

    invoke-virtual {v11, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-static {v7, v0, v10}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v12

    iget-object v2, v8, Lher/mod/ModUpdater$UpdateInfo;->subtitle:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v3, " \u00b7 "

    const-string v4, ""

    if-nez v2, :cond_1

    iget-object v2, v8, Lher/mod/ModUpdater$UpdateInfo;->subtitle:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, v4

    :goto_0
    iget-object v5, v8, Lher/mod/ModUpdater$UpdateInfo;->abiLabel:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    iget-object v4, v8, Lher/mod/ModUpdater$UpdateInfo;->abiLabel:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_2
    iget-object v3, v8, Lher/mod/ModUpdater$UpdateInfo;->sizeMb:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, v8, Lher/mod/ModUpdater$UpdateInfo;->sizeMb:Ljava/lang/String;

    goto :goto_1

    :cond_3
    const-string v3, "APK"

    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    nop

    iget-object v3, v8, Lher/mod/ModUpdater$UpdateInfo;->title:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    iget-object v3, v8, Lher/mod/ModUpdater$UpdateInfo;->title:Ljava/lang/String;

    goto :goto_2

    :cond_4
    iget-object v3, v8, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0414\u043e\u0441\u0442\u0443\u043f\u0435\u043d HerMax "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_2
    invoke-static {v12, v0, v3, v2}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v8, Lher/mod/ModUpdater$UpdateInfo;->changelog:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x1

    const/4 v13, -0x2

    if-nez v2, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v8, Lher/mod/ModUpdater$UpdateInfo;->changelog:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const-string v9, "\u2022 "

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v6}, Lher/mod/HerDialogs;->cleanVibeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, "\n"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_5
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, v0, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v6, 0x0

    const v9, 0x3fa66666    # 1.3f

    invoke-virtual {v5, v6, v9}, Landroid/widget/TextView;->setLineSpacing(FF)V

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/high16 v9, 0x41300000    # 11.0f

    mul-float/2addr v9, v1

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v5, v6, v14, v2, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v2, v0, Lher/mod/HerTheme;->surfaceElevated:I

    iget v6, v0, Lher/mod/HerTheme;->strokeSubtle:I

    mul-float v9, v1, v3

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    const/4 v14, 0x2

    invoke-static {v14, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    const/high16 v14, 0x41800000    # 16.0f

    mul-float/2addr v14, v1

    invoke-static {v2, v6, v9, v14}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41400000    # 12.0f

    mul-float/2addr v6, v1

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v12, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6
    new-instance v5, Landroid/widget/ProgressBar;

    const v2, 0x1010078

    const/4 v6, 0x0

    invoke-direct {v5, v7, v6, v2}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 v2, 0x64

    invoke-virtual {v5, v2}, Landroid/widget/ProgressBar;->setMax(I)V

    const/16 v2, 0x8

    invoke-virtual {v5, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v14, 0x40c00000    # 6.0f

    mul-float/2addr v14, v1

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    iput v14, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v12, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x0

    invoke-virtual {v9, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v15, 0x10

    invoke-virtual {v9, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/16 v2, 0x18

    invoke-static {v7, v2}, Lher/mod/HerExpressiveLoader;->makeView(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v15

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v16, 0x41c00000    # 24.0f

    mul-float v16, v16, v1

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-direct {v2, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41000000    # 8.0f

    mul-float/2addr v6, v1

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v10

    iput v10, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v9, v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget v2, v0, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v14, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v12, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v1, Lher/mod/ModUpdater$3;

    invoke-direct {v1, v7, v8}, Lher/mod/ModUpdater$3;-><init>(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;)V

    const-string v2, "HerStore"

    invoke-static {v7, v0, v2, v14, v1}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v14, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0441\u0435\u0439\u0447\u0430\u0441"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v7, v0, v1, v3, v2}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v14}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    new-instance v3, Lher/mod/ModUpdater$4;

    move-object v0, v3

    move-object v2, v6

    move-object v13, v3

    move-object v3, v5

    move-object v5, v4

    move-object v4, v15

    move-object v15, v5

    move-object v5, v9

    move-object v9, v6

    move-object v6, v10

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object v10, v9

    move-object v9, v11

    invoke-direct/range {v0 .. v9}, Lher/mod/ModUpdater$4;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/app/Dialog;)V

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v1, 0x3fb33333    # 1.4f

    const/4 v2, -0x2

    invoke-direct {v0, v14, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v12, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v12}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    const/4 v0, 0x1

    invoke-static {v11, v12, v0}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void
.end method

.method private static updatesDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "updates"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p0, v0

    :goto_0
    return-object p0
.end method

.method private static versionNameToCode(Ljava/lang/String;)I
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    const-string v1, "[^0-9.]"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\."

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    if-lez v1, :cond_1

    aget-object v1, p0, v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    aget-object v1, p0, v0

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    array-length v2, p0

    const/4 v3, 0x1

    if-le v2, v3, :cond_2

    aget-object v2, p0, v3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    aget-object v2, p0, v3

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_1

    :cond_2
    move v2, v0

    :goto_1
    array-length v3, p0

    const/4 v4, 0x2

    if-le v3, v4, :cond_3

    aget-object v3, p0, v4

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    aget-object p0, p0, v4

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    :cond_3
    mul-int/lit8 v1, v1, 0x64

    mul-int/lit8 v2, v2, 0xa

    add-int/2addr v1, v2

    add-int/2addr v1, v0

    return v1

    :cond_4
    :goto_2
    return v0
.end method
