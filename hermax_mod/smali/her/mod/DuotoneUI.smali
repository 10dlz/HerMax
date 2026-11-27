.class public final Lher/mod/DuotoneUI;
.super Ljava/lang/Object;
.source "DuotoneUI.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/DuotoneUI$ScallopedDrawable;,
        Lher/mod/DuotoneUI$GearSpinnerView;
    }
.end annotation


# static fields
.field public static final GLYPH_BACK:I = 0x8

.field public static final GLYPH_CROWN:I = 0xe

.field public static final GLYPH_FLAME:I = 0x4

.field public static final GLYPH_FONT:I = 0x6

.field public static final GLYPH_GEAR:I = 0xf

.field public static final GLYPH_HEART:I = 0xc

.field public static final GLYPH_HERMAX:I = 0x0

.field public static final GLYPH_NOTE:I = 0x1

.field public static final GLYPH_PALETTE:I = 0x5

.field public static final GLYPH_PAUSE:I = 0x3

.field public static final GLYPH_PLAY:I = 0x2

.field public static final GLYPH_RESET:I = 0x11

.field public static final GLYPH_SHIELD:I = 0x7

.field public static final GLYPH_SPARK:I = 0xb

.field public static final GLYPH_VERIFIED:I = 0xd

.field public static final GLYPH_VINYL:I = 0x9

.field public static final GLYPH_VPN:I = 0x10

.field public static final GLYPH_WAVE:I = 0xa

.field private static final PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Path;",
            ">;"
        }
    .end annotation
.end field

.field private static final UNIT_WAVE_X:[F

.field private static final UNIT_WAVE_Y:[F

.field private static final WAVE_STEPS:I = 0x48


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 53
    const/16 v0, 0x49

    new-array v1, v0, [F

    sput-object v1, Lher/mod/DuotoneUI;->UNIT_WAVE_X:[F

    .line 54
    new-array v0, v0, [F

    sput-object v0, Lher/mod/DuotoneUI;->UNIT_WAVE_Y:[F

    .line 55
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/DuotoneUI;->PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 58
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x48

    if-gt v0, v1, :cond_0

    .line 59
    const-wide v1, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v3, v0

    mul-double/2addr v3, v1

    const-wide/high16 v1, 0x4052000000000000L    # 72.0

    div-double/2addr v3, v1

    .line 60
    const-wide/high16 v1, 0x4024000000000000L    # 10.0

    mul-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    const-wide v5, 0x3faa9fbe76c8b439L    # 0.052

    mul-double/2addr v1, v5

    const-wide v5, 0x3fdc7ae147ae147bL    # 0.445

    add-double/2addr v1, v5

    .line 61
    sget-object v5, Lher/mod/DuotoneUI;->UNIT_WAVE_X:[F

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    mul-double/2addr v6, v1

    double-to-float v6, v6

    aput v6, v5, v0

    .line 62
    sget-object v5, Lher/mod/DuotoneUI;->UNIT_WAVE_Y:[F

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    mul-double/2addr v1, v3

    double-to-float v1, v1

    aput v1, v5, v0

    .line 58
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 64
    :cond_0
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachPressSpring(Landroid/view/View;)V
    .locals 1

    .line 107
    if-nez p0, :cond_0

    return-void

    .line 108
    :cond_0
    new-instance v0, Lher/mod/DuotoneUI$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lher/mod/DuotoneUI$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 122
    return-void
.end method

.method public static buildCheckPath(Landroid/graphics/Path;FFF)V
    .locals 5

    .line 471
    invoke-virtual {p0}, Landroid/graphics/Path;->reset()V

    .line 472
    const v0, 0x3f147ae1    # 0.58f

    mul-float/2addr v0, p3

    sub-float v1, p1, v0

    const v2, 0x3d23d70a    # 0.04f

    mul-float/2addr v2, p3

    add-float/2addr v2, p2

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 473
    const v1, 0x3e23d70a    # 0.16f

    mul-float/2addr v1, p3

    sub-float v1, p1, v1

    const v2, 0x3ef5c28f    # 0.48f

    mul-float/2addr v2, p3

    add-float/2addr v2, p2

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 474
    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, p3

    add-float/2addr v2, p1

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, p3

    sub-float v4, p2, v3

    invoke-virtual {p0, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 475
    const v2, 0x3ee147ae    # 0.44f

    mul-float/2addr v2, p3

    add-float/2addr v2, p1

    sub-float v0, p2, v0

    invoke-virtual {p0, v2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 476
    const v0, 0x3e0f5c29    # 0.14f

    mul-float/2addr p3, v0

    add-float v0, p2, p3

    invoke-virtual {p0, v1, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 477
    sub-float/2addr p1, v3

    sub-float/2addr p2, p3

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 478
    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    .line 479
    return-void
.end method

.method public static buildCrownPath(Landroid/graphics/Path;FFF)V
    .locals 7

    .line 482
    invoke-virtual {p0}, Landroid/graphics/Path;->reset()V

    .line 483
    const v0, 0x3f3851ec    # 0.72f

    mul-float/2addr v0, p3

    sub-float v1, p1, v0

    const v2, 0x3f0a3d71    # 0.54f

    mul-float/2addr v2, p3

    add-float/2addr v2, p2

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 484
    const v1, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, p3

    sub-float v3, p1, v1

    const v4, 0x3eae147b    # 0.34f

    mul-float/2addr v4, p3

    sub-float v4, p2, v4

    invoke-virtual {p0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 485
    const v3, 0x3ea3d70a    # 0.32f

    mul-float/2addr v3, p3

    sub-float v5, p1, v3

    const v6, 0x3d75c28f    # 0.06f

    mul-float/2addr v6, p3

    add-float/2addr v6, p2

    invoke-virtual {p0, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 486
    const v5, 0x3f23d70a    # 0.64f

    mul-float/2addr p3, v5

    sub-float/2addr p2, p3

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 487
    add-float/2addr v3, p1

    invoke-virtual {p0, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 488
    add-float/2addr v1, p1

    invoke-virtual {p0, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 489
    add-float/2addr p1, v0

    invoke-virtual {p0, p1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 490
    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    .line 491
    return-void
.end method

.method public static buildFlamePath(Landroid/graphics/Path;FFF)V
    .locals 13

    .line 494
    move-object v7, p0

    move v8, p1

    invoke-virtual {p0}, Landroid/graphics/Path;->reset()V

    .line 495
    const v0, 0x3da3d70a    # 0.08f

    mul-float v0, v0, p3

    add-float v9, v8, v0

    const v0, 0x3f6b851f    # 0.92f

    mul-float v0, v0, p3

    sub-float v10, p2, v0

    invoke-virtual {p0, v9, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 496
    const v0, 0x3f2e147b    # 0.68f

    mul-float v11, p3, v0

    add-float v1, v8, v11

    const v0, 0x3eb33333    # 0.35f

    mul-float v0, v0, p3

    sub-float v2, p2, v0

    const v3, 0x3f4ccccd    # 0.8f

    mul-float v12, p3, v3

    add-float v3, v8, v12

    add-float v4, p2, v0

    const v0, 0x3e8f5c29    # 0.28f

    mul-float v0, v0, p3

    add-float v5, v8, v0

    const v0, 0x3f47ae14    # 0.78f

    mul-float v0, v0, p3

    add-float v6, p2, v0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 497
    const v0, 0x3f70a3d7    # 0.94f

    mul-float v0, v0, p3

    add-float/2addr v0, p2

    const v1, 0x3ea3d70a    # 0.32f

    mul-float v1, v1, p3

    sub-float v1, v8, v1

    const v2, 0x3f428f5c    # 0.76f

    mul-float v2, v2, p3

    add-float/2addr v2, p2

    invoke-virtual {p0, p1, v0, v1, v2}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 498
    sub-float v1, v8, v12

    const v0, 0x3ed70a3d    # 0.42f

    mul-float v12, p3, v0

    add-float v2, p2, v12

    sub-float v3, v8, v11

    const v0, 0x3e23d70a    # 0.16f

    mul-float v0, v0, p3

    sub-float v4, p2, v0

    const v0, 0x3e75c28f    # 0.24f

    mul-float v0, v0, p3

    sub-float v5, v8, v0

    const v0, 0x3ee66666    # 0.45f

    mul-float v0, v0, p3

    sub-float v6, p2, v0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 499
    const v0, 0x3e99999a    # 0.3f

    mul-float v0, v0, p3

    sub-float v0, v8, v0

    const v1, 0x3e0f5c29    # 0.14f

    mul-float v1, v1, p3

    sub-float v2, p2, v1

    const v3, 0x3d75c28f    # 0.06f

    mul-float v3, v3, p3

    sub-float v4, v8, v3

    const v5, 0x3e4ccccd    # 0.2f

    mul-float v5, v5, p3

    sub-float v5, p2, v5

    invoke-virtual {p0, v0, v2, v4, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 500
    add-float/2addr v1, v8

    sub-float v2, p2, v12

    add-float/2addr v3, v8

    const v0, 0x3f3851ec    # 0.72f

    mul-float v0, v0, p3

    sub-float v4, p2, v0

    move-object v0, p0

    move v5, v9

    move v6, v10

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 501
    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    .line 502
    return-void
.end method

.method public static clearDrawableCaches()V
    .locals 1

    .line 69
    sget-object v0, Lher/mod/DuotoneUI;->PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 70
    return-void
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 0

    .line 73
    if-nez p0, :cond_0

    const/high16 p0, 0x40400000    # 3.0f

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 74
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 75
    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static dpf(Landroid/content/Context;F)F
    .locals 0

    .line 79
    if-nez p0, :cond_0

    const/high16 p0, 0x40400000    # 3.0f

    mul-float/2addr p1, p0

    return p1

    .line 80
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method public static flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 84
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 85
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 86
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 87
    invoke-static {p0, p2}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 88
    return-object v0
.end method

.method public static getCachedGlyphPath(III)Landroid/graphics/Path;
    .locals 25

    .line 321
    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "G:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 322
    sget-object v4, Lher/mod/DuotoneUI;->PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Path;

    .line 323
    if-eqz v4, :cond_0

    return-object v4

    .line 325
    :cond_0
    sget-object v4, Lher/mod/DuotoneUI;->PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v4

    const/16 v5, 0x60

    if-le v4, v5, :cond_1

    sget-object v4, Lher/mod/DuotoneUI;->PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 326
    :cond_1
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    .line 327
    int-to-float v5, v0

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v12, v5, v6

    .line 328
    int-to-float v5, v1

    mul-float/2addr v5, v6

    .line 329
    invoke-static/range {p0 .. p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3e6b851f    # 0.23f

    mul-float/2addr v0, v1

    .line 331
    const v1, 0x3df5c28f    # 0.12f

    const v7, 0x3f47ae14    # 0.78f

    const v8, 0x3e8f5c29    # 0.28f

    const v9, 0x3f6147ae    # 0.88f

    const v10, 0x3ed70a3d    # 0.42f

    const v11, 0x3f0ccccd    # 0.55f

    const v13, 0x3e75c28f    # 0.24f

    const v14, 0x3da3d70a    # 0.08f

    const v15, 0x3f59999a    # 0.85f

    const v16, 0x3e99999a    # 0.3f

    const v17, 0x3ee66666    # 0.45f

    const v18, 0x3f666666    # 0.9f

    const v19, 0x3dcccccd    # 0.1f

    const v20, 0x3f266666    # 0.65f

    const v21, 0x3ef5c28f    # 0.48f

    const v22, 0x3f2e147b    # 0.68f

    const v23, 0x3eae147b    # 0.34f

    const v24, 0x3f3851ec    # 0.72f

    packed-switch v2, :pswitch_data_0

    .line 458
    mul-float v16, v16, v0

    .line 459
    mul-float v6, v6, v16

    .line 460
    new-instance v1, Landroid/graphics/RectF;

    mul-float v22, v22, v0

    sub-float v2, v12, v22

    mul-float v0, v0, v24

    sub-float v7, v5, v0

    add-float v8, v2, v16

    add-float/2addr v0, v5

    invoke-direct {v1, v2, v7, v8, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v8, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v1, v6, v6, v8}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 461
    new-instance v1, Landroid/graphics/RectF;

    add-float v12, v12, v22

    sub-float v8, v12, v16

    invoke-direct {v1, v8, v7, v12, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v1, v6, v6, v0}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 462
    new-instance v0, Landroid/graphics/RectF;

    mul-float v16, v16, v21

    sub-float v1, v5, v16

    add-float v5, v5, v16

    invoke-direct {v0, v2, v1, v12, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v0, v6, v6, v1}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 463
    goto/16 :goto_2

    .line 450
    :pswitch_0
    sget-object v1, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v4, v1}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 451
    mul-float/2addr v7, v0

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v12, v5, v7, v1}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 452
    mul-float/2addr v0, v10

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v12, v5, v0, v1}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 453
    goto/16 :goto_2

    .line 386
    :pswitch_1
    sget-object v1, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v4, v1}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 387
    nop

    .line 388
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x30

    if-ge v1, v2, :cond_3

    .line 389
    const-wide v6, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v9, v1

    mul-double/2addr v9, v6

    const-wide/high16 v6, 0x4048000000000000L    # 48.0

    div-double/2addr v9, v6

    .line 390
    float-to-double v6, v0

    const/4 v2, 0x6

    int-to-double v13, v2

    mul-double/2addr v13, v9

    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    const-wide v15, 0x3fc70a3d70a3d70aL    # 0.18

    mul-double/2addr v13, v15

    const-wide v15, 0x3fe7ae147ae147aeL    # 0.74

    add-double/2addr v13, v15

    mul-double/2addr v6, v13

    .line 391
    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    mul-double/2addr v13, v6

    double-to-float v2, v13

    add-float/2addr v2, v12

    .line 392
    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    mul-double/2addr v6, v9

    double-to-float v6, v6

    add-float/2addr v6, v5

    .line 393
    if-nez v1, :cond_2

    invoke-virtual {v4, v2, v6}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    .line 394
    :cond_2
    invoke-virtual {v4, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 388
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 396
    :cond_3
    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 397
    mul-float/2addr v0, v8

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v12, v5, v0, v1}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 398
    goto/16 :goto_2

    .line 382
    :pswitch_2
    invoke-static {v4, v12, v5, v0}, Lher/mod/DuotoneUI;->buildCrownPath(Landroid/graphics/Path;FFF)V

    .line 383
    goto/16 :goto_2

    .line 378
    :pswitch_3
    invoke-static {v4, v12, v5, v0}, Lher/mod/DuotoneUI;->buildCheckPath(Landroid/graphics/Path;FFF)V

    .line 379
    goto/16 :goto_2

    .line 371
    :pswitch_4
    const v2, 0x3f428f5c    # 0.76f

    mul-float/2addr v2, v0

    add-float/2addr v2, v5

    invoke-virtual {v4, v12, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 372
    const v6, 0x3f933333    # 1.15f

    mul-float v13, v0, v6

    sub-float v6, v12, v13

    mul-float/2addr v1, v0

    add-float/2addr v1, v5

    mul-float v18, v18, v0

    sub-float v8, v12, v18

    mul-float/2addr v9, v0

    sub-float v14, v5, v9

    mul-float v0, v0, v23

    sub-float v11, v5, v0

    move-object v5, v4

    move v7, v1

    move v9, v14

    move v10, v12

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 373
    add-float v6, v12, v18

    add-float v8, v12, v13

    move v7, v14

    move v9, v1

    move v11, v2

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 374
    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 375
    goto/16 :goto_2

    .line 361
    :pswitch_5
    mul-float v18, v18, v0

    .line 362
    sub-float v2, v5, v18

    invoke-virtual {v4, v12, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 363
    mul-float/2addr v0, v1

    add-float v1, v12, v0

    sub-float v6, v5, v0

    add-float v7, v12, v18

    invoke-virtual {v4, v1, v6, v7, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 364
    add-float v7, v5, v0

    add-float v8, v5, v18

    invoke-virtual {v4, v1, v7, v12, v8}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 365
    sub-float v0, v12, v0

    sub-float v1, v12, v18

    invoke-virtual {v4, v0, v7, v1, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 366
    invoke-virtual {v4, v0, v6, v12, v2}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 367
    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 368
    goto/16 :goto_2

    .line 353
    :pswitch_6
    mul-float v16, v16, v0

    .line 354
    mul-float v6, v6, v16

    .line 355
    new-instance v1, Landroid/graphics/RectF;

    mul-float/2addr v7, v0

    sub-float v2, v12, v7

    mul-float v23, v23, v0

    sub-float v8, v5, v23

    add-float v9, v2, v16

    add-float v10, v5, v23

    invoke-direct {v1, v2, v8, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v1, v6, v6, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 356
    new-instance v1, Landroid/graphics/RectF;

    sub-float v2, v12, v6

    const v8, 0x3f4ccccd    # 0.8f

    mul-float/2addr v8, v0

    sub-float v9, v5, v8

    add-float v10, v12, v6

    add-float/2addr v8, v5

    invoke-direct {v1, v2, v9, v10, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v1, v6, v6, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 357
    new-instance v1, Landroid/graphics/RectF;

    add-float/2addr v12, v7

    sub-float v2, v12, v16

    const v7, 0x3f051eb8    # 0.52f

    mul-float/2addr v0, v7

    sub-float v7, v5, v0

    add-float/2addr v5, v0

    invoke-direct {v1, v2, v7, v12, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v1, v6, v6, v0}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 358
    goto/16 :goto_2

    .line 347
    :pswitch_7
    sget-object v1, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v4, v1}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 348
    const v1, 0x3f5c28f6    # 0.86f

    mul-float/2addr v1, v0

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v12, v5, v1, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 349
    mul-float/2addr v0, v8

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v12, v5, v0, v1}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 350
    goto/16 :goto_2

    .line 443
    :pswitch_8
    mul-float/2addr v11, v0

    sub-float v1, v12, v11

    invoke-virtual {v4, v1, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 444
    const v1, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v0

    add-float/2addr v12, v1

    mul-float v0, v0, v20

    sub-float v1, v5, v0

    invoke-virtual {v4, v12, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 445
    add-float/2addr v5, v0

    invoke-virtual {v4, v12, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 446
    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 447
    goto/16 :goto_2

    .line 435
    :pswitch_9
    mul-float/2addr v15, v0

    sub-float v1, v5, v15

    invoke-virtual {v4, v12, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 436
    mul-float v24, v24, v0

    add-float v1, v12, v24

    mul-float v21, v21, v0

    sub-float v2, v5, v21

    invoke-virtual {v4, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 437
    const v1, 0x3f333333    # 0.7f

    mul-float/2addr v1, v0

    add-float v6, v12, v1

    mul-float/2addr v10, v0

    add-float/2addr v10, v5

    mul-float/2addr v0, v9

    add-float/2addr v5, v0

    invoke-virtual {v4, v6, v10, v12, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 438
    sub-float v0, v12, v1

    sub-float v12, v12, v24

    invoke-virtual {v4, v0, v10, v12, v2}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 439
    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 440
    goto/16 :goto_2

    .line 428
    :pswitch_a
    mul-float/2addr v13, v0

    .line 429
    new-instance v1, Landroid/graphics/RectF;

    const v2, 0x3f3d70a4    # 0.74f

    mul-float/2addr v2, v0

    sub-float v7, v12, v2

    mul-float v20, v20, v0

    sub-float v8, v5, v20

    add-float/2addr v2, v12

    add-float v9, v8, v13

    invoke-direct {v1, v7, v8, v2, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float/2addr v6, v13

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v1, v6, v6, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 430
    new-instance v1, Landroid/graphics/RectF;

    mul-float/2addr v13, v11

    sub-float v2, v12, v13

    add-float/2addr v12, v13

    mul-float v0, v0, v24

    add-float/2addr v5, v0

    invoke-direct {v1, v2, v8, v12, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v1, v6, v6, v0}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 431
    goto/16 :goto_2

    .line 420
    :pswitch_b
    const v1, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, v0

    .line 421
    new-instance v2, Landroid/graphics/RectF;

    mul-float v24, v24, v0

    sub-float v6, v12, v24

    sub-float v7, v5, v24

    mul-float/2addr v0, v14

    sub-float v8, v12, v0

    sub-float v9, v5, v0

    invoke-direct {v2, v6, v7, v8, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v10, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v2, v1, v1, v10}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 422
    new-instance v2, Landroid/graphics/RectF;

    add-float v10, v12, v0

    add-float v12, v12, v24

    invoke-direct {v2, v10, v7, v12, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v2, v1, v1, v7}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 423
    new-instance v2, Landroid/graphics/RectF;

    add-float/2addr v0, v5

    add-float v5, v5, v24

    invoke-direct {v2, v6, v0, v8, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v2, v1, v1, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 424
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v10, v0, v12, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v1, v0}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 425
    goto/16 :goto_2

    .line 416
    :pswitch_c
    const v1, 0x3f866666    # 1.05f

    mul-float/2addr v0, v1

    invoke-static {v4, v12, v5, v0}, Lher/mod/DuotoneUI;->buildFlamePath(Landroid/graphics/Path;FFF)V

    .line 417
    goto/16 :goto_2

    .line 409
    :pswitch_d
    mul-float v23, v23, v0

    .line 410
    mul-float/2addr v13, v0

    .line 411
    new-instance v1, Landroid/graphics/RectF;

    sub-float v2, v12, v13

    sub-float v6, v2, v23

    const v7, 0x3f1eb852    # 0.62f

    mul-float/2addr v0, v7

    sub-float v7, v5, v0

    add-float/2addr v5, v0

    invoke-direct {v1, v6, v7, v2, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v0, v23, v17

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v1, v0, v0, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 412
    new-instance v1, Landroid/graphics/RectF;

    add-float/2addr v12, v13

    add-float v2, v12, v23

    invoke-direct {v1, v12, v7, v2, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v1, v0, v0, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 413
    goto/16 :goto_2

    .line 401
    :pswitch_e
    mul-float v19, v19, v0

    add-float v12, v12, v19

    .line 402
    const v1, 0x3f147ae1    # 0.58f

    mul-float/2addr v1, v0

    sub-float v1, v12, v1

    mul-float v22, v22, v0

    sub-float v2, v5, v22

    invoke-virtual {v4, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 403
    const v2, 0x3f28f5c3    # 0.66f

    mul-float/2addr v0, v2

    add-float/2addr v12, v0

    invoke-virtual {v4, v12, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 404
    add-float v5, v5, v22

    invoke-virtual {v4, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 405
    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 406
    goto :goto_2

    .line 333
    :pswitch_f
    const v1, 0x3e6147ae    # 0.22f

    mul-float/2addr v1, v0

    .line 334
    const v2, 0x3ee147ae    # 0.44f

    mul-float/2addr v2, v0

    .line 335
    mul-float v23, v23, v0

    .line 336
    new-instance v7, Landroid/graphics/RectF;

    mul-float v20, v20, v0

    sub-float v8, v12, v20

    mul-float v9, v0, v19

    add-float/2addr v9, v5

    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v2, v10

    add-float/2addr v2, v8

    mul-float v23, v23, v10

    add-float v10, v9, v23

    invoke-direct {v7, v8, v9, v2, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 337
    sget-object v8, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v7, v8}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 338
    nop

    .line 339
    new-instance v7, Landroid/graphics/RectF;

    sub-float v8, v2, v1

    mul-float v18, v18, v0

    sub-float v9, v5, v18

    mul-float v21, v21, v0

    add-float v10, v5, v21

    invoke-direct {v7, v8, v9, v2, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float v10, v1, v17

    sget-object v11, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v7, v10, v10, v11}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 340
    invoke-virtual {v4, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 341
    mul-float/2addr v15, v0

    add-float/2addr v15, v12

    mul-float v22, v22, v0

    sub-float v7, v5, v22

    mul-float v24, v24, v0

    add-float v8, v12, v24

    mul-float/2addr v14, v0

    sub-float v9, v5, v14

    invoke-virtual {v4, v15, v7, v8, v9}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 342
    mul-float v17, v17, v0

    add-float v12, v12, v17

    sub-float v7, v5, v17

    mul-float v1, v1, v19

    sub-float/2addr v2, v1

    mul-float/2addr v0, v6

    sub-float/2addr v5, v0

    invoke-virtual {v4, v12, v7, v2, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 343
    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 344
    nop

    .line 466
    :goto_2
    sget-object v0, Lher/mod/DuotoneUI;->PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 467
    return-object v4

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_9
        :pswitch_0
    .end packed-switch
.end method

.method public static getCachedWavePath(II)Landroid/graphics/Path;
    .locals 6

    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "W:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 301
    sget-object v1, Lher/mod/DuotoneUI;->PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Path;

    .line 302
    if-eqz v1, :cond_0

    return-object v1

    .line 304
    :cond_0
    sget-object v1, Lher/mod/DuotoneUI;->PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    const/16 v2, 0x60

    if-le v1, v2, :cond_1

    sget-object v1, Lher/mod/DuotoneUI;->PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 305
    :cond_1
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 306
    int-to-float v2, p0

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    .line 307
    int-to-float v4, p1

    mul-float/2addr v4, v3

    .line 308
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    int-to-float p0, p0

    .line 309
    const/4 p1, 0x0

    :goto_0
    const/16 v3, 0x48

    if-gt p1, v3, :cond_3

    .line 310
    sget-object v3, Lher/mod/DuotoneUI;->UNIT_WAVE_X:[F

    aget v3, v3, p1

    mul-float/2addr v3, p0

    add-float/2addr v3, v2

    .line 311
    sget-object v5, Lher/mod/DuotoneUI;->UNIT_WAVE_Y:[F

    aget v5, v5, p1

    mul-float/2addr v5, p0

    add-float/2addr v5, v4

    .line 312
    if-nez p1, :cond_2

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    .line 313
    :cond_2
    invoke-virtual {v1, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 309
    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 315
    :cond_3
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 316
    sget-object p0, Lher/mod/DuotoneUI;->PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 317
    return-object v1
.end method

.method static synthetic lambda$attachPressSpring$0(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 109
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 110
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 111
    if-nez p1, :cond_1

    .line 112
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 113
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const p1, 0x3f770a3d    # 0.965f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v2, 0x5a

    invoke-virtual {p0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 114
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 115
    :cond_1
    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    .line 116
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 117
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v2, 0xdc

    invoke-virtual {p0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/OvershootInterpolator;

    const v0, 0x3fa66666    # 1.3f

    invoke-direct {p1, v0}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 118
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 120
    :cond_3
    :goto_0
    return v1
.end method

.method static synthetic lambda$updateFlatSwitch$1(Landroid/widget/FrameLayout$LayoutParams;IIIILandroid/view/View;Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 638
    invoke-virtual {p6}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Ljava/lang/Float;

    invoke-virtual {p6}, Ljava/lang/Float;->floatValue()F

    move-result p6

    .line 639
    int-to-float v0, p1

    sub-int/2addr p2, p1

    int-to-float p1, p2

    mul-float/2addr p1, p6

    add-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 640
    iget p1, p0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput p1, p0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 641
    int-to-float p1, p3

    sub-int/2addr p4, p3

    int-to-float p2, p4

    mul-float/2addr p2, p6

    add-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 642
    invoke-virtual {p5, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 643
    return-void
.end method

.method public static makeCubeBlock(Landroid/content/Context;IIIF)Landroid/view/View;
    .locals 2

    .line 505
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 506
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 507
    if-gez p2, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p2, p2

    invoke-static {p0, p2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p2

    :goto_0
    int-to-float p3, p3

    .line 508
    invoke-static {p0, p3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-direct {v1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 509
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 510
    invoke-static {p0, p1, p4}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 511
    return-object v0
.end method

.method public static makeFlatSwitch(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Z)Landroid/widget/FrameLayout;
    .locals 4

    .line 598
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 599
    const/high16 v1, 0x42500000    # 52.0f

    invoke-static {p0, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 600
    const/high16 v2, 0x41f00000    # 30.0f

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 601
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 602
    if-eqz p2, :cond_0

    iget v1, p1, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_0

    :cond_0
    iget v1, p1, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_0
    invoke-static {p0, v1}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 604
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 605
    if-eqz p2, :cond_1

    const/high16 v2, 0x41b00000    # 22.0f

    goto :goto_1

    :cond_1
    const/high16 v2, 0x41800000    # 16.0f

    :goto_1
    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 606
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 607
    const v2, 0x800013

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 608
    if-eqz p2, :cond_2

    const/high16 v2, 0x41d00000    # 26.0f

    goto :goto_2

    :cond_2
    const/high16 v2, 0x40c00000    # 6.0f

    :goto_2
    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 609
    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 610
    if-eqz p2, :cond_3

    iget p1, p1, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_3

    :cond_3
    iget p1, p1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_3
    invoke-static {p0, p1}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 611
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 612
    return-object v0
.end method

.method public static makePreviewKubiki(Landroid/content/Context;Lher/mod/ModPrefs$Palette;IIIII)Landroid/widget/LinearLayout;
    .locals 16

    .line 519
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    if-nez v3, :cond_0

    const/16 v3, 0xa

    goto :goto_0

    :cond_0
    const/4 v7, 0x2

    if-ne v3, v7, :cond_1

    const/16 v3, 0x12

    goto :goto_0

    :cond_1
    const/16 v3, 0xe

    .line 520
    :goto_0
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 521
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 522
    int-to-float v3, v3

    invoke-static {v0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v7, v9, v10, v11, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 523
    iget v3, v1, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static {v3, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v3

    move/from16 v9, p3

    int-to-float v9, v9

    invoke-static {v0, v3, v9}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 524
    const/4 v3, 0x0

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 527
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 528
    const/4 v9, 0x0

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 529
    const/16 v10, 0x10

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 530
    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v0, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v3, v12, v14, v15, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 531
    iget v11, v1, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    invoke-static {v11, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v11

    if-ne v4, v8, :cond_2

    const/high16 v12, 0x41900000    # 18.0f

    goto :goto_1

    :cond_2
    const/high16 v12, 0x41200000    # 10.0f

    :goto_1
    invoke-static {v0, v11, v12}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 533
    new-instance v11, Landroid/view/View;

    invoke-direct {v11, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 534
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x41c00000    # 24.0f

    invoke-static {v0, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-direct {v12, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v12}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 535
    new-instance v12, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget v14, v1, Lher/mod/ModPrefs$Palette;->accent:I

    iget v15, v1, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-direct {v12, v14, v15, v9}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    invoke-virtual {v11, v12}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 536
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 537
    const/16 v11, 0x8

    invoke-static {v0, v11, v8}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 539
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 540
    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 541
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 542
    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 543
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 544
    iget v10, v1, Lher/mod/ModPrefs$Palette;->ink:I

    const/16 v15, 0x3e

    const/high16 v13, 0x40800000    # 4.0f

    invoke-static {v0, v10, v15, v11, v13}, Lher/mod/DuotoneUI;->makeCubeBlock(Landroid/content/Context;IIIF)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 545
    const/4 v10, 0x5

    invoke-static {v0, v10, v8}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v13

    invoke-virtual {v14, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 546
    new-instance v13, Landroid/view/View;

    invoke-direct {v13, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 547
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41300000    # 11.0f

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v15, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v15}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 548
    new-instance v9, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget v11, v1, Lher/mod/ModPrefs$Palette;->accent:I

    iget v15, v1, Lher/mod/ModPrefs$Palette;->onAccent:I

    const/16 v6, 0xd

    invoke-direct {v9, v11, v15, v6}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    invoke-virtual {v13, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 549
    invoke-virtual {v14, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 550
    const/4 v6, 0x3

    invoke-static {v0, v6, v8}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v14, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 551
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 552
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v9, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 553
    new-instance v5, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget v9, v1, Lher/mod/ModPrefs$Palette;->flameBg:I

    iget v11, v1, Lher/mod/ModPrefs$Palette;->flameInk:I

    const/4 v13, 0x4

    invoke-direct {v5, v9, v11, v13}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    invoke-virtual {v6, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 554
    invoke-virtual {v14, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 555
    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 556
    invoke-static {v0, v8, v13}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v12, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 557
    iget v5, v1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    const/16 v6, 0x2a

    const/high16 v9, 0x40400000    # 3.0f

    invoke-static {v0, v5, v6, v10, v9}, Lher/mod/DuotoneUI;->makeCubeBlock(Landroid/content/Context;IIIF)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v12, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 558
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 559
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 561
    const/16 v3, 0xa

    invoke-static {v0, v8, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 563
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 564
    const v5, 0x800003

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 565
    iget v5, v1, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    invoke-static {v5, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v5

    move/from16 v6, p2

    int-to-float v6, v6

    const/16 v9, 0x94

    const/16 v10, 0x1c

    invoke-static {v0, v5, v9, v10, v6}, Lher/mod/DuotoneUI;->makeCubeBlock(Landroid/content/Context;IIIF)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 566
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 568
    const/4 v3, 0x6

    invoke-static {v0, v8, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 570
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 571
    const v5, 0x800005

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 572
    iget v5, v1, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v5, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v5

    const/16 v9, 0xa8

    const/16 v10, 0x20

    invoke-static {v0, v5, v9, v10, v6}, Lher/mod/DuotoneUI;->makeCubeBlock(Landroid/content/Context;IIIF)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 573
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 575
    const/16 v3, 0x8

    invoke-static {v0, v8, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 577
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 578
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 579
    const/16 v5, 0x11

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 580
    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-static {v0, v9}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v9}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v3, v6, v10, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 581
    iget v5, v1, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    invoke-static {v5, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v2

    if-ne v4, v8, :cond_3

    const/high16 v13, 0x41a00000    # 20.0f

    goto :goto_2

    :cond_3
    const/high16 v13, 0x41000000    # 8.0f

    :goto_2
    invoke-static {v0, v2, v13}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 582
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 583
    if-ne v4, v8, :cond_4

    const/high16 v4, 0x43320000    # 178.0f

    invoke-static {v0, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    goto :goto_3

    :cond_4
    const/4 v4, -0x1

    :goto_3
    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 585
    iput v8, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 586
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 587
    iget v2, v1, Lher/mod/ModPrefs$Palette;->accent:I

    const/16 v4, 0x1e

    const/high16 v5, 0x40a00000    # 5.0f

    const/16 v6, 0xa

    invoke-static {v0, v2, v4, v6, v5}, Lher/mod/DuotoneUI;->makeCubeBlock(Landroid/content/Context;IIIF)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 588
    const/16 v2, 0xe

    invoke-static {v0, v2, v8}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 589
    iget v4, v1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-static {v0, v4, v2, v6, v5}, Lher/mod/DuotoneUI;->makeCubeBlock(Landroid/content/Context;IIIF)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 590
    invoke-static {v0, v2, v8}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 591
    iget v1, v1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-static {v0, v1, v2, v6, v5}, Lher/mod/DuotoneUI;->makeCubeBlock(Landroid/content/Context;IIIF)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 592
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 594
    return-object v7
.end method

.method public static pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 92
    const v0, 0x4479c000    # 999.0f

    invoke-static {p0, p1, v0}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static spacer(Landroid/content/Context;II)Landroid/view/View;
    .locals 3

    .line 96
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 97
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 98
    const/4 v2, 0x0

    if-lez p1, :cond_0

    int-to-float p1, p1

    invoke-static {p0, p1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p1

    goto :goto_0

    :cond_0
    move p1, v2

    .line 99
    :goto_0
    if-lez p2, :cond_1

    int-to-float p2, p2

    invoke-static {p0, p2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    :cond_1
    invoke-direct {v1, p1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 97
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    return-object v0
.end method

.method public static staggerReveal(Landroid/view/ViewGroup;)V
    .locals 9

    .line 128
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 129
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 130
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v1, v2}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v1

    .line 131
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    .line 132
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 133
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 134
    :cond_1
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iget v4, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez v4, :cond_2

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iget v4, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v5, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 135
    goto :goto_1

    .line 137
    :cond_2
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    .line 138
    invoke-virtual {v3, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 139
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    .line 140
    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v5, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    .line 141
    invoke-virtual {v5, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    int-to-long v5, v2

    const-wide/16 v7, 0x1a

    mul-long/2addr v5, v7

    .line 142
    const-wide/16 v7, 0x104

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 143
    invoke-virtual {v4, v7, v8}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    new-instance v5, Landroid/view/animation/DecelerateInterpolator;

    const v6, 0x3fd9999a    # 1.7f

    invoke-direct {v5, v6}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 144
    invoke-virtual {v4, v5}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    new-instance v5, Lher/mod/DuotoneUI$1;

    invoke-direct {v5, v3}, Lher/mod/DuotoneUI$1;-><init>(Landroid/view/View;)V

    .line 145
    invoke-virtual {v4, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 152
    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 131
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 154
    :cond_3
    return-void

    .line 128
    :cond_4
    :goto_2
    return-void
.end method

.method public static updateFlatSwitch(Landroid/widget/FrameLayout;Lher/mod/ModPrefs$Palette;Z)V
    .locals 9

    .line 616
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 617
    :cond_0
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 618
    if-eqz p2, :cond_1

    iget v1, p1, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_0

    :cond_1
    iget v1, p1, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_0
    invoke-static {v0, v1}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 619
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 620
    if-eqz p2, :cond_2

    const/high16 p0, 0x41b00000    # 22.0f

    goto :goto_1

    :cond_2
    const/high16 p0, 0x41800000    # 16.0f

    :goto_1
    invoke-static {v0, p0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p0

    move v5, p0

    .line 621
    if-eqz p2, :cond_3

    const/high16 p0, 0x41d00000    # 26.0f

    goto :goto_2

    :cond_3
    const/high16 p0, 0x40c00000    # 6.0f

    :goto_2
    invoke-static {v0, p0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p0

    move v7, p0

    .line 622
    if-eqz p2, :cond_4

    iget p0, p1, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_3

    :cond_4
    iget p0, p1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_3
    invoke-static {v0, p0}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v8, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 624
    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    move-object v3, p0

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 625
    invoke-static {v0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 626
    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 627
    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 628
    invoke-virtual {v3, v7}, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V

    .line 629
    invoke-virtual {v8, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 630
    return-void

    .line 632
    :cond_5
    iget v4, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 633
    invoke-virtual {v3}, Landroid/widget/FrameLayout$LayoutParams;->getMarginStart()I

    move-result v6

    .line 634
    const/4 p0, 0x2

    new-array p0, p0, [F

    fill-array-data p0, :array_0

    invoke-static {p0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p0

    .line 635
    const-wide/16 p1, 0xbe

    invoke-virtual {p0, p1, p2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 636
    new-instance p1, Landroid/view/animation/OvershootInterpolator;

    const/high16 p2, 0x3fa00000    # 1.25f

    invoke-direct {p1, p2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {p0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 637
    new-instance p1, Lher/mod/DuotoneUI$$ExternalSyntheticLambda1;

    move-object v2, p1

    invoke-direct/range {v2 .. v8}, Lher/mod/DuotoneUI$$ExternalSyntheticLambda1;-><init>(Landroid/widget/FrameLayout$LayoutParams;IIIILandroid/view/View;)V

    invoke-virtual {p0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 644
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    .line 645
    return-void

    .line 616
    :cond_6
    :goto_4
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
