.class Lher/mod/DeletedArchiveActivity$5;
.super Ljava/lang/Object;
.source "DeletedArchiveActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/DeletedArchiveActivity;->confirmClearArchive()V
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

    iput-object p1, p0, Lher/mod/DeletedArchiveActivity$5;->this$0:Lher/mod/DeletedArchiveActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lher/mod/DeletedArchiveActivity$5;->this$0:Lher/mod/DeletedArchiveActivity;

    invoke-static {v0}, Lher/mod/ModAyu;->clearArchive(Landroid/content/Context;)V

    iget-object v0, p0, Lher/mod/DeletedArchiveActivity$5;->this$0:Lher/mod/DeletedArchiveActivity;

    invoke-static {v0}, Lher/mod/HerAyuPro;->clearMediaVault(Landroid/content/Context;)V

    iget-object v0, p0, Lher/mod/DeletedArchiveActivity$5;->this$0:Lher/mod/DeletedArchiveActivity;

    invoke-static {v0}, Lher/mod/DeletedArchiveActivity;->access$300(Lher/mod/DeletedArchiveActivity;)V

    return-void
.end method
