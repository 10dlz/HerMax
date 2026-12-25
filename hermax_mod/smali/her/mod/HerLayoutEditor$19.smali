.class Lher/mod/HerLayoutEditor$19;
.super Ljava/lang/Object;
.source "HerLayoutEditor.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerLayoutEditor;->show(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$onChanged:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerLayoutEditor$19;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerLayoutEditor$19;->val$dlg:Landroid/app/Dialog;

    iput-object p3, p0, Lher/mod/HerLayoutEditor$19;->val$onChanged:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lher/mod/HerLayoutEditor$19;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lher/mod/HerLayoutEditor;->resetAll(Landroid/content/Context;)V

    iget-object p1, p0, Lher/mod/HerLayoutEditor$19;->val$act:Landroid/app/Activity;

    const-string v0, "\u0420\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u0441\u0431\u0440\u043e\u0448\u0435\u043d\u0430"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p1, p0, Lher/mod/HerLayoutEditor$19;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerLayoutEditor$19;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerLayoutEditor$19;->val$onChanged:Ljava/lang/Runnable;

    invoke-static {p1, v0}, Lher/mod/HerLayoutEditor;->show(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method
