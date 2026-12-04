.class Lher/mod/DeletedArchiveActivity$4;
.super Ljava/lang/Object;
.source "DeletedArchiveActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/DeletedArchiveActivity;->renderList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/DeletedArchiveActivity;

.field final synthetic val$entry:Lher/mod/ModAyu$ArchiveEntry;

.field final synthetic val$isDel:Z


# direct methods
.method constructor <init>(Lher/mod/DeletedArchiveActivity;ZLher/mod/ModAyu$ArchiveEntry;)V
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

    iput-object p1, p0, Lher/mod/DeletedArchiveActivity$4;->this$0:Lher/mod/DeletedArchiveActivity;

    iput-boolean p2, p0, Lher/mod/DeletedArchiveActivity$4;->val$isDel:Z

    iput-object p3, p0, Lher/mod/DeletedArchiveActivity$4;->val$entry:Lher/mod/ModAyu$ArchiveEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 11

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-boolean p1, p0, Lher/mod/DeletedArchiveActivity$4;->val$isDel:Z

    if-nez p1, :cond_0

    iget-object v0, p0, Lher/mod/DeletedArchiveActivity$4;->this$0:Lher/mod/DeletedArchiveActivity;

    iget-object p1, p0, Lher/mod/DeletedArchiveActivity$4;->val$entry:Lher/mod/ModAyu$ArchiveEntry;

    iget-wide v1, p1, Lher/mod/ModAyu$ArchiveEntry;->chatId:J

    iget-object p1, p0, Lher/mod/DeletedArchiveActivity$4;->val$entry:Lher/mod/ModAyu$ArchiveEntry;

    iget-wide v3, p1, Lher/mod/ModAyu$ArchiveEntry;->localId:J

    iget-object p1, p0, Lher/mod/DeletedArchiveActivity$4;->val$entry:Lher/mod/ModAyu$ArchiveEntry;

    iget-wide v5, p1, Lher/mod/ModAyu$ArchiveEntry;->serverId:J

    iget-object p1, p0, Lher/mod/DeletedArchiveActivity$4;->val$entry:Lher/mod/ModAyu$ArchiveEntry;

    iget-object v7, p1, Lher/mod/ModAyu$ArchiveEntry;->text:Ljava/lang/String;

    iget-object p1, p0, Lher/mod/DeletedArchiveActivity$4;->val$entry:Lher/mod/ModAyu$ArchiveEntry;

    iget-object v8, p1, Lher/mod/ModAyu$ArchiveEntry;->newText:Ljava/lang/String;

    iget-object p1, p0, Lher/mod/DeletedArchiveActivity$4;->val$entry:Lher/mod/ModAyu$ArchiveEntry;

    iget-wide v9, p1, Lher/mod/ModAyu$ArchiveEntry;->timeMs:J

    invoke-static/range {v0 .. v10}, Lher/mod/HerAyuPro;->showEditHistorySheet(Landroid/app/Activity;JJJLjava/lang/String;Ljava/lang/String;J)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lher/mod/DeletedArchiveActivity$4;->this$0:Lher/mod/DeletedArchiveActivity;

    iget-object v0, p0, Lher/mod/DeletedArchiveActivity$4;->val$entry:Lher/mod/ModAyu$ArchiveEntry;

    iget-object v0, v0, Lher/mod/ModAyu$ArchiveEntry;->text:Ljava/lang/String;

    invoke-static {p1, v0}, Lher/mod/DeletedArchiveActivity;->access$500(Lher/mod/DeletedArchiveActivity;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
