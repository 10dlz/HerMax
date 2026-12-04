.class Lher/mod/ModUpdater$3;
.super Ljava/lang/Object;
.source "ModUpdater.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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
.method constructor <init>(Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/ModUpdater$3;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/ModUpdater$3;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lher/mod/ModUpdater$3;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/ModUpdater$3;->val$info:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v0, v0, Lher/mod/ModUpdater$UpdateInfo;->pageUrl:Ljava/lang/String;

    invoke-static {p1, v0}, Lher/mod/ModUpdater;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
