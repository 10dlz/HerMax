.class Lher/mod/HerProfileController$1;
.super Ljava/lang/Object;
.source "HerProfileController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerProfileController;->scheduleCloudRefreshChecks(Ljava/lang/Object;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$profileScreen:Ljava/lang/Object;

.field final synthetic val$rootView:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Landroid/view/ViewGroup;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerProfileController$1;->val$rootView:Landroid/view/ViewGroup;

    iput-object p2, p0, Lher/mod/HerProfileController$1;->val$profileScreen:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lher/mod/HerProfileController$1;->val$rootView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lher/mod/HerProfileController$1;->val$profileScreen:Ljava/lang/Object;

    invoke-static {v0}, Lher/mod/HerCoreV3;->extractProfileEntityId(Ljava/lang/Object;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lher/mod/HerProfileController$1;->val$profileScreen:Ljava/lang/Object;

    iget-object v3, p0, Lher/mod/HerProfileController$1;->val$rootView:Landroid/view/ViewGroup;

    invoke-static {v2, v3, v0, v1}, Lher/mod/HerProfileController;->-$$Nest$smrefreshModProfileSectionIfNeeded(Ljava/lang/Object;Landroid/view/ViewGroup;J)V

    :cond_1
    iget-object v0, p0, Lher/mod/HerProfileController$1;->val$profileScreen:Ljava/lang/Object;

    iget-object v1, p0, Lher/mod/HerProfileController$1;->val$rootView:Landroid/view/ViewGroup;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lher/mod/HerProfileController;->-$$Nest$smupdateHeroTitleAndPhoto(Ljava/lang/Object;Landroid/view/ViewGroup;Ljava/lang/CharSequence;)V

    return-void
.end method
