.class Lher/mod/HerProfileController$7;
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

    iput-object p1, p0, Lher/mod/HerProfileController$7;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iput-object p2, p0, Lher/mod/HerProfileController$7;->val$rootView:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSpringUpdate(FF)V
    .locals 3

    const p2, 0x3f87ae14    # 1.06f

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const v0, 0x3c23d70a    # 0.01f

    cmpg-float v0, p1, v0

    if-lez v0, :cond_3

    iget-object v0, p0, Lher/mod/HerProfileController$7;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-boolean v0, v0, Lher/mod/HerProfileController$HeroStageHolder;->hasValidPhoto:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lher/mod/HerProfileController$7;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p2, p2, Lher/mod/HerProfileController$HeroStageHolder;->stage:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lher/mod/HerProfileController$7;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p2, p2, Lher/mod/HerProfileController$HeroStageHolder;->stage:Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object p2, p0, Lher/mod/HerProfileController$7;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p2, p2, Lher/mod/HerProfileController$HeroStageHolder;->stage:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->bringToFront()V

    :cond_1
    iget-object p2, p0, Lher/mod/HerProfileController$7;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget p2, p2, Lher/mod/HerProfileController$HeroStageHolder;->maxHeightPx:I

    int-to-float p2, p2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/4 v1, 0x1

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iget-object v1, p0, Lher/mod/HerProfileController$7;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object v1, v1, Lher/mod/HerProfileController$HeroStageHolder;->stage:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_2

    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v2, p2, :cond_2

    iput p2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object p2, p0, Lher/mod/HerProfileController$7;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p2, p2, Lher/mod/HerProfileController$HeroStageHolder;->stage:Landroid/widget/FrameLayout;

    invoke-virtual {p2, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    iget-object p2, p0, Lher/mod/HerProfileController$7;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p2, p2, Lher/mod/HerProfileController$HeroStageHolder;->stage:Landroid/widget/FrameLayout;

    const v1, 0x3faccccd    # 1.35f

    mul-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-virtual {p2, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    const p2, 0x3d8f5c29    # 0.07f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    mul-float/2addr p1, p2

    const p2, 0x3f88f5c3    # 1.07f

    sub-float/2addr p2, p1

    iget-object p1, p0, Lher/mod/HerProfileController$7;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->heroImage:Landroid/widget/ImageView;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setScaleX(F)V

    iget-object p1, p0, Lher/mod/HerProfileController$7;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->heroImage:Landroid/widget/ImageView;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setScaleY(F)V

    iget-object p1, p0, Lher/mod/HerProfileController$7;->val$rootView:Landroid/view/ViewGroup;

    invoke-static {p1}, Lher/mod/HerProfileController;->-$$Nest$smensureCircleAvatarVisible(Landroid/view/ViewGroup;)V

    return-void

    :cond_3
    :goto_0
    iget-object p1, p0, Lher/mod/HerProfileController$7;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->stage:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_4

    iget-object p1, p0, Lher/mod/HerProfileController$7;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->stage:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_4
    iget-object p1, p0, Lher/mod/HerProfileController$7;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object p1, p1, Lher/mod/HerProfileController$HeroStageHolder;->stage:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    iget-object p1, p0, Lher/mod/HerProfileController$7;->val$rootView:Landroid/view/ViewGroup;

    invoke-static {p1}, Lher/mod/HerProfileController;->-$$Nest$smensureCircleAvatarVisible(Landroid/view/ViewGroup;)V

    return-void
.end method
