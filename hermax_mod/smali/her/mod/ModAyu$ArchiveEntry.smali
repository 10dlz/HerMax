.class public final Lher/mod/ModAyu$ArchiveEntry;
.super Ljava/lang/Object;
.source "ModAyu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModAyu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ArchiveEntry"
.end annotation


# instance fields
.field public final chatId:J

.field public final kind:Ljava/lang/String;

.field public final localId:J

.field public final newText:Ljava/lang/String;

.field public final senderUid:J

.field public final serverId:J

.field public final text:Ljava/lang/String;

.field public final timeMs:J


# direct methods
.method public constructor <init>(Ljava/lang/String;JJJJJLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lher/mod/ModAyu$ArchiveEntry;->kind:Ljava/lang/String;

    iput-wide p2, p0, Lher/mod/ModAyu$ArchiveEntry;->chatId:J

    iput-wide p4, p0, Lher/mod/ModAyu$ArchiveEntry;->localId:J

    iput-wide p6, p0, Lher/mod/ModAyu$ArchiveEntry;->serverId:J

    .line 44
    iput-wide p8, p0, Lher/mod/ModAyu$ArchiveEntry;->senderUid:J

    iput-wide p10, p0, Lher/mod/ModAyu$ArchiveEntry;->timeMs:J

    const-string p1, ""

    if-eqz p12, :cond_0

    goto :goto_0

    :cond_0
    move-object p12, p1

    :goto_0
    iput-object p12, p0, Lher/mod/ModAyu$ArchiveEntry;->text:Ljava/lang/String;

    if-eqz p13, :cond_1

    goto :goto_1

    :cond_1
    move-object p13, p1

    :goto_1
    iput-object p13, p0, Lher/mod/ModAyu$ArchiveEntry;->newText:Ljava/lang/String;

    .line 45
    return-void
.end method
