.class public final synthetic Lher/mod/ModStreaksV2$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lher/mod/ModStreaks$StreakState;

.field public final synthetic f$2:J

.field public final synthetic f$3:J


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lher/mod/ModStreaks$StreakState;JJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda3;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda3;->f$1:Lher/mod/ModStreaks$StreakState;

    iput-wide p3, p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda3;->f$2:J

    iput-wide p5, p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda3;->f$3:J

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda3;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda3;->f$1:Lher/mod/ModStreaks$StreakState;

    iget-wide v2, p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda3;->f$2:J

    iget-wide v4, p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda3;->f$3:J

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lher/mod/ModStreaksV2;->lambda$showStreaksHubDialog$6(Landroid/app/Activity;Lher/mod/ModStreaks$StreakState;JJLandroid/view/View;)V

    return-void
.end method
