.class Lher/mod/HerProfileController$5$2;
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
.field pullingFromTop:Z

.field startX:F

.field startY:F

.field final synthetic this$0:Lher/mod/HerProfileController$5;


# direct methods
.method constructor <init>(Lher/mod/HerProfileController$5;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerProfileController$5$2;->this$0:Lher/mod/HerProfileController$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 9

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lher/mod/HerProfileController$5$2;->startY:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lher/mod/HerProfileController$5$2;->startX:F

    iput-boolean v1, p0, Lher/mod/HerProfileController$5$2;->pullingFromTop:Z

    return v1

    :cond_0
    const/4 v2, 0x2

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const v5, 0x3f428f5c    # 0.76f

    const/4 v6, 0x1

    if-ne v0, v2, :cond_3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v2, p0, Lher/mod/HerProfileController$5$2;->startY:F

    sub-float/2addr v0, v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p2

    iget v2, p0, Lher/mod/HerProfileController$5$2;->startX:F

    sub-float/2addr p2, v2

    iget-object v2, p0, Lher/mod/HerProfileController$5$2;->this$0:Lher/mod/HerProfileController$5;

    iget-object v2, v2, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-boolean v2, v2, Lher/mod/HerProfileController$HeroStageHolder;->expanded:Z

    const v7, 0x3fa66666    # 1.3f

    if-eqz v2, :cond_1

    iget-object v2, p0, Lher/mod/HerProfileController$5$2;->this$0:Lher/mod/HerProfileController$5;

    iget v2, v2, Lher/mod/HerProfileController$5;->val$touchSlop:I

    neg-int v2, v2

    int-to-float v2, v2

    const v8, 0x3fb33333    # 1.4f

    mul-float/2addr v2, v8

    cmpg-float v2, v0, v2

    if-gez v2, :cond_1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v8

    mul-float/2addr v8, v7

    cmpl-float v2, v2, v8

    if-lez v2, :cond_1

    iget-object p1, p0, Lher/mod/HerProfileController$5$2;->this$0:Lher/mod/HerProfileController$5;

    iget-object p1, p1, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iput-boolean v1, p1, Lher/mod/HerProfileController$HeroStageHolder;->expanded:Z

    iget-object p1, p0, Lher/mod/HerProfileController$5$2;->this$0:Lher/mod/HerProfileController$5;

    iget-object p1, p1, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->expandSpring:Lher/mod/HerMotion$Spring;

    const/high16 p2, 0x43d70000    # 430.0f

    invoke-virtual {p1, p2, v5}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p1

    invoke-virtual {p1, v4}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    return v1

    :cond_1
    iget-object v2, p0, Lher/mod/HerProfileController$5$2;->this$0:Lher/mod/HerProfileController$5;

    iget-object v2, v2, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-boolean v2, v2, Lher/mod/HerProfileController$HeroStageHolder;->expanded:Z

    if-nez v2, :cond_4

    const/4 v2, -0x1

    invoke-virtual {p1, v2}, Landroid/view/View;->canScrollVertically(I)Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, p0, Lher/mod/HerProfileController$5$2;->this$0:Lher/mod/HerProfileController$5;

    iget v2, v2, Lher/mod/HerProfileController$5;->val$touchSlop:I

    int-to-float v2, v2

    mul-float/2addr v2, v7

    cmpl-float v2, v0, v2

    if-lez v2, :cond_4

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    mul-float/2addr p2, v7

    cmpl-float p2, v0, p2

    if-lez p2, :cond_4

    iget-boolean p2, p0, Lher/mod/HerProfileController$5$2;->pullingFromTop:Z

    if-nez p2, :cond_2

    iput-boolean v6, p0, Lher/mod/HerProfileController$5$2;->pullingFromTop:Z

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    :cond_2
    iget-object p1, p0, Lher/mod/HerProfileController$5$2;->this$0:Lher/mod/HerProfileController$5;

    iget p1, p1, Lher/mod/HerProfileController$5;->val$touchSlop:I

    int-to-float p1, p1

    sub-float/2addr v0, p1

    iget-object p1, p0, Lher/mod/HerProfileController$5$2;->this$0:Lher/mod/HerProfileController$5;

    iget-object p1, p1, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->maxHeightPx:I

    int-to-float p1, p1

    const p2, 0x3f0ccccd    # 0.55f

    mul-float/2addr p1, p2

    div-float/2addr v0, p1

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const p2, 0x3d4ccccd    # 0.05f

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object p2, p0, Lher/mod/HerProfileController$5$2;->this$0:Lher/mod/HerProfileController$5;

    iget-object p2, p2, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p2, p2, Lher/mod/HerProfileController$HeroStageHolder;->expandSpring:Lher/mod/HerMotion$Spring;

    invoke-virtual {p2, p1}, Lher/mod/HerMotion$Spring;->snapTo(F)V

    return v6

    :cond_3
    if-eq v0, v6, :cond_5

    const/4 p1, 0x3

    if-ne v0, p1, :cond_4

    goto :goto_0

    :cond_4
    goto :goto_2

    :cond_5
    :goto_0
    iget-boolean p1, p0, Lher/mod/HerProfileController$5$2;->pullingFromTop:Z

    if-eqz p1, :cond_7

    iput-boolean v1, p0, Lher/mod/HerProfileController$5$2;->pullingFromTop:Z

    iget-object p1, p0, Lher/mod/HerProfileController$5$2;->this$0:Lher/mod/HerProfileController$5;

    iget-object p1, p1, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->expandSpring:Lher/mod/HerMotion$Spring;

    invoke-virtual {p1}, Lher/mod/HerMotion$Spring;->getValue()F

    move-result p1

    const p2, 0x3e75c28f    # 0.24f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_6

    iget-object p1, p0, Lher/mod/HerProfileController$5$2;->this$0:Lher/mod/HerProfileController$5;

    iget-object p1, p1, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iput-boolean v6, p1, Lher/mod/HerProfileController$HeroStageHolder;->expanded:Z

    iget-object p1, p0, Lher/mod/HerProfileController$5$2;->this$0:Lher/mod/HerProfileController$5;

    iget-object p1, p1, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->expandSpring:Lher/mod/HerMotion$Spring;

    const/high16 p2, 0x43c30000    # 390.0f

    const v0, 0x3f333333    # 0.7f

    invoke-virtual {p1, p2, v0}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p1

    invoke-virtual {p1, v3}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    goto :goto_1

    :cond_6
    iget-object p1, p0, Lher/mod/HerProfileController$5$2;->this$0:Lher/mod/HerProfileController$5;

    iget-object p1, p1, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iput-boolean v1, p1, Lher/mod/HerProfileController$HeroStageHolder;->expanded:Z

    iget-object p1, p0, Lher/mod/HerProfileController$5$2;->this$0:Lher/mod/HerProfileController$5;

    iget-object p1, p1, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->expandSpring:Lher/mod/HerMotion$Spring;

    const/high16 p2, 0x43dc0000    # 440.0f

    invoke-virtual {p1, p2, v5}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p1

    invoke-virtual {p1, v4}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    :goto_1
    return v6

    :cond_7
    :goto_2
    return v1
.end method
