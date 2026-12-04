.class Lher/mod/HerPrivacy$9;
.super Ljava/lang/Object;
.source "HerPrivacy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$optChatsWidget:Ljava/lang/Object;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerPrivacy$9;->val$dlg:Landroid/app/Dialog;

    iput-object p2, p0, Lher/mod/HerPrivacy$9;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lher/mod/HerPrivacy$9;->val$optChatsWidget:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lher/mod/HerPrivacy$9;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerPrivacy$9;->val$act:Landroid/app/Activity;

    new-instance v0, Lher/mod/HerPrivacy$9$1;

    invoke-direct {v0, p0}, Lher/mod/HerPrivacy$9$1;-><init>(Lher/mod/HerPrivacy$9;)V

    const/4 v1, 0x1

    invoke-static {p1, v1, v0}, Lher/mod/HerPrivacy;->showChatPickerSheet(Landroid/app/Activity;ZLjava/lang/Runnable;)V

    return-void
.end method
