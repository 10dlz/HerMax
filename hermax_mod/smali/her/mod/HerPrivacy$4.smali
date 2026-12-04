.class Lher/mod/HerPrivacy$4;
.super Ljava/lang/Object;
.source "HerPrivacy.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    iput-object p1, p0, Lher/mod/HerPrivacy$4;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerPrivacy$4;->val$chatsListWidget:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lher/mod/HerPrivacy$4;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lher/mod/HerPrivacy$4;->val$chatsListWidget:Ljava/lang/Object;

    invoke-static {v0, v1}, Lher/mod/HerPrivacy;->showHiddenVaultSheet(Landroid/app/Activity;Ljava/lang/Object;)V

    return-void
.end method
