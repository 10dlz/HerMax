.class Lher/mod/HerBadgesV3$2$1;
.super Ljava/lang/Object;
.source "HerBadgesV3.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesV3$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerBadgesV3$2;

.field final synthetic val$info:Lher/mod/HerBadgesV3$CodeInfo;


# direct methods
.method constructor <init>(Lher/mod/HerBadgesV3$2;Lher/mod/HerBadgesV3$CodeInfo;)V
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

    iput-object p1, p0, Lher/mod/HerBadgesV3$2$1;->this$0:Lher/mod/HerBadgesV3$2;

    iput-object p2, p0, Lher/mod/HerBadgesV3$2$1;->val$info:Lher/mod/HerBadgesV3$CodeInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lher/mod/HerBadgesV3$2$1;->this$0:Lher/mod/HerBadgesV3$2;

    iget-object v0, v0, Lher/mod/HerBadgesV3$2;->val$cb:Lher/mod/HerBadgesV3$InspectCallback;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/HerBadgesV3$2$1;->this$0:Lher/mod/HerBadgesV3$2;

    iget-object v0, v0, Lher/mod/HerBadgesV3$2;->val$cb:Lher/mod/HerBadgesV3$InspectCallback;

    iget-object v1, p0, Lher/mod/HerBadgesV3$2$1;->val$info:Lher/mod/HerBadgesV3$CodeInfo;

    invoke-interface {v0, v1}, Lher/mod/HerBadgesV3$InspectCallback;->onResult(Lher/mod/HerBadgesV3$CodeInfo;)V

    :cond_0
    return-void
.end method
