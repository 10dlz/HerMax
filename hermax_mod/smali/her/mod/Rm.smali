.class public final Lher/mod/Rm;
.super Ljava/lang/Object;
.source "Rm.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final m:I

.field private final v:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;I)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lher/mod/Rm;->v:Landroid/view/View;

    .line 13
    iput p2, p0, Lher/mod/Rm;->m:I

    .line 14
    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 18
    iget v0, p0, Lher/mod/Rm;->m:I

    if-nez v0, :cond_0

    .line 19
    iget-object v0, p0, Lher/mod/Rm;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, -0x3d380000    # -100.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x168

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lher/mod/Rm;

    iget-object v2, p0, Lher/mod/Rm;->v:Landroid/view/View;

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lher/mod/Rm;-><init>(Landroid/view/View;I)V

    .line 20
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 22
    :cond_0
    iget-object v0, p0, Lher/mod/Rm;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 23
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    .line 24
    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lher/mod/Rm;->v:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 27
    :cond_1
    :goto_0
    return-void
.end method
