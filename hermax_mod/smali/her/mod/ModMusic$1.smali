.class Lher/mod/ModMusic$1;
.super Ljava/lang/Object;
.source "ModMusic.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModMusic;->createMusicCard(Landroid/content/Context;ZLjava/lang/Runnable;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$card:Landroid/widget/LinearLayout;

.field final synthetic val$eq:Lher/mod/ModMusic$EqualizerBarsView;

.field final synthetic val$fill:Landroid/view/View;

.field final synthetic val$noteBadge:Landroid/view/View;

.field final synthetic val$reduceAnim:Z

.field final synthetic val$trackBar:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;ZLandroid/view/View;Lher/mod/ModMusic$EqualizerBarsView;Landroid/widget/LinearLayout;Landroid/content/Context;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 533
    iput-object p1, p0, Lher/mod/ModMusic$1;->val$card:Landroid/widget/LinearLayout;

    iput-boolean p2, p0, Lher/mod/ModMusic$1;->val$reduceAnim:Z

    iput-object p3, p0, Lher/mod/ModMusic$1;->val$noteBadge:Landroid/view/View;

    iput-object p4, p0, Lher/mod/ModMusic$1;->val$eq:Lher/mod/ModMusic$EqualizerBarsView;

    iput-object p5, p0, Lher/mod/ModMusic$1;->val$trackBar:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lher/mod/ModMusic$1;->val$c:Landroid/content/Context;

    iput-object p7, p0, Lher/mod/ModMusic$1;->val$fill:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 536
    iget-object v0, p0, Lher/mod/ModMusic$1;->val$card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 537
    :cond_0
    invoke-static {}, Lher/mod/ModMusic;->isPlaying()Z

    move-result v0

    .line 538
    if-eqz v0, :cond_2

    iget-boolean v1, p0, Lher/mod/ModMusic$1;->val$reduceAnim:Z

    if-nez v1, :cond_2

    .line 539
    invoke-static {}, Lher/mod/ModMusic;->-$$Nest$sfgetanimPhase()F

    move-result v1

    const v2, 0x3e23d70a    # 0.16f

    add-float/2addr v1, v2

    invoke-static {v1}, Lher/mod/ModMusic;->-$$Nest$sfputanimPhase(F)V

    .line 540
    iget-object v1, p0, Lher/mod/ModMusic$1;->val$noteBadge:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 541
    instance-of v2, v1, Lher/mod/DuotoneUI$ScallopedDrawable;

    if-eqz v2, :cond_1

    .line 542
    check-cast v1, Lher/mod/DuotoneUI$ScallopedDrawable;

    invoke-static {}, Lher/mod/ModMusic;->-$$Nest$sfgetanimPhase()F

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x43b40000    # 360.0f

    rem-float/2addr v2, v3

    invoke-virtual {v1, v2}, Lher/mod/DuotoneUI$ScallopedDrawable;->setRotationDeg(F)V

    .line 544
    :cond_1
    iget-object v1, p0, Lher/mod/ModMusic$1;->val$eq:Lher/mod/ModMusic$EqualizerBarsView;

    const/4 v2, 0x1

    invoke-static {}, Lher/mod/ModMusic;->-$$Nest$sfgetanimPhase()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Lher/mod/ModMusic$EqualizerBarsView;->setState(ZF)V

    .line 545
    goto :goto_0

    .line 546
    :cond_2
    iget-object v1, p0, Lher/mod/ModMusic$1;->val$eq:Lher/mod/ModMusic$EqualizerBarsView;

    invoke-static {}, Lher/mod/ModMusic;->-$$Nest$sfgetanimPhase()F

    move-result v2

    invoke-virtual {v1, v0, v2}, Lher/mod/ModMusic$EqualizerBarsView;->setState(ZF)V

    .line 548
    :goto_0
    iget-object v1, p0, Lher/mod/ModMusic$1;->val$trackBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v1

    .line 549
    if-lez v1, :cond_4

    .line 550
    const/high16 v2, 0x41400000    # 12.0f

    if-eqz v0, :cond_3

    iget-object v3, p0, Lher/mod/ModMusic$1;->val$c:Landroid/content/Context;

    invoke-static {v3, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v1, v1

    invoke-static {}, Lher/mod/ModMusic;->progressRatio()F

    move-result v3

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lher/mod/ModMusic$1;->val$c:Landroid/content/Context;

    invoke-static {v1, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 551
    :goto_1
    iget-object v2, p0, Lher/mod/ModMusic$1;->val$fill:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 552
    iget v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v3, v1, :cond_4

    .line 553
    iput v1, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 554
    iget-object v1, p0, Lher/mod/ModMusic$1;->val$fill:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 557
    :cond_4
    if-eqz v0, :cond_6

    .line 558
    invoke-static {}, Lher/mod/ModMusic;->-$$Nest$sfgetHANDLER()Landroid/os/Handler;

    move-result-object v0

    iget-boolean v1, p0, Lher/mod/ModMusic$1;->val$reduceAnim:Z

    if-eqz v1, :cond_5

    const-wide/16 v1, 0x104

    goto :goto_2

    :cond_5
    const-wide/16 v1, 0x32

    :goto_2
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 560
    :cond_6
    return-void
.end method
