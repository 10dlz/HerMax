.class Lher/mod/ModGlass$5;
.super Ljava/lang/Object;
.source "ModGlass.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModGlass;->clearOpaqueInputChildren(Landroid/view/ViewGroup;Lher/mod/HerMotion$Spring;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$focusSpring:Lher/mod/HerMotion$Spring;

.field final synthetic val$prev:Landroid/view/View$OnFocusChangeListener;


# direct methods
.method constructor <init>(Lher/mod/HerMotion$Spring;Landroid/view/View$OnFocusChangeListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/ModGlass$5;->val$focusSpring:Lher/mod/HerMotion$Spring;

    iput-object p2, p0, Lher/mod/ModGlass$5;->val$prev:Landroid/view/View$OnFocusChangeListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 2

    iget-object v0, p0, Lher/mod/ModGlass$5;->val$focusSpring:Lher/mod/HerMotion$Spring;

    if-eqz p2, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    iget-object v0, p0, Lher/mod/ModGlass$5;->val$prev:Landroid/view/View$OnFocusChangeListener;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/ModGlass$5;->val$prev:Landroid/view/View$OnFocusChangeListener;

    invoke-interface {v0, p1, p2}, Landroid/view/View$OnFocusChangeListener;->onFocusChange(Landroid/view/View;Z)V

    :cond_1
    return-void
.end method
