.class Lher/mod/HerAddonsStore$2$1;
.super Ljava/lang/Object;
.source "HerAddonsStore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerAddonsStore$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerAddonsStore$2;

.field final synthetic val$fetched:Ljava/util/List;


# direct methods
.method constructor <init>(Lher/mod/HerAddonsStore$2;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerAddonsStore$2$1;->this$0:Lher/mod/HerAddonsStore$2;

    iput-object p2, p0, Lher/mod/HerAddonsStore$2$1;->val$fetched:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lher/mod/HerAddonsStore$2$1;->this$0:Lher/mod/HerAddonsStore$2;

    iget-object v0, v0, Lher/mod/HerAddonsStore$2;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lher/mod/HerAddonsStore$2$1;->this$0:Lher/mod/HerAddonsStore$2;

    iget-object v0, v0, Lher/mod/HerAddonsStore$2;->val$itemsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/HerAddonsStore$2$1;->this$0:Lher/mod/HerAddonsStore$2;

    iget-object v0, v0, Lher/mod/HerAddonsStore$2;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lher/mod/HerAddonsStore$2$1;->this$0:Lher/mod/HerAddonsStore$2;

    iget-object v1, v1, Lher/mod/HerAddonsStore$2;->val$itemsContainer:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lher/mod/HerAddonsStore$2$1;->val$fetched:Ljava/util/List;

    iget-object v3, p0, Lher/mod/HerAddonsStore$2$1;->this$0:Lher/mod/HerAddonsStore$2;

    iget-object v3, v3, Lher/mod/HerAddonsStore$2;->val$onApplied:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, v3}, Lher/mod/HerAddonsStore;->-$$Nest$smrenderAddonItems(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
