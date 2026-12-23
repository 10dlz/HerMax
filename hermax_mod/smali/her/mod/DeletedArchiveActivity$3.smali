.class Lher/mod/DeletedArchiveActivity$3;
.super Ljava/lang/Object;
.source "DeletedArchiveActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/DeletedArchiveActivity;->renderFilters()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/DeletedArchiveActivity;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lher/mod/DeletedArchiveActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/DeletedArchiveActivity$3;->this$0:Lher/mod/DeletedArchiveActivity;

    iput-object p2, p0, Lher/mod/DeletedArchiveActivity$3;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lher/mod/DeletedArchiveActivity$3;->val$key:Ljava/lang/String;

    iget-object v1, p0, Lher/mod/DeletedArchiveActivity$3;->this$0:Lher/mod/DeletedArchiveActivity;

    invoke-static {v1}, Lher/mod/DeletedArchiveActivity;->-$$Nest$fgetfilter(Lher/mod/DeletedArchiveActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    invoke-static {}, Lher/mod/HerAyuPro;->stopActiveVoice()V

    iget-object p1, p0, Lher/mod/DeletedArchiveActivity$3;->this$0:Lher/mod/DeletedArchiveActivity;

    iget-object v0, p0, Lher/mod/DeletedArchiveActivity$3;->val$key:Ljava/lang/String;

    invoke-static {p1, v0}, Lher/mod/DeletedArchiveActivity;->-$$Nest$fputfilter(Lher/mod/DeletedArchiveActivity;Ljava/lang/String;)V

    iget-object p1, p0, Lher/mod/DeletedArchiveActivity$3;->this$0:Lher/mod/DeletedArchiveActivity;

    invoke-static {p1}, Lher/mod/DeletedArchiveActivity;->-$$Nest$mrenderFilters(Lher/mod/DeletedArchiveActivity;)V

    iget-object p1, p0, Lher/mod/DeletedArchiveActivity$3;->this$0:Lher/mod/DeletedArchiveActivity;

    invoke-static {p1}, Lher/mod/DeletedArchiveActivity;->-$$Nest$mrenderList(Lher/mod/DeletedArchiveActivity;)V

    iget-object p1, p0, Lher/mod/DeletedArchiveActivity$3;->this$0:Lher/mod/DeletedArchiveActivity;

    invoke-static {p1}, Lher/mod/DeletedArchiveActivity;->-$$Nest$fgetlistHost(Lher/mod/DeletedArchiveActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-static {p1}, Lher/mod/HerMotion;->staggerChildren(Landroid/view/ViewGroup;)V

    return-void
.end method
