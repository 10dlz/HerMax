.class Lher/mod/HerSceneFX$14;
.super Ljava/lang/Object;
.source "HerSceneFX.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerSceneFX;->showGlowSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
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
.method constructor <init>(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerSceneFX$14;->val$dlg:Landroid/app/Dialog;

    iput-object p2, p0, Lher/mod/HerSceneFX$14;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lher/mod/HerSceneFX$14;->val$onChanged:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lher/mod/HerSceneFX$14;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerSceneFX$14;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerSceneFX$14;->val$onChanged:Ljava/lang/Runnable;

    invoke-static {p1, v0}, Lher/mod/HerLayoutEditor;->show(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method
