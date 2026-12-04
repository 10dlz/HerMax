.class final Lher/mod/ModGlass$DockController;
.super Ljava/lang/Object;
.source "ModGlass.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModGlass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DockController"
.end annotation


# instance fields
.field animScheduled:Z

.field attached:Z

.field final barRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation
.end field

.field final bgDrawable:Lher/mod/ModGlass$GlassBarDrawable;

.field cardAlpha:I

.field final childCenters:[F

.field final childWidths:[F

.field final dockRect:Landroid/graphics/RectF;

.field downX:F

.field downY:F

.field dragging:Z

.field final fgDrawable:Lher/mod/ModGlass$GlassForegroundDrawable;

.field initialized:Z

.field final insetX:F

.field final insetY:F

.field lastMoveNs:J

.field lastMoveX:F

.field lastNs:J

.field lensRadius:F

.field final lensRect:Landroid/graphics/RectF;

.field lift:F

.field liftVel:F

.field pal:Lher/mod/ModPrefs$Palette;

.field pos:F

.field scaledAnyChild:Z

.field style:I

.field targetLift:F

.field targetPos:F

.field private final ticker:Ljava/lang/Runnable;

.field touchDown:Z

.field final touchSlop:F

.field velocity:F

.field visibleCount:I

.field final visibleViews:[Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xeb

    iput v0, p0, Lher/mod/ModGlass$DockController;->cardAlpha:I

    const/16 v0, 0xc

    new-array v1, v0, [F

    iput-object v1, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    new-array v1, v0, [F

    iput-object v1, p0, Lher/mod/ModGlass$DockController;->childWidths:[F

    new-array v0, v0, [Landroid/view/View;

    iput-object v0, p0, Lher/mod/ModGlass$DockController;->visibleViews:[Landroid/view/View;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    new-instance v0, Lher/mod/ModGlass$DockController$1;

    invoke-direct {v0, p0}, Lher/mod/ModGlass$DockController$1;-><init>(Lher/mod/ModGlass$DockController;)V

    iput-object v0, p0, Lher/mod/ModGlass$DockController;->ticker:Ljava/lang/Runnable;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/ref/WeakReference;

    instance-of v2, p1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    move-object v2, p1

    check-cast v2, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v0, v1}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v1

    iput v1, p0, Lher/mod/ModGlass$DockController;->insetX:F

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {v0, v1}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v1

    iput v1, p0, Lher/mod/ModGlass$DockController;->insetY:F

    const/high16 v1, 0x40e00000    # 7.0f

    invoke-static {v0, v1}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v1

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    int-to-float v0, v0

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lher/mod/ModGlass$DockController;->touchSlop:F

    new-instance v0, Lher/mod/ModGlass$GlassBarDrawable;

    invoke-direct {v0, p0}, Lher/mod/ModGlass$GlassBarDrawable;-><init>(Lher/mod/ModGlass$DockController;)V

    iput-object v0, p0, Lher/mod/ModGlass$DockController;->bgDrawable:Lher/mod/ModGlass$GlassBarDrawable;

    new-instance v0, Lher/mod/ModGlass$GlassForegroundDrawable;

    invoke-direct {v0, p0}, Lher/mod/ModGlass$GlassForegroundDrawable;-><init>(Lher/mod/ModGlass$DockController;)V

    iput-object v0, p0, Lher/mod/ModGlass$DockController;->fgDrawable:Lher/mod/ModGlass$GlassForegroundDrawable;

    invoke-virtual {p1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method

.method static synthetic access$000(Lher/mod/ModGlass$DockController;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->stepPhysics()V

    return-void
.end method

.method private applyChildPreviewScale()V
    .locals 6

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getAlpha()F

    move-result v1

    const v2, 0x3f7d70a4    # 0.99f

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_6

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_4

    :cond_0
    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->refreshVisibleChildren()I

    iget v0, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-gtz v0, :cond_1

    return-void

    :cond_1
    iget v0, p0, Lher/mod/ModGlass$DockController;->pos:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {p0, v0}, Lher/mod/ModGlass$DockController;->clampSlot(I)I

    move-result v0

    iget v1, p0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    const v1, 0x3d99999a    # 0.075f

    goto :goto_0

    :cond_2
    const v1, 0x3d3851ec    # 0.045f

    :goto_0
    const v2, 0x3f87ae14    # 1.06f

    iget v3, p0, Lher/mod/ModGlass$DockController;->lift:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v1, v2

    const/4 v3, 0x1

    iput-boolean v3, p0, Lher/mod/ModGlass$DockController;->scaledAnyChild:Z

    const/4 v3, 0x0

    :goto_1
    iget v4, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-ge v3, v4, :cond_5

    iget-object v4, p0, Lher/mod/ModGlass$DockController;->visibleViews:[Landroid/view/View;

    aget-object v4, v4, v3

    if-nez v4, :cond_3

    goto :goto_3

    :cond_3
    if-ne v3, v0, :cond_4

    move v5, v1

    goto :goto_2

    :cond_4
    move v5, v2

    :goto_2
    invoke-virtual {v4, v5}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setScaleY(F)V

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_5
    return-void

    :cond_6
    :goto_4
    return-void
.end method

.method private clampSlot(I)I
    .locals 2

    iget v0, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return v1

    :cond_0
    iget v0, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private ensureTick()V
    .locals 3

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget v0, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->pos:F

    const/4 v0, 0x0

    iput v0, p0, Lher/mod/ModGlass$DockController;->velocity:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->lift:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->resetChildScales()V

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateDrawables()V

    return-void

    :cond_1
    iget-boolean v1, p0, Lher/mod/ModGlass$DockController;->animScheduled:Z

    if-nez v1, :cond_2

    const/4 v1, 0x1

    iput-boolean v1, p0, Lher/mod/ModGlass$DockController;->animScheduled:Z

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    iput-wide v1, p0, Lher/mod/ModGlass$DockController;->lastNs:J

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->postOnAnimation(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method

.method private nearestSlotForX(F)I
    .locals 5

    iget v0, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-gtz v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    nop

    nop

    const/4 v0, 0x0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    move v2, v1

    move v1, v0

    :goto_0
    iget v3, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-ge v0, v3, :cond_2

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v3, v3, v0

    sub-float v3, p1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v4, v3, v2

    if-gez v4, :cond_1

    nop

    move v1, v0

    move v2, v3

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private resetChildScales()V
    .locals 5

    iget-boolean v0, p0, Lher/mod/ModGlass$DockController;->scaledAnyChild:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->scaledAnyChild:Z

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getAlpha()F

    move-result v2

    const v3, 0x3f7d70a4    # 0.99f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    nop

    :goto_0
    if-ge v0, v2, :cond_3

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setScaleY(F)V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method private stepPhysics()V
    .locals 7

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_6

    iget-boolean v1, p0, Lher/mod/ModGlass$DockController;->attached:Z

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->isActive()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    iget-wide v3, p0, Lher/mod/ModGlass$DockController;->lastNs:J

    sub-long v3, v1, v3

    long-to-float v3, v3

    const v4, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v3, v4

    const v4, 0x3b83126f    # 0.004f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v5, 0x3d03126f    # 0.032f

    invoke-static {v5, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iput-wide v1, p0, Lher/mod/ModGlass$DockController;->lastNs:J

    iget-boolean v1, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    if-nez v1, :cond_1

    iget v1, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iget v2, p0, Lher/mod/ModGlass$DockController;->pos:F

    sub-float/2addr v1, v2

    const/high16 v2, 0x43a50000    # 330.0f

    mul-float/2addr v1, v2

    iget v2, p0, Lher/mod/ModGlass$DockController;->velocity:F

    const/high16 v5, 0x41c00000    # 24.0f

    mul-float/2addr v2, v5

    sub-float/2addr v1, v2

    iget v2, p0, Lher/mod/ModGlass$DockController;->velocity:F

    mul-float/2addr v1, v3

    add-float/2addr v2, v1

    iput v2, p0, Lher/mod/ModGlass$DockController;->velocity:F

    iget v1, p0, Lher/mod/ModGlass$DockController;->pos:F

    iget v2, p0, Lher/mod/ModGlass$DockController;->velocity:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iput v1, p0, Lher/mod/ModGlass$DockController;->pos:F

    :cond_1
    iget-boolean v1, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    const/4 v2, 0x0

    if-nez v1, :cond_2

    iget-boolean v1, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    if-nez v1, :cond_2

    iget v1, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iget v5, p0, Lher/mod/ModGlass$DockController;->pos:F

    sub-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v5, 0x3d6147ae    # 0.055f

    cmpg-float v1, v1, v5

    if-gez v1, :cond_2

    iget v1, p0, Lher/mod/ModGlass$DockController;->velocity:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v5, 0x3e99999a    # 0.3f

    cmpg-float v1, v1, v5

    if-gez v1, :cond_2

    iput v2, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    :cond_2
    iget v1, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iget v5, p0, Lher/mod/ModGlass$DockController;->lift:F

    sub-float/2addr v1, v5

    const/high16 v5, 0x438c0000    # 280.0f

    mul-float/2addr v1, v5

    iget v5, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    const/high16 v6, 0x41a80000    # 21.0f

    mul-float/2addr v5, v6

    sub-float/2addr v1, v5

    iget v5, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    mul-float/2addr v1, v3

    add-float/2addr v5, v1

    iput v5, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    iget v1, p0, Lher/mod/ModGlass$DockController;->lift:F

    iget v5, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    mul-float/2addr v5, v3

    add-float/2addr v1, v5

    const v3, 0x3f970a3d    # 1.18f

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lher/mod/ModGlass$DockController;->lift:F

    iget-boolean v1, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    if-nez v1, :cond_3

    iget v1, p0, Lher/mod/ModGlass$DockController;->velocity:F

    const v3, 0x3f59999a    # 0.85f

    mul-float/2addr v1, v3

    iput v1, p0, Lher/mod/ModGlass$DockController;->velocity:F

    :cond_3
    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->applyChildPreviewScale()V

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateDrawables()V

    iget-boolean v1, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    const/4 v3, 0x1

    if-nez v1, :cond_4

    iget-boolean v1, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    if-nez v1, :cond_4

    iget v1, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iget v5, p0, Lher/mod/ModGlass$DockController;->pos:F

    sub-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v5, 0x3b449ba6    # 0.003f

    cmpg-float v1, v1, v5

    if-gez v1, :cond_4

    iget v1, p0, Lher/mod/ModGlass$DockController;->velocity:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v5, 0x3c23d70a    # 0.01f

    cmpg-float v1, v1, v5

    if-gez v1, :cond_4

    iget v1, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iget v6, p0, Lher/mod/ModGlass$DockController;->lift:F

    sub-float/2addr v1, v6

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v4

    if-gez v1, :cond_4

    iget v1, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v5

    if-gez v1, :cond_4

    move v1, v3

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_5

    iget v0, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->pos:F

    iput v2, p0, Lher/mod/ModGlass$DockController;->velocity:F

    iget v0, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->lift:F

    iput v2, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->resetChildScales()V

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateDrawables()V

    goto :goto_1

    :cond_5
    iput-boolean v3, p0, Lher/mod/ModGlass$DockController;->animScheduled:Z

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->postOnAnimation(Ljava/lang/Runnable;)V

    :goto_1
    return-void

    :cond_6
    :goto_2
    return-void
.end method

.method private stopTicker()V
    .locals 2

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->animScheduled:Z

    return-void
.end method

.method private updateDragTo(F)V
    .locals 6

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p0, Lher/mod/ModGlass$DockController;->lastMoveNs:J

    sub-long v2, v0, v2

    long-to-float v2, v2

    const v3, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v2, v3

    const v3, 0x3d23d70a    # 0.04f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3b83126f    # 0.004f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput-wide v0, p0, Lher/mod/ModGlass$DockController;->lastMoveNs:J

    invoke-direct {p0, p1}, Lher/mod/ModGlass$DockController;->xToContinuousSlot(F)F

    move-result v0

    iget v1, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    const v3, 0x3e3851ec    # 0.18f

    add-float/2addr v1, v3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, -0x41c7ae14    # -0.18f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget v1, p0, Lher/mod/ModGlass$DockController;->pos:F

    iget v3, p0, Lher/mod/ModGlass$DockController;->pos:F

    iget v4, p0, Lher/mod/ModGlass$DockController;->pos:F

    sub-float v4, v0, v4

    const v5, 0x3f0f5c29    # 0.56f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    iput v3, p0, Lher/mod/ModGlass$DockController;->pos:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iget v0, p0, Lher/mod/ModGlass$DockController;->pos:F

    sub-float/2addr v0, v1

    div-float/2addr v0, v2

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, -0x3ea00000    # -14.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lher/mod/ModGlass$DockController;->velocity:F

    iput p1, p0, Lher/mod/ModGlass$DockController;->lastMoveX:F

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->applyChildPreviewScale()V

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateDrawables()V

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->ensureTick()V

    return-void
.end method

.method private xToContinuousSlot(F)F
    .locals 8

    iget v0, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    const/4 v3, 0x0

    aget v0, v0, v3

    cmpg-float v0, p1, v0

    const/high16 v4, 0x3f800000    # 1.0f

    if-gtz v0, :cond_1

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v0, v0, v2

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v1, v1, v3

    sub-float/2addr v0, v1

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v1, v1, v3

    sub-float/2addr p1, v1

    div-float/2addr p1, v0

    return p1

    :cond_1
    iget-object v0, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    iget v5, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v5, v2

    aget v0, v0, v5

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_2

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    iget v1, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v1, v2

    aget v0, v0, v1

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    iget v3, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    add-int/lit8 v3, v3, -0x2

    aget v1, v1, v3

    sub-float/2addr v0, v1

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget v1, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    iget v4, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v4, v2

    aget v2, v3, v4

    sub-float/2addr p1, v2

    div-float/2addr p1, v0

    add-float/2addr v1, p1

    return v1

    :cond_2
    nop

    :goto_0
    iget v0, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v0, v2

    if-ge v3, v0, :cond_4

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v0, v0, v3

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    add-int/lit8 v6, v3, 0x1

    aget v5, v5, v6

    cmpl-float v7, p1, v0

    if-ltz v7, :cond_3

    cmpg-float v7, p1, v5

    if-gtz v7, :cond_3

    sub-float/2addr v5, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v1

    int-to-float v2, v3

    sub-float/2addr p1, v0

    div-float/2addr p1, v1

    add-float/2addr v2, p1

    return v2

    :cond_3
    move v3, v6

    goto :goto_0

    :cond_4
    return v1
.end method


# virtual methods
.method configure(ILher/mod/ModPrefs$Palette;I)V
    .locals 0

    iput p1, p0, Lher/mod/ModGlass$DockController;->style:I

    iput-object p2, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iput p3, p0, Lher/mod/ModGlass$DockController;->cardAlpha:I

    return-void
.end method

.method deactivate()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lher/mod/ModGlass$DockController;->style:I

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    const/4 v0, 0x0

    iput v0, p0, Lher/mod/ModGlass$DockController;->lift:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->velocity:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->stopTicker()V

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->resetChildScales()V

    return-void
.end method

.method findSelectedSlot()I
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget v2, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->visibleViews:[Landroid/view/View;

    aget-object v2, v2, v1

    if-eqz v2, :cond_0

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->visibleViews:[Landroid/view/View;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Landroid/view/View;->isSelected()Z

    move-result v2

    if-eqz v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    iget v1, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-lez v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, -0x1

    :goto_1
    return v0
.end method

.method handleDispatchTouch(Landroid/view/MotionEvent;)V
    .locals 2

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    if-lez v1, :cond_5

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->isActive()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    :pswitch_1
    iput-boolean v1, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    iget-boolean p1, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    if-nez p1, :cond_4

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->ensureTick()V

    goto :goto_1

    :pswitch_2
    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->refreshVisibleChildren()I

    iget v0, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-gtz v0, :cond_2

    return-void

    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    iput-boolean v1, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lher/mod/ModGlass$DockController;->downX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lher/mod/ModGlass$DockController;->downY:F

    iget p1, p0, Lher/mod/ModGlass$DockController;->downX:F

    iput p1, p0, Lher/mod/ModGlass$DockController;->lastMoveX:F

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lher/mod/ModGlass$DockController;->lastMoveNs:J

    iget p1, p0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    const p1, 0x3f666666    # 0.9f

    goto :goto_0

    :cond_3
    const p1, 0x3f266666    # 0.65f

    :goto_0
    iput p1, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->ensureTick()V

    nop

    :cond_4
    :goto_1
    return-void

    :cond_5
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method handleInterceptTouch(Landroid/view/MotionEvent;)Z
    .locals 6

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->isActive()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->refreshVisibleChildren()I

    iget v2, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    const/4 v3, 0x1

    if-gt v2, v3, :cond_2

    return v1

    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_4

    iget-boolean v2, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    if-nez v2, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v4, p0, Lher/mod/ModGlass$DockController;->downX:F

    sub-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iget v5, p0, Lher/mod/ModGlass$DockController;->downY:F

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget v5, p0, Lher/mod/ModGlass$DockController;->touchSlop:F

    cmpl-float v5, v2, v5

    if-lez v5, :cond_4

    const v5, 0x3f8ccccd    # 1.1f

    mul-float/2addr v4, v5

    cmpl-float v2, v2, v4

    if-lez v2, :cond_4

    iput-boolean v3, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, p0, Lher/mod/ModGlass$DockController;->lastMoveX:F

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    iput-wide v1, p0, Lher/mod/ModGlass$DockController;->lastMoveNs:J

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lher/mod/ModGlass$DockController;->updateDragTo(F)V

    return v3

    :cond_4
    return v1

    :cond_5
    :goto_0
    return v1
.end method

.method handleTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->isActive()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->refreshVisibleChildren()I

    iget v0, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-gtz v0, :cond_1

    return v1

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_0

    return v1

    :pswitch_0
    iput-boolean v1, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    iput-boolean v1, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->findSelectedSlot()I

    move-result p1

    if-ltz p1, :cond_2

    int-to-float p1, p1

    iput p1, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    :cond_2
    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->ensureTick()V

    return v3

    :pswitch_1
    iget-boolean v0, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    if-nez v0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lher/mod/ModGlass$DockController;->downX:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lher/mod/ModGlass$DockController;->touchSlop:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    iput-boolean v3, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    :cond_3
    iget-boolean v0, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    if-eqz v0, :cond_4

    iput v2, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lher/mod/ModGlass$DockController;->updateDragTo(F)V

    :cond_4
    return v3

    :pswitch_2
    iget-boolean v0, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    iput-boolean v1, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    iput-boolean v1, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    if-eqz v0, :cond_5

    iget p1, p0, Lher/mod/ModGlass$DockController;->pos:F

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-direct {p0, p1}, Lher/mod/ModGlass$DockController;->clampSlot(I)I

    move-result p1

    goto :goto_0

    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lher/mod/ModGlass$DockController;->nearestSlotForX(F)I

    move-result p1

    :goto_0
    int-to-float v1, p1

    iput v1, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iput v2, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->ensureTick()V

    if-ltz p1, :cond_7

    iget v1, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-ge p1, v1, :cond_7

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->visibleViews:[Landroid/view/View;

    aget-object p1, v1, p1

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z

    move-result v1

    if-eqz v1, :cond_6

    if-nez v0, :cond_7

    :cond_6
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    :cond_7
    return v3

    :pswitch_3
    iput-boolean v3, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    iput-boolean v1, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lher/mod/ModGlass$DockController;->downX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lher/mod/ModGlass$DockController;->downY:F

    iget p1, p0, Lher/mod/ModGlass$DockController;->downX:F

    iput p1, p0, Lher/mod/ModGlass$DockController;->lastMoveX:F

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lher/mod/ModGlass$DockController;->lastMoveNs:J

    iget p1, p0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_8

    const p1, 0x3f666666    # 0.9f

    goto :goto_1

    :cond_8
    const p1, 0x3f266666    # 0.65f

    :goto_1
    iput p1, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->ensureTick()V

    return v3

    :cond_9
    :goto_2
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method invalidateDrawables()V
    .locals 1

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->bgDrawable:Lher/mod/ModGlass$GlassBarDrawable;

    invoke-virtual {v0}, Lher/mod/ModGlass$GlassBarDrawable;->invalidateSelf()V

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->fgDrawable:Lher/mod/ModGlass$GlassForegroundDrawable;

    invoke-virtual {v0}, Lher/mod/ModGlass$GlassForegroundDrawable;->invalidateSelf()V

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->invalidate()V

    :cond_0
    return-void
.end method

.method isActive()Z
    .locals 3

    iget v0, p0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->attached:Z

    invoke-static {p1}, Lher/mod/ModGlass;->access$100(Landroid/view/View;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lher/mod/ModGlass$DockController;->syncSelectionFromBar(Z)V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lher/mod/ModGlass$DockController;->attached:Z

    iput-boolean p1, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    iput-boolean p1, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->stopTicker()V

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->resetChildScales()V

    return-void
.end method

.method refreshVisibleChildren()I
    .locals 7

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    iput v1, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    nop

    :goto_0
    if-ge v1, v2, :cond_2

    iget v3, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    iget-object v4, p0, Lher/mod/ModGlass$DockController;->visibleViews:[Landroid/view/View;

    array-length v4, v4

    if-ge v3, v4, :cond_2

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v4

    if-lez v4, :cond_1

    iget-object v4, p0, Lher/mod/ModGlass$DockController;->visibleViews:[Landroid/view/View;

    iget v5, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    aput-object v3, v4, v5

    iget-object v4, p0, Lher/mod/ModGlass$DockController;->childWidths:[F

    iget v5, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    aput v6, v4, v5

    iget-object v4, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    iget v5, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v6

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v3

    add-int/2addr v6, v3

    int-to-float v3, v6

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v3, v6

    aput v3, v4, v5

    iget v3, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    iget v0, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    return v0
.end method

.method syncSelectionFromBar(Z)V
    .locals 6

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->isActive()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->refreshVisibleChildren()I

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->findSelectedSlot()I

    move-result v1

    if-gez v1, :cond_1

    return-void

    :cond_1
    nop

    const v2, 0x7f610031

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Ljava/lang/Integer;

    if-eqz v4, :cond_2

    check-cast v3, Ljava/lang/Integer;

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    iget-boolean v4, p0, Lher/mod/ModGlass$DockController;->initialized:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_8

    if-nez v3, :cond_3

    goto/16 :goto_2

    :cond_3
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v1, v3, :cond_4

    if-eqz p1, :cond_7

    iget v3, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    int-to-float v4, v1

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3c23d70a    # 0.01f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_7

    :cond_4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    iget-boolean v2, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    if-nez v2, :cond_7

    int-to-float v1, v1

    iput v1, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_6

    if-eqz p1, :cond_6

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result p1

    if-lez p1, :cond_6

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iget p1, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iget v0, p0, Lher/mod/ModGlass$DockController;->pos:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3d4ccccd    # 0.05f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_5

    iget v0, p0, Lher/mod/ModGlass$DockController;->velocity:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3f99999a    # 1.2f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_5

    iget v0, p0, Lher/mod/ModGlass$DockController;->velocity:F

    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result p1

    const v1, 0x400ccccd    # 2.2f

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    iput v0, p0, Lher/mod/ModGlass$DockController;->velocity:F

    :cond_5
    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->ensureTick()V

    goto :goto_1

    :cond_6
    iput v1, p0, Lher/mod/ModGlass$DockController;->pos:F

    iput v5, p0, Lher/mod/ModGlass$DockController;->velocity:F

    iput v5, p0, Lher/mod/ModGlass$DockController;->lift:F

    iput v5, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iput v5, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->resetChildScales()V

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateDrawables()V

    :cond_7
    :goto_1
    return-void

    :cond_8
    :goto_2
    const/4 p1, 0x1

    iput-boolean p1, p0, Lher/mod/ModGlass$DockController;->initialized:Z

    int-to-float p1, v1

    iput p1, p0, Lher/mod/ModGlass$DockController;->pos:F

    iput p1, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iput v5, p0, Lher/mod/ModGlass$DockController;->velocity:F

    iput v5, p0, Lher/mod/ModGlass$DockController;->lift:F

    iput v5, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iput v5, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateDrawables()V

    return-void

    :cond_9
    :goto_3
    return-void
.end method

.method updateGeometry(II)Z
    .locals 12

    const/4 v0, 0x0

    if-lez p1, :cond_d

    if-gtz p2, :cond_0

    goto/16 :goto_7

    :cond_0
    iget-object v1, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_2

    return v0

    :cond_2
    iget v3, p0, Lher/mod/ModGlass$DockController;->insetX:F

    int-to-float p1, p1

    const v4, 0x3da3d70a    # 0.08f

    mul-float/2addr v4, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iget v4, p0, Lher/mod/ModGlass$DockController;->insetY:F

    int-to-float p2, p2

    const v5, 0x3e0f5c29    # 0.14f

    mul-float/2addr v5, p2

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    sub-float/2addr p1, v3

    sub-float/2addr p2, v4

    invoke-virtual {v5, v3, v4, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->refreshVisibleChildren()I

    iget p1, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-gtz p1, :cond_3

    return v0

    :cond_3
    iget-boolean p1, p0, Lher/mod/ModGlass$DockController;->initialized:Z

    const/4 p2, 0x1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->findSelectedSlot()I

    move-result p1

    if-ltz p1, :cond_4

    int-to-float v3, p1

    iput v3, p0, Lher/mod/ModGlass$DockController;->pos:F

    iput v3, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iput-boolean p2, p0, Lher/mod/ModGlass$DockController;->initialized:Z

    if-eqz v1, :cond_4

    const v3, 0x7f610031

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, v3, p1}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    :cond_4
    iget p1, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    const/high16 v1, 0x43080000    # 136.0f

    const/high16 v3, 0x41000000    # 8.0f

    const/4 v4, 0x0

    const/4 v5, 0x2

    if-ne p1, p2, :cond_5

    iget-object p1, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget p1, p1, v0

    iget-object v6, p0, Lher/mod/ModGlass$DockController;->childWidths:[F

    aget v0, v6, v0

    invoke-static {v2, v3}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v3

    add-float/2addr v0, v3

    invoke-static {v2, v1}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto/16 :goto_2

    :cond_5
    iget p1, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr p1, p2

    int-to-float p1, p1

    const v6, 0x3e6147ae    # 0.22f

    add-float/2addr p1, v6

    iget v6, p0, Lher/mod/ModGlass$DockController;->pos:F

    invoke-static {p1, v6}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const v6, -0x419eb852    # -0.22f

    invoke-static {v6, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    cmpg-float v6, p1, v4

    if-gtz v6, :cond_6

    iget-object v6, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v6, v6, p2

    iget-object v7, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v7, v7, v0

    sub-float/2addr v6, v7

    iget-object v7, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v7, v7, v0

    mul-float/2addr p1, v6

    add-float/2addr v7, p1

    iget-object p1, p0, Lher/mod/ModGlass$DockController;->childWidths:[F

    aget p1, p1, v0

    goto :goto_1

    :cond_6
    iget v0, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v0, p2

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_7

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    iget v6, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v6, p2

    aget v0, v0, v6

    iget-object v6, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    iget v7, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v7, v5

    aget v6, v6, v7

    sub-float/2addr v0, v6

    iget-object v6, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    iget v7, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v7, p2

    aget v6, v6, v7

    iget v7, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v7, p2

    int-to-float v7, v7

    sub-float/2addr p1, v7

    mul-float/2addr p1, v0

    add-float/2addr v6, p1

    iget-object p1, p0, Lher/mod/ModGlass$DockController;->childWidths:[F

    iget v0, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v0, p2

    aget p1, p1, v0

    move v7, v6

    goto :goto_1

    :cond_7
    float-to-double v6, p1

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v0, v6

    iget v6, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v6, p2

    add-int/lit8 v7, v0, 0x1

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-float v7, v0

    sub-float/2addr p1, v7

    iget-object v7, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v7, v7, v0

    iget-object v8, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v8, v8, v6

    iget-object v9, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v9, v9, v0

    sub-float/2addr v8, v9

    mul-float/2addr v8, p1

    add-float/2addr v7, v8

    iget-object v8, p0, Lher/mod/ModGlass$DockController;->childWidths:[F

    aget v8, v8, v0

    iget-object v9, p0, Lher/mod/ModGlass$DockController;->childWidths:[F

    aget v6, v9, v6

    iget-object v9, p0, Lher/mod/ModGlass$DockController;->childWidths:[F

    aget v0, v9, v0

    sub-float/2addr v6, v0

    mul-float/2addr v6, p1

    add-float p1, v8, v6

    :goto_1
    const/high16 v0, 0x42b00000    # 88.0f

    invoke-static {v2, v0}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v0

    iget-object v6, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    iget v8, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    int-to-float v8, v8

    div-float/2addr v6, v8

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {v2, v8}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v8

    add-float/2addr v6, v8

    invoke-static {v0, v6}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v2, v1}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x42800000    # 64.0f

    invoke-static {v2, v1}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v1

    invoke-static {v2, v3}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v3

    add-float/2addr p1, v3

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    move p1, v7

    :goto_2
    iget v1, p0, Lher/mod/ModGlass$DockController;->velocity:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v3, 0x3cf5c28f    # 0.03f

    mul-float/2addr v1, v3

    const v6, 0x3ea3d70a    # 0.32f

    invoke-static {v6, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget v6, p0, Lher/mod/ModGlass$DockController;->style:I

    if-ne v6, v5, :cond_8

    const v3, 0x3d99999a    # 0.075f

    :cond_8
    iget v6, p0, Lher/mod/ModGlass$DockController;->lift:F

    mul-float/2addr v3, v6

    const/high16 v6, 0x3f800000    # 1.0f

    add-float/2addr v3, v6

    add-float/2addr v3, v1

    mul-float/2addr v0, v3

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v2, v3}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v3

    sub-float/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x40600000    # 3.5f

    invoke-static {v2, v1}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v1

    iget v3, p0, Lher/mod/ModGlass$DockController;->style:I

    if-ne v3, v5, :cond_9

    const v3, 0x4109999a    # 8.6f

    goto :goto_3

    :cond_9
    const/high16 v3, 0x40000000    # 2.0f

    :goto_3
    invoke-static {v2, v3}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v3

    iget v7, p0, Lher/mod/ModGlass$DockController;->lift:F

    mul-float/2addr v3, v7

    iget-object v7, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    add-float/2addr v7, v1

    sub-float/2addr v7, v3

    iget-object v8, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v8, v1

    add-float/2addr v8, v3

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v0

    iget v9, p0, Lher/mod/ModGlass$DockController;->style:I

    const/high16 v10, 0x40400000    # 3.0f

    if-ne v9, v5, :cond_a

    move v9, v4

    goto :goto_4

    :cond_a
    move v9, v10

    :goto_4
    invoke-static {v2, v9}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v9

    add-float/2addr v3, v9

    iget-object v9, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->right:F

    sub-float/2addr v9, v0

    iget v11, p0, Lher/mod/ModGlass$DockController;->style:I

    if-ne v11, v5, :cond_b

    goto :goto_5

    :cond_b
    move v4, v10

    :goto_5
    invoke-static {v2, v4}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v2

    sub-float/2addr v9, v2

    cmpg-float v2, v3, v9

    if-gtz v2, :cond_c

    invoke-static {v9, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    goto :goto_6

    :cond_c
    iget-object p1, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    :goto_6
    iget-object v2, p0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    sub-float v3, p1, v0

    add-float/2addr p1, v0

    invoke-virtual {v2, v3, v7, p1, v8}, Landroid/graphics/RectF;->set(FFFF)V

    sub-float/2addr v8, v7

    mul-float/2addr v8, v1

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lher/mod/ModGlass$DockController;->lensRadius:F

    return p2

    :cond_d
    :goto_7
    return v0
.end method
