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
.field private acc:I

.field private final accPaint:Landroid/graphics/Paint;

.field private final accPath:Landroid/graphics/Path;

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

.field private locked:Z

.field private longPressFired:Z

.field private final longPressTask:Ljava/lang/Runnable;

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

.field private roamOn:Z

.field private running:Z

.field private sprite:Landroid/graphics/Bitmap;

.field private final textPaint:Landroid/graphics/Paint;

.field private velX:F

.field private velY:F

.field private final zPaint:Landroid/graphics/Paint;


# direct methods
.method static bridge synthetic -$$Nest$fgetdragging(Lher/mod/HerCatsOverlay$CatStageView;)Z
    .locals 0

    iget-boolean p0, p0, Lher/mod/HerCatsOverlay$CatStageView;->dragging:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetgrabbed(Lher/mod/HerCatsOverlay$CatStageView;)Lher/mod/HerCatsOverlay$CatEntity;
    .locals 0

    iget-object p0, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputgrabbed(Lher/mod/HerCatsOverlay$CatStageView;Lher/mod/HerCatsOverlay$CatEntity;)V
    .locals 0

    iput-object p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlongPressFired(Lher/mod/HerCatsOverlay$CatStageView;Z)V
    .locals 0

    iput-boolean p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->longPressFired:Z

    return-void
.end method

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

    iput v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->acc:I

    iput-boolean v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->roamOn:Z

    iput-boolean v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->locked:Z

    const/high16 v2, 0x42980000    # 76.0f

    iput v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->catSizePx:F

    iput-boolean v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->running:Z

    iput-boolean v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->hasPawPerk:Z

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastMs:J

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->zPaint:Landroid/graphics/Paint;

    iput-boolean v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->longPressFired:Z

    new-instance v0, Lher/mod/HerCatsOverlay$CatStageView$1;

    invoke-direct {v0, p0}, Lher/mod/HerCatsOverlay$CatStageView$1;-><init>(Lher/mod/HerCatsOverlay$CatStageView;)V

    iput-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->longPressTask:Ljava/lang/Runnable;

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

.method private drawAccessory(Landroid/graphics/Canvas;FFIZF)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v10, p2

    move/from16 v11, p3

    move/from16 v2, p4

    if-gtz v2, :cond_0

    return-void

    :cond_0
    iget-object v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v3, 0x1

    const v9, 0x3d75c28f    # 0.06f

    const v4, 0x3e99999a    # 0.3f

    const v5, 0x3e9eb852    # 0.31f

    const v12, 0x3d23d70a    # 0.04f

    if-ne v2, v3, :cond_1

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    neg-float v3, v10

    const v6, 0x3e8f5c29    # 0.28f

    mul-float v7, v3, v6

    neg-float v13, v11

    mul-float/2addr v4, v13

    invoke-virtual {v2, v7, v4}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    const v7, 0x3ca3d70a    # 0.02f

    mul-float/2addr v7, v10

    const v8, 0x3f23d70a    # 0.64f

    mul-float/2addr v8, v13

    invoke-virtual {v2, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    mul-float/2addr v6, v10

    invoke-virtual {v2, v6, v4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    const v4, -0x29c4b3

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    const v4, -0x50504

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v2, v3, v5

    const v3, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v3, v13

    mul-float v4, v10, v5

    const v5, 0x3e6b851f    # 0.23f

    mul-float/2addr v5, v13

    mul-float v6, v11, v9

    iget-object v8, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    move v7, v6

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    mul-float v2, v10, v12

    const v3, 0x3f266666    # 0.65f

    mul-float/2addr v13, v3

    const v3, 0x3d99999a    # 0.075f

    mul-float/2addr v3, v11

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v13, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_1

    :cond_1
    const/4 v3, 0x2

    const v13, 0x3dcccccd    # 0.1f

    const v14, 0x3d4ccccd    # 0.05f

    const v15, 0x3e75c28f    # 0.24f

    if-ne v2, v3, :cond_2

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    const v3, -0x63b298

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    neg-float v2, v10

    move v5, v2

    mul-float v2, v5, v4

    const v6, 0x3d8f5c29    # 0.07f

    mul-float/2addr v6, v11

    mul-float/2addr v4, v10

    const v7, 0x3e2e147b    # 0.17f

    mul-float/2addr v7, v11

    move v8, v3

    move v3, v6

    mul-float v6, v11, v14

    move v14, v8

    iget-object v8, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    move/from16 v16, v5

    move v5, v7

    move v7, v6

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    const v2, -0x2f4301

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3e0f5c29    # 0.14f

    mul-float v2, v16, v1

    mul-float v4, v16, v9

    iget-object v6, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    mul-float v2, v10, v13

    const v1, 0x3e3851ec    # 0.18f

    mul-float v4, v10, v1

    iget-object v6, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3df5c28f    # 0.12f

    mul-float v2, v10, v1

    mul-float v3, v11, v1

    mul-float v4, v10, v15

    const v1, 0x3eae147b    # 0.34f

    mul-float v5, v11, v1

    mul-float v6, v11, v12

    iget-object v8, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    move v7, v6

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto/16 :goto_1

    :cond_2
    const/4 v1, 0x3

    if-ne v2, v1, :cond_4

    iget-object v1, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    const v2, 0x3d6147ae    # 0.055f

    mul-float/2addr v2, v11

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    if-eqz p5, :cond_3

    const v2, -0x324a01

    goto :goto_0

    :cond_3
    const v2, -0xd7dcca

    :goto_0
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    neg-float v13, v10

    mul-float v2, v13, v5

    neg-float v1, v11

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v3, v1

    mul-float v4, v10, v5

    mul-float v5, v11, v9

    const/4 v8, 0x0

    iget-object v9, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    const/high16 v6, 0x43430000    # 195.0f

    const/high16 v7, 0x43160000    # 150.0f

    move/from16 v16, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v9}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    const v2, -0xdce1d0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v9, 0x3ebd70a4    # 0.37f

    mul-float v2, v13, v9

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float v3, v16, v1

    mul-float v4, v13, v15

    mul-float v5, v16, v12

    mul-float v6, v11, v14

    iget-object v8, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    move v7, v6

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    mul-float v2, v10, v15

    mul-float v4, v10, v9

    iget-object v8, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    if-eqz p5, :cond_6

    const v2, 0x3fb33333    # 1.4f

    mul-float v2, v2, p6

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x42b40000    # 90.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/lit16 v2, v2, 0x96

    iget-object v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    shl-int/lit8 v2, v2, 0x18

    const v4, 0xcdb5ff

    or-int/2addr v2, v4

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3e9c28f6    # 0.305f

    mul-float/2addr v13, v2

    const v3, 0x3e147ae1    # 0.145f

    mul-float v3, v3, v16

    const v4, 0x3d1374bc    # 0.036f

    mul-float/2addr v4, v11

    iget-object v5, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    mul-float/2addr v2, v10

    iget-object v5, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_1

    :cond_4
    move-object/from16 v1, p1

    const/4 v3, 0x4

    if-ne v2, v3, :cond_5

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    const v3, 0x3d0b4396    # 0.034f

    mul-float/2addr v3, v11

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    const v3, -0xd5dbc8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    neg-float v2, v10

    const v3, 0x3e051eb8    # 0.13f

    mul-float v7, v2, v3

    neg-float v4, v11

    mul-float/2addr v4, v13

    const v5, 0x3dc28f5c    # 0.095f

    mul-float/2addr v5, v11

    iget-object v6, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v4, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    mul-float v8, v10, v3

    iget-object v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v4, v5, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    mul-float/2addr v2, v12

    mul-float v3, v10, v12

    iget-object v6, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    move v5, v4

    move/from16 v17, v4

    move v4, v3

    move/from16 v3, v17

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    const v4, 0x369c84d6

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3db851ec    # 0.09f

    mul-float/2addr v2, v11

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v3, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v3, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_5
    const/4 v3, 0x5

    if-ne v2, v3, :cond_6

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    neg-float v3, v10

    const v4, 0x3e428f5c    # 0.19f

    mul-float v5, v3, v4

    neg-float v6, v11

    const v7, 0x3ea3d70a    # 0.32f

    mul-float/2addr v7, v6

    invoke-virtual {v2, v5, v7}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    const v5, 0x3e6147ae    # 0.22f

    mul-float v8, v3, v5

    const v9, 0x3f051eb8    # 0.52f

    mul-float/2addr v9, v6

    invoke-virtual {v2, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    const v8, 0x3da3d70a    # 0.08f

    mul-float/2addr v3, v8

    const v12, 0x3ed1eb85    # 0.41f

    mul-float/2addr v12, v6

    invoke-virtual {v2, v3, v12}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    const v3, 0x3f147ae1    # 0.58f

    mul-float/2addr v3, v6

    const/4 v13, 0x0

    invoke-virtual {v2, v13, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    mul-float v3, v10, v8

    invoke-virtual {v2, v3, v12}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    mul-float v3, v10, v5

    invoke-virtual {v2, v3, v9}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    mul-float v3, v10, v4

    invoke-virtual {v2, v3, v7}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    const/16 v3, -0x2ab1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPath:Landroid/graphics/Path;

    iget-object v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    const v3, -0xa586

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3ec7ae14    # 0.39f

    mul-float/2addr v6, v2

    const v2, 0x3d0f5c29    # 0.035f

    mul-float/2addr v2, v11

    iget-object v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->accPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v6, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_6
    :goto_1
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
    .locals 44

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lher/mod/HerCatsOverlay$CatStageView;->getWidth()I

    move-result v8

    invoke-virtual {v0}, Lher/mod/HerCatsOverlay$CatStageView;->getHeight()I

    move-result v7

    if-lez v8, :cond_36

    if-lez v7, :cond_36

    invoke-virtual {v0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lher/mod/HerCatsOverlay;->isEnabled(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    move-object v15, v0

    goto/16 :goto_1a

    :cond_0
    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-direct {v0, v8, v7}, Lher/mod/HerCatsOverlay$CatStageView;->setupCats(II)V

    :cond_1
    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->sprite:Landroid/graphics/Bitmap;

    if-nez v2, :cond_2

    return-void

    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->lastMs:J

    const-wide/16 v9, 0x0

    cmp-long v4, v4, v9

    const v9, 0x3d4ccccd    # 0.05f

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

    invoke-static {v9, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    :goto_0
    move v10, v4

    iput-wide v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->lastMs:J

    iget-boolean v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->running:Z

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eqz v2, :cond_4

    invoke-virtual {v0}, Lher/mod/HerCatsOverlay$CatStageView;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_4

    move v13, v12

    goto :goto_1

    :cond_4
    move v13, v11

    :goto_1
    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->fishes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v12

    move v14, v2

    :goto_2
    const v15, 0x3e99999a    # 0.3f

    const v16, 0x3e4ccccd    # 0.2f

    const/high16 v3, 0x3f800000    # 1.0f

    if-ltz v14, :cond_8

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->fishes:Ljava/util/List;

    invoke-interface {v4, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lher/mod/HerCatsOverlay$FishTreat;

    if-eqz v13, :cond_5

    iget v5, v4, Lher/mod/HerCatsOverlay$FishTreat;->vy:F

    const v6, 0x44228000    # 650.0f

    iget v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v2, v6

    mul-float/2addr v2, v10

    add-float/2addr v5, v2

    iput v5, v4, Lher/mod/HerCatsOverlay$FishTreat;->vy:F

    iget v2, v4, Lher/mod/HerCatsOverlay$FishTreat;->y:F

    iget v5, v4, Lher/mod/HerCatsOverlay$FishTreat;->vy:F

    mul-float/2addr v5, v10

    add-float/2addr v2, v5

    iput v2, v4, Lher/mod/HerCatsOverlay$FishTreat;->y:F

    iget v2, v4, Lher/mod/HerCatsOverlay$FishTreat;->rot:F

    const/high16 v5, 0x43700000    # 240.0f

    mul-float/2addr v5, v10

    add-float/2addr v2, v5

    iput v2, v4, Lher/mod/HerCatsOverlay$FishTreat;->rot:F

    :cond_5
    iget-object v2, v4, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    if-eqz v2, :cond_6

    iget v2, v4, Lher/mod/HerCatsOverlay$FishTreat;->y:F

    iget-object v5, v4, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    iget v5, v5, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget-object v6, v4, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    iget v6, v6, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v6, v6, v16

    sub-float/2addr v5, v6

    cmpl-float v2, v2, v5

    if-ltz v2, :cond_6

    iget-object v2, v4, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    const v5, 0x40266666    # 2.6f

    iput v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->full:F

    iget-object v2, v4, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    iput v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->blush:F

    iget-object v2, v4, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    const v3, 0x3f9eb852    # 1.24f

    iput v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->sx:F

    iget-object v2, v4, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    const v3, 0x3f8f5c29    # 1.12f

    iput v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->sy:F

    iget-object v2, v4, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    iget v2, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget-object v3, v4, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    iget v3, v3, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget-object v4, v4, Lher/mod/HerCatsOverlay$FishTreat;->target:Lher/mod/HerCatsOverlay$CatEntity;

    iget v4, v4, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float/2addr v4, v15

    sub-float/2addr v3, v4

    const/4 v4, 0x6

    invoke-direct {v0, v2, v3, v4, v12}, Lher/mod/HerCatsOverlay$CatStageView;->spawnBurst(FFIZ)V

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->fishes:Ljava/util/List;

    invoke-interface {v2, v14}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move/from16 v18, v9

    goto :goto_3

    :cond_6
    iget v2, v4, Lher/mod/HerCatsOverlay$FishTreat;->y:F

    int-to-float v3, v7

    const/high16 v5, 0x42200000    # 40.0f

    add-float/2addr v3, v5

    cmpl-float v2, v2, v3

    if-lez v2, :cond_7

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->fishes:Ljava/util/List;

    invoke-interface {v2, v14}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move/from16 v18, v9

    goto :goto_3

    :cond_7
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    iget v2, v4, Lher/mod/HerCatsOverlay$FishTreat;->x:F

    iget v3, v4, Lher/mod/HerCatsOverlay$FishTreat;->y:F

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    iget v2, v4, Lher/mod/HerCatsOverlay$FishTreat;->rot:F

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

    move/from16 v18, v9

    const/high16 v9, -0x40800000    # -1.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    iget v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v2, v15

    iget v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v3, v9

    const v4, 0x3fe66666    # 1.8f

    iget v5, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v5, v4

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    :goto_3
    add-int/lit8 v14, v14, -0x1

    move/from16 v9, v18

    goto/16 :goto_2

    :cond_8
    move/from16 v18, v9

    const/high16 v9, -0x40800000    # -1.0f

    int-to-float v14, v7

    const/high16 v2, 0x42c40000    # 98.0f

    iget v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v4, v2

    sub-float v17, v14, v4

    iget-object v2, v0, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_4
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const v5, 0x3f4ccccd    # 0.8f

    const/high16 v20, 0x436b0000    # 235.0f

    const v21, 0x3ecccccd    # 0.4f

    const/high16 v22, 0x3f000000    # 0.5f

    const/high16 v23, 0x3f400000    # 0.75f

    const/4 v4, 0x0

    if-eqz v2, :cond_29

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lher/mod/HerCatsOverlay$CatEntity;

    const/high16 v24, 0x41000000    # 8.0f

    const/high16 v25, 0x41900000    # 18.0f

    const v26, 0x3eb33333    # 0.35f

    const v27, 0x3f266666    # 0.65f

    if-eqz v13, :cond_1e

    const v28, 0x3f333333    # 0.7f

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->phase:F

    const/high16 v29, 0x40900000    # 4.5f

    mul-float v29, v29, v10

    add-float v6, v6, v29

    iput v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->phase:F

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->blush:F

    mul-float v28, v28, v10

    sub-float v6, v6, v28

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->blush:F

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->sayLeft:F

    sub-float/2addr v6, v10

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->sayLeft:F

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->full:F

    sub-float/2addr v6, v10

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->full:F

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->full:F

    cmpl-float v6, v6, v4

    if-lez v6, :cond_9

    const v6, 0x3f933333    # 1.15f

    goto :goto_5

    :cond_9
    move v6, v3

    :goto_5
    const v29, 0x3ea3d70a    # 0.32f

    iget v7, v2, Lher/mod/HerCatsOverlay$CatEntity;->sx:F

    move/from16 v30, v15

    iget v15, v2, Lher/mod/HerCatsOverlay$CatEntity;->sx:F

    sub-float v15, v6, v15

    mul-float v9, v10, v24

    invoke-static {v3, v9}, Ljava/lang/Math;->min(FF)F

    move-result v28

    mul-float v15, v15, v28

    add-float/2addr v7, v15

    iput v7, v2, Lher/mod/HerCatsOverlay$CatEntity;->sx:F

    iget v7, v2, Lher/mod/HerCatsOverlay$CatEntity;->sy:F

    iget v15, v2, Lher/mod/HerCatsOverlay$CatEntity;->sy:F

    sub-float/2addr v6, v15

    invoke-static {v3, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    mul-float/2addr v6, v9

    add-float/2addr v7, v6

    iput v7, v2, Lher/mod/HerCatsOverlay$CatEntity;->sy:F

    iget-boolean v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->flying:Z

    if-eqz v6, :cond_f

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->vy:F

    const v7, 0x449c4000    # 1250.0f

    iget v9, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v9, v7

    mul-float/2addr v9, v10

    add-float/2addr v6, v9

    iput v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->vy:F

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v7, v2, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    mul-float/2addr v7, v10

    add-float/2addr v6, v7

    iput v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget v7, v2, Lher/mod/HerCatsOverlay$CatEntity;->vy:F

    mul-float/2addr v7, v10

    add-float/2addr v6, v7

    iput v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->angle:F

    iget v7, v2, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    const v9, 0x3da3d70a    # 0.08f

    mul-float/2addr v7, v9

    mul-float/2addr v7, v10

    add-float/2addr v6, v7

    iput v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->angle:F

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v7, v2, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v7, v7, v21

    cmpg-float v6, v6, v7

    if-gez v6, :cond_a

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v6, v6, v21

    iput v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v7, 0x3f19999a    # 0.6f

    mul-float/2addr v6, v7

    iput v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    :cond_a
    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    int-to-float v7, v8

    iget v9, v2, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v9, v9, v21

    sub-float v9, v7, v9

    cmpl-float v6, v6, v9

    if-lez v6, :cond_b

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v6, v6, v21

    sub-float/2addr v7, v6

    iput v7, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    neg-float v6, v6

    const v7, 0x3f19999a    # 0.6f

    mul-float/2addr v6, v7

    iput v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    :cond_b
    iget v6, v0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-nez v6, :cond_c

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v7, 0x3f666666    # 0.9f

    mul-float/2addr v6, v7

    sub-float v6, v14, v6

    goto :goto_6

    :cond_c
    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v6, v6, v26

    sub-float v6, v17, v6

    :goto_6
    iget v7, v2, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    cmpl-float v7, v7, v6

    if-ltz v7, :cond_e

    iput v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->vy:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const/high16 v7, 0x433e0000    # 190.0f

    iget v9, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v9, v7

    cmpl-float v6, v6, v9

    if-lez v6, :cond_d

    iget v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->vy:F

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    neg-float v4, v4

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v6

    iput v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->vy:F

    iget v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    mul-float v4, v4, v23

    iput v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    const v4, 0x3f9c28f6    # 1.22f

    iput v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->sx:F

    iput v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->sy:F

    goto :goto_7

    :cond_d
    iput-boolean v11, v2, Lher/mod/HerCatsOverlay$CatEntity;->flying:Z

    iput v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->vy:F

    iput v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->angle:F

    iget v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-ne v4, v12, :cond_e

    const/high16 v4, 0x42500000    # 52.0f

    iget v5, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v5, v4

    iget v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->dir:I

    int-to-float v4, v4

    mul-float/2addr v5, v4

    iput v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    :cond_e
    :goto_7
    const/high16 v9, -0x40800000    # -1.0f

    goto/16 :goto_b

    :cond_f
    iget-boolean v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->held:Z

    const/4 v6, -0x1

    if-nez v5, :cond_12

    iget v5, v0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-ne v5, v12, :cond_12

    iget v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    mul-float/2addr v5, v10

    add-float/2addr v4, v5

    iput v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v4, v4, v26

    sub-float v4, v17, v4

    iget v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->phase:F

    move v9, v4

    float-to-double v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v3, v4

    iget v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v3, v4

    sub-float v4, v9, v3

    iput v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    int-to-float v4, v8

    iget v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v9, 0x3f0ccccd    # 0.55f

    mul-float/2addr v5, v9

    sub-float/2addr v4, v5

    cmpl-float v3, v3, v4

    if-lez v3, :cond_10

    iput v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->dir:I

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    neg-float v3, v3

    iput v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    const/high16 v9, -0x40800000    # -1.0f

    goto/16 :goto_b

    :cond_10
    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v5, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v5

    cmpg-float v3, v3, v4

    if-gez v3, :cond_11

    iput v12, v2, Lher/mod/HerCatsOverlay$CatEntity;->dir:I

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iput v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->vx:F

    :cond_11
    const/high16 v9, -0x40800000    # -1.0f

    goto/16 :goto_b

    :cond_12
    iget-boolean v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->held:Z

    if-nez v3, :cond_1d

    iget v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-nez v3, :cond_1d

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->angle:F

    const v5, 0x3f59999a    # 0.85f

    mul-float/2addr v3, v5

    iput v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->angle:F

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->idleSec:F

    add-float/2addr v3, v10

    iput v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->idleSec:F

    iget-boolean v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->roamOn:Z

    if-eqz v3, :cond_1b

    iget-boolean v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->locked:Z

    if-nez v3, :cond_1b

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->idleSec:F

    cmpg-float v3, v3, v25

    if-gez v3, :cond_1b

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->roamTimer:F

    sub-float/2addr v3, v10

    iput v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->roamTimer:F

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->roamTimer:F

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_17

    iget-object v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->rng:Ljava/util/Random;

    const/4 v5, 0x4

    invoke-virtual {v3, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    if-nez v3, :cond_13

    const/high16 v3, -0x40800000    # -1.0f

    goto :goto_8

    :cond_13
    if-ne v3, v12, :cond_14

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_8

    :cond_14
    move v3, v4

    :goto_8
    iput v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->roamDir:F

    iget-object v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->rng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const/high16 v5, 0x40400000    # 3.0f

    mul-float/2addr v3, v5

    const/high16 v5, 0x40000000    # 2.0f

    add-float/2addr v3, v5

    iput v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->roamTimer:F

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->roamDir:F

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_16

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->roamDir:F

    cmpl-float v3, v3, v4

    if-lez v3, :cond_15

    move v3, v12

    goto :goto_9

    :cond_15
    move v3, v6

    :goto_9
    iput v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->dir:I

    :cond_16
    invoke-virtual {v0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lher/mod/HerSceneFX;->isSnowEnabled(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_17

    iget-object v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->rng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    cmpl-float v3, v3, v27

    if-lez v3, :cond_17

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->hopOffY:F

    const/high16 v5, -0x41000000    # -0.5f

    cmpl-float v3, v3, v5

    if-ltz v3, :cond_17

    const/high16 v3, -0x3cf40000    # -140.0f

    iget v5, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v5, v3

    iput v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->hopVy:F

    :cond_17
    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->roamDir:F

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_1a

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->roamDir:F

    const/high16 v9, 0x41a00000    # 20.0f

    mul-float/2addr v5, v9

    iget v9, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v5, v9

    mul-float/2addr v5, v10

    add-float/2addr v3, v5

    iput v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v5, v5, v27

    cmpg-float v3, v3, v5

    if-gez v3, :cond_18

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v3, v3, v27

    iput v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    const/high16 v7, 0x3f800000    # 1.0f

    iput v7, v2, Lher/mod/HerCatsOverlay$CatEntity;->roamDir:F

    iput v12, v2, Lher/mod/HerCatsOverlay$CatEntity;->dir:I

    :cond_18
    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    int-to-float v5, v8

    iget v9, v2, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v9, v9, v27

    sub-float v9, v5, v9

    cmpl-float v3, v3, v9

    if-lez v3, :cond_19

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    mul-float v3, v3, v27

    sub-float/2addr v5, v3

    iput v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    const/high16 v9, -0x40800000    # -1.0f

    iput v9, v2, Lher/mod/HerCatsOverlay$CatEntity;->roamDir:F

    iput v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->dir:I

    goto :goto_a

    :cond_19
    const/high16 v9, -0x40800000    # -1.0f

    goto :goto_a

    :cond_1a
    const/high16 v9, -0x40800000    # -1.0f

    goto :goto_a

    :cond_1b
    const/high16 v9, -0x40800000    # -1.0f

    :goto_a
    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->hopOffY:F

    cmpg-float v3, v3, v4

    if-ltz v3, :cond_1c

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->hopVy:F

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_1f

    :cond_1c
    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->hopVy:F

    const/high16 v5, 0x43f00000    # 480.0f

    iget v6, v0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v6, v5

    mul-float/2addr v6, v10

    add-float/2addr v3, v6

    iput v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->hopVy:F

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->hopOffY:F

    iget v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->hopVy:F

    mul-float/2addr v5, v10

    add-float/2addr v3, v5

    iput v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->hopOffY:F

    iget v3, v2, Lher/mod/HerCatsOverlay$CatEntity;->hopOffY:F

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_1f

    iput v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->hopOffY:F

    iput v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->hopVy:F

    goto :goto_b

    :cond_1d
    const/high16 v9, -0x40800000    # -1.0f

    goto :goto_b

    :cond_1e
    move/from16 v30, v15

    const v29, 0x3ea3d70a    # 0.32f

    :cond_1f
    :goto_b
    iget v15, v2, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    iget v3, v0, Lher/mod/HerCatsOverlay$CatStageView;->aspect:F

    mul-float/2addr v3, v15

    iget-boolean v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->held:Z

    if-nez v4, :cond_20

    iget-boolean v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->flying:Z

    if-nez v4, :cond_20

    iget v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-nez v4, :cond_20

    iget v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->idleSec:F

    cmpl-float v4, v4, v25

    if-ltz v4, :cond_20

    move/from16 v21, v12

    goto :goto_c

    :cond_20
    move/from16 v21, v11

    :goto_c
    iget-boolean v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->held:Z

    if-nez v4, :cond_23

    iget-boolean v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->flying:Z

    if-nez v4, :cond_23

    iget v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-nez v4, :cond_23

    if-eqz v21, :cond_21

    const v4, 0x3d1374bc    # 0.036f

    goto :goto_d

    :cond_21
    const v4, 0x3ccccccd    # 0.025f

    :goto_d
    iget v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->phase:F

    if-eqz v21, :cond_22

    move/from16 v27, v26

    :cond_22
    mul-float v5, v5, v27

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v4, v5

    const/high16 v7, 0x3f800000    # 1.0f

    add-float/2addr v4, v7

    goto :goto_e

    :cond_23
    const/high16 v7, 0x3f800000    # 1.0f

    move v4, v7

    :goto_e
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    iget v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget v7, v2, Lher/mod/HerCatsOverlay$CatEntity;->hopOffY:F

    add-float/2addr v6, v7

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    iget v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->angle:F

    invoke-virtual {v1, v5}, Landroid/graphics/Canvas;->rotate(F)V

    iget v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->sx:F

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->dir:I

    if-gez v6, :cond_24

    move v6, v9

    goto :goto_f

    :cond_24
    const/high16 v6, 0x3f800000    # 1.0f

    :goto_f
    mul-float/2addr v5, v6

    iget v6, v2, Lher/mod/HerCatsOverlay$CatEntity;->sy:F

    mul-float/2addr v6, v4

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->dstRect:Landroid/graphics/RectF;

    neg-float v5, v3

    mul-float v5, v5, v22

    neg-float v6, v15

    mul-float v6, v6, v22

    mul-float v7, v3, v22

    mul-float v9, v15, v22

    invoke-virtual {v4, v5, v6, v7, v9}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->sprite:Landroid/graphics/Bitmap;

    iget-object v5, v0, Lher/mod/HerCatsOverlay$CatStageView;->dstRect:Landroid/graphics/RectF;

    iget-object v6, v0, Lher/mod/HerCatsOverlay$CatStageView;->bmpPaint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v1, v4, v7, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget v4, v2, Lher/mod/HerCatsOverlay$CatEntity;->blush:F

    cmpl-float v4, v4, v18

    if-lez v4, :cond_25

    iget-object v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->blushPaint:Landroid/graphics/Paint;

    iget v5, v2, Lher/mod/HerCatsOverlay$CatEntity;->blush:F

    const/high16 v6, 0x42e60000    # 115.0f

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    shl-int/lit8 v5, v5, 0x18

    const v6, 0xff6b9a

    or-int/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    const v4, 0x3e0f5c29    # 0.14f

    mul-float/2addr v4, v3

    const v5, 0x3c23d70a    # 0.01f

    mul-float/2addr v5, v15

    move-object v6, v2

    move v2, v4

    mul-float v4, v3, v30

    const v7, 0x3de147ae    # 0.11f

    mul-float/2addr v7, v15

    move-object v9, v6

    iget-object v6, v0, Lher/mod/HerCatsOverlay$CatStageView;->blushPaint:Landroid/graphics/Paint;

    move v11, v7

    move v7, v3

    move v3, v5

    move v5, v11

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    mul-float v2, v7, v29

    const v1, 0x3ee147ae    # 0.44f

    mul-float v4, v7, v1

    iget-object v6, v0, Lher/mod/HerCatsOverlay$CatStageView;->blushPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    goto :goto_10

    :cond_25
    move-object v9, v2

    move v7, v3

    const/high16 v11, 0x3f800000    # 1.0f

    :goto_10
    iget v4, v0, Lher/mod/HerCatsOverlay$CatStageView;->acc:I

    invoke-virtual {v0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lher/mod/HerMusicIsland;->isAnyPlaying(Landroid/content/Context;)Z

    move-result v5

    iget v6, v9, Lher/mod/HerCatsOverlay$CatEntity;->phase:F

    move-object/from16 v1, p1

    move v2, v7

    move v3, v15

    invoke-direct/range {v0 .. v6}, Lher/mod/HerCatsOverlay$CatStageView;->drawAccessory(Landroid/graphics/Canvas;FFIZF)V

    move-object v15, v0

    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    if-eqz v21, :cond_27

    iget v0, v9, Lher/mod/HerCatsOverlay$CatEntity;->phase:F

    mul-float v0, v0, v26

    const/high16 v4, 0x40000000    # 2.0f

    rem-float/2addr v0, v4

    iget-object v4, v15, Lher/mod/HerCatsOverlay$CatStageView;->zPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x40400000    # 3.0f

    mul-float/2addr v5, v0

    const/high16 v6, 0x41200000    # 10.0f

    add-float/2addr v5, v6

    iget v6, v15, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v4, v15, Lher/mod/HerCatsOverlay$CatStageView;->zPaint:Landroid/graphics/Paint;

    const v5, 0x3ee66666    # 0.45f

    mul-float/2addr v5, v0

    sub-float v5, v11, v5

    const/high16 v6, 0x434d0000    # 205.0f

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    cmpl-float v4, v0, v11

    if-lez v4, :cond_26

    const-string v4, "Z"

    goto :goto_11

    :cond_26
    const-string v4, "z"

    :goto_11
    iget v5, v9, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    const v6, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, v6

    add-float/2addr v5, v2

    mul-float v24, v24, v0

    iget v2, v15, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float v24, v24, v2

    add-float v5, v5, v24

    iget v2, v9, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    const v6, 0x3eeb851f    # 0.46f

    mul-float/2addr v3, v6

    sub-float/2addr v2, v3

    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v0, v3

    iget v3, v15, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v0, v3

    sub-float/2addr v2, v0

    iget-object v0, v15, Lher/mod/HerCatsOverlay$CatStageView;->zPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_27
    iget v0, v9, Lher/mod/HerCatsOverlay$CatEntity;->sayLeft:F

    const v2, 0x3ca3d70a    # 0.02f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_28

    iget-object v0, v9, Lher/mod/HerCatsOverlay$CatEntity;->say:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_28

    iget v0, v9, Lher/mod/HerCatsOverlay$CatEntity;->sayLeft:F

    const/high16 v2, 0x40200000    # 2.5f

    mul-float/2addr v0, v2

    invoke-static {v11, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget-object v2, v15, Lher/mod/HerCatsOverlay$CatStageView;->bubblePaint:Landroid/graphics/Paint;

    mul-float v20, v20, v0

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v15, Lher/mod/HerCatsOverlay$CatStageView;->textPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, v15, Lher/mod/HerCatsOverlay$CatStageView;->textPaint:Landroid/graphics/Paint;

    iget-object v2, v9, Lher/mod/HerCatsOverlay$CatEntity;->say:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    iget v2, v15, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float v2, v2, v25

    add-float/2addr v0, v2

    const/high16 v2, 0x41b00000    # 22.0f

    iget v3, v15, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v3, v2

    iget v2, v9, Lher/mod/HerCatsOverlay$CatEntity;->y:F

    iget v4, v9, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    const v5, 0x3f28f5c3    # 0.66f

    mul-float/2addr v4, v5

    sub-float v4, v2, v4

    iget v2, v9, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    mul-float v0, v0, v22

    sub-float/2addr v2, v0

    sub-float v3, v4, v3

    iget v5, v9, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    add-float/2addr v5, v0

    const/high16 v0, 0x41300000    # 11.0f

    iget v6, v15, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v6, v0

    iget v7, v15, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v7, v0

    move v1, v2

    move v2, v3

    move v3, v5

    move v5, v6

    move v6, v7

    iget-object v7, v15, Lher/mod/HerCatsOverlay$CatStageView;->bubblePaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    move-object v1, v0

    iget-object v0, v9, Lher/mod/HerCatsOverlay$CatEntity;->say:Ljava/lang/String;

    iget v2, v9, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    const/high16 v3, 0x40e00000    # 7.0f

    iget v5, v15, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v5, v3

    sub-float/2addr v4, v5

    iget-object v3, v15, Lher/mod/HerCatsOverlay$CatStageView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0, v2, v4, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_28
    move v3, v11

    move-object v0, v15

    move/from16 v15, v30

    const/high16 v9, -0x40800000    # -1.0f

    const/4 v11, 0x0

    goto/16 :goto_4

    :cond_29
    move-object v15, v0

    move v11, v3

    const v28, 0x3f333333    # 0.7f

    const v29, 0x3ea3d70a    # 0.32f

    iget-object v0, v15, Lher/mod/HerCatsOverlay$CatStageView;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v12

    :goto_12
    if-ltz v0, :cond_2d

    iget-object v2, v15, Lher/mod/HerCatsOverlay$CatStageView;->parts:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lher/mod/HerCatsOverlay$Particle;

    if-eqz v13, :cond_2b

    iget v3, v2, Lher/mod/HerCatsOverlay$Particle;->life:F

    sub-float/2addr v3, v10

    iput v3, v2, Lher/mod/HerCatsOverlay$Particle;->life:F

    iget v3, v2, Lher/mod/HerCatsOverlay$Particle;->life:F

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_2a

    iget-object v2, v15, Lher/mod/HerCatsOverlay$CatStageView;->parts:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move/from16 v17, v4

    goto/16 :goto_13

    :cond_2a
    iget v3, v2, Lher/mod/HerCatsOverlay$Particle;->x:F

    iget v6, v2, Lher/mod/HerCatsOverlay$Particle;->vx:F

    mul-float/2addr v6, v10

    add-float/2addr v3, v6

    iput v3, v2, Lher/mod/HerCatsOverlay$Particle;->x:F

    iget v3, v2, Lher/mod/HerCatsOverlay$Particle;->y:F

    iget v6, v2, Lher/mod/HerCatsOverlay$Particle;->vy:F

    mul-float/2addr v6, v10

    add-float/2addr v3, v6

    iput v3, v2, Lher/mod/HerCatsOverlay$Particle;->y:F

    iget v3, v2, Lher/mod/HerCatsOverlay$Particle;->vy:F

    const/high16 v6, 0x42340000    # 45.0f

    iget v7, v15, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v7, v6

    mul-float/2addr v7, v10

    add-float/2addr v3, v7

    iput v3, v2, Lher/mod/HerCatsOverlay$Particle;->vy:F

    :cond_2b
    iget v3, v2, Lher/mod/HerCatsOverlay$Particle;->life:F

    iget v6, v2, Lher/mod/HerCatsOverlay$Particle;->max:F

    div-float/2addr v3, v6

    invoke-static {v11, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget-object v6, v15, Lher/mod/HerCatsOverlay$CatStageView;->pPaint:Landroid/graphics/Paint;

    mul-float v3, v3, v20

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    shl-int/lit8 v3, v3, 0x18

    iget v7, v2, Lher/mod/HerCatsOverlay$Particle;->color:I

    const v8, 0xffffff

    and-int/2addr v7, v8

    or-int/2addr v3, v7

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-boolean v3, v2, Lher/mod/HerCatsOverlay$Particle;->paw:Z

    if-eqz v3, :cond_2c

    iget v3, v2, Lher/mod/HerCatsOverlay$Particle;->size:F

    const v6, 0x3f051eb8    # 0.52f

    mul-float/2addr v3, v6

    iget v6, v2, Lher/mod/HerCatsOverlay$Particle;->x:F

    iget v7, v2, Lher/mod/HerCatsOverlay$Particle;->y:F

    const v8, 0x3f3851ec    # 0.72f

    mul-float/2addr v8, v3

    iget-object v9, v15, Lher/mod/HerCatsOverlay$CatStageView;->pPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v7, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v6, v2, Lher/mod/HerCatsOverlay$Particle;->x:F

    mul-float v7, v3, v23

    sub-float/2addr v6, v7

    iget v8, v2, Lher/mod/HerCatsOverlay$Particle;->y:F

    mul-float v9, v3, v28

    sub-float/2addr v8, v9

    mul-float v14, v3, v29

    move/from16 v17, v4

    iget-object v4, v15, Lher/mod/HerCatsOverlay$CatStageView;->pPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v8, v14, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v4, v2, Lher/mod/HerCatsOverlay$Particle;->x:F

    iget v6, v2, Lher/mod/HerCatsOverlay$Particle;->y:F

    const v8, 0x3f7ae148    # 0.98f

    mul-float/2addr v8, v3

    sub-float/2addr v6, v8

    const v8, 0x3eae147b    # 0.34f

    mul-float/2addr v3, v8

    iget-object v8, v15, Lher/mod/HerCatsOverlay$CatStageView;->pPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v6, v3, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v3, v2, Lher/mod/HerCatsOverlay$Particle;->x:F

    add-float/2addr v3, v7

    iget v2, v2, Lher/mod/HerCatsOverlay$Particle;->y:F

    sub-float/2addr v2, v9

    iget-object v4, v15, Lher/mod/HerCatsOverlay$CatStageView;->pPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v14, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_13

    :cond_2c
    move/from16 v17, v4

    iget v3, v2, Lher/mod/HerCatsOverlay$Particle;->size:F

    mul-float v3, v3, v22

    iget-object v4, v15, Lher/mod/HerCatsOverlay$CatStageView;->heartPath:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    iget-object v4, v15, Lher/mod/HerCatsOverlay$CatStageView;->heartPath:Landroid/graphics/Path;

    iget v6, v2, Lher/mod/HerCatsOverlay$Particle;->x:F

    iget v7, v2, Lher/mod/HerCatsOverlay$Particle;->y:F

    mul-float v8, v3, v5

    add-float/2addr v7, v8

    invoke-virtual {v4, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v4, v15, Lher/mod/HerCatsOverlay$CatStageView;->heartPath:Landroid/graphics/Path;

    iget v6, v2, Lher/mod/HerCatsOverlay$Particle;->x:F

    const v7, 0x3fb33333    # 1.4f

    mul-float/2addr v7, v3

    sub-float v31, v6, v7

    iget v6, v2, Lher/mod/HerCatsOverlay$Particle;->y:F

    mul-float v9, v3, v16

    sub-float v32, v6, v9

    iget v6, v2, Lher/mod/HerCatsOverlay$Particle;->x:F

    sub-float v33, v6, v8

    iget v6, v2, Lher/mod/HerCatsOverlay$Particle;->y:F

    const v14, 0x3fa66666    # 1.3f

    mul-float/2addr v14, v3

    sub-float v34, v6, v14

    iget v6, v2, Lher/mod/HerCatsOverlay$Particle;->x:F

    iget v5, v2, Lher/mod/HerCatsOverlay$Particle;->y:F

    mul-float v3, v3, v21

    sub-float v36, v5, v3

    move-object/from16 v30, v4

    move/from16 v35, v6

    invoke-virtual/range {v30 .. v36}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v3, v15, Lher/mod/HerCatsOverlay$CatStageView;->heartPath:Landroid/graphics/Path;

    iget v4, v2, Lher/mod/HerCatsOverlay$Particle;->x:F

    add-float v38, v4, v8

    iget v4, v2, Lher/mod/HerCatsOverlay$Particle;->y:F

    sub-float v39, v4, v14

    iget v4, v2, Lher/mod/HerCatsOverlay$Particle;->x:F

    add-float v40, v4, v7

    iget v4, v2, Lher/mod/HerCatsOverlay$Particle;->y:F

    sub-float v41, v4, v9

    iget v4, v2, Lher/mod/HerCatsOverlay$Particle;->x:F

    iget v2, v2, Lher/mod/HerCatsOverlay$Particle;->y:F

    add-float v43, v2, v8

    move-object/from16 v37, v3

    move/from16 v42, v4

    invoke-virtual/range {v37 .. v43}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v2, v15, Lher/mod/HerCatsOverlay$CatStageView;->heartPath:Landroid/graphics/Path;

    iget-object v3, v15, Lher/mod/HerCatsOverlay$CatStageView;->pPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :goto_13
    add-int/lit8 v0, v0, -0x1

    move/from16 v4, v17

    const v5, 0x3f4ccccd    # 0.8f

    goto/16 :goto_12

    :cond_2d
    move/from16 v17, v4

    if-eqz v13, :cond_35

    iget-object v0, v15, Lher/mod/HerCatsOverlay$CatStageView;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, v15, Lher/mod/HerCatsOverlay$CatStageView;->fishes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2f

    iget v0, v15, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-ne v0, v12, :cond_2e

    goto :goto_14

    :cond_2e
    const/4 v11, 0x0

    goto :goto_15

    :cond_2f
    :goto_14
    move v11, v12

    :goto_15
    if-nez v11, :cond_32

    iget-object v0, v15, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lher/mod/HerCatsOverlay$CatEntity;

    iget-boolean v2, v1, Lher/mod/HerCatsOverlay$CatEntity;->flying:Z

    if-nez v2, :cond_31

    iget-boolean v2, v1, Lher/mod/HerCatsOverlay$CatEntity;->held:Z

    if-nez v2, :cond_31

    iget v2, v1, Lher/mod/HerCatsOverlay$CatEntity;->hopOffY:F

    const/high16 v3, -0x41000000    # -0.5f

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_31

    iget v2, v1, Lher/mod/HerCatsOverlay$CatEntity;->sayLeft:F

    cmpl-float v2, v2, v17

    if-gtz v2, :cond_31

    iget v1, v1, Lher/mod/HerCatsOverlay$CatEntity;->roamDir:F

    cmpl-float v1, v1, v17

    if-eqz v1, :cond_30

    goto :goto_17

    :cond_30
    goto :goto_16

    :cond_31
    :goto_17
    goto :goto_18

    :cond_32
    move v12, v11

    :goto_18
    if-nez v12, :cond_33

    const-wide/16 v0, 0x32

    invoke-virtual {v15, v0, v1}, Lher/mod/HerCatsOverlay$CatStageView;->postInvalidateDelayed(J)V

    goto :goto_19

    :cond_33
    invoke-virtual {v15}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->isEcoMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_34

    const-wide/16 v0, 0x20

    invoke-virtual {v15, v0, v1}, Lher/mod/HerCatsOverlay$CatStageView;->postInvalidateDelayed(J)V

    goto :goto_19

    :cond_34
    invoke-virtual {v15}, Lher/mod/HerCatsOverlay$CatStageView;->postInvalidateOnAnimation()V

    :cond_35
    :goto_19
    return-void

    :cond_36
    move-object v15, v0

    :goto_1a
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

    if-eqz v0, :cond_e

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

    iput v6, v0, Lher/mod/HerCatsOverlay$CatEntity;->idleSec:F

    iput-boolean v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->dragging:Z

    iput-boolean v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->longPressFired:Z

    iput v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastX:F

    iput v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->downX:F

    iput p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastY:F

    iput p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->downY:F

    iput-wide v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastMoveAt:J

    iput-wide v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->downAt:J

    iput v6, p0, Lher/mod/HerCatsOverlay$CatStageView;->velY:F

    iput v6, p0, Lher/mod/HerCatsOverlay$CatStageView;->velX:F

    iput v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->nextHeart:F

    iget-object p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->longPressTask:Ljava/lang/Runnable;

    const-wide/16 v0, 0x208

    invoke-virtual {p0, p1, v0, v1}, Lher/mod/HerCatsOverlay$CatStageView;->postDelayed(Ljava/lang/Runnable;J)Z

    return v7

    :cond_2
    iget-object v8, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    if-nez v8, :cond_3

    return v1

    :cond_3
    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v9, 0x2

    if-ne v0, v9, :cond_6

    iget v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->downX:F

    sub-float v0, v2, v0

    iget v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->downY:F

    sub-float v5, p1, v5

    iget-wide v9, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastMoveAt:J

    sub-long v9, v3, v9

    long-to-float v9, v9

    const/high16 v10, 0x447a0000    # 1000.0f

    div-float/2addr v9, v10

    const v10, 0x3c03126f    # 0.008f

    invoke-static {v10, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    iget v10, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastX:F

    sub-float v10, v2, v10

    div-float/2addr v10, v9

    iput v10, p0, Lher/mod/HerCatsOverlay$CatStageView;->velX:F

    iget v10, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastY:F

    sub-float v10, p1, v10

    div-float/2addr v10, v9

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

    if-lez v0, :cond_5

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->longPressTask:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lher/mod/HerCatsOverlay$CatStageView;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-boolean v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->locked:Z

    if-eqz v0, :cond_4

    return v7

    :cond_4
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

    mul-float/2addr v3, v8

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

    sub-float/2addr p1, v9

    iput p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->nextHeart:F

    iget p1, p0, Lher/mod/HerCatsOverlay$CatStageView;->nextHeart:F

    cmpg-float p1, p1, v6

    if-gtz p1, :cond_5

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

    :cond_5
    return v7

    :cond_6
    const/4 p1, 0x3

    if-eq v0, v7, :cond_8

    if-ne v0, p1, :cond_7

    goto :goto_0

    :cond_7
    return v1

    :cond_8
    :goto_0
    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->longPressTask:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lher/mod/HerCatsOverlay$CatStageView;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-boolean v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->longPressFired:Z

    if-eqz v0, :cond_9

    iput-boolean v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->longPressFired:Z

    return v7

    :cond_9
    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    const/4 v2, 0x0

    iput-object v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->grabbed:Lher/mod/HerCatsOverlay$CatEntity;

    iget-boolean v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->dragging:Z

    if-eqz v2, :cond_c

    iget-boolean v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->locked:Z

    if-nez v2, :cond_c

    iput-boolean v1, v0, Lher/mod/HerCatsOverlay$CatEntity;->held:Z

    iget v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->velX:F

    float-to-double v2, v2

    iget v4, p0, Lher/mod/HerCatsOverlay$CatStageView;->velY:F

    float-to-double v8, v4

    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    double-to-float v2, v2

    iget v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-nez v3, :cond_a

    const/high16 v3, 0x43be0000    # 380.0f

    iget v4, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v4, v3

    cmpg-float v3, v2, v4

    if-gez v3, :cond_a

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

    :cond_a
    const/high16 v3, 0x43820000    # 260.0f

    iget v4, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v4, v3

    cmpl-float v2, v2, v4

    if-lez v2, :cond_b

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

    :cond_b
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

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v7}, Lher/mod/HerCatsOverlay;->addXp(Landroid/content/Context;I)V

    goto/16 :goto_3

    :cond_c
    iget-wide v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastTapAt:J

    sub-long v5, v3, v5

    const-wide/16 v10, 0x136

    cmp-long p1, v5, v10

    if-gez p1, :cond_d

    new-instance p1, Lher/mod/HerCatsOverlay$FishTreat;

    invoke-direct {p1}, Lher/mod/HerCatsOverlay$FishTreat;-><init>()V

    iget v2, v0, Lher/mod/HerCatsOverlay$CatEntity;->x:F

    iget-object v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->rng:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    sub-float/2addr v5, v8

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

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object p1

    const/16 v0, 0x8

    invoke-static {p1, v0}, Lher/mod/HerCatsOverlay;->addXp(Landroid/content/Context;I)V

    goto :goto_2

    :cond_d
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

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v9}, Lher/mod/HerCatsOverlay;->addXp(Landroid/content/Context;I)V

    :goto_2
    iput-wide v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->lastTapAt:J

    :goto_3
    iput-boolean v1, p0, Lher/mod/HerCatsOverlay$CatStageView;->dragging:Z

    return v7

    :cond_e
    :goto_4
    return v1
.end method

.method reloadConfig()V
    .locals 7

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

    move-result-object v2

    iput-object v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->sprite:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->sprite:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->sprite:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-lez v2, :cond_1

    iget-object v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->sprite:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->sprite:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    const v3, 0x3ff33333    # 1.9f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3f19999a    # 0.6f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->aspect:F

    :cond_1
    invoke-static {v0}, Lher/mod/HerCatsOverlay;->getSize(Landroid/content/Context;)I

    move-result v2

    if-nez v2, :cond_2

    const/high16 v2, 0x42600000    # 56.0f

    goto :goto_0

    :cond_2
    const/4 v3, 0x2

    if-ne v2, v3, :cond_3

    const/high16 v2, 0x42c00000    # 96.0f

    goto :goto_0

    :cond_3
    const/high16 v2, 0x42940000    # 74.0f

    :goto_0
    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getCatScalePct(Landroid/content/Context;)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    mul-float/2addr v2, v3

    iget v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->d:F

    mul-float/2addr v2, v3

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->getMode(Landroid/content/Context;)I

    move-result v3

    iget-object v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_5

    iget v5, p0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-eq v3, v5, :cond_4

    goto :goto_1

    :cond_4
    move v5, v1

    goto :goto_2

    :cond_5
    :goto_1
    move v5, v6

    :goto_2
    iput v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->catSizePx:F

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->getCatAlphaPct(Landroid/content/Context;)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v4

    invoke-virtual {p0, v2}, Lher/mod/HerCatsOverlay$CatStageView;->setAlpha(F)V

    iput v3, p0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->getAccessory(Landroid/content/Context;)I

    move-result v2

    iput v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->acc:I

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->isRoamOn(Landroid/content/Context;)Z

    move-result v2

    iput-boolean v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->roamOn:Z

    invoke-static {v0}, Lher/mod/HerLayoutEditor;->isCatLocked(Landroid/content/Context;)Z

    move-result v2

    iput-boolean v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->locked:Z

    invoke-static {v0}, Lher/mod/HerBadgePerks;->hasKittyPerk(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->hasPawPerk:Z

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->zPaint:Landroid/graphics/Paint;

    const v2, -0x222f4301

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->zPaint:Landroid/graphics/Paint;

    const-string v2, "sans-serif-medium"

    invoke-static {v2, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->zPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    if-eqz v5, :cond_6

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getWidth()I

    move-result v0

    if-lez v0, :cond_9

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getHeight()I

    move-result v0

    if-lez v0, :cond_9

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lher/mod/HerCatsOverlay$CatStageView;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lher/mod/HerCatsOverlay$CatStageView;->setupCats(II)V

    goto :goto_6

    :cond_6
    nop

    :goto_3
    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_9

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView;->cats:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lher/mod/HerCatsOverlay$CatEntity;

    iget v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->mode:I

    if-ne v2, v6, :cond_8

    iget v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->catSizePx:F

    if-nez v1, :cond_7

    const v3, 0x3f6b851f    # 0.92f

    goto :goto_4

    :cond_7
    const v3, 0x3f47ae14    # 0.78f

    :goto_4
    mul-float/2addr v2, v3

    goto :goto_5

    :cond_8
    iget v2, p0, Lher/mod/HerCatsOverlay$CatStageView;->catSizePx:F

    :goto_5
    iput v2, v0, Lher/mod/HerCatsOverlay$CatEntity;->sizePx:F

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_9
    :goto_6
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
