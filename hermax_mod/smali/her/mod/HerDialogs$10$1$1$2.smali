.class Lher/mod/HerDialogs$10$1$1$2;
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

.field final synthetic val$artistName:Ljava/lang/String;

.field final synthetic val$previewUrl:Ljava/lang/String;

.field final synthetic val$trackTitle:Ljava/lang/String;


# direct methods
.method constructor <init>(Lher/mod/HerDialogs$10$1$1;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    iput-object p1, p0, Lher/mod/HerDialogs$10$1$1$2;->this$2:Lher/mod/HerDialogs$10$1$1;

    iput-object p2, p0, Lher/mod/HerDialogs$10$1$1$2;->val$trackTitle:Ljava/lang/String;

    iput-object p3, p0, Lher/mod/HerDialogs$10$1$1$2;->val$artistName:Ljava/lang/String;

    iput-object p4, p0, Lher/mod/HerDialogs$10$1$1$2;->val$previewUrl:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerDialogs$10$1$1$2;->this$2:Lher/mod/HerDialogs$10$1$1;

    iget-object p1, p1, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object p1, p1, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object p1, p1, Lher/mod/HerDialogs$10;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerDialogs$10$1$1$2;->val$trackTitle:Ljava/lang/String;

    iget-object v1, p0, Lher/mod/HerDialogs$10$1$1$2;->val$artistName:Ljava/lang/String;

    iget-object v2, p0, Lher/mod/HerDialogs$10$1$1$2;->val$previewUrl:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2}, Lher/mod/ModMusicV2;->applyTrackToProfile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lher/mod/HerDialogs$10$1$1$2;->this$2:Lher/mod/HerDialogs$10$1$1;

    iget-object p1, p1, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object p1, p1, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object p1, p1, Lher/mod/HerDialogs$10;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerDialogs$10$1$1$2;->this$2:Lher/mod/HerDialogs$10$1$1;

    iget-object p1, p1, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object p1, p1, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object p1, p1, Lher/mod/HerDialogs$10;->val$onApplied:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerDialogs$10$1$1$2;->this$2:Lher/mod/HerDialogs$10$1$1;

    iget-object p1, p1, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object p1, p1, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object p1, p1, Lher/mod/HerDialogs$10;->val$onApplied:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
