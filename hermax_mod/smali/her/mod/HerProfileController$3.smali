.class Lher/mod/HerProfileController$3;
.super Ljava/lang/Object;
.source "HerProfileController.java"

# interfaces
.implements Lher/mod/HerMotion$SpringUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerProfileController;->attachOrUpdateHeroAvatar(Ljava/lang/Object;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$h:Lher/mod/HerProfileController$HeroStageHolder;

.field final synthetic val$rootView:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lher/mod/HerProfileController$HeroStageHolder;Landroid/view/ViewGroup;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerProfileController$3;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iput-object p2, p0, Lher/mod/HerProfileController$3;->val$rootView:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSpringUpdate(FF)V
    .locals 4

    const p2, 0x3f87ae14    # 1.06f

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object v0, p0, Lher/mod/HerProfileController$3;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget v0, v0, Lher/mod/HerProfileController$HeroStageHolder;->maxHeightPx:I

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget-object v2, p0, Lher/mod/HerProfileController$3;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object v2, v2, Lher/mod/HerProfileController$HeroStageHolder;->stage:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_0

    iget v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v3, v0, :cond_0

    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lher/mod/HerProfileController$3;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object v0, v0, Lher/mod/HerProfileController$HeroStageHolder;->stage:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    iget-object v0, p0, Lher/mod/HerProfileController$3;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object v0, v0, Lher/mod/HerProfileController$HeroStageHolder;->stage:Landroid/widget/FrameLayout;

    const/high16 v2, 0x3fa00000    # 1.25f

    mul-float/2addr v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    const v0, 0x3da3d70a    # 0.08f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v2, v0

    const v0, 0x3f8a3d71    # 1.08f

    sub-float/2addr v0, v2

    iget-object v2, p0, Lher/mod/HerProfileController$3;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object v2, v2, Lher/mod/HerProfileController$HeroStageHolder;->heroImage:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setScaleX(F)V

    iget-object v2, p0, Lher/mod/HerProfileController$3;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object v2, v2, Lher/mod/HerProfileController$HeroStageHolder;->heroImage:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setScaleY(F)V

    iget-object v0, p0, Lher/mod/HerProfileController$3;->val$rootView:Landroid/view/ViewGroup;

    const v2, 0x7f0909a0

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    const v2, 0x3faccccd    # 1.35f

    mul-float/2addr p1, v2

    sub-float/2addr v1, p1

    invoke-static {p2, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    const/high16 p2, 0x3e800000    # 0.25f

    mul-float/2addr p1, p2

    const/high16 p2, 0x3f400000    # 0.75f

    add-float/2addr p1, p2

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleY(F)V

    :cond_1
    return-void
.end method
