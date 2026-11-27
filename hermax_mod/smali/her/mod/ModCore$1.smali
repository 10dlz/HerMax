.class Lher/mod/ModCore$1;
.super Landroid/view/ViewOutlineProvider;
.source "ModCore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModCore;->applyBottomBarNow(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$radPx:F


# direct methods
.method constructor <init>(F)V
    .locals 0

    .line 542
    iput p1, p0, Lher/mod/ModCore$1;->val$radPx:F

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 6

    .line 545
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    .line 546
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    .line 547
    if-lez v3, :cond_0

    if-lez v4, :cond_0

    .line 548
    iget p1, p0, Lher/mod/ModCore$1;->val$radPx:F

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 549
    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    .line 551
    :cond_0
    return-void
.end method
