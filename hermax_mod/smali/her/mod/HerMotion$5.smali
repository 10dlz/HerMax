.class Lher/mod/HerMotion$5;
.super Ljava/lang/Object;
.source "HerMotion.java"

# interfaces
.implements Lher/mod/HerMotion$SpringUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerMotion;->animateIndicatorPill(Landroid/view/View;FIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$lSp:Lher/mod/HerMotion$Spring;

.field final synthetic val$pill:Landroid/view/View;

.field final synthetic val$rSp:Lher/mod/HerMotion$Spring;


# direct methods
.method constructor <init>(Lher/mod/HerMotion$Spring;Lher/mod/HerMotion$Spring;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerMotion$5;->val$lSp:Lher/mod/HerMotion$Spring;

    iput-object p2, p0, Lher/mod/HerMotion$5;->val$rSp:Lher/mod/HerMotion$Spring;

    iput-object p3, p0, Lher/mod/HerMotion$5;->val$pill:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSpringUpdate(FF)V
    .locals 1

    iget-object p1, p0, Lher/mod/HerMotion$5;->val$lSp:Lher/mod/HerMotion$Spring;

    invoke-virtual {p1}, Lher/mod/HerMotion$Spring;->getValue()F

    move-result p1

    const/high16 p2, 0x41800000    # 16.0f

    add-float/2addr p2, p1

    iget-object v0, p0, Lher/mod/HerMotion$5;->val$rSp:Lher/mod/HerMotion$Spring;

    invoke-virtual {v0}, Lher/mod/HerMotion$Spring;->getValue()F

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iget-object v0, p0, Lher/mod/HerMotion$5;->val$pill:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setTranslationX(F)V

    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget-object p2, p0, Lher/mod/HerMotion$5;->val$pill:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    if-eqz p2, :cond_0

    iget v0, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v0, p1, :cond_0

    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object p1, p0, Lher/mod/HerMotion$5;->val$pill:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method
