.class public final Lher/mod/HerBadgesCatalog$BadgeDef;
.super Ljava/lang/Object;
.source "HerBadgesCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerBadgesCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BadgeDef"
.end annotation


# instance fields
.field public final bg:I

.field public final category:Ljava/lang/String;

.field public final descRu:Ljava/lang/String;

.field public final fg:I

.field public final fgSpec:Ljava/lang/String;

.field public final id:Ljava/lang/String;

.field public final nameRu:Ljava/lang/String;

.field public final scale512:F

.field public final trans512:F


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    iput-object p2, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    iput-object p3, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->category:Ljava/lang/String;

    iput-object p4, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->descRu:Ljava/lang/String;

    iput p5, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->bg:I

    iput p6, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->fg:I

    iput-object p7, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->fgSpec:Ljava/lang/String;

    iput p8, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->trans512:F

    iput p9, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->scale512:F

    return-void
.end method
