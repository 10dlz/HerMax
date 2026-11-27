.class public final Lher/mod/ModZoom;
.super Ljava/lang/Object;
.source "ModZoom.java"


# static fields
.field public static final KEY_UI_ZOOM:Ljava/lang/String; = "ui_zoom"

.field private static volatile baseCaptured:Z

.field private static volatile baseDensity:F

.field private static volatile baseDensityDpi:I

.field private static volatile baseFontScale:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    const/4 v0, 0x0

    sput-boolean v0, Lher/mod/ModZoom;->baseCaptured:Z

    .line 16
    const/4 v1, 0x0

    sput v1, Lher/mod/ModZoom;->baseDensity:F

    .line 17
    const/high16 v1, 0x3f800000    # 1.0f

    sput v1, Lher/mod/ModZoom;->baseFontScale:F

    .line 18
    sput v0, Lher/mod/ModZoom;->baseDensityDpi:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyToContext(Landroid/content/Context;)V
    .locals 1

    .line 96
    if-nez p0, :cond_0

    return-void

    .line 98
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lher/mod/ModZoom;->applyToResources(Landroid/content/res/Resources;)V

    .line 99
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 100
    if-eqz v0, :cond_1

    if-eq v0, p0, :cond_1

    .line 101
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0}, Lher/mod/ModZoom;->applyToResources(Landroid/content/res/Resources;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 103
    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    .line 104
    return-void
.end method

.method public static applyToResources(Landroid/content/res/Resources;)V
    .locals 4

    .line 61
    if-nez p0, :cond_0

    return-void

    .line 63
    :cond_0
    :try_start_0
    invoke-static {p0}, Lher/mod/ModZoom;->captureBaseIfNeeded(Landroid/content/res/Resources;)V

    .line 64
    sget-boolean v0, Lher/mod/ModZoom;->baseCaptured:Z

    if-eqz v0, :cond_6

    sget v0, Lher/mod/ModZoom;->baseDensity:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    goto :goto_0

    .line 66
    :cond_1
    const/4 v0, 0x0

    invoke-static {v0}, Lher/mod/ModZoom;->getZoomPercent(Landroid/content/Context;)I

    move-result v0

    .line 67
    const/16 v2, 0x64

    if-ne v0, v2, :cond_2

    sget v3, Lher/mod/ModZoom;->baseDensity:F

    cmpg-float v1, v3, v1

    if-gtz v1, :cond_2

    return-void

    .line 68
    :cond_2
    int-to-float v1, v0

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v1, v3

    .line 69
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 70
    if-nez p0, :cond_3

    return-void

    .line 73
    :cond_3
    if-ne v0, v2, :cond_4

    iget v0, p0, Landroid/util/DisplayMetrics;->density:F

    sget v2, Lher/mod/ModZoom;->baseDensity:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v2, 0x3b83126f    # 0.004f

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_4

    .line 74
    return-void

    .line 78
    :cond_4
    iget v0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    if-lez v0, :cond_5

    .line 79
    iget v0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    sget v2, Lher/mod/ModZoom;->baseDensity:F

    const/high16 v3, 0x439a0000    # 308.0f

    mul-float/2addr v2, v3

    div-float/2addr v0, v2

    .line 80
    const v2, 0x3f59999a    # 0.85f

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_5

    cmpl-float v2, v1, v0

    if-lez v2, :cond_5

    .line 81
    move v1, v0

    .line 85
    :cond_5
    sget v0, Lher/mod/ModZoom;->baseDensity:F

    mul-float/2addr v0, v1

    .line 86
    sget v2, Lher/mod/ModZoom;->baseDensityDpi:I

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v2, 0x78

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 87
    sget v2, Lher/mod/ModZoom;->baseFontScale:F

    mul-float/2addr v2, v0

    .line 89
    iput v0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 90
    iput v2, p0, Landroid/util/DisplayMetrics;->scaledDensity:F

    .line 91
    iput v1, p0, Landroid/util/DisplayMetrics;->densityDpi:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 64
    :cond_6
    :goto_0
    return-void

    .line 92
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 93
    return-void
.end method

.method private static declared-synchronized captureBaseIfNeeded(Landroid/content/res/Resources;)V
    .locals 3

    const-class v0, Lher/mod/ModZoom;

    monitor-enter v0

    .line 42
    :try_start_0
    sget-boolean v1, Lher/mod/ModZoom;->baseCaptured:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    sget v1, Lher/mod/ModZoom;->baseDensity:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    monitor-exit v0

    return-void

    .line 43
    :cond_0
    nop

    .line 45
    :try_start_1
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 46
    goto :goto_0

    :catchall_0
    move-exception v1

    const/4 v1, 0x0

    .line 47
    :goto_0
    if-nez v1, :cond_1

    if-eqz p0, :cond_1

    .line 48
    :try_start_2
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 50
    :cond_1
    :goto_1
    if-eqz v1, :cond_5

    :try_start_3
    iget p0, v1, Landroid/util/DisplayMetrics;->density:F

    cmpl-float p0, p0, v2

    if-lez p0, :cond_5

    .line 51
    iget p0, v1, Landroid/util/DisplayMetrics;->density:F

    sput p0, Lher/mod/ModZoom;->baseDensity:F

    .line 52
    iget p0, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    if-lez p0, :cond_2

    iget p0, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    goto :goto_2

    :cond_2
    iget p0, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x43200000    # 160.0f

    mul-float/2addr p0, v2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    :goto_2
    sput p0, Lher/mod/ModZoom;->baseDensityDpi:I

    .line 53
    iget p0, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr p0, v1

    .line 54
    const v1, 0x3f333333    # 0.7f

    cmpg-float v1, p0, v1

    if-ltz v1, :cond_3

    const v1, 0x3fe66666    # 1.8f

    cmpl-float v1, p0, v1

    if-lez v1, :cond_4

    :cond_3
    const/high16 p0, 0x3f800000    # 1.0f

    .line 55
    :cond_4
    sput p0, Lher/mod/ModZoom;->baseFontScale:F

    .line 56
    const/4 p0, 0x1

    sput-boolean p0, Lher/mod/ModZoom;->baseCaptured:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 58
    :cond_5
    monitor-exit v0

    return-void

    .line 41
    :catchall_2
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static getZoomPercent(Landroid/content/Context;)I
    .locals 2

    .line 23
    const-string v0, "ui_zoom"

    const/16 v1, 0x64

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    .line 24
    const/16 v0, 0x55

    if-ge p0, v0, :cond_0

    return v0

    .line 25
    :cond_0
    const/16 v0, 0x82

    if-le p0, v0, :cond_1

    return v0

    .line 26
    :cond_1
    return p0
.end method

.method public static setZoomPercent(Landroid/content/Context;I)V
    .locals 1

    .line 30
    const/16 v0, 0x55

    if-ge p1, v0, :cond_0

    move p1, v0

    .line 31
    :cond_0
    const/16 v0, 0x82

    if-le p1, v0, :cond_1

    move p1, v0

    .line 32
    :cond_1
    const-string v0, "ui_zoom"

    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 33
    invoke-static {}, Lher/mod/ModPrefs;->bumpConfigVersion()V

    .line 35
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 36
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0}, Lher/mod/ModZoom;->applyToResources(Landroid/content/res/Resources;)V

    .line 37
    :cond_2
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0}, Lher/mod/ModZoom;->applyToResources(Landroid/content/res/Resources;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 38
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 39
    return-void
.end method
