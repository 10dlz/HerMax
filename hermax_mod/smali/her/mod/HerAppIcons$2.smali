.class Lher/mod/HerAppIcons$2;
.super Ljava/lang/Object;
.source "HerAppIcons.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerAppIcons;->showIconPickerSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$onChanged:Ljava/lang/Runnable;

.field final synthetic val$opt:Lher/mod/HerAppIcons$IconOption;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lher/mod/HerAppIcons$IconOption;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerAppIcons$2;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerAppIcons$2;->val$opt:Lher/mod/HerAppIcons$IconOption;

    iput-object p3, p0, Lher/mod/HerAppIcons$2;->val$dlg:Landroid/app/Dialog;

    iput-object p4, p0, Lher/mod/HerAppIcons$2;->val$onChanged:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    invoke-static {p1}, Lher/mod/HerMotion;->hapticConfirm(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerAppIcons$2;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerAppIcons$2;->val$opt:Lher/mod/HerAppIcons$IconOption;

    iget-object v0, v0, Lher/mod/HerAppIcons$IconOption;->key:Ljava/lang/String;

    invoke-static {p1, v0}, Lher/mod/HerAppIcons;->applyIcon(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerAppIcons$2;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerAppIcons$2;->val$onChanged:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerAppIcons$2;->val$onChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
