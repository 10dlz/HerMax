.class public final Lher/mod/HerBadgesV3$CodeInfo;
.super Ljava/lang/Object;
.source "HerBadgesV3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerBadgesV3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CodeInfo"
.end annotation


# instance fields
.field public aboutRu:Ljava/lang/String;

.field public allowChats:Z

.field public code:Ljava/lang/String;

.field public error:Ljava/lang/String;

.field public max:I

.field public message:Ljava/lang/String;

.field public ok:Z

.field public presets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public remaining:I

.field public titleRu:Ljava/lang/String;

.field public used:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lher/mod/HerBadgesV3$CodeInfo;->code:Ljava/lang/String;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lher/mod/HerBadgesV3$CodeInfo;->presets:Ljava/util/List;

    iput-object v0, p0, Lher/mod/HerBadgesV3$CodeInfo;->titleRu:Ljava/lang/String;

    iput-object v0, p0, Lher/mod/HerBadgesV3$CodeInfo;->aboutRu:Ljava/lang/String;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lher/mod/HerBadgesV3$CodeInfo;->allowChats:Z

    iput v1, p0, Lher/mod/HerBadgesV3$CodeInfo;->used:I

    iput v1, p0, Lher/mod/HerBadgesV3$CodeInfo;->max:I

    iput v1, p0, Lher/mod/HerBadgesV3$CodeInfo;->remaining:I

    iput-object v0, p0, Lher/mod/HerBadgesV3$CodeInfo;->error:Ljava/lang/String;

    iput-object v0, p0, Lher/mod/HerBadgesV3$CodeInfo;->message:Ljava/lang/String;

    return-void
.end method
