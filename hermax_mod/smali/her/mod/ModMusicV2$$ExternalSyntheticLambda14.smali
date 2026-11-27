.class public final synthetic Lher/mod/ModMusicV2$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda14;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda14;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda14;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda14;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda14;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda14;->f$2:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, p1}, Lher/mod/ModMusicV2;->lambda$showPeerPreviewDialog$15(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method
