.class Lher/mod/ModUpdater$5;
.super Ljava/lang/Object;
.source "ModUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModUpdater;->downloadAndInstall(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/view/View;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Dialog;Landroid/widget/TextView;)V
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

.field final synthetic val$spinner:Landroid/view/View;

.field final synthetic val$statusTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/widget/ProgressBar;Landroid/widget/TextView;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/view/View;Landroid/app/Dialog;Landroid/widget/TextView;)V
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

    iput-object p7, p0, Lher/mod/ModUpdater$5;->val$spinner:Landroid/view/View;

    iput-object p8, p0, Lher/mod/ModUpdater$5;->val$dlg:Landroid/app/Dialog;

    iput-object p9, p0, Lher/mod/ModUpdater$5;->val$btn:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 33

    move-object/from16 v7, p0

    const-string v8, "HerMax-Updater/2.7.1"

    const-string v9, "User-Agent"

    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lher/mod/ModUpdater;->-$$Nest$smupdatesDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    :cond_0
    move-object v1, v0

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_1
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v2, v7, Lher/mod/ModUpdater$5;->val$ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "updates"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_3

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :cond_4
    :goto_1
    nop

    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->abiLabel:Ljava/lang/String;

    if-eqz v0, :cond_6

    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->abiLabel:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->abiLabel:Ljava/lang/String;

    const-string v2, "[^a-zA-Z0-9_-]"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_6
    :goto_2
    const-string v0, "uni"

    :goto_3
    iget-object v2, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget v2, v2, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HerMax-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v11, "-"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".apk.tmp"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_8

    array-length v4, v3

    const/4 v5, 0x0

    :goto_4
    if-ge v5, v4, :cond_8

    aget-object v6, v3, v5

    if-eqz v6, :cond_7

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_7

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_8
    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v13, Ljava/io/File;

    const-string v0, "HerMax-update.apk"

    invoke-direct {v13, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    if-eqz v0, :cond_9

    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->mirrorUrl:Ljava/lang/String;

    if-eqz v0, :cond_a

    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->mirrorUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->mirrorUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->mirrorUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    const-string v0, "https://api.herstore.fun/dl/HerMax.apk"

    invoke-interface {v14, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b
    nop

    nop

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v16, 0x0

    :goto_5
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_23

    if-nez v16, :cond_23

    invoke-interface {v14, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "herstore.fun/download/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "herstore.pages.dev/download/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d

    :cond_c
    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_d

    iget-object v1, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget v1, v1, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "?v="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_d
    const/4 v3, 0x1

    if-nez v5, :cond_e

    iget-object v1, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v1, v1, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    if-eqz v1, :cond_e

    iget-object v1, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v1, v1, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x40

    if-ne v1, v2, :cond_e

    move/from16 v17, v3

    goto :goto_6

    :cond_e
    const/16 v17, 0x0

    :goto_6
    nop

    :try_start_1
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_13

    const-wide/16 v18, 0x0

    if-eqz v1, :cond_f

    :try_start_2
    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_8

    :catchall_1
    move-exception v0

    move-object v6, v0

    move/from16 v20, v5

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    const/4 v4, 0x0

    :goto_7
    const/16 v32, 0x0

    goto/16 :goto_1a

    :cond_f
    move-wide/from16 v1, v18

    :goto_8
    :try_start_3
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljava/net/HttpURLConnection;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_13

    const/16 v15, 0x2ee0

    :try_start_4
    invoke-virtual {v4, v15}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v10, 0x61a8

    invoke-virtual {v4, v10}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {v4, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    invoke-virtual {v4, v9, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_12

    cmp-long v21, v1, v18

    if-lez v21, :cond_10

    :try_start_5
    const-string v3, "Range"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "bytes="

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v3, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_a

    :catchall_2
    move-exception v0

    move-object v6, v0

    :goto_9
    move/from16 v20, v5

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    goto :goto_7

    :cond_10
    :goto_a
    :try_start_6
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_12

    const/16 v10, 0x1a0

    if-ne v3, v10, :cond_11

    if-lez v21, :cond_11

    :try_start_7
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    nop

    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    const/16 v0, 0x2ee0

    :try_start_8
    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x61a8

    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v10, 0x1

    invoke-virtual {v1, v10}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    invoke-virtual {v1, v9, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    move-object v15, v1

    move-wide/from16 v1, v18

    goto :goto_b

    :catchall_3
    move-exception v0

    move-object v6, v0

    move-object v4, v1

    goto :goto_9

    :cond_11
    const/4 v10, 0x1

    move-object v15, v4

    :goto_b
    const/16 v0, 0x190

    if-ge v3, v0, :cond_1f

    const/16 v0, 0xce

    if-ne v3, v0, :cond_12

    cmp-long v0, v1, v18

    if-lez v0, :cond_12

    move v3, v10

    goto :goto_c

    :cond_12
    const/4 v3, 0x0

    :goto_c
    if-eqz v3, :cond_13

    goto :goto_d

    :cond_13
    move-wide/from16 v1, v18

    :goto_d
    nop

    if-eqz v3, :cond_14

    :try_start_9
    const-string v0, "Content-Range"

    invoke-virtual {v15, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_14

    const/16 v4, 0x2f

    invoke-virtual {v0, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    if-lez v4, :cond_14

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v10
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    if-ge v4, v10, :cond_14

    :try_start_a
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v23
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_f

    :catchall_4
    move-exception v0

    goto :goto_e

    :catchall_5
    move-exception v0

    move-object v6, v0

    move/from16 v20, v5

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    move-object v4, v15

    goto/16 :goto_7

    :cond_14
    :goto_e
    const-wide/16 v23, -0x1

    :goto_f
    cmp-long v0, v23, v18

    if-gtz v0, :cond_15

    :try_start_b
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v25
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    cmp-long v0, v25, v18

    if-lez v0, :cond_15

    add-long v23, v1, v25

    :cond_15
    nop

    :try_start_c
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v10
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_10

    :try_start_d
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v12, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_e

    const v0, 0x8000

    :try_start_e
    new-array v0, v0, [B

    nop

    nop

    :goto_10
    invoke-virtual {v10, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_c

    move/from16 v21, v5

    const/4 v5, -0x1

    if-eq v3, v5, :cond_17

    const/4 v5, 0x0

    :try_start_f
    invoke-virtual {v4, v0, v5, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    move-object/from16 v20, v6

    int-to-long v5, v3

    add-long v26, v1, v5

    :try_start_10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v28

    sub-long v1, v28, v18

    const-wide/16 v5, 0x78

    cmp-long v1, v1, v5

    if-lez v1, :cond_16

    nop

    nop

    invoke-static {}, Lher/mod/ModUpdater;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v5

    new-instance v6, Lher/mod/ModUpdater$5$1;
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    move-object v1, v6

    move-object/from16 v2, p0

    move-object/from16 v22, v4

    const/16 v30, 0x1

    move-wide/from16 v3, v23

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    move-object/from16 v8, v20

    move/from16 v20, v21

    const/16 v32, 0x0

    move-object/from16 v21, v0

    move-object v0, v5

    move-object v9, v6

    move-wide/from16 v5, v26

    :try_start_11
    invoke-direct/range {v1 .. v6}, Lher/mod/ModUpdater$5$1;-><init>(Lher/mod/ModUpdater$5;JJ)V

    invoke-virtual {v0, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    move-wide/from16 v18, v28

    goto :goto_11

    :catchall_6
    move-exception v0

    goto/16 :goto_15

    :cond_16
    move-object/from16 v22, v4

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    move-object/from16 v8, v20

    move/from16 v20, v21

    const/16 v30, 0x1

    const/16 v32, 0x0

    move-object/from16 v21, v0

    :goto_11
    move-object v6, v8

    move/from16 v5, v20

    move-object/from16 v0, v21

    move-object/from16 v4, v22

    move-object/from16 v9, v25

    move-wide/from16 v1, v26

    move-object/from16 v8, v31

    goto :goto_10

    :catchall_7
    move-exception v0

    move-object/from16 v22, v4

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    move/from16 v20, v21

    goto/16 :goto_14

    :catchall_8
    move-exception v0

    move-object/from16 v22, v4

    move/from16 v32, v5

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    move/from16 v20, v21

    goto/16 :goto_15

    :cond_17
    move-object/from16 v22, v4

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    move/from16 v20, v21

    const/16 v30, 0x1

    const/16 v32, 0x0

    move-object v8, v6

    :try_start_12
    invoke-virtual/range {v22 .. v22}, Ljava/io/FileOutputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_b

    if-eqz v10, :cond_18

    :try_start_13
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    :cond_18
    if-eqz v17, :cond_1a

    invoke-static {v12}, Lher/mod/ModUpdater;->-$$Nest$smsha256File(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, v7, Lher/mod/ModUpdater$5;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v1, v1, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_12

    :cond_19
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "SHA-256 mismatch"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1a
    :goto_12
    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    :cond_1b
    invoke-virtual {v12, v13}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_11

    if-eqz v0, :cond_1d

    nop

    :try_start_14
    invoke-static {}, Lher/mod/ModUpdater;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lher/mod/ModUpdater$5$2;

    invoke-direct {v1, v7, v13}, Lher/mod/ModUpdater$5$2;-><init>(Lher/mod/ModUpdater$5;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_a

    if-eqz v15, :cond_1c

    :try_start_15
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_9

    goto :goto_13

    :catchall_9
    move-exception v0

    :cond_1c
    :goto_13
    move-object v6, v8

    move/from16 v16, v30

    goto/16 :goto_1b

    :catchall_a
    move-exception v0

    move-object v6, v0

    move-object v4, v15

    move/from16 v16, v30

    goto/16 :goto_1a

    :cond_1d
    :try_start_16
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Rename failed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_11

    :catchall_b
    move-exception v0

    goto :goto_17

    :catchall_c
    move-exception v0

    move-object/from16 v22, v4

    move/from16 v20, v5

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    :goto_14
    const/16 v32, 0x0

    :goto_15
    move-object v1, v0

    :try_start_17
    invoke-virtual/range {v22 .. v22}, Ljava/io/FileOutputStream;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_d

    goto :goto_16

    :catchall_d
    move-exception v0

    move-object v2, v0

    :try_start_18
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_16
    throw v1
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_b

    :catchall_e
    move-exception v0

    move/from16 v20, v5

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    const/16 v32, 0x0

    :goto_17
    move-object v1, v0

    if-eqz v10, :cond_1e

    :try_start_19
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_f

    goto :goto_18

    :catchall_f
    move-exception v0

    move-object v2, v0

    :try_start_1a
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1e
    :goto_18
    throw v1

    :catchall_10
    move-exception v0

    move/from16 v20, v5

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    const/16 v32, 0x0

    goto :goto_19

    :cond_1f
    move/from16 v20, v5

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    const/16 v32, 0x0

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_11

    :catchall_11
    move-exception v0

    :goto_19
    move-object v6, v0

    move-object v4, v15

    goto :goto_1a

    :catchall_12
    move-exception v0

    move/from16 v20, v5

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    const/16 v32, 0x0

    move-object v6, v0

    goto :goto_1a

    :catchall_13
    move-exception v0

    move/from16 v20, v5

    move-object/from16 v31, v8

    move-object/from16 v25, v9

    const/16 v32, 0x0

    move-object v6, v0

    const/4 v4, 0x0

    :goto_1a
    nop

    add-int/lit8 v5, v20, 0x1

    :try_start_1b
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_20

    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    invoke-static {}, Lher/mod/ModUpdater;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lher/mod/ModUpdater$5$3;

    invoke-direct {v1, v7}, Lher/mod/ModUpdater$5$3;-><init>(Lher/mod/ModUpdater$5;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_15

    :cond_20
    if-eqz v4, :cond_21

    :try_start_1c
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_14

    goto :goto_1b

    :catchall_14
    move-exception v0

    :cond_21
    :goto_1b
    add-int/lit8 v5, v20, 0x1

    move-object/from16 v9, v25

    move-object/from16 v8, v31

    goto/16 :goto_5

    :catchall_15
    move-exception v0

    move-object v1, v0

    if-eqz v4, :cond_22

    :try_start_1d
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_16

    goto :goto_1c

    :catchall_16
    move-exception v0

    :cond_22
    :goto_1c
    throw v1

    :cond_23
    move-object v8, v6

    if-nez v16, :cond_24

    nop

    invoke-static {}, Lher/mod/ModUpdater;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lher/mod/ModUpdater$5$4;

    invoke-direct {v1, v7, v8}, Lher/mod/ModUpdater$5$4;-><init>(Lher/mod/ModUpdater$5;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_24
    return-void
.end method
