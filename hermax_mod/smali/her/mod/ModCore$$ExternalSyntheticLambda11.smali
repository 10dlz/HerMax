.class public final synthetic Lher/mod/ModCore$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/AlertDialog;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Landroid/app/AlertDialog;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModCore$$ExternalSyntheticLambda11;->f$0:Landroid/app/AlertDialog;

    iput-object p2, p0, Lher/mod/ModCore$$ExternalSyntheticLambda11;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lher/mod/ModCore$$ExternalSyntheticLambda11;->f$0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lher/mod/ModCore$$ExternalSyntheticLambda11;->f$1:Ljava/lang/Runnable;

    invoke-static {v0, v1, p1}, Lher/mod/ModCore;->lambda$showCallConfirmDialog$10(Landroid/app/AlertDialog;Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method
