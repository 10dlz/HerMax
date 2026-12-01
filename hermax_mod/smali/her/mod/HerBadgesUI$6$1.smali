.class Lher/mod/HerBadgesUI$6$1;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Lher/mod/HerBadgesV3$RedeemCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI$6;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerBadgesUI$6;


# direct methods
.method constructor <init>(Lher/mod/HerBadgesUI$6;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$6$1;->this$0:Lher/mod/HerBadgesUI$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lher/mod/HerBadgesV3$RedeemResult;)V
    .locals 5

    iget-object v0, p0, Lher/mod/HerBadgesUI$6$1;->this$0:Lher/mod/HerBadgesUI$6;

    iget-object v0, v0, Lher/mod/HerBadgesUI$6;->val$activateBtn:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$6$1;->this$0:Lher/mod/HerBadgesUI$6;

    iget-object v0, v0, Lher/mod/HerBadgesUI$6;->val$activateBtn:Landroid/widget/TextView;

    const-string v2, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0437\u043d\u0430\u0447\u043e\u043a"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v0, p1, Lher/mod/HerBadgesV3$RedeemResult;->ok:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/HerBadgesUI$6$1;->this$0:Lher/mod/HerBadgesUI$6;

    iget-object v0, v0, Lher/mod/HerBadgesUI$6;->val$codeInput:Landroid/widget/EditText;

    const-string v3, ""

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v0, p1, Lher/mod/HerBadgesV3$RedeemResult;->already:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0417\u043d\u0430\u0447\u043a\u0438 \u0443\u0436\u0435 \u0431\u044b\u043b\u0438 \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u043d\u044b \u043d\u0430 \u044d\u0442\u043e\u043c ID ("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v3, p1, Lher/mod/HerBadgesV3$RedeemResult;->peerId:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0417\u043d\u0430\u0447\u043a\u0438 \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u043d\u044b! \u0412\u044b\u0434\u0430\u043d\u043e: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lher/mod/HerBadgesV3$RedeemResult;->presets:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    iget-object v0, p0, Lher/mod/HerBadgesUI$6$1;->this$0:Lher/mod/HerBadgesUI$6;

    iget-object v0, v0, Lher/mod/HerBadgesUI$6;->val$statusLabel:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$6$1;->this$0:Lher/mod/HerBadgesUI$6;

    iget-object v0, v0, Lher/mod/HerBadgesUI$6;->val$statusLabel:Landroid/widget/TextView;

    iget-object v3, p0, Lher/mod/HerBadgesUI$6$1;->this$0:Lher/mod/HerBadgesUI$6;

    iget-object v3, v3, Lher/mod/HerBadgesUI$6;->val$pal:Lher/mod/ModPrefs$Palette;

    iget v3, v3, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$6$1;->this$0:Lher/mod/HerBadgesUI$6;

    iget-object v0, v0, Lher/mod/HerBadgesUI$6;->val$statusLabel:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$6$1;->this$0:Lher/mod/HerBadgesUI$6;

    iget-object v0, v0, Lher/mod/HerBadgesUI$6;->val$act:Landroid/app/Activity;

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p1, p0, Lher/mod/HerBadgesUI$6$1;->this$0:Lher/mod/HerBadgesUI$6;

    iget-object p1, p1, Lher/mod/HerBadgesUI$6;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lher/mod/HerBadgesUI;->access$100(Landroid/app/Activity;)V

    goto :goto_2

    :cond_1
    iget-object v0, p1, Lher/mod/HerBadgesV3$RedeemResult;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object p1, p1, Lher/mod/HerBadgesV3$RedeemResult;->message:Ljava/lang/String;

    goto :goto_1

    :cond_2
    const-string p1, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u0438"

    :goto_1
    iget-object v0, p0, Lher/mod/HerBadgesUI$6$1;->this$0:Lher/mod/HerBadgesUI$6;

    iget-object v0, v0, Lher/mod/HerBadgesUI$6;->val$statusLabel:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$6$1;->this$0:Lher/mod/HerBadgesUI$6;

    iget-object v0, v0, Lher/mod/HerBadgesUI$6;->val$statusLabel:Landroid/widget/TextView;

    const v3, -0x9495

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$6$1;->this$0:Lher/mod/HerBadgesUI$6;

    iget-object v0, v0, Lher/mod/HerBadgesUI$6;->val$statusLabel:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$6$1;->this$0:Lher/mod/HerBadgesUI$6;

    iget-object v0, v0, Lher/mod/HerBadgesUI$6;->val$act:Landroid/app/Activity;

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_2
    return-void
.end method
