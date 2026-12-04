.class Lher/mod/HerMotion$7;
.super Ljava/lang/Object;
.source "HerMotion.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerMotion;->attach3DTilt(Landroid/view/View;Lher/mod/HerMotion$TiltListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$rxSp:Lher/mod/HerMotion$Spring;

.field final synthetic val$rySp:Lher/mod/HerMotion$Spring;

.field final synthetic val$scSp:Lher/mod/HerMotion$Spring;


# direct methods
.method constructor <init>(Lher/mod/HerMotion$Spring;Lher/mod/HerMotion$Spring;Lher/mod/HerMotion$Spring;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerMotion$7;->val$rxSp:Lher/mod/HerMotion$Spring;

    iput-object p2, p0, Lher/mod/HerMotion$7;->val$rySp:Lher/mod/HerMotion$Spring;

    iput-object p3, p0, Lher/mod/HerMotion$7;->val$scSp:Lher/mod/HerMotion$Spring;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerMotion;->enabled(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v0, :cond_6

    const/4 v4, 0x2

    if-ne v0, v4, :cond_1

    goto :goto_1

    :cond_1
    if-eq v0, v2, :cond_3

    const/4 p2, 0x3

    if-ne v0, p2, :cond_2

    goto :goto_0

    :cond_2
    return v1

    :cond_3
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    if-eqz p2, :cond_4

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    invoke-interface {p2, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_4
    iget-object p2, p0, Lher/mod/HerMotion$7;->val$rxSp:Lher/mod/HerMotion$Spring;

    const/high16 v1, 0x43aa0000    # 340.0f

    const v4, 0x3f0f5c29    # 0.56f

    invoke-virtual {p2, v1, v4}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p2

    const/4 v5, 0x0

    invoke-virtual {p2, v5}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    iget-object p2, p0, Lher/mod/HerMotion$7;->val$rySp:Lher/mod/HerMotion$Spring;

    invoke-virtual {p2, v1, v4}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p2

    invoke-virtual {p2, v5}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    iget-object p2, p0, Lher/mod/HerMotion$7;->val$scSp:Lher/mod/HerMotion$Spring;

    const/high16 v1, 0x43be0000    # 380.0f

    const v4, 0x3f1eb852    # 0.62f

    invoke-virtual {p2, v1, v4}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p2

    invoke-virtual {p2, v3}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    if-ne v0, v2, :cond_5

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    :cond_5
    return v2

    :cond_6
    :goto_1
    if-nez v0, :cond_7

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    :cond_7
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    div-float/2addr v1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    sub-float/2addr v1, v0

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v1, v4

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v5, -0x40800000    # -1.0f

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    div-float/2addr p2, p1

    sub-float/2addr p2, v0

    mul-float/2addr p2, v4

    invoke-static {v3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v5, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object p2, p0, Lher/mod/HerMotion$7;->val$rxSp:Lher/mod/HerMotion$Spring;

    const/high16 v0, 0x442a0000    # 680.0f

    const v3, 0x3f59999a    # 0.85f

    invoke-virtual {p2, v0, v3}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p2

    neg-float p1, p1

    const/high16 v4, 0x41300000    # 11.0f

    mul-float/2addr p1, v4

    invoke-virtual {p2, p1}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    iget-object p1, p0, Lher/mod/HerMotion$7;->val$rySp:Lher/mod/HerMotion$Spring;

    invoke-virtual {p1, v0, v3}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p1

    const/high16 p2, 0x41500000    # 13.0f

    mul-float/2addr v1, p2

    invoke-virtual {p1, v1}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    iget-object p1, p0, Lher/mod/HerMotion$7;->val$scSp:Lher/mod/HerMotion$Spring;

    const/high16 p2, 0x441b0000    # 620.0f

    const v0, 0x3f51eb85    # 0.82f

    invoke-virtual {p1, p2, v0}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p1

    const p2, 0x3f83126f    # 1.024f

    invoke-virtual {p1, p2}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    return v2
.end method
