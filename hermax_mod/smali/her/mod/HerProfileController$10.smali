.class Lher/mod/HerProfileController$10;
.super Ljava/lang/Object;
.source "HerProfileController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerProfileController;->updateHeroTitleAndPhoto(Ljava/lang/Object;Landroid/view/ViewGroup;Ljava/lang/CharSequence;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$h:Lher/mod/HerProfileController$HeroStageHolder;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lher/mod/HerProfileController$HeroStageHolder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerProfileController$10;->val$url:Ljava/lang/String;

    iput-object p2, p0, Lher/mod/HerProfileController$10;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lher/mod/HerProfileController$10;->val$url:Ljava/lang/String;

    invoke-static {v0}, Lher/mod/HerProfileController;->-$$Nest$smdownloadAvatarBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {}, Lher/mod/HerProfileController;->-$$Nest$sfgetAVATAR_BMP_CACHE()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    const/16 v2, 0x1c

    if-le v1, v2, :cond_0

    invoke-static {}, Lher/mod/HerProfileController;->-$$Nest$sfgetAVATAR_BMP_CACHE()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    :cond_0
    invoke-static {}, Lher/mod/HerProfileController;->-$$Nest$sfgetAVATAR_BMP_CACHE()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    iget-object v2, p0, Lher/mod/HerProfileController$10;->val$url:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lher/mod/HerProfileController;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lher/mod/HerProfileController$10$1;

    invoke-direct {v2, p0, v0}, Lher/mod/HerProfileController$10$1;-><init>(Lher/mod/HerProfileController$10;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method
