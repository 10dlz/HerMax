.class Lher/mod/HerBadgesUI$16;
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

.field final synthetic val$codeInput:Landroid/widget/EditText;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$peerIdInput:Landroid/widget/EditText;

.field final synthetic val$previewBox:Landroid/widget/LinearLayout;

.field final synthetic val$redeemBtn:Landroid/widget/TextView;

.field final synthetic val$targetIdHolder:[J

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(Landroid/widget/EditText;[JLandroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/app/Activity;Lher/mod/HerTheme;Landroid/widget/TextView;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$16;->val$codeInput:Landroid/widget/EditText;

    iput-object p2, p0, Lher/mod/HerBadgesUI$16;->val$targetIdHolder:[J

    iput-object p3, p0, Lher/mod/HerBadgesUI$16;->val$peerIdInput:Landroid/widget/EditText;

    iput-object p4, p0, Lher/mod/HerBadgesUI$16;->val$previewBox:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lher/mod/HerBadgesUI$16;->val$act:Landroid/app/Activity;

    iput-object p6, p0, Lher/mod/HerBadgesUI$16;->val$theme:Lher/mod/HerTheme;

    iput-object p7, p0, Lher/mod/HerBadgesUI$16;->val$redeemBtn:Landroid/widget/TextView;

    iput-object p8, p0, Lher/mod/HerBadgesUI$16;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$16;->val$codeInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    const-string v0, ""

    if-nez p1, :cond_0

    move-object v2, v0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lher/mod/HerBadgesUI$16;->val$codeInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    move-object v2, p1

    :goto_0
    iget-object p1, p0, Lher/mod/HerBadgesUI$16;->val$targetIdHolder:[J

    const/4 v1, 0x0

    aget-wide v3, p1, v1

    :try_start_0
    iget-object p1, p0, Lher/mod/HerBadgesUI$16;->val$peerIdInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-nez p1, :cond_1

    :goto_1
    goto :goto_2

    :cond_1
    iget-object p1, p0, Lher/mod/HerBadgesUI$16;->val$peerIdInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :goto_2
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    :cond_2
    :goto_3
    nop

    const-wide/16 v5, 0x0

    cmp-long p1, v3, v5

    if-gez p1, :cond_3

    const-string p1, "chat"

    goto :goto_4

    :cond_3
    const-string p1, "user"

    :goto_4
    move-object v5, p1

    iget-object p1, p0, Lher/mod/HerBadgesUI$16;->val$previewBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$16;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerBadgesUI$16;->val$previewBox:Landroid/widget/LinearLayout;

    iget-object v6, p0, Lher/mod/HerBadgesUI$16;->val$theme:Lher/mod/HerTheme;

    const-string v7, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u0443\u0435\u043c \u043a\u043e\u0434..."

    invoke-static {p1, v0, v6, v7}, Lher/mod/HerBadgesUI;->-$$Nest$smrenderInspectLoading(Landroid/content/Context;Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$16;->val$redeemBtn:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v1, p0, Lher/mod/HerBadgesUI$16;->val$act:Landroid/app/Activity;

    new-instance v6, Lher/mod/HerBadgesUI$16$1;

    invoke-direct {v6, p0}, Lher/mod/HerBadgesUI$16$1;-><init>(Lher/mod/HerBadgesUI$16;)V

    invoke-static/range {v1 .. v6}, Lher/mod/HerBadgesV3;->redeemCodeAsync(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;Lher/mod/HerBadgesV3$RedeemCallback;)V

    return-void
.end method
