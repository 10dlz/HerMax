.class public final Lher/mod/ModUpdater$UpdateInfo;
.super Ljava/lang/Object;
.source "ModUpdater.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModUpdater;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "UpdateInfo"
.end annotation


# instance fields
.field public apkUrl:Ljava/lang/String;

.field public baseVersion:Ljava/lang/String;

.field public final changelog:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public force:Z

.field public minSupportedCode:I

.field public modVersionCode:I

.field public modVersionName:Ljava/lang/String;

.field public pageUrl:Ljava/lang/String;

.field public publishedAt:Ljava/lang/String;

.field public sha256:Ljava/lang/String;

.field public sizeMb:Ljava/lang/String;

.field public subtitle:Ljava/lang/String;

.field public telegramUrl:Ljava/lang/String;

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lher/mod/ModUpdater$UpdateInfo;->changelog:Ljava/util/List;

    return-void
.end method
