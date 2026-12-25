.class Lher/mod/ModUpdater$5$1;
.super Ljava/lang/Object;
.source "ModUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModUpdater$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/ModUpdater$5;

.field final synthetic val$rNow:J

.field final synthetic val$total:J


# direct methods
.method constructor <init>(Lher/mod/ModUpdater$5;JJ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/ModUpdater$5$1;->this$0:Lher/mod/ModUpdater$5;

    iput-wide p2, p0, Lher/mod/ModUpdater$5$1;->val$total:J

    iput-wide p4, p0, Lher/mod/ModUpdater$5$1;->val$rNow:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    iget-wide v0, p0, Lher/mod/ModUpdater$5$1;->val$total:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/high16 v1, 0x49800000    # 1048576.0f

    if-lez v0, :cond_0

    iget-wide v2, p0, Lher/mod/ModUpdater$5$1;->val$rNow:J

    const-wide/16 v4, 0x64

    mul-long/2addr v2, v4

    iget-wide v6, p0, Lher/mod/ModUpdater$5$1;->val$total:J

    div-long/2addr v2, v6

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v0, v2

    iget-object v2, p0, Lher/mod/ModUpdater$5$1;->this$0:Lher/mod/ModUpdater$5;

    iget-object v2, v2, Lher/mod/ModUpdater$5;->val$pb:Landroid/widget/ProgressBar;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    iget-object v2, p0, Lher/mod/ModUpdater$5$1;->this$0:Lher/mod/ModUpdater$5;

    iget-object v2, v2, Lher/mod/ModUpdater$5;->val$pb:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v2, p0, Lher/mod/ModUpdater$5$1;->this$0:Lher/mod/ModUpdater$5;

    iget-object v2, v2, Lher/mod/ModUpdater$5;->val$statusTv:Landroid/widget/TextView;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v4, p0, Lher/mod/ModUpdater$5$1;->val$rNow:J

    long-to-float v4, v4

    div-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    iget-wide v5, p0, Lher/mod/ModUpdater$5$1;->val$total:J

    long-to-float v5, v5

    div-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v4, v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "\u0421\u043a\u0430\u0447\u0430\u043d\u043e %.1f / %.1f \u041c\u0411 (%d%%)"

    invoke-static {v3, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lher/mod/ModUpdater$5$1;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$pb:Landroid/widget/ProgressBar;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    iget-object v0, p0, Lher/mod/ModUpdater$5$1;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$statusTv:Landroid/widget/TextView;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v3, p0, Lher/mod/ModUpdater$5$1;->val$rNow:J

    long-to-float v3, v3

    div-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "\u0421\u043a\u0430\u0447\u0430\u043d\u043e %.1f \u041c\u0411"

    invoke-static {v2, v3, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method
