.class Lher/mod/HerPrivacy$8;
.super Ljava/lang/Object;
.source "HerPrivacy.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerPrivacy;->showHiddenVaultSheet(Landroid/app/Activity;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$cid:J

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$optChatsWidget:Ljava/lang/Object;


# direct methods
.method constructor <init>(Landroid/app/Activity;JLandroid/app/Dialog;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerPrivacy$8;->val$act:Landroid/app/Activity;

    iput-wide p2, p0, Lher/mod/HerPrivacy$8;->val$cid:J

    iput-object p4, p0, Lher/mod/HerPrivacy$8;->val$dlg:Landroid/app/Dialog;

    iput-object p5, p0, Lher/mod/HerPrivacy$8;->val$optChatsWidget:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 6

    invoke-static {p1}, Lher/mod/HerMotion;->hapticConfirm(Landroid/view/View;)V

    iget-object v0, p0, Lher/mod/HerPrivacy$8;->val$act:Landroid/app/Activity;

    iget-wide v1, p0, Lher/mod/HerPrivacy$8;->val$cid:J

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lher/mod/HerPrivacy;->setChatHidden(Landroid/content/Context;JZLjava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lher/mod/HerPrivacy$8;->val$act:Landroid/app/Activity;

    const-string v0, "\u0427\u0430\u0442 \u0432\u043e\u0437\u0432\u0440\u0430\u0449\u0451\u043d \u0432 \u043e\u0431\u0449\u0438\u0439 \u0441\u043f\u0438\u0441\u043e\u043a"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p1, p0, Lher/mod/HerPrivacy$8;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerPrivacy$8;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerPrivacy$8;->val$optChatsWidget:Ljava/lang/Object;

    invoke-static {p1, v0}, Lher/mod/HerPrivacy;->showHiddenVaultSheet(Landroid/app/Activity;Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method
