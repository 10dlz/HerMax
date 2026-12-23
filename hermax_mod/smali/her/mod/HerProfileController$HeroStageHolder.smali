.class final Lher/mod/HerProfileController$HeroStageHolder;
.super Ljava/lang/Object;
.source "HerProfileController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerProfileController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HeroStageHolder"
.end annotation


# instance fields
.field expandSpring:Lher/mod/HerMotion$Spring;

.field expanded:Z

.field hasValidPhoto:Z

.field heroImage:Landroid/widget/ImageView;

.field loadedUrl:Ljava/lang/String;

.field maxHeightPx:I

.field nameOverlay:Landroid/widget/TextView;

.field stage:Landroid/widget/FrameLayout;


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lher/mod/HerProfileController$HeroStageHolder;->expanded:Z

    iput-boolean v0, p0, Lher/mod/HerProfileController$HeroStageHolder;->hasValidPhoto:Z

    const-string v0, ""

    iput-object v0, p0, Lher/mod/HerProfileController$HeroStageHolder;->loadedUrl:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lher/mod/HerProfileController-IA;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/HerProfileController$HeroStageHolder;-><init>()V

    return-void
.end method
