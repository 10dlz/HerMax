.class Lher/mod/DeletedArchiveActivity$6;
.super Ljava/lang/Object;
.source "DeletedArchiveActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/DeletedArchiveActivity;->makeCircleIconBtn(IIILandroid/view/View$OnClickListener;)Landroid/widget/FrameLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/DeletedArchiveActivity;

.field final synthetic val$click:Landroid/view/View$OnClickListener;


# direct methods
.method constructor <init>(Lher/mod/DeletedArchiveActivity;Landroid/view/View$OnClickListener;)V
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

    iput-object p1, p0, Lher/mod/DeletedArchiveActivity$6;->this$0:Lher/mod/DeletedArchiveActivity;

    iput-object p2, p0, Lher/mod/DeletedArchiveActivity$6;->val$click:Landroid/view/View$OnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object v0, p0, Lher/mod/DeletedArchiveActivity$6;->val$click:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/DeletedArchiveActivity$6;->val$click:Landroid/view/View$OnClickListener;

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_0
    return-void
.end method
