.class Lher/mod/ModUpdater$4;
.super Ljava/lang/Object;
.source "ModUpdater.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModUpdater;->showUpdateModal(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$downloading:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$info:Lher/mod/ModUpdater$UpdateInfo;

.field final synthetic val$installBtn:Landroid/widget/TextView;

.field final synthetic val$m3Spin:Landroid/view/View;

.field final synthetic val$pb:Landroid/widget/ProgressBar;

.field final synthetic val$progRow:Landroid/widget/LinearLayout;

.field final synthetic val$progTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/ModUpdater$4;->val$downloading:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lher/mod/ModUpdater$4;->val$installBtn:Landroid/widget/TextView;

    iput-object p3, p0, Lher/mod/ModUpdater$4;->val$pb:Landroid/widget/ProgressBar;

    iput-object p4, p0, Lher/mod/ModUpdater$4;->val$m3Spin:Landroid/view/View;

    iput-object p5, p0, Lher/mod/ModUpdater$4;->val$progRow:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lher/mod/ModUpdater$4;->val$progTv:Landroid/widget/TextView;

    iput-object p7, p0, Lher/mod/ModUpdater$4;->val$act:Landroid/app/Activity;

    iput-object p8, p0, Lher/mod/ModUpdater$4;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iput-object p9, p0, Lher/mod/ModUpdater$4;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    iget-object p1, p0, Lher/mod/ModUpdater$4;->val$downloading:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lher/mod/ModUpdater$4;->val$installBtn:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object p1, p0, Lher/mod/ModUpdater$4;->val$pb:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    iget-object p1, p0, Lher/mod/ModUpdater$4;->val$m3Spin:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lher/mod/ModUpdater$4;->val$progRow:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lher/mod/ModUpdater$4;->val$progTv:Landroid/widget/TextView;

    const-string v0, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438..."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lher/mod/ModUpdater$4;->val$act:Landroid/app/Activity;

    iget-object v2, p0, Lher/mod/ModUpdater$4;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v3, p0, Lher/mod/ModUpdater$4;->val$pb:Landroid/widget/ProgressBar;

    iget-object v4, p0, Lher/mod/ModUpdater$4;->val$progTv:Landroid/widget/TextView;

    iget-object v5, p0, Lher/mod/ModUpdater$4;->val$m3Spin:Landroid/view/View;

    iget-object v6, p0, Lher/mod/ModUpdater$4;->val$downloading:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v7, p0, Lher/mod/ModUpdater$4;->val$dlg:Landroid/app/Dialog;

    iget-object v8, p0, Lher/mod/ModUpdater$4;->val$installBtn:Landroid/widget/TextView;

    invoke-static/range {v1 .. v8}, Lher/mod/ModUpdater;->-$$Nest$smdownloadAndInstall(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/view/View;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Dialog;Landroid/widget/TextView;)V

    return-void
.end method
