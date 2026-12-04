.class Lher/mod/HerPrivacy$3;
.super Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;
.source "HerPrivacy.java"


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

    iput-object p1, p0, Lher/mod/HerPrivacy$3;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerPrivacy$3;->val$chatsListWidget:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAuthenticationError(ILjava/lang/CharSequence;)V
    .locals 1

    const/16 p2, 0xa

    if-eq p1, p2, :cond_0

    iget-object p1, p0, Lher/mod/HerPrivacy$3;->val$act:Landroid/app/Activity;

    new-instance p2, Lher/mod/HerPrivacy$3$1;

    invoke-direct {p2, p0}, Lher/mod/HerPrivacy$3$1;-><init>(Lher/mod/HerPrivacy$3;)V

    const/4 v0, 0x0

    invoke-static {p1, v0, p2}, Lher/mod/HerPrivacy;->showPinSetupOrVerifySheet(Landroid/app/Activity;ZLjava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onAuthenticationSucceeded(Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;)V
    .locals 1

    iget-object p1, p0, Lher/mod/HerPrivacy$3;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerPrivacy$3;->val$chatsListWidget:Ljava/lang/Object;

    invoke-static {p1, v0}, Lher/mod/HerPrivacy;->showHiddenVaultSheet(Landroid/app/Activity;Ljava/lang/Object;)V

    return-void
.end method
