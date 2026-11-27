.class public final synthetic Lher/mod/ModCore$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:J


# direct methods
.method public synthetic constructor <init>(J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lher/mod/ModCore$$ExternalSyntheticLambda1;->f$0:J

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 0
    iget-wide v0, p0, Lher/mod/ModCore$$ExternalSyntheticLambda1;->f$0:J

    invoke-static {v0, v1, p1}, Lher/mod/ModCore;->lambda$bindProfileNameView$1(JLandroid/view/View;)Z

    move-result p1

    return p1
.end method
