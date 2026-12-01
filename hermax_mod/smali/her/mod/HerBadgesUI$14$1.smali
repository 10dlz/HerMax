.class Lher/mod/HerBadgesUI$14$1;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Lher/mod/HerBadgesV3$RedeemCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI$14;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerBadgesUI$14;


# direct methods
.method constructor <init>(Lher/mod/HerBadgesUI$14;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$14$1;->this$0:Lher/mod/HerBadgesUI$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lher/mod/HerBadgesV3$RedeemResult;)V
    .locals 5

    iget-object v0, p0, Lher/mod/HerBadgesUI$14$1;->this$0:Lher/mod/HerBadgesUI$14;

    iget-object v0, v0, Lher/mod/HerBadgesUI$14;->val$activateBtn:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$14$1;->this$0:Lher/mod/HerBadgesUI$14;

    iget-object v0, v0, Lher/mod/HerBadgesUI$14;->val$activateBtn:Landroid/widget/TextView;

    const-string v2, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v0, p1, Lher/mod/HerBadgesV3$RedeemResult;->ok:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/HerBadgesUI$14$1;->this$0:Lher/mod/HerBadgesUI$14;

    iget-object v0, v0, Lher/mod/HerBadgesUI$14;->val$act:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0417\u043d\u0430\u0447\u043a\u0438 \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u043d\u044b \u0434\u043b\u044f ID "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p1, Lher/mod/HerBadgesV3$RedeemResult;->peerId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "!"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p1, p0, Lher/mod/HerBadgesUI$14$1;->this$0:Lher/mod/HerBadgesUI$14;

    iget-object p1, p1, Lher/mod/HerBadgesUI$14;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lher/mod/HerBadgesUI$14$1;->this$0:Lher/mod/HerBadgesUI$14;

    iget-object v0, v0, Lher/mod/HerBadgesUI$14;->val$infoTv:Landroid/widget/TextView;

    iget-object v1, p1, Lher/mod/HerBadgesV3$RedeemResult;->message:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object p1, p1, Lher/mod/HerBadgesV3$RedeemResult;->message:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string p1, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u0438"

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$14$1;->this$0:Lher/mod/HerBadgesUI$14;

    iget-object p1, p1, Lher/mod/HerBadgesUI$14;->val$infoTv:Landroid/widget/TextView;

    const v0, -0x9495

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_1
    return-void
.end method
