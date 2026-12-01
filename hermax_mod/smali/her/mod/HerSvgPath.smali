.class public final Lher/mod/HerSvgPath;
.super Ljava/lang/Object;
.source "HerSvgPath.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static arcToBezier(Landroid/graphics/Path;DDDDDDDZZ)V
    .locals 37

    move-wide/from16 v0, p5

    move-wide/from16 v2, p7

    move/from16 v4, p16

    cmpl-double v5, p1, v0

    if-nez v5, :cond_0

    cmpl-double v5, p3, v2

    if-nez v5, :cond_0

    return-void

    :cond_0
    const-wide/16 v5, 0x0

    cmpl-double v7, p9, v5

    if-eqz v7, :cond_f

    cmpl-double v7, p11, v5

    if-nez v7, :cond_1

    move-wide/from16 v35, v0

    move-wide v0, v2

    move-wide/from16 v2, v35

    goto/16 :goto_4

    :cond_1
    invoke-static/range {p9 .. p10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    invoke-static/range {p11 .. p12}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    const-wide v11, 0x4076800000000000L    # 360.0

    rem-double v11, p13, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    sub-double v15, p1, v0

    const-wide/high16 v17, 0x4000000000000000L    # 2.0

    div-double v15, v15, v17

    sub-double v19, p3, v2

    div-double v19, v19, v17

    mul-double v21, v13, v15

    mul-double v23, v11, v19

    add-double v5, v21, v23

    neg-double v2, v11

    mul-double/2addr v2, v15

    mul-double v19, v19, v13

    add-double v2, v2, v19

    mul-double v15, v7, v7

    mul-double v19, v9, v9

    mul-double v21, v5, v5

    mul-double v23, v2, v2

    div-double v27, v21, v15

    div-double v29, v23, v19

    add-double v27, v27, v29

    move-wide/from16 p9, v11

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    cmpl-double v29, v27, v11

    if-lez v29, :cond_2

    invoke-static/range {v27 .. v28}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v15

    mul-double/2addr v7, v15

    mul-double/2addr v9, v15

    mul-double v15, v7, v7

    mul-double v19, v9, v9

    :cond_2
    move/from16 v11, p15

    if-ne v11, v4, :cond_3

    const-wide/high16 v11, -0x4010000000000000L    # -1.0

    goto :goto_0

    :cond_3
    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    :goto_0
    mul-double v27, v15, v19

    mul-double v15, v15, v23

    sub-double v27, v27, v15

    mul-double v19, v19, v21

    sub-double v27, v27, v19

    add-double v15, v15, v19

    div-double v15, v27, v15

    const-wide/16 v19, 0x0

    cmpg-double v21, v15, v19

    if-gez v21, :cond_4

    const-wide/16 v15, 0x0

    :cond_4
    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v15

    mul-double/2addr v11, v15

    mul-double v15, v7, v2

    div-double/2addr v15, v9

    mul-double/2addr v15, v11

    move-wide/from16 v19, v2

    mul-double v2, v9, v5

    neg-double v2, v2

    div-double/2addr v2, v7

    mul-double/2addr v11, v2

    add-double v0, p1, v0

    div-double v0, v0, v17

    mul-double v2, v13, v15

    add-double/2addr v0, v2

    move-wide/from16 v2, p9

    mul-double v21, v2, v11

    sub-double v0, v0, v21

    move-wide/from16 p1, v0

    move-wide/from16 v0, p7

    add-double v0, p3, v0

    div-double v0, v0, v17

    mul-double v21, v2, v15

    add-double v0, v0, v21

    mul-double v21, v13, v11

    add-double v0, v0, v21

    sub-double v21, v5, v15

    div-double v21, v21, v7

    sub-double v23, v19, v11

    div-double v23, v23, v9

    neg-double v5, v5

    sub-double/2addr v5, v15

    div-double/2addr v5, v7

    move-wide/from16 p3, v0

    move-wide/from16 v0, v19

    neg-double v0, v0

    sub-double/2addr v0, v11

    div-double/2addr v0, v9

    mul-double v11, v21, v21

    mul-double v15, v23, v23

    add-double/2addr v11, v15

    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v15

    const-wide/16 v19, 0x0

    cmpl-double v27, v15, v19

    if-nez v27, :cond_5

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    :cond_5
    move-wide/from16 p9, v2

    div-double v2, v21, v15

    move-wide v15, v9

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    invoke-static {v9, v10, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    const-wide/high16 v9, -0x4010000000000000L    # -1.0

    invoke-static {v9, v10, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->acos(D)D

    move-result-wide v2

    const-wide/16 v9, 0x0

    cmpg-double v19, v23, v9

    if-gez v19, :cond_6

    neg-double v2, v2

    :cond_6
    mul-double v9, v21, v5

    mul-double v19, v23, v0

    add-double v9, v9, v19

    mul-double v19, v5, v5

    mul-double v27, v0, v0

    add-double v19, v19, v27

    mul-double v11, v11, v19

    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    const-wide/16 v19, 0x0

    cmpl-double v27, v11, v19

    if-nez v27, :cond_7

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    :cond_7
    div-double/2addr v9, v11

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    const-wide/high16 v11, -0x4010000000000000L    # -1.0

    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Math;->acos(D)D

    move-result-wide v9

    mul-double v21, v21, v0

    mul-double v23, v23, v5

    sub-double v21, v21, v23

    const-wide/16 v0, 0x0

    cmpg-double v5, v21, v0

    if-gez v5, :cond_8

    neg-double v9, v9

    :cond_8
    const-wide v5, 0x401921fb54442d18L    # 6.283185307179586

    if-nez v4, :cond_9

    cmpl-double v11, v9, v0

    if-lez v11, :cond_9

    sub-double/2addr v9, v5

    :cond_9
    if-eqz v4, :cond_a

    const-wide/16 v0, 0x0

    cmpg-double v4, v9, v0

    if-gez v4, :cond_b

    add-double/2addr v9, v5

    goto :goto_1

    :cond_a
    const-wide/16 v0, 0x0

    :cond_b
    :goto_1
    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide v11, 0x3ff921fb54442d18L    # 1.5707963267948966

    div-double/2addr v4, v11

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    const/4 v5, 0x1

    if-ge v4, v5, :cond_c

    move v4, v5

    :cond_c
    int-to-double v5, v4

    div-double/2addr v9, v5

    const-wide/high16 v5, 0x4010000000000000L    # 4.0

    div-double v5, v9, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    const-wide v19, 0x4005555555555555L    # 2.6666666666666665

    mul-double v11, v11, v19

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    mul-double/2addr v11, v5

    div-double v5, v9, v17

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v17

    div-double v11, v11, v17

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    const-wide v17, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    cmpg-double v5, v5, v17

    if-gez v5, :cond_d

    move-wide v5, v0

    goto :goto_2

    :cond_d
    move-wide v5, v11

    :goto_2
    nop

    const/4 v0, 0x0

    :goto_3
    if-ge v0, v4, :cond_e

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v17

    add-double/2addr v2, v9

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v19

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v21

    mul-double v23, v5, v17

    sub-double v23, v11, v23

    mul-double/2addr v11, v5

    add-double v17, v17, v11

    mul-double v11, v5, v21

    add-double v11, v19, v11

    mul-double v25, v5, v19

    sub-double v25, v21, v25

    mul-double v23, v23, v7

    mul-double v27, v13, v23

    move-wide/from16 v29, p1

    add-double v27, v29, v27

    mul-double v17, v17, v15

    move-wide/from16 v31, p9

    mul-double v33, v31, v17

    move-wide/from16 p1, v2

    sub-double v1, v27, v33

    mul-double v23, v23, v31

    move-wide/from16 v27, p3

    add-double v23, v27, v23

    mul-double v17, v17, v13

    move/from16 v33, v4

    add-double v3, v23, v17

    mul-double/2addr v11, v7

    mul-double v17, v13, v11

    add-double v17, v29, v17

    mul-double v23, v15, v25

    mul-double v25, v31, v23

    move-wide/from16 p3, v5

    sub-double v5, v17, v25

    mul-double v11, v11, v31

    add-double v11, v27, v11

    mul-double v23, v23, v13

    add-double v11, v11, v23

    mul-double v19, v19, v7

    mul-double v17, v13, v19

    add-double v17, v29, v17

    mul-double v21, v21, v15

    mul-double v23, v31, v21

    move-wide/from16 p9, v7

    sub-double v7, v17, v23

    mul-double v17, v31, v19

    add-double v17, v27, v17

    mul-double v21, v21, v13

    move-wide/from16 p5, v9

    add-double v9, v17, v21

    double-to-float v1, v1

    double-to-float v2, v3

    double-to-float v3, v5

    double-to-float v4, v11

    double-to-float v5, v7

    double-to-float v6, v9

    move-object/from16 v17, p0

    move/from16 v18, v1

    move/from16 v19, v2

    move/from16 v20, v3

    move/from16 v21, v4

    move/from16 v22, v5

    move/from16 v23, v6

    invoke-virtual/range {v17 .. v23}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    nop

    add-int/lit8 v0, v0, 0x1

    move-wide/from16 v2, p1

    move-wide/from16 v5, p3

    move-wide/from16 v9, p5

    move-wide/from16 v7, p9

    move-wide/from16 p3, v27

    move-wide/from16 p1, v29

    move-wide/from16 p9, v31

    move/from16 v4, v33

    goto/16 :goto_3

    :cond_e
    return-void

    :cond_f
    move-wide/from16 v35, v0

    move-wide v0, v2

    move-wide/from16 v2, v35

    :goto_4
    double-to-float v2, v2

    double-to-float v0, v0

    move-object/from16 v1, p0

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    return-void
.end method

.method public static buildPath(Ljava/lang/String;FFFF)Landroid/graphics/Path;
    .locals 11

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    const-string v1, "\\|\\|"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/high16 v1, 0x44000000    # 512.0f

    div-float/2addr p1, v1

    div-float/2addr p2, v1

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_8

    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto/16 :goto_1

    :cond_1
    const-string v5, "R:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x3

    const/4 v7, 0x4

    const-string v8, ","

    const/4 v9, 0x1

    const/4 v10, 0x2

    if-eqz v5, :cond_3

    invoke-virtual {v4, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    const/4 v8, 0x5

    if-lt v5, v8, :cond_2

    aget-object v5, v4, v2

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    mul-float/2addr v5, p1

    aget-object v8, v4, v9

    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    mul-float/2addr v8, p2

    aget-object v9, v4, v10

    invoke-static {v9}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v9

    mul-float/2addr v9, p1

    aget-object v6, v4, v6

    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    mul-float/2addr v6, p2

    aget-object v4, v4, v7

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result v7

    mul-float/2addr v4, v7

    new-instance v7, Landroid/graphics/RectF;

    add-float/2addr v9, v5

    add-float/2addr v6, v8

    invoke-direct {v7, v5, v8, v9, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v7, v4, v4, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    :cond_2
    goto :goto_1

    :cond_3
    const-string v5, "E:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {v4, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    if-lt v5, v7, :cond_4

    aget-object v5, v4, v2

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    mul-float/2addr v5, p1

    aget-object v7, v4, v9

    invoke-static {v7}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v7

    mul-float/2addr v7, p2

    aget-object v8, v4, v10

    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    mul-float/2addr v8, p1

    aget-object v4, v4, v6

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    mul-float/2addr v4, p2

    new-instance v6, Landroid/graphics/RectF;

    sub-float v9, v5, v8

    sub-float v10, v7, v4

    add-float/2addr v5, v8

    add-float/2addr v7, v4

    invoke-direct {v6, v9, v10, v5, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v6, v4}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    :cond_4
    goto :goto_1

    :cond_5
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    invoke-static {v4, v5}, Lher/mod/HerSvgPath;->parseSvgPathData(Ljava/lang/String;Landroid/graphics/Path;)V

    new-instance v4, Landroid/graphics/Matrix;

    invoke-direct {v4}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v6, p4, v6

    if-nez v6, :cond_6

    const/4 v6, 0x0

    cmpl-float v6, p3, v6

    if-eqz v6, :cond_7

    :cond_6
    invoke-virtual {v4, p4, p4}, Landroid/graphics/Matrix;->postScale(FF)Z

    invoke-virtual {v4, p3, p3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    :cond_7
    invoke-virtual {v4, p1, p2}, Landroid/graphics/Matrix;->postScale(FF)Z

    invoke-virtual {v5, v4}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    invoke-virtual {v0, v5}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_8
    sget-object p0, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v0, p0}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    return-object v0

    :cond_9
    :goto_2
    return-object v0
.end method

.method private static isCmdChar(C)Z
    .locals 1

    const/16 v0, 0x41

    if-lt p0, v0, :cond_0

    const/16 v0, 0x5a

    if-le p0, v0, :cond_1

    :cond_0
    const/16 v0, 0x61

    if-lt p0, v0, :cond_2

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static nextFlag(Ljava/lang/String;[I)Z
    .locals 3

    invoke-static {p0, p1}, Lher/mod/HerSvgPath;->skipWsAndCommas(Ljava/lang/String;[I)V

    const/4 v0, 0x0

    aget v1, p1, v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v1, v2, :cond_0

    return v0

    :cond_0
    aget v1, p1, v0

    add-int/lit8 v2, v1, 0x1

    aput v2, p1, v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 p1, 0x31

    if-ne p0, p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private static nextFloat(Ljava/lang/String;[I)F
    .locals 11

    invoke-static {p0, p1}, Lher/mod/HerSvgPath;->skipWsAndCommas(Ljava/lang/String;[I)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    aget v2, p1, v1

    const/4 v3, 0x0

    if-lt v2, v0, :cond_0

    return v3

    :cond_0
    aget v2, p1, v1

    nop

    nop

    aget v4, p1, v1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x2b

    const/16 v6, 0x2d

    const/4 v7, 0x1

    if-eq v4, v6, :cond_1

    aget v4, p1, v1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v5, :cond_2

    :cond_1
    aget v4, p1, v1

    add-int/2addr v4, v7

    aput v4, p1, v1

    :cond_2
    move v4, v1

    move v8, v4

    :goto_0
    aget v9, p1, v1

    if-ge v9, v0, :cond_8

    aget v9, p1, v1

    invoke-virtual {p0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x30

    if-lt v9, v10, :cond_3

    const/16 v10, 0x39

    if-gt v9, v10, :cond_3

    aget v9, p1, v1

    add-int/2addr v9, v7

    aput v9, p1, v1

    goto :goto_1

    :cond_3
    const/16 v10, 0x2e

    if-ne v9, v10, :cond_4

    if-nez v4, :cond_4

    if-nez v8, :cond_4

    nop

    aget v4, p1, v1

    add-int/2addr v4, v7

    aput v4, p1, v1

    move v4, v7

    goto :goto_1

    :cond_4
    const/16 v10, 0x65

    if-eq v9, v10, :cond_5

    const/16 v10, 0x45

    if-ne v9, v10, :cond_8

    :cond_5
    if-nez v8, :cond_8

    nop

    aget v8, p1, v1

    add-int/2addr v8, v7

    aput v8, p1, v1

    aget v8, p1, v1

    if-ge v8, v0, :cond_7

    aget v8, p1, v1

    invoke-virtual {p0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-eq v8, v6, :cond_6

    aget v8, p1, v1

    invoke-virtual {p0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-ne v8, v5, :cond_7

    :cond_6
    aget v8, p1, v1

    add-int/2addr v8, v7

    aput v8, p1, v1

    :cond_7
    move v8, v7

    :goto_1
    goto :goto_0

    :cond_8
    aget v0, p1, v1

    if-ne v0, v2, :cond_9

    return v3

    :cond_9
    :try_start_0
    aget p1, p1, v1

    invoke-virtual {p0, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    return v3
.end method

.method public static parseSvgPathData(Ljava/lang/String;Landroid/graphics/Path;)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v14, p1

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v15

    const/4 v12, 0x1

    new-array v13, v12, [I

    const/16 v18, 0x0

    aput v18, v13, v18

    nop

    nop

    nop

    nop

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    move v4, v3

    move/from16 v19, v4

    move/from16 v20, v19

    move/from16 v5, v18

    move v6, v5

    :goto_0
    aget v7, v13, v18

    if-ge v7, v15, :cond_11

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->skipWsAndCommas(Ljava/lang/String;[I)V

    aget v7, v13, v18

    if-lt v7, v15, :cond_0

    goto/16 :goto_b

    :cond_0
    aget v7, v13, v18

    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Lher/mod/HerSvgPath;->isCmdChar(C)Z

    move-result v8

    if-eqz v8, :cond_1

    nop

    aget v5, v13, v18

    add-int/2addr v5, v12

    aput v5, v13, v18

    move v10, v7

    goto :goto_1

    :cond_1
    if-nez v5, :cond_2

    aget v7, v13, v18

    add-int/2addr v7, v12

    aput v7, v13, v18

    goto :goto_0

    :cond_2
    move v10, v5

    :goto_1
    const/16 v5, 0x71

    const/16 v7, 0x6c

    const/16 v8, 0x63

    const/high16 v9, 0x40000000    # 2.0f

    sparse-switch v10, :sswitch_data_0

    move/from16 v25, v10

    move/from16 v21, v12

    move-object v0, v13

    move/from16 v22, v15

    aget v5, v0, v18

    add-int/lit8 v5, v5, 0x1

    aput v5, v0, v18

    move/from16 v5, v25

    goto/16 :goto_a

    :sswitch_0
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Path;->close()V

    nop

    nop

    nop

    nop

    move v6, v10

    move/from16 v21, v12

    move-object v0, v13

    move/from16 v22, v15

    move/from16 v5, v18

    move/from16 v1, v19

    move/from16 v4, v20

    goto/16 :goto_a

    :sswitch_1
    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v5

    const/16 v6, 0x76

    if-ne v10, v6, :cond_3

    add-float/2addr v5, v4

    :cond_3
    invoke-virtual {v14, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    nop

    nop

    move v4, v5

    move v5, v10

    move v6, v5

    move/from16 v21, v12

    move-object v0, v13

    move/from16 v22, v15

    goto/16 :goto_a

    :sswitch_2
    nop

    const/16 v7, 0x51

    const/16 v8, 0x74

    if-eq v6, v7, :cond_5

    if-eq v6, v5, :cond_5

    const/16 v5, 0x54

    if-eq v6, v5, :cond_5

    if-ne v6, v8, :cond_4

    goto :goto_2

    :cond_4
    move v5, v1

    move v9, v4

    goto :goto_3

    :cond_5
    :goto_2
    mul-float v5, v1, v9

    sub-float/2addr v5, v2

    mul-float/2addr v9, v4

    sub-float/2addr v9, v3

    :goto_3
    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v2

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v3

    if-ne v10, v8, :cond_6

    add-float/2addr v2, v1

    add-float/2addr v3, v4

    :cond_6
    invoke-virtual {v14, v5, v9, v2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    nop

    nop

    nop

    nop

    nop

    move v1, v2

    move v4, v3

    move v2, v5

    move v3, v9

    move v5, v10

    move v6, v5

    move/from16 v21, v12

    move-object v0, v13

    move/from16 v22, v15

    goto/16 :goto_a

    :sswitch_3
    nop

    const/16 v5, 0x43

    const/16 v7, 0x73

    if-eq v6, v5, :cond_8

    if-eq v6, v8, :cond_8

    const/16 v5, 0x53

    if-eq v6, v5, :cond_8

    if-ne v6, v7, :cond_7

    goto :goto_4

    :cond_7
    move v2, v1

    move v3, v4

    goto :goto_5

    :cond_8
    :goto_4
    mul-float v5, v1, v9

    sub-float/2addr v5, v2

    mul-float/2addr v9, v4

    sub-float/2addr v9, v3

    move v2, v5

    move v3, v9

    :goto_5
    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v5

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v6

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v8

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v9

    if-ne v10, v7, :cond_9

    add-float/2addr v5, v1

    add-float/2addr v6, v4

    add-float/2addr v8, v1

    add-float/2addr v9, v4

    move v11, v8

    move/from16 v16, v9

    move v8, v5

    move v9, v6

    goto :goto_6

    :cond_9
    move v11, v8

    move/from16 v16, v9

    move v8, v5

    move v9, v6

    :goto_6
    move-object/from16 v1, p1

    move v4, v8

    move v5, v9

    move v6, v11

    move/from16 v7, v16

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    nop

    nop

    nop

    nop

    nop

    move v2, v8

    move v3, v9

    move v5, v10

    move v6, v5

    move v1, v11

    move/from16 v21, v12

    move-object v0, v13

    move/from16 v22, v15

    move/from16 v4, v16

    goto/16 :goto_a

    :sswitch_4
    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v2

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v3

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v6

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v7

    if-ne v10, v5, :cond_a

    add-float/2addr v2, v1

    add-float/2addr v3, v4

    add-float/2addr v6, v1

    add-float/2addr v7, v4

    :cond_a
    invoke-virtual {v14, v2, v3, v6, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    nop

    nop

    nop

    nop

    nop

    move v1, v6

    move v4, v7

    move v5, v10

    move v6, v5

    move/from16 v21, v12

    move-object v0, v13

    move/from16 v22, v15

    goto/16 :goto_a

    :sswitch_5
    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v5

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v6

    const/16 v8, 0x6d

    if-ne v10, v8, :cond_b

    add-float/2addr v5, v1

    add-float/2addr v6, v4

    :cond_b
    invoke-virtual {v14, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    nop

    nop

    nop

    nop

    nop

    if-ne v10, v8, :cond_c

    goto :goto_7

    :cond_c
    const/16 v7, 0x4c

    :goto_7
    move v1, v5

    move/from16 v19, v1

    move v4, v6

    move/from16 v20, v4

    move v5, v7

    move v6, v10

    move/from16 v21, v12

    move-object v0, v13

    move/from16 v22, v15

    goto/16 :goto_a

    :sswitch_6
    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v5

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v6

    if-ne v10, v7, :cond_d

    add-float/2addr v5, v1

    add-float/2addr v6, v4

    :cond_d
    invoke-virtual {v14, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    nop

    nop

    nop

    move v1, v5

    move v4, v6

    move v5, v10

    move v6, v5

    move/from16 v21, v12

    move-object v0, v13

    move/from16 v22, v15

    goto/16 :goto_a

    :sswitch_7
    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v5

    const/16 v6, 0x68

    if-ne v10, v6, :cond_e

    add-float/2addr v5, v1

    :cond_e
    invoke-virtual {v14, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    nop

    nop

    move v1, v5

    move v5, v10

    move v6, v5

    move/from16 v21, v12

    move-object v0, v13

    move/from16 v22, v15

    goto/16 :goto_a

    :sswitch_8
    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v2

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v3

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v5

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v6

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v7

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v9

    if-ne v10, v8, :cond_f

    add-float/2addr v2, v1

    add-float/2addr v3, v4

    add-float/2addr v5, v1

    add-float/2addr v6, v4

    add-float/2addr v7, v1

    add-float/2addr v9, v4

    move v8, v5

    move v11, v7

    move/from16 v16, v9

    move v9, v6

    goto :goto_8

    :cond_f
    move v8, v5

    move v11, v7

    move/from16 v16, v9

    move v9, v6

    :goto_8
    move-object/from16 v1, p1

    move v4, v8

    move v5, v9

    move v6, v11

    move/from16 v7, v16

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    nop

    nop

    nop

    nop

    nop

    move v2, v8

    move v3, v9

    move v5, v10

    move v6, v5

    move v1, v11

    move/from16 v21, v12

    move-object v0, v13

    move/from16 v22, v15

    move/from16 v4, v16

    goto :goto_a

    :sswitch_9
    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v11

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v8

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v9

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFlag(Ljava/lang/String;[I)Z

    move-result v16

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFlag(Ljava/lang/String;[I)Z

    move-result v17

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v2

    invoke-static {v0, v13}, Lher/mod/HerSvgPath;->nextFloat(Ljava/lang/String;[I)F

    move-result v3

    const/16 v5, 0x61

    if-ne v10, v5, :cond_10

    add-float/2addr v2, v1

    add-float/2addr v3, v4

    move v6, v2

    move v7, v3

    goto :goto_9

    :cond_10
    move v6, v2

    move v7, v3

    :goto_9
    float-to-double v2, v1

    float-to-double v4, v4

    move-object/from16 v22, v13

    float-to-double v12, v6

    move/from16 v23, v6

    move v1, v7

    move-wide v6, v12

    float-to-double v12, v1

    move/from16 v24, v1

    move v0, v8

    move v1, v9

    move-wide v8, v12

    float-to-double v11, v11

    move/from16 v25, v10

    move-wide v10, v11

    float-to-double v12, v0

    move-object/from16 v0, v22

    const/16 v21, 0x1

    move/from16 v22, v15

    float-to-double v14, v1

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v17}, Lher/mod/HerSvgPath;->arcToBezier(Landroid/graphics/Path;DDDDDDDZZ)V

    nop

    nop

    nop

    nop

    nop

    move/from16 v1, v23

    move v2, v1

    move/from16 v3, v24

    move v4, v3

    move/from16 v5, v25

    move v6, v5

    :goto_a
    move-object/from16 v14, p1

    move-object v13, v0

    move/from16 v12, v21

    move/from16 v15, v22

    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_11
    :goto_b
    return-void

    :sswitch_data_0
    .sparse-switch
        0x41 -> :sswitch_9
        0x43 -> :sswitch_8
        0x48 -> :sswitch_7
        0x4c -> :sswitch_6
        0x4d -> :sswitch_5
        0x51 -> :sswitch_4
        0x53 -> :sswitch_3
        0x54 -> :sswitch_2
        0x56 -> :sswitch_1
        0x5a -> :sswitch_0
        0x61 -> :sswitch_9
        0x63 -> :sswitch_8
        0x68 -> :sswitch_7
        0x6c -> :sswitch_6
        0x6d -> :sswitch_5
        0x71 -> :sswitch_4
        0x73 -> :sswitch_3
        0x74 -> :sswitch_2
        0x76 -> :sswitch_1
        0x7a -> :sswitch_0
    .end sparse-switch
.end method

.method private static skipWsAndCommas(Ljava/lang/String;[I)V
    .locals 4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    :goto_0
    const/4 v1, 0x0

    aget v2, p1, v1

    if-ge v2, v0, :cond_1

    aget v2, p1, v1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x20

    if-eq v2, v3, :cond_0

    const/16 v3, 0x9

    if-eq v2, v3, :cond_0

    const/16 v3, 0xd

    if-eq v2, v3, :cond_0

    const/16 v3, 0xa

    if-eq v2, v3, :cond_0

    const/16 v3, 0x2c

    if-ne v2, v3, :cond_1

    :cond_0
    aget v2, p1, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, p1, v1

    goto :goto_0

    :cond_1
    return-void
.end method
