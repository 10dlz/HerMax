.class Lher/mod/HerProfileController$5;
.super Ljava/lang/Object;
.source "HerProfileController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerProfileController;->bindHeaderExpandGesture(Landroid/view/ViewGroup;Landroid/view/ViewGroup;Lher/mod/HerProfileController$HeroStageHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appBar:Landroid/view/ViewGroup;

.field final synthetic val$h:Lher/mod/HerProfileController$HeroStageHolder;

.field final synthetic val$rootView:Landroid/view/ViewGroup;

.field final synthetic val$touchSlop:I


# direct methods
.method constructor <init>(Landroid/view/ViewGroup;Lher/mod/HerProfileController$HeroStageHolder;ILandroid/view/ViewGroup;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerProfileController$5;->val$rootView:Landroid/view/ViewGroup;

    iput-object p2, p0, Lher/mod/HerProfileController$5;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iput p3, p0, Lher/mod/HerProfileController$5;->val$touchSlop:I

    iput-object p4, p0, Lher/mod/HerProfileController$5;->val$appBar:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lher/mod/HerProfileController$5;->val$rootView:Landroid/view/ViewGroup;

    invoke-static {v0}, Lher/mod/HerProfileController;->access$300(Landroid/view/ViewGroup;)V

    iget-object v0, p0, Lher/mod/HerProfileController$5;->val$rootView:Landroid/view/ViewGroup;

    invoke-static {v0}, Lher/mod/HerProfileController;->access$400(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Lher/mod/HerProfileController$5$1;

    invoke-direct {v1, p0}, Lher/mod/HerProfileController$5$1;-><init>(Lher/mod/HerProfileController$5;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method
