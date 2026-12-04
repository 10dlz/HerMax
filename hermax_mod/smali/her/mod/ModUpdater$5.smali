.class Lher/mod/ModUpdater$5;
.super Ljava/lang/Object;
.source "ModUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModUpdater;->downloadAndInstall(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/widget/ProgressBar;Landroid/widget/TextView;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Dialog;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$btn:Landroid/widget/TextView;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$downloading:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$info:Lher/mod/ModUpdater$UpdateInfo;

.field final synthetic val$pb:Landroid/widget/ProgressBar;

.field final synthetic val$statusTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/widget/ProgressBar;Landroid/widget/TextView;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Dialog;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/ModUpdater$5;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lher/mod/ModUpdater$5;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iput-object p4, p0, Lher/mod/ModUpdater$5;->val$pb:Landroid/widget/ProgressBar;

    iput-object p5, p0, Lher/mod/ModUpdater$5;->val$statusTv:Landroid/widget/TextView;

    iput-object p6, p0, Lher/mod/ModUpdater$5;->val$downloading:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p7, p0, Lher/mod/ModUpdater$5;->val$dlg:Landroid/app/Dialog;

    iput-object p8, p0, Lher/mod/ModUpdater$5;->val$btn:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 22

    move-object/from16 v7, p0

    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lher/mod/ModUpdater;->access$700(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_1
    new-instance v8, Ljava/io/File;

    const-string v1, "HerMax-update.apk.tmp"

    invoke-direct {v8, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v9, Ljava/io/File;

    const-string v1, "HerMax-update.apk"

    invoke-direct {v9, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    nop

    const/4 v1, 0x0

    :try_start_0
    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    goto :goto_1

    :cond_3
    :goto_0
    const-string v0, "https://github.com/10dlz/HerMax/releases/latest/download/HerMax.apk"

    :goto_1
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    const/16 v0, 0x2710

    :try_start_1
    invoke-virtual {v10, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x4e20

    invoke-virtual {v10, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v0, 0x1

    invoke-virtual {v10, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v0, "User-Agent"

    const-string v1, "HerMax-Updater/2.4"

    invoke-virtual {v10, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v1, 0x190

    if-ge v0, v1, :cond_c

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v11

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    :try_start_2
    new-instance v14, Ljava/io/FileOutputStream;

    invoke-direct {v14, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const/16 v0, 0x4000

    :try_start_3
    new-array v0, v0, [B

    nop

    const-wide/16 v1, 0x0

    move-wide v3, v1

    :goto_2
    invoke-virtual {v13, v0}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_5

    const/4 v6, 0x0

    invoke-virtual {v14, v0, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v5, v5

    add-long v15, v1, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    sub-long v1, v17, v3

    const-wide/16 v5, 0x78

    cmp-long v1, v1, v5

    if-lez v1, :cond_4

    nop

    nop

    invoke-static {}, Lher/mod/ModUpdater;->access$400()Landroid/os/Handler;

    move-result-object v5

    new-instance v6, Lher/mod/ModUpdater$5$1;

    move-object v1, v6

    move-object/from16 v2, p0

    move-wide v3, v11

    move-object/from16 v19, v0

    move-object v0, v5

    move-wide/from16 v20, v11

    move-object v11, v6

    move-wide v5, v15

    invoke-direct/range {v1 .. v6}, Lher/mod/ModUpdater$5$1;-><init>(Lher/mod/ModUpdater$5;JJ)V

    invoke-virtual {v0, v11}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-wide/from16 v3, v17

    goto :goto_3

    :cond_4
    move-object/from16 v19, v0

    move-wide/from16 v20, v11

    :goto_3
    move-wide v1, v15

    move-object/from16 v0, v19

    move-wide/from16 v11, v20

    goto :goto_2

    :cond_5
    :try_start_4
    invoke-virtual {v14}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz v13, :cond_6

    :try_start_5
    invoke-virtual {v13}, Ljava/io/InputStream;->close()V

    :cond_6
    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    if-eqz v0, :cond_8

    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x40

    if-ne v0, v1, :cond_8

    invoke-static {v8}, Lher/mod/ModUpdater;->access$800(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v1, v1, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_4

    :cond_7
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "SHA-256 mismatch"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    :goto_4
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    :cond_9
    invoke-virtual {v8, v9}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {}, Lher/mod/ModUpdater;->access$400()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lher/mod/ModUpdater$5$2;

    invoke-direct {v1, v7, v9}, Lher/mod/ModUpdater$5$2;-><init>(Lher/mod/ModUpdater$5;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    if-eqz v10, :cond_d

    :try_start_6
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_8

    :catchall_0
    move-exception v0

    goto :goto_8

    :cond_a
    :try_start_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Rename failed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    :catchall_1
    move-exception v0

    move-object v1, v0

    :try_start_8
    invoke-virtual {v14}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v0

    move-object v2, v0

    :try_start_9
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catchall_3
    move-exception v0

    move-object v1, v0

    if-eqz v13, :cond_b

    :try_start_a
    invoke-virtual {v13}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception v0

    move-object v2, v0

    :try_start_b
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_6
    throw v1

    :cond_c
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    :catchall_5
    move-exception v0

    move-object v1, v10

    goto :goto_7

    :catchall_6
    move-exception v0

    :goto_7
    :try_start_c
    invoke-static {}, Lher/mod/ModUpdater;->access$400()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lher/mod/ModUpdater$5$3;

    invoke-direct {v2, v7}, Lher/mod/ModUpdater$5$3;-><init>(Lher/mod/ModUpdater$5;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    if-eqz v1, :cond_d

    :try_start_d
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    :cond_d
    :goto_8
    return-void

    :catchall_7
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_e

    :try_start_e
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    goto :goto_9

    :catchall_8
    move-exception v0

    :cond_e
    :goto_9
    throw v2
.end method
