.class public final synthetic Lher/mod/SettingsActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lher/mod/SettingsActivity;

.field public final synthetic f$1:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lher/mod/SettingsActivity;Landroid/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda1;->f$0:Lher/mod/SettingsActivity;

    iput-object p2, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda1;->f$1:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda1;->f$0:Lher/mod/SettingsActivity;

    iget-object v1, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda1;->f$1:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1, p1}, Lher/mod/SettingsActivity;->lambda$showRollbackDialog$47$her-mod-SettingsActivity(Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method
