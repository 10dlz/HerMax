.class public final Lher/mod/DuotoneUI$GearSpinnerView;
.super Landroid/view/View;
.source "DuotoneUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/DuotoneUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "GearSpinnerView"
.end annotation


# instance fields
.field private angleDeg:F

.field private final bgPaint:Landroid/graphics/Paint;

.field private final fgPaint:Landroid/graphics/Paint;

.field private gearPath:Landroid/graphics/Path;

.field private lastH:I

.field private lastW:I

.field private wavePath:Landroid/graphics/Path;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 1

    .line 169
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 160
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/DuotoneUI$GearSpinnerView;->bgPaint:Landroid/graphics/Paint;

    .line 161
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/DuotoneUI$GearSpinnerView;->fgPaint:Landroid/graphics/Paint;

    .line 165
    const/4 p1, -0x1

    iput p1, p0, Lher/mod/DuotoneUI$GearSpinnerView;->lastW:I

    .line 166
    iput p1, p0, Lher/mod/DuotoneUI$GearSpinnerView;->lastH:I

    .line 170
    iget-object p1, p0, Lher/mod/DuotoneUI$GearSpinnerView;->bgPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 171
    iget-object p1, p0, Lher/mod/DuotoneUI$GearSpinnerView;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 172
    iget-object p1, p0, Lher/mod/DuotoneUI$GearSpinnerView;->fgPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 173
    iget-object p1, p0, Lher/mod/DuotoneUI$GearSpinnerView;->fgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 174
    return-void
.end method


# virtual methods
.method synthetic lambda$spinSpring$0$her-mod-DuotoneUI$GearSpinnerView(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 193
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lher/mod/DuotoneUI$GearSpinnerView;->setAngleDeg(F)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 199
    invoke-virtual {p0}, Lher/mod/DuotoneUI$GearSpinnerView;->getWidth()I

    move-result v0

    .line 200
    invoke-virtual {p0}, Lher/mod/DuotoneUI$GearSpinnerView;->getHeight()I

    move-result v1

    .line 201
    if-lez v0, :cond_3

    if-gtz v1, :cond_0

    goto :goto_0

    .line 202
    :cond_0
    iget v2, p0, Lher/mod/DuotoneUI$GearSpinnerView;->lastW:I

    if-ne v0, v2, :cond_1

    iget v2, p0, Lher/mod/DuotoneUI$GearSpinnerView;->lastH:I

    if-ne v1, v2, :cond_1

    iget-object v2, p0, Lher/mod/DuotoneUI$GearSpinnerView;->wavePath:Landroid/graphics/Path;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lher/mod/DuotoneUI$GearSpinnerView;->gearPath:Landroid/graphics/Path;

    if-nez v2, :cond_2

    .line 203
    :cond_1
    iput v0, p0, Lher/mod/DuotoneUI$GearSpinnerView;->lastW:I

    .line 204
    iput v1, p0, Lher/mod/DuotoneUI$GearSpinnerView;->lastH:I

    .line 205
    invoke-static {v0, v1}, Lher/mod/DuotoneUI;->getCachedWavePath(II)Landroid/graphics/Path;

    move-result-object v2

    iput-object v2, p0, Lher/mod/DuotoneUI$GearSpinnerView;->wavePath:Landroid/graphics/Path;

    .line 206
    const/16 v2, 0xf

    invoke-static {v0, v1, v2}, Lher/mod/DuotoneUI;->getCachedGlyphPath(III)Landroid/graphics/Path;

    move-result-object v2

    iput-object v2, p0, Lher/mod/DuotoneUI$GearSpinnerView;->gearPath:Landroid/graphics/Path;

    .line 208
    :cond_2
    int-to-float v0, v0

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    .line 209
    int-to-float v1, v1

    mul-float/2addr v1, v2

    .line 210
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 211
    iget v2, p0, Lher/mod/DuotoneUI$GearSpinnerView;->angleDeg:F

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v3

    invoke-virtual {p1, v2, v0, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 212
    iget-object v2, p0, Lher/mod/DuotoneUI$GearSpinnerView;->wavePath:Landroid/graphics/Path;

    iget-object v3, p0, Lher/mod/DuotoneUI$GearSpinnerView;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 213
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 215
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 216
    iget v2, p0, Lher/mod/DuotoneUI$GearSpinnerView;->angleDeg:F

    invoke-virtual {p1, v2, v0, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 217
    iget-object v0, p0, Lher/mod/DuotoneUI$GearSpinnerView;->gearPath:Landroid/graphics/Path;

    iget-object v1, p0, Lher/mod/DuotoneUI$GearSpinnerView;->fgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 218
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 219
    return-void

    .line 201
    :cond_3
    :goto_0
    return-void
.end method

.method public setAngleDeg(F)V
    .locals 1

    .line 183
    const/high16 v0, 0x43b40000    # 360.0f

    rem-float/2addr p1, v0

    iput p1, p0, Lher/mod/DuotoneUI$GearSpinnerView;->angleDeg:F

    .line 184
    invoke-virtual {p0}, Lher/mod/DuotoneUI$GearSpinnerView;->invalidate()V

    .line 185
    return-void
.end method

.method public setColors(II)V
    .locals 1

    .line 177
    iget-object v0, p0, Lher/mod/DuotoneUI$GearSpinnerView;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 178
    iget-object p1, p0, Lher/mod/DuotoneUI$GearSpinnerView;->fgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 179
    invoke-virtual {p0}, Lher/mod/DuotoneUI$GearSpinnerView;->invalidate()V

    .line 180
    return-void
.end method

.method public spinSpring(F)V
    .locals 3

    .line 188
    invoke-virtual {p0}, Lher/mod/DuotoneUI$GearSpinnerView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 189
    :cond_0
    iget v0, p0, Lher/mod/DuotoneUI$GearSpinnerView;->angleDeg:F

    .line 190
    add-float/2addr p1, v0

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 191
    const-wide/16 v0, 0x21c

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 192
    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3f8ccccd    # 1.1f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 193
    new-instance v0, Lher/mod/DuotoneUI$GearSpinnerView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lher/mod/DuotoneUI$GearSpinnerView$$ExternalSyntheticLambda0;-><init>(Lher/mod/DuotoneUI$GearSpinnerView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 194
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 195
    return-void
.end method
