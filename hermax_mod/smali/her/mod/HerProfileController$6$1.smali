.class Lher/mod/HerProfileController$6$1;
.super Ljava/lang/Object;
.source "HerProfileController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerProfileController$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerProfileController$6;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lher/mod/HerProfileController$6;Landroid/graphics/Bitmap;)V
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

    iput-object p1, p0, Lher/mod/HerProfileController$6$1;->this$0:Lher/mod/HerProfileController$6;

    iput-object p2, p0, Lher/mod/HerProfileController$6$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lher/mod/HerProfileController$6$1;->this$0:Lher/mod/HerProfileController$6;

    iget-object v0, v0, Lher/mod/HerProfileController$6;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    iget-object v0, v0, Lher/mod/HerProfileController$HeroStageHolder;->heroImage:Landroid/widget/ImageView;

    iget-object v1, p0, Lher/mod/HerProfileController$6$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Lher/mod/HerProfileController$6$1;->this$0:Lher/mod/HerProfileController$6;

    iget-object v0, v0, Lher/mod/HerProfileController$6;->val$h:Lher/mod/HerProfileController$HeroStageHolder;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lher/mod/HerProfileController$HeroStageHolder;->hasValidPhoto:Z

    return-void
.end method
