.class public final synthetic Lher/mod/ModCore$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModCore$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    iput-boolean p2, p0, Lher/mod/ModCore$$ExternalSyntheticLambda2;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lher/mod/ModCore$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    iget-boolean v1, p0, Lher/mod/ModCore$$ExternalSyntheticLambda2;->f$1:Z

    invoke-static {v0, v1}, Lher/mod/ModCore;->lambda$interceptProfileCall$8(Ljava/lang/Object;Z)V

    return-void
.end method
