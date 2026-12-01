.class Lher/mod/HerBadgesUI$8$1;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerBadgesUI$8;


# direct methods
.method constructor <init>(Lher/mod/HerBadgesUI$8;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$8$1;->this$0:Lher/mod/HerBadgesUI$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lher/mod/HerBadgesUI$8$1;->this$0:Lher/mod/HerBadgesUI$8;

    iget-object v0, v0, Lher/mod/HerBadgesUI$8;->val$syncBtn:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$8$1;->this$0:Lher/mod/HerBadgesUI$8;

    iget-object v0, v0, Lher/mod/HerBadgesUI$8;->val$syncBtn:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041e\u0431\u043b\u0430\u043a\u043e ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lher/mod/HerBadgesUI$8$1;->this$0:Lher/mod/HerBadgesUI$8;

    iget-object v2, v2, Lher/mod/HerBadgesUI$8;->val$act:Landroid/app/Activity;

    invoke-static {v2}, Lher/mod/HerBadgesV3;->getLoadedCloudPeerCount(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$8$1;->this$0:Lher/mod/HerBadgesUI$8;

    iget-object v0, v0, Lher/mod/HerBadgesUI$8;->val$act:Landroid/app/Activity;

    const-string v1, "\u041e\u0431\u043b\u0430\u0447\u043d\u044b\u0435 \u0437\u043d\u0430\u0447\u043a\u0438 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u044b"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lher/mod/HerBadgesUI$8$1;->this$0:Lher/mod/HerBadgesUI$8;

    iget-object v0, v0, Lher/mod/HerBadgesUI$8;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lher/mod/HerBadgesUI;->access$100(Landroid/app/Activity;)V

    return-void
.end method
