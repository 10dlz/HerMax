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


# static fields
.field private static final MESH_COLS:I = 0x2c

.field private static final MESH_ROWS:I = 0xe


# instance fields
.field final amberMeshPaint:Landroid/graphics/Paint;

.field final amberVerts:[F

.field animBoostUntilMs:J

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

.field cachedBmpH:I

.field cachedBmpW:I

.field cardAlpha:I

.field final childCenters:[F

.field final childWidths:[F

.field compositeBmp:Landroid/graphics/Bitmap;

.field compositeCanvas:Landroid/graphics/Canvas;

.field final cyanMeshPaint:Landroid/graphics/Paint;

.field final cyanVerts:[F

.field final density:F

.field dockBgBmp:Landroid/graphics/Bitmap;

.field dockBgCanvas:Landroid/graphics/Canvas;

.field dockBgDirty:Z

.field final dockRect:Landroid/graphics/RectF;

.field final domeDarkRadial:Landroid/graphics/RadialGradient;

.field final domeLightRadial:Landroid/graphics/RadialGradient;

.field final domePaint:Landroid/graphics/Paint;

.field final domeTopSheen:Landroid/graphics/LinearGradient;

.field downX:F

.field downY:F

.field dragging:Z

.field final fillPaint:Landroid/graphics/Paint;

.field final fresnelRimDark:Landroid/graphics/LinearGradient;

.field final fresnelRimLight:Landroid/graphics/LinearGradient;

.field hoverSlot:I

.field initialized:Z

.field final innerBezelPath:Landroid/graphics/Path;

.field final innerBezelRect:Landroid/graphics/RectF;

.field lastMoveNs:J

.field lastNs:J

.field lastTabsCaptureMs:J

.field final lensPath:Landroid/graphics/Path;

.field lensRadius:F

.field final lensRect:Landroid/graphics/RectF;

.field lift:F

.field liftVel:F

.field final meshPaint:Landroid/graphics/Paint;

.field final meshVerts:[F

.field pal:Lher/mod/ModPrefs$Palette;

.field final pillRect:Landroid/graphics/RectF;

.field pos:F

.field final prismSweep:Landroid/graphics/SweepGradient;

.field final restPillRimDark:Landroid/graphics/LinearGradient;

.field final restPillRimLight:Landroid/graphics/LinearGradient;

.field final rimPaint:Landroid/graphics/Paint;

.field final rimRect:Landroid/graphics/RectF;

.field final runwayH:F

.field final runwayV:F

.field final shaderMatrix:Landroid/graphics/Matrix;

.field final shadowPaint:Landroid/graphics/Paint;

.field final shadowRect:Landroid/graphics/RectF;

.field style:I

.field tabsBmp:Landroid/graphics/Bitmap;

.field tabsCanvas:Landroid/graphics/Canvas;

.field tabsDirty:Z

.field targetLift:F

.field targetPos:F

.field private final ticker:Ljava/lang/Runnable;

.field tintedDragPreview:Z

.field touchDown:Z

.field final touchSlop:F

.field velocity:F

.field visibleCount:I

.field final visibleViews:[Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const/16 v2, 0xeb

    iput v2, v0, Lher/mod/ModGlass$DockController;->cardAlpha:I

    const/16 v2, 0xc

    new-array v3, v2, [F

    iput-object v3, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    new-array v3, v2, [F

    iput-object v3, v0, Lher/mod/ModGlass$DockController;->childWidths:[F

    new-array v2, v2, [Landroid/view/View;

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->visibleViews:[Landroid/view/View;

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->innerBezelRect:Landroid/graphics/RectF;

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->lensPath:Landroid/graphics/Path;

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->innerBezelPath:Landroid/graphics/Path;

    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    const/16 v2, 0x546

    new-array v3, v2, [F

    iput-object v3, v0, Lher/mod/ModGlass$DockController;->meshVerts:[F

    new-array v3, v2, [F

    iput-object v3, v0, Lher/mod/ModGlass$DockController;->cyanVerts:[F

    new-array v2, v2, [F

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->amberVerts:[F

    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->shadowPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    const/4 v4, 0x3

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->meshPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->cyanMeshPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->amberMeshPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/RadialGradient;

    const v5, 0x16ffffff

    const v6, 0x3effffff    # 0.49999997f

    const v12, 0xffffff

    const v7, 0x5ffffff

    filled-new-array {v12, v7, v5, v6}, [I

    move-result-object v9

    const/4 v13, 0x4

    new-array v10, v13, [F

    fill-array-data v10, :array_0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    move-object v5, v2

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->domeDarkRadial:Landroid/graphics/RadialGradient;

    new-instance v2, Landroid/graphics/RadialGradient;

    const v5, 0x30ffffff

    const v6, 0x5effffff

    const v7, 0x4ffffff

    const v8, 0xeffffff

    filled-new-array {v7, v8, v5, v6}, [I

    move-result-object v18

    new-array v5, v13, [F

    fill-array-data v5, :array_1

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    move-object v14, v2

    move-object/from16 v19, v5

    invoke-direct/range {v14 .. v20}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->domeLightRadial:Landroid/graphics/RadialGradient;

    new-instance v2, Landroid/graphics/LinearGradient;

    const v5, 0x20ffffff

    const v6, 0x48ffffff

    const v7, 0x8ffffff

    filled-new-array {v6, v7, v12, v12, v5}, [I

    move-result-object v26

    const/4 v5, 0x5

    new-array v5, v5, [F

    fill-array-data v5, :array_2

    sget-object v28, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v22, 0x0

    const/high16 v23, -0x40800000    # -1.0f

    const/16 v24, 0x0

    const/high16 v25, 0x3f800000    # 1.0f

    move-object/from16 v21, v2

    move-object/from16 v27, v5

    invoke-direct/range {v21 .. v28}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->domeTopSheen:Landroid/graphics/LinearGradient;

    new-instance v2, Landroid/graphics/SweepGradient;

    const/4 v5, 0x7

    new-array v8, v5, [I

    fill-array-data v8, :array_3

    new-array v5, v5, [F

    fill-array-data v5, :array_4

    const/4 v9, 0x0

    invoke-direct {v2, v9, v9, v8, v5}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->prismSweep:Landroid/graphics/SweepGradient;

    new-instance v2, Landroid/graphics/LinearGradient;

    const v5, 0x1affffff

    const v8, -0x73001d44

    const v9, -0x15000001

    filled-new-array {v9, v5, v7, v8}, [I

    move-result-object v19

    new-array v5, v13, [F

    fill-array-data v5, :array_5

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v16, -0x40800000    # -1.0f

    const/16 v17, 0x0

    const/high16 v18, 0x3f800000    # 1.0f

    move-object v14, v2

    move-object/from16 v20, v5

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->fresnelRimDark:Landroid/graphics/LinearGradient;

    new-instance v2, Landroid/graphics/LinearGradient;

    const v5, 0x18ffffff

    const v7, -0x47000001

    const/4 v8, -0x1

    filled-new-array {v8, v6, v5, v7}, [I

    move-result-object v27

    new-array v5, v13, [F

    fill-array-data v5, :array_6

    sget-object v29, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v23, 0x0

    const/high16 v24, -0x40800000    # -1.0f

    const/16 v25, 0x0

    const/high16 v26, 0x3f800000    # 1.0f

    move-object/from16 v22, v2

    move-object/from16 v28, v5

    invoke-direct/range {v22 .. v29}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->fresnelRimLight:Landroid/graphics/LinearGradient;

    new-instance v2, Landroid/graphics/LinearGradient;

    const v5, 0x6ffffff

    const v6, 0x10ffffff

    const v7, 0x2cffffff

    filled-new-array {v7, v5, v6}, [I

    move-result-object v14

    new-array v15, v4, [F

    fill-array-data v15, :array_7

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/high16 v11, -0x40800000    # -1.0f

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    move-object v9, v2

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->restPillRimDark:Landroid/graphics/LinearGradient;

    new-instance v2, Landroid/graphics/LinearGradient;

    const v5, 0x22ffffff

    const v6, 0x44ffffff    # 2047.9999f

    const v7, -0x33000001    # -1.3421772E8f

    filled-new-array {v7, v5, v6}, [I

    move-result-object v22

    new-array v4, v4, [F

    fill-array-data v4, :array_8

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v18, 0x0

    const/high16 v19, -0x40800000    # -1.0f

    const/16 v20, 0x0

    const/high16 v21, 0x3f800000    # 1.0f

    move-object/from16 v17, v2

    move-object/from16 v23, v4

    invoke-direct/range {v17 .. v24}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->restPillRimLight:Landroid/graphics/LinearGradient;

    iput-boolean v3, v0, Lher/mod/ModGlass$DockController;->dockBgDirty:Z

    iput-boolean v3, v0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    const-wide/16 v2, 0x0

    iput-wide v2, v0, Lher/mod/ModGlass$DockController;->lastTabsCaptureMs:J

    iput-wide v2, v0, Lher/mod/ModGlass$DockController;->animBoostUntilMs:J

    iput v8, v0, Lher/mod/ModGlass$DockController;->hoverSlot:I

    new-instance v2, Lher/mod/ModGlass$DockController$1;

    invoke-direct {v2, v0}, Lher/mod/ModGlass$DockController$1;-><init>(Lher/mod/ModGlass$DockController;)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->ticker:Ljava/lang/Runnable;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/ref/WeakReference;

    instance-of v4, v1, Landroid/view/ViewGroup;

    if-eqz v4, :cond_0

    move-object v4, v1

    check-cast v4, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    invoke-direct {v3, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v3, v0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    iput v3, v0, Lher/mod/ModGlass$DockController;->density:F

    const/high16 v3, 0x41500000    # 13.0f

    iget v4, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v4, v3

    iput v4, v0, Lher/mod/ModGlass$DockController;->runwayV:F

    const/high16 v3, 0x41000000    # 8.0f

    iget v4, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v4, v3

    iput v4, v0, Lher/mod/ModGlass$DockController;->runwayH:F

    const/high16 v3, 0x40c00000    # 6.0f

    iget v4, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v4, v3

    invoke-static {v2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f400000    # 0.75f

    mul-float/2addr v2, v3

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, v0, Lher/mod/ModGlass$DockController;->touchSlop:F

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->shadowPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->cyanMeshPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/PorterDuffColorFilter;

    const v4, -0xc71b01

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v4, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->amberMeshPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/PorterDuffColorFilter;

    const/16 v4, -0x65da

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v4, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {v1, v0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f147ae1    # 0.58f
        0x3f51eb85    # 0.82f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f0f5c29    # 0.56f
        0x3f4ccccd    # 0.8f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3e6147ae    # 0.22f
        0x3ed70a3d    # 0.42f
        0x3f51eb85    # 0.82f
        0x3f800000    # 1.0f
    .end array-data

    :array_3
    .array-data 4
        -0xf000001
        -0x17c31d01
        -0x29628701    # -8.65715E13f
        -0x150065d8
        -0x27000f34
        -0x17c72301
        -0xf000001
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x3e0f5c29    # 0.14f
        0x3e99999a    # 0.3f
        0x3ef5c28f    # 0.48f
        0x3f23d70a    # 0.64f
        0x3f51eb85    # 0.82f
        0x3f800000    # 1.0f
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x3e99999a    # 0.3f
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x3e99999a    # 0.3f
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_8
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic access$000(Lher/mod/ModGlass$DockController;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->stepPhysics()V

    return-void
.end method

.method private applyDragPreviewTints(I)V
    .locals 7

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v0, :cond_7

    iget v0, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-gtz v0, :cond_0

    goto :goto_4

    :cond_0
    iget-object v0, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget v0, v0, Lher/mod/ModPrefs$Palette;->accent:I

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v1, v1, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v1, :cond_1

    const v1, -0x696358

    goto :goto_0

    :cond_1
    const v1, -0x9b9386

    :goto_0
    const/4 v2, 0x1

    iput-boolean v2, p0, Lher/mod/ModGlass$DockController;->tintedDragPreview:Z

    const/4 v2, 0x0

    :goto_1
    iget v3, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-ge v2, v3, :cond_6

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->visibleViews:[Landroid/view/View;

    aget-object v3, v3, v2

    if-nez v3, :cond_2

    goto :goto_3

    :cond_2
    if-ne v2, p1, :cond_3

    move v4, v0

    goto :goto_2

    :cond_3
    move v4, v1

    :goto_2
    const v5, 0x7f09042d

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    instance-of v6, v5, Landroid/widget/ImageView;

    if-eqz v6, :cond_4

    check-cast v5, Landroid/widget/ImageView;

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v5, v4, v6}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_4
    const v5, 0x7f09042e

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    instance-of v5, v3, Landroid/widget/TextView;

    if-eqz v5, :cond_5

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_5
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    return-void

    :cond_7
    :goto_4
    return-void
.end method

.method private buildOpticalRefractionMeshes(IIF)V
    .locals 21

    move-object/from16 v0, p0

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    mul-float/2addr v6, v4

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    sub-float/2addr v3, v4

    const/4 v5, 0x0

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v6, 0x3f8ccccd    # 1.1f

    mul-float/2addr v4, v6

    const v6, 0x3e570a3d    # 0.21f

    mul-float v6, v6, p3

    const/high16 v7, 0x41180000    # 9.5f

    iget v8, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v8, v7

    mul-float v8, v8, p3

    const/high16 v7, 0x40000000    # 2.0f

    iget v9, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v9, v7

    mul-float v9, v9, p3

    nop

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_0
    const/16 v12, 0xe

    if-gt v10, v12, :cond_5

    int-to-float v12, v10

    const/high16 v13, 0x41600000    # 14.0f

    div-float/2addr v12, v13

    move/from16 v13, p2

    int-to-float v14, v13

    mul-float/2addr v12, v14

    sub-float v14, v12, v2

    const/4 v15, 0x0

    :goto_1
    const/16 v5, 0x2c

    if-gt v15, v5, :cond_4

    int-to-float v5, v15

    const/high16 v16, 0x42300000    # 44.0f

    div-float v5, v5, v16

    move/from16 v7, p1

    int-to-float v13, v7

    mul-float/2addr v5, v13

    sub-float v13, v5, v1

    neg-float v7, v3

    move/from16 v16, v10

    invoke-static {v3, v13}, Ljava/lang/Math;->min(FF)F

    move-result v10

    invoke-static {v7, v10}, Ljava/lang/Math;->max(FF)F

    move-result v7

    sub-float v7, v13, v7

    nop

    mul-float v10, v7, v7

    mul-float v17, v14, v14

    add-float v10, v10, v17

    move/from16 v17, v9

    float-to-double v9, v10

    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    double-to-float v9, v9

    div-float v10, v9, v4

    const/high16 v18, 0x3f800000    # 1.0f

    cmpg-float v19, v10, v18

    if-gez v19, :cond_3

    mul-float v5, v10, v10

    sub-float v5, v18, v5

    mul-float/2addr v5, v6

    add-float v5, v5, v18

    mul-float/2addr v13, v5

    add-float/2addr v13, v1

    mul-float/2addr v5, v14

    add-float/2addr v5, v2

    const v18, 0x3a83126f    # 0.001f

    cmpl-float v18, v9, v18

    if-lez v18, :cond_0

    div-float/2addr v7, v9

    goto :goto_2

    :cond_0
    const/4 v7, 0x0

    :goto_2
    if-lez v18, :cond_1

    div-float v9, v14, v9

    goto :goto_3

    :cond_1
    const/4 v9, 0x0

    :goto_3
    const v18, 0x3f1eb852    # 0.62f

    cmpl-float v19, v10, v18

    if-lez v19, :cond_2

    sub-float v18, v10, v18

    const v19, 0x3ec28f5c    # 0.38f

    div-float v18, v18, v19

    mul-float v18, v18, v18

    mul-float v18, v18, v8

    mul-float v19, v7, v18

    add-float v13, v13, v19

    mul-float v18, v18, v9

    add-float v5, v5, v18

    :cond_2
    move/from16 v18, v1

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->meshVerts:[F

    aput v13, v1, v11

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->meshVerts:[F

    add-int/lit8 v19, v11, 0x1

    aput v5, v1, v19

    const v1, 0x3f266666    # 0.65f

    mul-float/2addr v10, v1

    const v1, 0x3eb33333    # 0.35f

    add-float/2addr v10, v1

    mul-float v10, v10, v17

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->cyanVerts:[F

    mul-float/2addr v7, v10

    add-float v20, v13, v7

    aput v20, v1, v11

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->cyanVerts:[F

    mul-float/2addr v9, v10

    const v10, 0x3f933333    # 1.15f

    mul-float/2addr v9, v10

    add-float v10, v5, v9

    aput v10, v1, v19

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->amberVerts:[F

    sub-float/2addr v13, v7

    aput v13, v1, v11

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->amberVerts:[F

    sub-float/2addr v5, v9

    aput v5, v1, v19

    goto :goto_4

    :cond_3
    move/from16 v18, v1

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->meshVerts:[F

    aput v5, v1, v11

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->meshVerts:[F

    add-int/lit8 v7, v11, 0x1

    aput v12, v1, v7

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->cyanVerts:[F

    aput v5, v1, v11

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->cyanVerts:[F

    aput v12, v1, v7

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->amberVerts:[F

    aput v5, v1, v11

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->amberVerts:[F

    aput v12, v1, v7

    :goto_4
    add-int/lit8 v11, v11, 0x2

    add-int/lit8 v15, v15, 0x1

    move/from16 v13, p2

    move/from16 v10, v16

    move/from16 v9, v17

    move/from16 v1, v18

    const/4 v5, 0x0

    goto/16 :goto_1

    :cond_4
    move/from16 v18, v1

    move/from16 v17, v9

    move/from16 v16, v10

    add-int/lit8 v10, v16, 0x1

    const/4 v5, 0x0

    goto/16 :goto_0

    :cond_5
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

.method private drawDockAmbientShadow(Landroid/graphics/Canvas;)V
    .locals 7

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    const v2, -0x4019999a    # -1.8f

    iget v3, p0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v3, v2

    const/high16 v2, -0x40800000    # -1.0f

    iget v4, p0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v4, v2

    invoke-virtual {v1, v3, v4}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    const v2, 0x40733333    # 3.8f

    iget v3, p0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v3, v2

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->shadowPaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v3, v3, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v3, :cond_0

    const/high16 v3, 0x34000000

    goto :goto_0

    :cond_0
    const v3, 0x1c141828    # 4.9000313E-22f

    :goto_0
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    iget v3, p0, Lher/mod/ModGlass$DockController;->density:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v3, v4

    add-float/2addr v3, v0

    iget v5, p0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v5, v4

    add-float/2addr v5, v0

    iget-object v6, p0, Lher/mod/ModGlass$DockController;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v1, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    iget v3, p0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->shadowPaint:Landroid/graphics/Paint;

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v2, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v2, :cond_1

    const/high16 v2, 0x44000000    # 512.0f

    goto :goto_1

    :cond_1
    const v2, 0x20141828

    :goto_1
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawRestingActivePill(Landroid/graphics/Canvas;)V
    .locals 8

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v2, p0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_2

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v2, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v2, :cond_0

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->accent:I

    const v4, 0x3da3d70a    # 0.08f

    const v5, -0x27d5d3cd

    invoke-static {v5, v2, v4}, Lher/mod/ModGlass;->access$300(IIF)I

    move-result v2

    goto :goto_0

    :cond_0
    const v2, -0x14000001

    :goto_0
    iget-object v4, p0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    iget-object v4, p0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v0, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget-object v4, p0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    invoke-virtual {v2, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget v4, p0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v4, v1

    iget v5, p0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v5, v1

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v4, p0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    mul-float/2addr v4, v1

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v2, v5, v4}, Landroid/graphics/Matrix;->setScale(FF)V

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v4, p0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget-object v6, p0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    invoke-virtual {v2, v4, v6}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v2, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v2, :cond_1

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->restPillRimDark:Landroid/graphics/LinearGradient;

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lher/mod/ModGlass$DockController;->restPillRimLight:Landroid/graphics/LinearGradient;

    :goto_1
    iget-object v4, p0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v4}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    iget-object v4, p0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    const v6, 0x3f4ccccd    # 0.8f

    iget v7, p0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v7, v6

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, p0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    const/16 v4, 0xff

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget v4, p0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v4, v1

    sub-float v4, v0, v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget v6, p0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v6, v1

    sub-float/2addr v0, v6

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object p1, p0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_3

    :cond_2
    iget-object v1, p0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->accent:I

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v3, v3, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v3, :cond_3

    const/16 v3, 0x36

    goto :goto_2

    :cond_3
    const/16 v3, 0x26

    :goto_2
    invoke-static {v2, v3}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :goto_3
    return-void
.end method

.method private ensureBitmaps(II)V
    .locals 2

    iget v0, p0, Lher/mod/ModGlass$DockController;->cachedBmpW:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lher/mod/ModGlass$DockController;->cachedBmpH:I

    if-ne v0, p2, :cond_0

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->recycleBitmaps()V

    iput p1, p0, Lher/mod/ModGlass$DockController;->cachedBmpW:I

    iput p2, p0, Lher/mod/ModGlass$DockController;->cachedBmpH:I

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgCanvas:Landroid/graphics/Canvas;

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lher/mod/ModGlass$DockController;->tabsBmp:Landroid/graphics/Bitmap;

    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->tabsBmp:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lher/mod/ModGlass$DockController;->tabsCanvas:Landroid/graphics/Canvas;

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lher/mod/ModGlass$DockController;->compositeBmp:Landroid/graphics/Bitmap;

    new-instance p1, Landroid/graphics/Canvas;

    iget-object p2, p0, Lher/mod/ModGlass$DockController;->compositeBmp:Landroid/graphics/Bitmap;

    invoke-direct {p1, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object p1, p0, Lher/mod/ModGlass$DockController;->compositeCanvas:Landroid/graphics/Canvas;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lher/mod/ModGlass$DockController;->dockBgDirty:Z

    iput-boolean p1, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    return-void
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

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateBar()V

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

.method private recycleBitmaps()V
    .locals 1

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    iget-object v0, p0, Lher/mod/ModGlass$DockController;->tabsBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->tabsBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->tabsBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    iget-object v0, p0, Lher/mod/ModGlass$DockController;->compositeBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->compositeBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->compositeBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_2
    const/4 v0, 0x0

    iput-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lher/mod/ModGlass$DockController;->tabsBmp:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lher/mod/ModGlass$DockController;->compositeBmp:Landroid/graphics/Bitmap;

    const/4 v0, 0x0

    iput v0, p0, Lher/mod/ModGlass$DockController;->cachedBmpW:I

    iput v0, p0, Lher/mod/ModGlass$DockController;->cachedBmpH:I

    return-void
.end method

.method private renderDockSurfaceToBitmap()V
    .locals 14

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgCanvas:Landroid/graphics/Canvas;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    if-nez v0, :cond_0

    goto/16 :goto_7

    :cond_0
    iget-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    iget v2, p0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    const/16 v2, 0xee

    iget v3, p0, Lher/mod/ModGlass$DockController;->cardAlpha:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/16 v3, 0xd4

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v3, v3, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v3, :cond_1

    const/16 v3, 0x15

    const/16 v4, 0x1a

    const/16 v5, 0x14

    goto :goto_0

    :cond_1
    const/16 v3, 0xf5

    const/16 v4, 0xfc

    const/16 v5, 0xf2

    :goto_0
    invoke-static {v2, v5, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    iget-object v4, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget v4, v4, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static {v4, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v2

    const v4, 0x3df5c28f    # 0.12f

    invoke-static {v3, v2, v4}, Lher/mod/ModGlass;->access$300(IIF)I

    move-result v2

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->surface:I

    const/16 v3, 0xce

    iget v4, p0, Lher/mod/ModGlass$DockController;->cardAlpha:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v2, v3}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v2

    :goto_1
    iget-object v3, p0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->dockBgCanvas:Landroid/graphics/Canvas;

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3, v0, v0, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v7, v5, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v9, v5, Landroid/graphics/RectF;->bottom:F

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v5, v5, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v5, :cond_3

    const v5, 0x1effffff

    goto :goto_2

    :cond_3
    const v5, 0x6affffff

    :goto_2
    iget-object v6, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v6, v6, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v6, :cond_4

    const v6, 0xaffffff

    goto :goto_3

    :cond_4
    const v6, 0x1cc8d2e6

    :goto_3
    const v8, 0xffffff

    filled-new-array {v5, v8, v6}, [I

    move-result-object v10

    const/4 v13, 0x3

    new-array v11, v13, [F

    fill-array-data v11, :array_0

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v5, v3

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->dockBgCanvas:Landroid/graphics/Canvas;

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3, v0, v0, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v2, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    const v2, 0x3f0ccccd    # 0.55f

    iget v3, p0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v3, v2

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    invoke-virtual {v2, v3, v3}, Landroid/graphics/RectF;->inset(FF)V

    sub-float/2addr v0, v3

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    const v3, 0x3f866666    # 1.05f

    iget v5, p0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v5, v3

    const v3, 0x3f99999a    # 1.2f

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget v7, v5, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget v9, v5, Landroid/graphics/RectF;->bottom:F

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v5, v5, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v5, :cond_5

    const v5, 0x48ffffff

    goto :goto_4

    :cond_5
    const/4 v5, -0x1

    :goto_4
    iget-object v6, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v6, v6, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v6, :cond_6

    const v6, 0x14ffffff

    goto :goto_5

    :cond_6
    const v6, 0x3898a6c0

    :goto_5
    iget-object v8, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v8, v8, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v8, :cond_7

    const v8, 0x26ffffff

    goto :goto_6

    :cond_7
    const v8, -0x7f000001

    :goto_6
    filled-new-array {v5, v6, v8}, [I

    move-result-object v10

    new-array v11, v13, [F

    fill-array-data v11, :array_1

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v5, v3

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->dockBgCanvas:Landroid/graphics/Canvas;

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3, v0, v0, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iput-boolean v1, p0, Lher/mod/ModGlass$DockController;->dockBgDirty:Z

    return-void

    :cond_8
    :goto_7
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private restoreDragPreviewTints()V
    .locals 4

    const/4 v0, -0x1

    iput v0, p0, Lher/mod/ModGlass$DockController;->hoverSlot:I

    iget-boolean v0, p0, Lher/mod/ModGlass$DockController;->tintedDragPreview:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->tintedDragPreview:Z

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->refreshVisibleChildren()I

    nop

    :goto_0
    iget v1, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-ge v0, v1, :cond_3

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->visibleViews:[Landroid/view/View;

    aget-object v1, v1, v0

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const v2, 0x7f09042d

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/ImageView;

    if-eqz v3, :cond_2

    check-cast v2, Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->clearColorFilter()V

    :cond_2
    invoke-static {v1}, Lher/mod/ModGlass;->access$200(Landroid/view/View;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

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

    goto/16 :goto_3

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

    const/high16 v2, 0x43aa0000    # 340.0f

    mul-float/2addr v1, v2

    iget v2, p0, Lher/mod/ModGlass$DockController;->velocity:F

    const/high16 v5, 0x41b80000    # 23.0f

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

    goto :goto_0

    :cond_1
    iget v1, p0, Lher/mod/ModGlass$DockController;->velocity:F

    const v2, 0x3f6147ae    # 0.88f

    mul-float/2addr v1, v2

    iput v1, p0, Lher/mod/ModGlass$DockController;->velocity:F

    :goto_0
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

    const v5, 0x3e8f5c29    # 0.28f

    cmpg-float v1, v1, v5

    if-gez v1, :cond_2

    iput v2, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    :cond_2
    iget v1, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iget v5, p0, Lher/mod/ModGlass$DockController;->lift:F

    sub-float/2addr v1, v5

    const/high16 v5, 0x43b40000    # 360.0f

    mul-float/2addr v1, v5

    iget v5, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    const/high16 v6, 0x41bc0000    # 23.5f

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

    const v3, 0x3f570a3d    # 0.84f

    mul-float/2addr v1, v3

    iput v1, p0, Lher/mod/ModGlass$DockController;->velocity:F

    :cond_3
    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateBar()V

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

    goto :goto_1

    :cond_4
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_5

    iget v0, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->pos:F

    iput v2, p0, Lher/mod/ModGlass$DockController;->velocity:F

    iget v0, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->lift:F

    iput v2, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateBar()V

    goto :goto_2

    :cond_5
    iput-boolean v3, p0, Lher/mod/ModGlass$DockController;->animScheduled:Z

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->postOnAnimation(Ljava/lang/Runnable;)V

    :goto_2
    return-void

    :cond_6
    :goto_3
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

    move-result p1

    iget v0, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const v3, 0x3e23d70a    # 0.16f

    add-float/2addr v0, v3

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const v0, -0x41dc28f6    # -0.16f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget v0, p0, Lher/mod/ModGlass$DockController;->pos:F

    iget v3, p0, Lher/mod/ModGlass$DockController;->pos:F

    iget v4, p0, Lher/mod/ModGlass$DockController;->pos:F

    sub-float v4, p1, v4

    const v5, 0x3f051eb8    # 0.52f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    iput v3, p0, Lher/mod/ModGlass$DockController;->pos:F

    iput p1, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iget p1, p0, Lher/mod/ModGlass$DockController;->pos:F

    sub-float/2addr p1, v0

    div-float/2addr p1, v2

    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v0, -0x3e800000    # -16.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lher/mod/ModGlass$DockController;->velocity:F

    iget p1, p0, Lher/mod/ModGlass$DockController;->pos:F

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-direct {p0, p1}, Lher/mod/ModGlass$DockController;->clampSlot(I)I

    move-result p1

    iget v0, p0, Lher/mod/ModGlass$DockController;->hoverSlot:I

    if-eq p1, v0, :cond_1

    iput p1, p0, Lher/mod/ModGlass$DockController;->hoverSlot:I

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    :cond_0
    invoke-direct {p0, p1}, Lher/mod/ModGlass$DockController;->applyDragPreviewTints(I)V

    iput-boolean v1, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    :cond_1
    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateBar()V

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->ensureTick()V

    return-void
.end method

.method private updateGeometry(II)Z
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    const/4 v3, 0x0

    if-lez v1, :cond_c

    if-gtz v2, :cond_0

    goto/16 :goto_8

    :cond_0
    iget v4, v0, Lher/mod/ModGlass$DockController;->runwayH:F

    int-to-float v1, v1

    const v5, 0x3da3d70a    # 0.08f

    mul-float/2addr v5, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iget v5, v0, Lher/mod/ModGlass$DockController;->runwayV:F

    int-to-float v2, v2

    const v6, 0x3e6147ae    # 0.22f

    mul-float/2addr v6, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    sub-float v7, v1, v4

    sub-float v8, v2, v5

    invoke-virtual {v6, v4, v5, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual/range {p0 .. p0}, Lher/mod/ModGlass$DockController;->refreshVisibleChildren()I

    iget v4, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-gtz v4, :cond_1

    return v3

    :cond_1
    iget-boolean v4, v0, Lher/mod/ModGlass$DockController;->initialized:Z

    const/4 v5, 0x1

    if-nez v4, :cond_2

    invoke-virtual/range {p0 .. p0}, Lher/mod/ModGlass$DockController;->findSelectedSlot()I

    move-result v4

    if-ltz v4, :cond_2

    int-to-float v6, v4

    iput v6, v0, Lher/mod/ModGlass$DockController;->pos:F

    iput v6, v0, Lher/mod/ModGlass$DockController;->targetPos:F

    iput-boolean v5, v0, Lher/mod/ModGlass$DockController;->initialized:Z

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v6}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/ViewGroup;

    if-eqz v6, :cond_2

    const v7, 0x7f610031

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v6, v7, v4}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    :cond_2
    iget v4, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    const/4 v6, 0x0

    const/high16 v7, 0x40000000    # 2.0f

    const/4 v8, 0x2

    if-ne v4, v5, :cond_3

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v4, v4, v3

    iget-object v9, v0, Lher/mod/ModGlass$DockController;->childWidths:[F

    aget v3, v9, v3

    const/high16 v9, 0x42e80000    # 116.0f

    iget v10, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v10, v9

    invoke-static {v3, v10}, Ljava/lang/Math;->min(FF)F

    move-result v3

    goto/16 :goto_1

    :cond_3
    iget v4, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    const v9, 0x3e3851ec    # 0.18f

    add-float/2addr v4, v9

    iget v9, v0, Lher/mod/ModGlass$DockController;->pos:F

    invoke-static {v4, v9}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v9, -0x41c7ae14    # -0.18f

    invoke-static {v9, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    cmpg-float v9, v4, v6

    if-gtz v9, :cond_4

    iget-object v9, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v9, v9, v5

    iget-object v10, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v10, v10, v3

    sub-float/2addr v9, v10

    iget-object v10, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v10, v10, v3

    mul-float/2addr v4, v9

    add-float/2addr v10, v4

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->childWidths:[F

    aget v3, v4, v3

    move v4, v10

    goto :goto_0

    :cond_4
    iget v3, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v3, v5

    int-to-float v3, v3

    cmpl-float v3, v4, v3

    if-ltz v3, :cond_5

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    iget v9, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v9, v5

    aget v3, v3, v9

    iget-object v9, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    iget v10, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v10, v8

    aget v9, v9, v10

    sub-float/2addr v3, v9

    iget-object v9, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    iget v10, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v10, v5

    aget v9, v9, v10

    iget v10, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v10, v5

    int-to-float v10, v10

    sub-float/2addr v4, v10

    mul-float/2addr v4, v3

    add-float/2addr v9, v4

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->childWidths:[F

    iget v4, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v4, v5

    aget v3, v3, v4

    move v4, v9

    goto :goto_0

    :cond_5
    float-to-double v9, v4

    invoke-static {v9, v10}, Ljava/lang/Math;->floor(D)D

    move-result-wide v9

    double-to-int v3, v9

    iget v9, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v9, v5

    add-int/lit8 v10, v3, 0x1

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    int-to-float v10, v3

    sub-float/2addr v4, v10

    iget-object v10, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v10, v10, v3

    iget-object v11, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v11, v11, v9

    iget-object v12, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v12, v12, v3

    sub-float/2addr v11, v12

    mul-float/2addr v11, v4

    add-float/2addr v10, v11

    iget-object v11, v0, Lher/mod/ModGlass$DockController;->childWidths:[F

    aget v11, v11, v3

    iget-object v12, v0, Lher/mod/ModGlass$DockController;->childWidths:[F

    aget v9, v12, v9

    iget-object v12, v0, Lher/mod/ModGlass$DockController;->childWidths:[F

    aget v3, v12, v3

    sub-float/2addr v9, v3

    mul-float/2addr v9, v4

    add-float v3, v11, v9

    move v4, v10

    :goto_0
    const/high16 v9, 0x42840000    # 66.0f

    iget v10, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v10, v9

    iget v9, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v9, v7

    sub-float/2addr v3, v9

    const/high16 v9, 0x42f00000    # 120.0f

    iget v11, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v11, v9

    invoke-static {v3, v11}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v10, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    :goto_1
    iget v9, v0, Lher/mod/ModGlass$DockController;->density:F

    const/high16 v10, 0x40800000    # 4.0f

    mul-float/2addr v9, v10

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float v12, v3, v11

    iget-object v13, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->left:F

    add-float/2addr v13, v12

    iget v14, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v14, v10

    add-float/2addr v13, v14

    iget-object v14, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->right:F

    sub-float/2addr v14, v12

    iget v15, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v15, v10

    sub-float/2addr v14, v15

    cmpg-float v10, v13, v14

    if-gtz v10, :cond_6

    invoke-static {v14, v4}, Ljava/lang/Math;->min(FF)F

    move-result v10

    invoke-static {v13, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    goto :goto_2

    :cond_6
    iget-object v10, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v10

    :goto_2
    iget-object v13, v0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    sub-float v14, v10, v12

    iget-object v15, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->top:F

    add-float/2addr v15, v9

    add-float/2addr v10, v12

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v6, v9

    invoke-virtual {v13, v14, v15, v10, v6}, Landroid/graphics/RectF;->set(FFFF)V

    iget v6, v0, Lher/mod/ModGlass$DockController;->velocity:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v9, 0x3cb43958    # 0.022f

    mul-float/2addr v6, v9

    const v9, 0x3e75c28f    # 0.24f

    invoke-static {v9, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iget v9, v0, Lher/mod/ModGlass$DockController;->style:I

    if-ne v9, v8, :cond_7

    const/high16 v9, 0x40f00000    # 7.5f

    goto :goto_3

    :cond_7
    const/high16 v9, 0x40200000    # 2.5f

    :goto_3
    iget v10, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v9, v10

    iget v10, v0, Lher/mod/ModGlass$DockController;->lift:F

    mul-float/2addr v9, v10

    mul-float/2addr v3, v6

    mul-float/2addr v3, v11

    add-float/2addr v9, v3

    iget v3, v0, Lher/mod/ModGlass$DockController;->style:I

    if-ne v3, v8, :cond_8

    const/high16 v3, 0x41200000    # 10.0f

    goto :goto_4

    :cond_8
    move v3, v7

    :goto_4
    iget v6, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v3, v6

    iget v6, v0, Lher/mod/ModGlass$DockController;->lift:F

    mul-float/2addr v3, v6

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    const v10, 0x3ef5c28f    # 0.48f

    mul-float/2addr v6, v10

    add-float/2addr v12, v9

    invoke-static {v6, v12}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iget v9, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v9, v7

    add-float/2addr v9, v6

    iget-object v10, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->left:F

    add-float/2addr v10, v6

    iget v12, v0, Lher/mod/ModGlass$DockController;->style:I

    const/high16 v13, 0x40c00000    # 6.0f

    if-ne v12, v8, :cond_9

    iget v12, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v12, v13

    iget v14, v0, Lher/mod/ModGlass$DockController;->lift:F

    mul-float/2addr v12, v14

    goto :goto_5

    :cond_9
    const/4 v12, 0x0

    :goto_5
    sub-float/2addr v10, v12

    invoke-static {v9, v10}, Ljava/lang/Math;->max(FF)F

    move-result v9

    iget v10, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v10, v7

    sub-float/2addr v1, v10

    sub-float/2addr v1, v6

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    sub-float/2addr v7, v6

    iget v10, v0, Lher/mod/ModGlass$DockController;->style:I

    if-ne v10, v8, :cond_a

    iget v8, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v8, v13

    iget v10, v0, Lher/mod/ModGlass$DockController;->lift:F

    mul-float/2addr v8, v10

    goto :goto_6

    :cond_a
    const/4 v8, 0x0

    :goto_6
    add-float/2addr v7, v8

    invoke-static {v1, v7}, Ljava/lang/Math;->min(FF)F

    move-result v1

    cmpg-float v7, v9, v1

    if-gtz v7, :cond_b

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v9, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_7

    :cond_b
    iget-object v1, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    :goto_7
    iget v4, v0, Lher/mod/ModGlass$DockController;->density:F

    const/high16 v7, 0x3fc00000    # 1.5f

    mul-float/2addr v4, v7

    iget-object v8, v0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    sub-float/2addr v8, v3

    invoke-static {v4, v8}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget v8, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v8, v7

    sub-float/2addr v2, v8

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v7, v3

    invoke-static {v2, v7}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    sub-float v7, v1, v6

    add-float/2addr v1, v6

    invoke-virtual {v3, v7, v4, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v1, v11

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    return v5

    :cond_c
    :goto_8
    return v3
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
    .locals 2

    iget v0, p0, Lher/mod/ModGlass$DockController;->style:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lher/mod/ModGlass$DockController;->cardAlpha:I

    if-ne v0, p3, :cond_0

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v0, v0, Lher/mod/ModPrefs$Palette;->dark:Z

    iget-boolean v1, p2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget v0, v0, Lher/mod/ModPrefs$Palette;->surface:I

    iget v1, p2, Lher/mod/ModPrefs$Palette;->surface:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget v0, v0, Lher/mod/ModPrefs$Palette;->accent:I

    iget v1, p2, Lher/mod/ModPrefs$Palette;->accent:I

    if-eq v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->dockBgDirty:Z

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    :cond_1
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

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->restoreDragPreviewTints()V

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->recycleBitmaps()V

    return-void
.end method

.method dispatchDraw(Landroid/graphics/Canvas;)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v10, p1

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v1, :cond_11

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    if-nez v3, :cond_0

    goto/16 :goto_8

    :cond_0
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v4

    if-lez v3, :cond_10

    if-gtz v4, :cond_1

    goto/16 :goto_7

    :cond_1
    invoke-direct {v0, v3, v4}, Lher/mod/ModGlass$DockController;->updateGeometry(II)Z

    move-result v5

    invoke-direct {v0, v3, v4}, Lher/mod/ModGlass$DockController;->ensureBitmaps(II)V

    iget-boolean v6, v0, Lher/mod/ModGlass$DockController;->dockBgDirty:Z

    if-eqz v6, :cond_2

    invoke-direct/range {p0 .. p0}, Lher/mod/ModGlass$DockController;->renderDockSurfaceToBitmap()V

    :cond_2
    iget v6, v0, Lher/mod/ModGlass$DockController;->lift:F

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const/4 v12, 0x0

    invoke-static {v12, v6}, Ljava/lang/Math;->max(FF)F

    move-result v13

    iget v6, v0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v7, 0x2

    const v8, 0x3c75c28f    # 0.015f

    const/4 v15, 0x0

    if-ne v6, v7, :cond_b

    if-eqz v5, :cond_b

    cmpg-float v6, v13, v8

    if-lez v6, :cond_b

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getAlpha()F

    move-result v6

    const v7, 0x3f7ae148    # 0.98f

    cmpg-float v6, v6, v7

    if-gez v6, :cond_3

    goto/16 :goto_4

    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iget-boolean v7, v0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    if-nez v7, :cond_4

    iget-wide v7, v0, Lher/mod/ModGlass$DockController;->animBoostUntilMs:J

    cmp-long v7, v5, v7

    if-gez v7, :cond_5

    iget-wide v7, v0, Lher/mod/ModGlass$DockController;->lastTabsCaptureMs:J

    sub-long v7, v5, v7

    const-wide/16 v16, 0x1c

    cmp-long v7, v7, v16

    if-lez v7, :cond_5

    :cond_4
    iget-object v7, v0, Lher/mod/ModGlass$DockController;->tabsBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v7, v2}, Landroid/graphics/Bitmap;->eraseColor(I)V

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->tabsCanvas:Landroid/graphics/Canvas;

    invoke-static {v1, v7}, Lher/mod/ModGlass;->access$400(Landroid/view/View;Landroid/graphics/Canvas;)V

    iput-boolean v2, v0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    iput-wide v5, v0, Lher/mod/ModGlass$DockController;->lastTabsCaptureMs:J

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->compositeBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2}, Landroid/graphics/Bitmap;->eraseColor(I)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->compositeCanvas:Landroid/graphics/Canvas;

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v5, v12, v12, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->compositeCanvas:Landroid/graphics/Canvas;

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->tabsBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v5, v12, v12, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_5
    iget-object v1, v0, Lher/mod/ModGlass$DockController;->lensPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->rewind()V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->lensPath:Landroid/graphics/Path;

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget v6, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget v7, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    sget-object v8, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v5, v6, v7, v8}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    invoke-direct/range {p0 .. p1}, Lher/mod/ModGlass$DockController;->drawDockAmbientShadow(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->lensPath:Landroid/graphics/Path;

    invoke-static {v10, v1}, Lher/mod/ModGlass;->access$500(Landroid/graphics/Canvas;Landroid/graphics/Path;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->compositeBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v10, v1, v12, v12, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v1, v5}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    const v5, -0x3ff33333    # -2.2f

    iget v6, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v6, v5

    mul-float/2addr v6, v13

    const/high16 v5, -0x40400000    # -1.5f

    iget v7, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v7, v5

    mul-float/2addr v7, v13

    invoke-virtual {v1, v6, v7}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    const v5, 0x400ccccd    # 2.2f

    iget v6, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v6, v5

    mul-float/2addr v6, v13

    invoke-virtual {v1, v12, v6}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->shadowPaint:Landroid/graphics/Paint;

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v5, v5, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v5, :cond_6

    const/high16 v5, 0x42780000    # 62.0f

    goto :goto_0

    :cond_6
    const/high16 v5, 0x41f00000    # 30.0f

    :goto_0
    mul-float/2addr v5, v13

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v5, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    iget v2, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget v5, v0, Lher/mod/ModGlass$DockController;->density:F

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v5, v6

    add-float/2addr v2, v5

    iget v5, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget v7, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v7, v6

    add-float/2addr v5, v7

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v1, v2, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-direct {v0, v3, v4, v13}, Lher/mod/ModGlass$DockController;->buildOpticalRefractionMeshes(IIF)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->lensPath:Landroid/graphics/Path;

    invoke-virtual {v10, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v2, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v2, :cond_7

    const/high16 v2, 0x430a0000    # 138.0f

    mul-float/2addr v2, v13

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v3, 0xf

    const/16 v4, 0x14

    const/16 v5, 0xe

    invoke-static {v2, v5, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    goto :goto_1

    :cond_7
    const/high16 v2, 0x43280000    # 168.0f

    mul-float/2addr v2, v13

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v3, 0xf7

    const/16 v4, 0xfe

    const/16 v5, 0xf4

    invoke-static {v2, v5, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    :goto_1
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget v2, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget v3, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->meshPaint:Landroid/graphics/Paint;

    const/16 v9, 0xff

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->compositeBmp:Landroid/graphics/Bitmap;

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->meshVerts:[F

    const/4 v8, 0x0

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->meshPaint:Landroid/graphics/Paint;

    const/16 v3, 0x2c

    const/16 v4, 0xe

    const/4 v6, 0x0

    const/16 v16, 0x0

    move-object/from16 v1, p1

    move-object/from16 v17, v7

    move-object/from16 v7, v16

    move v14, v9

    move-object/from16 v9, v17

    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawBitmapMesh(Landroid/graphics/Bitmap;II[FI[IILandroid/graphics/Paint;)V

    const/high16 v1, 0x40600000    # 3.5f

    iget v2, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v2, v1

    iget v1, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    const v3, 0x3eae147b    # 0.34f

    mul-float/2addr v1, v3

    const v3, 0x40c66666    # 6.2f

    iget v4, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v4, v3

    mul-float/2addr v4, v13

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->innerBezelRect:Landroid/graphics/RectF;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v2, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->innerBezelRect:Landroid/graphics/RectF;

    invoke-virtual {v2, v1, v1}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->innerBezelRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    cmpl-float v1, v1, v2

    const/high16 v17, 0x3f000000    # 0.5f

    if-lez v1, :cond_8

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->innerBezelRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    cmpl-float v1, v1, v2

    if-lez v1, :cond_8

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->innerBezelPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->rewind()V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->innerBezelRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->innerBezelRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float v1, v1, v17

    invoke-static {v11, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->innerBezelPath:Landroid/graphics/Path;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->innerBezelRect:Landroid/graphics/RectF;

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v3, v1, v1, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->innerBezelPath:Landroid/graphics/Path;

    invoke-static {v10, v1}, Lher/mod/ModGlass;->access$500(Landroid/graphics/Canvas;Landroid/graphics/Path;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->cyanMeshPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x43020000    # 130.0f

    mul-float/2addr v2, v13

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->cyanVerts:[F

    const/4 v8, 0x0

    iget-object v9, v0, Lher/mod/ModGlass$DockController;->cyanMeshPaint:Landroid/graphics/Paint;

    const/16 v3, 0x2c

    const/16 v4, 0xe

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawBitmapMesh(Landroid/graphics/Bitmap;II[FI[IILandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->amberMeshPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x42f40000    # 122.0f

    mul-float/2addr v2, v13

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->amberVerts:[F

    iget-object v9, v0, Lher/mod/ModGlass$DockController;->amberMeshPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawBitmapMesh(Landroid/graphics/Bitmap;II[FI[IILandroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :cond_8
    iget-object v1, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float v2, v2, v17

    invoke-static {v11, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float v3, v3, v17

    invoke-static {v11, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v1, v1, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v1, :cond_9

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->domeDarkRadial:Landroid/graphics/RadialGradient;

    goto :goto_2

    :cond_9
    iget-object v1, v0, Lher/mod/ModGlass$DockController;->domeLightRadial:Landroid/graphics/RadialGradient;

    :goto_2
    iget-object v2, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/RadialGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x435c0000    # 220.0f

    mul-float/2addr v2, v13

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget v2, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget v3, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float v2, v2, v17

    invoke-static {v11, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v11, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->domeTopSheen:Landroid/graphics/LinearGradient;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->domeTopSheen:Landroid/graphics/LinearGradient;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x43520000    # 210.0f

    mul-float/2addr v2, v13

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget v2, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget v3, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    iget v4, v0, Lher/mod/ModGlass$DockController;->velocity:F

    const v5, 0x40733333    # 3.8f

    mul-float/2addr v4, v5

    const/high16 v5, 0x42280000    # 42.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/high16 v5, -0x3dd80000    # -42.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/high16 v5, -0x3d4c0000    # -90.0f

    add-float/2addr v4, v5

    invoke-virtual {v3, v4, v12, v12}, Landroid/graphics/Matrix;->setRotate(FFF)V

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->prismSweep:Landroid/graphics/SweepGradient;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/SweepGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    const/high16 v1, 0x3f400000    # 0.75f

    iget v2, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v2, v1

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    invoke-virtual {v1, v2, v2}, Landroid/graphics/RectF;->inset(FF)V

    iget v1, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    sub-float/2addr v1, v2

    invoke-static {v11, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->prismSweep:Landroid/graphics/SweepGradient;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v13

    const/high16 v4, 0x3fa00000    # 1.25f

    add-float/2addr v3, v4

    iget v4, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v3, v4

    const v4, 0x3fb33333    # 1.4f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x43610000    # 225.0f

    mul-float/2addr v3, v13

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v14, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v2, v1, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    const v1, 0x3fb9999a    # 1.45f

    iget v2, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v2, v1

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    invoke-virtual {v1, v2, v2}, Landroid/graphics/RectF;->inset(FF)V

    iget v1, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    sub-float/2addr v1, v2

    invoke-static {v11, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float v3, v3, v17

    invoke-static {v11, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v11, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v2, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v2, :cond_a

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->fresnelRimDark:Landroid/graphics/LinearGradient;

    goto :goto_3

    :cond_a
    iget-object v2, v0, Lher/mod/ModGlass$DockController;->fresnelRimLight:Landroid/graphics/LinearGradient;

    :goto_3
    iget-object v3, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v3}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    const v3, 0x3f666666    # 0.9f

    iget v4, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v4, v3

    invoke-static {v11, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x43700000    # 240.0f

    mul-float/2addr v13, v3

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v14, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v2, v1, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v1, 0x1

    return v1

    :cond_b
    :goto_4
    invoke-direct/range {p0 .. p1}, Lher/mod/ModGlass$DockController;->drawDockAmbientShadow(Landroid/graphics/Canvas;)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_c

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_c

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v10, v2, v12, v12, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_c
    if-eqz v5, :cond_f

    iget v2, v0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_e

    cmpl-float v2, v13, v8

    if-lez v2, :cond_e

    iget v2, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget v4, v4, Lher/mod/ModPrefs$Palette;->accent:I

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v5, v5, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v5, :cond_d

    const/high16 v5, 0x42580000    # 54.0f

    goto :goto_5

    :cond_d
    const/high16 v5, 0x42180000    # 38.0f

    :goto_5
    const/high16 v6, 0x41d00000    # 26.0f

    mul-float/2addr v13, v6

    add-float/2addr v5, v13

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v4, v5}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_6

    :cond_e
    invoke-direct/range {p0 .. p1}, Lher/mod/ModGlass$DockController;->drawRestingActivePill(Landroid/graphics/Canvas;)V

    :cond_f
    :goto_6
    invoke-static {v1, v10}, Lher/mod/ModGlass;->access$400(Landroid/view/View;Landroid/graphics/Canvas;)V

    const/4 v1, 0x1

    return v1

    :cond_10
    :goto_7
    return v2

    :cond_11
    :goto_8
    return v2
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
    .locals 3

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

    move-result v1

    iput v1, p0, Lher/mod/ModGlass$DockController;->downX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lher/mod/ModGlass$DockController;->downY:F

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    iput-wide v1, p0, Lher/mod/ModGlass$DockController;->lastMoveNs:J

    iget p1, p0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v1, 0x2

    if-ne p1, v1, :cond_3

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_3
    const p1, 0x3f0ccccd    # 0.55f

    :goto_0
    iput p1, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->ensureTick()V

    nop

    :cond_4
    :goto_1
    return-void

    :cond_5
    :goto_2
    return-void

    nop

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

    const v5, 0x3f733333    # 0.95f

    mul-float/2addr v4, v5

    cmpl-float v2, v2, v4

    if-lez v2, :cond_4

    iput-boolean v3, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lher/mod/ModGlass$DockController;->targetLift:F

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

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->restoreDragPreviewTints()V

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

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->restoreDragPreviewTints()V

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

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lher/mod/ModGlass$DockController;->lastMoveNs:J

    iget p1, p0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_8

    goto :goto_1

    :cond_8
    const v2, 0x3f0ccccd    # 0.55f

    :goto_1
    iput v2, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iput-boolean v3, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->ensureTick()V

    return v3

    :cond_9
    :goto_2
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method invalidateBar()V
    .locals 1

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

.method markSurfacesDirty()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->dockBgDirty:Z

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateBar()V

    return-void
.end method

.method markTabsDirty()V
    .locals 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x12c

    add-long/2addr v0, v2

    iput-wide v0, p0, Lher/mod/ModGlass$DockController;->animBoostUntilMs:J

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateBar()V

    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->attached:Z

    invoke-static {p1}, Lher/mod/ModGlass;->access$100(Landroid/view/View;)V

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->dockBgDirty:Z

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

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

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->restoreDragPreviewTints()V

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
    .locals 7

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

    const/4 v5, 0x1

    const/4 v6, 0x0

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

    iput-boolean v5, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x154

    add-long/2addr v2, v4

    iput-wide v2, p0, Lher/mod/ModGlass$DockController;->animBoostUntilMs:J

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

    const v1, 0x3fb33333    # 1.4f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_5

    iget v0, p0, Lher/mod/ModGlass$DockController;->velocity:F

    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result p1

    const v1, 0x40266666    # 2.6f

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    iput v0, p0, Lher/mod/ModGlass$DockController;->velocity:F

    :cond_5
    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->ensureTick()V

    goto :goto_1

    :cond_6
    iput v1, p0, Lher/mod/ModGlass$DockController;->pos:F

    iput v6, p0, Lher/mod/ModGlass$DockController;->velocity:F

    iput v6, p0, Lher/mod/ModGlass$DockController;->lift:F

    iput v6, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iput v6, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateBar()V

    :cond_7
    :goto_1
    return-void

    :cond_8
    :goto_2
    iput-boolean v5, p0, Lher/mod/ModGlass$DockController;->initialized:Z

    int-to-float p1, v1

    iput p1, p0, Lher/mod/ModGlass$DockController;->pos:F

    iput p1, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iput v6, p0, Lher/mod/ModGlass$DockController;->velocity:F

    iput v6, p0, Lher/mod/ModGlass$DockController;->lift:F

    iput v6, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iput v6, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    iput-boolean v5, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateBar()V

    return-void

    :cond_9
    :goto_3
    return-void
.end method
