.class Lher/mod/HerProfileController$5$1;
.super Ljava/lang/Object;
.source "HerProfileController.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerProfileController$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field activePull:Z

.field startX:F

.field startY:F

.field final synthetic this$0:Lher/mod/HerProfileController$5;

.field final synthetic val$circleAvatar:Landroid/view/View;


# direct methods
.method constructor <init>(Lher/mod/HerProfileController$5;Landroid/view/View;)V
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

    iput-object p1, p0, Lher/mod/HerProfileController$5$1;->this$0:Lher/mod/HerProfileController$5;

    iput-object p2, p0, Lher/mod/HerProfileController$5$1;->val$circleAvatar:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 9

    iget-object v0, p0, Lher/mod/HerProfileController$5$1;->this$0:Lher/mod/HerProfileController$5;

    iget-object v0, v0, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-boolean v0, v0, Lher/mod/HerProfileController$HeroStageHolder;->expanded:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lher/mod/HerProfileController$5$1;->startY:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lher/mod/HerProfileController$5$1;->startX:F

    iput-boolean v1, p0, Lher/mod/HerProfileController$5$1;->activePull:Z

    return v1

    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v0, v3, :cond_7

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v5, p0, Lher/mod/HerProfileController$5$1;->startY:F

    sub-float/2addr v0, v5

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    iget v6, p0, Lher/mod/HerProfileController$5$1;->startX:F

    sub-float/2addr v5, v6

    iget-boolean v6, p0, Lher/mod/HerProfileController$5$1;->activePull:Z

    if-nez v6, :cond_6

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v6

    iget-object v7, p0, Lher/mod/HerProfileController$5$1;->this$0:Lher/mod/HerProfileController$5;

    iget v7, v7, Lher/mod/HerProfileController$5;->val$touchSlop:I

    int-to-float v7, v7

    const v8, 0x3f933333    # 1.15f

    mul-float/2addr v7, v8

    cmpl-float v6, v6, v7

    if-lez v6, :cond_6

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/high16 v7, 0x3fa00000    # 1.25f

    mul-float/2addr v5, v7

    cmpl-float v5, v6, v5

    if-lez v5, :cond_6

    iget-object v5, p0, Lher/mod/HerProfileController$5$1;->val$circleAvatar:Landroid/view/View;

    if-ne p1, v5, :cond_2

    move v5, v4

    goto :goto_0

    :cond_2
    move v5, v1

    :goto_0
    if-nez v5, :cond_4

    iget-object v6, p0, Lher/mod/HerProfileController$5$1;->val$circleAvatar:Landroid/view/View;

    if-eqz v6, :cond_4

    new-array v3, v3, [I

    iget-object v5, p0, Lher/mod/HerProfileController$5$1;->val$circleAvatar:Landroid/view/View;

    invoke-virtual {v5, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p2

    iget v5, p0, Lher/mod/HerProfileController$5$1;->startY:F

    aget v6, v3, v1

    add-int/lit8 v6, v6, -0x30

    int-to-float v6, v6

    cmpl-float v6, p2, v6

    if-ltz v6, :cond_3

    aget v6, v3, v1

    iget-object v7, p0, Lher/mod/HerProfileController$5$1;->val$circleAvatar:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v7

    add-int/2addr v6, v7

    add-int/lit8 v6, v6, 0x30

    int-to-float v6, v6

    cmpg-float p2, p2, v6

    if-gtz p2, :cond_3

    aget p2, v3, v4

    add-int/lit8 p2, p2, -0x30

    int-to-float p2, p2

    cmpl-float p2, v5, p2

    if-ltz p2, :cond_3

    aget p2, v3, v4

    iget-object v3, p0, Lher/mod/HerProfileController$5$1;->val$circleAvatar:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    add-int/2addr p2, v3

    add-int/lit8 p2, p2, 0x40

    int-to-float p2, p2

    cmpg-float p2, v5, p2

    if-gtz p2, :cond_3

    move v5, v4

    goto :goto_1

    :cond_3
    move v5, v1

    :cond_4
    :goto_1
    iget-object p2, p0, Lher/mod/HerProfileController$5$1;->this$0:Lher/mod/HerProfileController$5;

    iget p2, p2, Lher/mod/HerProfileController$5;->val$touchSlop:I

    int-to-float p2, p2

    mul-float/2addr p2, v8

    cmpl-float p2, v0, p2

    if-gtz p2, :cond_5

    if-eqz v5, :cond_6

    iget-object p2, p0, Lher/mod/HerProfileController$5$1;->this$0:Lher/mod/HerProfileController$5;

    iget p2, p2, Lher/mod/HerProfileController$5;->val$touchSlop:I

    neg-int p2, p2

    int-to-float p2, p2

    mul-float/2addr p2, v8

    cmpg-float p2, v0, p2

    if-gez p2, :cond_6

    :cond_5
    iput-boolean v4, p0, Lher/mod/HerProfileController$5$1;->activePull:Z

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    if-eqz p2, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v4}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_6
    iget-boolean p1, p0, Lher/mod/HerProfileController$5$1;->activePull:Z

    if-eqz p1, :cond_8

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget-object p2, p0, Lher/mod/HerProfileController$5$1;->this$0:Lher/mod/HerProfileController$5;

    iget-object p2, p2, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget p2, p2, Lher/mod/HerProfileController$HeroStageHolder;->maxHeightPx:I

    int-to-float p2, p2

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p2, v0

    div-float/2addr p1, p2

    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const p2, 0x3d75c28f    # 0.06f

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object p2, p0, Lher/mod/HerProfileController$5$1;->this$0:Lher/mod/HerProfileController$5;

    iget-object p2, p2, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p2, p2, Lher/mod/HerProfileController$HeroStageHolder;->expandSpring:Lher/mod/HerMotion$Spring;

    invoke-virtual {p2, p1}, Lher/mod/HerMotion$Spring;->snapTo(F)V

    return v4

    :cond_7
    if-eq v0, v4, :cond_9

    const/4 p1, 0x3

    if-ne v0, p1, :cond_8

    goto :goto_2

    :cond_8
    goto :goto_4

    :cond_9
    :goto_2
    iget-boolean p1, p0, Lher/mod/HerProfileController$5$1;->activePull:Z

    if-eqz p1, :cond_b

    iput-boolean v1, p0, Lher/mod/HerProfileController$5$1;->activePull:Z

    iget-object p1, p0, Lher/mod/HerProfileController$5$1;->this$0:Lher/mod/HerProfileController$5;

    iget-object p1, p1, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->expandSpring:Lher/mod/HerMotion$Spring;

    invoke-virtual {p1}, Lher/mod/HerMotion$Spring;->getValue()F

    move-result p1

    const p2, 0x3e6147ae    # 0.22f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_a

    iget-object p1, p0, Lher/mod/HerProfileController$5$1;->this$0:Lher/mod/HerProfileController$5;

    iget-object p1, p1, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iput-boolean v4, p1, Lher/mod/HerProfileController$HeroStageHolder;->expanded:Z

    iget-object p1, p0, Lher/mod/HerProfileController$5$1;->this$0:Lher/mod/HerProfileController$5;

    iget-object p1, p1, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->expandSpring:Lher/mod/HerMotion$Spring;

    const/high16 p2, 0x43c30000    # 390.0f

    const v0, 0x3f333333    # 0.7f

    invoke-virtual {p1, p2, v0}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p1

    invoke-virtual {p1, v2}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    goto :goto_3

    :cond_a
    iget-object p1, p0, Lher/mod/HerProfileController$5$1;->this$0:Lher/mod/HerProfileController$5;

    iget-object p1, p1, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iput-boolean v1, p1, Lher/mod/HerProfileController$HeroStageHolder;->expanded:Z

    iget-object p1, p0, Lher/mod/HerProfileController$5$1;->this$0:Lher/mod/HerProfileController$5;

    iget-object p1, p1, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->expandSpring:Lher/mod/HerMotion$Spring;

    const/high16 p2, 0x43dc0000    # 440.0f

    const v0, 0x3f428f5c    # 0.76f

    invoke-virtual {p1, p2, v0}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    :goto_3
    return v4

    :cond_b
    :goto_4
    return v1
.end method
