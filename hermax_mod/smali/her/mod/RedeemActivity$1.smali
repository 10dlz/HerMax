.class Lher/mod/RedeemActivity$1;
.super Ljava/lang/Object;
.source "RedeemActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/RedeemActivity;->handleIntent(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/RedeemActivity;


# direct methods
.method constructor <init>(Lher/mod/RedeemActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/RedeemActivity$1;->this$0:Lher/mod/RedeemActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lher/mod/RedeemActivity$1;->this$0:Lher/mod/RedeemActivity;

    invoke-virtual {v0}, Lher/mod/RedeemActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lher/mod/RedeemActivity$1;->this$0:Lher/mod/RedeemActivity;

    invoke-virtual {v0}, Lher/mod/RedeemActivity;->finish()V

    :cond_0
    return-void
.end method
