.class public final synthetic Lher/mod/ModMusic$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Lher/mod/ModMusic$EqualizerBarsView;

.field public final synthetic f$2:[F

.field public final synthetic f$3:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>([ZLher/mod/ModMusic$EqualizerBarsView;[FLjava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda5;->f$0:[Z

    iput-object p2, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda5;->f$1:Lher/mod/ModMusic$EqualizerBarsView;

    iput-object p3, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda5;->f$2:[F

    iput-object p4, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda5;->f$3:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda5;->f$0:[Z

    iget-object v1, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda5;->f$1:Lher/mod/ModMusic$EqualizerBarsView;

    iget-object v2, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda5;->f$2:[F

    iget-object v3, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda5;->f$3:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, v3, p1}, Lher/mod/ModMusic;->lambda$createPeerMusicCard$5([ZLher/mod/ModMusic$EqualizerBarsView;[FLjava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method
