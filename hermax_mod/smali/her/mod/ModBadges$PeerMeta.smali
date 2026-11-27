.class public final Lher/mod/ModBadges$PeerMeta;
.super Ljava/lang/Object;
.source "ModBadges.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModBadges;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PeerMeta"
.end annotation


# instance fields
.field public volatile badgeMask:I

.field public volatile frameStyle:I

.field public volatile musicArtist:Ljava/lang/String;

.field public volatile musicIcon:I

.field public volatile musicTitle:Ljava/lang/String;

.field public volatile updatedAtMs:J


# direct methods
.method public constructor <init>(IIILjava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput p1, p0, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    .line 65
    iput p2, p0, Lher/mod/ModBadges$PeerMeta;->frameStyle:I

    .line 66
    iput p3, p0, Lher/mod/ModBadges$PeerMeta;->musicIcon:I

    .line 67
    const-string p1, ""

    if-eqz p4, :cond_0

    goto :goto_0

    :cond_0
    move-object p4, p1

    :goto_0
    iput-object p4, p0, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    .line 68
    if-eqz p5, :cond_1

    goto :goto_1

    :cond_1
    move-object p5, p1

    :goto_1
    iput-object p5, p0, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    .line 69
    iput-wide p6, p0, Lher/mod/ModBadges$PeerMeta;->updatedAtMs:J

    .line 70
    return-void
.end method
