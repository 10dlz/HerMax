.class Lher/mod/HerDialogs$4;
.super Ljava/lang/Object;
.source "HerDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerDialogs;->showStreakInfoSheet(Landroid/app/Activity;JLjava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$freezes:I

.field final synthetic val$onRefresh:Ljava/lang/Runnable;

.field final synthetic val$peerId:J

.field final synthetic val$raw:I


# direct methods
.method constructor <init>(IILandroid/app/Activity;JLjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lher/mod/HerDialogs$4;->val$freezes:I

    iput p2, p0, Lher/mod/HerDialogs$4;->val$raw:I

    iput-object p3, p0, Lher/mod/HerDialogs$4;->val$act:Landroid/app/Activity;

    iput-wide p4, p0, Lher/mod/HerDialogs$4;->val$peerId:J

    iput-object p6, p0, Lher/mod/HerDialogs$4;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget p1, p0, Lher/mod/HerDialogs$4;->val$freezes:I

    if-lez p1, :cond_0

    iget p1, p0, Lher/mod/HerDialogs$4;->val$raw:I

    if-lez p1, :cond_0

    iget-object p1, p0, Lher/mod/HerDialogs$4;->val$act:Landroid/app/Activity;

    iget-wide v0, p0, Lher/mod/HerDialogs$4;->val$peerId:J

    invoke-static {p1, v0, v1}, Lher/mod/ModStreaksV2;->useFreezeForChat(Landroid/content/Context;J)V

    iget-object p1, p0, Lher/mod/HerDialogs$4;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lher/mod/HerDialogs$4;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lher/mod/HerDialogs$4;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lher/mod/HerDialogs;->showStreaksHubDialog(Landroid/app/Activity;)V

    :cond_1
    :goto_0
    return-void
.end method
