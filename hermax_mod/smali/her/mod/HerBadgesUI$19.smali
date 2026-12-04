.class Lher/mod/HerBadgesUI$19;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->showCreatorGrantSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$idInput:Landroid/widget/EditText;

.field final synthetic val$masks:[I

.field final synthetic val$onDone:Ljava/lang/Runnable;

.field final synthetic val$selIdx:[I


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/app/Activity;[I[ILjava/lang/Runnable;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$19;->val$idInput:Landroid/widget/EditText;

    iput-object p2, p0, Lher/mod/HerBadgesUI$19;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lher/mod/HerBadgesUI$19;->val$masks:[I

    iput-object p4, p0, Lher/mod/HerBadgesUI$19;->val$selIdx:[I

    iput-object p5, p0, Lher/mod/HerBadgesUI$19;->val$onDone:Ljava/lang/Runnable;

    iput-object p6, p0, Lher/mod/HerBadgesUI$19;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const/4 p1, 0x0

    :try_start_0
    iget-object v0, p0, Lher/mod/HerBadgesUI$19;->val$idInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    iget-object v2, p0, Lher/mod/HerBadgesUI$19;->val$act:Landroid/app/Activity;

    iget-object v3, p0, Lher/mod/HerBadgesUI$19;->val$masks:[I

    iget-object v4, p0, Lher/mod/HerBadgesUI$19;->val$selIdx:[I

    aget v4, v4, p1

    aget v3, v3, v4

    new-instance v4, Lher/mod/HerBadgesUI$19$1;

    invoke-direct {v4, p0}, Lher/mod/HerBadgesUI$19$1;-><init>(Lher/mod/HerBadgesUI$19;)V

    invoke-static {v2, v0, v1, v3, v4}, Lher/mod/ModCloud;->pushOwnerGrantAsync(Landroid/content/Context;JILjava/lang/Runnable;)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$19;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    iget-object v0, p0, Lher/mod/HerBadgesUI$19;->val$act:Landroid/app/Activity;

    const-string v1, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043a\u043e\u0440\u0440\u0435\u043a\u0442\u043d\u044b\u0439 MAX ID"

    invoke-static {v0, v1, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
