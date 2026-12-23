.class Lher/mod/HerPrivacy$6;
.super Ljava/lang/Object;
.source "HerPrivacy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerPrivacy;->showPinSetupOrVerifySheet(Landroid/app/Activity;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$entered:Ljava/lang/StringBuilder;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$onUnlocked:Ljava/lang/Runnable;

.field final synthetic val$refreshDots:Ljava/lang/Runnable;

.field final synthetic val$setupMode:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/lang/Runnable;ZLandroid/app/Activity;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerPrivacy$6;->val$key:Ljava/lang/String;

    iput-object p2, p0, Lher/mod/HerPrivacy$6;->val$entered:Ljava/lang/StringBuilder;

    iput-object p3, p0, Lher/mod/HerPrivacy$6;->val$refreshDots:Ljava/lang/Runnable;

    iput-boolean p4, p0, Lher/mod/HerPrivacy$6;->val$setupMode:Z

    iput-object p5, p0, Lher/mod/HerPrivacy$6;->val$act:Landroid/app/Activity;

    iput-object p6, p0, Lher/mod/HerPrivacy$6;->val$dlg:Landroid/app/Dialog;

    iput-object p7, p0, Lher/mod/HerPrivacy$6;->val$onUnlocked:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    invoke-static {p1}, Lher/mod/HerMotion;->hapticConfirm(Landroid/view/View;)V

    const-string p1, "\u232b"

    iget-object v0, p0, Lher/mod/HerPrivacy$6;->val$key:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$entered:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_0

    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$entered:Ljava/lang/StringBuilder;

    iget-object v0, p0, Lher/mod/HerPrivacy$6;->val$entered:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    :cond_0
    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$refreshDots:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_1
    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$entered:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    const/4 v0, 0x4

    if-lt p1, v0, :cond_2

    return-void

    :cond_2
    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$entered:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lher/mod/HerPrivacy$6;->val$key:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$refreshDots:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$entered:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-ne p1, v0, :cond_5

    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$entered:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lher/mod/HerPrivacy;->-$$Nest$smsha256(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-boolean v0, p0, Lher/mod/HerPrivacy$6;->val$setupMode:Z

    const-string v1, "vault_pin_sha256"

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lher/mod/HerPrivacy$6;->val$act:Landroid/app/Activity;

    invoke-static {v0, v1, p1}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$act:Landroid/app/Activity;

    const-string v0, "PIN-\u043a\u043e\u0434 \u0421\u0435\u0439\u0444\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d"

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$onUnlocked:Ljava/lang/Runnable;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$onUnlocked:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lher/mod/HerPrivacy$6;->val$act:Landroid/app/Activity;

    const-string v3, ""

    invoke-static {v0, v1, v3}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$onUnlocked:Ljava/lang/Runnable;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$onUnlocked:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_4
    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$entered:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$refreshDots:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    iget-object p1, p0, Lher/mod/HerPrivacy$6;->val$act:Landroid/app/Activity;

    const-string v0, "\u041d\u0435\u0432\u0435\u0440\u043d\u044b\u0439 PIN-\u043a\u043e\u0434"

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_5
    :goto_0
    return-void
.end method
