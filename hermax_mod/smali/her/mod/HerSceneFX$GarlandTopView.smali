.class final Lher/mod/HerSceneFX$GarlandTopView;
.super Landroid/view/View;
.source "HerSceneFX.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerSceneFX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "GarlandTopView"
.end annotation


# instance fields
.field private final bulbPaint:Landroid/graphics/Paint;

.field private color:I

.field private final glintPaint:Landroid/graphics/Paint;

.field private final haloPaint:Landroid/graphics/Paint;

.field private final hsv:[F

.field private mode:I

.field private multiColor:Z

.field private power:I

.field private running:Z

.field private final socketPaint:Landroid/graphics/Paint;

.field private startMs:J

.field private final wirePaint:Landroid/graphics/Paint;

.field private final wirePath:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->wirePaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->socketPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->haloPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->bulbPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->glintPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->wirePath:Landroid/graphics/Path;

    const/4 p1, 0x3

    new-array p1, p1, [F

    iput-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->hsv:[F

    sget-object p1, Lher/mod/HerSceneFX;->GLOW_PRESET_COLORS:[I

    const/4 v1, 0x0

    aget p1, p1, v1

    iput p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->color:I

    const/16 p1, 0x41

    iput p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->power:I

    iput v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->mode:I

    iput-boolean v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->multiColor:Z

    iput-boolean v1, p0, Lher/mod/HerSceneFX$GarlandTopView;->running:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->startMs:J

    iget-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->wirePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->wirePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->reloadConfig()V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lher/mod/HerSceneFX$GarlandTopView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lher/mod/HerSceneFX;->isGarlandOn(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Lher/mod/HerSceneFX$GarlandTopView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lher/mod/HerSceneFX;->isGarlandTopOn(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {v0}, Lher/mod/HerSceneFX$GarlandTopView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lher/mod/HerSceneFX$GarlandTopView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const v2, 0x7f090200

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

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

    move-result-wide v1

    iget-wide v3, v0, Lher/mod/HerSceneFX$GarlandTopView;->startMs:J

    sub-long/2addr v1, v3

    long-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float v6, v1, v2

    invoke-virtual {v0}, Lher/mod/HerSceneFX$GarlandTopView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v11, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {v0}, Lher/mod/HerSceneFX$GarlandTopView;->getWidth()I

    move-result v4

    iget v7, v0, Lher/mod/HerSceneFX$GarlandTopView;->color:I

    iget v8, v0, Lher/mod/HerSceneFX$GarlandTopView;->mode:I

    iget v9, v0, Lher/mod/HerSceneFX$GarlandTopView;->power:I

    iget-boolean v10, v0, Lher/mod/HerSceneFX$GarlandTopView;->multiColor:Z

    iget-object v12, v0, Lher/mod/HerSceneFX$GarlandTopView;->wirePaint:Landroid/graphics/Paint;

    iget-object v13, v0, Lher/mod/HerSceneFX$GarlandTopView;->socketPaint:Landroid/graphics/Paint;

    iget-object v14, v0, Lher/mod/HerSceneFX$GarlandTopView;->haloPaint:Landroid/graphics/Paint;

    iget-object v15, v0, Lher/mod/HerSceneFX$GarlandTopView;->bulbPaint:Landroid/graphics/Paint;

    iget-object v1, v0, Lher/mod/HerSceneFX$GarlandTopView;->glintPaint:Landroid/graphics/Paint;

    iget-object v2, v0, Lher/mod/HerSceneFX$GarlandTopView;->wirePath:Landroid/graphics/Path;

    iget-object v3, v0, Lher/mod/HerSceneFX$GarlandTopView;->hsv:[F

    const/4 v5, 0x0

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    move-object/from16 v3, p1

    invoke-static/range {v3 .. v18}, Lher/mod/HerSceneFX;->-$$Nest$smdrawFestiveGarland(Landroid/graphics/Canvas;IFFIIIZFLandroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Path;[F)V

    iget-boolean v1, v0, Lher/mod/HerSceneFX$GarlandTopView;->running:Z

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lher/mod/HerSceneFX$GarlandTopView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Lher/mod/HerSceneFX$GarlandTopView;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_3

    const-wide/16 v1, 0x28

    invoke-virtual {v0, v1, v2}, Lher/mod/HerSceneFX$GarlandTopView;->postInvalidateDelayed(J)V

    :cond_3
    return-void

    :cond_4
    :goto_0
    return-void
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

    invoke-static {v0}, Lher/mod/HerSceneFX;->isGarlandMulti(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lher/mod/HerSceneFX$GarlandTopView;->multiColor:Z

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->invalidate()V

    return-void
.end method

.method setRunning(Z)V
    .locals 2

    iput-boolean p1, p0, Lher/mod/HerSceneFX$GarlandTopView;->running:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lher/mod/HerSceneFX$GarlandTopView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    const-wide/16 v0, 0x21

    invoke-virtual {p0, v0, v1}, Lher/mod/HerSceneFX$GarlandTopView;->postInvalidateDelayed(J)V

    :cond_0
    return-void
.end method
