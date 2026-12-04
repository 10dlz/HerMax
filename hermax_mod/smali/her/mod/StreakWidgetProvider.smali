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
    .locals 27

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v10

    const/high16 v0, 0x439e0000    # 316.0f

    mul-float/2addr v0, v10

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v0, 0x430a0000    # 138.0f

    mul-float/2addr v0, v10

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v3

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v11

    new-instance v12, Landroid/graphics/Canvas;

    invoke-direct {v12, v11}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v13

    nop

    nop

    const/4 v4, 0x0

    :try_start_0
    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaks;->ensureLoaded(Landroid/content/Context;)V

    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaks;->countActiveStreaks(Landroid/content/Context;)I

    move-result v5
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

    move v5, v4

    :goto_0
    move v0, v4

    :goto_1
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v6

    const/16 v7, 0xb

    invoke-virtual {v6, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    rsub-int/lit8 v7, v7, 0x17

    const/4 v8, 0x1

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/16 v9, 0xc

    invoke-virtual {v6, v9}, Ljava/util/Calendar;->get(I)I

    move-result v6

    rsub-int/lit8 v6, v6, 0x3b

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/high16 v14, 0x41d00000    # 26.0f

    mul-float/2addr v14, v10

    const/high16 v15, 0x3fc00000    # 1.5f

    mul-float/2addr v15, v10

    new-instance v4, Landroid/graphics/RectF;

    int-to-float v2, v2

    sub-float v9, v2, v15

    int-to-float v3, v3

    sub-float v1, v3, v15

    invoke-direct {v4, v15, v15, v9, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v8}, Landroid/graphics/Paint;-><init>(I)V

    iget v9, v13, Lher/mod/HerTheme;->surfaceCard:I

    iget v15, v13, Lher/mod/HerTheme;->primaryContainer:I

    const v8, 0x3f0f5c29    # 0.56f

    invoke-static {v9, v15, v8}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v22

    new-instance v8, Landroid/graphics/LinearGradient;

    iget v9, v13, Lher/mod/HerTheme;->surfaceCard:I

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v16, v8

    move/from16 v19, v2

    move/from16 v20, v3

    move/from16 v21, v9

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {v12, v4, v14, v14, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual {v12}, Landroid/graphics/Canvas;->save()I

    move-result v1

    new-instance v8, Landroid/graphics/Path;

    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V

    sget-object v9, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v8, v4, v14, v14, v9}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    invoke-virtual {v12, v8}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    new-instance v8, Landroid/graphics/Paint;

    const/4 v9, 0x1

    invoke-direct {v8, v9}, Landroid/graphics/Paint;-><init>(I)V

    const v9, 0x3f570a3d    # 0.84f

    mul-float/2addr v9, v2

    const v15, 0x3e75c28f    # 0.24f

    mul-float/2addr v15, v3

    const v16, 0x3ee66666    # 0.45f

    move-object/from16 v23, v11

    mul-float v11, v2, v16

    move/from16 v24, v0

    new-instance v0, Landroid/graphics/RadialGradient;

    move/from16 v25, v6

    iget v6, v13, Lher/mod/HerTheme;->flameInk:I

    const v26, 0xffffff

    and-int v6, v6, v26

    const/high16 v16, 0x2e000000

    or-int v20, v6, v16

    const/16 v21, 0x0

    sget-object v22, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v16, v0

    move/from16 v17, v9

    move/from16 v18, v15

    move/from16 v19, v11

    invoke-direct/range {v16 .. v22}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {v12, v9, v15, v11, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-direct {v0, v6}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v6, 0x3f99999a    # 1.2f

    mul-float/2addr v6, v10

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v6, v13, Lher/mod/HerTheme;->primaryAccent:I

    and-int v6, v6, v26

    const/high16 v8, 0x1d000000

    or-int/2addr v6, v8

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setColor(I)V

    const v6, 0x3f6147ae    # 0.88f

    mul-float/2addr v2, v6

    const v6, 0x3f51eb85    # 0.82f

    mul-float/2addr v6, v3

    const v8, 0x3eb851ec    # 0.36f

    mul-float/2addr v8, v3

    invoke-virtual {v12, v2, v6, v8, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v8, 0x3f147ae1    # 0.58f

    mul-float/2addr v8, v3

    invoke-virtual {v12, v2, v6, v8, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {v12, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, 0x3f8ccccd    # 1.1f

    mul-float/2addr v1, v10

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v1, v13, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v12, v4, v14, v14, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/high16 v0, 0x42500000    # 52.0f

    mul-float/2addr v0, v10

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/high16 v1, 0x41900000    # 18.0f

    mul-float/2addr v1, v10

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float/2addr v2, v10

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v4, Lher/mod/HerShapes$ScallopedDrawable;

    iget v6, v13, Lher/mod/HerTheme;->flameBg:I

    iget v8, v13, Lher/mod/HerTheme;->flameInk:I

    const/16 v9, 0xa

    const/16 v11, 0xc

    invoke-direct {v4, v6, v8, v9, v11}, Lher/mod/HerShapes$ScallopedDrawable;-><init>(IIII)V

    add-int v6, v1, v0

    add-int/2addr v0, v2

    invoke-virtual {v4, v1, v2, v6, v0}, Lher/mod/HerShapes$ScallopedDrawable;->setBounds(IIII)V

    invoke-virtual {v4, v12}, Lher/mod/HerShapes$ScallopedDrawable;->draw(Landroid/graphics/Canvas;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    const-string v8, "sans-serif-medium"

    invoke-static {v8, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v4, v13, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x419c0000    # 19.5f

    mul-float/2addr v4, v10

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    if-lez v5, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0410\u043a\u0442\u0438\u0432\u043d\u044b\u0445 \u0441\u0435\u0440\u0438\u0439: "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_0
    const-string v4, "\u041e\u0433\u043e\u043d\u044c\u043a\u0438 1-\u043d\u0430-1"

    :goto_2
    int-to-float v6, v6

    const/high16 v8, 0x41600000    # 14.0f

    mul-float/2addr v8, v10

    add-float/2addr v6, v8

    int-to-float v2, v2

    const/high16 v8, 0x41c80000    # 25.0f

    mul-float/2addr v8, v10

    add-float/2addr v8, v2

    invoke-virtual {v12, v4, v6, v8, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    const-string v4, "sans-serif"

    const/4 v8, 0x0

    invoke-static {v4, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v4, v13, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x41480000    # 12.5f

    mul-float/2addr v4, v10

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    if-lez v5, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0414\u043e \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0434\u043d\u044f: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u0447 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move/from16 v5, v25

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u043c"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    :cond_1
    const-string v4, "\u041e\u0431\u0449\u0430\u0439\u0442\u0435\u0441\u044c 3 \u0434\u043d\u044f \u043f\u043e\u0434\u0440\u044f\u0434 \u0434\u043b\u044f \u0441\u0442\u0430\u0440\u0442\u0430 \u043e\u0433\u043e\u043d\u044c\u043a\u0430"

    :goto_3
    const/high16 v5, 0x42300000    # 44.0f

    mul-float/2addr v5, v10

    add-float/2addr v2, v5

    invoke-virtual {v12, v4, v6, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v0, 0x42280000    # 42.0f

    mul-float/2addr v0, v10

    sub-float v0, v3, v0

    nop

    int-to-float v1, v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0417\u0430\u043c\u043e\u0440\u043e\u0437\u043e\u043a: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v4, v24

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget v8, v13, Lher/mod/HerTheme;->primaryContainer:I

    iget v9, v13, Lher/mod/HerTheme;->primaryAccent:I

    move-object v2, v12

    move v3, v1

    move v4, v0

    move v5, v14

    move v6, v10

    invoke-static/range {v2 .. v9}, Lher/mod/StreakWidgetProvider;->drawMiniPill(Landroid/graphics/Canvas;FFFFLjava/lang/String;II)V

    const/high16 v2, 0x42ec0000    # 118.0f

    mul-float/2addr v2, v10

    add-float v3, v1, v2

    iget v8, v13, Lher/mod/HerTheme;->surfaceElevated:I

    iget v9, v13, Lher/mod/HerTheme;->textSecondary:I

    const-string v7, "HerMax 2.5"

    move-object v2, v12

    invoke-static/range {v2 .. v9}, Lher/mod/StreakWidgetProvider;->drawMiniPill(Landroid/graphics/Canvas;FFFFLjava/lang/String;II)V

    return-object v23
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
