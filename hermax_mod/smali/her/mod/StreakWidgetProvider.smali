.class public Lher/mod/StreakWidgetProvider;
.super Landroid/appwidget/AppWidgetProvider;
.source "StreakWidgetProvider.java"


# static fields
.field private static volatile lastWidgetPushMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide/16 v0, 0x0

    sput-wide v0, Lher/mod/StreakWidgetProvider;->lastWidgetPushMs:J

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    return-void
.end method

.method private static drawMiniPill(Landroid/graphics/Canvas;FFFFLjava/lang/String;II)V
    .locals 4

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    const-string v2, "sans-serif-medium"

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v2, 0x41333333    # 11.2f

    mul-float/2addr v2, p4

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v0, p7}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p7

    const/high16 v2, 0x41300000    # 11.0f

    mul-float/2addr p4, v2

    new-instance v2, Landroid/graphics/RectF;

    add-float/2addr p7, p1

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, p4

    add-float/2addr p7, v3

    add-float v3, p2, p3

    invoke-direct {v2, p1, p2, p7, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v1}, Landroid/graphics/Paint;-><init>(I)V

    sget-object p7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {p2, p6}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p6, 0x3f000000    # 0.5f

    mul-float/2addr p3, p6

    invoke-virtual {p0, v2, p3, p3, p2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p2

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    iget p7, p2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget p2, p2, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr p7, p2

    mul-float/2addr p7, p6

    sub-float/2addr p3, p7

    add-float/2addr p1, p4

    invoke-virtual {p0, p5, p1, p3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static renderWidgetCard(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 31

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v6

    const/high16 v0, 0x439e0000    # 316.0f

    mul-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v0, 0x430a0000    # 138.0f

    mul-float/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v3

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v10}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v11

    nop

    nop

    const/4 v5, 0x0

    :try_start_0
    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaks;->ensureLoaded(Landroid/content/Context;)V

    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaks;->countActiveStreaks(Landroid/content/Context;)I

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaksV2;->getFreezeCount(Landroid/content/Context;)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    move v7, v5

    :goto_0
    move v0, v5

    :goto_1
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v8

    const/16 v9, 0xb

    invoke-virtual {v8, v9}, Ljava/util/Calendar;->get(I)I

    move-result v9

    rsub-int/lit8 v9, v9, 0x17

    const/4 v12, 0x1

    invoke-static {v12, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    const/16 v13, 0xc

    invoke-virtual {v8, v13}, Ljava/util/Calendar;->get(I)I

    move-result v8

    rsub-int/lit8 v8, v8, 0x3b

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    const/high16 v14, 0x41d00000    # 26.0f

    mul-float/2addr v14, v6

    const/high16 v15, 0x3fc00000    # 1.5f

    mul-float/2addr v15, v6

    new-instance v5, Landroid/graphics/RectF;

    int-to-float v2, v2

    sub-float v13, v2, v15

    int-to-float v3, v3

    sub-float v1, v3, v15

    invoke-direct {v5, v15, v15, v13, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v12}, Landroid/graphics/Paint;-><init>(I)V

    iget v13, v11, Lher/mod/HerTheme;->surfaceCard:I

    iget v15, v11, Lher/mod/HerTheme;->primaryContainer:I

    const v12, 0x3f0f5c29    # 0.56f

    invoke-static {v13, v15, v12}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v22

    new-instance v16, Landroid/graphics/LinearGradient;

    iget v12, v11, Lher/mod/HerTheme;->surfaceCard:I

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/16 v18, 0x0

    move/from16 v19, v2

    move/from16 v20, v3

    move/from16 v21, v12

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v2, v16

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {v4, v5, v14, v14, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual {v4}, Landroid/graphics/Canvas;->save()I

    move-result v1

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v5, v14, v14, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    invoke-virtual {v4, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    const v3, 0x3f570a3d    # 0.84f

    mul-float v25, v19, v3

    const v3, 0x3e75c28f    # 0.24f

    mul-float v26, v20, v3

    const v3, 0x3ee66666    # 0.45f

    mul-float v27, v19, v3

    new-instance v24, Landroid/graphics/RadialGradient;

    iget v3, v11, Lher/mod/HerTheme;->flameInk:I

    const v12, 0xffffff

    and-int/2addr v3, v12

    const/high16 v13, 0x2e000000

    or-int v28, v3, v13

    const/16 v29, 0x0

    sget-object v30, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v24 .. v30}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move/from16 v16, v12

    move-object/from16 v12, v24

    move/from16 v3, v25

    move/from16 v13, v26

    move/from16 v15, v27

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {v4, v3, v13, v15, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v3, v6

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v3, v11, Lher/mod/HerTheme;->primaryAccent:I

    and-int v3, v3, v16

    const/high16 v12, 0x1d000000

    or-int/2addr v3, v12

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3f6147ae    # 0.88f

    mul-float v3, v3, v19

    const v12, 0x3f51eb85    # 0.82f

    mul-float v12, v12, v20

    const v13, 0x3eb851ec    # 0.36f

    mul-float v13, v13, v20

    invoke-virtual {v4, v3, v12, v13, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v13, 0x3f147ae1    # 0.58f

    mul-float v13, v13, v20

    invoke-virtual {v4, v3, v12, v13, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v4, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    new-instance v1, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v1, v3}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v2, 0x3f8ccccd    # 1.1f

    mul-float/2addr v2, v6

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v2, v11, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v4, v5, v14, v14, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/high16 v1, 0x42500000    # 52.0f

    mul-float/2addr v1, v6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    new-instance v5, Lher/mod/HerShapes$ScallopedDrawable;

    iget v12, v11, Lher/mod/HerTheme;->flameBg:I

    iget v13, v11, Lher/mod/HerTheme;->flameInk:I

    const/16 v15, 0xa

    move/from16 v16, v1

    const/16 v1, 0xc

    invoke-direct {v5, v12, v13, v15, v1}, Lher/mod/HerShapes$ScallopedDrawable;-><init>(IIII)V

    add-int v1, v2, v16

    add-int v12, v3, v16

    invoke-virtual {v5, v2, v3, v1, v12}, Lher/mod/HerShapes$ScallopedDrawable;->setBounds(IIII)V

    invoke-virtual {v5, v4}, Lher/mod/HerShapes$ScallopedDrawable;->draw(Landroid/graphics/Canvas;)V

    new-instance v5, Landroid/graphics/Paint;

    const/4 v12, 0x1

    invoke-direct {v5, v12}, Landroid/graphics/Paint;-><init>(I)V

    const-string v13, "sans-serif-medium"

    invoke-static {v13, v12}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v5, v13}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v12, v11, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v12, 0x419c0000    # 19.5f

    mul-float/2addr v12, v6

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setTextSize(F)V

    if-lez v7, :cond_0

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u0410\u043a\u0442\u0438\u0432\u043d\u044b\u0445 \u0441\u0435\u0440\u0438\u0439: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_2

    :cond_0
    const-string v12, "\u041e\u0433\u043e\u043d\u044c\u043a\u0438 1-\u043d\u0430-1"

    :goto_2
    int-to-float v1, v1

    const/high16 v13, 0x41600000    # 14.0f

    mul-float/2addr v13, v6

    add-float/2addr v1, v13

    int-to-float v3, v3

    const/high16 v13, 0x41c80000    # 25.0f

    mul-float/2addr v13, v6

    add-float/2addr v13, v3

    invoke-virtual {v4, v12, v1, v13, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    new-instance v5, Landroid/graphics/Paint;

    const/4 v12, 0x1

    invoke-direct {v5, v12}, Landroid/graphics/Paint;-><init>(I)V

    const-string v12, "sans-serif"

    const/4 v13, 0x0

    invoke-static {v12, v13}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v12, v11, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v12, 0x41480000    # 12.5f

    mul-float/2addr v12, v6

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setTextSize(F)V

    if-lez v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u0414\u043e \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0434\u043d\u044f: "

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " \u0447 "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u043c"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_3

    :cond_1
    const-string v7, "\u041e\u0431\u0449\u0430\u0439\u0442\u0435\u0441\u044c 3 \u0434\u043d\u044f \u043f\u043e\u0434\u0440\u044f\u0434 \u0434\u043b\u044f \u0441\u0442\u0430\u0440\u0442\u0430 \u043e\u0433\u043e\u043d\u044c\u043a\u0430"

    :goto_3
    const/high16 v8, 0x42300000    # 44.0f

    mul-float/2addr v8, v6

    add-float/2addr v3, v8

    invoke-virtual {v4, v7, v1, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v1, 0x42280000    # 42.0f

    mul-float/2addr v1, v6

    sub-float v3, v20, v1

    nop

    int-to-float v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0417\u0430\u043c\u043e\u0440\u043e\u0437\u043e\u043a: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget v8, v11, Lher/mod/HerTheme;->primaryContainer:I

    iget v9, v11, Lher/mod/HerTheme;->primaryAccent:I

    move-object v2, v4

    move v5, v14

    move v4, v3

    move v3, v1

    invoke-static/range {v2 .. v9}, Lher/mod/StreakWidgetProvider;->drawMiniPill(Landroid/graphics/Canvas;FFFFLjava/lang/String;II)V

    const/high16 v0, 0x42ec0000    # 118.0f

    mul-float/2addr v0, v6

    add-float/2addr v3, v0

    iget v8, v11, Lher/mod/HerTheme;->surfaceElevated:I

    iget v9, v11, Lher/mod/HerTheme;->textSecondary:I

    const-string v7, "HerMax 2.7.0"

    invoke-static/range {v2 .. v9}, Lher/mod/StreakWidgetProvider;->drawMiniPill(Landroid/graphics/Canvas;FFFFLjava/lang/String;II)V

    return-object v10
.end method

.method public static requestUpdate(Landroid/content/Context;)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lher/mod/StreakWidgetProvider;->lastWidgetPushMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2ee0

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    return-void

    :cond_1
    sput-wide v0, Lher/mod/StreakWidgetProvider;->lastWidgetPushMs:J

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lher/mod/StreakWidgetProvider;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v1

    if-eqz v1, :cond_2

    array-length v2, v1

    if-lez v2, :cond_2

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget v4, v1, v3

    invoke-static {p0, v0, v4}, Lher/mod/StreakWidgetProvider;->updateSingleWidget(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_2
    nop

    return-void
.end method

.method private static updateSingleWidget(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)V
    .locals 5

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "her_streak_widget"

    const-string v2, "layout"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    invoke-static {p0}, Lher/mod/StreakWidgetProvider;->renderWidgetCard(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v0

    const v2, 0x1020006

    invoke-virtual {v1, v2, v0}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_1

    const/high16 v3, 0x14000000

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    nop

    nop

    const/16 v3, 0x9c5

    const/high16 v4, 0xc000000

    invoke-static {p0, v3, v0, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    :cond_1
    invoke-virtual {p1, p2, v1}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void
.end method


# virtual methods
.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 3

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    if-nez p3, :cond_0

    goto :goto_1

    :cond_0
    array-length v0, p3

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget v2, p3, v1

    invoke-static {p1, p2, v2}, Lher/mod/StreakWidgetProvider;->updateSingleWidget(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    :goto_1
    return-void
.end method
