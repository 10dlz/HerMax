.class Lher/mod/HerAddonsStore$4$1;
.super Ljava/lang/Object;
.source "HerAddonsStore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerAddonsStore$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerAddonsStore$4;

.field final synthetic val$success:Z


# direct methods
.method constructor <init>(Lher/mod/HerAddonsStore$4;Z)V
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

    iput-object p1, p0, Lher/mod/HerAddonsStore$4$1;->this$0:Lher/mod/HerAddonsStore$4;

    iput-boolean p2, p0, Lher/mod/HerAddonsStore$4$1;->val$success:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lher/mod/HerAddonsStore$4$1;->this$0:Lher/mod/HerAddonsStore$4;

    iget-object v0, v0, Lher/mod/HerAddonsStore$4;->val$statusBtn:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p0, Lher/mod/HerAddonsStore$4$1;->this$0:Lher/mod/HerAddonsStore$4;

    iget-object v0, v0, Lher/mod/HerAddonsStore$4;->val$statusBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lher/mod/HerAddonsStore$4$1;->val$success:Z

    if-eqz v1, :cond_0

    const-string v1, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d \u2713"

    goto :goto_0

    :cond_0
    const-string v1, "\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lher/mod/HerAddonsStore$4$1;->this$0:Lher/mod/HerAddonsStore$4;

    iget-object v0, v0, Lher/mod/HerAddonsStore$4;->val$act:Landroid/app/Activity;

    iget-boolean v1, p0, Lher/mod/HerAddonsStore$4$1;->val$success:Z

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0428\u0440\u0438\u0444\u0442 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lher/mod/HerAddonsStore$4$1;->this$0:Lher/mod/HerAddonsStore$4;

    iget-object v2, v2, Lher/mod/HerAddonsStore$4;->val$item:Lher/mod/HerAddonsStore$AddonEntry;

    iget-object v2, v2, Lher/mod/HerAddonsStore$AddonEntry;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0448\u0440\u0438\u0444\u0442 \u2014 \u043f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0441\u0435\u0442\u044c"

    :goto_1
    nop

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-boolean v0, p0, Lher/mod/HerAddonsStore$4$1;->val$success:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lher/mod/HerAddonsStore$4$1;->this$0:Lher/mod/HerAddonsStore$4;

    iget-object v0, v0, Lher/mod/HerAddonsStore$4;->val$onApplied:Ljava/lang/Runnable;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lher/mod/HerAddonsStore$4$1;->this$0:Lher/mod/HerAddonsStore$4;

    iget-object v0, v0, Lher/mod/HerAddonsStore$4;->val$onApplied:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_2
    return-void
.end method
