.class Lher/mod/HerDialogs$8;
.super Ljava/lang/Object;
.source "HerDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerDialogs;->showStreaksHubDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$chatId:J


# direct methods
.method constructor <init>(Landroid/app/Activity;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerDialogs$8;->val$act:Landroid/app/Activity;

    iput-wide p2, p0, Lher/mod/HerDialogs$8;->val$chatId:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lher/mod/HerDialogs$8;->val$act:Landroid/app/Activity;

    iget-wide v0, p0, Lher/mod/HerDialogs$8;->val$chatId:J

    invoke-static {p1, v0, v1}, Lher/mod/ModStreaksV2;->useFreezeForChat(Landroid/content/Context;J)V

    iget-object p1, p0, Lher/mod/HerDialogs$8;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lher/mod/HerDialogs;->showStreaksHubDialog(Landroid/app/Activity;)V

    return-void
.end method
