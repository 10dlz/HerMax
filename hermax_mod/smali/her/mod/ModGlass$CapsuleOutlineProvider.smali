.class final Lher/mod/ModGlass$CapsuleOutlineProvider;
.super Landroid/view/ViewOutlineProvider;
.source "ModGlass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModGlass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CapsuleOutlineProvider"
.end annotation


# instance fields
.field private final insetX:F

.field private final insetY:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {p1, v0}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v0

    iput v0, p0, Lher/mod/ModGlass$CapsuleOutlineProvider;->insetX:F

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-static {p1, v0}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result p1

    iput p1, p0, Lher/mod/ModGlass$CapsuleOutlineProvider;->insetY:F

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 8

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    if-lez v0, :cond_1

    if-gtz p1, :cond_0

    goto :goto_0

    :cond_0
    iget v1, p0, Lher/mod/ModGlass$CapsuleOutlineProvider;->insetX:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget v1, p0, Lher/mod/ModGlass$CapsuleOutlineProvider;->insetY:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/lit8 v1, v3, 0x1

    sub-int/2addr v0, v3

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v0, v4, 0x1

    sub-int/2addr p1, v4

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v6

    sub-int p1, v6, v4

    int-to-float p1, p1

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v7, p1, v0

    move-object v2, p2

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method
