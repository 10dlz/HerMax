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
.field public abiLabel:Ljava/lang/String;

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

.field public mirrorUrl:Ljava/lang/String;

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
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lher/mod/ModUpdater$UpdateInfo;->abiLabel:Ljava/lang/String;

    iput-object v0, p0, Lher/mod/ModUpdater$UpdateInfo;->apkUrl:Ljava/lang/String;

    const-string v1, "26.34.1"

    iput-object v1, p0, Lher/mod/ModUpdater$UpdateInfo;->baseVersion:Ljava/lang/String;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lher/mod/ModUpdater$UpdateInfo;->changelog:Ljava/util/List;

    iput-object v0, p0, Lher/mod/ModUpdater$UpdateInfo;->mirrorUrl:Ljava/lang/String;

    iput-object v0, p0, Lher/mod/ModUpdater$UpdateInfo;->modVersionName:Ljava/lang/String;

    const-string v1, "https://herstore.pages.dev/#app=hermax"

    iput-object v1, p0, Lher/mod/ModUpdater$UpdateInfo;->pageUrl:Ljava/lang/String;

    iput-object v0, p0, Lher/mod/ModUpdater$UpdateInfo;->publishedAt:Ljava/lang/String;

    iput-object v0, p0, Lher/mod/ModUpdater$UpdateInfo;->sha256:Ljava/lang/String;

    iput-object v0, p0, Lher/mod/ModUpdater$UpdateInfo;->sizeMb:Ljava/lang/String;

    iput-object v0, p0, Lher/mod/ModUpdater$UpdateInfo;->subtitle:Ljava/lang/String;

    const-string v1, "https://t.me/HerDlz10"

    iput-object v1, p0, Lher/mod/ModUpdater$UpdateInfo;->telegramUrl:Ljava/lang/String;

    iput-object v0, p0, Lher/mod/ModUpdater$UpdateInfo;->title:Ljava/lang/String;

    return-void
.end method
