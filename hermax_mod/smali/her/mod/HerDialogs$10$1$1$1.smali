.class Lher/mod/HerDialogs$10$1$1$1;
.super Ljava/lang/Object;
.source "HerDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerDialogs$10$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lher/mod/HerDialogs$10$1$1;

.field final synthetic val$playIv:Landroid/widget/ImageView;

.field final synthetic val$previewUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lher/mod/HerDialogs$10$1$1;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerDialogs$10$1$1$1;->this$2:Lher/mod/HerDialogs$10$1$1;

    iput-object p2, p0, Lher/mod/HerDialogs$10$1$1$1;->val$previewUrl:Ljava/lang/String;

    iput-object p3, p0, Lher/mod/HerDialogs$10$1$1$1;->val$playIv:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerDialogs$10$1$1$1;->this$2:Lher/mod/HerDialogs$10$1$1;

    iget-object p1, p1, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object p1, p1, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object p1, p1, Lher/mod/HerDialogs$10;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerDialogs$10$1$1$1;->val$previewUrl:Ljava/lang/String;

    new-instance v1, Lher/mod/HerDialogs$10$1$1$1$1;

    invoke-direct {v1, p0}, Lher/mod/HerDialogs$10$1$1$1$1;-><init>(Lher/mod/HerDialogs$10$1$1$1;)V

    invoke-static {p1, v0, v1}, Lher/mod/ModMusicV2;->toggleStreamPreview(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
