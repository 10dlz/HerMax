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
    .locals 31

    move-object/from16 v1, p0

    const-string v6, "HerMax-Updater/2.6.0"

    const-string v7, "User-Agent"

    iget-object v0, v1, Lher/mod/ModUpdater$5;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lher/mod/ModUpdater;->-$$Nest$smupdatesDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, v1, Lher/mod/ModUpdater$5;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_1
    iget-object v2, v1, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v2, v2, Lher/mod/ModUpdater$UpdateInfo;->abiLabel:Ljava/lang/String;

    if-eqz v2, :cond_3

    iget-object v2, v1, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v2, v2, Lher/mod/ModUpdater$UpdateInfo;->abiLabel:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    iget-object v2, v1, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v2, v2, Lher/mod/ModUpdater$UpdateInfo;->abiLabel:Ljava/lang/String;

    const-string v3, "[^a-zA-Z0-9_-]"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_3
    :goto_0
    const-string v2, "uni"

    :goto_1
    iget-object v3, v1, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget v3, v3, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HerMax-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, "-"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".apk.tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_5

    array-length v5, v4

    const/4 v10, 0x0

    :goto_2
    if-ge v10, v5, :cond_5

    aget-object v11, v4, v10

    if-eqz v11, :cond_4

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_4

    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    :cond_4
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_5
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v11, Ljava/io/File;

    const-string v2, "HerMax-update.apk"

    invoke-direct {v11, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, v1, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    if-eqz v0, :cond_6

    iget-object v0, v1, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, v1, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    iget-object v0, v1, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->mirrorUrl:Ljava/lang/String;

    if-eqz v0, :cond_7

    iget-object v0, v1, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->mirrorUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, v1, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->mirrorUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v12, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, v1, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->mirrorUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    const-string v0, "https://github.com/10dlz/HerMax/releases/latest/download/HerMax.apk"

    invoke-interface {v12, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    nop

    nop

    const/4 v2, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_3
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    if-ge v14, v0, :cond_1e

    if-nez v15, :cond_1e

    invoke-interface {v12, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v3, 0x1

    if-nez v14, :cond_9

    iget-object v4, v1, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v4, v4, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    if-eqz v4, :cond_9

    iget-object v4, v1, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v4, v4, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x40

    if-ne v4, v5, :cond_9

    move/from16 v16, v3

    goto :goto_4

    :cond_9
    const/16 v16, 0x0

    :goto_4
    nop

    :try_start_0
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_12

    const-wide/16 v17, 0x0

    if-eqz v4, :cond_a

    :try_start_1
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v0

    move-object v2, v1

    move-object/from16 v27, v6

    move-object/from16 v21, v7

    const/4 v13, 0x0

    :goto_5
    const/16 v24, 0x0

    :goto_6
    move-object v1, v0

    goto/16 :goto_17

    :cond_a
    move-wide/from16 v4, v17

    :goto_7
    :try_start_2
    new-instance v13, Ljava/net/URL;

    invoke-direct {v13, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v13

    check-cast v13, Ljava/net/HttpURLConnection;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_12

    const/16 v9, 0x2ee0

    :try_start_3
    invoke-virtual {v13, v9}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v9, 0x61a8

    invoke-virtual {v13, v9}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {v13, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    invoke-virtual {v13, v7, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_11

    cmp-long v21, v4, v17

    if-lez v21, :cond_b

    :try_start_4
    const-string v3, "Range"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bytes="

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v3, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_8

    :catchall_1
    move-exception v0

    const/16 v24, 0x0

    move-object/from16 v2, p0

    move-object v1, v0

    move-object/from16 v27, v6

    move-object/from16 v21, v7

    goto/16 :goto_17

    :cond_b
    :goto_8
    :try_start_5
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_10

    const/16 v3, 0x1a0

    if-ne v1, v3, :cond_c

    if-lez v21, :cond_c

    :try_start_6
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->disconnect()V

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    nop

    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    const/16 v0, 0x2ee0

    :try_start_7
    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x61a8

    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    invoke-virtual {v1, v7, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    move-object v13, v1

    move-wide/from16 v4, v17

    move v1, v0

    goto :goto_9

    :catchall_2
    move-exception v0

    const/16 v24, 0x0

    move-object/from16 v2, p0

    move-object v13, v1

    goto/16 :goto_16

    :cond_c
    const/4 v3, 0x1

    :goto_9
    const/16 v0, 0x190

    if-ge v1, v0, :cond_1a

    const/16 v0, 0xce

    if-ne v1, v0, :cond_d

    cmp-long v0, v4, v17

    if-lez v0, :cond_d

    move v1, v3

    goto :goto_a

    :cond_d
    const/4 v1, 0x0

    :goto_a
    if-eqz v1, :cond_e

    goto :goto_b

    :cond_e
    move-wide/from16 v4, v17

    :goto_b
    nop

    if-eqz v1, :cond_f

    :try_start_8
    const-string v0, "Content-Range"

    invoke-virtual {v13, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    const/16 v9, 0x2f

    invoke-virtual {v0, v9}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v9

    if-lez v9, :cond_f

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    if-ge v9, v3, :cond_f

    :try_start_9
    invoke-virtual {v0, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v20
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_c

    :catchall_3
    move-exception v0

    :cond_f
    const-wide/16 v20, -0x1

    :goto_c
    cmp-long v0, v20, v17

    if-gtz v0, :cond_10

    :try_start_a
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v23
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    cmp-long v0, v23, v17

    if-lez v0, :cond_10

    add-long v20, v4, v23

    :cond_10
    nop

    :try_start_b
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_10

    :try_start_c
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v10, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_d

    const v0, 0x8000

    :try_start_d
    new-array v0, v0, [B

    nop

    nop

    :goto_d
    invoke-virtual {v9, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_b

    move-object/from16 v23, v2

    const/4 v2, -0x1

    if-eq v1, v2, :cond_12

    const/4 v2, 0x0

    :try_start_e
    invoke-virtual {v3, v0, v2, v1}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    move-object/from16 v19, v3

    int-to-long v2, v1

    add-long/2addr v4, v2

    :try_start_f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v25

    sub-long v1, v25, v17

    const-wide/16 v27, 0x78

    cmp-long v1, v1, v27

    if-lez v1, :cond_11

    nop

    nop

    invoke-static {}, Lher/mod/ModUpdater;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    move-object v2, v0

    new-instance v0, Lher/mod/ModUpdater$5$1;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    move-wide/from16 v29, v20

    move-object/from16 v20, v2

    move-wide/from16 v2, v29

    move-object/from16 v27, v6

    move-object/from16 v21, v7

    move-object/from16 v6, v23

    const/16 v22, 0x1

    const/16 v24, 0x0

    move-object v7, v1

    move-object/from16 v1, p0

    :try_start_10
    invoke-direct/range {v0 .. v5}, Lher/mod/ModUpdater$5$1;-><init>(Lher/mod/ModUpdater$5;JJ)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    move-object v3, v0

    move-object v2, v1

    move-wide/from16 v0, v29

    :try_start_11
    invoke-virtual {v7, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    move-wide/from16 v17, v25

    goto :goto_e

    :catchall_4
    move-exception v0

    goto/16 :goto_12

    :catchall_5
    move-exception v0

    move-object v2, v1

    goto/16 :goto_12

    :cond_11
    move-wide/from16 v29, v20

    move-object/from16 v20, v0

    move-wide/from16 v0, v29

    const/16 v22, 0x1

    const/16 v24, 0x0

    move-object/from16 v2, p0

    move-object/from16 v27, v6

    move-object/from16 v21, v7

    move-object/from16 v6, v23

    :goto_e
    move-object v2, v6

    move-object/from16 v3, v19

    move-object/from16 v7, v21

    move-object/from16 v6, v27

    move-wide/from16 v29, v0

    move-object/from16 v0, v20

    move-wide/from16 v20, v29

    goto :goto_d

    :catchall_6
    move-exception v0

    const/16 v24, 0x0

    move-object/from16 v2, p0

    goto/16 :goto_11

    :catchall_7
    move-exception v0

    move/from16 v24, v2

    move-object/from16 v19, v3

    move-object/from16 v27, v6

    move-object/from16 v21, v7

    move-object/from16 v2, p0

    goto/16 :goto_12

    :cond_12
    const/16 v22, 0x1

    const/16 v24, 0x0

    move-object/from16 v2, p0

    move-object/from16 v19, v3

    move-object/from16 v27, v6

    move-object/from16 v21, v7

    move-object/from16 v6, v23

    :try_start_12
    invoke-virtual/range {v19 .. v19}, Ljava/io/FileOutputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_a

    if-eqz v9, :cond_13

    :try_start_13
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    :cond_13
    if-eqz v16, :cond_15

    invoke-static {v10}, Lher/mod/ModUpdater;->-$$Nest$smsha256File(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, v2, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v1, v1, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_f

    :cond_14
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "SHA-256 mismatch"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15
    :goto_f
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    :cond_16
    invoke-virtual {v10, v11}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_f

    if-eqz v0, :cond_18

    nop

    :try_start_14
    invoke-static {}, Lher/mod/ModUpdater;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lher/mod/ModUpdater$5$2;

    invoke-direct {v1, v2, v11}, Lher/mod/ModUpdater$5$2;-><init>(Lher/mod/ModUpdater$5;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_9

    if-eqz v13, :cond_17

    :try_start_15
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_8

    goto :goto_10

    :catchall_8
    move-exception v0

    :cond_17
    :goto_10
    move-object v1, v6

    move/from16 v15, v22

    goto/16 :goto_18

    :catchall_9
    move-exception v0

    move-object v1, v0

    move/from16 v15, v22

    goto/16 :goto_17

    :cond_18
    :try_start_16
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Rename failed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_f

    :catchall_a
    move-exception v0

    goto :goto_14

    :catchall_b
    move-exception v0

    const/16 v24, 0x0

    move-object/from16 v2, p0

    move-object/from16 v19, v3

    :goto_11
    move-object/from16 v27, v6

    move-object/from16 v21, v7

    :goto_12
    move-object v1, v0

    :try_start_17
    invoke-virtual/range {v19 .. v19}, Ljava/io/FileOutputStream;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_c

    goto :goto_13

    :catchall_c
    move-exception v0

    :try_start_18
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_13
    throw v1
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_a

    :catchall_d
    move-exception v0

    const/16 v24, 0x0

    move-object/from16 v2, p0

    move-object/from16 v27, v6

    move-object/from16 v21, v7

    :goto_14
    move-object v1, v0

    if-eqz v9, :cond_19

    :try_start_19
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_e

    goto :goto_15

    :catchall_e
    move-exception v0

    :try_start_1a
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_19
    :goto_15
    throw v1

    :cond_1a
    const/16 v24, 0x0

    move-object/from16 v2, p0

    move-object/from16 v27, v6

    move-object/from16 v21, v7

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HTTP "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_f

    :catchall_f
    move-exception v0

    goto/16 :goto_6

    :catchall_10
    move-exception v0

    const/16 v24, 0x0

    move-object/from16 v2, p0

    :goto_16
    move-object/from16 v27, v6

    move-object/from16 v21, v7

    goto/16 :goto_6

    :catchall_11
    move-exception v0

    move-object v2, v1

    move-object/from16 v27, v6

    move-object/from16 v21, v7

    goto/16 :goto_5

    :catchall_12
    move-exception v0

    move-object v2, v1

    move-object/from16 v27, v6

    move-object/from16 v21, v7

    const/16 v24, 0x0

    move-object v1, v0

    const/4 v13, 0x0

    :goto_17
    nop

    add-int/lit8 v0, v14, 0x1

    :try_start_1b
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_1b

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    invoke-static {}, Lher/mod/ModUpdater;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    new-instance v3, Lher/mod/ModUpdater$5$3;

    invoke-direct {v3, v2}, Lher/mod/ModUpdater$5$3;-><init>(Lher/mod/ModUpdater$5;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_14

    :cond_1b
    if-eqz v13, :cond_1c

    :try_start_1c
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_13

    goto :goto_18

    :catchall_13
    move-exception v0

    :cond_1c
    :goto_18
    add-int/lit8 v14, v14, 0x1

    move-object v6, v2

    move-object v2, v1

    move-object v1, v6

    move-object/from16 v7, v21

    move-object/from16 v6, v27

    goto/16 :goto_3

    :catchall_14
    move-exception v0

    move-object v1, v0

    if-eqz v13, :cond_1d

    :try_start_1d
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_15

    goto :goto_19

    :catchall_15
    move-exception v0

    :cond_1d
    :goto_19
    throw v1

    :cond_1e
    move-object v6, v2

    move-object v2, v1

    if-nez v15, :cond_1f

    nop

    invoke-static {}, Lher/mod/ModUpdater;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lher/mod/ModUpdater$5$4;

    invoke-direct {v1, v2, v6}, Lher/mod/ModUpdater$5$4;-><init>(Lher/mod/ModUpdater$5;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1f
    return-void
.end method
