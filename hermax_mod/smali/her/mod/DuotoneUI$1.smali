.class Lher/mod/DuotoneUI$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "DuotoneUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/DuotoneUI;->staggerReveal(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ch:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lher/mod/DuotoneUI$1;->val$ch:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 148
    iget-object p1, p0, Lher/mod/DuotoneUI$1;->val$ch:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 149
    iget-object p1, p0, Lher/mod/DuotoneUI$1;->val$ch:Landroid/view/View;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 150
    return-void
.end method
