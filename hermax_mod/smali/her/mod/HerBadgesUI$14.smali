.class Lher/mod/HerBadgesUI$14;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->showRedeemModal(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$activateBtn:Landroid/widget/TextView;

.field final synthetic val$chatEt:Landroid/widget/EditText;

.field final synthetic val$codeEt:Landroid/widget/EditText;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$infoTv:Landroid/widget/TextView;

.field final synthetic val$prefillPeerId:J

.field final synthetic val$selfId:J

.field final synthetic val$targetChat:[Z


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/app/Activity;J[ZJLandroid/widget/EditText;Landroid/widget/TextView;Landroid/app/AlertDialog;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$14;->val$codeEt:Landroid/widget/EditText;

    iput-object p2, p0, Lher/mod/HerBadgesUI$14;->val$act:Landroid/app/Activity;

    iput-wide p3, p0, Lher/mod/HerBadgesUI$14;->val$prefillPeerId:J

    iput-object p5, p0, Lher/mod/HerBadgesUI$14;->val$targetChat:[Z

    iput-wide p6, p0, Lher/mod/HerBadgesUI$14;->val$selfId:J

    iput-object p8, p0, Lher/mod/HerBadgesUI$14;->val$chatEt:Landroid/widget/EditText;

    iput-object p9, p0, Lher/mod/HerBadgesUI$14;->val$activateBtn:Landroid/widget/TextView;

    iput-object p10, p0, Lher/mod/HerBadgesUI$14;->val$dlg:Landroid/app/AlertDialog;

    iput-object p11, p0, Lher/mod/HerBadgesUI$14;->val$infoTv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    iget-object p1, p0, Lher/mod/HerBadgesUI$14;->val$codeEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerBadgesUI$14;->val$codeEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lher/mod/HerBadgesUI$14;->val$act:Landroid/app/Activity;

    const-string v0, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043a\u043e\u0434"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1
    iget-wide v2, p0, Lher/mod/HerBadgesUI$14;->val$prefillPeerId:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_2

    iget-object v0, p0, Lher/mod/HerBadgesUI$14;->val$targetChat:[Z

    aget-boolean v0, v0, v1

    if-nez v0, :cond_2

    iget-wide v2, p0, Lher/mod/HerBadgesUI$14;->val$prefillPeerId:J

    goto :goto_1

    :cond_2
    iget-wide v2, p0, Lher/mod/HerBadgesUI$14;->val$selfId:J

    :goto_1
    iget-object v0, p0, Lher/mod/HerBadgesUI$14;->val$targetChat:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_3

    :try_start_0
    iget-object v0, p0, Lher/mod/HerBadgesUI$14;->val$chatEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-wide v2, v4

    :goto_2
    cmp-long v0, v2, v4

    if-nez v0, :cond_3

    iget-object p1, p0, Lher/mod/HerBadgesUI$14;->val$act:Landroid/app/Activity;

    const-string v0, "\u0423\u043a\u0430\u0436\u0438\u0442\u0435 ID \u0433\u0440\u0443\u043f\u043f\u044b \u0438\u043b\u0438 \u043a\u0430\u043d\u0430\u043b\u0430"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_3
    iget-object v0, p0, Lher/mod/HerBadgesUI$14;->val$activateBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$14;->val$activateBtn:Landroid/widget/TextView;

    const-string v1, "\u0410\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u044f..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$14;->val$act:Landroid/app/Activity;

    new-instance v1, Lher/mod/HerBadgesUI$14$1;

    invoke-direct {v1, p0}, Lher/mod/HerBadgesUI$14$1;-><init>(Lher/mod/HerBadgesUI$14;)V

    invoke-static {v0, p1, v2, v3, v1}, Lher/mod/HerBadgesV3;->redeemCodeAsync(Landroid/content/Context;Ljava/lang/String;JLher/mod/HerBadgesV3$RedeemCallback;)V

    return-void
.end method
