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


# direct methods
.method constructor <init>(Lher/mod/HerMotion$Spring;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/ModGlass$5;->val$focusSpring:Lher/mod/HerMotion$Spring;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    iget-object p1, p0, Lher/mod/ModGlass$5;->val$focusSpring:Lher/mod/HerMotion$Spring;

    if-eqz p2, :cond_0

    const/high16 p2, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1, p2}, Lher/mod/HerMotion$Spring;->animateTo(F)V

    return-void
.end method
