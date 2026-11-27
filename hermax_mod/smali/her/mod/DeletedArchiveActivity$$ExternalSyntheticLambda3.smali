.class public final synthetic Lher/mod/DeletedArchiveActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lher/mod/DeletedArchiveActivity;

.field public final synthetic f$1:Lher/mod/ModAyu$ArchiveEntry;


# direct methods
.method public synthetic constructor <init>(Lher/mod/DeletedArchiveActivity;Lher/mod/ModAyu$ArchiveEntry;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/DeletedArchiveActivity$$ExternalSyntheticLambda3;->f$0:Lher/mod/DeletedArchiveActivity;

    iput-object p2, p0, Lher/mod/DeletedArchiveActivity$$ExternalSyntheticLambda3;->f$1:Lher/mod/ModAyu$ArchiveEntry;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lher/mod/DeletedArchiveActivity$$ExternalSyntheticLambda3;->f$0:Lher/mod/DeletedArchiveActivity;

    iget-object v1, p0, Lher/mod/DeletedArchiveActivity$$ExternalSyntheticLambda3;->f$1:Lher/mod/ModAyu$ArchiveEntry;

    invoke-virtual {v0, v1, p1}, Lher/mod/DeletedArchiveActivity;->lambda$refreshList$3$her-mod-DeletedArchiveActivity(Lher/mod/ModAyu$ArchiveEntry;Landroid/view/View;)V

    return-void
.end method
