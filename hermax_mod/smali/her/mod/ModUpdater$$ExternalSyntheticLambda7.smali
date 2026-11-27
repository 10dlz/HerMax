.class public final synthetic Lher/mod/ModUpdater$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Landroid/widget/LinearLayout;

.field public final synthetic f$3:Landroid/app/Activity;

.field public final synthetic f$4:Lher/mod/ModUpdater$UpdateInfo;

.field public final synthetic f$5:Landroid/app/AlertDialog;

.field public final synthetic f$6:Landroid/widget/ProgressBar;

.field public final synthetic f$7:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/app/AlertDialog;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$2:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$3:Landroid/app/Activity;

    iput-object p5, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$4:Lher/mod/ModUpdater$UpdateInfo;

    iput-object p6, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$5:Landroid/app/AlertDialog;

    iput-object p7, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$6:Landroid/widget/ProgressBar;

    iput-object p8, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$7:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 9

    .line 0
    iget-object v0, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$2:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$3:Landroid/app/Activity;

    iget-object v4, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$4:Lher/mod/ModUpdater$UpdateInfo;

    iget-object v5, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$5:Landroid/app/AlertDialog;

    iget-object v6, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$6:Landroid/widget/ProgressBar;

    iget-object v7, p0, Lher/mod/ModUpdater$$ExternalSyntheticLambda7;->f$7:Landroid/widget/TextView;

    move-object v8, p1

    invoke-static/range {v0 .. v8}, Lher/mod/ModUpdater;->lambda$showUpdateDialog$7(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/app/Activity;Lher/mod/ModUpdater$UpdateInfo;Landroid/app/AlertDialog;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method
