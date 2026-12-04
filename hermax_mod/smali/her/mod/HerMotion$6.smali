.class Lher/mod/HerMotion$6;
.super Ljava/lang/Object;
.source "HerMotion.java"

# interfaces
.implements Lher/mod/HerMotion$SpringUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerMotion;->attach3DTilt(Landroid/view/View;Lher/mod/HerMotion$TiltListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$card:Landroid/view/View;

.field final synthetic val$rxSp:Lher/mod/HerMotion$Spring;

.field final synthetic val$rySp:Lher/mod/HerMotion$Spring;

.field final synthetic val$scSp:Lher/mod/HerMotion$Spring;

.field final synthetic val$tiltListener:Lher/mod/HerMotion$TiltListener;


# direct methods
.method constructor <init>(Landroid/view/View;Lher/mod/HerMotion$Spring;Lher/mod/HerMotion$Spring;Lher/mod/HerMotion$Spring;Lher/mod/HerMotion$TiltListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerMotion$6;->val$card:Landroid/view/View;

    iput-object p2, p0, Lher/mod/HerMotion$6;->val$rxSp:Lher/mod/HerMotion$Spring;

    iput-object p3, p0, Lher/mod/HerMotion$6;->val$rySp:Lher/mod/HerMotion$Spring;

    iput-object p4, p0, Lher/mod/HerMotion$6;->val$scSp:Lher/mod/HerMotion$Spring;

    iput-object p5, p0, Lher/mod/HerMotion$6;->val$tiltListener:Lher/mod/HerMotion$TiltListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSpringUpdate(FF)V
    .locals 3

    iget-object p1, p0, Lher/mod/HerMotion$6;->val$card:Landroid/view/View;

    iget-object p2, p0, Lher/mod/HerMotion$6;->val$rxSp:Lher/mod/HerMotion$Spring;

    invoke-virtual {p2}, Lher/mod/HerMotion$Spring;->getValue()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setRotationX(F)V

    iget-object p1, p0, Lher/mod/HerMotion$6;->val$card:Landroid/view/View;

    iget-object p2, p0, Lher/mod/HerMotion$6;->val$rySp:Lher/mod/HerMotion$Spring;

    invoke-virtual {p2}, Lher/mod/HerMotion$Spring;->getValue()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setRotationY(F)V

    iget-object p1, p0, Lher/mod/HerMotion$6;->val$scSp:Lher/mod/HerMotion$Spring;

    invoke-virtual {p1}, Lher/mod/HerMotion$Spring;->getValue()F

    move-result p1

    iget-object p2, p0, Lher/mod/HerMotion$6;->val$card:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setScaleX(F)V

    iget-object p2, p0, Lher/mod/HerMotion$6;->val$card:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setScaleY(F)V

    iget-object p2, p0, Lher/mod/HerMotion$6;->val$tiltListener:Lher/mod/HerMotion$TiltListener;

    if-eqz p2, :cond_1

    iget-object p2, p0, Lher/mod/HerMotion$6;->val$tiltListener:Lher/mod/HerMotion$TiltListener;

    iget-object v0, p0, Lher/mod/HerMotion$6;->val$rySp:Lher/mod/HerMotion$Spring;

    invoke-virtual {v0}, Lher/mod/HerMotion$Spring;->getValue()F

    move-result v0

    const/high16 v1, 0x41500000    # 13.0f

    div-float/2addr v0, v1

    iget-object v1, p0, Lher/mod/HerMotion$6;->val$rxSp:Lher/mod/HerMotion$Spring;

    invoke-virtual {v1}, Lher/mod/HerMotion$Spring;->getValue()F

    move-result v1

    neg-float v1, v1

    const/high16 v2, 0x41300000    # 11.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v2, 0x3b449ba6    # 0.003f

    cmpl-float p1, p1, v2

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-interface {p2, v0, v1, p1}, Lher/mod/HerMotion$TiltListener;->onTilt(FFZ)V

    :cond_1
    return-void
.end method
