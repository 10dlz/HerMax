.class Lher/mod/ModUpdater$1;
.super Ljava/lang/Object;
.source "ModUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModUpdater;->runCheckAsync(Landroid/app/Activity;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$manual:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/Activity;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/ModUpdater$1;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lher/mod/ModUpdater$1;->val$act:Landroid/app/Activity;

    iput-boolean p3, p0, Lher/mod/ModUpdater$1;->val$manual:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    nop

    :try_start_0
    invoke-static {}, Lher/mod/ModUpdater;->-$$Nest$smfetchBestUpdateInfo()Lher/mod/ModUpdater$UpdateInfo;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v1, p0, Lher/mod/ModUpdater$1;->val$ctx:Landroid/content/Context;

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lher/mod/ModUpdater$1;->val$ctx:Landroid/content/Context;

    const-string v2, "update_last_check_ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lher/mod/ModPrefs;->putLong(Landroid/content/Context;Ljava/lang/String;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_0

    :catchall_1
    move-exception v0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    nop

    nop

    invoke-static {}, Lher/mod/ModUpdater;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lher/mod/ModUpdater$1$1;

    invoke-direct {v2, p0, v0}, Lher/mod/ModUpdater$1$1;-><init>(Lher/mod/ModUpdater$1;Lher/mod/ModUpdater$UpdateInfo;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
