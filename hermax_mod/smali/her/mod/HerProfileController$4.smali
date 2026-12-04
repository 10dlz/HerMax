.class Lher/mod/HerProfileController$4;
.super Ljava/lang/Object;
.source "HerProfileController.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerProfileController;->attachOrUpdateHeroAvatar(Ljava/lang/Object;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field downY:F

.field dragging:Z

.field final synthetic val$h:Lher/mod/HerProfileController$HeroStageHolder;

.field final synthetic val$touchSlop:I


# direct methods
.method constructor <init>(ILher/mod/HerProfileController$HeroStageHolder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lher/mod/HerProfileController$4;->val$touchSlop:I

    iput-object p2, p0, Lher/mod/HerProfileController$4;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lher/mod/HerProfileController$4;->downY:F

    iput-boolean v1, p0, Lher/mod/HerProfileController$4;->dragging:Z

    return v2

    :cond_0
    const/4 v3, 0x2

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    if-ne v0, v3, :cond_3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v0, p0, Lher/mod/HerProfileController$4;->downY:F

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lher/mod/HerProfileController$4;->val$touchSlop:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    iput-boolean v2, p0, Lher/mod/HerProfileController$4;->dragging:Z

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_1
    iget-object p1, p0, Lher/mod/HerProfileController$4;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->maxHeightPx:I

    int-to-float p1, p1

    const v0, 0x3f3851ec    # 0.72f

    mul-float/2addr p1, v0

    invoke-static {v5, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    div-float/2addr p2, p1

    add-float/2addr p2, v5

    invoke-static {v5, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v4, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object p2, p0, Lher/mod/HerProfileController$4;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p2, p2, Lher/mod/HerProfileController$HeroStageHolder;->expandSpring:Lher/mod/HerMotion$Spring;

    invoke-virtual {p2, p1}, Lher/mod/HerMotion$Spring;->snapTo(F)V

    :cond_2
    return v2

    :cond_3
    if-eq v0, v2, :cond_5

    const/4 v3, 0x3

    if-ne v0, v3, :cond_4

    goto :goto_0

    :cond_4
    return v1

    :cond_5
    :goto_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v0, p0, Lher/mod/HerProfileController$4;->downY:F

    sub-float/2addr p2, v0

    iget-boolean v0, p0, Lher/mod/HerProfileController$4;->dragging:Z

    if-eqz v0, :cond_7

    iget v0, p0, Lher/mod/HerProfileController$4;->val$touchSlop:I

    neg-int v0, v0

    int-to-float v0, v0

    const v3, 0x3fa66666    # 1.3f

    mul-float/2addr v0, v3

    cmpg-float p2, p2, v0

    if-ltz p2, :cond_7

    iget-object p2, p0, Lher/mod/HerProfileController$4;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p2, p2, Lher/mod/HerProfileController$HeroStageHolder;->expandSpring:Lher/mod/HerMotion$Spring;

    invoke-virtual {p2}, Lher/mod/HerMotion$Spring;->getValue()F

    move-result p2

    const v0, 0x3f2e147b    # 0.68f

    cmpg-float p2, p2, v0

    if-gez p2, :cond_6

    goto :goto_1

    :cond_6
    iget-object p1, p0, Lher/mod/HerProfileController$4;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iput-boolean v2, p1, Lher/mod/HerProfileController$HeroStageHolder;->expanded:Z

    iget-object p1, p0, Lher/mod/HerProfileController$4;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->expandSpring:Lher/mod/HerMotion$Spring;

    const/high16 p2, 0x43d70000    # 430.0f

    const v0, 0x3f3d70a4    # 0.74f

    invoke-virtual {p1, p2, v0}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p1

    invoke-virtual {p1, v5}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    goto :goto_2

    :cond_7
    :goto_1
    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerProfileController$4;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iput-boolean v1, p1, Lher/mod/HerProfileController$HeroStageHolder;->expanded:Z

    iget-object p1, p0, Lher/mod/HerProfileController$4;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->expandSpring:Lher/mod/HerMotion$Spring;

    const/high16 p2, 0x43dc0000    # 440.0f

    const v0, 0x3f47ae14    # 0.78f

    invoke-virtual {p1, p2, v0}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p1

    invoke-virtual {p1, v4}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    :goto_2
    return v2
.end method
