.class Lher/mod/HerBadgesV3$3;
.super Ljava/lang/Object;
.source "HerBadgesV3.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesV3;->redeemCodeAsync(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;Lher/mod/HerBadgesV3$RedeemCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$cb:Lher/mod/HerBadgesV3$RedeemCallback;

.field final synthetic val$code:Ljava/lang/String;

.field final synthetic val$peerKind:Ljava/lang/String;

.field final synthetic val$targetPeerId:J


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;Lher/mod/HerBadgesV3$RedeemCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesV3$3;->val$appCtx:Landroid/content/Context;

    iput-object p2, p0, Lher/mod/HerBadgesV3$3;->val$code:Ljava/lang/String;

    iput-wide p3, p0, Lher/mod/HerBadgesV3$3;->val$targetPeerId:J

    iput-object p5, p0, Lher/mod/HerBadgesV3$3;->val$peerKind:Ljava/lang/String;

    iput-object p6, p0, Lher/mod/HerBadgesV3$3;->val$cb:Lher/mod/HerBadgesV3$RedeemCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lher/mod/HerBadgesV3$3;->val$appCtx:Landroid/content/Context;

    iget-object v1, p0, Lher/mod/HerBadgesV3$3;->val$code:Ljava/lang/String;

    iget-wide v2, p0, Lher/mod/HerBadgesV3$3;->val$targetPeerId:J

    iget-object v4, p0, Lher/mod/HerBadgesV3$3;->val$peerKind:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, v4}, Lher/mod/HerBadgesV3;->redeemCodeBlocking(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;)Lher/mod/HerBadgesV3$RedeemResult;

    move-result-object v0

    invoke-static {}, Lher/mod/HerBadgesV3;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lher/mod/HerBadgesV3$3$1;

    invoke-direct {v2, p0, v0}, Lher/mod/HerBadgesV3$3$1;-><init>(Lher/mod/HerBadgesV3$3;Lher/mod/HerBadgesV3$RedeemResult;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
