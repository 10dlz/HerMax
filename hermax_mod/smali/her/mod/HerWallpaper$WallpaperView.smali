.class public final Lher/mod/HerWallpaper$WallpaperView;
.super Landroid/widget/FrameLayout;
.source "HerWallpaper.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerWallpaper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WallpaperView"
.end annotation


# instance fields
.field private accel:Landroid/hardware/Sensor;

.field private alphaPct:I

.field private blurDp:I

.field private dimPct:I

.field private final dimView:Landroid/view/View;

.field private mode:I

.field private parallax:Z

.field private pattern:I

.field private final patternView:Lher/mod/HerWallpaper$PatternOverlayView;

.field private final photoIv:Landroid/widget/ImageView;

.field private sm:Landroid/hardware/SensorManager;

.field private smoothX:F

.field private smoothY:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput v0, p0, Lher/mod/HerWallpaper$WallpaperView;->smoothX:F

    iput v0, p0, Lher/mod/HerWallpaper$WallpaperView;->smoothY:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lher/mod/HerWallpaper$WallpaperView;->parallax:Z

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lher/mod/HerWallpaper$WallpaperView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lher/mod/HerWallpaper$PatternOverlayView;

    invoke-direct {v0, p1}, Lher/mod/HerWallpaper$PatternOverlayView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->patternView:Lher/mod/HerWallpaper$PatternOverlayView;

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->patternView:Lher/mod/HerWallpaper$PatternOverlayView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lher/mod/HerWallpaper$WallpaperView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->dimView:Landroid/view/View;

    iget-object p1, p0, Lher/mod/HerWallpaper$WallpaperView;->dimView:Landroid/view/View;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lher/mod/HerWallpaper$WallpaperView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lher/mod/HerWallpaper$WallpaperView;->reloadConfig()V

    return-void
.end method

.method private static clampF(FFF)F
    .locals 0

    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private syncSensor()V
    .locals 3

    iget-boolean v0, p0, Lher/mod/HerWallpaper$WallpaperView;->parallax:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget v0, p0, Lher/mod/HerWallpaper$WallpaperView;->mode:I

    if-eqz v0, :cond_0

    iget v0, p0, Lher/mod/HerWallpaper$WallpaperView;->mode:I

    const/4 v2, 0x6

    if-eq v0, v2, :cond_0

    invoke-virtual {p0}, Lher/mod/HerWallpaper$WallpaperView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lher/mod/HerWallpaper$WallpaperView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_4

    :try_start_0
    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->sm:Landroid/hardware/SensorManager;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lher/mod/HerWallpaper$WallpaperView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "sensor"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->sm:Landroid/hardware/SensorManager;

    :cond_1
    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->sm:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->accel:Landroid/hardware/Sensor;

    if-nez v0, :cond_2

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->sm:Landroid/hardware/SensorManager;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->accel:Landroid/hardware/Sensor;

    :cond_2
    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->sm:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->accel:Landroid/hardware/Sensor;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->sm:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->sm:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lher/mod/HerWallpaper$WallpaperView;->accel:Landroid/hardware/Sensor;

    const/4 v2, 0x2

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_3
    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    const v1, 0x3f88f5c3    # 1.07f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleX(F)V

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleY(F)V

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->patternView:Lher/mod/HerWallpaper$PatternOverlayView;

    const v1, 0x3f866666    # 1.05f

    invoke-virtual {v0, v1}, Lher/mod/HerWallpaper$PatternOverlayView;->setScaleX(F)V

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->patternView:Lher/mod/HerWallpaper$PatternOverlayView;

    invoke-virtual {v0, v1}, Lher/mod/HerWallpaper$PatternOverlayView;->setScaleY(F)V

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->sm:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->sm:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    :cond_5
    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleX(F)V

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleY(F)V

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setTranslationX(F)V

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setTranslationY(F)V

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->patternView:Lher/mod/HerWallpaper$PatternOverlayView;

    invoke-virtual {v0, v1}, Lher/mod/HerWallpaper$PatternOverlayView;->setScaleX(F)V

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->patternView:Lher/mod/HerWallpaper$PatternOverlayView;

    invoke-virtual {v0, v1}, Lher/mod/HerWallpaper$PatternOverlayView;->setScaleY(F)V

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->patternView:Lher/mod/HerWallpaper$PatternOverlayView;

    invoke-virtual {v0, v2}, Lher/mod/HerWallpaper$PatternOverlayView;->setTranslationX(F)V

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->patternView:Lher/mod/HerWallpaper$PatternOverlayView;

    invoke-virtual {v0, v2}, Lher/mod/HerWallpaper$PatternOverlayView;->setTranslationY(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :goto_1
    nop

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 0

    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    invoke-direct {p0}, Lher/mod/HerWallpaper$WallpaperView;->syncSensor()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->sm:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->sm:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 3

    if-eqz p1, :cond_1

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    if-eqz v0, :cond_1

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    array-length v0, v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    neg-float v0, v0

    const v1, 0x3fb33333    # 1.4f

    mul-float/2addr v0, v1

    const/high16 v1, -0x3ec00000    # -12.0f

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v0, v1, v2}, Lher/mod/HerWallpaper$WallpaperView;->clampF(FFF)F

    move-result v0

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x1

    aget p1, p1, v1

    const/high16 v1, 0x40900000    # 4.5f

    sub-float/2addr p1, v1

    const v1, 0x3f8ccccd    # 1.1f

    mul-float/2addr p1, v1

    const/high16 v1, -0x3ee00000    # -10.0f

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p1, v1, v2}, Lher/mod/HerWallpaper$WallpaperView;->clampF(FFF)F

    move-result p1

    iget v1, p0, Lher/mod/HerWallpaper$WallpaperView;->smoothX:F

    iget v2, p0, Lher/mod/HerWallpaper$WallpaperView;->smoothX:F

    sub-float/2addr v0, v2

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    iput v1, p0, Lher/mod/HerWallpaper$WallpaperView;->smoothX:F

    iget v0, p0, Lher/mod/HerWallpaper$WallpaperView;->smoothY:F

    iget v1, p0, Lher/mod/HerWallpaper$WallpaperView;->smoothY:F

    sub-float/2addr p1, v1

    mul-float/2addr p1, v2

    add-float/2addr v0, p1

    iput v0, p0, Lher/mod/HerWallpaper$WallpaperView;->smoothY:F

    invoke-virtual {p0}, Lher/mod/HerWallpaper$WallpaperView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    iget v1, p0, Lher/mod/HerWallpaper$WallpaperView;->smoothX:F

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTranslationX(F)V

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    iget v1, p0, Lher/mod/HerWallpaper$WallpaperView;->smoothY:F

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTranslationY(F)V

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->patternView:Lher/mod/HerWallpaper$PatternOverlayView;

    iget v1, p0, Lher/mod/HerWallpaper$WallpaperView;->smoothX:F

    mul-float/2addr v1, p1

    const v2, 0x3f0ccccd    # 0.55f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lher/mod/HerWallpaper$PatternOverlayView;->setTranslationX(F)V

    iget-object v0, p0, Lher/mod/HerWallpaper$WallpaperView;->patternView:Lher/mod/HerWallpaper$PatternOverlayView;

    iget v1, p0, Lher/mod/HerWallpaper$WallpaperView;->smoothY:F

    mul-float/2addr v1, p1

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lher/mod/HerWallpaper$PatternOverlayView;->setTranslationY(F)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public reloadConfig()V
    .locals 6

    invoke-virtual {p0}, Lher/mod/HerWallpaper$WallpaperView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerWallpaper;->getMode(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerWallpaper$WallpaperView;->mode:I

    invoke-static {v0}, Lher/mod/HerWallpaper;->getDim(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerWallpaper$WallpaperView;->dimPct:I

    invoke-static {v0}, Lher/mod/HerWallpaper;->getBlur(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerWallpaper$WallpaperView;->blurDp:I

    invoke-static {v0}, Lher/mod/HerWallpaper;->getAlphaPct(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerWallpaper$WallpaperView;->alphaPct:I

    invoke-static {v0}, Lher/mod/HerWallpaper;->getPattern(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lher/mod/HerWallpaper$WallpaperView;->pattern:I

    invoke-static {v0}, Lher/mod/HerWallpaper;->isParallaxOn(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, p0, Lher/mod/HerWallpaper$WallpaperView;->parallax:Z

    iget v1, p0, Lher/mod/HerWallpaper$WallpaperView;->mode:I

    const/16 v2, 0x8

    if-nez v1, :cond_0

    invoke-virtual {p0, v2}, Lher/mod/HerWallpaper$WallpaperView;->setVisibility(I)V

    invoke-direct {p0}, Lher/mod/HerWallpaper$WallpaperView;->syncSensor()V

    return-void

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lher/mod/HerWallpaper$WallpaperView;->setVisibility(I)V

    iget v1, p0, Lher/mod/HerWallpaper$WallpaperView;->alphaPct:I

    int-to-float v1, v1

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v1, v3

    iget-object v4, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    invoke-virtual {v4, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    iget-object v4, p0, Lher/mod/HerWallpaper$WallpaperView;->patternView:Lher/mod/HerWallpaper$PatternOverlayView;

    invoke-virtual {v4, v1}, Lher/mod/HerWallpaper$PatternOverlayView;->setAlpha(F)V

    iget v1, p0, Lher/mod/HerWallpaper$WallpaperView;->mode:I

    const/4 v4, 0x7

    const/4 v5, 0x0

    if-ne v1, v4, :cond_1

    invoke-static {v0}, Lher/mod/HerWallpaper;->hasCustomPhoto(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget v1, p0, Lher/mod/HerWallpaper$WallpaperView;->blurDp:I

    invoke-static {v0, v1}, Lher/mod/HerWallpaper;->-$$Nest$smloadCustomBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v4, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    invoke-virtual {v4, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v1, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v1, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    iget v4, p0, Lher/mod/HerWallpaper$WallpaperView;->mode:I

    invoke-static {v0, v4}, Lher/mod/HerWallpaper;->buildPresetDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1f

    if-lt v1, v4, :cond_3

    iget v1, p0, Lher/mod/HerWallpaper$WallpaperView;->blurDp:I

    if-lez v1, :cond_2

    iget v1, p0, Lher/mod/HerWallpaper$WallpaperView;->blurDp:I

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v4

    iget-object v4, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v1, v1, v5}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/ImageView;->setRenderEffect(Landroid/graphics/RenderEffect;)V

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lher/mod/HerWallpaper$WallpaperView;->photoIv:Landroid/widget/ImageView;

    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setRenderEffect(Landroid/graphics/RenderEffect;)V

    :cond_3
    :goto_1
    iget-object v1, p0, Lher/mod/HerWallpaper$WallpaperView;->patternView:Lher/mod/HerWallpaper$PatternOverlayView;

    iget v4, p0, Lher/mod/HerWallpaper$WallpaperView;->pattern:I

    invoke-static {v0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v0

    iget-boolean v0, v0, Lher/mod/HerTheme;->isDark:Z

    invoke-virtual {v1, v4, v0}, Lher/mod/HerWallpaper$PatternOverlayView;->setPattern(IZ)V

    iget v0, p0, Lher/mod/HerWallpaper$WallpaperView;->dimPct:I

    int-to-float v0, v0

    div-float/2addr v0, v3

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget-object v1, p0, Lher/mod/HerWallpaper$WallpaperView;->dimView:Landroid/view/View;

    const/16 v3, 0x9

    const/16 v4, 0xe

    invoke-static {v0, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-direct {p0}, Lher/mod/HerWallpaper$WallpaperView;->syncSensor()V

    invoke-virtual {p0}, Lher/mod/HerWallpaper$WallpaperView;->invalidate()V

    return-void
.end method
