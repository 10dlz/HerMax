.class Lher/mod/HerCatsOverlay$CatStageView$1;
.super Ljava/lang/Object;
.source "HerCatsOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerCatsOverlay$CatStageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerCatsOverlay$CatStageView;


# direct methods
.method constructor <init>(Lher/mod/HerCatsOverlay$CatStageView;)V
    .locals 0

    iput-object p1, p0, Lher/mod/HerCatsOverlay$CatStageView$1;->this$0:Lher/mod/HerCatsOverlay$CatStageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView$1;->this$0:Lher/mod/HerCatsOverlay$CatStageView;

    invoke-static {v0}, Lher/mod/HerCatsOverlay$CatStageView;->-$$Nest$fgetgrabbed(Lher/mod/HerCatsOverlay$CatStageView;)Lher/mod/HerCatsOverlay$CatEntity;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView$1;->this$0:Lher/mod/HerCatsOverlay$CatStageView;

    invoke-static {v0}, Lher/mod/HerCatsOverlay$CatStageView;->-$$Nest$fgetdragging(Lher/mod/HerCatsOverlay$CatStageView;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView$1;->this$0:Lher/mod/HerCatsOverlay$CatStageView;

    invoke-virtual {v0}, Lher/mod/HerCatsOverlay$CatStageView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView$1;->this$0:Lher/mod/HerCatsOverlay$CatStageView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lher/mod/HerCatsOverlay$CatStageView;->-$$Nest$fputlongPressFired(Lher/mod/HerCatsOverlay$CatStageView;Z)V

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView$1;->this$0:Lher/mod/HerCatsOverlay$CatStageView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lher/mod/HerCatsOverlay$CatStageView;->-$$Nest$fputgrabbed(Lher/mod/HerCatsOverlay$CatStageView;Lher/mod/HerCatsOverlay$CatEntity;)V

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView$1;->this$0:Lher/mod/HerCatsOverlay$CatStageView;

    invoke-static {v0}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView$1;->this$0:Lher/mod/HerCatsOverlay$CatStageView;

    invoke-virtual {v0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/HerCatsOverlay$CatStageView$1;->this$0:Lher/mod/HerCatsOverlay$CatStageView;

    invoke-virtual {v0}, Lher/mod/HerCatsOverlay$CatStageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v0}, Lher/mod/HerCatsOverlay;->showQuickMenu(Landroid/app/Activity;)V

    :cond_1
    return-void
.end method
