.class Lher/mod/HerBadgesV3$3$1;
.super Ljava/lang/Object;
.source "HerBadgesV3.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesV3$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerBadgesV3$3;

.field final synthetic val$res:Lher/mod/HerBadgesV3$RedeemResult;


# direct methods
.method constructor <init>(Lher/mod/HerBadgesV3$3;Lher/mod/HerBadgesV3$RedeemResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesV3$3$1;->this$0:Lher/mod/HerBadgesV3$3;

    iput-object p2, p0, Lher/mod/HerBadgesV3$3$1;->val$res:Lher/mod/HerBadgesV3$RedeemResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lher/mod/HerBadgesV3$3$1;->this$0:Lher/mod/HerBadgesV3$3;

    iget-object v0, v0, Lher/mod/HerBadgesV3$3;->val$cb:Lher/mod/HerBadgesV3$RedeemCallback;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/HerBadgesV3$3$1;->this$0:Lher/mod/HerBadgesV3$3;

    iget-object v0, v0, Lher/mod/HerBadgesV3$3;->val$cb:Lher/mod/HerBadgesV3$RedeemCallback;

    iget-object v1, p0, Lher/mod/HerBadgesV3$3$1;->val$res:Lher/mod/HerBadgesV3$RedeemResult;

    invoke-interface {v0, v1}, Lher/mod/HerBadgesV3$RedeemCallback;->onResult(Lher/mod/HerBadgesV3$RedeemResult;)V

    :cond_0
    return-void
.end method
