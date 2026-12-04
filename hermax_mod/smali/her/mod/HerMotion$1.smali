.class Lher/mod/HerMotion$1;
.super Ljava/lang/Object;
.source "HerMotion.java"

# interfaces
.implements Lher/mod/HerMotion$SpringUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerMotion;->getOrCreateScaleSpring(Landroid/view/View;)Lher/mod/HerMotion$Spring;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerMotion$1;->val$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSpringUpdate(FF)V
    .locals 0

    iget-object p2, p0, Lher/mod/HerMotion$1;->val$view:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setScaleX(F)V

    iget-object p2, p0, Lher/mod/HerMotion$1;->val$view:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method
