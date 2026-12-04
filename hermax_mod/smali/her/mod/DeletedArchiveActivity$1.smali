.class Lher/mod/DeletedArchiveActivity$1;
.super Ljava/lang/Object;
.source "DeletedArchiveActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/DeletedArchiveActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/DeletedArchiveActivity;


# direct methods
.method constructor <init>(Lher/mod/DeletedArchiveActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/DeletedArchiveActivity$1;->this$0:Lher/mod/DeletedArchiveActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lher/mod/DeletedArchiveActivity$1;->this$0:Lher/mod/DeletedArchiveActivity;

    invoke-virtual {p1}, Lher/mod/DeletedArchiveActivity;->finish()V

    return-void
.end method
