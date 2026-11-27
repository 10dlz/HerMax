.class public final synthetic Lher/mod/ModStreaksV2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:J

.field public final synthetic f$2:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;JLandroid/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iput-wide p2, p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda0;->f$1:J

    iput-object p4, p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda0;->f$2:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iget-wide v1, p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda0;->f$1:J

    iget-object v3, p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda0;->f$2:Landroid/app/AlertDialog;

    invoke-static {v0, v1, v2, v3, p1}, Lher/mod/ModStreaksV2;->lambda$attachFreezeButton$8(Landroid/app/Activity;JLandroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method
