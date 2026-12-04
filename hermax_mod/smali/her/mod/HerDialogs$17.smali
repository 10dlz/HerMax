.class Lher/mod/HerDialogs$17;
.super Ljava/lang/Object;
.source "HerDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerDialogs;->showUpdateSheet(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$info:Lher/mod/ModUpdater$UpdateInfo;

.field final synthetic val$onInstallClick:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerDialogs$17;->val$onInstallClick:Ljava/lang/Runnable;

    iput-object p2, p0, Lher/mod/HerDialogs$17;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lher/mod/HerDialogs$17;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lher/mod/HerDialogs$17;->val$onInstallClick:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerDialogs$17;->val$onInstallClick:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    :cond_0
    iget-object p1, p0, Lher/mod/HerDialogs$17;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerDialogs$17;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/HerDialogs$17;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lher/mod/HerDialogs$17;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v0, "https://herstore.pages.dev/#app=hermax"

    :goto_0
    invoke-static {p1, v0}, Lher/mod/ModUpdater;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
