.class Lher/mod/HerBadgesV3$2;
.super Ljava/lang/Object;
.source "HerBadgesV3.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesV3;->inspectCodeAsync(Ljava/lang/String;Ljava/lang/Runnable;Lher/mod/HerBadgesV3$InspectCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lher/mod/HerBadgesV3$InspectCallback;

.field final synthetic val$code:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lher/mod/HerBadgesV3$InspectCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesV3$2;->val$code:Ljava/lang/String;

    iput-object p2, p0, Lher/mod/HerBadgesV3$2;->val$cb:Lher/mod/HerBadgesV3$InspectCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lher/mod/HerBadgesV3$2;->val$code:Ljava/lang/String;

    invoke-static {v0}, Lher/mod/HerBadgesV3;->inspectCodeBlocking(Ljava/lang/String;)Lher/mod/HerBadgesV3$CodeInfo;

    move-result-object v0

    invoke-static {}, Lher/mod/HerBadgesV3;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lher/mod/HerBadgesV3$2$1;

    invoke-direct {v2, p0, v0}, Lher/mod/HerBadgesV3$2$1;-><init>(Lher/mod/HerBadgesV3$2;Lher/mod/HerBadgesV3$CodeInfo;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
