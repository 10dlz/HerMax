.class Lher/mod/ModUpdater$5$4;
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

.field final synthetic val$finalErr:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lher/mod/ModUpdater$5;Ljava/lang/Throwable;)V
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

    iput-object p1, p0, Lher/mod/ModUpdater$5$4;->this$0:Lher/mod/ModUpdater$5;

    iput-object p2, p0, Lher/mod/ModUpdater$5$4;->val$finalErr:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lher/mod/ModUpdater$5$4;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$downloading:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lher/mod/ModUpdater$5$4;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$spinner:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/ModUpdater$5$4;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$spinner:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    iget-object v0, p0, Lher/mod/ModUpdater$5$4;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$btn:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p0, Lher/mod/ModUpdater$5$4;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$btn:Landroid/widget/TextView;

    const-string v1, "\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lher/mod/ModUpdater$5$4;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$statusTv:Landroid/widget/TextView;

    iget-object v1, p0, Lher/mod/ModUpdater$5$4;->val$finalErr:Ljava/lang/Throwable;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lher/mod/ModUpdater$5$4;->val$finalErr:Ljava/lang/Throwable;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const-string v1, "\u043d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u043e"

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". \u041c\u043e\u0436\u043d\u043e \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0432 HerStore."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
