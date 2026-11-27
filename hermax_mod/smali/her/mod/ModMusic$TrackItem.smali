.class public final Lher/mod/ModMusic$TrackItem;
.super Ljava/lang/Object;
.source "ModMusic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModMusic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TrackItem"
.end annotation


# instance fields
.field public artist:Ljava/lang/String;

.field public iconIdx:I

.field public path:Ljava/lang/String;

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    .line 42
    iput-object p2, p0, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    .line 43
    iput-object p3, p0, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    .line 44
    iput p4, p0, Lher/mod/ModMusic$TrackItem;->iconIdx:I

    .line 45
    return-void
.end method
