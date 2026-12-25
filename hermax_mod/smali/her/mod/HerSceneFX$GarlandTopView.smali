.class final Lher/mod/HerSceneFX$GarlandTopView;
.super Landroid/view/View;
.source "HerSceneFX.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerSceneFX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "GarlandTopView"
.end annotation


# instance fields
.field private accel:Landroid/hardware/Sensor;

.field private beatSync:Z

.field private color:I

.field private curTilt:F

.field private downBulb:I

.field private downX:F

.field private downY:F

.field private hideInChat:Z

.field private lastMoveX:F

.field private lastStepMs:J

.field private longFired:Z

.field private final longPressRunnable:Ljava/lang/Runnable;

.field private mode:I

.field private multiColor:Z

.field private power:I

.field private final renderer:Lher/mod/HerSceneFX$GarlandRenderer;

.field private running:Z

.field private scaleMul:F

.field private sm:Landroid/hardware/SensorManager;

.field private startMs:J

.field private style:I

.field private swiped:Z

.field private targetTilt:F

.field private tiltVel:F


# direct methods
.method static bridge synthetic -$$Nest$fgetdownBulb(Lher/mod/HerSceneFX$GarlandTopView;)I
    .locals 0

    iget p0, p0, Lher/mod/HerSceneFX$GarlandTopView;->downBulb:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetswiped(Lher/mod/HerSceneFX$GarlandTopView;)Z
    .locals 0

    iget-boolean p0, p0, Lher/mod/HerSceneFX$GarlandTopView;->swiped:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputlongFired(Lher/mod/HerSceneFX$GarlandTopView;Z)V
    .locals 0

    iput-boolean p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->longFired:Z

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 4

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Lher/mod/HerSceneFX$GarlandRenderer;

    invoke-direct {p1}, Lher/mod/HerSceneFX$GarlandRenderer;-><init>()V

    iput-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->renderer:Lher/mod/HerSceneFX$GarlandRenderer;

    const/4 p1, 0x0

    iput p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->targetTilt:F

    iput p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->curTilt:F

    iput p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->tiltVel:F

    sget-object v0, Lher/mod/HerSceneFX;->GLOW_PRESET_COLORS:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->color:I

    const/16 v0, 0x41

    iput v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->power:I

    const/4 v0, 0x1

    iput v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->mode:I

    iput v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->style:I

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Lher/mod/HerSceneFX$GarlandTopView;->scaleMul:F

    iput-boolean v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->multiColor:Z

    iput-boolean v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->beatSync:Z

    iput-boolean v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->hideInChat:Z

    iput-boolean v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->running:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lher/mod/HerSceneFX$GarlandTopView;->startMs:J

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lher/mod/HerSceneFX$GarlandTopView;->lastStepMs:J

    const/4 v0, -0x1

    iput v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->downBulb:I

    iput p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->downX:F

    iput p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->downY:F

    iput p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->lastMoveX:F

    iput-boolean v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->swiped:Z

    iput-boolean v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->longFired:Z

    new-instance p1, Lher/mod/HerSceneFX$GarlandTopView$1;

    invoke-direct {p1, p0}, Lher/mod/HerSceneFX$GarlandTopView$1;-><init>(Lher/mod/HerSceneFX$GarlandTopView;)V

    iput-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->longPressRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->reloadConfig()V

    return-void
.end method

.method private isInOpenChat()Z
    .locals 2

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const v1, 0x7f090200

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private syncSensor()V
    .locals 3

    iget-boolean v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->running:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->isEcoMode(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    :try_start_0
    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->sm:Landroid/hardware/SensorManager;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "sensor"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->sm:Landroid/hardware/SensorManager;

    :cond_1
    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->sm:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->accel:Landroid/hardware/Sensor;

    if-nez v0, :cond_2

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->sm:Landroid/hardware/SensorManager;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->accel:Landroid/hardware/Sensor;

    :cond_2
    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->sm:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->accel:Landroid/hardware/Sensor;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->sm:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->sm:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->accel:Landroid/hardware/Sensor;

    const/4 v2, 0x2

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->sm:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->sm:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    :cond_4
    const/4 v0, 0x0

    iput v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->targetTilt:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :cond_5
    :goto_1
    nop

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 0

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-direct {p0}, Lher/mod/HerSceneFX$GarlandTopView;->syncSensor()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->longPressRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lher/mod/HerSceneFX$GarlandTopView;->removeCallbacks(Ljava/lang/Runnable;)Z

    :try_start_0
    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->sm:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->sm:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lher/mod/HerSceneFX$GarlandTopView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lher/mod/HerSceneFX;->isGarlandOn(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-static {v1}, Lher/mod/HerSceneFX;->isGarlandTopOn(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-direct {v0}, Lher/mod/HerSceneFX$GarlandTopView;->isInOpenChat()Z

    move-result v17

    iget-boolean v2, v0, Lher/mod/HerSceneFX$GarlandTopView;->hideInChat:Z

    if-eqz v2, :cond_2

    if-eqz v17, :cond_2

    iget-boolean v1, v0, Lher/mod/HerSceneFX$GarlandTopView;->running:Z

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lher/mod/HerSceneFX$GarlandTopView;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_1

    const-wide/16 v1, 0x15e

    invoke-virtual {v0, v1, v2}, Lher/mod/HerSceneFX$GarlandTopView;->postInvalidateDelayed(J)V

    :cond_1
    return-void

    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lher/mod/HerSceneFX$GarlandTopView;->lastStepMs:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    const/high16 v5, 0x447a0000    # 1000.0f

    if-nez v4, :cond_3

    const v4, 0x3c83126f    # 0.016f

    goto :goto_0

    :cond_3
    iget-wide v6, v0, Lher/mod/HerSceneFX$GarlandTopView;->lastStepMs:J

    sub-long v6, v2, v6

    long-to-float v4, v6

    div-float/2addr v4, v5

    const v6, 0x3a83126f    # 0.001f

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const v6, 0x3d4ccccd    # 0.05f

    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    :goto_0
    iput-wide v2, v0, Lher/mod/HerSceneFX$GarlandTopView;->lastStepMs:J

    iget v6, v0, Lher/mod/HerSceneFX$GarlandTopView;->targetTilt:F

    iget v7, v0, Lher/mod/HerSceneFX$GarlandTopView;->curTilt:F

    sub-float/2addr v6, v7

    const/high16 v7, 0x41900000    # 18.0f

    mul-float/2addr v6, v7

    iget v7, v0, Lher/mod/HerSceneFX$GarlandTopView;->tiltVel:F

    const v8, 0x40733333    # 3.8f

    mul-float/2addr v7, v8

    sub-float/2addr v6, v7

    iget v7, v0, Lher/mod/HerSceneFX$GarlandTopView;->tiltVel:F

    mul-float/2addr v6, v4

    add-float/2addr v7, v6

    iput v7, v0, Lher/mod/HerSceneFX$GarlandTopView;->tiltVel:F

    iget v6, v0, Lher/mod/HerSceneFX$GarlandTopView;->curTilt:F

    iget v7, v0, Lher/mod/HerSceneFX$GarlandTopView;->tiltVel:F

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    iput v6, v0, Lher/mod/HerSceneFX$GarlandTopView;->curTilt:F

    iget-object v6, v0, Lher/mod/HerSceneFX$GarlandTopView;->renderer:Lher/mod/HerSceneFX$GarlandRenderer;

    invoke-virtual {v6, v4}, Lher/mod/HerSceneFX$GarlandRenderer;->stepPhysics(F)V

    iget-wide v6, v0, Lher/mod/HerSceneFX$GarlandTopView;->startMs:J

    sub-long/2addr v2, v6

    long-to-float v2, v2

    div-float v7, v2, v5

    invoke-virtual {v0}, Lher/mod/HerSceneFX$GarlandTopView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    iget v3, v0, Lher/mod/HerSceneFX$GarlandTopView;->scaleMul:F

    mul-float v13, v2, v3

    iget-boolean v2, v0, Lher/mod/HerSceneFX$GarlandTopView;->beatSync:Z

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v2, :cond_4

    invoke-static {v1}, Lher/mod/HerMusicIsland;->isAnyPlaying(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_4

    const v2, 0x40866666    # 4.2f

    mul-float/2addr v2, v7

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v4, 0x3e75c28f    # 0.24f

    mul-float/2addr v2, v4

    const v4, 0x3f666666    # 0.9f

    add-float/2addr v2, v4

    move/from16 v16, v2

    goto :goto_1

    :cond_4
    move/from16 v16, v3

    :goto_1
    iget-boolean v2, v0, Lher/mod/HerSceneFX$GarlandTopView;->running:Z

    if-eqz v2, :cond_5

    invoke-static {v1}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v0}, Lher/mod/HerSceneFX$GarlandTopView;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_5

    const/4 v2, 0x1

    goto :goto_2

    :cond_5
    const/4 v2, 0x0

    :goto_2
    move v14, v2

    if-eqz v17, :cond_6

    const v3, 0x3f59999a    # 0.85f

    :cond_6
    move/from16 v18, v3

    iget-object v3, v0, Lher/mod/HerSceneFX$GarlandTopView;->renderer:Lher/mod/HerSceneFX$GarlandRenderer;

    invoke-virtual {v0}, Lher/mod/HerSceneFX$GarlandTopView;->getWidth()I

    move-result v5

    iget v8, v0, Lher/mod/HerSceneFX$GarlandTopView;->color:I

    iget v9, v0, Lher/mod/HerSceneFX$GarlandTopView;->mode:I

    iget v10, v0, Lher/mod/HerSceneFX$GarlandTopView;->power:I

    iget-boolean v11, v0, Lher/mod/HerSceneFX$GarlandTopView;->multiColor:Z

    iget v12, v0, Lher/mod/HerSceneFX$GarlandTopView;->style:I

    iget v15, v0, Lher/mod/HerSceneFX$GarlandTopView;->curTilt:F

    const/4 v6, 0x0

    move-object/from16 v4, p1

    invoke-virtual/range {v3 .. v18}, Lher/mod/HerSceneFX$GarlandRenderer;->draw(Landroid/graphics/Canvas;IFFIIIZIFZFFZF)V

    if-nez v14, :cond_7

    iget-object v2, v0, Lher/mod/HerSceneFX$GarlandTopView;->renderer:Lher/mod/HerSceneFX$GarlandRenderer;

    invoke-virtual {v2}, Lher/mod/HerSceneFX$GarlandRenderer;->hasActiveFx()Z

    move-result v2

    if-eqz v2, :cond_9

    :cond_7
    invoke-static {v1}, Lher/mod/HerLayoutEditor;->isEcoMode(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, v0, Lher/mod/HerSceneFX$GarlandTopView;->renderer:Lher/mod/HerSceneFX$GarlandRenderer;

    invoke-virtual {v1}, Lher/mod/HerSceneFX$GarlandRenderer;->hasActiveFx()Z

    move-result v1

    if-nez v1, :cond_8

    const-wide/16 v1, 0x21

    invoke-virtual {v0, v1, v2}, Lher/mod/HerSceneFX$GarlandTopView;->postInvalidateDelayed(J)V

    goto :goto_3

    :cond_8
    invoke-virtual {v0}, Lher/mod/HerSceneFX$GarlandTopView;->postInvalidateOnAnimation()V

    :cond_9
    :goto_3
    return-void

    :cond_a
    :goto_4
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 2

    if-eqz p1, :cond_1

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    if-eqz v0, :cond_1

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    array-length v0, v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v0, 0x0

    aget p1, p1, v0

    neg-float p1, p1

    const v0, 0x3d1374bc    # 0.036f

    mul-float/2addr p1, v0

    const v0, 0x3ea3d70a    # 0.32f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const v0, -0x415c28f6    # -0.32f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->targetTilt:F

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    const/4 v0, 0x0

    if-eqz p1, :cond_12

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-direct {p0}, Lher/mod/HerSceneFX$GarlandTopView;->isInOpenChat()Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lher/mod/HerSceneFX;->isGarlandOn(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-static {v1}, Lher/mod/HerSceneFX;->isGarlandTopOn(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_3

    :cond_2
    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iget v2, p0, Lher/mod/HerSceneFX$GarlandTopView;->scaleMul:F

    mul-float/2addr v2, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/high16 v5, 0x41900000    # 18.0f

    const/4 v6, 0x1

    if-nez v3, :cond_7

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v7, 0x42d80000    # 108.0f

    mul-float/2addr v7, v1

    sub-float/2addr v3, v7

    cmpl-float v3, v4, v3

    if-lez v3, :cond_3

    return v0

    :cond_3
    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandTopView;->renderer:Lher/mod/HerSceneFX$GarlandRenderer;

    invoke-virtual {v3, v4, p1, v2}, Lher/mod/HerSceneFX$GarlandRenderer;->hitBulb(FFF)I

    move-result v2

    mul-float/2addr v5, v1

    cmpg-float v3, p1, v5

    if-gtz v3, :cond_4

    const/high16 v3, 0x41400000    # 12.0f

    mul-float/2addr v1, v3

    cmpl-float v1, v4, v1

    if-ltz v1, :cond_4

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v7

    cmpg-float v1, v4, v1

    if-gtz v1, :cond_4

    move v1, v6

    goto :goto_0

    :cond_4
    move v1, v0

    :goto_0
    if-gez v2, :cond_5

    if-nez v1, :cond_5

    return v0

    :cond_5
    iput v2, p0, Lher/mod/HerSceneFX$GarlandTopView;->downBulb:I

    iput v4, p0, Lher/mod/HerSceneFX$GarlandTopView;->downX:F

    iput p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->downY:F

    iput v4, p0, Lher/mod/HerSceneFX$GarlandTopView;->lastMoveX:F

    iput-boolean v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->swiped:Z

    iput-boolean v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->longFired:Z

    if-ltz v2, :cond_6

    iget-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->longPressRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lher/mod/HerSceneFX$GarlandTopView;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->longPressRunnable:Ljava/lang/Runnable;

    const-wide/16 v0, 0x208

    invoke-virtual {p0, p1, v0, v1}, Lher/mod/HerSceneFX$GarlandTopView;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_6
    return v6

    :cond_7
    const/4 v7, 0x2

    const/high16 v8, -0x40800000    # -1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    if-ne v3, v7, :cond_b

    iget v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->lastMoveX:F

    sub-float v0, v4, v0

    iput v4, p0, Lher/mod/HerSceneFX$GarlandTopView;->lastMoveX:F

    iget v2, p0, Lher/mod/HerSceneFX$GarlandTopView;->downX:F

    sub-float v2, v4, v2

    float-to-double v2, v2

    iget v7, p0, Lher/mod/HerSceneFX$GarlandTopView;->downY:F

    sub-float/2addr p1, v7

    float-to-double v10, p1

    invoke-static {v2, v3, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    double-to-float p1, v2

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v2, v1

    cmpl-float p1, p1, v2

    if-lez p1, :cond_8

    iget-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->longPressRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lher/mod/HerSceneFX$GarlandTopView;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_8
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v2, 0x40800000    # 4.0f

    mul-float/2addr v2, v1

    cmpl-float p1, p1, v2

    if-lez p1, :cond_a

    iput-boolean v6, p0, Lher/mod/HerSceneFX$GarlandTopView;->swiped:Z

    const/4 p1, 0x0

    cmpl-float p1, v0, p1

    if-lez p1, :cond_9

    move v8, v9

    :cond_9
    iget p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->tiltVel:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    mul-float/2addr v1, v5

    div-float/2addr v0, v1

    const v1, 0x400ccccd    # 2.2f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr v0, v8

    add-float/2addr p1, v0

    iput p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->tiltVel:F

    iget-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->renderer:Lher/mod/HerSceneFX$GarlandRenderer;

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v9, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr v4, v0

    invoke-virtual {p1, v4, v8}, Lher/mod/HerSceneFX$GarlandRenderer;->triggerWave(FF)V

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->postInvalidateOnAnimation()V

    :cond_a
    return v6

    :cond_b
    const/4 p1, -0x1

    if-ne v3, v6, :cond_f

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->longPressRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lher/mod/HerSceneFX$GarlandTopView;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-boolean v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->longFired:Z

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->swiped:Z

    if-nez v0, :cond_d

    iget v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->downBulb:I

    if-ltz v0, :cond_d

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lher/mod/HerSceneFX$GarlandTopView;->performHapticFeedback(I)Z

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    cmpg-float v0, v4, v0

    if-gez v0, :cond_c

    move v8, v9

    :cond_c
    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->renderer:Lher/mod/HerSceneFX$GarlandRenderer;

    iget v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->downBulb:I

    invoke-virtual {v0, v1, v8, v2}, Lher/mod/HerSceneFX$GarlandRenderer;->triggerBulb(IFF)V

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->postInvalidateOnAnimation()V

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->performClick()Z

    goto :goto_1

    :cond_d
    iget-boolean v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->longFired:Z

    if-nez v0, :cond_e

    iget-boolean v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->swiped:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->renderer:Lher/mod/HerSceneFX$GarlandRenderer;

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v9, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v4, v1

    invoke-virtual {v0, v4, v9}, Lher/mod/HerSceneFX$GarlandRenderer;->triggerWave(FF)V

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->postInvalidateOnAnimation()V

    goto :goto_2

    :cond_e
    :goto_1
    nop

    :goto_2
    iput p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->downBulb:I

    return v6

    :cond_f
    const/4 v1, 0x3

    if-ne v3, v1, :cond_10

    iget-object v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->longPressRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Lher/mod/HerSceneFX$GarlandTopView;->removeCallbacks(Ljava/lang/Runnable;)Z

    iput p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->downBulb:I

    return v0

    :cond_10
    return v0

    :cond_11
    :goto_3
    return v0

    :cond_12
    :goto_4
    return v0
.end method

.method public performClick()Z
    .locals 1

    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method reloadConfig()V
    .locals 3

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandOn(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandTopOn(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {p0, v2}, Lher/mod/HerSceneFX$GarlandTopView;->setVisibility(I)V

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGlowColor(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->color:I

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGlowIntensity(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->power:I

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGlowMode(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->mode:I

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGarlandStyle(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->style:I

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandMulti(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->multiColor:Z

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandBeatOn(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->beatSync:Z

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getGarlandScalePct(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    iput v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->scaleMul:F

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->isGarlandHiddenInChat(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->hideInChat:Z

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getGarlandAlphaPct(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    invoke-virtual {p0, v0}, Lher/mod/HerSceneFX$GarlandTopView;->setAlpha(F)V

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->invalidate()V

    return-void
.end method

.method setRunning(Z)V
    .locals 0

    iput-boolean p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->running:Z

    invoke-direct {p0}, Lher/mod/HerSceneFX$GarlandTopView;->syncSensor()V

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->postInvalidateOnAnimation()V

    :cond_0
    return-void
.end method
