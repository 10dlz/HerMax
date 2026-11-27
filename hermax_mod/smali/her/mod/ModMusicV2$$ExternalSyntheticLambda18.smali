.class public final synthetic Lher/mod/ModMusicV2$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda18;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda18;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda18;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda18;->f$1:Ljava/lang/Runnable;

    invoke-static {v0, v1, p1, p2, p3}, Lher/mod/ModMusicV2;->lambda$toggleStreamPreview$3(Landroid/content/Context;Ljava/lang/Runnable;Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method
