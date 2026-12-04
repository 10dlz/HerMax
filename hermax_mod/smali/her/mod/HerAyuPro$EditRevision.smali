.class public final Lher/mod/HerAyuPro$EditRevision;
.super Ljava/lang/Object;
.source "HerAyuPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerAyuPro;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "EditRevision"
.end annotation


# instance fields
.field public final text:Ljava/lang/String;

.field public final timeMs:J


# direct methods
.method public constructor <init>(JLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lher/mod/HerAyuPro$EditRevision;->timeMs:J

    if-nez p3, :cond_0

    const-string p3, ""

    :cond_0
    iput-object p3, p0, Lher/mod/HerAyuPro$EditRevision;->text:Ljava/lang/String;

    return-void
.end method
