.class final Lher/mod/HerExpressiveLoader$MorphDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "HerExpressiveLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerExpressiveLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MorphDrawable"
.end annotation


# instance fields
.field private final bg:I

.field private final bgP:Landroid/graphics/Paint;

.field private final fg:I

.field private final fillP:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final rA:[F

.field private final rB:[F

.field private final startMs:J

.field private final strokeP:Landroid/graphics/Paint;

.field private final style:I


# direct methods
.method constructor <init>(III)V
    .locals 2

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->fillP:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->strokeP:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->bgP:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->path:Landroid/graphics/Path;

    const/16 v0, 0x48

    new-array v1, v0, [F

    iput-object v1, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->rA:[F

    new-array v0, v0, [F

    iput-object v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->rB:[F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->startMs:J

    iput p1, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->fg:I

    iput p2, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->bg:I

    iput p3, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->style:I

    iget-object p3, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->fillP:Landroid/graphics/Paint;

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->fillP:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p3, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->strokeP:Landroid/graphics/Paint;

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->strokeP:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->strokeP:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object p1, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->strokeP:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object p1, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->bgP:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->bgP:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private static evalShape([F[F)V
    .locals 10

    const/4 v0, 0x0

    aget v1, p1, v0

    const/4 v2, 0x1

    aget v2, p1, v2

    const/4 v3, 0x2

    aget v3, p1, v3

    const/4 v4, 0x3

    aget p1, p1, v4

    nop

    :goto_0
    const/16 v4, 0x48

    if-ge v0, v4, :cond_0

    const-wide v4, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v6, v0

    mul-double/2addr v6, v4

    const-wide/high16 v4, 0x4052000000000000L    # 72.0

    div-double/2addr v6, v4

    const v4, 0x3f4ccccd    # 0.8f

    mul-float/2addr v4, v2

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v4

    float-to-double v8, v1

    mul-double/2addr v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v4, v8

    mul-float/2addr v4, v2

    add-float/2addr v5, v4

    float-to-double v8, v3

    mul-double/2addr v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v4, v6

    mul-float/2addr v4, p1

    add-float/2addr v5, v4

    aput v5, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 12

    invoke-virtual {p0}, Lher/mod/HerExpressiveLoader$MorphDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-lez v1, :cond_7

    if-gtz v2, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3ef5c28f    # 0.48f

    mul-float/2addr v1, v2

    iget v2, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->style:I

    if-nez v2, :cond_1

    iget-object v2, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->bgP:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_1
    iget v2, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->style:I

    if-nez v2, :cond_2

    const v2, 0x3f2e147b    # 0.68f

    goto :goto_0

    :cond_2
    const v2, 0x3f6147ae    # 0.88f

    :goto_0
    mul-float/2addr v1, v2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->startMs:J

    sub-long/2addr v4, v6

    long-to-float v2, v4

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v2, v4

    nop

    const v4, 0x3f3851ec    # 0.72f

    div-float v4, v2, v4

    float-to-double v5, v4

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v7

    double-to-int v7, v7

    invoke-static {}, Lher/mod/HerExpressiveLoader;->-$$Nest$sfgetSHAPES()[[F

    move-result-object v8

    array-length v8, v8

    rem-int/2addr v7, v8

    add-int/lit8 v8, v7, 0x1

    invoke-static {}, Lher/mod/HerExpressiveLoader;->-$$Nest$sfgetSHAPES()[[F

    move-result-object v9

    array-length v9, v9

    rem-int/2addr v8, v9

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v9

    double-to-float v9, v9

    sub-float/2addr v4, v9

    const v9, 0x3eb33333    # 0.35f

    cmpg-float v10, v4, v9

    if-gez v10, :cond_3

    const/4 v4, 0x0

    goto :goto_1

    :cond_3
    sub-float/2addr v4, v9

    const v9, 0x3f266666    # 0.65f

    div-float/2addr v4, v9

    invoke-static {v4}, Lher/mod/HerExpressiveLoader;->-$$Nest$smeaseBackOut(F)F

    move-result v4

    :goto_1
    const/high16 v9, 0x42b00000    # 88.0f

    mul-float/2addr v2, v9

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v5, v5

    int-to-float v5, v5

    add-float/2addr v5, v4

    const/high16 v6, 0x42000000    # 32.0f

    mul-float/2addr v5, v6

    add-float/2addr v2, v5

    iget-object v5, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->rA:[F

    invoke-static {}, Lher/mod/HerExpressiveLoader;->-$$Nest$sfgetSHAPES()[[F

    move-result-object v6

    aget-object v6, v6, v7

    invoke-static {v5, v6}, Lher/mod/HerExpressiveLoader$MorphDrawable;->evalShape([F[F)V

    iget-object v5, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->rB:[F

    invoke-static {}, Lher/mod/HerExpressiveLoader;->-$$Nest$sfgetSHAPES()[[F

    move-result-object v6

    aget-object v6, v6, v8

    invoke-static {v5, v6}, Lher/mod/HerExpressiveLoader$MorphDrawable;->evalShape([F[F)V

    iget-object v5, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    const/4 v5, 0x0

    :goto_2
    const/16 v6, 0x48

    if-ge v5, v6, :cond_5

    const-wide v6, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v8, v5

    mul-double/2addr v8, v6

    const-wide/high16 v6, 0x4052000000000000L    # 72.0

    div-double/2addr v8, v6

    iget-object v6, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->rA:[F

    aget v6, v6, v5

    iget-object v7, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->rB:[F

    aget v7, v7, v5

    iget-object v10, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->rA:[F

    aget v10, v10, v5

    sub-float/2addr v7, v10

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    mul-float/2addr v6, v1

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v7, v10

    mul-float/2addr v7, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v8, v8

    mul-float/2addr v6, v8

    if-nez v5, :cond_4

    iget-object v8, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v8, v7, v6}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_3

    :cond_4
    iget-object v8, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v8, v7, v6}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_5
    iget-object v4, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p1, v3, v0}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->rotate(F)V

    iget v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->style:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_6

    iget-object v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->strokeP:Landroid/graphics/Paint;

    const v2, 0x3e6147ae    # 0.22f

    mul-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->strokeP:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_4

    :cond_6
    iget-object v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->fillP:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :goto_4
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    :cond_7
    :goto_5
    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    iget-object v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->fillP:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->strokeP:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->bgP:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    iget-object v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->fillP:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->strokeP:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v0, p0, Lher/mod/HerExpressiveLoader$MorphDrawable;->bgP:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
