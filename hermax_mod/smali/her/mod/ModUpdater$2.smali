.class Lher/mod/ModUpdater$2;
.super Ljava/lang/Object;
.source "ModUpdater.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModUpdater;->showUpdateModal(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$info:Lher/mod/ModUpdater$UpdateInfo;


# direct methods
.method constructor <init>(Lher/mod/ModUpdater$UpdateInfo;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/ModUpdater$2;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iput-object p2, p0, Lher/mod/ModUpdater$2;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 3

    const/4 p1, 0x0

    invoke-static {p1}, Lher/mod/ModUpdater;->-$$Nest$sfputdialogShowing(Z)V

    iget-object p1, p0, Lher/mod/ModUpdater$2;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-boolean p1, p1, Lher/mod/ModUpdater$UpdateInfo;->force:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lher/mod/ModUpdater$2;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/ModUpdater$2;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget v0, v0, Lher/mod/ModUpdater$UpdateInfo;->modVersionCode:I

    const-string v1, "update_dismissed_code"

    invoke-static {p1, v1, v0}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    iget-object p1, p0, Lher/mod/ModUpdater$2;->val$act:Landroid/app/Activity;

    const-string v0, "update_dismissed_ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {p1, v0, v1, v2}, Lher/mod/ModPrefs;->putLong(Landroid/content/Context;Ljava/lang/String;J)V

    :cond_0
    return-void
.end method
