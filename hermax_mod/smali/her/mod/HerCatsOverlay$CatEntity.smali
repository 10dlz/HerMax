.class final Lher/mod/HerCatsOverlay$CatEntity;
.super Ljava/lang/Object;
.source "HerCatsOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerCatsOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CatEntity"
.end annotation


# instance fields
.field angle:F

.field blush:F

.field dir:I

.field flying:Z

.field full:F

.field held:Z

.field hopOffY:F

.field hopVy:F

.field idleSec:F

.field phase:F

.field roamDir:F

.field roamTimer:F

.field say:Ljava/lang/String;

.field sayLeft:F

.field sizePx:F

.field sx:F

.field sy:F

.field vx:F

.field vy:F

.field x:F

.field y:F


# direct methods
.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lher/mod/HerCatsOverlay$CatEntity;->sx:F

    iput v0, p0, Lher/mod/HerCatsOverlay$CatEntity;->sy:F

    const/4 v0, 0x0

    iput v0, p0, Lher/mod/HerCatsOverlay$CatEntity;->blush:F

    iput v0, p0, Lher/mod/HerCatsOverlay$CatEntity;->angle:F

    const/4 v1, 0x1

    iput v1, p0, Lher/mod/HerCatsOverlay$CatEntity;->dir:I

    iput v0, p0, Lher/mod/HerCatsOverlay$CatEntity;->phase:F

    const/4 v1, 0x0

    iput-boolean v1, p0, Lher/mod/HerCatsOverlay$CatEntity;->held:Z

    iput-boolean v1, p0, Lher/mod/HerCatsOverlay$CatEntity;->flying:Z

    const-string v1, ""

    iput-object v1, p0, Lher/mod/HerCatsOverlay$CatEntity;->say:Ljava/lang/String;

    iput v0, p0, Lher/mod/HerCatsOverlay$CatEntity;->sayLeft:F

    iput v0, p0, Lher/mod/HerCatsOverlay$CatEntity;->full:F

    iput v0, p0, Lher/mod/HerCatsOverlay$CatEntity;->idleSec:F

    const/high16 v1, 0x40200000    # 2.5f

    iput v1, p0, Lher/mod/HerCatsOverlay$CatEntity;->roamTimer:F

    iput v0, p0, Lher/mod/HerCatsOverlay$CatEntity;->roamDir:F

    iput v0, p0, Lher/mod/HerCatsOverlay$CatEntity;->hopVy:F

    iput v0, p0, Lher/mod/HerCatsOverlay$CatEntity;->hopOffY:F

    return-void
.end method
