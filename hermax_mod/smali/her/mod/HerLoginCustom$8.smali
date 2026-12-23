.class Lher/mod/HerLoginCustom$8;
.super Ljava/lang/Object;
.source "HerLoginCustom.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerLoginCustom;->showLoginCustomSheet(Landroid/app/Activity;Landroid/widget/FrameLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$host:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Landroid/app/Activity;Landroid/widget/FrameLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerLoginCustom$8;->val$dlg:Landroid/app/Dialog;

    iput-object p2, p0, Lher/mod/HerLoginCustom$8;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lher/mod/HerLoginCustom$8;->val$host:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lher/mod/HerLoginCustom$8;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerLoginCustom$8;->val$act:Landroid/app/Activity;

    new-instance v0, Lher/mod/HerLoginCustom$8$1;

    invoke-direct {v0, p0}, Lher/mod/HerLoginCustom$8$1;-><init>(Lher/mod/HerLoginCustom$8;)V

    invoke-static {p1, v0}, Lher/mod/HerAppIcons;->showIconPickerSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method
