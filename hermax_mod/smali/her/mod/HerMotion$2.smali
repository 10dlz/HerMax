.class Lher/mod/HerMotion$2;
.super Ljava/lang/Object;
.source "HerMotion.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerMotion;->touch(Landroid/view/View;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$downScale:F


# direct methods
.method constructor <init>(F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lher/mod/HerMotion$2;->val$downScale:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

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

    if-nez p2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->isClickable()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-static {p1}, Lher/mod/HerMotion;->-$$Nest$smgetOrCreateScaleSpring(Landroid/view/View;)Lher/mod/HerMotion$Spring;

    move-result-object p1

    const/high16 p2, 0x44340000    # 720.0f

    const v0, 0x3f570a3d    # 0.84f

    invoke-virtual {p1, p2, v0}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p1

    iget p2, p0, Lher/mod/HerMotion$2;->val$downScale:F

    invoke-virtual {p1, p2}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    if-eq p2, v0, :cond_2

    const/4 v0, 0x3

    if-ne p2, v0, :cond_3

    :cond_2
    invoke-static {p1}, Lher/mod/HerMotion;->-$$Nest$smgetOrCreateScaleSpring(Landroid/view/View;)Lher/mod/HerMotion$Spring;

    move-result-object p1

    const/high16 p2, 0x43e60000    # 460.0f

    const v0, 0x3f147ae1    # 0.58f

    invoke-virtual {p1, p2, v0}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    :cond_3
    :goto_0
    return v1
.end method
