.class final Lher/mod/HerCatsOverlay$CatStageView;
.super Landroid/view/View;
.source "HerCatsOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerCatsOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CatStageView"
.end annotation


# static fields
.field private static final PHRASES:[Ljava/lang/String;


# instance fields
.field private aspect:F

.field private final blushPaint:Landroid/graphics/Paint;

.field private final bmpPaint:Landroid/graphics/Paint;

.field private final bubblePaint:Landroid/graphics/Paint;

.field private catSizePx:F

.field private final cats:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lher/mod/HerCatsOverlay$CatEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final d:F

.field private downAt:J

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private final dstRect:Landroid/graphics/RectF;

.field private final fishes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lher/mod/HerCatsOverlay$FishTreat;",
            ">;"
        }
    .end annotation
.end field

.field private grabbed:Lher/mod/HerCatsOverlay$CatEntity;

.field private hasPawPerk:Z

.field private final heartPath:Landroid/graphics/Path;

.field private lastMoveAt:J

.field private lastMs:J

.field private lastTapAt:J

.field private lastX:F

.field private lastY:F

.field private mode:I

.field private nextHeart:F

.field private final pPaint:Landroid/graphics/Paint;

.field private final parts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lher/mod/HerCatsOverlay$Particle;",
            ">;"
        }
    .end annotation
.end field

.field private final rng:Ljava/util/Random;

.field private running:Z

.field private sprite:Landroid/graphics/Bitmap;

.field private final textPaint:Landroid/graphics/Paint;

.field private velX:F

.field private velY:F


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-string v4, "\u0442\u0435\u043f\u043b\u043e~"

    const-string v5, "\u043b\u0430\u043f\u043a\u0438!"

    const-string v0, "\u043c\u0443\u0440\u0440"

    const-string v1, "\u043c\u044f\u0443!"

    const-string v2, "\u0435\u0449\u0451!"

    const-string v3, "\u0443\u044e\u0442\u043d\u043e"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lher/mod/HerCatsOverlay$CatStageView;->PHRASES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 4

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->parts:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->fishes:Ljava/util/List;

    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->rng:Ljava/util/Random;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->bmpPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->blushPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->pPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->bubblePaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->textPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->dstRect:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->heartPath:Landroid/graphics/Path;

    const v0, 0x3f933333    # 1.15f

    iput v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->aspect:F

    const/4 v0, 0x0

    iput v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    const/high16 v2, 0x42980000    # 76.0f

    iput v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->catSizePx:F

    iput-boolean v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->running:Z

    iput-boolean v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->hasPawPerk:Z

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastMs:J

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    iget-object p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->textPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x41400000    # 12.0f

    iget v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v2, v0

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->textPaint:Landroid/graphics/Paint;

    const v0, -0xe1e4dc

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->textPaint:Landroid/graphics/Paint;

    const-string v0, "sans-serif-medium"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->textPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->bubblePaint:Landroid/graphics/Paint;

    const v0, -0x11000001

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->reloadConfig()V

    return-void
.end method

.method private hitTest(FF)Lher/mod/HerCatsOverlay$CatEntity;
    .locals 5

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    iget-object v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lher/mod/HerCatsOverlay$CatEntity;

    iget v2, v1, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    iget v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->aspect:F

    mul-float/2addr v2, v3

    const v3, 0x3f0f5c29    # 0.56f

    mul-float/2addr v2, v3

    iget v4, v1, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float/2addr v4, v3

    iget v3, v1, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    sub-float v3, p1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v2, v3, v2

    if-gtz v2, :cond_0

    iget v2, v1, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    sub-float v2, p2, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v4

    if-gtz v2, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private setupCats(II)V
    .locals 6

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-nez v0, :cond_0

    new-instance v0, Lher/mod/HerCatsOverlay$CatEntity;

    invoke-direct {v0}, Lher/mod/HerCatsOverlay$CatEntity;-><init>()V

    iget v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->catSizePx:F

    iput v1, v0, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "her_cat_pos_x_frac"

    const/16 v3, 0x4e

    invoke-static {v1, v2, v3}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "her_cat_pos_y_frac"

    const/16 v5, 0x48

    invoke-static {v3, v4, v5}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    int-to-float p1, p1

    mul-float/2addr v1, p1

    iget v2, v0, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v4

    iget v5, v0, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float/2addr v5, v4

    sub-float/2addr p1, v5

    invoke-static {v1, v2, p1}, Lher/mod/HerCatsOverlay;->-$$Nest$smclampF(FFF)F

    move-result p1

    iput p1, v0, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    int-to-float p1, p2

    mul-float/2addr v3, p1

    iget p2, v0, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v1, 0x3f4ccccd    # 0.8f

    mul-float/2addr p2, v1

    iget v1, v0, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    sub-float/2addr p1, v1

    invoke-static {v3, p2, p1}, Lher/mod/HerCatsOverlay;->-$$Nest$smclampF(FFF)F

    move-result p1

    iput p1, v0, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget-object p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    if-ge v0, v1, :cond_4

    new-instance v1, Lher/mod/HerCatsOverlay$CatEntity;

    invoke-direct {v1}, Lher/mod/HerCatsOverlay$CatEntity;-><init>()V

    iget v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->catSizePx:F

    if-nez v0, :cond_1

    const v3, 0x3f6b851f    # 0.92f

    goto :goto_1

    :cond_1
    const v3, 0x3f47ae14    # 0.78f

    :goto_1
    mul-float/2addr v2, v3

    iput v2, v1, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    int-to-float v2, p1

    if-nez v0, :cond_2

    const/high16 v3, 0x3e800000    # 0.25f

    goto :goto_2

    :cond_2
    const v3, 0x3f3851ec    # 0.72f

    :goto_2
    mul-float/2addr v2, v3

    iput v2, v1, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    int-to-float v2, p2

    const/high16 v3, 0x42c40000    # 98.0f

    iget v4, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v4, v3

    sub-float/2addr v2, v4

    iget v3, v1, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    iput v2, v1, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    if-nez v0, :cond_3

    const/4 v2, 0x1

    goto :goto_3

    :cond_3
    const/4 v2, -0x1

    :goto_3
    iput v2, v1, Lher/mod/HerCatsOverlay$CatEntity;->dir:I

    int-to-float v2, v0

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x42400000    # 48.0f

    add-float/2addr v2, v3

    iget v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v2, v3

    iget v3, v1, Lher/mod/HerCatsOverlay$CatEntity;->dir:I

    int-to-float v3, v3

    mul-float/2addr v2, v3

    iput v2, v1, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    iget-object v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    :goto_4
    return-void
.end method

.method private spawnBurst(FFIZ)V
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p3, :cond_3

    new-instance v2, Lher/mod/HerCatsOverlay$Particle;

    invoke-direct {v2}, Lher/mod/HerCatsOverlay$Particle;-><init>()V

    iget-object v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->rng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const/high16 v4, 0x3f000000    # 0.5f

    sub-float/2addr v3, v4

    const/high16 v5, 0x42000000    # 32.0f

    mul-float/2addr v3, v5

    iget v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v3, v5

    add-float/2addr v3, p1

    iput v3, v2, Lher/mod/HerCatsOverlay$Particle;->x:F

    iget-object v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->rng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    sub-float/2addr v3, v4

    const/high16 v5, 0x41800000    # 16.0f

    mul-float/2addr v3, v5

    iget v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v3, v5

    add-float/2addr v3, p2

    iput v3, v2, Lher/mod/HerCatsOverlay$Particle;->y:F

    iget-object v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->rng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    sub-float/2addr v3, v4

    const/high16 v4, 0x42a00000    # 80.0f

    mul-float/2addr v3, v4

    iget v4, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v3, v4

    iput v3, v2, Lher/mod/HerCatsOverlay$Particle;->vx:F

    iget-object v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->rng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const/high16 v4, 0x42960000    # 75.0f

    mul-float/2addr v3, v4

    const/high16 v4, 0x42820000    # 65.0f

    add-float/2addr v3, v4

    neg-float v3, v3

    iget v4, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v3, v4

    iput v3, v2, Lher/mod/HerCatsOverlay$Particle;->vy:F

    iget-object v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->rng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f400000    # 0.75f

    add-float/2addr v3, v4

    iput v3, v2, Lher/mod/HerCatsOverlay$Particle;->max:F

    iput v3, v2, Lher/mod/HerCatsOverlay$Particle;->life:F

    iget-object v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->rng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    mul-float/2addr v3, v4

    const/high16 v4, 0x40e00000    # 7.0f

    add-float/2addr v3, v4

    iget v4, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v3, v4

    iput v3, v2, Lher/mod/HerCatsOverlay$Particle;->size:F

    iput-boolean p4, v2, Lher/mod/HerCatsOverlay$Particle;->heart:Z

    iget-boolean v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->hasPawPerk:Z

    if-eqz v3, :cond_0

    rem-int/lit8 v3, v1, 0x2

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    goto :goto_1

    :cond_0
    move v4, v0

    :goto_1
    iput-boolean v4, v2, Lher/mod/HerCatsOverlay$Particle;->paw:Z

    iget-boolean v3, v2, Lher/mod/HerCatsOverlay$Particle;->paw:Z

    if-eqz v3, :cond_1

    const/16 v3, -0x2ab1

    goto :goto_2

    :cond_1
    iget-object v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->rng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextBoolean()Z

    move-result v3

    if-eqz v3, :cond_2

    const v3, -0x855e

    goto :goto_2

    :cond_2
    const/16 v3, -0x4b38

    :goto_2
    iput v3, v2, Lher/mod/HerCatsOverlay$Particle;->color:I

    iget-object v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->parts:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 40

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lher/mod/HerCatsOverlay$CatStageView;->getWidth()I

    move-result v9

    invoke-virtual {v0}, Lher/mod/HerCatsOverlay$CatStageView;->getHeight()I

    move-result v7

    if-lez v9, :cond_1e

    if-lez v7, :cond_1e

    invoke-virtual {v0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lher/mod/HerCatsOverlay;->isEnabled(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_f

    :cond_0
    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-direct {v0, v9, v7}, Lher/mod/HerCatsOverlay$CatStageView;->setupCats(II)V

    :cond_1
    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->sprite:Landroid/graphics/Bitmap;

    if-nez v2, :cond_2

    return-void

    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->lastMs:J

    const-wide/16 v10, 0x0

    cmp-long v4, v4, v10

    const v10, 0x3d4ccccd    # 0.05f

    if-nez v4, :cond_3

    const v4, 0x3c83126f    # 0.016f

    goto :goto_0

    :cond_3
    iget-wide v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->lastMs:J

    sub-long v4, v2, v4

    long-to-float v4, v4

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    const v5, 0x3a83126f    # 0.001f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v10, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    :goto_0
    move v11, v4

    iput-wide v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->lastMs:J

    iget-boolean v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->running:Z

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-eqz v2, :cond_4

    invoke-virtual {v0}, Lher/mod/HerCatsOverlay$CatStageView;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_4

    move v14, v13

    goto :goto_1

    :cond_4
    move v14, v12

    :goto_1
    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->fishes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v13

    move v8, v2

    :goto_2
    const v15, 0x3e99999a    # 0.3f

    const/high16 v16, -0x40800000    # -1.0f

    const v17, 0x3e4ccccd    # 0.2f

    const/high16 v2, 0x3f800000    # 1.0f

    if-ltz v8, :cond_8

    iget-object v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->fishes:Ljava/util/List;

    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lher/mod/HerCatsOverlay$FishTreat;

    if-eqz v14, :cond_5

    iget v4, v3, Lher/mod/HerCatsOverlay$FishTreat;->vy:F

    const v5, 0x44228000    # 650.0f

    iget v6, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v6, v5

    mul-float/2addr v6, v11

    add-float/2addr v4, v6

    iput v4, v3, Lher/mod/HerCatsOverlay$FishTreat;->vy:F

    iget v4, v3, Lher/mod/HerCatsOverlay$FishTreat;->y:F

    iget v5, v3, Lher/mod/HerCatsOverlay$FishTreat;->vy:F

    mul-float/2addr v5, v11

    add-float/2addr v4, v5

    iput v4, v3, Lher/mod/HerCatsOverlay$FishTreat;->y:F

    iget v4, v3, Lher/mod/HerCatsOverlay$FishTreat;->rot:F

    const/high16 v5, 0x43700000    # 240.0f

    mul-float/2addr v5, v11

    add-float/2addr v4, v5

    iput v4, v3, Lher/mod/HerCatsOverlay$FishTreat;->rot:F

    :cond_5
    iget-object v4, v3, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    if-eqz v4, :cond_6

    iget v4, v3, Lher/mod/HerCatsOverlay$FishTreat;->y:F

    iget-object v5, v3, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    iget v5, v5, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget-object v6, v3, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    iget v6, v6, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v6, v6, v17

    sub-float/2addr v5, v6

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_6

    iget-object v4, v3, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    const v5, 0x40266666    # 2.6f

    iput v5, v4, Lher/mod/HerCatsOverlay$CatEntity;->full:F

    iget-object v4, v3, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    iput v2, v4, Lher/mod/HerCatsOverlay$CatEntity;->blush:F

    iget-object v2, v3, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    const v4, 0x3f9eb852    # 1.24f

    iput v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->sx:F

    iget-object v2, v3, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    const v4, 0x3f8f5c29    # 1.12f

    iput v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->sy:F

    iget-object v2, v3, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    iget v2, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget-object v4, v3, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    iget v4, v4, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget-object v3, v3, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    iget v3, v3, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float/2addr v3, v15

    sub-float/2addr v4, v3

    const/4 v3, 0x6

    invoke-direct {v0, v2, v4, v3, v13}, Lher/mod/HerCatsOverlay$CatStageView;->spawnBurst(FFIZ)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->fishes:Ljava/util/List;

    invoke-interface {v2, v8}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_3

    :cond_6
    iget v2, v3, Lher/mod/HerCatsOverlay$FishTreat;->y:F

    int-to-float v4, v7

    const/high16 v5, 0x42200000    # 40.0f

    add-float/2addr v4, v5

    cmpl-float v2, v2, v4

    if-lez v2, :cond_7

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->fishes:Ljava/util/List;

    invoke-interface {v2, v8}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_3

    :cond_7
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    iget v2, v3, Lher/mod/HerCatsOverlay$FishTreat;->x:F

    iget v4, v3, Lher/mod/HerCatsOverlay$FishTreat;->y:F

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Canvas;->translate(FF)V

    iget v2, v3, Lher/mod/HerCatsOverlay$FishTreat;->rot:F

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->rotate(F)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->pPaint:Landroid/graphics/Paint;

    const v3, -0x852810

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, -0x3ec00000    # -12.0f

    iget v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v2, v3

    const/high16 v3, -0x3f400000    # -6.0f

    iget v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v3, v4

    const/high16 v4, 0x41400000    # 12.0f

    iget v5, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v4, v5

    iget v5, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    const/high16 v15, 0x40c00000    # 6.0f

    mul-float/2addr v5, v15

    iget-object v6, v0, Lher/mod/HerCatsOverlay$CatStageView;->pPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    iget v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v2, v15

    iget v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float v3, v3, v16

    const v4, 0x3fe66666    # 1.8f

    iget v5, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v5, v4

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    :goto_3
    add-int/lit8 v8, v8, -0x1

    goto/16 :goto_2

    :cond_8
    int-to-float v7, v7

    const/high16 v3, 0x42c40000    # 98.0f

    iget v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v4, v3

    sub-float v18, v7, v4

    iget-object v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_4
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const v5, 0x3f4ccccd    # 0.8f

    const/high16 v20, 0x436b0000    # 235.0f

    const v21, 0x3ecccccd    # 0.4f

    const/high16 v22, 0x3f000000    # 0.5f

    const/high16 v23, 0x3f400000    # 0.75f

    const/4 v4, 0x0

    if-eqz v3, :cond_18

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lher/mod/HerCatsOverlay$CatEntity;

    if-eqz v14, :cond_12

    const v24, 0x3f333333    # 0.7f

    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->phase:F

    const/high16 v25, 0x40900000    # 4.5f

    mul-float v25, v25, v11

    add-float v6, v6, v25

    iput v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->phase:F

    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->blush:F

    mul-float v24, v24, v11

    sub-float v6, v6, v24

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->blush:F

    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->sayLeft:F

    sub-float/2addr v6, v11

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->sayLeft:F

    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->full:F

    sub-float/2addr v6, v11

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->full:F

    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->full:F

    cmpl-float v6, v6, v4

    if-lez v6, :cond_9

    const v6, 0x3f933333    # 1.15f

    goto :goto_5

    :cond_9
    move v6, v2

    :goto_5
    const v25, 0x3ea3d70a    # 0.32f

    iget v8, v3, Lher/mod/HerCatsOverlay$CatEntity;->sx:F

    move/from16 v26, v10

    iget v10, v3, Lher/mod/HerCatsOverlay$CatEntity;->sx:F

    sub-float v10, v6, v10

    const/high16 v24, 0x41000000    # 8.0f

    move/from16 v27, v15

    mul-float v15, v11, v24

    invoke-static {v2, v15}, Ljava/lang/Math;->min(FF)F

    move-result v24

    mul-float v10, v10, v24

    add-float/2addr v8, v10

    iput v8, v3, Lher/mod/HerCatsOverlay$CatEntity;->sx:F

    iget v8, v3, Lher/mod/HerCatsOverlay$CatEntity;->sy:F

    iget v10, v3, Lher/mod/HerCatsOverlay$CatEntity;->sy:F

    sub-float/2addr v6, v10

    invoke-static {v2, v15}, Ljava/lang/Math;->min(FF)F

    move-result v10

    mul-float/2addr v6, v10

    add-float/2addr v8, v6

    iput v8, v3, Lher/mod/HerCatsOverlay$CatEntity;->sy:F

    iget-boolean v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->flying:Z

    const v8, 0x3eb33333    # 0.35f

    if-eqz v6, :cond_f

    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->vy:F

    const v10, 0x449c4000    # 1250.0f

    iget v15, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v15, v10

    mul-float/2addr v15, v11

    add-float/2addr v6, v15

    iput v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->vy:F

    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v10, v3, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    mul-float/2addr v10, v11

    add-float/2addr v6, v10

    iput v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget v10, v3, Lher/mod/HerCatsOverlay$CatEntity;->vy:F

    mul-float/2addr v10, v11

    add-float/2addr v6, v10

    iput v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->angle:F

    iget v10, v3, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    const v15, 0x3da3d70a    # 0.08f

    mul-float/2addr v10, v15

    mul-float/2addr v10, v11

    add-float/2addr v6, v10

    iput v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->angle:F

    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v10, v3, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v10, v10, v21

    cmpg-float v6, v6, v10

    const v10, 0x3f19999a    # 0.6f

    if-gez v6, :cond_a

    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v6, v6, v21

    iput v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    mul-float/2addr v6, v10

    iput v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    :cond_a
    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    int-to-float v15, v9

    move/from16 v28, v2

    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v2, v2, v21

    sub-float v2, v15, v2

    cmpl-float v2, v6, v2

    if-lez v2, :cond_b

    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v2, v2, v21

    sub-float/2addr v15, v2

    iput v15, v3, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    neg-float v2, v2

    mul-float/2addr v2, v10

    iput v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    :cond_b
    iget v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-nez v2, :cond_c

    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v6, 0x3f666666    # 0.9f

    mul-float/2addr v2, v6

    sub-float v2, v7, v2

    goto :goto_6

    :cond_c
    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float/2addr v2, v8

    sub-float v2, v18, v2

    :goto_6
    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    cmpl-float v6, v6, v2

    if-ltz v6, :cond_e

    iput v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->vy:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v6, 0x433e0000    # 190.0f

    iget v8, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v8, v6

    cmpl-float v2, v2, v8

    if-lez v2, :cond_d

    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->vy:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    neg-float v2, v2

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v4

    iput v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->vy:F

    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    mul-float v2, v2, v23

    iput v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    const v2, 0x3f9c28f6    # 1.22f

    iput v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->sx:F

    iput v5, v3, Lher/mod/HerCatsOverlay$CatEntity;->sy:F

    goto :goto_7

    :cond_d
    iput-boolean v12, v3, Lher/mod/HerCatsOverlay$CatEntity;->flying:Z

    iput v4, v3, Lher/mod/HerCatsOverlay$CatEntity;->vy:F

    iput v4, v3, Lher/mod/HerCatsOverlay$CatEntity;->angle:F

    iget v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-ne v2, v13, :cond_e

    const/high16 v2, 0x42500000    # 52.0f

    iget v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v4, v2

    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->dir:I

    int-to-float v2, v2

    mul-float/2addr v4, v2

    iput v4, v3, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    :cond_e
    :goto_7
    goto/16 :goto_8

    :cond_f
    move/from16 v28, v2

    iget-boolean v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->held:Z

    if-nez v2, :cond_11

    iget v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-ne v2, v13, :cond_11

    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v4, v3, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    mul-float/2addr v4, v11

    add-float/2addr v2, v4

    iput v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float/2addr v2, v8

    sub-float v2, v18, v2

    iget v4, v3, Lher/mod/HerCatsOverlay$CatEntity;->phase:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    mul-float/2addr v4, v5

    iget v5, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v4, v5

    sub-float/2addr v2, v4

    iput v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    int-to-float v4, v9

    iget v5, v3, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v6, 0x3f0ccccd    # 0.55f

    mul-float/2addr v5, v6

    sub-float/2addr v4, v5

    cmpl-float v2, v2, v4

    if-lez v2, :cond_10

    const/4 v2, -0x1

    iput v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->dir:I

    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    neg-float v2, v2

    iput v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    goto :goto_8

    :cond_10
    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v4, v3, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float/2addr v4, v6

    cmpg-float v2, v2, v4

    if-gez v2, :cond_13

    iput v13, v3, Lher/mod/HerCatsOverlay$CatEntity;->dir:I

    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iput v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    goto :goto_8

    :cond_11
    iget-boolean v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->held:Z

    if-nez v2, :cond_13

    iget v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-nez v2, :cond_13

    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->angle:F

    const v4, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v4

    iput v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->angle:F

    goto :goto_8

    :cond_12
    move/from16 v28, v2

    move/from16 v26, v10

    move/from16 v27, v15

    const v25, 0x3ea3d70a    # 0.32f

    :cond_13
    :goto_8
    iget v2, v3, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    iget v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->aspect:F

    mul-float v8, v2, v4

    iget-boolean v4, v3, Lher/mod/HerCatsOverlay$CatEntity;->held:Z

    if-nez v4, :cond_14

    iget-boolean v4, v3, Lher/mod/HerCatsOverlay$CatEntity;->flying:Z

    if-nez v4, :cond_14

    iget v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-nez v4, :cond_14

    iget v4, v3, Lher/mod/HerCatsOverlay$CatEntity;->phase:F

    const v5, 0x3f266666    # 0.65f

    mul-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3ccccccd    # 0.025f

    mul-float/2addr v4, v5

    add-float v4, v4, v28

    goto :goto_9

    :cond_14
    move/from16 v4, v28

    :goto_9
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    iget v5, v3, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    iget v5, v3, Lher/mod/HerCatsOverlay$CatEntity;->angle:F

    invoke-virtual {v1, v5}, Landroid/graphics/Canvas;->rotate(F)V

    iget v5, v3, Lher/mod/HerCatsOverlay$CatEntity;->sx:F

    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->dir:I

    if-gez v6, :cond_15

    move/from16 v6, v16

    goto :goto_a

    :cond_15
    move/from16 v6, v28

    :goto_a
    mul-float/2addr v5, v6

    iget v6, v3, Lher/mod/HerCatsOverlay$CatEntity;->sy:F

    mul-float/2addr v6, v4

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->dstRect:Landroid/graphics/RectF;

    neg-float v5, v8

    mul-float v5, v5, v22

    neg-float v6, v2

    mul-float v6, v6, v22

    mul-float v10, v8, v22

    mul-float v15, v2, v22

    invoke-virtual {v4, v5, v6, v10, v15}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->sprite:Landroid/graphics/Bitmap;

    iget-object v5, v0, Lher/mod/HerCatsOverlay$CatStageView;->dstRect:Landroid/graphics/RectF;

    iget-object v6, v0, Lher/mod/HerCatsOverlay$CatStageView;->bmpPaint:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v1, v4, v10, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget v4, v3, Lher/mod/HerCatsOverlay$CatEntity;->blush:F

    cmpl-float v4, v4, v26

    if-lez v4, :cond_16

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->blushPaint:Landroid/graphics/Paint;

    iget v5, v3, Lher/mod/HerCatsOverlay$CatEntity;->blush:F

    const/high16 v6, 0x42e60000    # 115.0f

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    shl-int/lit8 v5, v5, 0x18

    const v6, 0xff6b9a

    or-int/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    const v4, 0x3e0f5c29    # 0.14f

    mul-float/2addr v4, v8

    const v5, 0x3c23d70a    # 0.01f

    mul-float/2addr v5, v2

    mul-float v15, v8, v27

    const v6, 0x3de147ae    # 0.11f

    mul-float/2addr v2, v6

    iget-object v6, v0, Lher/mod/HerCatsOverlay$CatStageView;->blushPaint:Landroid/graphics/Paint;

    move-object v10, v3

    move v3, v5

    move v5, v2

    move v2, v4

    move v4, v15

    move/from16 v15, v28

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    mul-float v2, v8, v25

    const v1, 0x3ee147ae    # 0.44f

    mul-float v4, v8, v1

    iget-object v6, v0, Lher/mod/HerCatsOverlay$CatStageView;->blushPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    goto :goto_b

    :cond_16
    move-object v10, v3

    move/from16 v15, v28

    :goto_b
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    iget v1, v10, Lher/mod/HerCatsOverlay$CatEntity;->sayLeft:F

    const v2, 0x3ca3d70a    # 0.02f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_17

    iget-object v1, v10, Lher/mod/HerCatsOverlay$CatEntity;->say:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_17

    iget v1, v10, Lher/mod/HerCatsOverlay$CatEntity;->sayLeft:F

    const/high16 v2, 0x40200000    # 2.5f

    mul-float/2addr v1, v2

    invoke-static {v15, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->bubblePaint:Landroid/graphics/Paint;

    mul-float v20, v20, v1

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->textPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v1, v0, Lher/mod/HerCatsOverlay$CatStageView;->textPaint:Landroid/graphics/Paint;

    iget-object v2, v10, Lher/mod/HerCatsOverlay$CatEntity;->say:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v2, 0x41900000    # 18.0f

    iget v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v3, v2

    add-float/2addr v1, v3

    const/high16 v2, 0x41b00000    # 22.0f

    iget v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v3, v2

    iget v2, v10, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget v4, v10, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v5, 0x3f28f5c3    # 0.66f

    mul-float/2addr v4, v5

    sub-float v5, v2, v4

    iget v2, v10, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    mul-float v1, v1, v22

    sub-float/2addr v2, v1

    sub-float v3, v5, v3

    iget v4, v10, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    add-float/2addr v4, v1

    iget v1, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    const/high16 v6, 0x41300000    # 11.0f

    mul-float/2addr v1, v6

    iget v8, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v8, v6

    move v6, v7

    move v7, v8

    iget-object v8, v0, Lher/mod/HerCatsOverlay$CatStageView;->bubblePaint:Landroid/graphics/Paint;

    move/from16 v28, v6

    move v6, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    iget-object v2, v10, Lher/mod/HerCatsOverlay$CatEntity;->say:Ljava/lang/String;

    iget v3, v10, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    const/high16 v4, 0x40e00000    # 7.0f

    iget v6, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v6, v4

    sub-float/2addr v5, v6

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_c

    :cond_17
    move-object/from16 v1, p1

    move/from16 v28, v7

    :goto_c
    move v2, v15

    move/from16 v10, v26

    move/from16 v15, v27

    move/from16 v7, v28

    goto/16 :goto_4

    :cond_18
    move v15, v2

    const v24, 0x3f333333    # 0.7f

    const v25, 0x3ea3d70a    # 0.32f

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->parts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v13

    :goto_d
    if-ltz v2, :cond_1c

    iget-object v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->parts:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lher/mod/HerCatsOverlay$Particle;

    if-eqz v14, :cond_1a

    iget v6, v3, Lher/mod/HerCatsOverlay$Particle;->life:F

    sub-float/2addr v6, v11

    iput v6, v3, Lher/mod/HerCatsOverlay$Particle;->life:F

    iget v6, v3, Lher/mod/HerCatsOverlay$Particle;->life:F

    cmpg-float v6, v6, v4

    if-gtz v6, :cond_19

    iget-object v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->parts:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto/16 :goto_e

    :cond_19
    iget v6, v3, Lher/mod/HerCatsOverlay$Particle;->x:F

    iget v7, v3, Lher/mod/HerCatsOverlay$Particle;->vx:F

    mul-float/2addr v7, v11

    add-float/2addr v6, v7

    iput v6, v3, Lher/mod/HerCatsOverlay$Particle;->x:F

    iget v6, v3, Lher/mod/HerCatsOverlay$Particle;->y:F

    iget v7, v3, Lher/mod/HerCatsOverlay$Particle;->vy:F

    mul-float/2addr v7, v11

    add-float/2addr v6, v7

    iput v6, v3, Lher/mod/HerCatsOverlay$Particle;->y:F

    iget v6, v3, Lher/mod/HerCatsOverlay$Particle;->vy:F

    const/high16 v7, 0x42340000    # 45.0f

    iget v8, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v8, v7

    mul-float/2addr v8, v11

    add-float/2addr v6, v8

    iput v6, v3, Lher/mod/HerCatsOverlay$Particle;->vy:F

    :cond_1a
    iget v6, v3, Lher/mod/HerCatsOverlay$Particle;->life:F

    iget v7, v3, Lher/mod/HerCatsOverlay$Particle;->max:F

    div-float/2addr v6, v7

    invoke-static {v15, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iget-object v7, v0, Lher/mod/HerCatsOverlay$CatStageView;->pPaint:Landroid/graphics/Paint;

    mul-float v6, v6, v20

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    shl-int/lit8 v6, v6, 0x18

    iget v8, v3, Lher/mod/HerCatsOverlay$Particle;->color:I

    const v9, 0xffffff

    and-int/2addr v8, v9

    or-int/2addr v6, v8

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-boolean v6, v3, Lher/mod/HerCatsOverlay$Particle;->paw:Z

    if-eqz v6, :cond_1b

    iget v6, v3, Lher/mod/HerCatsOverlay$Particle;->size:F

    const v7, 0x3f051eb8    # 0.52f

    mul-float/2addr v6, v7

    iget v7, v3, Lher/mod/HerCatsOverlay$Particle;->x:F

    iget v8, v3, Lher/mod/HerCatsOverlay$Particle;->y:F

    const v9, 0x3f3851ec    # 0.72f

    mul-float/2addr v9, v6

    iget-object v10, v0, Lher/mod/HerCatsOverlay$CatStageView;->pPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8, v9, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v7, v3, Lher/mod/HerCatsOverlay$Particle;->x:F

    mul-float v8, v6, v23

    sub-float/2addr v7, v8

    iget v9, v3, Lher/mod/HerCatsOverlay$Particle;->y:F

    mul-float v10, v6, v24

    sub-float/2addr v9, v10

    mul-float v12, v6, v25

    iget-object v13, v0, Lher/mod/HerCatsOverlay$CatStageView;->pPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v9, v12, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v7, v3, Lher/mod/HerCatsOverlay$Particle;->x:F

    iget v9, v3, Lher/mod/HerCatsOverlay$Particle;->y:F

    const v13, 0x3f7ae148    # 0.98f

    mul-float/2addr v13, v6

    sub-float/2addr v9, v13

    const v13, 0x3eae147b    # 0.34f

    mul-float/2addr v6, v13

    iget-object v13, v0, Lher/mod/HerCatsOverlay$CatStageView;->pPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v9, v6, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v6, v3, Lher/mod/HerCatsOverlay$Particle;->x:F

    add-float/2addr v6, v8

    iget v3, v3, Lher/mod/HerCatsOverlay$Particle;->y:F

    sub-float/2addr v3, v10

    iget-object v7, v0, Lher/mod/HerCatsOverlay$CatStageView;->pPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v3, v12, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_e

    :cond_1b
    iget v6, v3, Lher/mod/HerCatsOverlay$Particle;->size:F

    mul-float v6, v6, v22

    iget-object v7, v0, Lher/mod/HerCatsOverlay$CatStageView;->heartPath:Landroid/graphics/Path;

    invoke-virtual {v7}, Landroid/graphics/Path;->reset()V

    iget-object v7, v0, Lher/mod/HerCatsOverlay$CatStageView;->heartPath:Landroid/graphics/Path;

    iget v8, v3, Lher/mod/HerCatsOverlay$Particle;->x:F

    iget v9, v3, Lher/mod/HerCatsOverlay$Particle;->y:F

    mul-float v10, v6, v5

    add-float/2addr v9, v10

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v7, v0, Lher/mod/HerCatsOverlay$CatStageView;->heartPath:Landroid/graphics/Path;

    iget v8, v3, Lher/mod/HerCatsOverlay$Particle;->x:F

    const v9, 0x3fb33333    # 1.4f

    mul-float/2addr v9, v6

    sub-float v27, v8, v9

    iget v8, v3, Lher/mod/HerCatsOverlay$Particle;->y:F

    mul-float v12, v6, v17

    sub-float v28, v8, v12

    iget v8, v3, Lher/mod/HerCatsOverlay$Particle;->x:F

    sub-float v29, v8, v10

    iget v8, v3, Lher/mod/HerCatsOverlay$Particle;->y:F

    const v13, 0x3fa66666    # 1.3f

    mul-float/2addr v13, v6

    sub-float v30, v8, v13

    iget v8, v3, Lher/mod/HerCatsOverlay$Particle;->x:F

    iget v4, v3, Lher/mod/HerCatsOverlay$Particle;->y:F

    mul-float v6, v6, v21

    sub-float v32, v4, v6

    move-object/from16 v26, v7

    move/from16 v31, v8

    invoke-virtual/range {v26 .. v32}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->heartPath:Landroid/graphics/Path;

    iget v6, v3, Lher/mod/HerCatsOverlay$Particle;->x:F

    add-float v34, v6, v10

    iget v6, v3, Lher/mod/HerCatsOverlay$Particle;->y:F

    sub-float v35, v6, v13

    iget v6, v3, Lher/mod/HerCatsOverlay$Particle;->x:F

    add-float v36, v6, v9

    iget v6, v3, Lher/mod/HerCatsOverlay$Particle;->y:F

    sub-float v37, v6, v12

    iget v6, v3, Lher/mod/HerCatsOverlay$Particle;->x:F

    iget v3, v3, Lher/mod/HerCatsOverlay$Particle;->y:F

    add-float v39, v3, v10

    move-object/from16 v33, v4

    move/from16 v38, v6

    invoke-virtual/range {v33 .. v39}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->heartPath:Landroid/graphics/Path;

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->pPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :goto_e
    add-int/lit8 v2, v2, -0x1

    const/4 v4, 0x0

    goto/16 :goto_d

    :cond_1c
    if-eqz v14, :cond_1d

    invoke-virtual {v0}, Lher/mod/HerCatsOverlay$CatStageView;->postInvalidateOnAnimation()V

    :cond_1d
    return-void

    :cond_1e
    :goto_f
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    if-lez p1, :cond_0

    if-lez p2, :cond_0

    iget-object p3, p0, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-direct {p0, p1, p2}, Lher/mod/HerCatsOverlay$CatStageView;->setupCats(II)V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    const v5, 0x3da3d70a    # 0.08f

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-nez v0, :cond_2

    invoke-direct {p0, v2, p1}, Lher/mod/HerCatsOverlay$CatStageView;->hitTest(FF)Lher/mod/HerCatsOverlay$CatEntity;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    iput-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    iput-boolean v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->dragging:Z

    iput v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastX:F

    iput v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->downX:F

    iput p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastY:F

    iput p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->downY:F

    iput-wide v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastMoveAt:J

    iput-wide v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->downAt:J

    iput v6, p0, Lher/mod/HerCatsOverlay$CatStageView;->velY:F

    iput v6, p0, Lher/mod/HerCatsOverlay$CatStageView;->velX:F

    iput v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->nextHeart:F

    return v7

    :cond_2
    iget-object v8, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    if-nez v8, :cond_3

    return v1

    :cond_3
    const/4 v8, 0x2

    const/high16 v9, 0x3f000000    # 0.5f

    if-ne v0, v8, :cond_5

    iget v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->downX:F

    sub-float v0, v2, v0

    iget v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->downY:F

    sub-float v5, p1, v5

    iget-wide v10, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastMoveAt:J

    sub-long v10, v3, v10

    long-to-float v8, v10

    const/high16 v10, 0x447a0000    # 1000.0f

    div-float/2addr v8, v10

    const v10, 0x3c03126f    # 0.008f

    invoke-static {v10, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iget v10, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastX:F

    sub-float v10, v2, v10

    div-float/2addr v10, v8

    iput v10, p0, Lher/mod/HerCatsOverlay$CatStageView;->velX:F

    iget v10, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastY:F

    sub-float v10, p1, v10

    div-float/2addr v10, v8

    iput v10, p0, Lher/mod/HerCatsOverlay$CatStageView;->velY:F

    iput v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastX:F

    iput p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastY:F

    iput-wide v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastMoveAt:J

    float-to-double v3, v0

    float-to-double v10, v5

    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    const/high16 v0, 0x41200000    # 10.0f

    iget v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v5, v0

    float-to-double v10, v5

    cmpl-double v0, v3, v10

    if-lez v0, :cond_4

    iput-boolean v7, p0, Lher/mod/HerCatsOverlay$CatStageView;->dragging:Z

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    iput-boolean v7, v0, Lher/mod/HerCatsOverlay$CatEntity;->held:Z

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    iput-boolean v1, v0, Lher/mod/HerCatsOverlay$CatEntity;->flying:Z

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    iget-object v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    iget v1, v1, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v1, v3

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    iget v5, v5, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float/2addr v5, v3

    sub-float/2addr v4, v5

    invoke-static {v2, v1, v4}, Lher/mod/HerCatsOverlay;->-$$Nest$smclampF(FFF)F

    move-result v1

    iput v1, v0, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    iget-object v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    iget v1, v1, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v2

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    iget v3, v3, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float/2addr v3, v9

    sub-float/2addr v2, v3

    invoke-static {p1, v1, v2}, Lher/mod/HerCatsOverlay;->-$$Nest$smclampF(FFF)F

    move-result p1

    iput p1, v0, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget-object p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    const v0, 0x3f75c28f    # 0.96f

    iput v0, p1, Lher/mod/HerCatsOverlay$CatEntity;->sx:F

    iget-object p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    const v0, 0x3f87ae14    # 1.06f

    iput v0, p1, Lher/mod/HerCatsOverlay$CatEntity;->sy:F

    iget p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->nextHeart:F

    sub-float/2addr p1, v8

    iput p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->nextHeart:F

    iget p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->nextHeart:F

    cmpg-float p1, p1, v6

    if-gtz p1, :cond_4

    iget-object p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    iget p1, p1, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    iget v0, v0, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget-object v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    iget v1, v1, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v2, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    invoke-direct {p0, p1, v0, v7, v7}, Lher/mod/HerCatsOverlay$CatStageView;->spawnBurst(FFIZ)V

    const p1, 0x3e6147ae    # 0.22f

    iput p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->nextHeart:F

    :cond_4
    return v7

    :cond_5
    const/4 p1, 0x3

    if-eq v0, v7, :cond_7

    if-ne v0, p1, :cond_6

    goto :goto_0

    :cond_6
    return v1

    :cond_7
    :goto_0
    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    const/4 v2, 0x0

    iput-object v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    iget-boolean v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->dragging:Z

    if-eqz v2, :cond_a

    iput-boolean v1, v0, Lher/mod/HerCatsOverlay$CatEntity;->held:Z

    iget v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->velX:F

    float-to-double v2, v2

    iget v4, p0, Lher/mod/HerCatsOverlay$CatStageView;->velY:F

    float-to-double v8, v4

    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    double-to-float v2, v2

    iget v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-nez v3, :cond_8

    const/high16 v3, 0x43be0000    # 380.0f

    iget v4, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v4, v3

    cmpg-float v3, v2, v4

    if-gez v3, :cond_8

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, v0, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getWidth()I

    move-result v4

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    const v4, 0x3f6b851f    # 0.92f

    invoke-static {v3, v5, v4}, Lher/mod/HerCatsOverlay;->-$$Nest$smclampF(FFF)F

    move-result v3

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const-string v5, "her_cat_pos_x_frac"

    invoke-static {v2, v5, v3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, v0, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getHeight()I

    move-result v5

    invoke-static {v7, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v3, v5

    const v5, 0x3df5c28f    # 0.12f

    const v6, 0x3f666666    # 0.9f

    invoke-static {v3, v5, v6}, Lher/mod/HerCatsOverlay;->-$$Nest$smclampF(FFF)F

    move-result v3

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const-string v4, "her_cat_pos_y_frac"

    invoke-static {v2, v4, v3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    goto :goto_1

    :cond_8
    const/high16 v3, 0x43820000    # 260.0f

    iget v4, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v4, v3

    cmpl-float v2, v2, v4

    if-lez v2, :cond_9

    iput-boolean v7, v0, Lher/mod/HerCatsOverlay$CatEntity;->flying:Z

    iget v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->velX:F

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v3

    const/high16 v4, -0x3b9f0000    # -900.0f

    iget v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v5, v4

    const/high16 v4, 0x44610000    # 900.0f

    iget v6, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v6, v4

    invoke-static {v2, v5, v6}, Lher/mod/HerCatsOverlay;->-$$Nest$smclampF(FFF)F

    move-result v2

    iput v2, v0, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    iget v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->velY:F

    mul-float/2addr v2, v3

    const/high16 v3, -0x3b860000    # -1000.0f

    iget v4, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v4, v3

    const/high16 v3, 0x44160000    # 600.0f

    iget v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v5, v3

    invoke-static {v2, v4, v5}, Lher/mod/HerCatsOverlay;->-$$Nest$smclampF(FFF)F

    move-result v2

    iput v2, v0, Lher/mod/HerCatsOverlay$CatEntity;->vy:F

    :cond_9
    :goto_1
    const v2, 0x3f59999a    # 0.85f

    iput v2, v0, Lher/mod/HerCatsOverlay$CatEntity;->blush:F

    iget v2, v0, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v3, v0, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget v0, v0, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v4

    sub-float/2addr v3, v0

    invoke-direct {p0, v2, v3, p1, v7}, Lher/mod/HerCatsOverlay$CatStageView;->spawnBurst(FFIZ)V

    goto/16 :goto_3

    :cond_a
    iget-wide v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastTapAt:J

    sub-long v5, v3, v5

    const-wide/16 v10, 0x136

    cmp-long p1, v5, v10

    if-gez p1, :cond_b

    new-instance p1, Lher/mod/HerCatsOverlay$FishTreat;

    invoke-direct {p1}, Lher/mod/HerCatsOverlay$FishTreat;-><init>()V

    iget v2, v0, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget-object v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->rng:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    sub-float/2addr v5, v9

    const/high16 v6, 0x42200000    # 40.0f

    mul-float/2addr v5, v6

    iget v8, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v5, v8

    add-float/2addr v2, v5

    iput v2, p1, Lher/mod/HerCatsOverlay$FishTreat;->x:F

    iget v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v2, v6

    iget v5, v0, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    const/high16 v6, 0x43340000    # 180.0f

    iget v8, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v8, v6

    sub-float/2addr v5, v8

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, p1, Lher/mod/HerCatsOverlay$FishTreat;->y:F

    const/high16 v2, 0x430c0000    # 140.0f

    iget v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v5, v2

    iput v5, p1, Lher/mod/HerCatsOverlay$FishTreat;->vy:F

    iput-object v0, p1, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    iget-object v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->fishes:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p1, "\u0440\u044b\u0431\u043a\u0430!"

    iput-object p1, v0, Lher/mod/HerCatsOverlay$CatEntity;->say:Ljava/lang/String;

    const p1, 0x3fa66666    # 1.3f

    iput p1, v0, Lher/mod/HerCatsOverlay$CatEntity;->sayLeft:F

    goto :goto_2

    :cond_b
    invoke-static {p0}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, v0, Lher/mod/HerCatsOverlay$CatEntity;->blush:F

    const p1, 0x3f970a3d    # 1.18f

    iput p1, v0, Lher/mod/HerCatsOverlay$CatEntity;->sx:F

    const p1, 0x3f570a3d    # 0.84f

    iput p1, v0, Lher/mod/HerCatsOverlay$CatEntity;->sy:F

    sget-object p1, Lher/mod/HerCatsOverlay$CatStageView;->PHRASES:[Ljava/lang/String;

    iget-object v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->rng:Ljava/util/Random;

    sget-object v5, Lher/mod/HerCatsOverlay$CatStageView;->PHRASES:[Ljava/lang/String;

    array-length v5, v5

    invoke-virtual {v2, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    aget-object p1, p1, v2

    iput-object p1, v0, Lher/mod/HerCatsOverlay$CatEntity;->say:Ljava/lang/String;

    const p1, 0x3f8ccccd    # 1.1f

    iput p1, v0, Lher/mod/HerCatsOverlay$CatEntity;->sayLeft:F

    iget p1, v0, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v2, v0, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget v0, v0, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v5, 0x3ec28f5c    # 0.38f

    mul-float/2addr v0, v5

    sub-float/2addr v2, v0

    const/4 v0, 0x4

    invoke-direct {p0, p1, v2, v0, v7}, Lher/mod/HerCatsOverlay$CatStageView;->spawnBurst(FFIZ)V

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lher/mod/HerCatsOverlay;->playMeow(Landroid/content/Context;)V

    :goto_2
    iput-wide v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastTapAt:J

    :goto_3
    iput-boolean v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->dragging:Z

    return v7

    :cond_c
    :goto_4
    return v1
.end method

.method reloadConfig()V
    .locals 3

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->isEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lher/mod/HerCatsOverlay$CatStageView;->setVisibility(I)V

    return-void

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lher/mod/HerCatsOverlay$CatStageView;->setVisibility(I)V

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->loadSprite(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->sprite:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->sprite:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->sprite:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->sprite:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->sprite:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    const v2, 0x3ff33333    # 1.9f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3f19999a    # 0.6f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->aspect:F

    :cond_1
    invoke-static {v0}, Lher/mod/HerCatsOverlay;->getSize(Landroid/content/Context;)I

    move-result v1

    if-nez v1, :cond_2

    const/high16 v1, 0x42600000    # 56.0f

    goto :goto_0

    :cond_2
    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    const/high16 v1, 0x42c00000    # 96.0f

    goto :goto_0

    :cond_3
    const/high16 v1, 0x42940000    # 74.0f

    :goto_0
    iget v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v1, v2

    iput v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->catSizePx:F

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->getMode(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    invoke-static {v0}, Lher/mod/HerBadgePerks;->hasKittyPerk(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->hasPawPerk:Z

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getWidth()I

    move-result v0

    if-lez v0, :cond_4

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getHeight()I

    move-result v0

    if-lez v0, :cond_4

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lher/mod/HerCatsOverlay$CatStageView;->setupCats(II)V

    :cond_4
    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->invalidate()V

    return-void
.end method

.method setRunning(Z)V
    .locals 2

    iput-boolean p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->running:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastMs:J

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->postInvalidateOnAnimation()V

    :cond_0
    return-void
.end method
