.class public final Lher/mod/HerMotion$Spring;
.super Ljava/lang/Object;
.source "HerMotion.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerMotion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Spring"
.end annotation


# instance fields
.field private dampingRatio:F

.field private endAction:Ljava/lang/Runnable;

.field private lastFrameNs:J

.field private listener:Lher/mod/HerMotion$SpringUpdateListener;

.field private precision:F

.field private running:Z

.field private stiffness:F

.field private target:F

.field private value:F

.field private velocity:F


# direct methods
.method public constructor <init>(F)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x43f00000    # 480.0f

    iput v0, p0, Lher/mod/HerMotion$Spring;->stiffness:F

    const v0, 0x3f333333    # 0.7f

    iput v0, p0, Lher/mod/HerMotion$Spring;->dampingRatio:F

    const v0, 0x3ac49ba6    # 0.0015f

    iput v0, p0, Lher/mod/HerMotion$Spring;->precision:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lher/mod/HerMotion$Spring;->running:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lher/mod/HerMotion$Spring;->lastFrameNs:J

    iput p1, p0, Lher/mod/HerMotion$Spring;->value:F

    iput p1, p0, Lher/mod/HerMotion$Spring;->target:F

    return-void
.end method


# virtual methods
.method public animateTo(F)V
    .locals 3

    iput p1, p0, Lher/mod/HerMotion$Spring;->target:F

    iget v0, p0, Lher/mod/HerMotion$Spring;->target:F

    iget v1, p0, Lher/mod/HerMotion$Spring;->value:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lher/mod/HerMotion$Spring;->precision:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    iget v0, p0, Lher/mod/HerMotion$Spring;->velocity:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lher/mod/HerMotion$Spring;->precision:F

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    invoke-virtual {p0, p1}, Lher/mod/HerMotion$Spring;->snapTo(F)V

    iget-object p1, p0, Lher/mod/HerMotion$Spring;->endAction:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerMotion$Spring;->endAction:Ljava/lang/Runnable;

    const/4 v0, 0x0

    iput-object v0, p0, Lher/mod/HerMotion$Spring;->endAction:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void

    :cond_1
    iget-boolean p1, p0, Lher/mod/HerMotion$Spring;->running:Z

    if-nez p1, :cond_2

    const/4 p1, 0x1

    iput-boolean p1, p0, Lher/mod/HerMotion$Spring;->running:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lher/mod/HerMotion$Spring;->lastFrameNs:J

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_2
    return-void
.end method

.method public cancel()V
    .locals 2

    iget-boolean v0, p0, Lher/mod/HerMotion$Spring;->running:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lher/mod/HerMotion$Spring;->running:Z

    :try_start_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    nop

    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lher/mod/HerMotion$Spring;->lastFrameNs:J

    return-void
.end method

.method public configure(FF)Lher/mod/HerMotion$Spring;
    .locals 1

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lher/mod/HerMotion$Spring;->stiffness:F

    const/high16 p1, 0x40000000    # 2.0f

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const p2, 0x3e3851ec    # 0.18f

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lher/mod/HerMotion$Spring;->dampingRatio:F

    return-object p0
.end method

.method public doFrame(J)V
    .locals 6

    iget-boolean v0, p0, Lher/mod/HerMotion$Spring;->running:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-wide v0, p0, Lher/mod/HerMotion$Spring;->lastFrameNs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const v0, 0x3c888889

    goto :goto_0

    :cond_1
    iget-wide v2, p0, Lher/mod/HerMotion$Spring;->lastFrameNs:J

    sub-long v2, p1, v2

    long-to-float v0, v2

    const v2, 0x3089705f    # 1.0E-9f

    mul-float/2addr v0, v2

    cmpg-float v2, v0, v1

    if-gtz v2, :cond_2

    const v0, 0x3c088889

    goto :goto_0

    :cond_2
    const v2, 0x3d03126f    # 0.032f

    cmpl-float v3, v0, v2

    if-lez v3, :cond_3

    move v0, v2

    :cond_3
    :goto_0
    iput-wide p1, p0, Lher/mod/HerMotion$Spring;->lastFrameNs:J

    const p1, 0x3c656042    # 0.014f

    cmpl-float p1, v0, p1

    if-lez p1, :cond_4

    const/4 p1, 0x2

    goto :goto_1

    :cond_4
    const/4 p1, 0x1

    :goto_1
    int-to-float p2, p1

    div-float/2addr v0, p2

    const/high16 p2, 0x40000000    # 2.0f

    iget v2, p0, Lher/mod/HerMotion$Spring;->dampingRatio:F

    mul-float/2addr v2, p2

    iget p2, p0, Lher/mod/HerMotion$Spring;->stiffness:F

    float-to-double v3, p2

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float p2, v3

    mul-float/2addr v2, p2

    const/4 p2, 0x0

    move v3, p2

    :goto_2
    if-ge v3, p1, :cond_5

    iget v4, p0, Lher/mod/HerMotion$Spring;->value:F

    iget v5, p0, Lher/mod/HerMotion$Spring;->target:F

    sub-float/2addr v4, v5

    iget v5, p0, Lher/mod/HerMotion$Spring;->stiffness:F

    neg-float v5, v5

    mul-float/2addr v5, v4

    iget v4, p0, Lher/mod/HerMotion$Spring;->velocity:F

    mul-float/2addr v4, v2

    sub-float/2addr v5, v4

    iget v4, p0, Lher/mod/HerMotion$Spring;->velocity:F

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    iput v4, p0, Lher/mod/HerMotion$Spring;->velocity:F

    iget v4, p0, Lher/mod/HerMotion$Spring;->value:F

    iget v5, p0, Lher/mod/HerMotion$Spring;->velocity:F

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    iput v4, p0, Lher/mod/HerMotion$Spring;->value:F

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_5
    iget p1, p0, Lher/mod/HerMotion$Spring;->target:F

    iget v0, p0, Lher/mod/HerMotion$Spring;->value:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v0, p0, Lher/mod/HerMotion$Spring;->precision:F

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_8

    iget p1, p0, Lher/mod/HerMotion$Spring;->velocity:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v0, p0, Lher/mod/HerMotion$Spring;->precision:F

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr v0, v2

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_8

    iget p1, p0, Lher/mod/HerMotion$Spring;->target:F

    iput p1, p0, Lher/mod/HerMotion$Spring;->value:F

    iput v1, p0, Lher/mod/HerMotion$Spring;->velocity:F

    iput-boolean p2, p0, Lher/mod/HerMotion$Spring;->running:Z

    iget-object p1, p0, Lher/mod/HerMotion$Spring;->listener:Lher/mod/HerMotion$SpringUpdateListener;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lher/mod/HerMotion$Spring;->listener:Lher/mod/HerMotion$SpringUpdateListener;

    iget p2, p0, Lher/mod/HerMotion$Spring;->value:F

    invoke-interface {p1, p2, v1}, Lher/mod/HerMotion$SpringUpdateListener;->onSpringUpdate(FF)V

    :cond_6
    iget-object p1, p0, Lher/mod/HerMotion$Spring;->endAction:Ljava/lang/Runnable;

    if-eqz p1, :cond_7

    iget-object p1, p0, Lher/mod/HerMotion$Spring;->endAction:Ljava/lang/Runnable;

    const/4 p2, 0x0

    iput-object p2, p0, Lher/mod/HerMotion$Spring;->endAction:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_7
    return-void

    :cond_8
    iget-object p1, p0, Lher/mod/HerMotion$Spring;->listener:Lher/mod/HerMotion$SpringUpdateListener;

    if-eqz p1, :cond_9

    iget-object p1, p0, Lher/mod/HerMotion$Spring;->listener:Lher/mod/HerMotion$SpringUpdateListener;

    iget p2, p0, Lher/mod/HerMotion$Spring;->value:F

    iget v0, p0, Lher/mod/HerMotion$Spring;->velocity:F

    invoke-interface {p1, p2, v0}, Lher/mod/HerMotion$SpringUpdateListener;->onSpringUpdate(FF)V

    :cond_9
    iget-boolean p1, p0, Lher/mod/HerMotion$Spring;->running:Z

    if-eqz p1, :cond_a

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_a
    return-void
.end method

.method public getTarget()F
    .locals 1

    iget v0, p0, Lher/mod/HerMotion$Spring;->target:F

    return v0
.end method

.method public getValue()F
    .locals 1

    iget v0, p0, Lher/mod/HerMotion$Spring;->value:F

    return v0
.end method

.method public setEndAction(Ljava/lang/Runnable;)Lher/mod/HerMotion$Spring;
    .locals 0

    iput-object p1, p0, Lher/mod/HerMotion$Spring;->endAction:Ljava/lang/Runnable;

    return-object p0
.end method

.method public setListener(Lher/mod/HerMotion$SpringUpdateListener;)Lher/mod/HerMotion$Spring;
    .locals 0

    iput-object p1, p0, Lher/mod/HerMotion$Spring;->listener:Lher/mod/HerMotion$SpringUpdateListener;

    return-object p0
.end method

.method public setPrecision(F)Lher/mod/HerMotion$Spring;
    .locals 1

    const v0, 0x38d1b717    # 1.0E-4f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lher/mod/HerMotion$Spring;->precision:F

    return-object p0
.end method

.method public snapTo(F)V
    .locals 2

    invoke-virtual {p0}, Lher/mod/HerMotion$Spring;->cancel()V

    iput p1, p0, Lher/mod/HerMotion$Spring;->value:F

    iput p1, p0, Lher/mod/HerMotion$Spring;->target:F

    const/4 p1, 0x0

    iput p1, p0, Lher/mod/HerMotion$Spring;->velocity:F

    iget-object v0, p0, Lher/mod/HerMotion$Spring;->listener:Lher/mod/HerMotion$SpringUpdateListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/HerMotion$Spring;->listener:Lher/mod/HerMotion$SpringUpdateListener;

    iget v1, p0, Lher/mod/HerMotion$Spring;->value:F

    invoke-interface {v0, v1, p1}, Lher/mod/HerMotion$SpringUpdateListener;->onSpringUpdate(FF)V

    :cond_0
    return-void
.end method
