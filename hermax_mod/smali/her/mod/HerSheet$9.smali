.class Lher/mod/HerSheet$9;
.super Ljava/lang/Object;
.source "HerSheet.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerSheet;->showInputSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lher/mod/HerSheet$OnTextSubmitListener;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$onSubmit:Lher/mod/HerSheet$OnTextSubmitListener;


# direct methods
.method constructor <init>(Lher/mod/HerSheet$OnTextSubmitListener;Landroid/app/Dialog;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerSheet$9;->val$onSubmit:Lher/mod/HerSheet$OnTextSubmitListener;

    iput-object p2, p0, Lher/mod/HerSheet$9;->val$dlg:Landroid/app/Dialog;

    iput-object p3, p0, Lher/mod/HerSheet$9;->val$input:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lher/mod/HerSheet$9;->val$onSubmit:Lher/mod/HerSheet$OnTextSubmitListener;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lher/mod/HerSheet$9;->val$onSubmit:Lher/mod/HerSheet$OnTextSubmitListener;

    iget-object v0, p0, Lher/mod/HerSheet$9;->val$dlg:Landroid/app/Dialog;

    iget-object v1, p0, Lher/mod/HerSheet$9;->val$input:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lher/mod/HerSheet$9;->val$input:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-interface {p1, v0, v1}, Lher/mod/HerSheet$OnTextSubmitListener;->onSubmit(Landroid/app/Dialog;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lher/mod/HerSheet$9;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :goto_1
    return-void
.end method
