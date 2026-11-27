.class public final synthetic Lher/mod/ModUpdater$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:J

.field public final synthetic f$2:Landroid/widget/ProgressBar;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(JJLandroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda0;->f$0:J

    iput-wide p3, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda0;->f$1:J

    iput-object p5, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda0;->f$2:Landroid/widget/ProgressBar;

    iput-object p6, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda0;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-wide v0, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda0;->f$0:J

    iget-wide v2, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda0;->f$1:J

    iget-object v4, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda0;->f$2:Landroid/widget/ProgressBar;

    iget-object v5, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda0;->f$3:Landroid/widget/TextView;

    invoke-static/range {v0 .. v5}, Lher/mod/ModUpdater;->lambda$downloadAndInstall$8(JJLandroid/widget/ProgressBar;Landroid/widget/TextView;)V

    return-void
.end method
