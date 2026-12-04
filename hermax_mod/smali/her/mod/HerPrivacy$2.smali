.class Lher/mod/HerPrivacy$2;
.super Ljava/lang/Object;
.source "HerPrivacy.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerPrivacy;->unlockAndOpenVault(Landroid/app/Activity;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$chatsListWidget:Ljava/lang/Object;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerPrivacy$2;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerPrivacy$2;->val$chatsListWidget:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget-object p1, p0, Lher/mod/HerPrivacy$2;->val$act:Landroid/app/Activity;

    new-instance p2, Lher/mod/HerPrivacy$2$1;

    invoke-direct {p2, p0}, Lher/mod/HerPrivacy$2$1;-><init>(Lher/mod/HerPrivacy$2;)V

    const/4 v0, 0x0

    invoke-static {p1, v0, p2}, Lher/mod/HerPrivacy;->showPinSetupOrVerifySheet(Landroid/app/Activity;ZLjava/lang/Runnable;)V

    return-void
.end method
