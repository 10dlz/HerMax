.class public final synthetic Lher/mod/ModCloud$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:I

.field public final synthetic f$2:J

.field public final synthetic f$3:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;IJLjava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModCloud$$ExternalSyntheticLambda3;->f$0:Landroid/content/Context;

    iput p2, p0, Lher/mod/ModCloud$$ExternalSyntheticLambda3;->f$1:I

    iput-wide p3, p0, Lher/mod/ModCloud$$ExternalSyntheticLambda3;->f$2:J

    iput-object p5, p0, Lher/mod/ModCloud$$ExternalSyntheticLambda3;->f$3:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lher/mod/ModCloud$$ExternalSyntheticLambda3;->f$0:Landroid/content/Context;

    iget v1, p0, Lher/mod/ModCloud$$ExternalSyntheticLambda3;->f$1:I

    iget-wide v2, p0, Lher/mod/ModCloud$$ExternalSyntheticLambda3;->f$2:J

    iget-object v4, p0, Lher/mod/ModCloud$$ExternalSyntheticLambda3;->f$3:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, v3, v4}, Lher/mod/ModCloud;->lambda$pushOwnerGrantAsync$3(Landroid/content/Context;IJLjava/lang/Runnable;)V

    return-void
.end method
