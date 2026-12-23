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
.field animBoostUntilMs:J

.field animScheduled:Z

.field final api33Glass:Ljava/lang/Object;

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

.field holdLiftUntilMs:J

.field hoverSlot:I

.field initialized:Z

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
.method static bridge synthetic -$$Nest$mstepPhysics(Lher/mod/ModGlass$DockController;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->stepPhysics()V

    return-void
.end method

.method constructor <init>(Landroid/view/View;)V
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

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

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->lensPath:Landroid/graphics/Path;

    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    const/16 v2, 0x546

    new-array v2, v2, [F

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->meshVerts:[F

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

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/RadialGradient;

    const v2, 0x2cffffff

    const v6, 0x8ffffff

    const v12, 0x6ffffff

    const v13, 0x10ffffff

    filled-new-array {v6, v12, v13, v2}, [I

    move-result-object v9

    const/4 v2, 0x4

    new-array v10, v2, [F

    fill-array-data v10, :array_0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v5, v0, Lher/mod/ModGlass$DockController;->domeDarkRadial:Landroid/graphics/RadialGradient;

    new-instance v14, Landroid/graphics/RadialGradient;

    const v5, 0x4cffffff    # 1.3421772E8f

    const v6, 0xaffffff

    const v7, 0x26ffffff

    filled-new-array {v6, v13, v7, v5}, [I

    move-result-object v18

    new-array v5, v2, [F

    fill-array-data v5, :array_1

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    move-object/from16 v19, v5

    invoke-direct/range {v14 .. v20}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v14, v0, Lher/mod/ModGlass$DockController;->domeLightRadial:Landroid/graphics/RadialGradient;

    new-instance v15, Landroid/graphics/LinearGradient;

    const v5, 0xffffff

    const v6, 0x14ffffff

    const v8, 0x28ffffff

    filled-new-array {v8, v12, v5, v5, v6}, [I

    move-result-object v20

    const/4 v5, 0x5

    new-array v5, v5, [F

    fill-array-data v5, :array_2

    sget-object v22, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v17, -0x40800000    # -1.0f

    const/16 v18, 0x0

    const/high16 v19, 0x3f800000    # 1.0f

    move-object/from16 v21, v5

    invoke-direct/range {v15 .. v22}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v15, v0, Lher/mod/ModGlass$DockController;->domeTopSheen:Landroid/graphics/LinearGradient;

    new-instance v16, Landroid/graphics/LinearGradient;

    const v5, -0x73000001

    const v6, -0x37000001

    const v8, 0x3affffff

    const v9, 0x24ffffff

    filled-new-array {v6, v8, v9, v5}, [I

    move-result-object v21

    new-array v5, v2, [F

    fill-array-data v5, :array_3

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/high16 v18, -0x40800000    # -1.0f

    const/16 v19, 0x0

    const/high16 v20, 0x3f800000    # 1.0f

    move-object/from16 v22, v5

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v5, v16

    iput-object v5, v0, Lher/mod/ModGlass$DockController;->fresnelRimDark:Landroid/graphics/LinearGradient;

    new-instance v14, Landroid/graphics/LinearGradient;

    const v5, 0x30ffffff

    const v6, -0x47000001

    const v8, -0xb000001

    const v10, 0x58ffffff

    filled-new-array {v8, v10, v5, v6}, [I

    move-result-object v19

    new-array v2, v2, [F

    fill-array-data v2, :array_4

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v15, 0x0

    const/high16 v16, -0x40800000    # -1.0f

    const/high16 v18, 0x3f800000    # 1.0f

    move-object/from16 v20, v2

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v14, v0, Lher/mod/ModGlass$DockController;->fresnelRimLight:Landroid/graphics/LinearGradient;

    new-instance v15, Landroid/graphics/LinearGradient;

    filled-new-array {v7, v12, v13}, [I

    move-result-object v20

    new-array v2, v4, [F

    fill-array-data v2, :array_5

    sget-object v22, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v16, 0x0

    const/high16 v17, -0x40800000    # -1.0f

    const/16 v18, 0x0

    const/high16 v19, 0x3f800000    # 1.0f

    move-object/from16 v21, v2

    invoke-direct/range {v15 .. v22}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v15, v0, Lher/mod/ModGlass$DockController;->restPillRimDark:Landroid/graphics/LinearGradient;

    new-instance v16, Landroid/graphics/LinearGradient;

    const v2, -0x27000001

    const v5, 0x48ffffff

    filled-new-array {v2, v9, v5}, [I

    move-result-object v21

    new-array v2, v4, [F

    fill-array-data v2, :array_6

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/high16 v18, -0x40800000    # -1.0f

    const/16 v19, 0x0

    const/high16 v20, 0x3f800000    # 1.0f

    move-object/from16 v22, v2

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v2, v16

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->restPillRimLight:Landroid/graphics/LinearGradient;

    iput-boolean v3, v0, Lher/mod/ModGlass$DockController;->dockBgDirty:Z

    iput-boolean v3, v0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    const-wide/16 v2, 0x0

    iput-wide v2, v0, Lher/mod/ModGlass$DockController;->lastTabsCaptureMs:J

    iput-wide v2, v0, Lher/mod/ModGlass$DockController;->animBoostUntilMs:J

    iput-wide v2, v0, Lher/mod/ModGlass$DockController;->holdLiftUntilMs:J

    const/4 v2, -0x1

    iput v2, v0, Lher/mod/ModGlass$DockController;->hoverSlot:I

    new-instance v2, Lher/mod/ModGlass$DockController$1;

    invoke-direct {v2, v0}, Lher/mod/ModGlass$DockController$1;-><init>(Lher/mod/ModGlass$DockController;)V

    iput-object v2, v0, Lher/mod/ModGlass$DockController;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/ref/WeakReference;

    instance-of v4, v1, Landroid/view/ViewGroup;

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    move-object v4, v1

    check-cast v4, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    move-object v4, v5

    :goto_0
    invoke-direct {v3, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v3, v0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    iput v3, v0, Lher/mod/ModGlass$DockController;->density:F

    const/high16 v3, 0x41300000    # 11.0f

    iget v4, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v4, v3

    iput v4, v0, Lher/mod/ModGlass$DockController;->runwayV:F

    const/high16 v3, 0x41100000    # 9.0f

    iget v4, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v4, v3

    iput v4, v0, Lher/mod/ModGlass$DockController;->runwayH:F

    const/high16 v3, 0x40f00000    # 7.5f

    iget v4, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v4, v3

    const/high16 v3, 0x40a00000    # 5.0f

    iget v6, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v6, v3

    invoke-static {v2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f266666    # 0.65f

    mul-float/2addr v2, v3

    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iput v2, v0, Lher/mod/ModGlass$DockController;->touchSlop:F

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_1

    new-instance v2, Lher/mod/ModGlass$Api33LiquidGlass;

    invoke-direct {v2, v5}, Lher/mod/ModGlass$Api33LiquidGlass;-><init>(Lher/mod/ModGlass-IA;)V

    move-object v5, v2

    :cond_1
    iput-object v5, v0, Lher/mod/ModGlass$DockController;->api33Glass:Ljava/lang/Object;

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

    invoke-virtual {v1, v0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f147ae1    # 0.58f
        0x3f570a3d    # 0.84f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f0f5c29    # 0.56f
        0x3f51eb85    # 0.82f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3e75c28f    # 0.24f
        0x3ee66666    # 0.45f
        0x3f51eb85    # 0.82f
        0x3f800000    # 1.0f
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x3e8f5c29    # 0.28f
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x3e8f5c29    # 0.28f
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x3ef5c28f    # 0.48f
        0x3f800000    # 1.0f
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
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

    const v1, -0x65635c

    goto :goto_0

    :cond_1
    const v1, -0x999388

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

    invoke-static {v3, v5}, Lher/mod/ModGlass$DockController;->isTintableVectorTab(Landroid/view/View;Landroid/widget/ImageView;)Z

    move-result v6

    if-eqz v6, :cond_4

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

.method private buildFallbackRefractionMesh(IIF)V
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

    const/4 v5, 0x0

    sub-float/2addr v3, v4

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v5, 0x3f87ae14    # 1.06f

    mul-float/2addr v4, v5

    const v5, 0x3e23d70a    # 0.16f

    mul-float v5, v5, p3

    const/high16 v6, 0x40f00000    # 7.5f

    iget v7, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v7, v6

    mul-float v7, v7, p3

    nop

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_0
    const/16 v10, 0xe

    if-gt v8, v10, :cond_3

    int-to-float v10, v8

    const/high16 v11, 0x41600000    # 14.0f

    div-float/2addr v10, v11

    move/from16 v11, p2

    int-to-float v12, v11

    mul-float/2addr v10, v12

    sub-float v12, v10, v2

    const/4 v13, 0x0

    :goto_1
    const/16 v14, 0x2c

    if-gt v13, v14, :cond_2

    int-to-float v14, v13

    const/high16 v15, 0x42300000    # 44.0f

    div-float/2addr v14, v15

    move/from16 v15, p1

    int-to-float v6, v15

    mul-float/2addr v14, v6

    sub-float v6, v14, v1

    move/from16 v16, v1

    neg-float v1, v3

    move/from16 v17, v2

    invoke-static {v3, v6}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float v1, v6, v1

    nop

    mul-float v2, v1, v1

    mul-float v18, v12, v12

    add-float v2, v2, v18

    move/from16 v18, v1

    float-to-double v1, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    div-float v2, v1, v4

    const/high16 v19, 0x3f800000    # 1.0f

    cmpg-float v20, v2, v19

    if-gez v20, :cond_1

    mul-float v14, v2, v2

    sub-float v14, v19, v14

    mul-float/2addr v14, v5

    add-float v14, v14, v19

    mul-float/2addr v6, v14

    add-float v6, v16, v6

    mul-float/2addr v14, v12

    add-float v14, v17, v14

    const v19, 0x3f28f5c3    # 0.66f

    cmpl-float v20, v2, v19

    if-lez v20, :cond_0

    const v20, 0x3a83126f    # 0.001f

    cmpl-float v20, v1, v20

    if-lez v20, :cond_0

    sub-float v2, v2, v19

    const v19, 0x3eae147b    # 0.34f

    div-float v2, v2, v19

    mul-float/2addr v2, v2

    mul-float/2addr v2, v7

    div-float v18, v18, v1

    mul-float v18, v18, v2

    add-float v6, v6, v18

    div-float v1, v12, v1

    mul-float/2addr v1, v2

    add-float/2addr v14, v1

    :cond_0
    iget-object v1, v0, Lher/mod/ModGlass$DockController;->meshVerts:[F

    aput v6, v1, v9

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->meshVerts:[F

    add-int/lit8 v2, v9, 0x1

    aput v14, v1, v2

    goto :goto_2

    :cond_1
    iget-object v1, v0, Lher/mod/ModGlass$DockController;->meshVerts:[F

    aput v14, v1, v9

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->meshVerts:[F

    add-int/lit8 v2, v9, 0x1

    aput v10, v1, v2

    :goto_2
    add-int/lit8 v9, v9, 0x2

    add-int/lit8 v13, v13, 0x1

    move/from16 v1, v16

    move/from16 v2, v17

    goto :goto_1

    :cond_2
    move/from16 v15, p1

    move/from16 v16, v1

    move/from16 v17, v2

    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    :cond_3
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

.method private clearApi33Effects()V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->api33Glass:Ljava/lang/Object;

    instance-of v0, v0, Lher/mod/ModGlass$Api33LiquidGlass;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->api33Glass:Ljava/lang/Object;

    check-cast v0, Lher/mod/ModGlass$Api33LiquidGlass;

    invoke-virtual {v0}, Lher/mod/ModGlass$Api33LiquidGlass;->clearAll()V

    :cond_0
    return-void
.end method

.method private drawDockAmbientShadow(Landroid/graphics/Canvas;)V
    .locals 6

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

    const v2, 0x40666666    # 3.6f

    iget v3, p0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v3, v2

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->shadowPaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v3, v3, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v3, :cond_0

    const/high16 v3, 0x36000000

    goto :goto_0

    :cond_0
    const v3, 0x1a141828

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

    iget-object v4, p0, Lher/mod/ModGlass$DockController;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v5, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v1, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    const v3, 0x3fe66666    # 1.8f

    iget v4, p0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v4, v3

    invoke-virtual {v1, v2, v4}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->shadowPaint:Landroid/graphics/Paint;

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v2, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v2, :cond_1

    const/high16 v2, 0x46000000    # 8192.0f

    goto :goto_1

    :cond_1
    const v2, 0x1e141828

    :goto_1
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawRestingActivePill(Landroid/graphics/Canvas;F)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v2, p2, v2

    if-gtz v2, :cond_0

    return-void

    :cond_0
    iget-object v2, v0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v3, v0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v5, 0x2

    if-ne v3, v5, :cond_7

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v3, v3, Lher/mod/ModPrefs$Palette;->dark:Z

    const/16 v5, 0xff

    if-eqz v3, :cond_1

    const/high16 v3, 0x42940000    # 74.0f

    mul-float v3, v3, p2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v3, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    goto :goto_0

    :cond_1
    const/high16 v3, 0x43280000    # 168.0f

    mul-float v3, v3, p2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v3, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    :goto_0
    iget-object v6, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v6, v6, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v6, :cond_2

    const/high16 v6, 0x41f00000    # 30.0f

    mul-float v6, v6, p2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/16 v7, 0xd7

    const/16 v8, 0xe6

    invoke-static {v6, v7, v8, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    goto :goto_1

    :cond_2
    const/high16 v6, 0x42b80000    # 92.0f

    mul-float v6, v6, p2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/16 v7, 0xf0

    const/16 v8, 0xf8

    invoke-static {v6, v7, v8, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    :goto_1
    iget-object v7, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v7, v7, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v7, :cond_3

    const/high16 v7, 0x42500000    # 52.0f

    mul-float v7, v7, p2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/16 v8, 0xc8

    const/16 v9, 0xe1

    invoke-static {v7, v8, v9, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    goto :goto_2

    :cond_3
    const/high16 v7, 0x43040000    # 132.0f

    mul-float v7, v7, p2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v7, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    :goto_2
    iget-object v8, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    new-instance v9, Landroid/graphics/LinearGradient;

    iget-object v10, v0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    iget v11, v10, Landroid/graphics/RectF;->top:F

    iget-object v10, v0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    iget v13, v10, Landroid/graphics/RectF;->bottom:F

    filled-new-array {v3, v6, v7}, [I

    move-result-object v14

    const/4 v3, 0x3

    new-array v15, v3, [F

    fill-array-data v15, :array_0

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v2, v2, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    invoke-virtual {v6, v7}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget v7, v0, Lher/mod/ModGlass$DockController;->density:F

    const v8, 0x3f0ccccd    # 0.55f

    mul-float/2addr v7, v8

    iget v9, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v9, v8

    invoke-virtual {v6, v7, v9}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    iget v7, v0, Lher/mod/ModGlass$DockController;->density:F

    const/high16 v9, 0x3f800000    # 1.0f

    mul-float/2addr v7, v9

    const v10, 0x3f8ccccd    # 1.1f

    invoke-static {v10, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/LinearGradient;

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget v11, v7, Landroid/graphics/RectF;->left:F

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget v12, v7, Landroid/graphics/RectF;->top:F

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget v13, v7, Landroid/graphics/RectF;->right:F

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget v14, v7, Landroid/graphics/RectF;->bottom:F

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v7, v7, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v7, :cond_4

    const v7, -0x4b000001

    goto :goto_3

    :cond_4
    const v7, -0xa000001

    :goto_3
    iget-object v15, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v15, v15, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v15, :cond_5

    const v15, 0x26ffffff

    goto :goto_4

    :cond_5
    const v15, 0x52ffffff

    :goto_4
    move/from16 v18, v8

    iget-object v8, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v8, v8, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v8, :cond_6

    const v8, 0x7affffff

    goto :goto_5

    :cond_6
    const v8, -0x2f000001

    :goto_5
    filled-new-array {v7, v15, v8}, [I

    move-result-object v15

    new-array v3, v3, [F

    fill-array-data v3, :array_1

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v16, v3

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    const/high16 v6, 0x437f0000    # 255.0f

    mul-float v6, v6, p2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget v6, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float v6, v6, v18

    sub-float v6, v2, v6

    invoke-static {v9, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iget v7, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float v7, v7, v18

    sub-float/2addr v2, v7

    invoke-static {v9, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6, v2, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_7

    :cond_7
    iget-object v3, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v3, v3, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v3, :cond_8

    const/high16 v3, 0x42580000    # 54.0f

    goto :goto_6

    :cond_8
    const/high16 v3, 0x42180000    # 38.0f

    :goto_6
    mul-float v3, v3, p2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget v5, v5, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v5, v3}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :goto_7
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f051eb8    # 0.52f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private ensureBitmaps(IIZ)V
    .locals 3

    iget v0, p0, Lher/mod/ModGlass$DockController;->cachedBmpW:I

    if-ne v0, p1, :cond_1

    iget v0, p0, Lher/mod/ModGlass$DockController;->cachedBmpH:I

    if-ne v0, p2, :cond_1

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p3, :cond_0

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->tabsBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->compositeBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    :cond_0
    return-void

    :cond_1
    iget v0, p0, Lher/mod/ModGlass$DockController;->cachedBmpW:I

    if-ne v0, p1, :cond_2

    iget v0, p0, Lher/mod/ModGlass$DockController;->cachedBmpH:I

    if-eq v0, p2, :cond_3

    :cond_2
    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->recycleBitmaps()V

    iput p1, p0, Lher/mod/ModGlass$DockController;->cachedBmpW:I

    iput p2, p0, Lher/mod/ModGlass$DockController;->cachedBmpH:I

    :cond_3
    iget-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    new-instance v0, Landroid/graphics/Canvas;

    iget-object v2, p0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    invoke-direct {v0, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lher/mod/ModGlass$DockController;->dockBgCanvas:Landroid/graphics/Canvas;

    iput-boolean v1, p0, Lher/mod/ModGlass$DockController;->dockBgDirty:Z

    :cond_5
    if-eqz p3, :cond_7

    iget-object p3, p0, Lher/mod/ModGlass$DockController;->tabsBmp:Landroid/graphics/Bitmap;

    if-eqz p3, :cond_6

    iget-object p3, p0, Lher/mod/ModGlass$DockController;->tabsBmp:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p3

    if-eqz p3, :cond_7

    :cond_6
    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, p3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p3

    iput-object p3, p0, Lher/mod/ModGlass$DockController;->tabsBmp:Landroid/graphics/Bitmap;

    new-instance p3, Landroid/graphics/Canvas;

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->tabsBmp:Landroid/graphics/Bitmap;

    invoke-direct {p3, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object p3, p0, Lher/mod/ModGlass$DockController;->tabsCanvas:Landroid/graphics/Canvas;

    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, p3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lher/mod/ModGlass$DockController;->compositeBmp:Landroid/graphics/Bitmap;

    new-instance p1, Landroid/graphics/Canvas;

    iget-object p2, p0, Lher/mod/ModGlass$DockController;->compositeBmp:Landroid/graphics/Bitmap;

    invoke-direct {p1, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object p1, p0, Lher/mod/ModGlass$DockController;->compositeCanvas:Landroid/graphics/Canvas;

    iput-boolean v1, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    :cond_7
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

.method private hasApi33Shaders()Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->api33Glass:Ljava/lang/Object;

    instance-of v0, v0, Lher/mod/ModGlass$Api33LiquidGlass;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->api33Glass:Ljava/lang/Object;

    check-cast v0, Lher/mod/ModGlass$Api33LiquidGlass;

    invoke-virtual {v0}, Lher/mod/ModGlass$Api33LiquidGlass;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isTintableVectorTab(Landroid/view/View;Landroid/widget/ImageView;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_2

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "qqc"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception v1

    :cond_1
    nop

    const v1, 0x7f090a66

    :try_start_1
    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "b"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    const-string v1, "uqc"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return p0

    :catchall_1
    move-exception p0

    :cond_2
    nop

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    instance-of p1, p0, Landroid/graphics/drawable/VectorDrawable;

    if-nez p1, :cond_4

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Vector"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    goto :goto_1

    :cond_4
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0

    :cond_5
    :goto_2
    return v0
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
    .locals 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_d

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->dockBgCanvas:Landroid/graphics/Canvas;

    if-eqz v1, :cond_d

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    if-nez v1, :cond_0

    goto/16 :goto_b

    :cond_0
    iget-object v1, v0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Bitmap;->eraseColor(I)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v1, v3

    iget v3, v0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v4, 0x2

    const/16 v5, 0xff

    const/4 v6, 0x0

    if-ne v3, v4, :cond_5

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v3, v3, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v3, :cond_1

    const/16 v3, 0x9c

    goto :goto_0

    :cond_1
    const/16 v3, 0x8a

    :goto_0
    iget-object v7, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v7, v7, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v7, :cond_2

    const/16 v7, 0xae

    goto :goto_1

    :cond_2
    const/16 v7, 0x9e

    :goto_1
    iget-object v8, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v8, v8, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v8, :cond_3

    const/16 v8, 0x20

    const/16 v9, 0x2a

    const/16 v10, 0x1c

    invoke-static {v3, v10, v8, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    goto :goto_2

    :cond_3
    invoke-static {v3, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    :goto_2
    iget-object v9, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v9, v9, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v9, :cond_4

    const/16 v9, 0x13

    const/16 v10, 0x1a

    const/16 v11, 0x10

    goto :goto_3

    :cond_4
    const/16 v9, 0xf2

    const/16 v10, 0xfc

    const/16 v11, 0xec

    :goto_3
    invoke-static {v7, v11, v9, v10}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    iget-object v9, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget v9, v9, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static {v9, v3}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v3

    const v9, 0x3e0f5c29    # 0.14f

    invoke-static {v8, v3, v9}, Lher/mod/ModGlass;->-$$Nest$smblendColor(IIF)I

    move-result v15

    invoke-static {v7, v3, v9}, Lher/mod/ModGlass;->-$$Nest$smblendColor(IIF)I

    move-result v16

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/LinearGradient;

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v12, v7, Landroid/graphics/RectF;->top:F

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v14, v7, Landroid/graphics/RectF;->bottom:F

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v11, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_4

    :cond_5
    iget-object v3, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget v7, v7, Lher/mod/ModPrefs$Palette;->surface:I

    const/16 v8, 0xd6

    iget v9, v0, Lher/mod/ModGlass$DockController;->cardAlpha:I

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static {v7, v8}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setColor(I)V

    :goto_4
    iget-object v3, v0, Lher/mod/ModGlass$DockController;->dockBgCanvas:Landroid/graphics/Canvas;

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget-object v8, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v7, v1, v1, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v3, v0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v7, 0x4

    if-ne v3, v4, :cond_8

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v10, v4, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v12, v4, Landroid/graphics/RectF;->bottom:F

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v4, v4, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v4, :cond_6

    const v4, 0x34ffffff

    goto :goto_5

    :cond_6
    const v4, -0x7f000001

    :goto_5
    iget-object v9, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v9, v9, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v9, :cond_7

    const v9, 0x16ffffff

    goto :goto_6

    :cond_7
    const v9, 0x38ffffff

    :goto_6
    const v11, 0x6ffffff

    const v13, 0xffffff

    filled-new-array {v4, v11, v13, v9}, [I

    move-result-object v13

    new-array v14, v7, [F

    fill-array-data v14, :array_0

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->dockBgCanvas:Landroid/graphics/Canvas;

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget-object v8, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v4, v1, v1, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_8
    iget-object v3, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v3, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    const v3, 0x3f19999a    # 0.6f

    iget v4, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v4, v3

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    invoke-virtual {v3, v4, v4}, Landroid/graphics/RectF;->inset(FF)V

    sub-float/2addr v1, v4

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    const v4, 0x3f933333    # 1.15f

    iget v8, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v8, v4

    const v4, 0x3fa66666    # 1.3f

    invoke-static {v4, v8}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/LinearGradient;

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget v9, v4, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget v10, v4, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget v11, v4, Landroid/graphics/RectF;->right:F

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget v12, v4, Landroid/graphics/RectF;->bottom:F

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v4, v4, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v4, :cond_9

    const v4, -0x47000001

    goto :goto_7

    :cond_9
    const v4, -0x5000001

    :goto_7
    iget-object v13, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v13, v13, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v13, :cond_a

    const v13, 0x30ffffff

    goto :goto_8

    :cond_a
    const v13, 0x64ffffff

    :goto_8
    iget-object v14, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v14, v14, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v14, :cond_b

    const v14, 0x24ffffff

    goto :goto_9

    :cond_b
    const v14, 0x50ffffff

    :goto_9
    iget-object v15, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v15, v15, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v15, :cond_c

    const v15, -0x77000001

    goto :goto_a

    :cond_c
    const v15, -0x23000001

    :goto_a
    filled-new-array {v4, v13, v14, v15}, [I

    move-result-object v13

    new-array v14, v7, [F

    fill-array-data v14, :array_1

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->dockBgCanvas:Landroid/graphics/Canvas;

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v4, v1, v1, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iput-boolean v2, v0, Lher/mod/ModGlass$DockController;->dockBgDirty:Z

    return-void

    :cond_d
    :goto_b
    return-void

    :array_0
    .array-data 4
        0x0
        0x3e75c28f    # 0.24f
        0x3f1eb852    # 0.62f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3eae147b    # 0.34f
        0x3f2e147b    # 0.68f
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

    invoke-static {v1, v2}, Lher/mod/ModGlass$DockController;->isTintableVectorTab(Landroid/view/View;Landroid/widget/ImageView;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Landroid/widget/ImageView;->clearColorFilter()V

    :cond_2
    invoke-static {v1}, Lher/mod/ModGlass;->-$$Nest$sminvokeTabRefresh(Landroid/view/View;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    return-void
.end method

.method private stepPhysics()V
    .locals 10

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_8

    iget-boolean v1, p0, Lher/mod/ModGlass$DockController;->attached:Z

    if-eqz v1, :cond_8

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->isActive()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_5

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

    const/high16 v2, 0x43a00000    # 320.0f

    mul-float/2addr v1, v2

    iget v2, p0, Lher/mod/ModGlass$DockController;->velocity:F

    const/high16 v5, 0x41b40000    # 22.5f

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

    const v2, 0x3f5c28f6    # 0.86f

    mul-float/2addr v1, v2

    iput v1, p0, Lher/mod/ModGlass$DockController;->velocity:F

    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-boolean v5, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    const/4 v6, 0x0

    if-nez v5, :cond_2

    iget-boolean v5, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    if-nez v5, :cond_2

    iget-wide v7, p0, Lher/mod/ModGlass$DockController;->holdLiftUntilMs:J

    cmp-long v5, v1, v7

    if-ltz v5, :cond_2

    iget v5, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iget v7, p0, Lher/mod/ModGlass$DockController;->pos:F

    sub-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v7, 0x3d851eb8    # 0.065f

    cmpg-float v5, v5, v7

    if-gez v5, :cond_2

    iget v5, p0, Lher/mod/ModGlass$DockController;->velocity:F

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v7, 0x3eb33333    # 0.35f

    cmpg-float v5, v5, v7

    if-gez v5, :cond_2

    iput v6, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    :cond_2
    iget v5, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iget v7, p0, Lher/mod/ModGlass$DockController;->lift:F

    cmpl-float v5, v5, v7

    if-lez v5, :cond_3

    const/high16 v5, 0x43f00000    # 480.0f

    goto :goto_1

    :cond_3
    const/high16 v5, 0x439b0000    # 310.0f

    :goto_1
    iget v7, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iget v8, p0, Lher/mod/ModGlass$DockController;->lift:F

    cmpl-float v7, v7, v8

    if-lez v7, :cond_4

    const/high16 v7, 0x41c80000    # 25.0f

    goto :goto_2

    :cond_4
    const/high16 v7, 0x41b80000    # 23.0f

    :goto_2
    iget v8, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iget v9, p0, Lher/mod/ModGlass$DockController;->lift:F

    sub-float/2addr v8, v9

    mul-float/2addr v8, v5

    iget v5, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    mul-float/2addr v5, v7

    sub-float/2addr v8, v5

    iget v5, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    mul-float/2addr v8, v3

    add-float/2addr v5, v8

    iput v5, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    iget v5, p0, Lher/mod/ModGlass$DockController;->lift:F

    iget v7, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    mul-float/2addr v7, v3

    add-float/2addr v5, v7

    const v3, 0x3f8f5c29    # 1.12f

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v6, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iput v3, p0, Lher/mod/ModGlass$DockController;->lift:F

    iget-boolean v3, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    if-eqz v3, :cond_5

    iget-boolean v3, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    if-nez v3, :cond_5

    iget v3, p0, Lher/mod/ModGlass$DockController;->velocity:F

    const v5, 0x3f570a3d    # 0.84f

    mul-float/2addr v3, v5

    iput v3, p0, Lher/mod/ModGlass$DockController;->velocity:F

    :cond_5
    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateBar()V

    iget-boolean v3, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    const/4 v5, 0x1

    if-nez v3, :cond_6

    iget-boolean v3, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    if-nez v3, :cond_6

    iget-wide v7, p0, Lher/mod/ModGlass$DockController;->holdLiftUntilMs:J

    cmp-long v1, v1, v7

    if-ltz v1, :cond_6

    iget v1, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iget v2, p0, Lher/mod/ModGlass$DockController;->pos:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3b449ba6    # 0.003f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_6

    iget v1, p0, Lher/mod/ModGlass$DockController;->velocity:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_6

    iget v1, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iget v3, p0, Lher/mod/ModGlass$DockController;->lift:F

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v4

    if-gez v1, :cond_6

    iget v1, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v2

    if-gez v1, :cond_6

    move v1, v5

    goto :goto_3

    :cond_6
    const/4 v1, 0x0

    :goto_3
    if-eqz v1, :cond_7

    iget v0, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->pos:F

    iput v6, p0, Lher/mod/ModGlass$DockController;->velocity:F

    iget v0, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->lift:F

    iput v6, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->invalidateBar()V

    goto :goto_4

    :cond_7
    iput-boolean v5, p0, Lher/mod/ModGlass$DockController;->animScheduled:Z

    iget-object v1, p0, Lher/mod/ModGlass$DockController;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->postOnAnimation(Ljava/lang/Runnable;)V

    :goto_4
    return-void

    :cond_8
    :goto_5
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

    const v3, 0x3e3851ec    # 0.18f

    add-float/2addr v0, v3

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const v0, -0x41c7ae14    # -0.18f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget v0, p0, Lher/mod/ModGlass$DockController;->pos:F

    iget v3, p0, Lher/mod/ModGlass$DockController;->pos:F

    iget v4, p0, Lher/mod/ModGlass$DockController;->pos:F

    sub-float v4, p1, v4

    const v5, 0x3ef5c28f    # 0.48f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    iput v3, p0, Lher/mod/ModGlass$DockController;->pos:F

    iput p1, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    iget p1, p0, Lher/mod/ModGlass$DockController;->pos:F

    sub-float/2addr p1, v0

    div-float/2addr p1, v2

    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v0, -0x3e700000    # -18.0f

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

    if-lez v1, :cond_b

    if-gtz v2, :cond_0

    goto/16 :goto_6

    :cond_0
    iget v4, v0, Lher/mod/ModGlass$DockController;->runwayH:F

    int-to-float v1, v1

    const v5, 0x3da3d70a    # 0.08f

    mul-float/2addr v5, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iget v5, v0, Lher/mod/ModGlass$DockController;->runwayV:F

    int-to-float v2, v2

    const v6, 0x3e75c28f    # 0.24f

    mul-float v7, v2, v6

    invoke-static {v5, v7}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    sub-float v8, v1, v4

    sub-float v9, v2, v5

    invoke-virtual {v7, v4, v5, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {v0}, Lher/mod/ModGlass$DockController;->refreshVisibleChildren()I

    iget v4, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    if-gtz v4, :cond_1

    return v3

    :cond_1
    iget-boolean v4, v0, Lher/mod/ModGlass$DockController;->initialized:Z

    const/4 v5, 0x1

    if-nez v4, :cond_2

    invoke-virtual {v0}, Lher/mod/ModGlass$DockController;->findSelectedSlot()I

    move-result v4

    if-ltz v4, :cond_2

    int-to-float v7, v4

    iput v7, v0, Lher/mod/ModGlass$DockController;->pos:F

    iput v7, v0, Lher/mod/ModGlass$DockController;->targetPos:F

    iput-boolean v5, v0, Lher/mod/ModGlass$DockController;->initialized:Z

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v7}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/ViewGroup;

    if-eqz v7, :cond_2

    const v8, 0x7f610031

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v7, v8, v4}, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V

    :cond_2
    iget v4, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    const/high16 v7, 0x40000000    # 2.0f

    const/4 v8, 0x2

    const/4 v9, 0x0

    if-ne v4, v5, :cond_3

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v4, v4, v3

    iget-object v10, v0, Lher/mod/ModGlass$DockController;->childWidths:[F

    aget v3, v10, v3

    const/high16 v10, 0x42e80000    # 116.0f

    iget v11, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v11, v10

    invoke-static {v3, v11}, Ljava/lang/Math;->min(FF)F

    move-result v3

    goto/16 :goto_1

    :cond_3
    iget v4, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    const v10, 0x3e3851ec    # 0.18f

    add-float/2addr v4, v10

    iget v10, v0, Lher/mod/ModGlass$DockController;->pos:F

    invoke-static {v4, v10}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v10, -0x41c7ae14    # -0.18f

    invoke-static {v10, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    cmpg-float v10, v4, v9

    if-gtz v10, :cond_4

    iget-object v10, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v10, v10, v5

    iget-object v11, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v11, v11, v3

    sub-float/2addr v10, v11

    iget-object v11, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v11, v11, v3

    mul-float/2addr v4, v10

    add-float/2addr v11, v4

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->childWidths:[F

    aget v3, v4, v3

    move v4, v11

    goto :goto_0

    :cond_4
    iget v3, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v3, v5

    int-to-float v3, v3

    cmpl-float v3, v4, v3

    if-ltz v3, :cond_5

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    iget v10, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v10, v5

    aget v3, v3, v10

    iget-object v10, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    iget v11, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v11, v8

    aget v10, v10, v11

    sub-float/2addr v3, v10

    iget-object v10, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    iget v11, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v11, v5

    aget v10, v10, v11

    iget v11, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v11, v5

    int-to-float v11, v11

    sub-float/2addr v4, v11

    mul-float/2addr v4, v3

    add-float/2addr v10, v4

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->childWidths:[F

    iget v4, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v4, v5

    aget v3, v3, v4

    move v4, v10

    goto :goto_0

    :cond_5
    float-to-double v10, v4

    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-int v3, v10

    iget v10, v0, Lher/mod/ModGlass$DockController;->visibleCount:I

    sub-int/2addr v10, v5

    add-int/lit8 v11, v3, 0x1

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    int-to-float v11, v3

    sub-float/2addr v4, v11

    iget-object v11, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v11, v11, v3

    iget-object v12, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v12, v12, v10

    iget-object v13, v0, Lher/mod/ModGlass$DockController;->childCenters:[F

    aget v13, v13, v3

    sub-float/2addr v12, v13

    mul-float/2addr v12, v4

    add-float/2addr v11, v12

    iget-object v12, v0, Lher/mod/ModGlass$DockController;->childWidths:[F

    aget v12, v12, v3

    iget-object v13, v0, Lher/mod/ModGlass$DockController;->childWidths:[F

    aget v10, v13, v10

    iget-object v13, v0, Lher/mod/ModGlass$DockController;->childWidths:[F

    aget v3, v13, v3

    sub-float/2addr v10, v3

    mul-float/2addr v10, v4

    add-float v3, v12, v10

    move v4, v11

    :goto_0
    const/high16 v10, 0x42840000    # 66.0f

    iget v11, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v11, v10

    iget v10, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v10, v7

    sub-float/2addr v3, v10

    const/high16 v10, 0x42ec0000    # 118.0f

    iget v12, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v12, v10

    invoke-static {v3, v12}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v11, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    :goto_1
    iget v10, v0, Lher/mod/ModGlass$DockController;->density:F

    const/high16 v11, 0x40900000    # 4.5f

    mul-float/2addr v10, v11

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float v13, v3, v12

    iget-object v14, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->left:F

    add-float/2addr v14, v13

    iget v15, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v15, v11

    add-float/2addr v14, v15

    iget-object v15, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->right:F

    sub-float/2addr v15, v13

    move/from16 p1, v5

    iget v5, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v5, v11

    sub-float/2addr v15, v5

    cmpg-float v5, v14, v15

    if-gtz v5, :cond_6

    invoke-static {v15, v4}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v14, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    goto :goto_2

    :cond_6
    iget-object v5, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    :goto_2
    iget-object v11, v0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    sub-float v14, v5, v13

    iget-object v15, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->top:F

    add-float/2addr v15, v10

    add-float/2addr v5, v13

    move/from16 p2, v7

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v7, v10

    invoke-virtual {v11, v14, v15, v5, v7}, Landroid/graphics/RectF;->set(FFFF)V

    const v5, 0x3f8a3d71    # 1.08f

    iget v7, v0, Lher/mod/ModGlass$DockController;->lift:F

    invoke-static {v5, v7}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v9, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget v7, v0, Lher/mod/ModGlass$DockController;->velocity:F

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const v10, 0x3ca3d70a    # 0.02f

    mul-float/2addr v10, v7

    invoke-static {v6, v10}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iget v10, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float v10, v10, p2

    const v11, 0x3e23d70a    # 0.16f

    mul-float/2addr v7, v11

    iget v11, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v7, v11

    invoke-static {v10, v7}, Ljava/lang/Math;->min(FF)F

    move-result v7

    iget v10, v0, Lher/mod/ModGlass$DockController;->style:I

    const/high16 v11, 0x40200000    # 2.5f

    if-ne v10, v8, :cond_7

    const v10, 0x40b9999a    # 5.8f

    mul-float/2addr v10, v5

    add-float v10, v10, p2

    goto :goto_3

    :cond_7
    mul-float v10, v5, v11

    :goto_3
    iget v14, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v10, v14

    mul-float/2addr v3, v6

    const v6, 0x3ef5c28f    # 0.48f

    mul-float/2addr v3, v6

    add-float/2addr v10, v3

    iget v3, v0, Lher/mod/ModGlass$DockController;->style:I

    if-ne v3, v8, :cond_8

    const v3, 0x4129999a    # 10.6f

    mul-float/2addr v3, v5

    const v6, 0x3fe66666    # 1.8f

    add-float/2addr v3, v6

    goto :goto_4

    :cond_8
    mul-float v3, v5, v11

    :goto_4
    iget v6, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v3, v6

    sub-float/2addr v3, v7

    invoke-static {v9, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    const v7, 0x3eeb851f    # 0.46f

    mul-float/2addr v6, v7

    add-float/2addr v13, v10

    invoke-static {v6, v13}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iget v7, v0, Lher/mod/ModGlass$DockController;->style:I

    if-ne v7, v8, :cond_9

    const/high16 v7, 0x40c00000    # 6.0f

    mul-float/2addr v5, v7

    const v7, 0x3f99999a    # 1.2f

    add-float/2addr v5, v7

    iget v7, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float v9, v5, v7

    :cond_9
    iget v5, v0, Lher/mod/ModGlass$DockController;->density:F

    const/high16 v7, 0x3fc00000    # 1.5f

    mul-float/2addr v5, v7

    add-float/2addr v5, v6

    iget-object v8, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    add-float/2addr v8, v6

    sub-float/2addr v8, v9

    invoke-static {v5, v8}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget v8, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v8, v7

    sub-float/2addr v1, v8

    sub-float/2addr v1, v6

    iget-object v8, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    sub-float/2addr v8, v6

    add-float/2addr v8, v9

    invoke-static {v1, v8}, Ljava/lang/Math;->min(FF)F

    move-result v1

    cmpg-float v8, v5, v1

    if-gtz v8, :cond_a

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_5

    :cond_a
    iget-object v1, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    :goto_5
    iget v4, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v4, v7

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    sub-float/2addr v5, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget v5, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v5, v7

    sub-float/2addr v2, v5

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->pillRect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v5, v3

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    sub-float v5, v1, v6

    add-float/2addr v1, v6

    invoke-virtual {v3, v5, v4, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v1, v12

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    return p1

    :cond_b
    :goto_6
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
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lher/mod/ModGlass$DockController;->style:I

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    const/4 v0, 0x0

    iput v0, p0, Lher/mod/ModGlass$DockController;->lift:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->velocity:F

    iput v0, p0, Lher/mod/ModGlass$DockController;->liftVel:F

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lher/mod/ModGlass$DockController;->holdLiftUntilMs:J

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->stopTicker()V

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->clearApi33Effects()V

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->restoreDragPreviewTints()V

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->recycleBitmaps()V

    return-void
.end method

.method dispatchDraw(Landroid/graphics/Canvas;)Z
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v4, :cond_16

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    if-nez v3, :cond_0

    goto/16 :goto_a

    :cond_0
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getWidth()I

    move-result v3

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getHeight()I

    move-result v5

    if-lez v3, :cond_15

    if-gtz v5, :cond_1

    goto/16 :goto_9

    :cond_1
    invoke-direct {v0, v3, v5}, Lher/mod/ModGlass$DockController;->updateGeometry(II)Z

    move-result v6

    iget v7, v0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v8, 0x2

    const/4 v12, 0x1

    if-ne v7, v8, :cond_2

    invoke-virtual {v1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-direct {v0}, Lher/mod/ModGlass$DockController;->hasApi33Shaders()Z

    move-result v7

    if-eqz v7, :cond_2

    move v7, v12

    goto :goto_0

    :cond_2
    move v7, v2

    :goto_0
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v9

    const/high16 v10, 0x40000000    # 2.0f

    if-nez v9, :cond_3

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getAlpha()F

    move-result v9

    const v11, 0x3f75c28f    # 0.96f

    cmpl-float v9, v9, v11

    if-ltz v9, :cond_3

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getTranslationY()F

    move-result v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpg-float v9, v9, v10

    if-gez v9, :cond_3

    move v9, v12

    goto :goto_1

    :cond_3
    move v9, v2

    :goto_1
    if-nez v7, :cond_4

    iget v11, v0, Lher/mod/ModGlass$DockController;->style:I

    if-ne v11, v8, :cond_4

    move v11, v12

    goto :goto_2

    :cond_4
    move v11, v2

    :goto_2
    invoke-direct {v0, v3, v5, v11}, Lher/mod/ModGlass$DockController;->ensureBitmaps(IIZ)V

    iget-boolean v11, v0, Lher/mod/ModGlass$DockController;->dockBgDirty:Z

    if-eqz v11, :cond_5

    invoke-direct {v0}, Lher/mod/ModGlass$DockController;->renderDockSurfaceToBitmap()V

    :cond_5
    iget v11, v0, Lher/mod/ModGlass$DockController;->lift:F

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v13, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    const/4 v14, 0x0

    invoke-static {v14, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    const/4 v15, 0x0

    if-eqz v7, :cond_9

    invoke-direct/range {p0 .. p1}, Lher/mod/ModGlass$DockController;->drawDockAmbientShadow(Landroid/graphics/Canvas;)V

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_6

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_6

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v3, v14, v14, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_6
    if-eqz v6, :cond_7

    const v3, 0x3fb33333    # 1.4f

    mul-float/2addr v3, v11

    sub-float/2addr v13, v3

    invoke-static {v14, v13}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v5, 0x3f266666    # 0.65f

    mul-float/2addr v3, v5

    invoke-direct {v0, v1, v3}, Lher/mod/ModGlass$DockController;->drawRestingActivePill(Landroid/graphics/Canvas;F)V

    :cond_7
    invoke-static {v4, v1}, Lher/mod/ModGlass;->-$$Nest$sminvokeSuperDispatchDraw(Landroid/view/View;Landroid/graphics/Canvas;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->api33Glass:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, Lher/mod/ModGlass$Api33LiquidGlass;

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    move v7, v6

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    move/from16 v16, v7

    iget v7, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    move/from16 v17, v9

    iget v9, v0, Lher/mod/ModGlass$DockController;->density:F

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v10, v1, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v16, :cond_8

    if-eqz v17, :cond_8

    move v2, v12

    :cond_8
    move v8, v11

    move v11, v2

    invoke-virtual/range {v3 .. v11}, Lher/mod/ModGlass$Api33LiquidGlass;->updateDropletLens(Landroid/view/View;Landroid/graphics/RectF;Landroid/graphics/RectF;FFFZZ)Z

    return v12

    :cond_9
    move/from16 v16, v6

    move/from16 v17, v9

    invoke-direct {v0}, Lher/mod/ModGlass$DockController;->clearApi33Effects()V

    iget v6, v0, Lher/mod/ModGlass$DockController;->style:I

    const/high16 v7, 0x41d00000    # 26.0f

    const v9, 0x3c75c28f    # 0.015f

    if-ne v6, v8, :cond_10

    if-eqz v16, :cond_10

    cmpg-float v6, v11, v9

    if-lez v6, :cond_10

    if-nez v17, :cond_a

    move/from16 v17, v12

    goto/16 :goto_6

    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    iget-boolean v6, v0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    if-nez v6, :cond_b

    move/from16 v17, v12

    iget-wide v12, v0, Lher/mod/ModGlass$DockController;->animBoostUntilMs:J

    cmp-long v6, v8, v12

    if-gez v6, :cond_c

    iget-wide v12, v0, Lher/mod/ModGlass$DockController;->lastTabsCaptureMs:J

    sub-long v12, v8, v12

    const-wide/16 v18, 0x1c

    cmp-long v6, v12, v18

    if-lez v6, :cond_c

    goto :goto_3

    :cond_b
    move/from16 v17, v12

    :goto_3
    iget-object v6, v0, Lher/mod/ModGlass$DockController;->tabsBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v6, v2}, Landroid/graphics/Bitmap;->eraseColor(I)V

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->tabsCanvas:Landroid/graphics/Canvas;

    invoke-static {v4, v6}, Lher/mod/ModGlass;->-$$Nest$sminvokeSuperDispatchDraw(Landroid/view/View;Landroid/graphics/Canvas;)V

    iput-boolean v2, v0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    iput-wide v8, v0, Lher/mod/ModGlass$DockController;->lastTabsCaptureMs:J

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->compositeBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4, v2}, Landroid/graphics/Bitmap;->eraseColor(I)V

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->compositeCanvas:Landroid/graphics/Canvas;

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4, v6, v14, v14, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->compositeCanvas:Landroid/graphics/Canvas;

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->tabsBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4, v6, v14, v14, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_c
    iget-object v4, v0, Lher/mod/ModGlass$DockController;->lensPath:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->rewind()V

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->lensPath:Landroid/graphics/Path;

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget v8, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget v9, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    sget-object v12, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v6, v8, v9, v12}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    invoke-direct/range {p0 .. p1}, Lher/mod/ModGlass$DockController;->drawDockAmbientShadow(Landroid/graphics/Canvas;)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->lensPath:Landroid/graphics/Path;

    invoke-static {v1, v4}, Lher/mod/ModGlass;->-$$Nest$smclipOutPathCompat(Landroid/graphics/Canvas;Landroid/graphics/Path;)V

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->compositeBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v4, v14, v14, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v4, v6}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    const/high16 v6, -0x40000000    # -2.0f

    iget v8, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v8, v6

    mul-float/2addr v8, v11

    const/high16 v6, -0x40400000    # -1.5f

    iget v9, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v9, v6

    mul-float/2addr v9, v11

    invoke-virtual {v4, v8, v9}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    iget v6, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v6, v10

    mul-float/2addr v6, v11

    invoke-virtual {v4, v14, v6}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->shadowPaint:Landroid/graphics/Paint;

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v6, v6, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v6, :cond_d

    const/high16 v7, 0x42600000    # 56.0f

    :cond_d
    mul-float/2addr v7, v11

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v6, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->shadowRect:Landroid/graphics/RectF;

    iget v4, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget v6, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v6, v10

    add-float/2addr v4, v6

    iget v6, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget v7, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v7, v10

    add-float/2addr v6, v7

    iget-object v7, v0, Lher/mod/ModGlass$DockController;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-direct {v0, v3, v5, v11}, Lher/mod/ModGlass$DockController;->buildFallbackRefractionMesh(IIF)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->lensPath:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->meshPaint:Landroid/graphics/Paint;

    const/16 v10, 0xff

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->compositeBmp:Landroid/graphics/Bitmap;

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->meshVerts:[F

    const/4 v8, 0x0

    iget-object v9, v0, Lher/mod/ModGlass$DockController;->meshPaint:Landroid/graphics/Paint;

    const/16 v3, 0x2c

    const/16 v4, 0xe

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawBitmapMesh(Landroid/graphics/Bitmap;II[FI[IILandroid/graphics/Paint;)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    mul-float/2addr v6, v4

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-virtual {v2, v3, v6}, Landroid/graphics/Matrix;->setScale(FF)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v2, v2, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v2, :cond_e

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->domeDarkRadial:Landroid/graphics/RadialGradient;

    goto :goto_4

    :cond_e
    iget-object v2, v0, Lher/mod/ModGlass$DockController;->domeLightRadial:Landroid/graphics/RadialGradient;

    :goto_4
    iget-object v3, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v3}, Landroid/graphics/RadialGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    const/high16 v3, 0x43340000    # 180.0f

    mul-float/2addr v3, v11

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget v3, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget v5, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float/2addr v3, v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v5, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->domeTopSheen:Landroid/graphics/LinearGradient;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v3}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->domeTopSheen:Landroid/graphics/LinearGradient;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    const/high16 v3, 0x432a0000    # 170.0f

    mul-float/2addr v3, v11

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget v3, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget v5, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->domePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    invoke-virtual {v2, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    const v2, 0x3f59999a    # 0.85f

    iget v3, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v3, v2

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    invoke-virtual {v2, v3, v3}, Landroid/graphics/RectF;->inset(FF)V

    iget v2, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    sub-float/2addr v2, v3

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    mul-float/2addr v6, v4

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v5, v4}, Landroid/graphics/Matrix;->setScale(FF)V

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v3, v3, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v3, :cond_f

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->fresnelRimDark:Landroid/graphics/LinearGradient;

    goto :goto_5

    :cond_f
    iget-object v3, v0, Lher/mod/ModGlass$DockController;->fresnelRimLight:Landroid/graphics/LinearGradient;

    :goto_5
    iget-object v4, v0, Lher/mod/ModGlass$DockController;->shaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, v4}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    const v4, 0x3f8ccccd    # 1.1f

    iget v5, v0, Lher/mod/ModGlass$DockController;->density:F

    mul-float/2addr v5, v4

    const v4, 0x3f99999a    # 1.2f

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    const/high16 v4, 0x436b0000    # 235.0f

    mul-float/2addr v11, v4

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v10, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->rimRect:Landroid/graphics/RectF;

    iget-object v4, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, v0, Lher/mod/ModGlass$DockController;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    return v17

    :cond_10
    move/from16 v17, v12

    :goto_6
    invoke-direct/range {p0 .. p1}, Lher/mod/ModGlass$DockController;->drawDockAmbientShadow(Landroid/graphics/Canvas;)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_11

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_11

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->dockBgBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2, v14, v14, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_11
    if-eqz v16, :cond_14

    iget v2, v0, Lher/mod/ModGlass$DockController;->style:I

    move/from16 v3, v17

    if-ne v2, v3, :cond_13

    cmpl-float v2, v11, v9

    if-lez v2, :cond_13

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    iget-object v3, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget v3, v3, Lher/mod/ModPrefs$Palette;->accent:I

    iget-object v5, v0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v5, v5, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v5, :cond_12

    const/high16 v5, 0x42580000    # 54.0f

    goto :goto_7

    :cond_12
    const/high16 v5, 0x42180000    # 38.0f

    :goto_7
    mul-float/2addr v11, v7

    add-float/2addr v5, v11

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v3, v5}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    iget v3, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget v5, v0, Lher/mod/ModGlass$DockController;->lensRadius:F

    iget-object v6, v0, Lher/mod/ModGlass$DockController;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_8

    :cond_13
    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v5}, Lher/mod/ModGlass$DockController;->drawRestingActivePill(Landroid/graphics/Canvas;F)V

    :cond_14
    :goto_8
    invoke-static {v4, v1}, Lher/mod/ModGlass;->-$$Nest$sminvokeSuperDispatchDraw(Landroid/view/View;Landroid/graphics/Canvas;)V

    const/16 v17, 0x1

    return v17

    :cond_15
    :goto_9
    return v2

    :cond_16
    :goto_a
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
    .locals 5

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
    const p1, 0x3f19999a    # 0.6f

    :goto_0
    iput p1, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0xd2

    add-long/2addr v1, v3

    iput-wide v1, p0, Lher/mod/ModGlass$DockController;->holdLiftUntilMs:J

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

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

    const v5, 0x3f59999a    # 0.85f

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
    .locals 8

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

    const-wide/16 v2, 0xd2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    packed-switch v0, :pswitch_data_0

    return v1

    :pswitch_0
    iput-boolean v1, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    iput-boolean v1, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lher/mod/ModGlass$DockController;->holdLiftUntilMs:J

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->restoreDragPreviewTints()V

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->findSelectedSlot()I

    move-result p1

    if-ltz p1, :cond_2

    int-to-float p1, p1

    iput p1, p0, Lher/mod/ModGlass$DockController;->targetPos:F

    :cond_2
    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->ensureTick()V

    return v5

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

    iput-boolean v5, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    :cond_3
    iget-boolean v0, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    if-eqz v0, :cond_4

    iput v4, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-direct {p0, p1}, Lher/mod/ModGlass$DockController;->updateDragTo(F)V

    :cond_4
    return v5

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

    iput v4, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    add-long/2addr v6, v2

    iput-wide v6, p0, Lher/mod/ModGlass$DockController;->holdLiftUntilMs:J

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
    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->restoreDragPreviewTints()V

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->ensureTick()V

    return v5

    :pswitch_3
    iput-boolean v5, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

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
    const v4, 0x3f19999a    # 0.6f

    :goto_1
    iput v4, p0, Lher/mod/ModGlass$DockController;->targetLift:F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, v2

    iput-wide v0, p0, Lher/mod/ModGlass$DockController;->holdLiftUntilMs:J

    iput-boolean v5, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->ensureTick()V

    return v5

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
    .locals 12

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/view/ViewGroup;

    if-nez v2, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lher/mod/ModGlass$DockController;->style:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->hasApi33Shaders()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v0, :cond_3

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    if-lez v0, :cond_3

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getHeight()I

    move-result v0

    if-lez v0, :cond_3

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lher/mod/ModGlass$DockController;->updateGeometry(II)Z

    move-result v0

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getVisibility()I

    move-result v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v1, :cond_1

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getAlpha()F

    move-result v1

    const v5, 0x3f75c28f    # 0.96f

    cmpl-float v1, v1, v5

    if-ltz v1, :cond_1

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getTranslationY()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v5, 0x40000000    # 2.0f

    cmpg-float v1, v1, v5

    if-gez v1, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v4

    :goto_0
    const/high16 v5, 0x3f800000    # 1.0f

    iget v6, p0, Lher/mod/ModGlass$DockController;->lift:F

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const/4 v6, 0x0

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->api33Glass:Ljava/lang/Object;

    check-cast v5, Lher/mod/ModGlass$Api33LiquidGlass;

    move v7, v3

    iget-object v3, p0, Lher/mod/ModGlass$DockController;->dockRect:Landroid/graphics/RectF;

    move v8, v4

    iget-object v4, p0, Lher/mod/ModGlass$DockController;->lensRect:Landroid/graphics/RectF;

    move v9, v1

    move-object v1, v5

    iget v5, p0, Lher/mod/ModGlass$DockController;->lensRadius:F

    move v10, v7

    iget v7, p0, Lher/mod/ModGlass$DockController;->density:F

    iget-object v11, p0, Lher/mod/ModGlass$DockController;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v11, v11, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v0, :cond_2

    if-eqz v9, :cond_2

    move v9, v10

    goto :goto_1

    :cond_2
    move v9, v8

    :goto_1
    move v8, v11

    invoke-virtual/range {v1 .. v9}, Lher/mod/ModGlass$Api33LiquidGlass;->updateDropletLens(Landroid/view/View;Landroid/graphics/RectF;Landroid/graphics/RectF;FFFZZ)Z

    :cond_3
    invoke-virtual {v2}, Landroid/view/ViewGroup;->invalidate()V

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

    invoke-static {p1}, Lher/mod/ModGlass;->-$$Nest$smdisableParentClipping(Landroid/view/View;)V

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->dockBgDirty:Z

    iput-boolean v0, p0, Lher/mod/ModGlass$DockController;->tabsDirty:Z

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lher/mod/ModGlass$DockController;->syncSelectionFromBar(Z)V

    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->requestApplyInsets()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :goto_0
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lher/mod/ModGlass$DockController;->attached:Z

    iput-boolean p1, p0, Lher/mod/ModGlass$DockController;->dragging:Z

    iput-boolean p1, p0, Lher/mod/ModGlass$DockController;->touchDown:Z

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->stopTicker()V

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->clearApi33Effects()V

    invoke-direct {p0}, Lher/mod/ModGlass$DockController;->restoreDragPreviewTints()V

    return-void
.end method

.method refreshVisibleChildren()I
    .locals 9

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

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_4

    iget v4, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->visibleViews:[Landroid/view/View;

    array-length v5, v5

    if-ge v4, v5, :cond_4

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_3

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    instance-of v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v7, 0x1

    if-eqz v6, :cond_2

    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-nez v6, :cond_1

    iget v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-nez v6, :cond_1

    iget v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-nez v6, :cond_1

    iget v5, v5, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eqz v5, :cond_2

    :cond_1
    move v3, v7

    :cond_2
    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v5

    if-lez v5, :cond_3

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->visibleViews:[Landroid/view/View;

    iget v6, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    aput-object v4, v5, v6

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->childWidths:[F

    iget v6, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v8

    int-to-float v8, v8

    aput v8, v5, v6

    iget-object v5, p0, Lher/mod/ModGlass$DockController;->childCenters:[F

    iget v6, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v8

    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v4

    add-int/2addr v8, v4

    int-to-float v4, v8

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v4, v8

    aput v4, v5, v6

    iget v4, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    add-int/2addr v4, v7

    iput v4, p0, Lher/mod/ModGlass$DockController;->visibleCount:I

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    if-eqz v3, :cond_5

    iget v1, p0, Lher/mod/ModGlass$DockController;->density:F

    invoke-static {v0, v1}, Lher/mod/ModGlass;->-$$Nest$smnormalizeDockChildrenLayout(Landroid/view/ViewGroup;F)V

    :cond_5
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

    const-wide/16 v4, 0x168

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

    iget-wide v0, p0, Lher/mod/ModGlass$DockController;->holdLiftUntilMs:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x104

    add-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lher/mod/ModGlass$DockController;->holdLiftUntilMs:J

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

    const v1, 0x3fcccccd    # 1.6f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_5

    iget v0, p0, Lher/mod/ModGlass$DockController;->velocity:F

    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result p1

    const v1, 0x40333333    # 2.8f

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
