.class public final Lher/mod/ModFramesV2;
.super Ljava/lang/Object;
.source "ModFramesV2.java"


# static fields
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

.field private static final PETAL_COUNT:I = 0xa

.field public static final STYLE_DASHED:I = 0x4

.field public static final STYLE_DOUBLE:I = 0x3

.field public static final STYLE_HEX:I = 0x7

.field public static final STYLE_NEON:I = 0x8

.field public static final STYLE_NONE:I = 0x0

.field public static final STYLE_PULSE:I = 0x5

.field public static final STYLE_RING:I = 0x1

.field public static final STYLE_SCALLOP:I = 0x2

.field public static final STYLE_SQUIRCLE:I = 0x6

.field private static final TL_CLIP_DEPTH:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[I>;"
        }
    .end annotation
.end field

.field private static final TL_CLIP_STACK:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[I>;"
        }
    .end annotation
.end field

.field private static final TL_PAINT:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/graphics/Paint;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModFramesV2;->PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 41
    new-instance v0, Lher/mod/ModFramesV2$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lher/mod/ModFramesV2$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/lang/ThreadLocal;->withInitial(Ljava/util/function/Supplier;)Ljava/lang/ThreadLocal;

    move-result-object v0

    sput-object v0, Lher/mod/ModFramesV2;->TL_PAINT:Ljava/lang/ThreadLocal;

    .line 42
    new-instance v0, Lher/mod/ModFramesV2$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lher/mod/ModFramesV2$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Ljava/lang/ThreadLocal;->withInitial(Ljava/util/function/Supplier;)Ljava/lang/ThreadLocal;

    move-result-object v0

    sput-object v0, Lher/mod/ModFramesV2;->TL_CLIP_STACK:Ljava/lang/ThreadLocal;

    .line 43
    new-instance v0, Lher/mod/ModFramesV2$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lher/mod/ModFramesV2$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0}, Ljava/lang/ThreadLocal;->withInitial(Ljava/util/function/Supplier;)Ljava/lang/ThreadLocal;

    move-result-object v0

    sput-object v0, Lher/mod/ModFramesV2;->TL_CLIP_DEPTH:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(I)Z
    .locals 0

    .line 27
    invoke-static {p0}, Lher/mod/ModFramesV2;->needsShapeClip(I)Z

    move-result p0

    return p0
.end method

.method private static buildHexPath(F)Landroid/graphics/Path;
    .locals 18

    .line 245
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 246
    nop

    .line 247
    const-wide v1, 0x401921fb54442d18L    # 6.283185307179586

    const/4 v3, 0x6

    int-to-double v4, v3

    div-double/2addr v1, v4

    .line 248
    nop

    .line 249
    nop

    .line 250
    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    .line 251
    add-int/lit8 v5, v4, -0x1

    int-to-double v5, v5

    mul-double/2addr v5, v1

    const-wide v7, -0x4006de04abbbd2e8L    # -1.5707963267948966

    add-double/2addr v5, v7

    .line 252
    int-to-double v9, v4

    mul-double/2addr v9, v1

    add-double/2addr v9, v7

    .line 253
    add-int/lit8 v11, v4, 0x1

    int-to-double v12, v11

    mul-double/2addr v12, v1

    add-double/2addr v7, v12

    .line 254
    move/from16 v12, p0

    float-to-double v13, v12

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    move/from16 v17, v4

    mul-double v3, v13, v15

    double-to-float v3, v3

    .line 255
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    mul-double/2addr v4, v13

    double-to-float v4, v4

    .line 256
    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double/2addr v5, v13

    double-to-float v5, v5

    .line 257
    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    mul-double/2addr v9, v13

    double-to-float v6, v9

    .line 258
    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    mul-double/2addr v9, v13

    double-to-float v9, v9

    .line 259
    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    mul-double/2addr v13, v7

    double-to-float v7, v13

    .line 261
    sub-float/2addr v3, v5

    const v8, 0x3e4ccccd    # 0.2f

    mul-float/2addr v3, v8

    add-float/2addr v3, v5

    .line 262
    sub-float/2addr v4, v6

    mul-float/2addr v4, v8

    add-float/2addr v4, v6

    .line 263
    sub-float/2addr v9, v5

    mul-float/2addr v9, v8

    add-float/2addr v9, v5

    .line 264
    sub-float/2addr v7, v6

    mul-float/2addr v7, v8

    add-float/2addr v7, v6

    .line 266
    if-nez v17, :cond_0

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    .line 267
    :cond_0
    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 268
    :goto_1
    invoke-virtual {v0, v5, v6, v9, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 250
    move v4, v11

    const/4 v3, 0x6

    goto :goto_0

    .line 270
    :cond_1
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 271
    return-object v0
.end method

.method public static buildSmoothWavePath(F)Landroid/graphics/Path;
    .locals 22

    .line 210
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 211
    const v1, 0x3f5ae148    # 0.855f

    mul-float v1, v1, p0

    .line 212
    const v2, 0x3f828f5c    # 1.02f

    mul-float v2, v2, p0

    .line 213
    nop

    .line 214
    const-wide v3, 0x401921fb54442d18L    # 6.283185307179586

    const/16 v5, 0xa

    int-to-double v6, v5

    div-double/2addr v3, v6

    .line 215
    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v6, v3

    .line 216
    nop

    .line 218
    const/4 v8, 0x0

    :goto_0
    if-ge v8, v5, :cond_1

    .line 219
    int-to-double v9, v8

    mul-double/2addr v9, v3

    const-wide v11, -0x4006de04abbbd2e8L    # -1.5707963267948966

    add-double/2addr v11, v9

    sub-double v9, v11, v6

    .line 220
    nop

    .line 221
    add-double v13, v11, v6

    .line 223
    move-wide v15, v6

    float-to-double v5, v1

    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v17

    move-wide/from16 v19, v3

    mul-double v3, v5, v17

    double-to-float v3, v3

    .line 224
    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    mul-double/2addr v9, v5

    double-to-float v4, v9

    .line 225
    const v7, 0x3f88f5c3    # 1.07f

    mul-float/2addr v7, v2

    float-to-double v9, v7

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v17

    move v7, v1

    move/from16 v21, v2

    mul-double v1, v9, v17

    double-to-float v1, v1

    .line 226
    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    mul-double/2addr v9, v11

    double-to-float v2, v9

    .line 227
    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    mul-double/2addr v9, v5

    double-to-float v9, v9

    .line 228
    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    mul-double/2addr v5, v10

    double-to-float v5, v5

    .line 230
    if-nez v8, :cond_0

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 231
    :cond_0
    invoke-virtual {v0, v1, v2, v9, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 218
    add-int/lit8 v8, v8, 0x1

    move v1, v7

    move-wide v6, v15

    move-wide/from16 v3, v19

    move/from16 v2, v21

    const/16 v5, 0xa

    goto :goto_0

    .line 233
    :cond_1
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 234
    return-object v0
.end method

.method private static buildSquirclePath(F)Landroid/graphics/Path;
    .locals 3

    .line 238
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 239
    new-instance v1, Landroid/graphics/RectF;

    neg-float v2, p0

    invoke-direct {v1, v2, v2, p0, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 240
    const v2, 0x3f147ae1    # 0.58f

    mul-float/2addr p0, v2

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, p0, p0, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 241
    return-object v0
.end method

.method public static colorName(I)Ljava/lang/String;
    .locals 0

    .line 62
    packed-switch p0, :pswitch_data_0

    .line 68
    const-string p0, "\u0422\u0435\u043c\u0430"

    return-object p0

    .line 67
    :pswitch_0
    const-string p0, "\u0413\u0440\u0430\u0434\u0438\u0435\u043d\u0442"

    return-object p0

    .line 66
    :pswitch_1
    const-string p0, "\u041d\u0435\u0431\u043e"

    return-object p0

    .line 65
    :pswitch_2
    const-string p0, "\u041a\u043e\u0440\u0430\u043b\u043b"

    return-object p0

    .line 64
    :pswitch_3
    const-string p0, "\u0417\u043e\u043b\u043e\u0442\u043e"

    return-object p0

    .line 63
    :pswitch_4
    const-string p0, "\u041c\u044f\u0442\u0430"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static drawFrameInternal(Landroid/content/Context;Landroid/graphics/Canvas;FFFFIIZ)V
    .locals 20

    .line 291
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p6

    move/from16 v3, p7

    if-lez v2, :cond_f

    if-nez v1, :cond_0

    goto/16 :goto_7

    .line 292
    :cond_0
    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 293
    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v6, p4, v5

    add-float v6, p2, v6

    .line 294
    mul-float v7, p5, v5

    add-float v7, p3, v7

    .line 295
    const v8, 0x3fcccccd    # 1.6f

    invoke-static {v0, v8}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v8

    const/high16 v9, 0x40400000    # 3.0f

    invoke-static {v0, v9}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v9

    const v10, 0x3d449ba6    # 0.048f

    mul-float/2addr v10, v4

    invoke-static {v9, v10}, Ljava/lang/Math;->min(FF)F

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 297
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v9

    .line 298
    invoke-static {v9, v3}, Lher/mod/ModFramesV2;->resolveFrameColor(Lher/mod/ModPrefs$Palette;I)I

    move-result v10

    .line 299
    sget-object v11, Lher/mod/ModFramesV2;->TL_PAINT:Ljava/lang/ThreadLocal;

    invoke-virtual {v11}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/graphics/Paint;

    .line 300
    invoke-virtual {v11}, Landroid/graphics/Paint;->reset()V

    .line 301
    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 302
    sget-object v13, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 303
    sget-object v13, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 304
    sget-object v13, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 306
    const/4 v13, 0x5

    const/4 v14, 0x0

    const/4 v15, 0x4

    const/16 v5, 0x8

    const/4 v12, 0x0

    if-eq v3, v13, :cond_2

    if-ne v2, v5, :cond_1

    goto :goto_0

    .line 312
    :cond_1
    invoke-virtual {v11, v10}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_2

    .line 307
    :cond_2
    :goto_0
    const v3, -0xf9492c

    const v16, -0x13b767

    if-ne v2, v5, :cond_3

    .line 308
    new-array v9, v15, [I

    aput v16, v9, v14

    const v17, -0x74a30a

    const/16 v18, 0x1

    aput v17, v9, v18

    const/16 v17, 0x2

    aput v3, v9, v17

    const/16 v19, 0x3

    aput v16, v9, v19

    goto :goto_1

    .line 309
    :cond_3
    const/16 v17, 0x2

    const/16 v18, 0x1

    const/16 v19, 0x3

    new-array v13, v15, [I

    iget v15, v9, Lher/mod/ModPrefs$Palette;->accent:I

    aput v15, v13, v14

    aput v3, v13, v18

    aput v16, v13, v17

    iget v3, v9, Lher/mod/ModPrefs$Palette;->accent:I

    aput v3, v13, v19

    move-object v9, v13

    .line 310
    :goto_1
    new-instance v3, Landroid/graphics/SweepGradient;

    invoke-direct {v3, v6, v7, v9, v12}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 311
    nop

    .line 315
    :goto_2
    invoke-static/range {p0 .. p0}, Lher/mod/HerAvatarShape;->getShape(Landroid/content/Context;)I

    move-result v15

    if-lez v15, :cond_no_global_shape

    const v13, 0x3efd70a4    # 0.495f

    mul-float/2addr v4, v13

    const v9, 0x3f051eb8    # 0.52f

    mul-float/2addr v9, v8

    sub-float/2addr v4, v9

    const/4 v13, 0x3

    if-ne v2, v13, :cond_gs_dashed

    const v2, 0x3f3851ec    # 0.72f

    mul-float/2addr v2, v8

    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-static {v15, v4, v6, v7}, Lher/mod/HerAvatarShape;->getOffsetPath(IFFF)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v1, v0, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/16 v3, 0x82

    invoke-static {v10, v3}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v3

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3f3851ec    # 0.72f

    mul-float/2addr v2, v3

    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v3, 0x3f733333    # 0.95f

    mul-float/2addr v8, v3

    sub-float/2addr v4, v8

    invoke-static {v15, v4, v6, v7}, Lher/mod/HerAvatarShape;->getOffsetPath(IFFF)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v1, v0, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    :cond_gs_dashed
    const/4 v13, 0x4

    if-ne v2, v13, :cond_gs_neon

    const v2, 0x3f8a3d71    # 1.08f

    mul-float/2addr v8, v2

    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v2, 0x40900000    # 4.5f

    invoke-static {v0, v2}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v0

    const v2, 0x3e75c28f    # 0.24f

    mul-float/2addr v2, v4

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    new-instance v2, Landroid/graphics/DashPathEffect;

    const v9, 0x3f266666    # 0.65f

    mul-float/2addr v9, v0

    const/4 v3, 0x2

    new-array v3, v3, [F

    aput v0, v3, v14

    const/4 v0, 0x1

    aput v9, v3, v0

    const/4 v0, 0x0

    invoke-direct {v2, v3, v0}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    invoke-static {v15, v4, v6, v7}, Lher/mod/HerAvatarShape;->getOffsetPath(IFFF)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v1, v0, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    :cond_gs_neon
    const/16 v13, 0x8

    if-ne v2, v13, :cond_gs_single

    const v0, 0x3f970a3d    # 1.18f

    mul-float/2addr v0, v8

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-static {v15, v4, v6, v7}, Lher/mod/HerAvatarShape;->getOffsetPath(IFFF)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v1, v0, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v0, 0x55ffffff    # 3.518437E13f

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const v0, 0x3eb33333    # 0.35f

    mul-float/2addr v8, v0

    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sub-float/2addr v4, v8

    invoke-static {v15, v4, v6, v7}, Lher/mod/HerAvatarShape;->getOffsetPath(IFFF)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v1, v0, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    :cond_gs_single
    const v0, 0x3f866666    # 1.05f

    mul-float/2addr v8, v0

    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-static {v15, v4, v6, v7}, Lher/mod/HerAvatarShape;->getOffsetPath(IFFF)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v1, v0, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    :cond_no_global_shape
    const v3, 0x3f866666    # 1.05f

    const v9, 0x3ed70a3d    # 0.42f

    const v13, 0x3efd70a4    # 0.495f

    const/4 v15, 0x2

    if-ne v2, v15, :cond_4

    .line 316
    mul-float/2addr v4, v13

    mul-float/2addr v9, v8

    sub-float/2addr v4, v9

    .line 317
    mul-float/2addr v8, v3

    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 318
    invoke-static {v15, v4, v6, v7}, Lher/mod/ModFramesV2;->getShapePath(IFFF)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v1, v0, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 319
    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 320
    return-void

    .line 323
    :cond_4
    const/4 v15, 0x6

    if-eq v2, v15, :cond_e

    const/4 v3, 0x7

    if-ne v2, v3, :cond_5

    goto/16 :goto_6

    .line 331
    :cond_5
    if-eqz p8, :cond_7

    const/4 v3, 0x1

    if-eq v2, v3, :cond_6

    const/4 v3, 0x3

    if-eq v2, v3, :cond_6

    if-ne v2, v5, :cond_7

    .line 332
    :cond_6
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v4, v0

    mul-float/2addr v8, v0

    sub-float/2addr v4, v8

    .line 333
    invoke-static {v15, v4, v6, v7}, Lher/mod/ModFramesV2;->getShapePath(IFFF)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v1, v0, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 334
    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 335
    return-void

    .line 338
    :cond_7
    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v4, v3

    const v9, 0x3f1eb852    # 0.62f

    mul-float/2addr v9, v8

    sub-float/2addr v4, v9

    .line 339
    const/4 v9, 0x1

    if-ne v2, v9, :cond_8

    .line 340
    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 341
    invoke-virtual {v1, v6, v7, v4, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_5

    .line 342
    :cond_8
    const/4 v9, 0x3

    if-ne v2, v9, :cond_9

    .line 343
    const v0, 0x3f3851ec    # 0.72f

    mul-float v2, v8, v0

    .line 344
    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 345
    invoke-virtual {v1, v6, v7, v4, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 346
    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 347
    const/16 v3, 0x82

    invoke-static {v10, v3}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v3

    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 348
    mul-float/2addr v2, v0

    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 349
    const v0, 0x3f933333    # 1.15f

    mul-float/2addr v8, v0

    sub-float/2addr v4, v8

    invoke-virtual {v1, v6, v7, v4, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 350
    goto/16 :goto_5

    :cond_9
    const v9, 0x3f266666    # 0.65f

    const/4 v13, 0x4

    if-ne v2, v13, :cond_a

    .line 351
    const v2, 0x3f8a3d71    # 1.08f

    mul-float/2addr v8, v2

    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 352
    const/high16 v2, 0x40900000    # 4.5f

    invoke-static {v0, v2}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v0

    const v2, 0x3e75c28f    # 0.24f

    mul-float/2addr v2, v4

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 353
    new-instance v2, Landroid/graphics/DashPathEffect;

    mul-float/2addr v9, v0

    const/4 v3, 0x2

    new-array v3, v3, [F

    aput v0, v3, v14

    const/4 v0, 0x1

    aput v9, v3, v0

    const/4 v0, 0x0

    invoke-direct {v2, v3, v0}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 354
    invoke-virtual {v1, v6, v7, v4, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 355
    goto/16 :goto_5

    :cond_a
    const/4 v13, 0x5

    if-ne v2, v13, :cond_c

    .line 356
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v0

    .line 357
    if-eqz v0, :cond_b

    move v5, v3

    goto :goto_3

    :cond_b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v13, 0x708

    rem-long/2addr v2, v13

    long-to-float v0, v2

    const/high16 v2, 0x44e10000    # 1800.0f

    div-float v5, v0, v2

    .line 358
    :goto_3
    float-to-double v2, v5

    const-wide v13, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v13

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v13

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    const-wide/high16 v13, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v2, v13

    sub-double/2addr v13, v2

    double-to-float v0, v13

    .line 359
    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v2, v0

    const v3, 0x3f666666    # 0.9f

    add-float/2addr v2, v3

    mul-float/2addr v2, v8

    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 360
    invoke-virtual {v1, v6, v7, v4, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 361
    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 362
    const/high16 v2, 0x42aa0000    # 85.0f

    mul-float/2addr v0, v2

    const/high16 v2, 0x42480000    # 50.0f

    add-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v10, v0}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v0

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 363
    mul-float/2addr v9, v8

    invoke-virtual {v11, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 364
    mul-float/2addr v8, v3

    sub-float/2addr v4, v8

    invoke-virtual {v1, v6, v7, v4, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_4

    .line 365
    :cond_c
    if-ne v2, v5, :cond_d

    .line 366
    const v0, 0x3f970a3d    # 1.18f

    mul-float/2addr v0, v8

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 367
    invoke-virtual {v1, v6, v7, v4, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 368
    const v0, 0x55ffffff    # 3.518437E13f

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 369
    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 370
    const v0, 0x3eb33333    # 0.35f

    mul-float/2addr v8, v0

    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 371
    sub-float/2addr v4, v8

    invoke-virtual {v1, v6, v7, v4, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_5

    .line 365
    :cond_d
    :goto_4
    nop

    .line 373
    :goto_5
    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 374
    return-void

    .line 324
    :cond_e
    :goto_6
    mul-float/2addr v4, v13

    mul-float/2addr v9, v8

    sub-float/2addr v4, v9

    .line 325
    const v0, 0x3f866666    # 1.05f

    mul-float/2addr v8, v0

    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 326
    invoke-static {v2, v4, v6, v7}, Lher/mod/ModFramesV2;->getShapePath(IFFF)Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v1, v0, v11}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 327
    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 328
    return-void

    .line 291
    :cond_f
    :goto_7
    return-void
.end method

.method public static getShapePath(IFFF)Landroid/graphics/Path;
    .locals 3

    .line 275
    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x4

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 276
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 277
    sget-object v1, Lher/mod/ModFramesV2;->PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Path;

    .line 278
    if-nez v1, :cond_3

    .line 279
    const/4 v1, 0x2

    if-ne p0, v1, :cond_0

    invoke-static {p1}, Lher/mod/ModFramesV2;->buildSmoothWavePath(F)Landroid/graphics/Path;

    move-result-object p0

    move-object v1, p0

    goto :goto_0

    .line 280
    :cond_0
    const/4 v1, 0x7

    if-ne p0, v1, :cond_1

    invoke-static {p1}, Lher/mod/ModFramesV2;->buildHexPath(F)Landroid/graphics/Path;

    move-result-object p0

    move-object v1, p0

    goto :goto_0

    .line 281
    :cond_1
    invoke-static {p1}, Lher/mod/ModFramesV2;->buildSquirclePath(F)Landroid/graphics/Path;

    move-result-object p0

    move-object v1, p0

    .line 282
    :goto_0
    sget-object p0, Lher/mod/ModFramesV2;->PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result p0

    const/16 p1, 0x80

    if-le p0, p1, :cond_2

    sget-object p0, Lher/mod/ModFramesV2;->PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 283
    :cond_2
    sget-object p0, Lher/mod/ModFramesV2;->PATH_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    :cond_3
    new-instance p0, Landroid/graphics/Path;

    invoke-direct {p0}, Landroid/graphics/Path;-><init>()V

    .line 286
    invoke-virtual {v1, p2, p3, p0}, Landroid/graphics/Path;->offset(FFLandroid/graphics/Path;)V

    .line 287
    return-object p0
.end method

.method static synthetic lambda$static$0()Landroid/graphics/Paint;
    .locals 2

    .line 41
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    return-object v0
.end method

.method static synthetic lambda$static$1()[I
    .locals 1

    .line 42
    const/16 v0, 0x10

    new-array v0, v0, [I

    return-object v0
.end method

.method static synthetic lambda$static$2()[I
    .locals 1

    .line 43
    const/4 v0, 0x1

    new-array v0, v0, [I

    return-object v0
.end method

.method public static makeFramePreviewView(Landroid/content/Context;II)Landroid/widget/FrameLayout;
    .locals 8

    .line 380
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v3

    .line 381
    int-to-float p2, p2

    invoke-static {p0, p2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p2

    .line 382
    const-string v0, "frame_color"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    .line 384
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 385
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, p2, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 387
    new-instance v7, Lher/mod/ModFramesV2$1;

    move-object v0, v7

    move-object v1, p0

    move v2, p1

    move-object v4, p0

    invoke-direct/range {v0 .. v5}, Lher/mod/ModFramesV2$1;-><init>(Landroid/content/Context;ILher/mod/ModPrefs$Palette;Landroid/content/Context;I)V

    .line 420
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 p1, 0x11

    invoke-direct {p0, p2, p2, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v6, v7, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 421
    return-object v6
.end method

.method private static needsShapeClip(I)Z
    .locals 1

    .line 99
    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x6

    if-eq p0, v0, :cond_1

    const/4 v0, 0x7

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static popAndRestore(Landroid/graphics/Canvas;)V
    .locals 3

    .line 117
    sget-object v0, Lher/mod/ModFramesV2;->TL_CLIP_DEPTH:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 118
    const/4 v1, 0x0

    aget v2, v0, v1

    if-gtz v2, :cond_0

    return-void

    .line 119
    :cond_0
    aget v2, v0, v1

    add-int/lit8 v2, v2, -0x1

    aput v2, v0, v1

    .line 120
    sget-object v2, Lher/mod/ModFramesV2;->TL_CLIP_STACK:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    aget v0, v0, v1

    aget v0, v2, v0

    .line 121
    if-lez v0, :cond_1

    .line 122
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 124
    :cond_1
    :goto_0
    return-void
.end method

.method public static postDrawDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V
    .locals 11

    .line 191
    :try_start_0
    invoke-static {p1}, Lher/mod/ModFramesV2;->popAndRestore(Landroid/graphics/Canvas;)V

    .line 192
    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_1

    .line 193
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 194
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    const/16 v2, 0x8

    if-le v1, v2, :cond_4

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-gt v1, v2, :cond_1

    goto :goto_0

    .line 195
    :cond_1
    const/4 v1, 0x0

    invoke-static {v1}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v2

    .line 196
    if-nez v2, :cond_2

    return-void

    .line 197
    :cond_2
    invoke-static {p0}, Lher/mod/ModFramesV2;->resolveDrawableUid(Landroid/graphics/drawable/Drawable;)J

    move-result-wide v3

    .line 198
    const/4 p0, 0x1

    new-array p0, p0, [I

    .line 199
    invoke-static {v2, v3, v4, p0}, Lher/mod/ModFramesV2;->resolveStyleAndColor(Landroid/content/Context;J[I)I

    move-result v8

    .line 200
    if-gtz v8, :cond_3

    return-void

    .line 201
    :cond_3
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v6, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v7, v0

    const/4 v0, 0x0

    aget v9, p0, v0

    const/4 v10, 0x0

    move-object v3, p1

    invoke-static/range {v2 .. v10}, Lher/mod/ModFramesV2;->drawFrameInternal(Landroid/content/Context;Landroid/graphics/Canvas;FFFFIIZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 194
    :cond_4
    :goto_0
    return-void

    .line 192
    :cond_5
    :goto_1
    return-void

    .line 202
    :catchall_0
    move-exception p0

    :goto_2
    nop

    .line 203
    return-void
.end method

.method public static postDrawView(Landroid/view/View;Landroid/graphics/Canvas;)V
    .locals 11

    .line 169
    :try_start_0
    invoke-static {p1}, Lher/mod/ModFramesV2;->popAndRestore(Landroid/graphics/Canvas;)V

    .line 170
    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_1

    .line 171
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    .line 172
    if-nez v9, :cond_1

    return-void

    .line 173
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 174
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 175
    const/16 v2, 0x8

    if-le v0, v2, :cond_4

    if-gt v1, v2, :cond_2

    goto :goto_0

    .line 176
    :cond_2
    invoke-static {p0}, Lher/mod/ModFrames;->resolveViewUid(Landroid/view/View;)J

    move-result-wide v2

    .line 177
    const/4 v4, 0x1

    new-array v4, v4, [I

    .line 178
    invoke-static {v9, v2, v3, v4}, Lher/mod/ModFramesV2;->resolveStyleAndColor(Landroid/content/Context;J[I)I

    move-result v10

    .line 179
    if-gtz v10, :cond_3

    return-void

    .line 181
    :cond_3
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v3, 0x7f610023

    invoke-virtual {p0, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 182
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v5, v0

    move v6, v5

    const/4 v0, 0x0

    aget v7, v4, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, v9

    move-object v1, p1

    move v4, v5

    move v5, v6

    move v6, v10

    invoke-static/range {v0 .. v8}, Lher/mod/ModFramesV2;->drawFrameInternal(Landroid/content/Context;Landroid/graphics/Canvas;FFFFIIZ)V

    .line 183
    const/4 p1, 0x5

    if-ne v10, p1, :cond_6

    invoke-static {v9}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 184
    invoke-virtual {p0}, Landroid/view/View;->postInvalidateOnAnimation()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 175
    :cond_4
    :goto_0
    return-void

    .line 170
    :cond_5
    :goto_1
    return-void

    .line 186
    :catchall_0
    move-exception p0

    :cond_6
    :goto_2
    nop

    .line 187
    return-void
.end method

.method public static preClipDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V
    .locals 5

    .line 148
    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_2

    .line 150
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 151
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    const/16 v2, 0x8

    if-le v1, v2, :cond_4

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-gt v1, v2, :cond_1

    goto :goto_0

    .line 152
    :cond_1
    const/4 v1, 0x0

    invoke-static {v1}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    .line 153
    if-nez v1, :cond_2

    return-void

    .line 154
    :cond_2
    invoke-static {v1}, Lher/mod/HerAvatarShape;->getShape(Landroid/content/Context;)I

    move-result v4

    if-lez v4, :cond_dl_default

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    invoke-static {v1}, Lher/mod/ModFramesV2;->pushClipState(I)V

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3efd70a4    # 0.495f

    mul-float/2addr v1, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    invoke-static {v4, v1, v2, v0}, Lher/mod/HerAvatarShape;->getOffsetPath(IFFF)Landroid/graphics/Path;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    return-void

    :cond_dl_default
    invoke-static {p0}, Lher/mod/ModFramesV2;->resolveDrawableUid(Landroid/graphics/drawable/Drawable;)J

    move-result-wide v2

    .line 155
    const/4 p0, 0x1

    new-array p0, p0, [I

    .line 156
    invoke-static {v1, v2, v3, p0}, Lher/mod/ModFramesV2;->resolveStyleAndColor(Landroid/content/Context;J[I)I

    move-result p0

    .line 157
    invoke-static {p0}, Lher/mod/ModFramesV2;->needsShapeClip(I)Z

    move-result v1

    if-nez v1, :cond_3

    return-void

    .line 159
    :cond_3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 160
    invoke-static {v1}, Lher/mod/ModFramesV2;->pushClipState(I)V

    .line 161
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    .line 162
    const v2, 0x3efd70a4    # 0.495f

    mul-float/2addr v1, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    invoke-static {p0, v1, v2, v0}, Lher/mod/ModFramesV2;->getShapePath(IFFF)Landroid/graphics/Path;

    move-result-object p0

    .line 163
    invoke-virtual {p1, p0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 151
    :cond_4
    :goto_0
    return-void

    .line 164
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 165
    return-void

    .line 148
    :cond_5
    :goto_2
    return-void
.end method

.method public static preClipView(Landroid/view/View;Landroid/graphics/Canvas;)V
    .locals 6

    .line 127
    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_2

    .line 129
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 130
    if-nez v0, :cond_1

    return-void

    .line 131
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 132
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    .line 133
    const/16 v3, 0x8

    if-le v1, v3, :cond_4

    if-gt v2, v3, :cond_2

    goto :goto_0

    .line 134
    :cond_2
    invoke-static {v0}, Lher/mod/HerAvatarShape;->getShape(Landroid/content/Context;)I

    move-result v5

    if-lez v5, :cond_vw_default

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    invoke-static {v0}, Lher/mod/ModFramesV2;->pushClipState(I)V

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const v3, 0x3efd70a4    # 0.495f

    mul-float v1, v0, v3

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v0, v3

    invoke-static {v5, v1, v0, v0}, Lher/mod/HerAvatarShape;->getOffsetPath(IFFF)Landroid/graphics/Path;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    return-void

    :cond_vw_default
    invoke-static {p0}, Lher/mod/ModFrames;->resolveViewUid(Landroid/view/View;)J

    move-result-wide v3

    .line 135
    const/4 p0, 0x1

    new-array p0, p0, [I

    .line 136
    invoke-static {v0, v3, v4, p0}, Lher/mod/ModFramesV2;->resolveStyleAndColor(Landroid/content/Context;J[I)I

    move-result p0

    .line 137
    invoke-static {p0}, Lher/mod/ModFramesV2;->needsShapeClip(I)Z

    move-result v0

    if-nez v0, :cond_3

    return-void

    .line 139
    :cond_3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 140
    invoke-static {v0}, Lher/mod/ModFramesV2;->pushClipState(I)V

    .line 141
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    .line 142
    const v3, 0x3efd70a4    # 0.495f

    mul-float v1, v0, v3

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v0, v3

    invoke-static {p0, v1, v0, v0}, Lher/mod/ModFramesV2;->getShapePath(IFFF)Landroid/graphics/Path;

    move-result-object p0

    .line 143
    invoke-virtual {p1, p0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 133
    :cond_4
    :goto_0
    return-void

    .line 144
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 145
    return-void

    .line 127
    :cond_5
    :goto_2
    return-void
.end method

.method private static pushClipState(I)V
    .locals 6

    .line 103
    sget-object v0, Lher/mod/ModFramesV2;->TL_CLIP_DEPTH:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 104
    sget-object v1, Lher/mod/ModFramesV2;->TL_CLIP_STACK:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 105
    const/4 v2, 0x0

    aget v3, v0, v2

    .line 106
    array-length v4, v1

    if-lt v3, v4, :cond_0

    .line 107
    array-length v4, v1

    mul-int/lit8 v4, v4, 0x2

    new-array v4, v4, [I

    .line 108
    array-length v5, v1

    invoke-static {v1, v2, v4, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 109
    nop

    .line 110
    sget-object v1, Lher/mod/ModFramesV2;->TL_CLIP_STACK:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v4}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    move-object v1, v4

    .line 112
    :cond_0
    aput p0, v1, v3

    .line 113
    add-int/lit8 v3, v3, 0x1

    aput v3, v0, v2

    .line 114
    return-void
.end method

.method private static resolveDrawableUid(Landroid/graphics/drawable/Drawable;)J
    .locals 3

    .line 83
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_2

    sget-object v2, Lher/mod/ModFrames;->DRAWABLE_UIDS:Ljava/util/Map;

    if-nez v2, :cond_0

    goto :goto_0

    .line 84
    :cond_0
    sget-object v2, Lher/mod/ModFrames;->DRAWABLE_UIDS:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    .line 85
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    :cond_1
    return-wide v0

    .line 83
    :cond_2
    :goto_0
    return-wide v0
.end method

.method public static resolveFrameColor(Lher/mod/ModPrefs$Palette;I)I
    .locals 0

    .line 73
    packed-switch p1, :pswitch_data_0

    .line 78
    iget p0, p0, Lher/mod/ModPrefs$Palette;->accent:I

    return p0

    .line 77
    :pswitch_0
    const p0, -0xf15a17

    return p0

    .line 76
    :pswitch_1
    const p0, -0xbc0a2

    return p0

    .line 75
    :pswitch_2
    const p0, -0xa61f5

    return p0

    .line 74
    :pswitch_3
    const p0, -0xef467f

    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static resolveStyleAndColor(Landroid/content/Context;J[I)I
    .locals 6

    .line 89
    invoke-static {p0}, Lher/mod/ModPrefs;->isFramesEnabled(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 90
    :cond_0
    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v2

    .line 91
    const-wide/16 v4, 0x0

    cmp-long v0, p1, v4

    if-gtz v0, :cond_uid_pos

    return v1

    :cond_uid_pos
    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    cmp-long v0, p1, v2

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 92
    :goto_1
    if-nez v0, :cond_3

    invoke-static {p0, p1, p2}, Lher/mod/ModCloud;->scheduleFetchPeer(Landroid/content/Context;J)V

    .line 93
    :cond_3
    if-eqz v0, :cond_4

    invoke-static {p0}, Lher/mod/ModPrefs;->getFrameStyle(Landroid/content/Context;)I

    move-result v2

    goto :goto_2

    :cond_4
    invoke-static {p0, p1, p2, v1}, Lher/mod/ModBadges;->getPeerFrameStyle(Landroid/content/Context;JZ)I

    move-result v2

    .line 94
    :goto_2
    invoke-static {p0, p1, p2, v0}, Lher/mod/ModCloud;->getUserFrameColor(Landroid/content/Context;JZ)I

    move-result p0

    aput p0, p3, v1

    .line 95
    return v2
.end method

.method public static styleName(I)Ljava/lang/String;
    .locals 0

    .line 48
    packed-switch p0, :pswitch_data_0

    .line 57
    const-string p0, "\u041d\u0435\u0442"

    return-object p0

    .line 56
    :pswitch_0
    const-string p0, "\u041d\u0435\u043e\u043d"

    return-object p0

    .line 55
    :pswitch_1
    const-string p0, "\u0421\u043e\u0442\u044b"

    return-object p0

    .line 54
    :pswitch_2
    const-string p0, "\u0421\u043a\u0432\u0438\u0440\u043a\u043b"

    return-object p0

    .line 53
    :pswitch_3
    const-string p0, "\u041f\u0443\u043b\u044c\u0441"

    return-object p0

    .line 52
    :pswitch_4
    const-string p0, "\u041a\u0443\u0431\u0438\u043a\u0438"

    return-object p0

    .line 51
    :pswitch_5
    const-string p0, "\u0414\u0432\u043e\u0439\u043d\u0430\u044f"

    return-object p0

    .line 50
    :pswitch_6
    const-string p0, "\u0412\u043e\u043b\u043d\u044b"

    return-object p0

    .line 49
    :pswitch_7
    const-string p0, "\u041a\u043e\u043b\u044c\u0446\u043e"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
