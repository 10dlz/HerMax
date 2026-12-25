.class Lher/mod/HerBadgesUI$16$1;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Lher/mod/HerBadgesV3$RedeemCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI$16;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerBadgesUI$16;


# direct methods
.method constructor <init>(Lher/mod/HerBadgesUI$16;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$16$1;->this$0:Lher/mod/HerBadgesUI$16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lher/mod/HerBadgesV3$RedeemResult;)V
    .locals 3

    iget-object v0, p0, Lher/mod/HerBadgesUI$16$1;->this$0:Lher/mod/HerBadgesUI$16;

    iget-object v0, v0, Lher/mod/HerBadgesUI$16;->val$redeemBtn:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-boolean v0, p1, Lher/mod/HerBadgesV3$RedeemResult;->ok:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/HerBadgesUI$16$1;->this$0:Lher/mod/HerBadgesUI$16;

    iget-object v0, v0, Lher/mod/HerBadgesUI$16;->val$act:Landroid/app/Activity;

    iget-boolean p1, p1, Lher/mod/HerBadgesV3$RedeemResult;->already:Z

    if-eqz p1, :cond_0

    const-string p1, "\u041a\u043e\u0434 \u0443\u0436\u0435 \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u043d"

    goto :goto_0

    :cond_0
    const-string p1, "\u0417\u043d\u0430\u0447\u043e\u043a \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u043d!"

    :goto_0
    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p1, p0, Lher/mod/HerBadgesUI$16$1;->this$0:Lher/mod/HerBadgesUI$16;

    iget-object p1, p1, Lher/mod/HerBadgesUI$16;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lher/mod/HerBadgesUI$16$1;->this$0:Lher/mod/HerBadgesUI$16;

    iget-object v0, v0, Lher/mod/HerBadgesUI$16;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lher/mod/HerBadgesUI$16$1;->this$0:Lher/mod/HerBadgesUI$16;

    iget-object v1, v1, Lher/mod/HerBadgesUI$16;->val$previewBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lher/mod/HerBadgesUI$16$1;->this$0:Lher/mod/HerBadgesUI$16;

    iget-object v2, v2, Lher/mod/HerBadgesUI$16;->val$theme:Lher/mod/HerTheme;

    iget-object p1, p1, Lher/mod/HerBadgesV3$RedeemResult;->message:Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lher/mod/HerBadgesUI;->-$$Nest$smrenderInspectError(Landroid/content/Context;Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
