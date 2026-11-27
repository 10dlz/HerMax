.class public final synthetic Lher/mod/ModUpdater$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$1:Landroid/widget/ProgressBar;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Landroid/app/AlertDialog;

.field public final synthetic f$4:Landroid/app/Activity;

.field public final synthetic f$5:Ljava/io/File;

.field public final synthetic f$6:Lher/mod/ModUpdater$UpdateInfo;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/app/AlertDialog;Landroid/app/Activity;Ljava/io/File;Lher/mod/ModUpdater$UpdateInfo;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;->f$1:Landroid/widget/ProgressBar;

    iput-object p3, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;->f$3:Landroid/app/AlertDialog;

    iput-object p5, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;->f$4:Landroid/app/Activity;

    iput-object p6, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;->f$5:Ljava/io/File;

    iput-object p7, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;->f$6:Lher/mod/ModUpdater$UpdateInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;->f$1:Landroid/widget/ProgressBar;

    iget-object v2, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;->f$3:Landroid/app/AlertDialog;

    iget-object v4, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;->f$4:Landroid/app/Activity;

    iget-object v5, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;->f$5:Ljava/io/File;

    iget-object v6, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda1;->f$6:Lher/mod/ModUpdater$UpdateInfo;

    invoke-static/range {v0 .. v6}, Lher/mod/ModUpdater;->lambda$downloadAndInstall$9(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/app/AlertDialog;Landroid/app/Activity;Ljava/io/File;Lher/mod/ModUpdater$UpdateInfo;)V

    return-void
.end method
