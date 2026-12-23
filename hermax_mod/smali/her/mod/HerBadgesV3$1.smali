.class Lher/mod/HerBadgesV3$1;
.super Ljava/lang/Object;
.source "HerBadgesV3.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesV3;->syncAllAsync(Landroid/content/Context;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$force:Z

.field final synthetic val$onDone:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;ZLjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesV3$1;->val$appCtx:Landroid/content/Context;

    iput-boolean p2, p0, Lher/mod/HerBadgesV3$1;->val$force:Z

    iput-object p3, p0, Lher/mod/HerBadgesV3$1;->val$onDone:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lher/mod/HerBadgesV3$1;->val$appCtx:Landroid/content/Context;

    iget-boolean v1, p0, Lher/mod/HerBadgesV3$1;->val$force:Z

    invoke-static {v0, v1}, Lher/mod/HerBadgesV3;->syncAllBlocking(Landroid/content/Context;Z)V

    iget-object v0, p0, Lher/mod/HerBadgesV3$1;->val$onDone:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    invoke-static {}, Lher/mod/HerBadgesV3;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lher/mod/HerBadgesV3$1;->val$onDone:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
