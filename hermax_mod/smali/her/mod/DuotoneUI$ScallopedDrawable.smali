.class public final Lher/mod/DuotoneUI$ScallopedDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "DuotoneUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/DuotoneUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ScallopedDrawable"
.end annotation


# instance fields
.field private final bgPaint:Landroid/graphics/Paint;

.field private final fgPaint:Landroid/graphics/Paint;

.field private glyphPath:Landroid/graphics/Path;

.field private final glyphType:I

.field private lastH:I

.field private lastW:I

.field private rotationDeg:F

.field private wavePath:Landroid/graphics/Path;


# direct methods
.method public constructor <init>(III)V
    .locals 2

    .line 235
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 226
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->bgPaint:Landroid/graphics/Paint;

    .line 227
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->fgPaint:Landroid/graphics/Paint;

    .line 232
    const/4 v0, -0x1

    iput v0, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->lastW:I

    .line 233
    iput v0, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->lastH:I

    .line 236
    iput p3, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->glyphType:I

    .line 237
    iget-object p3, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->bgPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 238
    iget-object p3, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 239
    iget-object p1, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->fgPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 240
    iget-object p1, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->fgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 241
    iget-object p1, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->fgPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 242
    iget-object p1, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->fgPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 243
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 258
    invoke-virtual {p0}, Lher/mod/DuotoneUI$ScallopedDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 259
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 260
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 261
    if-lez v1, :cond_5

    if-gtz v2, :cond_0

    goto :goto_0

    .line 262
    :cond_0
    iget v3, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->lastW:I

    if-ne v1, v3, :cond_1

    iget v3, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->lastH:I

    if-ne v2, v3, :cond_1

    iget-object v3, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->wavePath:Landroid/graphics/Path;

    if-eqz v3, :cond_1

    iget-object v3, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->glyphPath:Landroid/graphics/Path;

    if-nez v3, :cond_2

    .line 263
    :cond_1
    iput v1, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->lastW:I

    .line 264
    iput v2, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->lastH:I

    .line 265
    invoke-static {v1, v2}, Lher/mod/DuotoneUI;->getCachedWavePath(II)Landroid/graphics/Path;

    move-result-object v3

    iput-object v3, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->wavePath:Landroid/graphics/Path;

    .line 266
    iget v3, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->glyphType:I

    invoke-static {v1, v2, v3}, Lher/mod/DuotoneUI;->getCachedGlyphPath(III)Landroid/graphics/Path;

    move-result-object v3

    iput-object v3, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->glyphPath:Landroid/graphics/Path;

    .line 268
    :cond_2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 269
    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    invoke-virtual {p1, v3, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 270
    iget v0, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->rotationDeg:F

    const/4 v3, 0x0

    cmpl-float v0, v0, v3

    const/high16 v4, 0x3f000000    # 0.5f

    if-eqz v0, :cond_3

    .line 271
    iget v0, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->rotationDeg:F

    int-to-float v5, v1

    mul-float/2addr v5, v4

    int-to-float v6, v2

    mul-float/2addr v6, v4

    invoke-virtual {p1, v0, v5, v6}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 273
    :cond_3
    iget-object v0, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->wavePath:Landroid/graphics/Path;

    iget-object v5, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 274
    iget v0, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->rotationDeg:F

    cmpl-float v0, v0, v3

    if-eqz v0, :cond_4

    .line 275
    iget v0, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->rotationDeg:F

    neg-float v0, v0

    mul-float/2addr v0, v4

    int-to-float v1, v1

    mul-float/2addr v1, v4

    int-to-float v2, v2

    mul-float/2addr v2, v4

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 277
    :cond_4
    iget-object v0, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->glyphPath:Landroid/graphics/Path;

    iget-object v1, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->fgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 278
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 279
    return-void

    .line 261
    :cond_5
    :goto_0
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 295
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 283
    iget-object v0, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 284
    iget-object v0, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->fgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 285
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 289
    iget-object v0, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 290
    iget-object v0, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->fgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 291
    return-void
.end method

.method public setColors(II)V
    .locals 1

    .line 246
    iget-object v0, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 247
    iget-object p1, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->fgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 248
    invoke-virtual {p0}, Lher/mod/DuotoneUI$ScallopedDrawable;->invalidateSelf()V

    .line 249
    return-void
.end method

.method public setRotationDeg(F)V
    .locals 0

    .line 252
    iput p1, p0, Lher/mod/DuotoneUI$ScallopedDrawable;->rotationDeg:F

    .line 253
    invoke-virtual {p0}, Lher/mod/DuotoneUI$ScallopedDrawable;->invalidateSelf()V

    .line 254
    return-void
.end method
