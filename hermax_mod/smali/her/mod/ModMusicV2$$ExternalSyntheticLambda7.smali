.class public final synthetic Lher/mod/ModMusicV2$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:J

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda7;->f$0:Landroid/content/Context;

    iput-wide p2, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda7;->f$1:J

    iput-object p4, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda7;->f$2:Ljava/lang/String;

    iput-object p5, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda7;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda7;->f$0:Landroid/content/Context;

    iget-wide v1, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda7;->f$1:J

    iget-object v3, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda7;->f$2:Ljava/lang/String;

    iget-object v4, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda7;->f$3:Ljava/lang/String;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lher/mod/ModMusicV2;->lambda$wirePeerCard$19(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method
