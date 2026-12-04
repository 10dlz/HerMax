.class Lher/mod/HerDialogs$18;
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


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerDialogs$18;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lher/mod/HerDialogs$18;->val$act:Landroid/app/Activity;

    const-string v0, "https://herstore.pages.dev/#app=hermax"

    invoke-static {p1, v0}, Lher/mod/ModUpdater;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
