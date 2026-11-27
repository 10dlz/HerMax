.class public final Lher/mod/ModStreaks$StreakState;
.super Ljava/lang/Object;
.source "ModStreaks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModStreaks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StreakState"
.end annotation


# instance fields
.field public inDay:J

.field public lastMutual:J

.field public outDay:J

.field public streak:I


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lher/mod/ModStreaks$StreakState;->inDay:J

    .line 31
    iput-wide v0, p0, Lher/mod/ModStreaks$StreakState;->outDay:J

    .line 32
    iput-wide v0, p0, Lher/mod/ModStreaks$StreakState;->lastMutual:J

    return-void
.end method

.method synthetic constructor <init>(Lher/mod/ModStreaks$StreakState-IA;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/ModStreaks$StreakState;-><init>()V

    return-void
.end method
