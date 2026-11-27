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
.field private static final AUTO_CHECK_INTERVAL_MS:J = 0xdbba00L

.field public static final BASE_APP_VERSION:Ljava/lang/String; = "26.34.1"

.field private static final CHECK_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public static final DEFAULT_APK_URL:Ljava/lang/String; = "https://pokvug1honnznbde.public.blob.vercel-storage.com/HerMax.apk?download=1"

.field private static final DISMISS_COOLDOWN_MS:J = 0x2932e00L

.field private static final MAIN:Landroid/os/Handler;

.field public static final MANIFEST_URL:Ljava/lang/String; = "https://hermax-dihz.vercel.app/version.json"

.field public static final MIRROR_MANIFEST_URL:Ljava/lang/String; = "https://hermax-app.web.app/version.json"

.field public static final MOD_VERSION_CODE:I = 0xd2

.field public static final MOD_VERSION_NAME:Ljava/lang/String; = "2.1"

.field private static final SESSION_CHECKED:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public static final SITE_URL:Ljava/lang/String; = "https://hermax-dihz.vercel.app"

.field public static final TELEGRAM_URL:Ljava/lang/String; = "https://t.me/HerMaxs"

.field private static volatile cleanedOldApk:Z

.field private static volatile dialogShowing:Z

.field private static volatile pendingInstallFile:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 64
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lher/mod/ModUpdater;->MAIN:Landroid/os/Handler;

    .line 65
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lher/mod/ModUpdater;->SESSION_CHECKED:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 66
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lher/mod/ModUpdater;->CHECK_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 67
    sput-boolean v1, Lher/mod/ModUpdater;->dialogShowing:Z

    .line 68
    const/4 v0, 0x0

    sput-object v0, Lher/mod/ModUpdater;->pendingInstallFile:Ljava/io/File;

    .line 69
    sput-boolean v1, Lher/mod/ModUpdater;->cleanedOldApk:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static canInstallPackages(Landroid/content/Context;)Z
    .locals 1

    .line 564
    nop

    .line 566
    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 567
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0

    .line 568
    :catchall_0
    move-exception p0

    .line 569
    return v0
.end method

.method public static checkManual(Landroid/app/Activity;)V
    .locals 2

    .line 137
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 138
    :cond_0
    const-string v0, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u0435\u043c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f..."

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 139
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lher/mod/ModUpdater;->runCheckAsync(Landroid/app/Activity;Z)V

    .line 140
    return-void

    .line 137
    :cond_1
    :goto_0
    return-void
.end method

.method private static cleanOldUpdatesOnce(Landroid/content/Context;)V
    .locals 4

    .line 612
    const-string v0, "update_downloaded_code"

    sget-boolean v1, Lher/mod/ModUpdater;->cleanedOldApk:Z

    if-eqz v1, :cond_0

    return-void

    .line 613
    :cond_0
    const/4 v1, 0x1

    sput-boolean v1, Lher/mod/ModUpdater;->cleanedOldApk:Z

    .line 615
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 616
    if-nez p0, :cond_1

    return-void

    .line 617
    :cond_1
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 618
    if-lez v2, :cond_2

    const/16 v3, 0xd2

    if-gt v2, v3, :cond_2

    .line 619
    invoke-static {p0}, Lher/mod/ModUpdater;->cleanUpdatesDir(Landroid/content/Context;)V

    .line 620
    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 622
    :catchall_0
    move-exception p0

    :cond_2
    :goto_0
    nop

    .line 623
    return-void
.end method

.method public static cleanUpdatesDir(Landroid/content/Context;)V
    .locals 4

    .line 627
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 628
    if-nez p0, :cond_0

    return-void

    .line 629
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "updates"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 630
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 631
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 632
    if-eqz p0, :cond_1

    .line 633
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 635
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 637
    :catchall_0
    move-exception p0

    :cond_2
    :goto_1
    nop

    .line 638
    return-void
.end method

.method private static downloadAndInstall(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/app/AlertDialog;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 11

    .line 440
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    .line 441
    new-instance v9, Ljava/lang/Thread;

    new-instance v10, Lher/mod/ModUpdater$$ExternalSyntheticLambda11;

    move-object v0, v10

    move-object v2, p1

    move-object v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object v6, p2

    move-object v7, p0

    move-object v8, p3

    invoke-direct/range {v0 .. v8}, Lher/mod/ModUpdater$$ExternalSyntheticLambda11;-><init>(Landroid/content/Context;Lher/mod/ModUpdater$UpdateInfo;Landroid/widget/ProgressBar;Landroid/widget/TextView;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Landroid/app/Activity;Landroid/widget/TextView;)V

    const-string v0, "HerMaxApkDownload"

    invoke-direct {v9, v10, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 539
    const/4 v0, 0x1

    invoke-virtual {v9, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 540
    invoke-virtual {v9}, Ljava/lang/Thread;->start()V

    .line 541
    return-void
.end method

.method private static fetchManifest(Landroid/content/Context;)Lher/mod/ModUpdater$UpdateInfo;
    .locals 11

    .line 190
    const-string v0, "?"

    const-string v1, ""

    if-eqz p0, :cond_0

    const-string v2, "update_url"

    invoke-static {p0, v2, v1}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 191
    :cond_0
    const-string p0, "https://hermax-app.web.app/version.json"

    const-string v2, "https://hermax-dihz.vercel.app/version.json"

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_1

    const-string v6, "https://"

    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 192
    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v6, v5

    aput-object v2, v6, v4

    aput-object p0, v6, v3

    goto :goto_0

    .line 193
    :cond_1
    new-array v6, v3, [Ljava/lang/String;

    aput-object v2, v6, v5

    aput-object p0, v6, v4

    .line 195
    :goto_0
    array-length p0, v6

    :goto_1
    const/4 v1, 0x0

    if-ge v5, p0, :cond_a

    aget-object v2, v6, v5

    .line 196
    nop

    .line 198
    :try_start_0
    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "&"

    goto :goto_2

    :cond_2
    move-object v3, v0

    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/32 v9, 0xea60

    div-long/2addr v7, v9

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "t="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 199
    const/16 v3, 0x1770

    invoke-static {v2, v3, v3}, Lher/mod/ModUpdater;->openUrlWithRedirects(Ljava/lang/String;II)Ljava/net/HttpURLConnection;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 200
    if-nez v1, :cond_3

    .line 214
    if-eqz v1, :cond_9

    .line 215
    :try_start_1
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_6

    :catchall_0
    move-exception v1

    goto :goto_6

    .line 201
    :cond_3
    :try_start_2
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 202
    const/16 v3, 0xc8

    if-lt v2, v3, :cond_8

    const/16 v3, 0x12c

    if-lt v2, v3, :cond_4

    goto :goto_5

    .line 204
    :cond_4
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 205
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 207
    :goto_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    const/high16 v8, 0x10000

    if-ge v7, v8, :cond_5

    .line 208
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v7, 0xa

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 210
    :cond_5
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lher/mod/ModUpdater;->parseManifest(Ljava/lang/String;)Lher/mod/ModUpdater$UpdateInfo;

    move-result-object v2

    .line 211
    if-eqz v2, :cond_7

    iget v3, v2, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-lez v3, :cond_7

    .line 214
    if-eqz v1, :cond_6

    .line 215
    :try_start_3
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p0

    .line 211
    :cond_6
    :goto_4
    return-object v2

    .line 214
    :cond_7
    if-eqz v1, :cond_9

    .line 215
    :try_start_4
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_6

    .line 214
    :cond_8
    :goto_5
    if-eqz v1, :cond_9

    .line 215
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_6

    .line 212
    :catchall_2
    move-exception v2

    .line 214
    if-eqz v1, :cond_9

    .line 215
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 195
    :cond_9
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    .line 219
    :cond_a
    return-object v1
.end method

.method private static installOrRequestPermission(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V
    .locals 4

    .line 545
    :try_start_0
    invoke-static {p0}, Lher/mod/ModUpdater;->canInstallPackages(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 546
    sput-object p1, Lher/mod/ModUpdater;->pendingInstallFile:Ljava/io/File;

    .line 547
    const-string p1, "\u0420\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443 APK \u0438\u0437 HerMax \u2014 \u043f\u043e\u0441\u043b\u0435 \u0432\u043e\u0437\u0432\u0440\u0430\u0442\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f"

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 549
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 550
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    .line 551
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 552
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 553
    return-void

    .line 555
    :cond_0
    invoke-static {p0, p1}, Lher/mod/ModUpdater;->launchApkInstaller(Landroid/app/Activity;Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_1

    if-eqz p2, :cond_1

    .line 556
    invoke-static {p0, p2}, Lher/mod/ModUpdater;->openUrl(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 560
    :cond_1
    goto :goto_0

    .line 558
    :catchall_0
    move-exception p1

    .line 559
    if-eqz p2, :cond_2

    invoke-static {p0, p2}, Lher/mod/ModUpdater;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    .line 561
    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic lambda$downloadAndInstall$10(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 1

    .line 528
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 529
    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 530
    const-string p0, "\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c / \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0441 \u0441\u0430\u0439\u0442\u0430"

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 531
    const-string p0, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438. \u041c\u043e\u0436\u043d\u043e \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u043d\u0430\u043f\u0440\u044f\u043c\u0443\u044e \u0441 \u0441\u0430\u0439\u0442\u0430."

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 532
    return-void
.end method

.method static synthetic lambda$downloadAndInstall$11(Landroid/content/Context;Lher/mod/ModUpdater$UpdateInfo;Landroid/widget/ProgressBar;Landroid/widget/TextView;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 24

    .line 442
    move-object/from16 v0, p1

    .line 443
    nop

    .line 445
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "updates"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 446
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 447
    :cond_0
    new-instance v9, Ljava/io/File;

    const-string v3, "HerMax-update.apk.tmp"

    invoke-direct {v9, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_b

    .line 448
    :try_start_1
    new-instance v7, Ljava/io/File;

    const-string v3, "HerMax-update.apk"

    invoke-direct {v7, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 449
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 451
    :cond_1
    iget-object v2, v0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    const/16 v3, 0x2ee0

    const/16 v4, 0x7530

    invoke-static {v2, v3, v4}, Lher/mod/ModUpdater;->openUrlWithRedirects(Ljava/lang/String;II)Ljava/net/HttpURLConnection;

    move-result-object v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_a

    .line 452
    if-eqz v10, :cond_c

    :try_start_2
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-lt v2, v3, :cond_c

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0x12c

    if-ge v2, v3, :cond_c

    .line 456
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v2

    .line 457
    iget-object v4, v0, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_8

    const/16 v5, 0x40

    if-nez v4, :cond_2

    :try_start_3
    iget-object v4, v0, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v5, :cond_2

    .line 458
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 525
    :catchall_0
    move-exception v0

    move-object v1, v9

    move-object/from16 v18, v10

    goto/16 :goto_a

    .line 458
    :cond_2
    nop

    .line 460
    :goto_0
    nop

    .line 461
    nop

    .line 462
    const/16 v4, 0x4000

    :try_start_4
    new-array v4, v4, [B

    .line 464
    new-instance v6, Ljava/io/BufferedInputStream;

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    invoke-direct {v6, v8}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_8

    .line 465
    :try_start_5
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    const-wide/16 v11, 0x0

    move-wide v13, v11

    .line 467
    :goto_1
    :try_start_6
    invoke-virtual {v6, v4}, Ljava/io/InputStream;->read([B)I

    move-result v15
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    const/4 v5, -0x1

    move-object/from16 v18, v10

    const/4 v10, 0x0

    if-eq v15, v5, :cond_5

    .line 468
    :try_start_7
    invoke-virtual {v8, v4, v10, v15}, Ljava/io/FileOutputStream;->write([BII)V

    .line 469
    if-eqz v1, :cond_3

    invoke-virtual {v1, v4, v10, v15}, Ljava/security/MessageDigest;->update([BII)V

    .line 470
    :cond_3
    move-object/from16 v19, v4

    int-to-long v4, v15

    add-long/2addr v4, v13

    .line 471
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v20

    .line 472
    sub-long v13, v20, v11

    const-wide/16 v15, 0x5a

    cmp-long v10, v13, v15

    if-lez v10, :cond_4

    .line 473
    nop

    .line 474
    nop

    .line 475
    nop

    .line 476
    sget-object v10, Lher/mod/ModUpdater;->MAIN:Landroid/os/Handler;

    new-instance v14, Lher/mod/ModUpdater$$ExternalSyntheticLambda0;

    move-object v11, v14

    move-wide v12, v4

    move-wide/from16 v22, v4

    move-object v4, v14

    move-wide v14, v2

    move-object/from16 v16, p2

    move-object/from16 v17, p3

    invoke-direct/range {v11 .. v17}, Lher/mod/ModUpdater$$ExternalSyntheticLambda0;-><init>(JJLandroid/widget/ProgressBar;Landroid/widget/TextView;)V

    invoke-virtual {v10, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-wide/from16 v11, v20

    goto :goto_2

    .line 472
    :cond_4
    move-wide/from16 v22, v4

    .line 488
    :goto_2
    move-object/from16 v10, v18

    move-object/from16 v4, v19

    move-wide/from16 v13, v22

    const/16 v5, 0x40

    goto :goto_1

    .line 489
    :cond_5
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 490
    :try_start_8
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :try_start_9
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 492
    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x100000

    cmp-long v2, v2, v4

    if-ltz v2, :cond_b

    .line 496
    if-eqz v1, :cond_8

    .line 497
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    .line 498
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0x40

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 499
    array-length v3, v1

    :goto_3
    if-ge v10, v3, :cond_6

    aget-byte v4, v1, v10

    .line 500
    ushr-int/lit8 v5, v4, 0x4

    and-int/lit8 v5, v5, 0xf

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 501
    and-int/lit8 v4, v4, 0xf

    invoke-static {v4, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 499
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 503
    :cond_6
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_4

    .line 504
    :cond_7
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 505
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Checksum mismatch"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 509
    :cond_8
    :goto_4
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 510
    :cond_9
    invoke-virtual {v9, v7}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 513
    const-string v1, "update_downloaded_code"

    iget v2, v0, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    move-object/from16 v3, p0

    invoke-static {v3, v1, v2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 515
    sget-object v10, Lher/mod/ModUpdater;->MAIN:Landroid/os/Handler;

    new-instance v11, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;

    move-object v1, v11

    move-object/from16 v2, p4

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v8, p1

    invoke-direct/range {v1 .. v8}, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/app/AlertDialog;Landroid/app/Activity;Ljava/io/File;Lher/mod/ModUpdater$UpdateInfo;)V

    invoke-virtual {v10, v11}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    .line 534
    if-eqz v18, :cond_e

    .line 535
    :try_start_a
    invoke-virtual/range {v18 .. v18}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    goto/16 :goto_b

    :catchall_1
    move-exception v0

    goto/16 :goto_b

    .line 511
    :cond_a
    :try_start_b
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Rename failed"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 493
    :cond_b
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "File too small"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    .line 464
    :catchall_2
    move-exception v0

    goto :goto_7

    :catchall_3
    move-exception v0

    goto :goto_5

    :catchall_4
    move-exception v0

    move-object/from16 v18, v10

    :goto_5
    move-object v1, v0

    :try_start_c
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v0

    move-object v2, v0

    :try_start_d
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw v1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    :catchall_6
    move-exception v0

    move-object/from16 v18, v10

    :goto_7
    move-object v1, v0

    :try_start_e
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    goto :goto_8

    :catchall_7
    move-exception v0

    move-object v2, v0

    :try_start_f
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8
    throw v1

    .line 525
    :catchall_8
    move-exception v0

    move-object/from16 v18, v10

    goto :goto_9

    .line 452
    :cond_c
    move-object/from16 v18, v10

    .line 453
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "HTTP error"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    .line 525
    :catchall_9
    move-exception v0

    goto :goto_9

    :catchall_a
    move-exception v0

    move-object/from16 v18, v1

    :goto_9
    move-object v1, v9

    goto :goto_a

    :catchall_b
    move-exception v0

    move-object/from16 v18, v1

    .line 526
    :goto_a
    if-eqz v1, :cond_d

    :try_start_10
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 527
    :cond_d
    sget-object v0, Lher/mod/ModUpdater;->MAIN:Landroid/os/Handler;

    new-instance v1, Lher/mod/ModUpdater$$ExternalSyntheticLambda2;

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p7

    invoke-direct {v1, v3, v4, v2}, Lher/mod/ModUpdater$$ExternalSyntheticLambda2;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_c

    .line 534
    if-eqz v18, :cond_e

    .line 535
    :try_start_11
    invoke-virtual/range {v18 .. v18}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_1

    .line 538
    :cond_e
    :goto_b
    return-void

    .line 534
    :catchall_c
    move-exception v0

    move-object v1, v0

    if-eqz v18, :cond_f

    .line 535
    :try_start_12
    invoke-virtual/range {v18 .. v18}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_d

    goto :goto_c

    :catchall_d
    move-exception v0

    .line 537
    :cond_f
    :goto_c
    throw v1
.end method

.method static synthetic lambda$downloadAndInstall$8(JJLandroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 4

    .line 477
    long-to-float v0, p0

    const/high16 v1, 0x49800000    # 1048576.0f

    div-float/2addr v0, v1

    .line 478
    const-wide/16 v2, 0x0

    cmp-long v2, p2, v2

    if-lez v2, :cond_0

    .line 479
    const-wide/16 v2, 0x64

    mul-long/2addr p0, v2

    div-long/2addr p0, p2

    invoke-static {v2, v3, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    .line 480
    long-to-float p1, p2

    div-float/2addr p1, v1

    .line 481
    invoke-virtual {p4, p0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 482
    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p3, p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "\u0421\u043a\u0430\u0447\u0430\u043d\u043e %.1f / %.1f \u041c\u0411 (%d%%)"

    invoke-static {p2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p5, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 483
    goto :goto_0

    .line 484
    :cond_0
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "\u0421\u043a\u0430\u0447\u0430\u043d\u043e %.1f \u041c\u0411"

    invoke-static {p0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p5, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 486
    :goto_0
    return-void
.end method

.method static synthetic lambda$downloadAndInstall$9(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/app/AlertDialog;Landroid/app/Activity;Ljava/io/File;Lher/mod/ModUpdater$UpdateInfo;)V
    .locals 1

    .line 516
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 517
    const/16 p0, 0x64

    invoke-virtual {p1, p0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 518
    const-string p0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u0430, \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0435\u043c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443..."

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 519
    :try_start_0
    invoke-virtual {p3}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 520
    :goto_0
    invoke-virtual {p4}, Landroid/app/Activity;->isFinishing()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {p4}, Landroid/app/Activity;->isDestroyed()Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object p4

    .line 521
    :cond_1
    if-eqz p4, :cond_2

    .line 522
    iget-object p0, p6, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    invoke-static {p4, p5, p0}, Lher/mod/ModUpdater;->installOrRequestPermission(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V

    .line 524
    :cond_2
    return-void
.end method

.method static synthetic lambda$maybeAutoCheck$0(Landroid/app/Activity;)V
    .locals 2

    .line 128
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object v0

    .line 129
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_0

    move-object p0, v0

    .line 130
    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    .line 131
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lher/mod/ModUpdater;->runCheckAsync(Landroid/app/Activity;Z)V

    .line 133
    :cond_1
    return-void
.end method

.method static synthetic lambda$runCheckAsync$1(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;ZLandroid/content/Context;)V
    .locals 4

    .line 152
    sget-object v0, Lher/mod/ModUpdater;->CHECK_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 153
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object p0

    .line 154
    :cond_1
    if-eqz p0, :cond_a

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    .line 156
    :cond_2
    if-nez p1, :cond_4

    .line 157
    if-eqz p2, :cond_3

    .line 158
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u043e\u043b\u0443\u0447\u0438\u0442\u044c \u0432\u0435\u0440\u0441\u0438\u044e \u0441 \u0441\u0430\u0439\u0442\u0430"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 160
    :cond_3
    return-void

    .line 163
    :cond_4
    iget v0, p1, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    const/16 v2, 0xd2

    if-gt v0, v2, :cond_6

    .line 164
    if-eqz p2, :cond_5

    .line 165
    const-string p1, "\u0423 \u0432\u0430\u0441 \u0430\u043a\u0442\u0443\u0430\u043b\u044c\u043d\u0430\u044f \u0432\u0435\u0440\u0441\u0438\u044f HerMax 2.1"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 167
    :cond_5
    return-void

    .line 170
    :cond_6
    iget-boolean v0, p1, Lher/mod/ModUpdater$UpdateInfo;->force:Z

    if-nez v0, :cond_8

    iget v0, p1, Lher/mod/ModUpdater$UpdateInfo;->minSupportedCode:I

    if-lez v0, :cond_7

    iget v0, p1, Lher/mod/ModUpdater$UpdateInfo;->minSupportedCode:I

    if-ge v2, v0, :cond_7

    goto :goto_0

    :cond_7
    move v0, v1

    goto :goto_1

    :cond_8
    :goto_0
    const/4 v0, 0x1

    .line 171
    :goto_1
    if-nez p2, :cond_9

    if-nez v0, :cond_9

    if-eqz p3, :cond_9

    .line 172
    const-string p2, "update_dismissed_code"

    invoke-static {p3, p2, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p2

    .line 173
    const-string v1, "update_dismissed_ts"

    const-wide/16 v2, 0x0

    invoke-static {p3, v1, v2, v3}, Lher/mod/ModPrefs;->getLong(Landroid/content/Context;Ljava/lang/String;J)J

    move-result-wide v1

    .line 174
    iget p3, p1, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    if-lt p2, p3, :cond_9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    sub-long/2addr p2, v1

    const-wide/32 v1, 0x2932e00

    cmp-long p2, p2, v1

    if-gez p2, :cond_9

    .line 175
    return-void

    .line 179
    :cond_9
    invoke-static {p0, p1, v0}, Lher/mod/ModUpdater;->showUpdateDialog(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Z)V

    .line 180
    return-void

    .line 154
    :cond_a
    :goto_2
    return-void
.end method

.method static synthetic lambda$runCheckAsync$2(Landroid/content/Context;Landroid/app/Activity;Z)V
    .locals 4

    .line 147
    :try_start_0
    invoke-static {p0}, Lher/mod/ModUpdater;->fetchManifest(Landroid/content/Context;)Lher/mod/ModUpdater$UpdateInfo;

    move-result-object v0

    .line 148
    if-eqz p0, :cond_0

    if-eqz v0, :cond_0

    .line 149
    const-string v1, "update_last_check_ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {p0, v1, v2, v3}, Lher/mod/ModPrefs;->putLong(Landroid/content/Context;Ljava/lang/String;J)V

    .line 151
    :cond_0
    sget-object v1, Lher/mod/ModUpdater;->MAIN:Landroid/os/Handler;

    new-instance v2, Lher/mod/ModUpdater$$ExternalSyntheticLambda10;

    invoke-direct {v2, p1, v0, p2, p0}, Lher/mod/ModUpdater$$ExternalSyntheticLambda10;-><init>(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;ZLandroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 183
    goto :goto_0

    .line 181
    :catchall_0
    move-exception p0

    .line 182
    sget-object p0, Lher/mod/ModUpdater;->CHECK_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 184
    :goto_0
    return-void
.end method

.method static synthetic lambda$showUpdateDialog$3(Landroid/content/DialogInterface;)V
    .locals 0

    .line 383
    const/4 p0, 0x0

    sput-boolean p0, Lher/mod/ModUpdater;->dialogShowing:Z

    return-void
.end method

.method static synthetic lambda$showUpdateDialog$4(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/view/View;)V
    .locals 0

    .line 395
    iget-object p1, p1, Lher/mod/ModUpdater$UpdateInfo;->pageUrl:Ljava/lang/String;

    invoke-static {p0, p1}, Lher/mod/ModUpdater;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$showUpdateDialog$5(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 2

    .line 403
    const-string p3, "update_dismissed_code"

    iget p1, p1, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    invoke-static {p0, p3, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 404
    const-string p1, "update_dismissed_ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Lher/mod/ModPrefs;->putLong(Landroid/content/Context;Ljava/lang/String;J)V

    .line 405
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    .line 406
    return-void
.end method

.method static synthetic lambda$showUpdateDialog$6(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/view/View;)V
    .locals 0

    .line 412
    iget-object p1, p1, Lher/mod/ModUpdater$UpdateInfo;->telegramUrl:Ljava/lang/String;

    invoke-static {p0, p1}, Lher/mod/ModUpdater;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$showUpdateDialog$7(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/app/AlertDialog;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 7

    .line 419
    const/4 p8, 0x1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p8}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p8

    if-nez p8, :cond_0

    return-void

    .line 420
    :cond_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 421
    const-string p8, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f..."

    invoke-virtual {p1, p8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 422
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 423
    move-object v0, p3

    move-object v1, p4

    move-object v2, p5

    move-object v3, p1

    move-object v4, p6

    move-object v5, p7

    move-object v6, p0

    invoke-static/range {v0 .. v6}, Lher/mod/ModUpdater;->downloadAndInstall(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/app/AlertDialog;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 424
    return-void
.end method

.method private static launchApkInstaller(Landroid/app/Activity;Ljava/io/File;)Z
    .locals 6

    .line 575
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "androidx.core.content.FileProvider"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 576
    const-string v2, "getUriForFile"

    const-class v3, Landroid/content/Context;

    const-class v4, Ljava/lang/String;

    const-class v5, Ljava/io/File;

    filled-new-array {v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 577
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".provider"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {p0, v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    .line 578
    if-nez p1, :cond_0

    return v0

    .line 580
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 581
    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v1, p1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 582
    const p1, 0x10000001

    invoke-virtual {v1, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 583
    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 584
    const/4 p0, 0x1

    return p0

    .line 585
    :catchall_0
    move-exception p0

    .line 586
    return v0
.end method

.method private static makeBtn(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 652
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 653
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 654
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 655
    const/high16 p2, 0x41580000    # 13.5f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 656
    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 657
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 p4, 0x258

    invoke-static {p0, p2, p4}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 658
    invoke-static {p0, p3}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 659
    const/high16 p2, 0x41600000    # 14.0f

    invoke-static {p0, p2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p3

    const/high16 p4, 0x41300000    # 11.0f

    invoke-static {p0, p4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, p2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-static {p0, p4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {p1, p3, v0, p2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 660
    invoke-static {p1}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 661
    return-object p1
.end method

.method public static maybeAutoCheck(Landroid/app/Activity;)V
    .locals 6

    .line 115
    if-eqz p0, :cond_5

    sget-boolean v0, Lher/mod/ModUpdater;->dialogShowing:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 116
    :cond_0
    const-string v0, "auto_update"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 117
    :cond_1
    sget-object v0, Lher/mod/ModUpdater;->SESSION_CHECKED:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 119
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 120
    const-string v0, "update_last_check_ts"

    const-wide/16 v4, 0x0

    invoke-static {p0, v0, v4, v5}, Lher/mod/ModPrefs;->getLong(Landroid/content/Context;Ljava/lang/String;J)J

    move-result-wide v4

    .line 121
    sub-long/2addr v2, v4

    const-wide/32 v4, 0xdbba00

    cmp-long v0, v2, v4

    if-gez v0, :cond_3

    .line 122
    sget-object p0, Lher/mod/ModUpdater;->SESSION_CHECKED:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 123
    return-void

    .line 125
    :cond_3
    sget-object v0, Lher/mod/ModUpdater;->SESSION_CHECKED:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_4

    return-void

    .line 127
    :cond_4
    sget-object v0, Lher/mod/ModUpdater;->MAIN:Landroid/os/Handler;

    new-instance v1, Lher/mod/ModUpdater$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lher/mod/ModUpdater$$ExternalSyntheticLambda9;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0x5aa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 134
    return-void

    .line 115
    :cond_5
    :goto_0
    return-void
.end method

.method private static maybeAutoCheckIfAllowed(Landroid/app/Activity;)V
    .locals 1

    .line 109
    instance-of v0, p0, Lher/mod/SettingsActivity;

    if-nez v0, :cond_0

    .line 110
    invoke-static {p0}, Lher/mod/ModUpdater;->maybeAutoCheck(Landroid/app/Activity;)V

    .line 112
    :cond_0
    return-void
.end method

.method public static onActivityResumed(Landroid/app/Activity;)V
    .locals 2

    .line 91
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 92
    :cond_0
    invoke-static {p0}, Lher/mod/ModUpdater;->cleanOldUpdatesOnce(Landroid/content/Context;)V

    .line 94
    sget-object v0, Lher/mod/ModUpdater;->pendingInstallFile:Ljava/io/File;

    .line 95
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 97
    :try_start_0
    invoke-static {p0}, Lher/mod/ModUpdater;->canInstallPackages(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 98
    const/4 v1, 0x0

    sput-object v1, Lher/mod/ModUpdater;->pendingInstallFile:Ljava/io/File;

    .line 99
    invoke-static {p0, v0}, Lher/mod/ModUpdater;->launchApkInstaller(Landroid/app/Activity;Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 100
    return-void

    .line 102
    :catchall_0
    move-exception v0

    :cond_1
    nop

    .line 105
    :cond_2
    invoke-static {p0}, Lher/mod/ModUpdater;->maybeAutoCheckIfAllowed(Landroid/app/Activity;)V

    .line 106
    return-void

    .line 91
    :cond_3
    :goto_0
    return-void
.end method

.method public static openUrl(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 641
    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 643
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 644
    instance-of p1, p0, Landroid/app/Activity;

    if-nez p1, :cond_1

    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 645
    :cond_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 648
    goto :goto_0

    .line 646
    :catchall_0
    move-exception p1

    .line 647
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0441\u0441\u044b\u043b\u043a\u0443"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 649
    :goto_0
    return-void

    .line 641
    :cond_2
    :goto_1
    return-void
.end method

.method private static openUrlWithRedirects(Ljava/lang/String;II)Ljava/net/HttpURLConnection;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 591
    nop

    .line 592
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x6

    const/4 v3, 0x0

    if-ge v1, v2, :cond_4

    .line 593
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    .line 594
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 595
    invoke-virtual {v2, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 596
    invoke-virtual {v2, p2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 597
    const-string v4, "User-Agent"

    const-string v5, "HerMax-Updater/2.0"

    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 598
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    .line 599
    const/16 v5, 0x12d

    if-eq v4, v5, :cond_1

    const/16 v5, 0x12e

    if-eq v4, v5, :cond_1

    const/16 v5, 0x12f

    if-eq v4, v5, :cond_1

    const/16 v5, 0x133

    if-eq v4, v5, :cond_1

    const/16 v5, 0x134

    if-ne v4, v5, :cond_0

    goto :goto_1

    .line 606
    :cond_0
    return-object v2

    .line 600
    :cond_1
    :goto_1
    const-string v4, "Location"

    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 601
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 602
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    .line 603
    :cond_2
    new-instance v2, Ljava/net/URL;

    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3, v4}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0

    .line 604
    nop

    .line 592
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 602
    :cond_3
    :goto_2
    return-object v3

    .line 608
    :cond_4
    return-object v3
.end method

.method private static parseManifest(Ljava/lang/String;)Lher/mod/ModUpdater$UpdateInfo;
    .locals 10

    .line 224
    const-string v0, "https://t.me/HerMaxs"

    const-string v1, "https://pokvug1honnznbde.public.blob.vercel-storage.com/HerMax.apk?download=1"

    const-string v2, "/"

    const-string v3, ""

    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 225
    new-instance p0, Lher/mod/ModUpdater$UpdateInfo;

    invoke-direct {p0}, Lher/mod/ModUpdater$UpdateInfo;-><init>()V

    .line 226
    const-string v5, "modVersionCode"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    iput v5, p0, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    .line 227
    const-string v5, "modVersionName"

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    .line 228
    const-string v5, "baseVersion"

    const-string v7, "26.34.1"

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lher/mod/ModUpdater$UpdateInfo;->baseVersion:Ljava/lang/String;

    .line 229
    const-string v5, "force"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, p0, Lher/mod/ModUpdater$UpdateInfo;->force:Z

    .line 230
    const-string v5, "minSupportedCode"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    iput v5, p0, Lher/mod/ModUpdater$UpdateInfo;->minSupportedCode:I

    .line 231
    const-string v5, "title"

    iget-object v7, p0, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "HerMax "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lher/mod/ModUpdater$UpdateInfo;->title:Ljava/lang/String;

    .line 232
    const-string v5, "subtitle"

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lher/mod/ModUpdater$UpdateInfo;->subtitle:Ljava/lang/String;

    .line 233
    const-string v5, "sizeMb"

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lher/mod/ModUpdater$UpdateInfo;->sizeMb:Ljava/lang/String;

    .line 234
    const-string v5, "sha256"

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    .line 236
    const-string v5, "apkUrl"

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 237
    invoke-virtual {v5, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v8, "https://hermax-dihz.vercel.app"

    if-eqz v7, :cond_0

    :try_start_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 238
    :cond_0
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v5

    .line 239
    :goto_0
    iput-object v1, p0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    .line 241
    const-string v1, "pageUrl"

    invoke-virtual {v4, v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 242
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_1

    .line 243
    :cond_2
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_3
    move-object v8, v1

    .line 244
    :cond_4
    :goto_1
    iput-object v8, p0, Lher/mod/ModUpdater$UpdateInfo;->pageUrl:Ljava/lang/String;

    .line 246
    const-string v1, "telegramUrl"

    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 247
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_2

    :cond_5
    move-object v0, v1

    :goto_2
    iput-object v0, p0, Lher/mod/ModUpdater$UpdateInfo;->telegramUrl:Ljava/lang/String;

    .line 248
    const-string v0, "publishedAt"

    invoke-virtual {v4, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lher/mod/ModUpdater$UpdateInfo;->publishedAt:Ljava/lang/String;

    .line 250
    const-string v0, "changelog"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 251
    if-eqz v0, :cond_7

    .line 252
    nop

    :goto_3
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v6, v1, :cond_7

    const/16 v1, 0xc

    if-ge v6, v1, :cond_7

    .line 253
    invoke-virtual {v0, v6, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 254
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    iget-object v2, p0, Lher/mod/ModUpdater$UpdateInfo;->changelog:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 252
    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 257
    :cond_7
    return-object p0

    .line 258
    :catchall_0
    move-exception p0

    .line 259
    const/4 p0, 0x0

    return-object p0
.end method

.method private static runCheckAsync(Landroid/app/Activity;Z)V
    .locals 4

    .line 143
    sget-object v0, Lher/mod/ModUpdater;->CHECK_IN_FLIGHT:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 144
    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 145
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lher/mod/ModUpdater$$ExternalSyntheticLambda8;

    invoke-direct {v3, v0, p0, p1}, Lher/mod/ModUpdater$$ExternalSyntheticLambda8;-><init>(Landroid/content/Context;Landroid/app/Activity;Z)V

    const-string p0, "HerMaxUpdater"

    invoke-direct {v1, v3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 185
    invoke-virtual {v1, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 186
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 187
    return-void
.end method

.method private static showUpdateDialog(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Z)V
    .locals 16

    .line 264
    move-object/from16 v0, p0

    move-object/from16 v6, p1

    sget-boolean v1, Lher/mod/ModUpdater;->dialogShowing:Z

    if-nez v1, :cond_b

    if-eqz v0, :cond_b

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_b

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_7

    .line 265
    :cond_0
    const/4 v1, 0x1

    sput-boolean v1, Lher/mod/ModUpdater;->dialogShowing:Z

    .line 268
    const/4 v10, 0x0

    :try_start_0
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v2

    .line 269
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 270
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 271
    iget v4, v2, Lher/mod/ModPrefs$Palette;->surface:I

    const/high16 v5, 0x41d00000    # 26.0f

    invoke-static {v0, v4, v5}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 272
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v0, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 273
    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v4, v4, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 276
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 277
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 278
    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 280
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 281
    const/high16 v8, 0x42280000    # 42.0f

    invoke-static {v0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v8

    .line 282
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 283
    new-instance v8, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget v9, v2, Lher/mod/ModPrefs$Palette;->accent:I

    iget v11, v2, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-direct {v8, v9, v11, v10}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 284
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 285
    const/16 v7, 0xc

    invoke-static {v0, v7, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 287
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 288
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 289
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, -0x2

    invoke-direct {v9, v10, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 291
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 292
    const-string v13, "\u0414\u043e\u0441\u0442\u0443\u043f\u043d\u043e \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435"

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 293
    iget v13, v2, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 294
    const/high16 v13, 0x418c0000    # 17.5f

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 295
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v14, 0x2bc

    invoke-static {v0, v13, v14}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 296
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 298
    iget-object v9, v6, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_1

    iget v9, v6, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    goto :goto_0

    :cond_1
    iget-object v9, v6, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    .line 299
    :goto_0
    iget-object v13, v6, Lher/mod/ModUpdater$UpdateInfo;->sizeMb:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_2

    const-string v13, ""

    goto :goto_1

    :cond_2
    iget-object v13, v6, Lher/mod/ModUpdater$UpdateInfo;->sizeMb:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, " \u2022 "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    :goto_1
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "v"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 300
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 301
    iget-object v14, v6, Lher/mod/ModUpdater$UpdateInfo;->title:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, " ("

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v14, ")"

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 302
    iget v9, v2, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 303
    const/high16 v9, 0x41500000    # 13.0f

    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 304
    sget-object v14, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v15, 0x258

    invoke-static {v0, v14, v15}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 305
    invoke-virtual {v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 306
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 307
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 309
    iget-object v4, v6, Lher/mod/ModUpdater$UpdateInfo;->subtitle:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const/16 v8, 0x1f4

    if-nez v4, :cond_3

    .line 310
    const/16 v4, 0xa

    invoke-static {v0, v1, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 311
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 312
    iget-object v13, v6, Lher/mod/ModUpdater$UpdateInfo;->subtitle:Ljava/lang/String;

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 313
    iget v13, v2, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 314
    const/high16 v13, 0x41580000    # 13.5f

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 315
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v0, v13, v8}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 316
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 320
    :cond_3
    iget-object v4, v6, Lher/mod/ModUpdater$UpdateInfo;->changelog:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const/4 v13, -0x1

    if-nez v4, :cond_6

    .line 321
    invoke-static {v0, v1, v7}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 322
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 323
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 325
    const/high16 v11, 0x43160000    # 150.0f

    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v14, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 326
    invoke-virtual {v4, v14}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 327
    iget v11, v2, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    const/high16 v14, 0x41900000    # 18.0f

    invoke-static {v0, v11, v14}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v4, v11}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 328
    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    .line 329
    invoke-virtual {v4, v11, v11, v11, v11}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 331
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 332
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 333
    move v14, v10

    :goto_2
    iget-object v12, v6, Lher/mod/ModUpdater$UpdateInfo;->changelog:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    if-ge v14, v12, :cond_5

    .line 334
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 335
    iget-object v5, v6, Lher/mod/ModUpdater$UpdateInfo;->changelog:Ljava/util/List;

    invoke-interface {v5, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "\u25aa  "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 336
    iget v5, v2, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 337
    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 338
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v0, v5, v8}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 339
    if-lez v14, :cond_4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v12, v10, v5, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 340
    :cond_4
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 333
    add-int/lit8 v14, v14, 0x1

    const/16 v5, 0x10

    const/4 v12, -0x2

    const/4 v13, -0x1

    const/16 v15, 0x258

    goto :goto_2

    .line 342
    :cond_5
    invoke-virtual {v4, v11}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 343
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 347
    :cond_6
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 348
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 349
    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 350
    invoke-static {v0, v1, v7}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 352
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 353
    const-string v7, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438..."

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 354
    iget v7, v2, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 355
    const/high16 v7, 0x41480000    # 12.5f

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 356
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v8, 0x258

    invoke-static {v0, v7, v8}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 357
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 358
    const/4 v7, 0x6

    invoke-static {v0, v1, v7}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 360
    new-instance v8, Landroid/widget/ProgressBar;

    const/4 v7, 0x0

    const v11, 0x1010078

    invoke-direct {v8, v0, v7, v11}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 361
    const/16 v7, 0x64

    invoke-virtual {v8, v7}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 362
    invoke-virtual {v8, v10}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 363
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 364
    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    const/4 v12, -0x1

    invoke-direct {v7, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 365
    invoke-virtual {v8, v7}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 366
    iget v7, v2, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    invoke-static {v0, v7}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    .line 367
    new-instance v11, Landroid/graphics/drawable/ClipDrawable;

    iget v12, v2, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    const v13, 0x800003

    invoke-direct {v11, v12, v13, v1}, Landroid/graphics/drawable/ClipDrawable;-><init>(Landroid/graphics/drawable/Drawable;II)V

    .line 368
    new-instance v12, Landroid/graphics/drawable/LayerDrawable;

    const/4 v13, 0x2

    new-array v13, v13, [Landroid/graphics/drawable/Drawable;

    aput-object v7, v13, v10

    aput-object v11, v13, v1

    invoke-direct {v12, v13}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 369
    const/high16 v7, 0x1020000

    invoke-virtual {v12, v10, v7}, Landroid/graphics/drawable/LayerDrawable;->setId(II)V

    .line 370
    const v7, 0x102000d

    invoke-virtual {v12, v1, v7}, Landroid/graphics/drawable/LayerDrawable;->setId(II)V

    .line 371
    invoke-virtual {v8, v12}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 372
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 373
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 375
    const/16 v7, 0x10

    invoke-static {v0, v1, v7}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 377
    new-instance v7, Landroid/app/AlertDialog$Builder;

    invoke-direct {v7, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    invoke-virtual {v7}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v11

    .line 378
    if-nez p2, :cond_7

    move v7, v1

    goto :goto_3

    :cond_7
    move v7, v10

    :goto_3
    invoke-virtual {v11, v7}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 379
    if-nez p2, :cond_8

    move v7, v1

    goto :goto_4

    :cond_8
    move v7, v10

    :goto_4
    invoke-virtual {v11, v7}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 380
    invoke-virtual {v11}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v7

    if-eqz v7, :cond_9

    .line 381
    invoke-virtual {v11}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v7

    const v12, 0x106000d

    invoke-virtual {v7, v12}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 383
    :cond_9
    new-instance v7, Lher/mod/ModUpdater$$ExternalSyntheticLambda3;

    invoke-direct {v7}, Lher/mod/ModUpdater$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v11, v7}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 386
    const-string v7, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0441\u0435\u0439\u0447\u0430\u0441"

    iget v12, v2, Lher/mod/ModPrefs$Palette;->accent:I

    iget v13, v2, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-static {v0, v2, v7, v12, v13}, Lher/mod/ModUpdater;->makeBtn(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v12

    .line 387
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 388
    invoke-static {v0, v1, v5}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 390
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 391
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 393
    const-string v13, "\u0421\u0430\u0439\u0442"

    iget v14, v2, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    iget v15, v2, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-static {v0, v2, v13, v14, v15}, Lher/mod/ModUpdater;->makeBtn(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v13

    .line 394
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v14, v10, v1, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 395
    new-instance v1, Lher/mod/ModUpdater$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0, v6}, Lher/mod/ModUpdater$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;)V

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 396
    invoke-virtual {v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 398
    if-nez p2, :cond_a

    .line 399
    const/4 v1, 0x1

    invoke-static {v0, v5, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 400
    const-string v1, "\u041f\u043e\u0437\u0436\u0435"

    iget v5, v2, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    iget v13, v2, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-static {v0, v2, v1, v5, v13}, Lher/mod/ModUpdater;->makeBtn(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 401
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v13, -0x2

    invoke-direct {v2, v10, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 402
    new-instance v2, Lher/mod/ModUpdater$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0, v6, v11}, Lher/mod/ModUpdater$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 407
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 408
    goto :goto_5

    .line 409
    :cond_a
    const/4 v1, 0x1

    invoke-static {v0, v5, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 410
    const-string v1, "Telegram"

    iget v5, v2, Lher/mod/ModPrefs$Palette;->accentSoft:I

    iget v13, v2, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v0, v2, v1, v5, v13}, Lher/mod/ModUpdater;->makeBtn(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 411
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v13, -0x2

    invoke-direct {v2, v10, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 412
    new-instance v2, Lher/mod/ModUpdater$$ExternalSyntheticLambda6;

    invoke-direct {v2, v0, v6}, Lher/mod/ModUpdater$$ExternalSyntheticLambda6;-><init>(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 413
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 415
    :goto_5
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 417
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v10}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 418
    new-instance v13, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;

    move-object v1, v13

    move-object v3, v12

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object v7, v11

    invoke-direct/range {v1 .. v9}, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/app/AlertDialog;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 426
    invoke-virtual {v11}, Landroid/app/AlertDialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 429
    goto :goto_6

    .line 427
    :catchall_0
    move-exception v0

    .line 428
    sput-boolean v10, Lher/mod/ModUpdater;->dialogShowing:Z

    .line 430
    :goto_6
    return-void

    .line 264
    :cond_b
    :goto_7
    return-void
.end method
