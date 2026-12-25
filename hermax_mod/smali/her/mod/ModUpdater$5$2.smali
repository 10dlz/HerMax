.class Lher/mod/ModUpdater$5$2;
.super Ljava/lang/Object;
.source "ModUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModUpdater$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/ModUpdater$5;

.field final synthetic val$out:Ljava/io/File;


# direct methods
.method constructor <init>(Lher/mod/ModUpdater$5;Ljava/io/File;)V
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

    iput-object p1, p0, Lher/mod/ModUpdater$5$2;->this$0:Lher/mod/ModUpdater$5;

    iput-object p2, p0, Lher/mod/ModUpdater$5$2;->val$out:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lher/mod/ModUpdater$5$2;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$downloading:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lher/mod/ModUpdater$5$2;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$pb:Landroid/widget/ProgressBar;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v0, p0, Lher/mod/ModUpdater$5$2;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$spinner:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/ModUpdater$5$2;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$spinner:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    iget-object v0, p0, Lher/mod/ModUpdater$5$2;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$statusTv:Landroid/widget/TextView;

    const-string v1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u0430, \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0435\u043c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lher/mod/ModUpdater$5$2;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$dlg:Landroid/app/Dialog;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/ModUpdater$5$2;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/ModUpdater$5$2;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_1
    iget-object v0, p0, Lher/mod/ModUpdater$5$2;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lher/mod/ModUpdater$5$2;->val$out:Ljava/io/File;

    invoke-static {v0, v1}, Lher/mod/ModUpdater;->-$$Nest$smlaunchApkInstaller(Landroid/app/Activity;Ljava/io/File;)Z

    return-void
.end method
