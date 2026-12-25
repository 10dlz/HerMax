.class Lher/mod/ModUpdater$1$1;
.super Ljava/lang/Object;
.source "ModUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModUpdater$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/ModUpdater$1;

.field final synthetic val$result:Lher/mod/ModUpdater$UpdateInfo;


# direct methods
.method constructor <init>(Lher/mod/ModUpdater$1;Lher/mod/ModUpdater$UpdateInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/ModUpdater$1$1;->this$0:Lher/mod/ModUpdater$1;

    iput-object p2, p0, Lher/mod/ModUpdater$1$1;->val$result:Lher/mod/ModUpdater$UpdateInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    invoke-static {}, Lher/mod/ModUpdater;->-$$Nest$sfgetCHECK_IN_FLIGHT()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lher/mod/ModUpdater$1$1;->this$0:Lher/mod/ModUpdater$1;

    iget-object v0, v0, Lher/mod/ModUpdater$1;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lher/mod/ModUpdater$1$1;->this$0:Lher/mod/ModUpdater$1;

    iget-object v0, v0, Lher/mod/ModUpdater$1;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object v0, p0, Lher/mod/ModUpdater$1$1;->val$result:Lher/mod/ModUpdater$UpdateInfo;

    if-nez v0, :cond_2

    iget-object v0, p0, Lher/mod/ModUpdater$1$1;->this$0:Lher/mod/ModUpdater$1;

    iget-boolean v0, v0, Lher/mod/ModUpdater$1;->val$manual:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/ModUpdater$1$1;->this$0:Lher/mod/ModUpdater$1;

    iget-object v0, v0, Lher/mod/ModUpdater$1;->val$act:Landroid/app/Activity;

    const-string v2, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u043e\u043b\u0443\u0447\u0438\u0442\u044c \u0432\u0435\u0440\u0441\u0438\u044e \u0441 HerStore"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_1
    return-void

    :cond_2
    iget-object v0, p0, Lher/mod/ModUpdater$1$1;->val$result:Lher/mod/ModUpdater$UpdateInfo;

    iget v0, v0, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    const/16 v2, 0x10f

    if-gt v0, v2, :cond_4

    iget-object v0, p0, Lher/mod/ModUpdater$1$1;->val$result:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    const-string v2, "2.7.1"

    invoke-static {v0, v2}, Lher/mod/ModUpdater;->-$$Nest$smcompareSemver(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-gtz v0, :cond_4

    iget-object v0, p0, Lher/mod/ModUpdater$1$1;->this$0:Lher/mod/ModUpdater$1;

    iget-boolean v0, v0, Lher/mod/ModUpdater$1;->val$manual:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lher/mod/ModUpdater$1$1;->this$0:Lher/mod/ModUpdater$1;

    iget-object v0, v0, Lher/mod/ModUpdater$1;->val$act:Landroid/app/Activity;

    const-string v2, "\u0423 \u0432\u0430\u0441 \u0430\u043a\u0442\u0443\u0430\u043b\u044c\u043d\u0430\u044f \u0432\u0435\u0440\u0441\u0438\u044f HerMax 2.7.1"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_3
    return-void

    :cond_4
    iget-object v0, p0, Lher/mod/ModUpdater$1$1;->this$0:Lher/mod/ModUpdater$1;

    iget-boolean v0, v0, Lher/mod/ModUpdater$1;->val$manual:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lher/mod/ModUpdater$1$1;->val$result:Lher/mod/ModUpdater$UpdateInfo;

    iget-boolean v0, v0, Lher/mod/ModUpdater$UpdateInfo;->force:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lher/mod/ModUpdater$1$1;->this$0:Lher/mod/ModUpdater$1;

    iget-object v0, v0, Lher/mod/ModUpdater$1;->val$ctx:Landroid/content/Context;

    const-string v2, "update_dismissed_code"

    invoke-static {v0, v2, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iget-object v1, p0, Lher/mod/ModUpdater$1$1;->this$0:Lher/mod/ModUpdater$1;

    iget-object v1, v1, Lher/mod/ModUpdater$1;->val$ctx:Landroid/content/Context;

    const-string v2, "update_dismissed_ts"

    const-wide/16 v3, 0x0

    invoke-static {v1, v2, v3, v4}, Lher/mod/ModPrefs;->getLong(Landroid/content/Context;Ljava/lang/String;J)J

    move-result-wide v1

    iget-object v3, p0, Lher/mod/ModUpdater$1$1;->val$result:Lher/mod/ModUpdater$UpdateInfo;

    iget v3, v3, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    if-ne v0, v3, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    const-wide/32 v0, 0x5265c00

    cmp-long v0, v3, v0

    if-gez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lher/mod/ModUpdater$1$1;->this$0:Lher/mod/ModUpdater$1;

    iget-object v0, v0, Lher/mod/ModUpdater$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lher/mod/ModUpdater$1$1;->val$result:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v2, p0, Lher/mod/ModUpdater$1$1;->this$0:Lher/mod/ModUpdater$1;

    iget-boolean v2, v2, Lher/mod/ModUpdater$1;->val$manual:Z

    invoke-static {v0, v1, v2}, Lher/mod/ModUpdater;->-$$Nest$smshowUpdateModal(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Z)V

    return-void

    :cond_6
    :goto_0
    return-void
.end method
