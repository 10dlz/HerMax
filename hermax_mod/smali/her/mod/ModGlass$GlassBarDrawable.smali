.class final Lher/mod/ModGlass$GlassBarDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "ModGlass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModGlass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GlassBarDrawable"
.end annotation


# instance fields
.field private animBottom:F

.field private animLeft:F

.field private animRight:F

.field private animTop:F

.field private final barRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final boundsRect:Landroid/graphics/RectF;

.field private final fillColor:I

.field private final fillPaint:Landroid/graphics/Paint;

.field private final pal:Lher/mod/ModPrefs$Palette;

.field private final pillBorderPaint:Landroid/graphics/Paint;

.field private final pillPaint:Landroid/graphics/Paint;

.field private final pillRect:Landroid/graphics/RectF;

.field private final radius:F

.field private final rimPaint:Landroid/graphics/Paint;

.field private final rimRect:Landroid/graphics/RectF;

.field private final sheenPaint:Landroid/graphics/Paint;

.field private final style:I


# direct methods
.method constructor <init>(Landroid/view/View;Lher/mod/ModPrefs$Palette;IIF)V
    .locals 2

    .line 241
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 230
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->fillPaint:Landroid/graphics/Paint;

    .line 231
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->sheenPaint:Landroid/graphics/Paint;

    .line 232
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->rimPaint:Landroid/graphics/Paint;

    .line 233
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->pillPaint:Landroid/graphics/Paint;

    .line 234
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->pillBorderPaint:Landroid/graphics/Paint;

    .line 235
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->boundsRect:Landroid/graphics/RectF;

    .line 236
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->rimRect:Landroid/graphics/RectF;

    .line 237
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->pillRect:Landroid/graphics/RectF;

    .line 239
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->animLeft:F

    iput v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->animRight:F

    const/4 v0, 0x0

    iput v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->animTop:F

    iput v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->animBottom:F

    .line 242
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->barRef:Ljava/lang/ref/WeakReference;

    .line 243
    iput-object p2, p0, Lher/mod/ModGlass$GlassBarDrawable;->pal:Lher/mod/ModPrefs$Palette;

    .line 244
    iput p3, p0, Lher/mod/ModGlass$GlassBarDrawable;->style:I

    .line 245
    iput p4, p0, Lher/mod/ModGlass$GlassBarDrawable;->fillColor:I

    .line 246
    iput p5, p0, Lher/mod/ModGlass$GlassBarDrawable;->radius:F

    .line 248
    iget-object p2, p0, Lher/mod/ModGlass$GlassBarDrawable;->fillPaint:Landroid/graphics/Paint;

    sget-object p5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 249
    iget-object p2, p0, Lher/mod/ModGlass$GlassBarDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 251
    iget-object p2, p0, Lher/mod/ModGlass$GlassBarDrawable;->sheenPaint:Landroid/graphics/Paint;

    sget-object p4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 253
    iget-object p2, p0, Lher/mod/ModGlass$GlassBarDrawable;->rimPaint:Landroid/graphics/Paint;

    sget-object p4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 254
    const/4 p2, 0x2

    if-ne p3, p2, :cond_1

    const p2, 0x3fa66666    # 1.3f

    goto :goto_1

    :cond_1
    const/high16 p2, 0x3f800000    # 1.0f

    .line 255
    :goto_1
    iget-object p3, p0, Lher/mod/ModGlass$GlassBarDrawable;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-static {p4, p2}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result p2

    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 257
    iget-object p2, p0, Lher/mod/ModGlass$GlassBarDrawable;->pillPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 258
    iget-object p2, p0, Lher/mod/ModGlass$GlassBarDrawable;->pillBorderPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 259
    iget-object p2, p0, Lher/mod/ModGlass$GlassBarDrawable;->pillBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const p3, 0x3f666666    # 0.9f

    invoke-static {p1, p3}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 260
    return-void
.end method

.method private drawAnimatedSelectionPill(Landroid/graphics/Canvas;)V
    .locals 11

    .line 310
    iget-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->barRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_0

    return-void

    .line 311
    :cond_0
    iget-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->barRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 312
    if-nez v0, :cond_1

    return-void

    .line 314
    :cond_1
    nop

    .line 315
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 316
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 317
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v3}, Landroid/view/View;->isSelected()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 318
    nop

    .line 319
    goto :goto_1

    .line 315
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v3, 0x0

    .line 322
    :goto_1
    if-eqz v3, :cond_13

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v2

    if-gtz v2, :cond_4

    goto/16 :goto_b

    .line 324
    :cond_4
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v2, v4}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v2

    .line 325
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v4

    .line 326
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v2

    .line 327
    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v6, v2

    .line 328
    invoke-virtual {p0}, Lher/mod/ModGlass$GlassBarDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    add-float/2addr v2, v4

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v7, v4

    invoke-static {v2, v7}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 329
    invoke-virtual {p0}, Lher/mod/ModGlass$GlassBarDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Rect;->bottom:I

    int-to-float v7, v7

    sub-float/2addr v7, v4

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v4

    invoke-static {v7, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 330
    cmpg-float v4, v6, v5

    if-lez v4, :cond_12

    cmpg-float v4, v3, v2

    if-gtz v4, :cond_5

    goto/16 :goto_a

    .line 332
    :cond_5
    nop

    .line 333
    iget v4, p0, Lher/mod/ModGlass$GlassBarDrawable;->animLeft:F

    const/4 v7, 0x0

    cmpg-float v4, v4, v7

    if-ltz v4, :cond_9

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_3

    .line 339
    :cond_6
    iget v4, p0, Lher/mod/ModGlass$GlassBarDrawable;->animLeft:F

    sub-float v4, v5, v4

    .line 340
    iget v8, p0, Lher/mod/ModGlass$GlassBarDrawable;->animRight:F

    sub-float v8, v6, v8

    .line 341
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const v10, 0x3f333333    # 0.7f

    cmpl-float v9, v9, v10

    if-gtz v9, :cond_8

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpl-float v9, v9, v10

    if-lez v9, :cond_7

    goto :goto_2

    .line 348
    :cond_7
    iput v5, p0, Lher/mod/ModGlass$GlassBarDrawable;->animLeft:F

    .line 349
    iput v6, p0, Lher/mod/ModGlass$GlassBarDrawable;->animRight:F

    .line 350
    iput v2, p0, Lher/mod/ModGlass$GlassBarDrawable;->animTop:F

    .line 351
    iput v3, p0, Lher/mod/ModGlass$GlassBarDrawable;->animBottom:F

    goto :goto_4

    .line 342
    :cond_8
    :goto_2
    iget v1, p0, Lher/mod/ModGlass$GlassBarDrawable;->animLeft:F

    const v5, 0x3e8f5c29    # 0.28f

    mul-float/2addr v4, v5

    add-float/2addr v1, v4

    iput v1, p0, Lher/mod/ModGlass$GlassBarDrawable;->animLeft:F

    .line 343
    iget v1, p0, Lher/mod/ModGlass$GlassBarDrawable;->animRight:F

    mul-float/2addr v8, v5

    add-float/2addr v1, v8

    iput v1, p0, Lher/mod/ModGlass$GlassBarDrawable;->animRight:F

    .line 344
    iget v1, p0, Lher/mod/ModGlass$GlassBarDrawable;->animTop:F

    iget v4, p0, Lher/mod/ModGlass$GlassBarDrawable;->animTop:F

    sub-float/2addr v2, v4

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v4

    add-float/2addr v1, v2

    iput v1, p0, Lher/mod/ModGlass$GlassBarDrawable;->animTop:F

    .line 345
    iget v1, p0, Lher/mod/ModGlass$GlassBarDrawable;->animBottom:F

    iget v2, p0, Lher/mod/ModGlass$GlassBarDrawable;->animBottom:F

    sub-float/2addr v3, v2

    mul-float/2addr v3, v4

    add-float/2addr v1, v3

    iput v1, p0, Lher/mod/ModGlass$GlassBarDrawable;->animBottom:F

    .line 346
    const/4 v1, 0x1

    goto :goto_4

    .line 334
    :cond_9
    :goto_3
    iput v5, p0, Lher/mod/ModGlass$GlassBarDrawable;->animLeft:F

    .line 335
    iput v6, p0, Lher/mod/ModGlass$GlassBarDrawable;->animRight:F

    .line 336
    iput v2, p0, Lher/mod/ModGlass$GlassBarDrawable;->animTop:F

    .line 337
    iput v3, p0, Lher/mod/ModGlass$GlassBarDrawable;->animBottom:F

    .line 355
    :goto_4
    iget-object v2, p0, Lher/mod/ModGlass$GlassBarDrawable;->pillRect:Landroid/graphics/RectF;

    iget v3, p0, Lher/mod/ModGlass$GlassBarDrawable;->animLeft:F

    iget v4, p0, Lher/mod/ModGlass$GlassBarDrawable;->animTop:F

    iget v5, p0, Lher/mod/ModGlass$GlassBarDrawable;->animRight:F

    iget v6, p0, Lher/mod/ModGlass$GlassBarDrawable;->animBottom:F

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 356
    iget v2, p0, Lher/mod/ModGlass$GlassBarDrawable;->animBottom:F

    iget v3, p0, Lher/mod/ModGlass$GlassBarDrawable;->animTop:F

    sub-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    iget v3, p0, Lher/mod/ModGlass$GlassBarDrawable;->radius:F

    cmpl-float v3, v3, v7

    if-lez v3, :cond_a

    iget v3, p0, Lher/mod/ModGlass$GlassBarDrawable;->radius:F

    const v4, 0x3f59999a    # 0.85f

    mul-float/2addr v3, v4

    goto :goto_5

    :cond_a
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v3, v4}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v3

    :goto_5
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 357
    iget-object v3, p0, Lher/mod/ModGlass$GlassBarDrawable;->pillPaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lher/mod/ModGlass$GlassBarDrawable;->pal:Lher/mod/ModPrefs$Palette;

    iget v4, v4, Lher/mod/ModPrefs$Palette;->accent:I

    iget v5, p0, Lher/mod/ModGlass$GlassBarDrawable;->style:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_c

    iget-object v5, p0, Lher/mod/ModGlass$GlassBarDrawable;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v5, v5, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v5, :cond_b

    const/16 v5, 0x40

    goto :goto_6

    :cond_b
    const/16 v5, 0x2e

    goto :goto_6

    :cond_c
    iget-object v5, p0, Lher/mod/ModGlass$GlassBarDrawable;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v5, v5, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v5, :cond_d

    const/16 v5, 0x2d

    goto :goto_6

    :cond_d
    const/16 v5, 0x20

    :goto_6
    invoke-static {v4, v5}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 358
    iget-object v3, p0, Lher/mod/ModGlass$GlassBarDrawable;->pillRect:Landroid/graphics/RectF;

    iget-object v4, p0, Lher/mod/ModGlass$GlassBarDrawable;->pillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 360
    iget-object v3, p0, Lher/mod/ModGlass$GlassBarDrawable;->pillBorderPaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lher/mod/ModGlass$GlassBarDrawable;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v4, v4, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v4, :cond_f

    .line 361
    iget v4, p0, Lher/mod/ModGlass$GlassBarDrawable;->style:I

    if-ne v4, v6, :cond_e

    const/16 v4, 0x2a

    goto :goto_7

    :cond_e
    const/16 v4, 0x18

    :goto_7
    const/4 v5, -0x1

    invoke-static {v5, v4}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v4

    goto :goto_9

    .line 362
    :cond_f
    iget-object v4, p0, Lher/mod/ModGlass$GlassBarDrawable;->pal:Lher/mod/ModPrefs$Palette;

    iget v4, v4, Lher/mod/ModPrefs$Palette;->accent:I

    iget v5, p0, Lher/mod/ModGlass$GlassBarDrawable;->style:I

    if-ne v5, v6, :cond_10

    const/16 v5, 0x46

    goto :goto_8

    :cond_10
    const/16 v5, 0x28

    :goto_8
    invoke-static {v4, v5}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v4

    .line 360
    :goto_9
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 363
    iget-object v3, p0, Lher/mod/ModGlass$GlassBarDrawable;->pillRect:Landroid/graphics/RectF;

    iget-object v4, p0, Lher/mod/ModGlass$GlassBarDrawable;->pillBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 365
    if-eqz v1, :cond_11

    .line 366
    invoke-virtual {v0}, Landroid/view/ViewGroup;->postInvalidateOnAnimation()V

    .line 368
    :cond_11
    return-void

    .line 330
    :cond_12
    :goto_a
    return-void

    .line 322
    :cond_13
    :goto_b
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 17

    .line 264
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Lher/mod/ModGlass$GlassBarDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 265
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-lez v3, :cond_c

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-gtz v3, :cond_0

    goto/16 :goto_8

    .line 267
    :cond_0
    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->boundsRect:Landroid/graphics/RectF;

    invoke-virtual {v3, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 268
    iget v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->radius:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_1

    .line 269
    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->boundsRect:Landroid/graphics/RectF;

    iget v5, v0, Lher/mod/ModGlass$GlassBarDrawable;->radius:F

    iget v6, v0, Lher/mod/ModGlass$GlassBarDrawable;->radius:F

    iget-object v7, v0, Lher/mod/ModGlass$GlassBarDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 271
    :cond_1
    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->boundsRect:Landroid/graphics/RectF;

    iget-object v5, v0, Lher/mod/ModGlass$GlassBarDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 275
    :goto_0
    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v3, v3, Lher/mod/ModPrefs$Palette;->dark:Z

    const/4 v5, 0x2

    if-eqz v3, :cond_3

    .line 276
    iget v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->style:I

    if-ne v3, v5, :cond_2

    const v3, 0x26ffffff

    goto :goto_1

    :cond_2
    const v3, 0x16ffffff

    goto :goto_1

    .line 277
    :cond_3
    iget v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->style:I

    if-ne v3, v5, :cond_4

    const v3, 0x72ffffff

    goto :goto_1

    :cond_4
    const v3, 0x45ffffff    # 8191.9995f

    .line 278
    :goto_1
    iget-object v6, v0, Lher/mod/ModGlass$GlassBarDrawable;->pal:Lher/mod/ModPrefs$Palette;

    iget v6, v6, Lher/mod/ModPrefs$Palette;->accent:I

    iget v7, v0, Lher/mod/ModGlass$GlassBarDrawable;->style:I

    if-ne v7, v5, :cond_5

    const/16 v7, 0x16

    goto :goto_2

    :cond_5
    const/16 v7, 0xc

    :goto_2
    invoke-static {v6, v7}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v6

    .line 279
    iget-object v7, v0, Lher/mod/ModGlass$GlassBarDrawable;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v7, v7, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v7, :cond_6

    const/high16 v7, 0x18000000

    goto :goto_3

    :cond_6
    const/high16 v7, 0x10000000

    .line 280
    :goto_3
    iget-object v8, v0, Lher/mod/ModGlass$GlassBarDrawable;->sheenPaint:Landroid/graphics/Paint;

    new-instance v15, Landroid/graphics/LinearGradient;

    iget v9, v2, Landroid/graphics/Rect;->top:I

    int-to-float v11, v9

    .line 281
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v9

    int-to-float v9, v9

    const v10, 0x3e4ccccd    # 0.2f

    mul-float v12, v9, v10

    iget v9, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v13, v9

    filled-new-array {v3, v6, v7}, [I

    move-result-object v14

    const/4 v3, 0x3

    new-array v3, v3, [F

    fill-array-data v3, :array_0

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    move-object v9, v15

    move-object v6, v15

    move-object v15, v3

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 280
    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 286
    iget v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->radius:F

    cmpl-float v3, v3, v4

    if-lez v3, :cond_7

    .line 287
    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->boundsRect:Landroid/graphics/RectF;

    iget v6, v0, Lher/mod/ModGlass$GlassBarDrawable;->radius:F

    iget v7, v0, Lher/mod/ModGlass$GlassBarDrawable;->radius:F

    iget-object v8, v0, Lher/mod/ModGlass$GlassBarDrawable;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6, v7, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_4

    .line 289
    :cond_7
    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->boundsRect:Landroid/graphics/RectF;

    iget-object v6, v0, Lher/mod/ModGlass$GlassBarDrawable;->sheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 293
    :goto_4
    invoke-direct/range {p0 .. p1}, Lher/mod/ModGlass$GlassBarDrawable;->drawAnimatedSelectionPill(Landroid/graphics/Canvas;)V

    .line 296
    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v3, v3, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v3, :cond_9

    iget v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->style:I

    if-ne v3, v5, :cond_8

    const v3, 0x55ffffff    # 3.518437E13f

    goto :goto_5

    :cond_8
    const v3, 0x33ffffff

    goto :goto_5

    :cond_9
    const v3, -0x33000001    # -1.3421772E8f

    :goto_5
    move v10, v3

    .line 297
    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->pal:Lher/mod/ModPrefs$Palette;

    iget-boolean v3, v3, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v3, :cond_a

    const v3, 0x18ffffff

    goto :goto_6

    :cond_a
    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->pal:Lher/mod/ModPrefs$Palette;

    iget v3, v3, Lher/mod/ModPrefs$Palette;->accent:I

    const/16 v5, 0x37

    invoke-static {v3, v5}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v3

    :goto_6
    move v11, v3

    .line 298
    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->rimPaint:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/LinearGradient;

    iget v5, v2, Landroid/graphics/Rect;->top:I

    int-to-float v7, v5

    iget v5, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v9, v5

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v5, v13

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 300
    iget v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->radius:F

    cmpl-float v3, v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    if-lez v3, :cond_b

    .line 301
    iget-object v3, v0, Lher/mod/ModGlass$GlassBarDrawable;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v3

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v3, v5

    .line 302
    iget-object v5, v0, Lher/mod/ModGlass$GlassBarDrawable;->rimRect:Landroid/graphics/RectF;

    iget v6, v2, Landroid/graphics/Rect;->left:I

    int-to-float v6, v6

    add-float/2addr v6, v3

    iget v7, v2, Landroid/graphics/Rect;->top:I

    int-to-float v7, v7

    add-float/2addr v7, v3

    iget v8, v2, Landroid/graphics/Rect;->right:I

    int-to-float v8, v8

    sub-float/2addr v8, v3

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v2, v2

    sub-float/2addr v2, v3

    invoke-virtual {v5, v6, v7, v8, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 303
    iget-object v2, v0, Lher/mod/ModGlass$GlassBarDrawable;->rimRect:Landroid/graphics/RectF;

    iget v5, v0, Lher/mod/ModGlass$GlassBarDrawable;->radius:F

    sub-float/2addr v5, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget v6, v0, Lher/mod/ModGlass$GlassBarDrawable;->radius:F

    sub-float/2addr v6, v3

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget-object v4, v0, Lher/mod/ModGlass$GlassBarDrawable;->rimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 304
    goto :goto_7

    .line 305
    :cond_b
    iget v3, v2, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v5, v2, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    add-float/2addr v5, v4

    iget v6, v2, Landroid/graphics/Rect;->right:I

    int-to-float v6, v6

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    add-float v7, v2, v4

    iget-object v8, v0, Lher/mod/ModGlass$GlassBarDrawable;->rimPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v3

    move v3, v5

    move v4, v6

    move v5, v7

    move-object v6, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 307
    :goto_7
    return-void

    .line 265
    :cond_c
    :goto_8
    return-void

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getOpacity()I
    .locals 1

    .line 372
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 370
    iget-object v0, p0, Lher/mod/ModGlass$GlassBarDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 371
    return-void
.end method
