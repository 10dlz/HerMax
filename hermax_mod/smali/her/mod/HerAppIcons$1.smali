.class Lher/mod/HerAppIcons$1;
.super Landroid/graphics/drawable/Drawable;
.source "HerAppIcons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerAppIcons;->createPreviewDrawable(Lher/mod/HerAppIcons$IconOption;)Landroid/graphics/drawable/Drawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final bgPaint:Landroid/graphics/Paint;

.field private final fgPaint:Landroid/graphics/Paint;

.field private final scallop:Landroid/graphics/Path;

.field private final snowPaint:Landroid/graphics/Paint;

.field final synthetic val$opt:Lher/mod/HerAppIcons$IconOption;


# direct methods
.method constructor <init>(Lher/mod/HerAppIcons$IconOption;)V
    .locals 1

    iput-object p1, p0, Lher/mod/HerAppIcons$1;->val$opt:Lher/mod/HerAppIcons$IconOption;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerAppIcons$1;->bgPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerAppIcons$1;->fgPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerAppIcons$1;->snowPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lher/mod/HerAppIcons$1;->scallop:Landroid/graphics/Path;

    const-string p1, "M54,23.2 C58.3,23.2 60.4,26.1 63.5,27.0 C66.8,28.0 69.8,26.6 72.8,29.1 C75.7,31.6 74.6,34.9 76.7,37.8 C78.7,40.6 82.0,41.6 83.2,45.2 C84.3,48.7 81.9,51.0 81.9,54.0 C81.9,57.0 84.3,59.3 83.2,62.8 C82.0,66.4 78.7,67.4 76.7,70.2 C74.6,73.1 75.7,76.4 72.8,78.9 C69.8,81.4 66.8,80.0 63.5,81.0 C60.4,81.9 58.3,84.8 54,84.8 C49.7,84.8 47.6,81.9 44.5,81.0 C41.2,80.0 38.2,81.4 35.2,78.9 C32.3,76.4 33.4,73.1 31.3,70.2 C29.3,67.4 26.0,66.4 24.8,62.8 C23.7,59.3 26.1,57.0 26.1,54.0 C26.1,51.0 23.7,48.7 24.8,45.2 C26.0,41.6 29.3,40.6 31.3,37.8 C33.4,34.9 32.3,31.6 35.2,29.1 C38.2,26.6 41.2,28.0 44.5,27.0 C47.6,26.1 49.7,23.2 54,23.2 Z M40.5,41.5 a3,3 0 0,1 3,3 v6.2 h21 v-6.2 a3,3 0 0,1 6,0 v19 a3,3 0 0,1 -6,0 v-6.8 h-21 v6.8 a3,3 0 0,1 -6,0 v-19 a3,3 0 0,1 3,-3 Z"

    iget-object v0, p0, Lher/mod/HerAppIcons$1;->scallop:Landroid/graphics/Path;

    invoke-static {p1, v0}, Lher/mod/HerSvgPath;->parseSvgPathData(Ljava/lang/String;Landroid/graphics/Path;)V

    iget-object p1, p0, Lher/mod/HerAppIcons$1;->scallop:Landroid/graphics/Path;

    sget-object v0, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {p1, v0}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 13

    invoke-virtual {p0}, Lher/mod/HerAppIcons$1;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v3

    iget-object v4, p0, Lher/mod/HerAppIcons$1;->bgPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lher/mod/HerAppIcons$1;->val$opt:Lher/mod/HerAppIcons$IconOption;

    iget v5, v5, Lher/mod/HerAppIcons$IconOption;->bg:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget v4, v0, Landroid/graphics/Rect;->left:I

    int-to-float v6, v4

    iget v4, v0, Landroid/graphics/Rect;->top:I

    int-to-float v7, v4

    iget v4, v0, Landroid/graphics/Rect;->right:I

    int-to-float v8, v4

    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v9, v4

    const v4, 0x3e8f5c29    # 0.28f

    mul-float v10, v1, v4

    iget-object v12, p0, Lher/mod/HerAppIcons$1;->bgPaint:Landroid/graphics/Paint;

    move v11, v10

    move-object v5, p1

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    iget-object p1, p0, Lher/mod/HerAppIcons$1;->val$opt:Lher/mod/HerAppIcons$IconOption;

    iget-object p1, p1, Lher/mod/HerAppIcons$IconOption;->key:Ljava/lang/String;

    const-string v4, "winter"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lher/mod/HerAppIcons$1;->snowPaint:Landroid/graphics/Paint;

    const v4, -0x66000001

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget p1, v0, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    const v4, 0x3e6147ae    # 0.22f

    mul-float/2addr v4, v1

    add-float/2addr p1, v4

    iget v6, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v6

    add-float/2addr v6, v4

    const v4, 0x3cf5c28f    # 0.03f

    mul-float/2addr v4, v1

    iget-object v7, p0, Lher/mod/HerAppIcons$1;->snowPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, v6, v4, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget p1, v0, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    const v6, 0x3f47ae14    # 0.78f

    mul-float/2addr v6, v1

    add-float/2addr p1, v6

    iget v7, v0, Landroid/graphics/Rect;->top:I

    int-to-float v7, v7

    const v8, 0x3e851eb8    # 0.26f

    mul-float/2addr v8, v1

    add-float/2addr v7, v8

    const v8, 0x3ccccccd    # 0.025f

    mul-float/2addr v8, v1

    iget-object v9, p0, Lher/mod/HerAppIcons$1;->snowPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, v7, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget p1, v0, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    const v7, 0x3e75c28f    # 0.24f

    mul-float/2addr v7, v1

    add-float/2addr p1, v7

    iget v7, v0, Landroid/graphics/Rect;->top:I

    int-to-float v7, v7

    add-float/2addr v7, v6

    const v6, 0x3cc49ba6    # 0.024f

    mul-float/2addr v6, v1

    iget-object v8, p0, Lher/mod/HerAppIcons$1;->snowPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, v7, v6, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget p1, v0, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    const v6, 0x3f4ccccd    # 0.8f

    mul-float/2addr v6, v1

    add-float/2addr p1, v6

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    const v6, 0x3f3d70a4    # 0.74f

    mul-float/2addr v6, v1

    add-float/2addr v0, v6

    iget-object v6, p0, Lher/mod/HerAppIcons$1;->snowPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, v0, v4, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_1
    invoke-virtual {v5}, Landroid/graphics/Canvas;->save()I

    const/high16 p1, 0x42d80000    # 108.0f

    div-float/2addr v1, p1

    const/high16 p1, 0x42580000    # 54.0f

    mul-float/2addr p1, v1

    sub-float/2addr v2, p1

    sub-float/2addr v3, p1

    invoke-virtual {v5, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v5, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object p1, p0, Lher/mod/HerAppIcons$1;->scallop:Landroid/graphics/Path;

    sget-object v0, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {p1, v0}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    iget-object p1, p0, Lher/mod/HerAppIcons$1;->fgPaint:Landroid/graphics/Paint;

    iget-object v0, p0, Lher/mod/HerAppIcons$1;->val$opt:Lher/mod/HerAppIcons$IconOption;

    iget v0, v0, Lher/mod/HerAppIcons$IconOption;->fg:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lher/mod/HerAppIcons$1;->scallop:Landroid/graphics/Path;

    iget-object v0, p0, Lher/mod/HerAppIcons$1;->fgPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v5}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
