.class final Lher/mod/HerAvatarShape$ShapePreviewView;
.super Landroid/view/View;
.source "HerAvatarShape.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerAvatarShape;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ShapePreviewView"
.end annotation


# instance fields
.field private final c0:I

.field private final c1:I

.field private final p:Landroid/graphics/Paint;

.field private final shape:I

.field private final strokeP:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;III)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerAvatarShape$ShapePreviewView;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerAvatarShape$ShapePreviewView;->strokeP:Landroid/graphics/Paint;

    iput p2, p0, Lher/mod/HerAvatarShape$ShapePreviewView;->shape:I

    iput p3, p0, Lher/mod/HerAvatarShape$ShapePreviewView;->c0:I

    iput p4, p0, Lher/mod/HerAvatarShape$ShapePreviewView;->c1:I

    iget-object p2, p0, Lher/mod/HerAvatarShape$ShapePreviewView;->strokeP:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p2, p0, Lher/mod/HerAvatarShape$ShapePreviewView;->strokeP:Landroid/graphics/Paint;

    const p3, 0x55ffffff    # 3.518437E13f

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lher/mod/HerAvatarShape$ShapePreviewView;->strokeP:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const p3, 0x3f8ccccd    # 1.1f

    mul-float/2addr p1, p3

    const/high16 p3, 0x3fc00000    # 1.5f

    invoke-static {p3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    invoke-virtual {p0}, Lher/mod/HerAvatarShape$ShapePreviewView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lher/mod/HerAvatarShape$ShapePreviewView;->getHeight()I

    move-result v1

    if-lez v0, :cond_1

    if-gtz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v3

    int-to-float v6, v0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v3, v6, v0

    int-to-float v7, v1

    mul-float/2addr v0, v7

    iget v1, p0, Lher/mod/HerAvatarShape$ShapePreviewView;->shape:I

    invoke-static {v1, v2, v3, v0}, Lher/mod/HerAvatarShape;->getOffsetPath(IFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, p0, Lher/mod/HerAvatarShape$ShapePreviewView;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    iget v8, p0, Lher/mod/HerAvatarShape$ShapePreviewView;->c0:I

    iget v9, p0, Lher/mod/HerAvatarShape$ShapePreviewView;->c1:I

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, p0, Lher/mod/HerAvatarShape$ShapePreviewView;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v1, p0, Lher/mod/HerAvatarShape$ShapePreviewView;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, p0, Lher/mod/HerAvatarShape$ShapePreviewView;->strokeP:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method
