.class public final synthetic Lher/mod/ModUpdater$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lher/mod/ModUpdater$UpdateInfo;

.field public final synthetic f$2:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda5;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda5;->f$1:Lher/mod/ModUpdater$UpdateInfo;

    iput-object p3, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda5;->f$2:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda5;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda5;->f$1:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v2, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda5;->f$2:Landroid/app/AlertDialog;

    invoke-static {v0, v1, v2, p1}, Lher/mod/ModUpdater;->lambda$showUpdateDialog$5(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method
