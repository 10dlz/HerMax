.class Lher/mod/ModMusic$2;
.super Ljava/lang/Object;
.source "ModMusic.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModMusic;->createPeerMusicCard(Landroid/content/Context;Lher/mod/ModBadges$PeerMeta;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$card:Landroid/widget/LinearLayout;

.field final synthetic val$emblemDrawable:Lher/mod/DuotoneUI$ScallopedDrawable;

.field final synthetic val$eq:Lher/mod/ModMusic$EqualizerBarsView;

.field final synthetic val$phase:[F

.field final synthetic val$reduceAnim:Z

.field final synthetic val$vibing:[Z


# direct methods
.method constructor <init>([ZLandroid/widget/LinearLayout;Z[FLher/mod/DuotoneUI$ScallopedDrawable;Lher/mod/ModMusic$EqualizerBarsView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 690
    iput-object p1, p0, Lher/mod/ModMusic$2;->val$vibing:[Z

    iput-object p2, p0, Lher/mod/ModMusic$2;->val$card:Landroid/widget/LinearLayout;

    iput-boolean p3, p0, Lher/mod/ModMusic$2;->val$reduceAnim:Z

    iput-object p4, p0, Lher/mod/ModMusic$2;->val$phase:[F

    iput-object p5, p0, Lher/mod/ModMusic$2;->val$emblemDrawable:Lher/mod/DuotoneUI$ScallopedDrawable;

    iput-object p6, p0, Lher/mod/ModMusic$2;->val$eq:Lher/mod/ModMusic$EqualizerBarsView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 693
    iget-object v0, p0, Lher/mod/ModMusic$2;->val$vibing:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lher/mod/ModMusic$2;->val$card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 694
    :cond_0
    iget-boolean v0, p0, Lher/mod/ModMusic$2;->val$reduceAnim:Z

    if-nez v0, :cond_1

    .line 695
    iget-object v0, p0, Lher/mod/ModMusic$2;->val$phase:[F

    aget v2, v0, v1

    const v3, 0x3e23d70a    # 0.16f

    add-float/2addr v2, v3

    aput v2, v0, v1

    .line 696
    iget-object v0, p0, Lher/mod/ModMusic$2;->val$emblemDrawable:Lher/mod/DuotoneUI$ScallopedDrawable;

    iget-object v2, p0, Lher/mod/ModMusic$2;->val$phase:[F

    aget v2, v2, v1

    const/high16 v3, 0x41900000    # 18.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x43b40000    # 360.0f

    rem-float/2addr v2, v3

    invoke-virtual {v0, v2}, Lher/mod/DuotoneUI$ScallopedDrawable;->setRotationDeg(F)V

    .line 697
    iget-object v0, p0, Lher/mod/ModMusic$2;->val$eq:Lher/mod/ModMusic$EqualizerBarsView;

    iget-object v2, p0, Lher/mod/ModMusic$2;->val$phase:[F

    aget v1, v2, v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lher/mod/ModMusic$EqualizerBarsView;->setState(ZF)V

    .line 699
    :cond_1
    invoke-static {}, Lher/mod/ModMusic;->-$$Nest$sfgetHANDLER()Landroid/os/Handler;

    move-result-object v0

    iget-boolean v1, p0, Lher/mod/ModMusic$2;->val$reduceAnim:Z

    if-eqz v1, :cond_2

    const-wide/16 v1, 0x12c

    goto :goto_0

    :cond_2
    const-wide/16 v1, 0x32

    :goto_0
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 700
    return-void

    .line 693
    :cond_3
    :goto_1
    return-void
.end method
