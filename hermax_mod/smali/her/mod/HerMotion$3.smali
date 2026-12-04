.class Lher/mod/HerMotion$3;
.super Ljava/lang/Object;
.source "HerMotion.java"

# interfaces
.implements Lher/mod/HerMotion$SpringUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerMotion;->bindExpressiveIslandTouch(Landroid/view/View;Landroid/graphics/drawable/GradientDrawable;Landroid/graphics/drawable/GradientDrawable;[FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activeRadiusPx:F

.field final synthetic val$content:Landroid/graphics/drawable/GradientDrawable;

.field final synthetic val$live:[F

.field final synthetic val$mask:Landroid/graphics/drawable/GradientDrawable;

.field final synthetic val$restRadii:[F


# direct methods
.method constructor <init>([F[FFLandroid/graphics/drawable/GradientDrawable;Landroid/graphics/drawable/GradientDrawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerMotion$3;->val$live:[F

    iput-object p2, p0, Lher/mod/HerMotion$3;->val$restRadii:[F

    iput p3, p0, Lher/mod/HerMotion$3;->val$activeRadiusPx:F

    iput-object p4, p0, Lher/mod/HerMotion$3;->val$content:Landroid/graphics/drawable/GradientDrawable;

    iput-object p5, p0, Lher/mod/HerMotion$3;->val$mask:Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSpringUpdate(FF)V
    .locals 4

    const p2, 0x3f933333    # 1.15f

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/4 p2, 0x0

    :goto_0
    const/16 v0, 0x8

    if-ge p2, v0, :cond_0

    iget-object v0, p0, Lher/mod/HerMotion$3;->val$live:[F

    iget-object v1, p0, Lher/mod/HerMotion$3;->val$restRadii:[F

    aget v1, v1, p2

    iget v2, p0, Lher/mod/HerMotion$3;->val$activeRadiusPx:F

    iget-object v3, p0, Lher/mod/HerMotion$3;->val$restRadii:[F

    aget v3, v3, p2

    sub-float/2addr v2, v3

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    aput v1, v0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lher/mod/HerMotion$3;->val$content:Landroid/graphics/drawable/GradientDrawable;

    iget-object p2, p0, Lher/mod/HerMotion$3;->val$live:[F

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    iget-object p1, p0, Lher/mod/HerMotion$3;->val$mask:Landroid/graphics/drawable/GradientDrawable;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lher/mod/HerMotion$3;->val$mask:Landroid/graphics/drawable/GradientDrawable;

    iget-object p2, p0, Lher/mod/HerMotion$3;->val$live:[F

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    :cond_1
    return-void
.end method
