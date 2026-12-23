.class Lher/mod/HerAddonsStore$2;
.super Ljava/lang/Object;
.source "HerAddonsStore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerAddonsStore;->populateStoreSection(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$itemsContainer:Landroid/widget/LinearLayout;

.field final synthetic val$onApplied:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerAddonsStore$2;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerAddonsStore$2;->val$itemsContainer:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lher/mod/HerAddonsStore$2;->val$onApplied:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lher/mod/HerAddonsStore;->-$$Nest$smfetchRemoteAddons()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Lher/mod/HerAddonsStore;->-$$Nest$sfputcachedRemote(Ljava/util/List;)V

    invoke-static {}, Lher/mod/HerAddonsStore;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lher/mod/HerAddonsStore$2$1;

    invoke-direct {v2, p0, v0}, Lher/mod/HerAddonsStore$2$1;-><init>(Lher/mod/HerAddonsStore$2;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
