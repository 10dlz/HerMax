.class Lher/mod/HerSheet$10;
.super Ljava/lang/Object;
.source "HerSheet.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerSheet;->showBottomListSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$idx:I

.field final synthetic val$onPick:Lher/mod/HerSheet$OnPickListener;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Lher/mod/HerSheet$OnPickListener;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerSheet$10;->val$dlg:Landroid/app/Dialog;

    iput-object p2, p0, Lher/mod/HerSheet$10;->val$onPick:Lher/mod/HerSheet$OnPickListener;

    iput p3, p0, Lher/mod/HerSheet$10;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerSheet$10;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerSheet$10;->val$onPick:Lher/mod/HerSheet$OnPickListener;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerSheet$10;->val$onPick:Lher/mod/HerSheet$OnPickListener;

    iget v0, p0, Lher/mod/HerSheet$10;->val$idx:I

    invoke-interface {p1, v0}, Lher/mod/HerSheet$OnPickListener;->onPick(I)V

    :cond_0
    return-void
.end method
