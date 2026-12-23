.class Lher/mod/HerMotion$4;
.super Ljava/lang/Object;
.source "HerMotion.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerMotion;->bindExpressiveIslandTouch(Landroid/view/View;Landroid/graphics/drawable/GradientDrawable;Landroid/graphics/drawable/GradientDrawable;[FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cornerSp:Lher/mod/HerMotion$Spring;


# direct methods
.method constructor <init>(Lher/mod/HerMotion$Spring;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerMotion$4;->val$cornerSp:Lher/mod/HerMotion$Spring;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/high16 v0, 0x3f800000    # 1.0f

    if-nez p2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->isClickable()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {p1}, Lher/mod/HerMotion;->-$$Nest$smgetOrCreateScaleSpring(Landroid/view/View;)Lher/mod/HerMotion$Spring;

    move-result-object p1

    const/high16 p2, 0x44340000    # 720.0f

    const v2, 0x3f59999a    # 0.85f

    invoke-virtual {p1, p2, v2}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p1

    const p2, 0x3f7b645a    # 0.982f

    invoke-virtual {p1, p2}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    iget-object p1, p0, Lher/mod/HerMotion$4;->val$cornerSp:Lher/mod/HerMotion$Spring;

    const/high16 p2, 0x441b0000    # 620.0f

    const v2, 0x3f4ccccd    # 0.8f

    invoke-virtual {p1, p2, v2}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p1

    invoke-virtual {p1, v0}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    if-eq p2, v2, :cond_2

    const/4 v2, 0x3

    if-ne p2, v2, :cond_3

    :cond_2
    invoke-static {p1}, Lher/mod/HerMotion;->-$$Nest$smgetOrCreateScaleSpring(Landroid/view/View;)Lher/mod/HerMotion$Spring;

    move-result-object p1

    const/high16 p2, 0x43e60000    # 460.0f

    const v2, 0x3f1eb852    # 0.62f

    invoke-virtual {p1, p2, v2}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p1

    invoke-virtual {p1, v0}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    iget-object p1, p0, Lher/mod/HerMotion$4;->val$cornerSp:Lher/mod/HerMotion$Spring;

    const/high16 p2, 0x43d20000    # 420.0f

    const v0, 0x3f333333    # 0.7f

    invoke-virtual {p1, p2, v0}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    :cond_3
    :goto_0
    return v1
.end method
