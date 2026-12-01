.class public final Lher/mod/HerBadgesV3$RedeemResult;
.super Ljava/lang/Object;
.source "HerBadgesV3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerBadgesV3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RedeemResult"
.end annotation


# instance fields
.field public already:Z

.field public code:Ljava/lang/String;

.field public error:Ljava/lang/String;

.field public message:Ljava/lang/String;

.field public ok:Z

.field public peerId:J

.field public presets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public titleRu:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lher/mod/HerBadgesV3$RedeemResult;->code:Ljava/lang/String;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lher/mod/HerBadgesV3$RedeemResult;->presets:Ljava/util/List;

    iput-object v0, p0, Lher/mod/HerBadgesV3$RedeemResult;->titleRu:Ljava/lang/String;

    iput-object v0, p0, Lher/mod/HerBadgesV3$RedeemResult;->error:Ljava/lang/String;

    iput-object v0, p0, Lher/mod/HerBadgesV3$RedeemResult;->message:Ljava/lang/String;

    return-void
.end method
