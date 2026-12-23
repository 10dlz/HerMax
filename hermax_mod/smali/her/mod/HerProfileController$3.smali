.class Lher/mod/HerProfileController$3;
.super Ljava/lang/Object;
.source "HerProfileController.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerProfileController;->buildSelfStreamGlassPill(Landroid/content/Context;Lher/mod/ModMusic$TrackItem;Ljava/lang/String;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$previewUrl:Ljava/lang/String;

.field final synthetic val$refreshIcon:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerProfileController$3;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lher/mod/HerProfileController$3;->val$previewUrl:Ljava/lang/String;

    iput-object p3, p0, Lher/mod/HerProfileController$3;->val$refreshIcon:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    :try_start_0
    invoke-static {}, Lher/mod/ModMusic;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :goto_0
    iget-object p1, p0, Lher/mod/HerProfileController$3;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Lher/mod/HerProfileController$3;->val$previewUrl:Ljava/lang/String;

    iget-object v1, p0, Lher/mod/HerProfileController$3;->val$refreshIcon:Ljava/lang/Runnable;

    invoke-static {p1, v0, v1}, Lher/mod/ModMusicV2;->toggleStreamPreview(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
