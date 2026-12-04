.class Lher/mod/HerPrivacy$3$1;
.super Ljava/lang/Object;
.source "HerPrivacy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerPrivacy$3;->onAuthenticationError(ILjava/lang/CharSequence;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerPrivacy$3;


# direct methods
.method constructor <init>(Lher/mod/HerPrivacy$3;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerPrivacy$3$1;->this$0:Lher/mod/HerPrivacy$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lher/mod/HerPrivacy$3$1;->this$0:Lher/mod/HerPrivacy$3;

    iget-object v0, v0, Lher/mod/HerPrivacy$3;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lher/mod/HerPrivacy$3$1;->this$0:Lher/mod/HerPrivacy$3;

    iget-object v1, v1, Lher/mod/HerPrivacy$3;->val$chatsListWidget:Ljava/lang/Object;

    invoke-static {v0, v1}, Lher/mod/HerPrivacy;->showHiddenVaultSheet(Landroid/app/Activity;Ljava/lang/Object;)V

    return-void
.end method
