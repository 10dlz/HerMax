.class Lher/mod/HerBadgesUI$6;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->appendSettingsBadgesSection(Landroid/app/Activity;Landroid/widget/LinearLayout;Lher/mod/ModPrefs$Palette;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$activateBtn:Landroid/widget/TextView;

.field final synthetic val$chatIdInput:Landroid/widget/EditText;

.field final synthetic val$codeInput:Landroid/widget/EditText;

.field final synthetic val$pal:Lher/mod/ModPrefs$Palette;

.field final synthetic val$selfId:J

.field final synthetic val$statusLabel:Landroid/widget/TextView;

.field final synthetic val$targetChat:[Z


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/app/Activity;J[ZLandroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Lher/mod/ModPrefs$Palette;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$6;->val$codeInput:Landroid/widget/EditText;

    iput-object p2, p0, Lher/mod/HerBadgesUI$6;->val$act:Landroid/app/Activity;

    iput-wide p3, p0, Lher/mod/HerBadgesUI$6;->val$selfId:J

    iput-object p5, p0, Lher/mod/HerBadgesUI$6;->val$targetChat:[Z

    iput-object p6, p0, Lher/mod/HerBadgesUI$6;->val$chatIdInput:Landroid/widget/EditText;

    iput-object p7, p0, Lher/mod/HerBadgesUI$6;->val$activateBtn:Landroid/widget/TextView;

    iput-object p8, p0, Lher/mod/HerBadgesUI$6;->val$statusLabel:Landroid/widget/TextView;

    iput-object p9, p0, Lher/mod/HerBadgesUI$6;->val$pal:Lher/mod/ModPrefs$Palette;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    iget-object p1, p0, Lher/mod/HerBadgesUI$6;->val$codeInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    const-string v0, ""

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerBadgesUI$6;->val$codeInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object p1, p0, Lher/mod/HerBadgesUI$6;->val$act:Landroid/app/Activity;

    const-string v0, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043a\u043e\u0434 \u0438\u043b\u0438 \u0441\u0441\u044b\u043b\u043a\u0443 \u0437\u043d\u0430\u0447\u043a\u0430"

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1
    iget-wide v3, p0, Lher/mod/HerBadgesUI$6;->val$selfId:J

    iget-object v1, p0, Lher/mod/HerBadgesUI$6;->val$targetChat:[Z

    aget-boolean v1, v1, v2

    if-eqz v1, :cond_4

    iget-object v1, p0, Lher/mod/HerBadgesUI$6;->val$chatIdInput:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v0, p0, Lher/mod/HerBadgesUI$6;->val$chatIdInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :cond_2
    const-wide/16 v3, 0x0

    :try_start_0
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-wide v0, v3

    :goto_1
    cmp-long v3, v0, v3

    if-nez v3, :cond_3

    iget-object p1, p0, Lher/mod/HerBadgesUI$6;->val$act:Landroid/app/Activity;

    const-string v0, "\u0423\u043a\u0430\u0436\u0438\u0442\u0435 \u0447\u0438\u0441\u043b\u043e\u0432\u043e\u0439 ID \u0433\u0440\u0443\u043f\u043f\u044b \u0438\u043b\u0438 \u043a\u0430\u043d\u0430\u043b\u0430 (\u043d\u0430\u043f\u0440. -70...)"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_3
    move-wide v3, v0

    :cond_4
    iget-object v0, p0, Lher/mod/HerBadgesUI$6;->val$activateBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$6;->val$activateBtn:Landroid/widget/TextView;

    const-string v1, "\u0410\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u044f..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$6;->val$statusLabel:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$6;->val$act:Landroid/app/Activity;

    new-instance v1, Lher/mod/HerBadgesUI$6$1;

    invoke-direct {v1, p0}, Lher/mod/HerBadgesUI$6$1;-><init>(Lher/mod/HerBadgesUI$6;)V

    invoke-static {v0, p1, v3, v4, v1}, Lher/mod/HerBadgesV3;->redeemCodeAsync(Landroid/content/Context;Ljava/lang/String;JLher/mod/HerBadgesV3$RedeemCallback;)V

    return-void
.end method
