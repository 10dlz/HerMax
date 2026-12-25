.class final Lher/mod/HerSceneFX$GarlandRenderer;
.super Ljava/lang/Object;
.source "HerSceneFX.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerSceneFX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "GarlandRenderer"
.end annotation


# static fields
.field private static final HALO_ALPHAS:[F

.field private static final HALO_STOPS:[F

.field private static final HUE_BUCKETS:I = 0x18

.field private static final MAX_SPARKS:I = 0x30


# instance fields
.field private bAngle:[F

.field private bAx:[F

.field private bAy:[F

.field private bDrop:[F

.field private bFlash:[F

.field private bFreq:[F

.field private bPhase:[F

.field private bScale:[F

.field private bSlot:[I

.field private bTilt:[F

.field private bVel:[F

.field private bulbCount:I

.field private final bulbPaint:Landroid/graphics/Paint;

.field private final bulbPath:Landroid/graphics/Path;

.field private final capPaint:Landroid/graphics/Paint;

.field private final capRimPaint:Landroid/graphics/Paint;

.field private final cordPaint:Landroid/graphics/Paint;

.field private dAx:[F

.field private dAy:[F

.field private dFreq:[F

.field private dLen:[F

.field private dPhase:[F

.field private dSlot:[I

.field private dewCount:I

.field private final filamentPaint:Landroid/graphics/Paint;

.field private final filamentPath:Landroid/graphics/Path;

.field private final glassRimPaint:Landroid/graphics/Paint;

.field private final glintPaint:Landroid/graphics/Paint;

.field private final glintPath:Landroid/graphics/Path;

.field private final haloPaint:Landroid/graphics/Paint;

.field private final hsv:[F

.field private final hueHalos:[Landroid/graphics/RadialGradient;

.field private lastBaseColor:I

.field private lastDensity:F

.field private lastMulti:Z

.field private lastStyle:I

.field private lastTopY:F

.field private lastUltraSlim:Z

.field private lastW:I

.field private final leftSprig:Landroid/graphics/Path;

.field private mFreq:[F

.field private mPhase:[F

.field private mR:[F

.field private mSlot:[I

.field private mX:[F

.field private mY:[F

.field private final mainWire:Landroid/graphics/Path;

.field private microCount:I

.field private nFrosted:[Z

.field private nLen:[F

.field private nX0:[F

.field private nX1:[F

.field private nY0:[F

.field private nY1:[F

.field private needleCount:I

.field private final needlePaint:Landroid/graphics/Paint;

.field private final palColors:[I

.field private final palHalos:[Landroid/graphics/RadialGradient;

.field private final rightSprig:Landroid/graphics/Path;

.field private final shadowPaint:Landroid/graphics/Paint;

.field private final spColor:[I

.field private spCursor:I

.field private final spLife:[F

.field private final spMaxLife:[F

.field private final spRng:Ljava/util/Random;

.field private final spVx:[F

.field private final spVy:[F

.field private final spX:[F

.field private final spY:[F

.field private final subWire:Landroid/graphics/Path;

.field private final subWirePaint:Landroid/graphics/Paint;

.field private topWashColor:I

.field private topWashH:F

.field private topWashShader:Landroid/graphics/LinearGradient;

.field private final washHsv:[F

.field private final washPaint:Landroid/graphics/Paint;

.field private final wirePaint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x5

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    sput-object v1, Lher/mod/HerSceneFX$GarlandRenderer;->HALO_STOPS:[F

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    sput-object v0, Lher/mod/HerSceneFX$GarlandRenderer;->HALO_ALPHAS:[F

    return-void

    :array_0
    .array-data 4
        0x0
        0x3e6147ae    # 0.22f
        0x3ef5c28f    # 0.48f
        0x3f428f5c    # 0.76f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f0f5c29    # 0.56f
        0x3e4ccccd    # 0.2f
        0x3d4ccccd    # 0.05f
        0x0
    .end array-data
.end method

.method constructor <init>()V
    .locals 22

    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->shadowPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->wirePaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->subWirePaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->cordPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->capPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->capRimPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->haloPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->glassRimPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->filamentPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->glintPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->needlePaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->washPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mainWire:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->subWire:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPath:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->glintPath:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->filamentPath:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->leftSprig:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->rightSprig:Landroid/graphics/Path;

    const/4 v1, 0x3

    new-array v3, v1, [F

    iput-object v3, v0, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    new-array v3, v1, [F

    fill-array-data v3, :array_0

    iput-object v3, v0, Lher/mod/HerSceneFX$GarlandRenderer;->washHsv:[F

    const/4 v3, 0x5

    new-array v4, v3, [I

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->palColors:[I

    new-array v3, v3, [Landroid/graphics/RadialGradient;

    iput-object v3, v0, Lher/mod/HerSceneFX$GarlandRenderer;->palHalos:[Landroid/graphics/RadialGradient;

    const/16 v3, 0x18

    new-array v4, v3, [Landroid/graphics/RadialGradient;

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->hueHalos:[Landroid/graphics/RadialGradient;

    const/4 v4, 0x0

    iput v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->topWashColor:I

    const/high16 v5, -0x40800000    # -1.0f

    iput v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->topWashH:F

    const/4 v6, -0x1

    iput v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastW:I

    const v7, -0x3b864000    # -999.0f

    iput v7, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastTopY:F

    iput v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastStyle:I

    iput v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastBaseColor:I

    iput-boolean v2, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastMulti:Z

    iput v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastDensity:F

    iput-boolean v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastUltraSlim:Z

    iput v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    const/16 v5, 0x30

    new-array v6, v5, [F

    iput-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->spX:[F

    new-array v6, v5, [F

    iput-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->spY:[F

    new-array v6, v5, [F

    iput-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->spVx:[F

    new-array v6, v5, [F

    iput-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->spVy:[F

    new-array v6, v5, [F

    iput-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->spLife:[F

    new-array v6, v5, [F

    iput-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->spMaxLife:[F

    new-array v5, v5, [I

    iput-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->spColor:[I

    iput v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->spCursor:I

    new-instance v5, Ljava/util/Random;

    invoke-direct {v5}, Ljava/util/Random;-><init>()V

    iput-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->spRng:Ljava/util/Random;

    iput v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->microCount:I

    iput v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dewCount:I

    iput v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->needleCount:I

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->shadowPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->shadowPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->wirePaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->wirePaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->wirePaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->subWirePaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->subWirePaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->cordPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->cordPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->capPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->capRimPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->capRimPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->haloPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->glassRimPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->filamentPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->filamentPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->filamentPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->glintPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->glintPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->needlePaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->needlePaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->washPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPath:Landroid/graphics/Path;

    const v6, -0x41b33333    # -0.2f

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v8, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPath:Landroid/graphics/Path;

    const v13, -0x4128f5c3    # -0.42f

    const v14, 0x3f1eb852    # 0.62f

    const v9, -0x41947ae1    # -0.23f

    const v10, 0x3e23d70a    # 0.16f

    const v11, -0x411eb852    # -0.44f

    const v12, 0x3eae147b    # 0.34f

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v15, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPath:Landroid/graphics/Path;

    const/16 v20, 0x0

    const v21, 0x3f828f5c    # 1.02f

    const v16, -0x41333333    # -0.4f

    const v17, 0x3f5eb852    # 0.87f

    const v18, -0x41a8f5c3    # -0.21f

    const v19, 0x3f828f5c    # 1.02f

    invoke-virtual/range {v15 .. v21}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v8, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPath:Landroid/graphics/Path;

    const v13, 0x3ed70a3d    # 0.42f

    const v9, 0x3e570a3d    # 0.21f

    const v10, 0x3f828f5c    # 1.02f

    const v11, 0x3ecccccd    # 0.4f

    const v12, 0x3f5eb852    # 0.87f

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v15, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPath:Landroid/graphics/Path;

    const v20, 0x3e4ccccd    # 0.2f

    const/16 v21, 0x0

    const v16, 0x3ee147ae    # 0.44f

    const v17, 0x3eae147b    # 0.34f

    const v18, 0x3e6b851f    # 0.23f

    const v19, 0x3e23d70a    # 0.16f

    invoke-virtual/range {v15 .. v21}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPath:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->close()V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->glintPath:Landroid/graphics/Path;

    const v6, -0x418a3d71    # -0.24f

    const v8, 0x3eb851ec    # 0.36f

    invoke-virtual {v5, v6, v8}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v9, v0, Lher/mod/HerSceneFX$GarlandRenderer;->glintPath:Landroid/graphics/Path;

    const v14, -0x419eb852    # -0.22f

    const v15, 0x3f3d70a4    # 0.74f

    const v10, -0x41666666    # -0.3f

    const v11, 0x3ef5c28f    # 0.48f

    const v12, -0x41666666    # -0.3f

    const v13, 0x3f2147ae    # 0.63f

    invoke-virtual/range {v9 .. v15}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->filamentPath:Landroid/graphics/Path;

    const v6, -0x425c28f6    # -0.08f

    const v8, 0x3d23d70a    # 0.04f

    invoke-virtual {v5, v6, v8}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->filamentPath:Landroid/graphics/Path;

    const v6, -0x421eb852    # -0.11f

    const v9, 0x3ed70a3d    # 0.42f

    invoke-virtual {v5, v6, v9}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v10, v0, Lher/mod/HerSceneFX$GarlandRenderer;->filamentPath:Landroid/graphics/Path;

    const v15, 0x3de147ae    # 0.11f

    const v16, 0x3ed70a3d    # 0.42f

    const v11, -0x421eb852    # -0.11f

    const v12, 0x3f19999a    # 0.6f

    const v13, 0x3de147ae    # 0.11f

    const v14, 0x3f19999a    # 0.6f

    invoke-virtual/range {v10 .. v16}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->filamentPath:Landroid/graphics/Path;

    const v6, 0x3da3d70a    # 0.08f

    invoke-virtual {v5, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    new-array v1, v1, [F

    aput v7, v1, v4

    const v5, 0x3f1eb852    # 0.62f

    aput v5, v1, v2

    const/4 v2, 0x2

    const/high16 v5, 0x3f800000    # 1.0f

    aput v5, v1, v2

    move v2, v4

    :goto_0
    if-ge v2, v3, :cond_0

    int-to-float v5, v2

    const/high16 v6, 0x43b40000    # 360.0f

    mul-float/2addr v5, v6

    const/high16 v6, 0x41c00000    # 24.0f

    div-float/2addr v5, v6

    aput v5, v1, v4

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->hueHalos:[Landroid/graphics/RadialGradient;

    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v6

    invoke-static {v6}, Lher/mod/HerSceneFX$GarlandRenderer;->makeUnitHalo(I)Landroid/graphics/RadialGradient;

    move-result-object v6

    aput-object v6, v5, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private buildSprig(Ljava/util/Random;FFFFLandroid/graphics/Path;Ljava/util/List;Ljava/util/List;FZ)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Random;",
            "FFFF",
            "Landroid/graphics/Path;",
            "Ljava/util/List<",
            "[F>;",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;FZ)V"
        }
    .end annotation

    move/from16 v0, p2

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    move-object/from16 v4, p6

    add-float v5, v0, v2

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    add-float v7, v1, v3

    mul-float/2addr v7, v6

    const/high16 v8, 0x40200000    # 2.5f

    mul-float v8, v8, p9

    add-float/2addr v7, v8

    invoke-virtual {v4, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v4, v5, v7, v2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    sub-float v4, v3, v1

    float-to-double v8, v4

    sub-float v4, v2, v0

    float-to-double v10, v4

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v8

    double-to-float v4, v8

    nop

    const/4 v8, 0x1

    move v9, v8

    :goto_0
    const/16 v10, 0xb

    if-ge v9, v10, :cond_4

    int-to-float v11, v9

    int-to-float v10, v10

    div-float/2addr v11, v10

    const/high16 v10, 0x3f800000    # 1.0f

    sub-float v12, v10, v11

    mul-float v13, v12, v12

    mul-float v14, v13, v0

    const/high16 v15, 0x40000000    # 2.0f

    mul-float/2addr v12, v15

    mul-float/2addr v12, v11

    mul-float v15, v12, v5

    add-float/2addr v14, v15

    mul-float v15, v11, v11

    mul-float v16, v15, v2

    add-float v14, v14, v16

    mul-float/2addr v13, v1

    mul-float/2addr v12, v7

    add-float/2addr v13, v12

    mul-float/2addr v15, v3

    add-float/2addr v13, v15

    const/high16 v12, 0x40900000    # 4.5f

    mul-float/2addr v11, v12

    const/high16 v12, 0x41300000    # 11.0f

    sub-float/2addr v12, v11

    invoke-virtual/range {p1 .. p1}, Ljava/util/Random;->nextFloat()F

    move-result v11

    const/high16 v15, 0x40600000    # 3.5f

    mul-float/2addr v11, v15

    add-float/2addr v12, v11

    mul-float v12, v12, p9

    const/4 v11, -0x1

    :goto_1
    if-gt v11, v8, :cond_3

    const v15, 0x3f1eb852    # 0.62f

    if-lez v11, :cond_0

    move/from16 v16, v15

    goto :goto_2

    :cond_0
    const v16, -0x4119999a    # -0.45f

    :goto_2
    invoke-virtual/range {p1 .. p1}, Ljava/util/Random;->nextFloat()F

    move-result v17

    sub-float v17, v17, v6

    const v18, 0x3e6147ae    # 0.22f

    mul-float v17, v17, v18

    add-float v16, v16, v17

    if-eqz p10, :cond_1

    const/high16 v17, -0x40800000    # -1.0f

    goto :goto_3

    :cond_1
    move/from16 v17, v10

    :goto_3
    mul-float v16, v16, v17

    add-float v6, v4, v16

    move/from16 p6, v8

    move/from16 v16, v9

    float-to-double v8, v6

    move/from16 v18, v11

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v10, v10

    mul-float/2addr v10, v12

    add-float/2addr v10, v14

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    double-to-float v8, v8

    mul-float/2addr v8, v12

    add-float/2addr v8, v13

    const/4 v9, 0x5

    new-array v9, v9, [F

    const/4 v11, 0x0

    aput v14, v9, v11

    aput v13, v9, p6

    const/16 v19, 0x2

    aput v10, v9, v19

    const/4 v10, 0x3

    aput v8, v9, v10

    const/4 v8, 0x4

    aput v12, v9, v8

    move-object/from16 v8, p7

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual/range {p1 .. p1}, Ljava/util/Random;->nextFloat()F

    move-result v9

    cmpl-float v9, v9, v15

    if-lez v9, :cond_2

    move/from16 v11, p6

    :cond_2
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move-object/from16 v10, p8

    invoke-interface {v10, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v18, 0x2

    move/from16 v8, p6

    move/from16 v9, v16

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_3
    move-object/from16 v10, p8

    move/from16 p6, v8

    move/from16 v16, v9

    move-object/from16 v8, p7

    add-int/lit8 v9, v16, 0x1

    move/from16 v8, p6

    const/high16 v6, 0x3f000000    # 0.5f

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method private static cubic(FFFFF)F
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p4

    mul-float v1, v0, v0

    mul-float/2addr v1, v0

    mul-float/2addr v1, p0

    const/high16 p0, 0x40400000    # 3.0f

    mul-float/2addr p0, v0

    mul-float/2addr v0, p0

    mul-float/2addr v0, p4

    mul-float/2addr v0, p1

    add-float/2addr v1, v0

    mul-float/2addr p0, p4

    mul-float/2addr p0, p4

    mul-float/2addr p0, p2

    add-float/2addr v1, p0

    mul-float p0, p4, p4

    mul-float/2addr p0, p4

    mul-float/2addr p0, p3

    add-float/2addr v1, p0

    return v1
.end method

.method private static cubicDeriv(FFFFF)F
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p4

    const/high16 v1, 0x40400000    # 3.0f

    mul-float v2, v0, v1

    mul-float/2addr v2, v0

    sub-float p0, p1, p0

    mul-float/2addr v2, p0

    const/high16 p0, 0x40c00000    # 6.0f

    mul-float/2addr v0, p0

    mul-float/2addr v0, p4

    sub-float p0, p2, p1

    mul-float/2addr v0, p0

    add-float/2addr v2, v0

    mul-float/2addr v1, p4

    mul-float/2addr v1, p4

    sub-float/2addr p3, p2

    mul-float/2addr v1, p3

    add-float/2addr v2, v1

    return v2
.end method

.method private drawHalo(Landroid/graphics/Canvas;FFFLandroid/graphics/RadialGradient;I)V
    .locals 1

    const/4 v0, 0x2

    if-le p6, v0, :cond_1

    if-eqz p5, :cond_1

    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v0, p4, v0

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->haloPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object p5, p0, Lher/mod/HerSceneFX$GarlandRenderer;->haloPaint:Landroid/graphics/Paint;

    const/16 v0, 0xff

    invoke-static {v0, p6}, Ljava/lang/Math;->min(II)I

    move-result p6

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, p4, p4}, Landroid/graphics/Canvas;->scale(FF)V

    const/high16 p2, 0x3f800000    # 1.0f

    iget-object p3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->haloPaint:Landroid/graphics/Paint;

    const/4 p4, 0x0

    invoke-virtual {p1, p4, p4, p2, p3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private ensureBuilt(IFIIZFZ)V
    .locals 48

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v11, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v9, p6

    move/from16 v5, p7

    iget v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastStyle:I

    const/4 v13, 0x1

    if-ne v2, v6, :cond_1

    iget v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastBaseColor:I

    if-ne v3, v6, :cond_1

    iget-boolean v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastMulti:Z

    if-eq v4, v6, :cond_0

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v6, v13

    :goto_1
    const/4 v14, 0x4

    const/4 v15, 0x3

    const/4 v8, 0x2

    const/4 v10, 0x5

    if-eqz v6, :cond_a

    invoke-static {v2}, Lher/mod/HerSceneFX;->-$$Nest$smgetStylePalette(I)[I

    move-result-object v16

    const/4 v12, 0x0

    const/16 v17, 0x0

    :goto_2
    if-ge v12, v10, :cond_9

    if-eqz v4, :cond_2

    move/from16 v18, v10

    iget-object v10, v0, Lher/mod/HerSceneFX$GarlandRenderer;->palColors:[I

    aget v19, v16, v12

    aput v19, v10, v12

    move/from16 v19, v14

    move/from16 v20, v15

    goto :goto_7

    :cond_2
    move/from16 v18, v10

    if-nez v12, :cond_3

    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_4

    :cond_3
    if-ne v12, v13, :cond_4

    const v19, 0x3f70a3d7    # 0.94f

    :goto_3
    move/from16 v10, v19

    goto :goto_4

    :cond_4
    if-ne v12, v8, :cond_5

    const v19, 0x3f6147ae    # 0.88f

    goto :goto_3

    :cond_5
    if-ne v12, v15, :cond_6

    const v10, 0x3f7ae148    # 0.98f

    goto :goto_4

    :cond_6
    const v19, 0x3f68f5c3    # 0.91f

    goto :goto_3

    :goto_4
    if-ne v12, v14, :cond_7

    const v19, 0x3f1eb852    # 0.62f

    :goto_5
    move/from16 v47, v19

    move/from16 v19, v14

    move/from16 v14, v47

    goto :goto_6

    :cond_7
    if-nez v12, :cond_8

    const v19, 0x3f51eb85    # 0.82f

    goto :goto_5

    :cond_8
    move/from16 v19, v14

    const v14, 0x3f7ae148    # 0.98f

    :goto_6
    move/from16 v20, v15

    iget-object v15, v0, Lher/mod/HerSceneFX$GarlandRenderer;->palColors:[I

    invoke-static {v3, v14, v10}, Lher/mod/HerSceneFX;->-$$Nest$smadjustTone(IFF)I

    move-result v10

    aput v10, v15, v12

    :goto_7
    iget-object v10, v0, Lher/mod/HerSceneFX$GarlandRenderer;->palHalos:[Landroid/graphics/RadialGradient;

    iget-object v14, v0, Lher/mod/HerSceneFX$GarlandRenderer;->palColors:[I

    aget v14, v14, v12

    invoke-static {v14}, Lher/mod/HerSceneFX$GarlandRenderer;->makeUnitHalo(I)Landroid/graphics/RadialGradient;

    move-result-object v14

    aput-object v14, v10, v12

    add-int/lit8 v12, v12, 0x1

    move/from16 v10, v18

    move/from16 v14, v19

    move/from16 v15, v20

    goto :goto_2

    :cond_9
    move/from16 v18, v10

    move/from16 v19, v14

    move/from16 v20, v15

    const/4 v10, 0x0

    iput-object v10, v0, Lher/mod/HerSceneFX$GarlandRenderer;->topWashShader:Landroid/graphics/LinearGradient;

    goto :goto_8

    :cond_a
    move/from16 v18, v10

    move/from16 v19, v14

    move/from16 v20, v15

    const/16 v17, 0x0

    :goto_8
    const v10, 0x3c23d70a    # 0.01f

    const/high16 v12, 0x3f000000    # 0.5f

    if-nez v6, :cond_b

    iget v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastW:I

    if-ne v1, v6, :cond_b

    iget-boolean v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastUltraSlim:Z

    if-ne v5, v6, :cond_b

    iget v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastTopY:F

    sub-float v6, v11, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpg-float v6, v6, v12

    if-gez v6, :cond_b

    iget v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastDensity:F

    sub-float v6, v9, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpg-float v6, v6, v10

    if-gez v6, :cond_b

    return-void

    :cond_b
    iput v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastW:I

    iput v11, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastTopY:F

    iput v2, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastStyle:I

    iput v3, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastBaseColor:I

    iput-boolean v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastMulti:Z

    iput v9, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastDensity:F

    iput-boolean v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->lastUltraSlim:Z

    new-instance v3, Ljava/util/Random;

    int-to-long v14, v2

    const-wide/16 v21, 0x61

    mul-long v14, v14, v21

    const-wide/32 v21, 0x48455227

    add-long v14, v14, v21

    invoke-direct {v3, v14, v15}, Ljava/util/Random;-><init>(J)V

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v4, v9

    int-to-float v14, v1

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v15, v4, v6

    add-float/2addr v15, v14

    const/high16 v16, 0x438c0000    # 280.0f

    mul-float v16, v16, v9

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v6

    if-ge v1, v6, :cond_c

    move v1, v13

    goto :goto_9

    :cond_c
    move/from16 v1, v17

    :goto_9
    if-eqz v5, :cond_e

    if-ne v2, v13, :cond_d

    const v6, 0x400ccccd    # 2.2f

    goto :goto_a

    :cond_d
    const v6, 0x404ccccd    # 3.2f

    goto :goto_a

    :cond_e
    if-ne v2, v13, :cond_f

    const v6, 0x40a66666    # 5.2f

    goto :goto_a

    :cond_f
    const v6, 0x4109999a    # 8.6f

    :goto_a
    mul-float/2addr v6, v9

    const v16, 0x3f19999a    # 0.6f

    if-eqz v5, :cond_10

    move/from16 v21, v16

    goto :goto_b

    :cond_10
    const v21, 0x3fb33333    # 1.4f

    :goto_b
    mul-float v21, v21, v9

    if-eqz v1, :cond_11

    move/from16 v23, v10

    const/high16 v10, 0x40000000    # 2.0f

    goto :goto_c

    :cond_11
    const/high16 v22, 0x40400000    # 3.0f

    move/from16 v23, v10

    move/from16 v10, v22

    :goto_c
    move/from16 v22, v12

    iget-object v12, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mainWire:Landroid/graphics/Path;

    invoke-virtual {v12}, Landroid/graphics/Path;->reset()V

    iget-object v12, v0, Lher/mod/HerSceneFX$GarlandRenderer;->subWire:Landroid/graphics/Path;

    invoke-virtual {v12}, Landroid/graphics/Path;->reset()V

    iget-object v12, v0, Lher/mod/HerSceneFX$GarlandRenderer;->leftSprig:Landroid/graphics/Path;

    invoke-virtual {v12}, Landroid/graphics/Path;->reset()V

    iget-object v12, v0, Lher/mod/HerSceneFX$GarlandRenderer;->rightSprig:Landroid/graphics/Path;

    invoke-virtual {v12}, Landroid/graphics/Path;->reset()V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    move/from16 v24, v8

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    move/from16 p1, v1

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 p4, v3

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_12

    const/16 v27, 0x2a

    goto :goto_d

    :cond_12
    const/16 v27, 0x48

    :goto_d
    move/from16 v5, v27

    move/from16 p5, v6

    move/from16 v6, v17

    :goto_e
    const v27, 0x3fc66666    # 1.55f

    const-wide/high16 v28, 0x4010000000000000L    # 4.0

    const v30, 0x408ccccd    # 4.4f

    const v31, 0x3f5c28f6    # 0.86f

    move/from16 v32, v14

    move/from16 v33, v15

    const-wide v34, 0x400921fb54442d18L    # Math.PI

    const v36, 0x3ecccccd    # 0.4f

    const v37, 0x3e0f5c29    # 0.14f

    if-gt v6, v5, :cond_16

    int-to-float v14, v6

    int-to-float v15, v5

    div-float/2addr v14, v15

    neg-float v15, v4

    mul-float v38, v14, v33

    add-float v15, v15, v38

    move/from16 v38, v5

    move/from16 v39, v6

    float-to-double v5, v14

    mul-double v5, v5, v34

    move-wide/from16 v34, v5

    float-to-double v5, v10

    mul-double v5, v5, v34

    move-wide/from16 v34, v5

    invoke-static/range {v34 .. v35}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    move-object/from16 v40, v13

    move/from16 v41, v14

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    invoke-static {v5, v6, v13, v14}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float v14, v41, v30

    add-float v14, v14, v36

    float-to-double v13, v14

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v6, v13

    mul-float v6, v6, v37

    add-float v6, v6, v31

    add-float v13, v11, v21

    mul-float v5, v5, p5

    mul-float/2addr v5, v6

    add-float/2addr v13, v5

    if-nez v39, :cond_13

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mainWire:Landroid/graphics/Path;

    invoke-virtual {v5, v15, v13}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_f

    :cond_13
    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mainWire:Landroid/graphics/Path;

    invoke-virtual {v5, v15, v13}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_f
    mul-double v5, v34, v28

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    const/4 v6, 0x1

    if-ne v2, v6, :cond_14

    const/high16 v27, 0x3f800000    # 1.0f

    :cond_14
    mul-float v5, v5, v27

    mul-float/2addr v5, v9

    if-nez v39, :cond_15

    iget-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->subWire:Landroid/graphics/Path;

    add-float/2addr v13, v5

    invoke-virtual {v6, v15, v13}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_10

    :cond_15
    iget-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->subWire:Landroid/graphics/Path;

    add-float/2addr v13, v5

    invoke-virtual {v6, v15, v13}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_10
    add-int/lit8 v6, v39, 0x1

    move/from16 v14, v32

    move/from16 v15, v33

    move/from16 v5, v38

    move-object/from16 v13, v40

    goto/16 :goto_e

    :cond_16
    move-object/from16 v40, v13

    const/4 v13, 0x1

    if-eq v2, v13, :cond_1d

    if-eqz p1, :cond_17

    move/from16 v13, v18

    goto :goto_11

    :cond_17
    const/16 v13, 0x9

    :goto_11
    move/from16 v14, v17

    :goto_12
    if-ge v14, v13, :cond_1c

    int-to-float v15, v14

    add-float v15, v15, v22

    int-to-float v5, v13

    div-float/2addr v15, v5

    invoke-virtual/range {p4 .. p4}, Ljava/util/Random;->nextFloat()F

    move-result v5

    sub-float v5, v5, v22

    const v39, 0x3ca3d70a    # 0.02f

    mul-float v5, v5, v39

    add-float/2addr v15, v5

    const v5, 0x3f733333    # 0.95f

    invoke-static {v5, v15}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const v15, 0x3d4ccccd    # 0.05f

    invoke-static {v15, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    neg-float v15, v4

    mul-float v39, v5, v33

    add-float v15, v15, v39

    const/high16 v39, 0x41900000    # 18.0f

    mul-float v39, v39, v9

    cmpg-float v41, v15, v39

    if-ltz v41, :cond_1b

    sub-float v39, v32, v39

    cmpl-float v39, v15, v39

    if-lez v39, :cond_18

    move-object/from16 v39, v7

    move v7, v13

    move/from16 v43, v14

    const v41, 0x40c90fd0

    goto/16 :goto_15

    :cond_18
    move-object/from16 v39, v7

    const v41, 0x40c90fd0

    float-to-double v6, v5

    mul-double v6, v6, v34

    move/from16 v42, v5

    move-wide/from16 v43, v6

    float-to-double v5, v10

    mul-double v43, v43, v5

    move-wide/from16 v45, v5

    invoke-static/range {v43 .. v44}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    move v7, v13

    move/from16 v43, v14

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    invoke-static {v5, v6, v13, v14}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float v6, v42, v30

    add-float v6, v6, v36

    float-to-double v13, v6

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v6, v13

    mul-float v6, v6, v37

    add-float v6, v6, v31

    add-float v13, v11, v21

    mul-float v14, p5, v5

    mul-float/2addr v14, v6

    add-float/2addr v13, v14

    add-float v14, v42, v23

    move/from16 v42, v5

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v14}, Ljava/lang/Math;->min(FF)F

    move-result v14

    move/from16 v44, v6

    float-to-double v5, v14

    mul-double v5, v5, v34

    mul-double v5, v5, v45

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    move/from16 v45, v13

    move/from16 v46, v14

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    invoke-static {v5, v6, v13, v14}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float v14, v46, v30

    add-float v14, v14, v36

    float-to-double v13, v14

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v6, v13

    mul-float v6, v6, v37

    add-float v6, v6, v31

    mul-float/2addr v5, v6

    mul-float v6, v42, v44

    sub-float/2addr v5, v6

    mul-float v6, p5, v5

    mul-float v5, v33, v23

    float-to-double v13, v6

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    float-to-double v5, v5

    invoke-static {v13, v14, v5, v6}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float v5, v5, v37

    invoke-virtual/range {p4 .. p4}, Ljava/util/Random;->nextFloat()F

    move-result v6

    if-eqz p7, :cond_19

    const v13, 0x3f666666    # 0.9f

    mul-float/2addr v6, v13

    add-float v6, v6, v16

    goto :goto_13

    :cond_19
    const v13, 0x4019999a    # 2.4f

    mul-float/2addr v6, v13

    const v13, 0x3fe66666    # 1.8f

    add-float/2addr v6, v13

    :goto_13
    mul-float/2addr v6, v9

    invoke-virtual/range {p4 .. p4}, Ljava/util/Random;->nextFloat()F

    move-result v13

    if-eqz p7, :cond_1a

    const v14, 0x3d8f5c29    # 0.07f

    mul-float/2addr v13, v14

    const v14, 0x3ed70a3d    # 0.42f

    goto :goto_14

    :cond_1a
    mul-float v13, v13, v37

    const v14, 0x3f28f5c3    # 0.66f

    :goto_14
    add-float/2addr v13, v14

    invoke-virtual/range {p4 .. p4}, Ljava/util/Random;->nextFloat()F

    move-result v14

    mul-float v14, v14, v41

    invoke-virtual/range {p4 .. p4}, Ljava/util/Random;->nextFloat()F

    move-result v42

    const v44, 0x3f0ccccd    # 0.55f

    mul-float v42, v42, v44

    const v44, 0x3f266666    # 0.65f

    add-float v42, v42, v44

    move/from16 v44, v5

    const/4 v5, 0x7

    new-array v5, v5, [F

    aput v15, v5, v17

    const/16 v26, 0x1

    aput v45, v5, v26

    aput v6, v5, v24

    aput v13, v5, v20

    aput v44, v5, v19

    aput v14, v5, v18

    const/4 v6, 0x6

    aput v42, v5, v6

    invoke-interface {v12, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    rem-int/lit8 v14, v43, 0x5

    filled-new-array {v14}, [I

    move-result-object v5

    invoke-interface {v8, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_1b
    move-object/from16 v39, v7

    move v7, v13

    move/from16 v43, v14

    const v41, 0x40c90fd0

    :goto_15
    add-int/lit8 v14, v43, 0x1

    move v13, v7

    move-object/from16 v7, v39

    goto/16 :goto_12

    :cond_1c
    move-object/from16 v39, v7

    const v41, 0x40c90fd0

    goto :goto_16

    :cond_1d
    move-object/from16 v39, v7

    const v41, 0x40c90fd0

    :goto_16
    const/4 v13, 0x1

    if-ne v2, v13, :cond_1e

    const/16 v5, 0x12

    goto :goto_17

    :cond_1e
    if-eqz p1, :cond_1f

    const/16 v5, 0xb

    goto :goto_17

    :cond_1f
    const/16 v5, 0x14

    :goto_17
    move/from16 v6, v17

    :goto_18
    if-ge v6, v5, :cond_23

    int-to-float v7, v6

    const v13, 0x3e99999a    # 0.3f

    add-float/2addr v7, v13

    invoke-virtual/range {p4 .. p4}, Ljava/util/Random;->nextFloat()F

    move-result v13

    mul-float v13, v13, v36

    add-float/2addr v7, v13

    int-to-float v13, v5

    div-float/2addr v7, v13

    const v13, 0x3f7851ec    # 0.97f

    invoke-static {v13, v7}, Ljava/lang/Math;->min(FF)F

    move-result v7

    const v13, 0x3cf5c28f    # 0.03f

    invoke-static {v13, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    neg-float v13, v4

    mul-float v15, v7, v33

    add-float/2addr v13, v15

    const/high16 v14, 0x40c00000    # 6.0f

    mul-float/2addr v14, v9

    cmpg-float v15, v13, v14

    if-ltz v15, :cond_22

    sub-float v14, v32, v14

    cmpl-float v14, v13, v14

    if-lez v14, :cond_20

    move/from16 v22, v5

    move/from16 v23, v6

    move-object/from16 v5, v39

    move-object/from16 v7, v40

    goto/16 :goto_1a

    :cond_20
    float-to-double v14, v7

    mul-double v14, v14, v34

    move/from16 v22, v5

    move/from16 v23, v6

    float-to-double v5, v10

    mul-double/2addr v14, v5

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    move/from16 v42, v13

    move-wide/from16 v43, v14

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    invoke-static {v5, v6, v13, v14}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float v7, v7, v30

    add-float v7, v7, v36

    float-to-double v6, v7

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float v6, v6, v37

    add-float v6, v6, v31

    add-float v7, v11, v21

    mul-float v5, v5, p5

    mul-float/2addr v5, v6

    add-float/2addr v7, v5

    mul-double v14, v43, v28

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    const/4 v13, 0x1

    if-ne v2, v13, :cond_21

    const/high16 v6, 0x3f800000    # 1.0f

    goto :goto_19

    :cond_21
    move/from16 v6, v27

    :goto_19
    mul-float/2addr v5, v6

    mul-float/2addr v5, v9

    add-float/2addr v7, v5

    invoke-virtual/range {p4 .. p4}, Ljava/util/Random;->nextFloat()F

    move-result v5

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v5, v6

    const v6, 0x3f59999a    # 0.85f

    add-float/2addr v5, v6

    mul-float/2addr v5, v9

    invoke-virtual/range {p4 .. p4}, Ljava/util/Random;->nextFloat()F

    move-result v6

    mul-float v6, v6, v41

    invoke-virtual/range {p4 .. p4}, Ljava/util/Random;->nextFloat()F

    move-result v13

    const v14, 0x3f666666    # 0.9f

    mul-float/2addr v13, v14

    const v14, 0x3f8ccccd    # 1.1f

    add-float/2addr v13, v14

    move/from16 v14, v18

    new-array v15, v14, [F

    aput v42, v15, v17

    const/16 v26, 0x1

    aput v7, v15, v26

    aput v5, v15, v24

    aput v6, v15, v20

    aput v13, v15, v19

    move-object/from16 v5, v39

    invoke-interface {v5, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    rem-int/lit8 v6, v23, 0x5

    filled-new-array {v6}, [I

    move-result-object v6

    move-object/from16 v7, v40

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_22
    move/from16 v22, v5

    move/from16 v23, v6

    move-object/from16 v5, v39

    move-object/from16 v7, v40

    :goto_1a
    add-int/lit8 v6, v23, 0x1

    move-object/from16 v39, v5

    move-object/from16 v40, v7

    move/from16 v5, v22

    const/16 v18, 0x5

    goto/16 :goto_18

    :cond_23
    move-object/from16 v5, v39

    move-object/from16 v7, v40

    const/4 v13, 0x1

    if-ne v2, v13, :cond_2d

    if-eqz p1, :cond_24

    const/16 v6, 0x9

    goto :goto_1b

    :cond_24
    const/16 v6, 0x10

    :goto_1b
    move/from16 v13, v17

    :goto_1c
    if-ge v13, v6, :cond_2c

    int-to-float v14, v13

    const v15, 0x3ee66666    # 0.45f

    add-float/2addr v14, v15

    int-to-float v15, v6

    div-float/2addr v14, v15

    neg-float v15, v4

    mul-float v22, v14, v33

    add-float v15, v15, v22

    cmpg-float v22, v15, v4

    if-ltz v22, :cond_2b

    sub-float v22, v32, v4

    cmpl-float v22, v15, v22

    if-lez v22, :cond_25

    move/from16 v27, v4

    move/from16 v22, v6

    move-object/from16 v40, v7

    move/from16 v23, v10

    goto/16 :goto_20

    :cond_25
    move/from16 v22, v6

    move-object/from16 v40, v7

    float-to-double v6, v14

    mul-double v6, v6, v34

    move-wide/from16 v27, v6

    float-to-double v6, v10

    mul-double v6, v6, v27

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    move/from16 v23, v10

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    invoke-static {v6, v7, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float v14, v14, v30

    add-float v14, v14, v36

    float-to-double v9, v14

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v7, v9

    mul-float v7, v7, v37

    add-float v7, v7, v31

    add-float v9, v11, v21

    mul-float v6, v6, p5

    mul-float/2addr v6, v7

    add-float/2addr v9, v6

    rem-int/lit8 v6, v13, 0x3

    if-eqz p7, :cond_28

    if-nez v6, :cond_26

    const v6, 0x4059999a    # 3.4f

    goto :goto_1d

    :cond_26
    const/4 v7, 0x1

    if-ne v6, v7, :cond_27

    const/high16 v6, 0x40a00000    # 5.0f

    goto :goto_1d

    :cond_27
    const v6, 0x40d33333    # 6.6f

    :goto_1d
    mul-float v6, v6, p6

    invoke-virtual/range {p4 .. p4}, Ljava/util/Random;->nextFloat()F

    move-result v7

    const v10, 0x3f99999a    # 1.2f

    mul-float/2addr v7, v10

    mul-float v7, v7, p6

    add-float/2addr v6, v7

    goto :goto_1f

    :cond_28
    if-nez v6, :cond_29

    const/high16 v6, 0x40d00000    # 6.5f

    goto :goto_1e

    :cond_29
    const/4 v7, 0x1

    if-ne v6, v7, :cond_2a

    const/high16 v6, 0x41380000    # 11.5f

    goto :goto_1e

    :cond_2a
    const/high16 v6, 0x41800000    # 16.0f

    :goto_1e
    mul-float v6, v6, p6

    invoke-virtual/range {p4 .. p4}, Ljava/util/Random;->nextFloat()F

    move-result v7

    const/high16 v10, 0x40200000    # 2.5f

    mul-float/2addr v7, v10

    mul-float v7, v7, p6

    add-float/2addr v6, v7

    :goto_1f
    invoke-virtual/range {p4 .. p4}, Ljava/util/Random;->nextFloat()F

    move-result v7

    mul-float v7, v7, v41

    invoke-virtual/range {p4 .. p4}, Ljava/util/Random;->nextFloat()F

    move-result v10

    mul-float v10, v10, v16

    const v14, 0x3f4ccccd    # 0.8f

    add-float/2addr v10, v14

    move/from16 v27, v4

    const/4 v14, 0x5

    new-array v4, v14, [F

    aput v15, v4, v17

    const/16 v26, 0x1

    aput v9, v4, v26

    aput v6, v4, v24

    aput v7, v4, v20

    aput v10, v4, v19

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    rem-int/lit8 v4, v13, 0x5

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_20

    :cond_2b
    move/from16 v27, v4

    move/from16 v22, v6

    move-object/from16 v40, v7

    move/from16 v23, v10

    :goto_20
    add-int/lit8 v13, v13, 0x1

    move/from16 v9, p6

    move/from16 v6, v22

    move/from16 v10, v23

    move/from16 v4, v27

    move-object/from16 v7, v40

    goto/16 :goto_1c

    :cond_2c
    move-object/from16 v40, v7

    goto :goto_21

    :cond_2d
    move-object/from16 v40, v7

    :goto_21
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v4

    iput v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    iget-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bAngle:[F

    if-eqz v4, :cond_2e

    iget-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bAngle:[F

    array-length v4, v4

    iget v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    if-eq v4, v6, :cond_2f

    :cond_2e
    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bAngle:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    :cond_2f
    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bAx:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bAy:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bDrop:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bScale:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bTilt:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bPhase:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bFreq:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    new-array v4, v4, [I

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bSlot:[I

    move/from16 v4, v17

    :goto_22
    iget v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    if-ge v4, v6, :cond_30

    invoke-interface {v12, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    iget-object v7, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bAx:[F

    aget v9, v6, v17

    aput v9, v7, v4

    iget-object v7, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bAy:[F

    const/16 v26, 0x1

    aget v9, v6, v26

    aput v9, v7, v4

    iget-object v7, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bDrop:[F

    aget v9, v6, v24

    aput v9, v7, v4

    iget-object v7, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bScale:[F

    aget v9, v6, v20

    aput v9, v7, v4

    iget-object v7, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bTilt:[F

    aget v9, v6, v19

    aput v9, v7, v4

    iget-object v7, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bPhase:[F

    const/16 v18, 0x5

    aget v9, v6, v18

    aput v9, v7, v4

    iget-object v7, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bFreq:[F

    const/4 v9, 0x6

    aget v6, v6, v9

    aput v6, v7, v4

    iget-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bSlot:[I

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [I

    aget v7, v7, v17

    aput v7, v6, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    :cond_30
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    iput v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->microCount:I

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->microCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mX:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->microCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mY:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->microCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mR:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->microCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mPhase:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->microCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mFreq:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->microCount:I

    new-array v4, v4, [I

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mSlot:[I

    move/from16 v4, v17

    :goto_23
    iget v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->microCount:I

    if-ge v4, v6, :cond_31

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    iget-object v7, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mX:[F

    aget v8, v6, v17

    aput v8, v7, v4

    iget-object v7, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mY:[F

    const/16 v26, 0x1

    aget v8, v6, v26

    aput v8, v7, v4

    iget-object v7, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mR:[F

    aget v8, v6, v24

    aput v8, v7, v4

    iget-object v7, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mPhase:[F

    aget v8, v6, v20

    aput v8, v7, v4

    iget-object v7, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mFreq:[F

    aget v6, v6, v19

    aput v6, v7, v4

    iget-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->mSlot:[I

    move-object/from16 v7, v40

    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    aget v8, v8, v17

    aput v8, v6, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    :cond_31
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    iput v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dewCount:I

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dewCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dAx:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dewCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dAy:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dewCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dLen:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dewCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dPhase:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dewCount:I

    new-array v4, v4, [F

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dFreq:[F

    iget v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dewCount:I

    new-array v4, v4, [I

    iput-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dSlot:[I

    move/from16 v4, v17

    :goto_24
    iget v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dewCount:I

    if-ge v4, v5, :cond_32

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    iget-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dAx:[F

    aget v7, v5, v17

    aput v7, v6, v4

    iget-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dAy:[F

    const/16 v26, 0x1

    aget v7, v5, v26

    aput v7, v6, v4

    iget-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dLen:[F

    aget v7, v5, v24

    aput v7, v6, v4

    iget-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dPhase:[F

    aget v7, v5, v20

    aput v7, v6, v4

    iget-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dFreq:[F

    aget v5, v5, v19

    aput v5, v6, v4

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dSlot:[I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [I

    aget v6, v6, v17

    aput v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_24

    :cond_32
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    if-nez p7, :cond_35

    if-eqz v2, :cond_34

    move/from16 v1, v24

    if-ne v2, v1, :cond_33

    goto :goto_25

    :cond_33
    move/from16 v24, v1

    goto :goto_26

    :cond_34
    move/from16 v1, v24

    :goto_25
    const/high16 v2, -0x3f800000    # -4.0f

    mul-float v2, v2, p6

    const/high16 v25, 0x3f800000    # 1.0f

    mul-float v3, p6, v25

    add-float/2addr v3, v11

    const/high16 v4, 0x41f00000    # 30.0f

    mul-float v4, v4, p6

    const/high16 v5, 0x41080000    # 8.5f

    mul-float v5, v5, p6

    add-float/2addr v5, v11

    iget-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->leftSprig:Landroid/graphics/Path;

    const/4 v10, 0x0

    move/from16 v9, p6

    move/from16 v24, v1

    move-object/from16 v1, p4

    invoke-direct/range {v0 .. v10}, Lher/mod/HerSceneFX$GarlandRenderer;->buildSprig(Ljava/util/Random;FFFFLandroid/graphics/Path;Ljava/util/List;Ljava/util/List;FZ)V

    const/high16 v2, 0x40800000    # 4.0f

    mul-float v2, v2, p6

    add-float v2, v32, v2

    const/high16 v4, 0x41e00000    # 28.0f

    mul-float v4, v4, p6

    sub-float v4, v32, v4

    const/high16 v5, 0x40f00000    # 7.5f

    mul-float v5, v5, p6

    add-float/2addr v5, v11

    iget-object v6, v0, Lher/mod/HerSceneFX$GarlandRenderer;->rightSprig:Landroid/graphics/Path;

    const/4 v10, 0x1

    invoke-direct/range {v0 .. v10}, Lher/mod/HerSceneFX$GarlandRenderer;->buildSprig(Ljava/util/Random;FFFFLandroid/graphics/Path;Ljava/util/List;Ljava/util/List;FZ)V

    :cond_35
    :goto_26
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    iput v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->needleCount:I

    iget v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->needleCount:I

    new-array v1, v1, [F

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->nX0:[F

    iget v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->needleCount:I

    new-array v1, v1, [F

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->nY0:[F

    iget v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->needleCount:I

    new-array v1, v1, [F

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->nX1:[F

    iget v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->needleCount:I

    new-array v1, v1, [F

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->nY1:[F

    iget v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->needleCount:I

    new-array v1, v1, [F

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->nLen:[F

    iget v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->needleCount:I

    new-array v1, v1, [Z

    iput-object v1, v0, Lher/mod/HerSceneFX$GarlandRenderer;->nFrosted:[Z

    move/from16 v1, v17

    :goto_27
    iget v2, v0, Lher/mod/HerSceneFX$GarlandRenderer;->needleCount:I

    if-ge v1, v2, :cond_36

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    iget-object v3, v0, Lher/mod/HerSceneFX$GarlandRenderer;->nX0:[F

    aget v4, v2, v17

    aput v4, v3, v1

    iget-object v3, v0, Lher/mod/HerSceneFX$GarlandRenderer;->nY0:[F

    const/16 v26, 0x1

    aget v4, v2, v26

    aput v4, v3, v1

    iget-object v3, v0, Lher/mod/HerSceneFX$GarlandRenderer;->nX1:[F

    aget v4, v2, v24

    aput v4, v3, v1

    iget-object v3, v0, Lher/mod/HerSceneFX$GarlandRenderer;->nY1:[F

    aget v4, v2, v20

    aput v4, v3, v1

    iget-object v3, v0, Lher/mod/HerSceneFX$GarlandRenderer;->nLen:[F

    aget v2, v2, v19

    aput v2, v3, v1

    iget-object v2, v0, Lher/mod/HerSceneFX$GarlandRenderer;->nFrosted:[Z

    invoke-interface {v8, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    aput-boolean v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_27

    :cond_36
    return-void
.end method

.method private static makeUnitHalo(I)Landroid/graphics/RadialGradient;
    .locals 8

    const v0, 0xffffff

    and-int/2addr p0, v0

    sget-object v0, Lher/mod/HerSceneFX$GarlandRenderer;->HALO_STOPS:[F

    array-length v0, v0

    new-array v5, v0, [I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    sget-object v2, Lher/mod/HerSceneFX$GarlandRenderer;->HALO_ALPHAS:[F

    aget v2, v2, v1

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v2, v2, 0x18

    or-int/2addr v2, p0

    aput v2, v5, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    new-instance v1, Landroid/graphics/RadialGradient;

    sget-object v6, Lher/mod/HerSceneFX$GarlandRenderer;->HALO_STOPS:[F

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct/range {v1 .. v7}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    return-object v1
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;IFFIIIZIFZ)V
    .locals 16

    const/4 v14, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    invoke-virtual/range {v0 .. v15}, Lher/mod/HerSceneFX$GarlandRenderer;->draw(Landroid/graphics/Canvas;IFFIIIZIFZFFZF)V

    return-void
.end method

.method draw(Landroid/graphics/Canvas;IFFIIIZIFZFFZF)V
    .locals 36

    move/from16 v8, p6

    if-gtz p2, :cond_0

    return-void

    :cond_0
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v4, p5

    move/from16 v5, p8

    move/from16 v3, p9

    move/from16 v6, p10

    move/from16 v7, p14

    invoke-direct/range {v0 .. v7}, Lher/mod/HerSceneFX$GarlandRenderer;->ensureBuilt(IFIIZFZ)V

    move-object v6, v0

    move v7, v3

    move/from16 v0, p7

    int-to-float v0, v0

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v0, v2

    const v17, 0x3f147ae1    # 0.58f

    mul-float v0, v0, v17

    const v18, 0x3ed70a3d    # 0.42f

    add-float v0, v0, v18

    mul-float v0, v0, p13

    const/high16 v2, 0x3fa00000    # 1.25f

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float v19, v0, p15

    const/high16 v0, 0x3f000000    # 0.5f

    const/high16 v20, 0x43b40000    # 360.0f

    const/high16 v21, 0x41c00000    # 24.0f

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/16 v22, 0x0

    const v4, 0xffffff

    const/4 v5, 0x1

    if-nez p14, :cond_7

    if-ne v8, v3, :cond_1

    iget-object v9, v6, Lher/mod/HerSceneFX$GarlandRenderer;->washHsv:[F

    mul-float v10, p4, v21

    rem-float v10, v10, v20

    aput v10, v9, v22

    iget-object v9, v6, Lher/mod/HerSceneFX$GarlandRenderer;->washHsv:[F

    invoke-static {v9}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v9

    goto :goto_0

    :cond_1
    if-nez v7, :cond_2

    iget-object v9, v6, Lher/mod/HerSceneFX$GarlandRenderer;->palColors:[I

    aget v9, v9, v5

    goto :goto_0

    :cond_2
    if-ne v7, v5, :cond_3

    iget-object v9, v6, Lher/mod/HerSceneFX$GarlandRenderer;->palColors:[I

    aget v9, v9, v22

    goto :goto_0

    :cond_3
    iget-object v9, v6, Lher/mod/HerSceneFX$GarlandRenderer;->palColors:[I

    if-ne v7, v2, :cond_4

    aget v9, v9, v5

    goto :goto_0

    :cond_4
    aget v9, v9, v22

    :goto_0
    const/high16 v10, 0x41b00000    # 22.0f

    mul-float v10, v10, p10

    iget-object v11, v6, Lher/mod/HerSceneFX$GarlandRenderer;->topWashShader:Landroid/graphics/LinearGradient;

    if-eqz v11, :cond_6

    iget v11, v6, Lher/mod/HerSceneFX$GarlandRenderer;->topWashColor:I

    if-ne v9, v11, :cond_6

    iget v11, v6, Lher/mod/HerSceneFX$GarlandRenderer;->topWashH:F

    sub-float v11, v10, v11

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    cmpl-float v11, v11, v0

    if-lez v11, :cond_5

    goto :goto_1

    :cond_5
    move/from16 v23, v10

    goto :goto_2

    :cond_6
    :goto_1
    iput v9, v6, Lher/mod/HerSceneFX$GarlandRenderer;->topWashColor:I

    iput v10, v6, Lher/mod/HerSceneFX$GarlandRenderer;->topWashH:F

    and-int/2addr v9, v4

    new-instance v11, Landroid/graphics/LinearGradient;

    add-float v13, p3, v10

    const/high16 v12, 0x24000000

    or-int/2addr v12, v9

    const/high16 v14, 0xa000000

    or-int/2addr v14, v9

    filled-new-array {v12, v14, v9}, [I

    move-result-object v14

    new-array v15, v2, [F

    fill-array-data v15, :array_0

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v9, v10

    const/4 v10, 0x0

    const/4 v12, 0x0

    move/from16 v23, v9

    move-object v9, v11

    move/from16 v11, p3

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v9, v6, Lher/mod/HerSceneFX$GarlandRenderer;->topWashShader:Landroid/graphics/LinearGradient;

    :goto_2
    iget-object v9, v6, Lher/mod/HerSceneFX$GarlandRenderer;->washPaint:Landroid/graphics/Paint;

    iget-object v10, v6, Lher/mod/HerSceneFX$GarlandRenderer;->topWashShader:Landroid/graphics/LinearGradient;

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v9, v6, Lher/mod/HerSceneFX$GarlandRenderer;->washPaint:Landroid/graphics/Paint;

    const/high16 v10, 0x435c0000    # 220.0f

    mul-float v10, v10, v19

    const/high16 v11, 0x437f0000    # 255.0f

    invoke-static {v11, v10}, Ljava/lang/Math;->min(FF)F

    move-result v10

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    int-to-float v1, v1

    add-float v9, p3, v23

    move v10, v5

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->washPaint:Landroid/graphics/Paint;

    move v11, v3

    move v3, v1

    const/4 v1, 0x0

    move v12, v4

    move v4, v9

    move v13, v10

    move v9, v0

    move v10, v2

    move-object/from16 v0, p1

    move/from16 v2, p3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->washPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_3

    :cond_7
    move v9, v0

    move v10, v2

    move v11, v3

    move v12, v4

    move v13, v5

    move-object/from16 v0, p1

    :goto_3
    iget v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->needleCount:I

    const v14, 0x3f19999a    # 0.6f

    const v15, 0x3f59999a    # 0.85f

    const v2, 0x3fc66666    # 1.55f

    if-lez v1, :cond_b

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->needlePaint:Landroid/graphics/Paint;

    const v4, 0x3f99999a    # 1.2f

    mul-float v5, p10, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->needlePaint:Landroid/graphics/Paint;

    const v4, -0x59dfd0d8

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->leftSprig:Landroid/graphics/Path;

    iget-object v4, v6, Lher/mod/HerSceneFX$GarlandRenderer;->needlePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->rightSprig:Landroid/graphics/Path;

    iget-object v4, v6, Lher/mod/HerSceneFX$GarlandRenderer;->needlePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    move/from16 v1, v22

    :goto_4
    iget v4, v6, Lher/mod/HerSceneFX$GarlandRenderer;->needleCount:I

    if-ge v1, v4, :cond_a

    iget-object v4, v6, Lher/mod/HerSceneFX$GarlandRenderer;->needlePaint:Landroid/graphics/Paint;

    const v5, 0x3f933333    # 1.15f

    mul-float v5, v5, p10

    invoke-static {v15, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, v6, Lher/mod/HerSceneFX$GarlandRenderer;->needlePaint:Landroid/graphics/Paint;

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->nFrosted:[Z

    aget-boolean v5, v5, v1

    if-eqz v5, :cond_8

    const v5, 0x6e6c8078

    goto :goto_5

    :cond_8
    const v5, -0x70dcc5d0

    :goto_5
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v6, Lher/mod/HerSceneFX$GarlandRenderer;->nX0:[F

    aget v4, v4, v1

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->nY0:[F

    aget v5, v5, v1

    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->nX1:[F

    aget v2, v2, v1

    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->nY1:[F

    aget v3, v3, v1

    move/from16 v16, v1

    move v1, v4

    move v4, v3

    move v3, v2

    move v2, v5

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->needlePaint:Landroid/graphics/Paint;

    move/from16 p2, v15

    const p3, 0x3fc66666    # 1.55f

    const v15, 0x3f3851ec    # 0.72f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v0, v6, Lher/mod/HerSceneFX$GarlandRenderer;->nFrosted:[Z

    aget-boolean v0, v0, v16

    if-eqz v0, :cond_9

    iget-object v0, v6, Lher/mod/HerSceneFX$GarlandRenderer;->nX0:[F

    aget v0, v0, v16

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->nX1:[F

    aget v1, v1, v16

    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->nX0:[F

    aget v2, v2, v16

    sub-float/2addr v1, v2

    mul-float/2addr v1, v15

    add-float/2addr v1, v0

    iget-object v0, v6, Lher/mod/HerSceneFX$GarlandRenderer;->nY0:[F

    aget v0, v0, v16

    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->nY1:[F

    aget v2, v2, v16

    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->nY0:[F

    aget v3, v3, v16

    sub-float/2addr v2, v3

    mul-float/2addr v2, v15

    add-float/2addr v2, v0

    iget-object v0, v6, Lher/mod/HerSceneFX$GarlandRenderer;->needlePaint:Landroid/graphics/Paint;

    mul-float v3, p10, p2

    invoke-static {v14, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, v6, Lher/mod/HerSceneFX$GarlandRenderer;->needlePaint:Landroid/graphics/Paint;

    const v3, 0x4adbe7ea    # 7205877.0f

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v6, Lher/mod/HerSceneFX$GarlandRenderer;->nX1:[F

    aget v3, v0, v16

    iget-object v0, v6, Lher/mod/HerSceneFX$GarlandRenderer;->nY1:[F

    aget v4, v0, v16

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->needlePaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_6

    :cond_9
    move-object/from16 v0, p1

    :goto_6
    add-int/lit8 v1, v16, 0x1

    move/from16 v15, p2

    move/from16 v2, p3

    goto/16 :goto_4

    :cond_a
    move/from16 p3, v2

    move/from16 p2, v15

    const v15, 0x3f3851ec    # 0.72f

    goto :goto_7

    :cond_b
    move/from16 p3, v2

    move/from16 p2, v15

    const v15, 0x3f3851ec    # 0.72f

    :goto_7
    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->shadowPaint:Landroid/graphics/Paint;

    const v2, 0x40333333    # 2.8f

    mul-float v2, v2, p10

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->shadowPaint:Landroid/graphics/Paint;

    const v2, 0x42040208

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    const v1, 0x3fb33333    # 1.4f

    mul-float v1, v1, p10

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->mainWire:Landroid/graphics/Path;

    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->wirePaint:Landroid/graphics/Paint;

    const v3, 0x3f666666    # 0.9f

    const v4, 0x3fa66666    # 1.3f

    if-ne v7, v13, :cond_c

    const v5, 0x3f866666    # 1.05f

    mul-float v5, v5, p10

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    goto :goto_8

    :cond_c
    mul-float v5, p10, p3

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    :goto_8
    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->wirePaint:Landroid/graphics/Paint;

    if-ne v7, v13, :cond_d

    const v5, -0x47cdcbc0

    goto :goto_9

    :cond_d
    const v5, -0xdeaeae4

    :goto_9
    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->mainWire:Landroid/graphics/Path;

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->wirePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->wirePaint:Landroid/graphics/Paint;

    const v5, 0x3f0ccccd    # 0.55f

    mul-float v5, v5, p10

    const v3, 0x3ee66666    # 0.45f

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->wirePaint:Landroid/graphics/Paint;

    if-ne v7, v13, :cond_e

    const v3, 0x55dcd8eb

    goto :goto_a

    :cond_e
    const v3, 0x389e98ac

    :goto_a
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    const v1, -0x414ccccd    # -0.35f

    mul-float v1, v1, p10

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->mainWire:Landroid/graphics/Path;

    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->wirePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->subWirePaint:Landroid/graphics/Paint;

    const v3, 0x3f1eb852    # 0.62f

    mul-float v5, p10, v3

    invoke-static {v9, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->subWirePaint:Landroid/graphics/Paint;

    if-ne v7, v13, :cond_f

    const v5, 0x608c94aa

    goto :goto_b

    :cond_f
    if-ne v7, v10, :cond_10

    const v5, 0x6684769e

    goto :goto_b

    :cond_10
    const v5, 0x7a8c6c4b

    :goto_b
    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->subWire:Landroid/graphics/Path;

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->subWirePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    move/from16 v1, v22

    :goto_c
    iget v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->microCount:I

    move/from16 v16, v9

    const/high16 v9, 0x3f800000    # 1.0f

    if-ge v1, v5, :cond_13

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->mFreq:[F

    aget v5, v5, v1

    mul-float v5, v5, p4

    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->mPhase:[F

    aget v2, v2, v1

    add-float/2addr v5, v2

    move/from16 p13, v3

    float-to-double v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const v3, 0x3ec28f5c    # 0.38f

    mul-float/2addr v2, v3

    const v3, 0x3f2147ae    # 0.63f

    mul-float v3, v3, p4

    iget-object v4, v6, Lher/mod/HerSceneFX$GarlandRenderer;->mPhase:[F

    aget v4, v4, v1

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    const v4, 0x3e8f5c29    # 0.28f

    mul-float/2addr v3, v4

    add-float/2addr v3, v15

    mul-float/2addr v2, v3

    add-float v23, v2, p13

    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->mSlot:[I

    aget v2, v2, v1

    if-ne v8, v11, :cond_12

    const v2, 0x3fb33333    # 1.4f

    mul-float v2, v2, p4

    int-to-float v3, v1

    const v4, 0x40066666    # 2.1f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    rem-int/lit8 v2, v2, 0x18

    if-gez v2, :cond_11

    add-int/lit8 v2, v2, 0x18

    :cond_11
    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    int-to-float v4, v2

    mul-float v4, v4, v20

    div-float v4, v4, v21

    aput v4, v3, v22

    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    aput p13, v3, v13

    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    aput v9, v3, v11

    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    invoke-static {v3}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v3

    iget-object v4, v6, Lher/mod/HerSceneFX$GarlandRenderer;->hueHalos:[Landroid/graphics/RadialGradient;

    aget-object v2, v4, v2

    move-object v5, v2

    move v9, v3

    goto :goto_d

    :cond_12
    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->palColors:[I

    aget v3, v3, v2

    iget-object v4, v6, Lher/mod/HerSceneFX$GarlandRenderer;->palHalos:[Landroid/graphics/RadialGradient;

    aget-object v2, v4, v2

    move-object v5, v2

    move v9, v3

    :goto_d
    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->mX:[F

    aget v2, v2, v1

    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->mY:[F

    aget v3, v3, v1

    iget-object v4, v6, Lher/mod/HerSceneFX$GarlandRenderer;->mR:[F

    aget v4, v4, v1

    const v24, 0x40a66666    # 5.2f

    mul-float v4, v4, v24

    mul-float v4, v4, v19

    const/high16 v24, 0x43020000    # 130.0f

    mul-float v24, v24, v23

    mul-float v24, v24, v19

    invoke-static/range {v24 .. v24}, Ljava/lang/Math;->round(F)I

    move-result v24

    move/from16 v10, p13

    move/from16 v25, v1

    const v26, 0x3f666666    # 0.9f

    move-object v1, v0

    move-object v0, v6

    move/from16 v6, v24

    const v24, 0x3fa66666    # 1.3f

    invoke-direct/range {v0 .. v6}, Lher/mod/HerSceneFX$GarlandRenderer;->drawHalo(Landroid/graphics/Canvas;FFFLandroid/graphics/RadialGradient;I)V

    move-object v6, v0

    move-object v0, v1

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x43570000    # 215.0f

    mul-float v2, v2, v23

    const/high16 v3, 0x42200000    # 40.0f

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v2, v2, 0x18

    invoke-static {v9, v12, v10}, Lher/mod/HerSceneFX;->-$$Nest$smmixRgb(IIF)I

    move-result v3

    and-int/2addr v3, v12

    or-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->mX:[F

    aget v1, v1, v25

    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->mY:[F

    aget v2, v2, v25

    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->mR:[F

    aget v3, v3, v25

    const v4, 0x3e6147ae    # 0.22f

    mul-float v23, v23, v4

    add-float v23, v23, p2

    mul-float v3, v3, v23

    iget-object v4, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v25, 0x1

    move v3, v10

    move/from16 v9, v16

    move/from16 v4, v24

    const/4 v2, 0x0

    const/4 v10, 0x3

    goto/16 :goto_c

    :cond_13
    move/from16 v24, v4

    const v26, 0x3f666666    # 0.9f

    if-ne v7, v13, :cond_1c

    move/from16 v1, v22

    :goto_e
    iget v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->dewCount:I

    if-ge v1, v2, :cond_1b

    if-eqz p11, :cond_14

    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->dFreq:[F

    aget v2, v2, v1

    mul-float v2, v2, p4

    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->dPhase:[F

    aget v3, v3, v1

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const v3, 0x4019999a    # 2.4f

    mul-float/2addr v2, v3

    mul-float v2, v2, p10

    goto :goto_f

    :cond_14
    const/4 v2, 0x0

    :goto_f
    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->dLen:[F

    aget v3, v3, v1

    mul-float v3, v3, p12

    mul-float v3, v3, v26

    add-float v23, v2, v3

    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->dAx:[F

    aget v2, v2, v1

    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->dAy:[F

    aget v3, v3, v1

    move v4, v1

    move v1, v2

    move v2, v3

    add-float v3, v1, v23

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->dLen:[F

    aget v5, v5, v4

    add-float/2addr v5, v2

    const p7, 0x3f4ccccd    # 0.8f

    iget-object v10, v6, Lher/mod/HerSceneFX$GarlandRenderer;->cordPaint:Landroid/graphics/Paint;

    const v25, 0x3f47ae14    # 0.78f

    move/from16 p8, v9

    mul-float v9, p10, v25

    invoke-static {v14, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    invoke-virtual {v10, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v9, v6, Lher/mod/HerSceneFX$GarlandRenderer;->cordPaint:Landroid/graphics/Paint;

    const v10, 0x5a9fa6ba

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setColor(I)V

    move v9, v4

    move v4, v5

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->cordPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v10, v3

    move/from16 v25, v4

    iget-object v0, v6, Lher/mod/HerSceneFX$GarlandRenderer;->dSlot:[I

    aget v27, v0, v9

    iget-object v0, v6, Lher/mod/HerSceneFX$GarlandRenderer;->dLen:[F

    aget v0, v0, v9

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float v3, v3, p10

    cmpl-float v0, v0, v3

    if-lez v0, :cond_17

    const v0, 0x3ef5c28f    # 0.48f

    mul-float v23, v23, v0

    add-float v0, v1, v23

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->dLen:[F

    aget v1, v1, v9

    const v3, 0x3ef5c28f    # 0.48f

    mul-float/2addr v1, v3

    add-float v3, v2, v1

    const v1, 0x3ff33333    # 1.9f

    mul-float v1, v1, p4

    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->dPhase:[F

    aget v2, v2, v9

    add-float/2addr v1, v2

    add-float v1, v1, v24

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float v1, v1, v18

    add-float v23, v1, v17

    if-ne v8, v11, :cond_16

    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float v1, v1, p4

    int-to-float v2, v9

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v2, v4

    add-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    rem-int/lit8 v1, v1, 0x18

    if-gez v1, :cond_15

    add-int/lit8 v1, v1, 0x18

    :cond_15
    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    int-to-float v4, v1

    mul-float v4, v4, v20

    div-float v4, v4, v21

    aput v4, v2, v22

    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    aput v17, v2, v13

    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    aput p8, v2, v11

    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    invoke-static {v2}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v2

    iget-object v4, v6, Lher/mod/HerSceneFX$GarlandRenderer;->hueHalos:[Landroid/graphics/RadialGradient;

    aget-object v1, v4, v1

    move-object v5, v1

    goto :goto_10

    :cond_16
    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->palColors:[I

    add-int/lit8 v2, v27, 0x2

    rem-int/lit8 v2, v2, 0x5

    aget v1, v1, v2

    iget-object v4, v6, Lher/mod/HerSceneFX$GarlandRenderer;->palHalos:[Landroid/graphics/RadialGradient;

    aget-object v2, v4, v2

    move-object v5, v2

    move v2, v1

    :goto_10
    const/high16 v1, 0x40b00000    # 5.5f

    mul-float v1, v1, p10

    mul-float v4, v1, v19

    const/high16 v1, 0x42fa0000    # 125.0f

    mul-float v1, v1, v23

    mul-float v1, v1, v19

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    move/from16 p13, v13

    move v13, v2

    move v2, v0

    move-object v0, v6

    move v6, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lher/mod/HerSceneFX$GarlandRenderer;->drawHalo(Landroid/graphics/Canvas;FFFLandroid/graphics/RadialGradient;I)V

    iget-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x43570000    # 215.0f

    mul-float v23, v23, v5

    const/high16 v5, 0x42200000    # 40.0f

    add-float v23, v23, v5

    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->round(F)I

    move-result v5

    shl-int/lit8 v5, v5, 0x18

    const v6, 0x3f266666    # 0.65f

    invoke-static {v13, v12, v6}, Lher/mod/HerSceneFX;->-$$Nest$smmixRgb(IIF)I

    move-result v6

    and-int/2addr v6, v12

    or-int/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v4, p10, v24

    iget-object v5, v0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_11

    :cond_17
    move-object/from16 v1, p1

    move-object v0, v6

    move/from16 p13, v13

    :goto_11
    const v2, 0x3faccccd    # 1.35f

    mul-float v2, v2, p4

    iget-object v3, v0, Lher/mod/HerSceneFX$GarlandRenderer;->dPhase:[F

    aget v3, v3, v9

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v3

    const v3, 0x3f266666    # 0.65f

    add-float v13, v2, v3

    if-ne v8, v11, :cond_19

    const v2, 0x3f99999a    # 1.2f

    mul-float v2, v2, p4

    int-to-float v3, v9

    const v4, 0x4019999a    # 2.4f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    rem-int/lit8 v2, v2, 0x18

    if-gez v2, :cond_18

    add-int/lit8 v2, v2, 0x18

    :cond_18
    iget-object v3, v0, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    int-to-float v4, v2

    mul-float v4, v4, v20

    div-float v4, v4, v21

    aput v4, v3, v22

    iget-object v3, v0, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    aput v14, v3, p13

    iget-object v3, v0, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    aput p8, v3, v11

    iget-object v3, v0, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    invoke-static {v3}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v3

    iget-object v4, v0, Lher/mod/HerSceneFX$GarlandRenderer;->hueHalos:[Landroid/graphics/RadialGradient;

    aget-object v2, v4, v2

    move-object v5, v2

    goto :goto_12

    :cond_19
    iget-object v2, v0, Lher/mod/HerSceneFX$GarlandRenderer;->palColors:[I

    aget v3, v2, v27

    iget-object v2, v0, Lher/mod/HerSceneFX$GarlandRenderer;->palHalos:[Landroid/graphics/RadialGradient;

    aget-object v2, v2, v27

    move-object v5, v2

    :goto_12
    const/high16 v2, 0x41580000    # 13.5f

    mul-float v2, v2, p10

    mul-float v4, v2, v19

    const/high16 v2, 0x43160000    # 150.0f

    mul-float/2addr v2, v13

    mul-float v2, v2, v19

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v6

    move v2, v10

    move v10, v3

    move/from16 v3, v25

    invoke-direct/range {v0 .. v6}, Lher/mod/HerSceneFX$GarlandRenderer;->drawHalo(Landroid/graphics/Canvas;FFFLandroid/graphics/RadialGradient;I)V

    const v0, 0x40a66666    # 5.2f

    mul-float v4, p10, v0

    const/high16 v0, 0x43520000    # 210.0f

    mul-float/2addr v0, v13

    mul-float v0, v0, v19

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lher/mod/HerSceneFX$GarlandRenderer;->drawHalo(Landroid/graphics/Canvas;FFFLandroid/graphics/RadialGradient;I)V

    move-object v6, v0

    move/from16 v23, v2

    iget-object v0, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x435c0000    # 220.0f

    mul-float/2addr v1, v13

    const/high16 v2, 0x420c0000    # 35.0f

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x18

    invoke-static {v10, v12, v15}, Lher/mod/HerSceneFX;->-$$Nest$smmixRgb(IIF)I

    move-result v2

    and-int/2addr v2, v12

    or-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x3fd9999a    # 1.7f

    mul-float v0, v0, p10

    sub-float v1, v23, v0

    const v2, 0x40133333    # 2.3f

    mul-float v2, v2, p10

    sub-float v2, v25, v2

    add-float v3, v23, v0

    const/high16 v0, 0x40200000    # 2.5f

    mul-float v0, v0, p10

    add-float v4, v25, v0

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3f5c28f6    # 0.86f

    cmpl-float v0, v13, v0

    if-lez v0, :cond_1a

    const v0, 0x3f5c28f6    # 0.86f

    sub-float/2addr v13, v0

    const v0, 0x3e0f5c29    # 0.14f

    div-float/2addr v13, v0

    const v0, 0x40266666    # 2.6f

    mul-float/2addr v0, v13

    const v1, 0x4059999a    # 3.4f

    add-float/2addr v0, v1

    mul-float v10, v0, p10

    iget-object v0, v6, Lher/mod/HerSceneFX$GarlandRenderer;->glintPaint:Landroid/graphics/Paint;

    mul-float v1, p10, p7

    invoke-static {v14, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, v6, Lher/mod/HerSceneFX$GarlandRenderer;->glintPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x43250000    # 165.0f

    mul-float/2addr v13, v1

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v1, v12

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v1, v23, v10

    add-float v3, v23, v10

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->glintPaint:Landroid/graphics/Paint;

    move/from16 v4, v25

    move-object/from16 v0, p1

    move/from16 v2, v25

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v3, v2

    sub-float v2, v3, v10

    add-float v4, v3, v10

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->glintPaint:Landroid/graphics/Paint;

    move/from16 v3, v23

    move/from16 v1, v23

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_13

    :cond_1a
    move-object/from16 v0, p1

    :goto_13
    add-int/lit8 v1, v9, 0x1

    move/from16 v9, p8

    move/from16 v13, p13

    goto/16 :goto_e

    :cond_1b
    move/from16 p8, v9

    move/from16 p13, v13

    const p7, 0x3f4ccccd    # 0.8f

    goto :goto_14

    :cond_1c
    move/from16 p8, v9

    move/from16 p13, v13

    const p7, 0x3f4ccccd    # 0.8f

    :goto_14
    move/from16 v9, v22

    :goto_15
    iget v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    if-ge v9, v1, :cond_28

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bAngle:[F

    if-eqz v1, :cond_1d

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bAngle:[F

    array-length v1, v1

    if-ge v9, v1, :cond_1d

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bAngle:[F

    aget v2, v1, v9

    goto :goto_16

    :cond_1d
    const/4 v2, 0x0

    :goto_16
    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    if-eqz v1, :cond_1e

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    array-length v1, v1

    if-ge v9, v1, :cond_1e

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    aget v1, v1, v9

    move v10, v1

    goto :goto_17

    :cond_1e
    const/4 v10, 0x0

    :goto_17
    if-eqz p11, :cond_1f

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bFreq:[F

    aget v1, v1, v9

    mul-float v1, v1, p4

    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bPhase:[F

    aget v3, v3, v9

    add-float/2addr v1, v3

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v1, v3

    const v3, 0x3d449ba6    # 0.048f

    mul-float/2addr v1, v3

    goto :goto_18

    :cond_1f
    const/4 v1, 0x0

    :goto_18
    add-float v1, v1, p12

    add-float/2addr v1, v2

    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bTilt:[F

    aget v2, v2, v9

    add-float/2addr v2, v1

    const v1, 0x42652ee1

    mul-float/2addr v2, v1

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bScale:[F

    aget v13, v1, v9

    iget-object v1, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bDrop:[F

    aget v4, v1, v9

    const v1, 0x41433333    # 12.2f

    mul-float v1, v1, p10

    mul-float v14, v1, v13

    const v1, 0x40933333    # 4.6f

    mul-float v1, v1, p10

    mul-float/2addr v1, v13

    const/high16 v3, 0x40800000    # 4.0f

    mul-float v3, v3, p10

    mul-float v17, v3, v13

    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bSlot:[I

    aget v3, v3, v9

    if-ne v8, v11, :cond_21

    const v3, 0x3f8ccccd    # 1.1f

    mul-float v3, v3, p4

    int-to-float v5, v9

    const/high16 v23, 0x40600000    # 3.5f

    mul-float v5, v5, v23

    add-float/2addr v3, v5

    move/from16 v23, v11

    move/from16 v25, v12

    float-to-double v11, v3

    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    double-to-int v3, v11

    rem-int/lit8 v3, v3, 0x18

    if-gez v3, :cond_20

    add-int/lit8 v3, v3, 0x18

    :cond_20
    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    int-to-float v11, v3

    mul-float v11, v11, v20

    div-float v11, v11, v21

    aput v11, v5, v22

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    const v11, 0x3f2e147b    # 0.68f

    aput v11, v5, p13

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    aput p8, v5, v23

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->hsv:[F

    invoke-static {v5}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v5

    iget-object v11, v6, Lher/mod/HerSceneFX$GarlandRenderer;->hueHalos:[Landroid/graphics/RadialGradient;

    aget-object v3, v11, v3

    move-object v11, v3

    move v12, v5

    goto :goto_19

    :cond_21
    move/from16 v23, v11

    move/from16 v25, v12

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->palColors:[I

    aget v5, v5, v3

    iget-object v11, v6, Lher/mod/HerSceneFX$GarlandRenderer;->palHalos:[Landroid/graphics/RadialGradient;

    aget-object v3, v11, v3

    move-object v11, v3

    move v12, v5

    :goto_19
    if-nez v8, :cond_22

    const v5, 0x3f70a3d7    # 0.94f

    move/from16 v28, v4

    const v27, 0x3e75c28f    # 0.24f

    goto :goto_1a

    :cond_22
    mul-float v5, p4, p3

    const v27, 0x3e75c28f    # 0.24f

    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bPhase:[F

    aget v3, v3, v9

    add-float/2addr v5, v3

    move/from16 v28, v4

    float-to-double v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float v3, v3, v27

    const v4, 0x3f428f5c    # 0.76f

    add-float v5, v3, v4

    :goto_1a
    move/from16 v3, p13

    if-ne v8, v3, :cond_23

    const/high16 v4, 0x3fa00000    # 1.25f

    mul-float v4, v4, p4

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bPhase:[F

    aget v5, v5, v9

    mul-float v5, v5, p7

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v4, v5

    add-float v5, v4, p7

    :cond_23
    const v4, 0x3f266666    # 0.65f

    mul-float v29, v10, v4

    add-float v5, v5, v29

    move/from16 v4, p3

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v30

    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bAx:[F

    aget v5, v5, v9

    iget-object v3, v6, Lher/mod/HerSceneFX$GarlandRenderer;->bAy:[F

    aget v3, v3, v9

    invoke-virtual {v0, v5, v3}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v0, v2}, Landroid/graphics/Canvas;->rotate(F)V

    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->cordPaint:Landroid/graphics/Paint;

    if-eqz p14, :cond_24

    const v3, 0x3f733333    # 0.95f

    goto :goto_1b

    :cond_24
    move/from16 v3, v24

    :goto_1b
    mul-float v3, v3, p10

    move/from16 v5, p2

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v6, Lher/mod/HerSceneFX$GarlandRenderer;->cordPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x43580000    # 216.0f

    mul-float v3, v3, p15

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    shl-int/lit8 v3, v3, 0x18

    const v31, 0x20222a

    or-int v3, v3, v31

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v3, 0x0

    move v2, v5

    iget-object v5, v6, Lher/mod/HerSceneFX$GarlandRenderer;->cordPaint:Landroid/graphics/Paint;

    move/from16 v31, v1

    const/4 v1, 0x0

    move/from16 v32, v2

    const/4 v2, 0x0

    move/from16 p3, v15

    move/from16 v8, v27

    move/from16 v15, v31

    move/from16 v27, v4

    move/from16 v4, v28

    const/16 v28, 0x1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move/from16 v31, v4

    add-float v33, v31, v17

    const v0, 0x3f0f5c29    # 0.56f

    mul-float/2addr v0, v14

    add-float v3, v33, v0

    add-float v29, v29, p8

    const/high16 v0, 0x41a80000    # 21.0f

    mul-float v0, v0, p10

    mul-float/2addr v0, v13

    mul-float v0, v0, v19

    mul-float v4, v0, v29

    const/high16 v0, 0x42900000    # 72.0f

    mul-float v0, v0, v30

    mul-float v0, v0, v19

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    move-object v1, v6

    move v6, v0

    move-object v0, v1

    move-object/from16 v1, p1

    move-object v5, v11

    invoke-direct/range {v0 .. v6}, Lher/mod/HerSceneFX$GarlandRenderer;->drawHalo(Landroid/graphics/Canvas;FFFLandroid/graphics/RadialGradient;I)V

    const/high16 v0, 0x41280000    # 10.5f

    mul-float v0, v0, p10

    mul-float/2addr v0, v13

    mul-float v0, v0, v19

    mul-float v4, v0, v29

    const/high16 v0, 0x43280000    # 168.0f

    mul-float v0, v0, v30

    mul-float v0, v0, v19

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v6

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lher/mod/HerSceneFX$GarlandRenderer;->drawHalo(Landroid/graphics/Canvas;FFFLandroid/graphics/RadialGradient;I)V

    move-object v11, v0

    const/4 v0, 0x3

    if-ne v7, v0, :cond_25

    const v1, -0xd4d8c8

    goto :goto_1c

    :cond_25
    const v1, -0xd3d9dd

    :goto_1c
    move v13, v1

    if-ne v7, v0, :cond_26

    const v0, -0x667f8d63

    goto :goto_1d

    :cond_26
    const v0, -0x557593b0

    :goto_1d
    iget-object v1, v11, Lher/mod/HerSceneFX$GarlandRenderer;->capPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float v29, p15, v2

    invoke-static/range {v29 .. v29}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v2, v2, 0x18

    const v3, 0x17161c

    or-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    neg-float v1, v15

    mul-float v3, v1, v8

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float v2, v2, p10

    sub-float v2, v31, v2

    move v4, v1

    move v1, v3

    mul-float v3, v15, v8

    mul-float v5, p10, v26

    add-float v5, v31, v5

    move v6, v4

    move v4, v5

    mul-float v5, p10, p7

    iget-object v7, v11, Lher/mod/HerSceneFX$GarlandRenderer;->capPaint:Landroid/graphics/Paint;

    move/from16 v34, v6

    move v6, v5

    move/from16 v8, p9

    move/from16 v35, v34

    move/from16 v34, v9

    move v9, v0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    iget-object v0, v11, Lher/mod/HerSceneFX$GarlandRenderer;->capPaint:Landroid/graphics/Paint;

    invoke-static/range {v29 .. v29}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x18

    and-int v2, v13, v25

    or-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v1, v35, v16

    const v0, 0x3e4ccccd    # 0.2f

    mul-float v0, v0, p10

    add-float v2, v31, v0

    mul-float v3, v15, v16

    move v0, v5

    mul-float v5, p10, p8

    iget-object v7, v11, Lher/mod/HerSceneFX$GarlandRenderer;->capPaint:Landroid/graphics/Paint;

    move v6, v5

    move v13, v0

    move/from16 v4, v33

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    move v6, v4

    iget-object v0, v11, Lher/mod/HerSceneFX$GarlandRenderer;->capRimPaint:Landroid/graphics/Paint;

    const v1, 0x3f333333    # 0.7f

    invoke-static {v1, v13}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, v11, Lher/mod/HerSceneFX$GarlandRenderer;->capRimPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x3ee147ae    # 0.44f

    mul-float v1, v35, v0

    mul-float v0, v17, v18

    add-float v2, v31, v0

    const v0, 0x3ee147ae    # 0.44f

    mul-float v3, v15, v0

    iget-object v5, v11, Lher/mod/HerSceneFX$GarlandRenderer;->capRimPaint:Landroid/graphics/Paint;

    move v4, v2

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3eeb851f    # 0.46f

    mul-float v1, v35, v0

    const v0, 0x3f51eb85    # 0.82f

    mul-float v17, v17, v0

    add-float v2, v31, v17

    const v0, 0x3eeb851f    # 0.46f

    mul-float v3, v15, v0

    iget-object v5, v11, Lher/mod/HerSceneFX$GarlandRenderer;->capRimPaint:Landroid/graphics/Paint;

    move v4, v2

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I

    mul-float v1, p10, v16

    sub-float v1, v6, v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v0, v14, v14}, Landroid/graphics/Canvas;->scale(FF)V

    const/high16 v1, 0x42680000    # 58.0f

    mul-float v1, v1, v30

    const/high16 v3, 0x43390000    # 185.0f

    add-float/2addr v1, v3

    const v3, 0x3e19999a    # 0.15f

    add-float v3, v19, v3

    move/from16 v4, p8

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v1, v3

    mul-float v1, v1, p15

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v3, 0xff

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v3, 0x3

    if-ne v8, v3, :cond_27

    const v5, 0x3e6147ae    # 0.22f

    goto :goto_1e

    :cond_27
    const v5, 0x3ea3d70a    # 0.32f

    :goto_1e
    const v6, 0x3f051eb8    # 0.52f

    mul-float/2addr v10, v6

    add-float/2addr v5, v10

    const v6, 0x3f6147ae    # 0.88f

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const v6, 0xfffdf5

    invoke-static {v12, v6, v5}, Lher/mod/HerSceneFX;->-$$Nest$smmixRgb(IIF)I

    move-result v5

    iget-object v6, v11, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPaint:Landroid/graphics/Paint;

    shl-int/lit8 v7, v1, 0x18

    and-int v5, v5, v25

    or-int/2addr v5, v7

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, v11, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPath:Landroid/graphics/Path;

    iget-object v6, v11, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v5, v6}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v5, v11, Lher/mod/HerSceneFX$GarlandRenderer;->glassRimPaint:Landroid/graphics/Paint;

    const v6, 0x3d3851ec    # 0.045f

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v5, v11, Lher/mod/HerSceneFX$GarlandRenderer;->glassRimPaint:Landroid/graphics/Paint;

    int-to-float v1, v1

    mul-float v1, v1, p3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x18

    const v6, 0x3f933333    # 1.15f

    const v7, 0x3f6147ae    # 0.88f

    invoke-static {v12, v6, v7}, Lher/mod/HerSceneFX;->-$$Nest$smadjustTone(IFF)I

    move-result v6

    and-int v6, v6, v25

    or-int/2addr v1, v6

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v11, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPath:Landroid/graphics/Path;

    iget-object v5, v11, Lher/mod/HerSceneFX$GarlandRenderer;->glassRimPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v1, v11, Lher/mod/HerSceneFX$GarlandRenderer;->filamentPaint:Landroid/graphics/Paint;

    const v5, 0x3d6147ae    # 0.055f

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v11, Lher/mod/HerSceneFX$GarlandRenderer;->filamentPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x43660000    # 230.0f

    mul-float v30, v30, v5

    invoke-static/range {v30 .. v30}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/16 v6, 0xff

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    shl-int/lit8 v5, v5, 0x18

    const v6, 0xfffff4

    const v7, 0x3f5c28f6    # 0.86f

    invoke-static {v12, v6, v7}, Lher/mod/HerSceneFX;->-$$Nest$smmixRgb(IIF)I

    move-result v6

    and-int v6, v6, v25

    or-int/2addr v5, v6

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v11, Lher/mod/HerSceneFX$GarlandRenderer;->filamentPath:Landroid/graphics/Path;

    iget-object v5, v11, Lher/mod/HerSceneFX$GarlandRenderer;->filamentPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v1, v11, Lher/mod/HerSceneFX$GarlandRenderer;->glintPaint:Landroid/graphics/Paint;

    const v5, 0x3d6147ae    # 0.055f

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v11, Lher/mod/HerSceneFX$GarlandRenderer;->glintPaint:Landroid/graphics/Paint;

    const v5, -0x3d000001    # -127.99999f

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v11, Lher/mod/HerSceneFX$GarlandRenderer;->glintPath:Landroid/graphics/Path;

    iget-object v5, v11, Lher/mod/HerSceneFX$GarlandRenderer;->glintPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v1, v11, Lher/mod/HerSceneFX$GarlandRenderer;->glintPaint:Landroid/graphics/Paint;

    const v5, 0x3d3851ec    # 0.045f

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v11, Lher/mod/HerSceneFX$GarlandRenderer;->glintPaint:Landroid/graphics/Paint;

    const v5, 0x52ffffff

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3f3d70a4    # 0.74f

    iget-object v5, v11, Lher/mod/HerSceneFX$GarlandRenderer;->glintPaint:Landroid/graphics/Paint;

    const v6, 0x3e75c28f    # 0.24f

    invoke-virtual {v0, v6, v1, v5}, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V

    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V

    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 v9, v34, 0x1

    move/from16 v15, p3

    move/from16 p8, v4

    move v7, v8

    move-object v6, v11

    move/from16 v11, v23

    move/from16 v12, v25

    move/from16 p3, v27

    move/from16 p13, v28

    move/from16 p2, v32

    move/from16 v8, p6

    goto/16 :goto_15

    :cond_28
    move-object v11, v6

    move/from16 v25, v12

    const/4 v2, 0x0

    move/from16 v1, v22

    :goto_1f
    const/16 v3, 0x30

    if-ge v1, v3, :cond_2a

    iget-object v3, v11, Lher/mod/HerSceneFX$GarlandRenderer;->spLife:[F

    aget v3, v3, v1

    cmpg-float v3, v3, v2

    if-gtz v3, :cond_29

    goto :goto_20

    :cond_29
    iget-object v3, v11, Lher/mod/HerSceneFX$GarlandRenderer;->spLife:[F

    aget v3, v3, v1

    iget-object v4, v11, Lher/mod/HerSceneFX$GarlandRenderer;->spMaxLife:[F

    aget v4, v4, v1

    const v5, 0x3c23d70a    # 0.01f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    div-float/2addr v3, v4

    const/high16 v4, 0x436b0000    # 235.0f

    mul-float/2addr v4, v3

    mul-float v4, v4, p15

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget-object v5, v11, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPaint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v5, v11, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPaint:Landroid/graphics/Paint;

    shl-int/lit8 v4, v4, 0x18

    iget-object v6, v11, Lher/mod/HerSceneFX$GarlandRenderer;->spColor:[I

    aget v6, v6, v1

    and-int v6, v6, v25

    or-int/2addr v4, v6

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v11, Lher/mod/HerSceneFX$GarlandRenderer;->spX:[F

    aget v4, v4, v1

    iget-object v5, v11, Lher/mod/HerSceneFX$GarlandRenderer;->spY:[F

    aget v5, v5, v1

    const/high16 v6, 0x3fc00000    # 1.5f

    mul-float/2addr v3, v6

    add-float v3, v3, v24

    mul-float v3, v3, p10

    iget-object v6, v11, Lher/mod/HerSceneFX$GarlandRenderer;->bulbPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4, v5, v3, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_2a
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method hasActiveFx()Z
    .locals 6

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bAngle:[F

    if-eqz v0, :cond_2

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    if-eqz v0, :cond_2

    move v0, v1

    :goto_0
    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    array-length v3, v3

    if-ge v0, v3, :cond_2

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    aget v3, v3, v0

    const v4, 0x3c23d70a    # 0.01f

    cmpl-float v3, v3, v4

    if-gtz v3, :cond_1

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bAngle:[F

    aget v3, v3, v0

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v5, 0x3ba3d70a    # 0.005f

    cmpl-float v3, v3, v5

    if-gtz v3, :cond_1

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    aget v3, v3, v0

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v3, v4

    if-lez v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v2

    :cond_2
    move v0, v1

    :goto_2
    const/16 v3, 0x30

    if-ge v0, v3, :cond_4

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spLife:[F

    aget v3, v3, v0

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_3

    return v2

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    return v1
.end method

.method hitBulb(FFF)I
    .locals 6

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bAx:[F

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    iget v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    if-gtz v0, :cond_0

    goto :goto_1

    :cond_0
    const/high16 v0, 0x41880000    # 17.0f

    mul-float/2addr v0, p3

    mul-float/2addr v0, v0

    nop

    nop

    const/4 v2, 0x0

    :goto_0
    iget v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    if-ge v2, v3, :cond_2

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bScale:[F

    aget v3, v3, v2

    iget-object v4, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bAy:[F

    aget v4, v4, v2

    iget-object v5, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bDrop:[F

    aget v5, v5, v2

    add-float/2addr v4, v5

    const/high16 v5, 0x41280000    # 10.5f

    mul-float/2addr v5, p3

    mul-float/2addr v5, v3

    add-float/2addr v4, v5

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bAx:[F

    aget v3, v3, v2

    sub-float v3, p1, v3

    sub-float v4, p2, v4

    mul-float/2addr v3, v3

    mul-float/2addr v4, v4

    add-float/2addr v3, v4

    cmpg-float v4, v3, v0

    if-gtz v4, :cond_1

    nop

    move v1, v2

    move v0, v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1

    :cond_3
    :goto_1
    return v1
.end method

.method stepPhysics(F)V
    .locals 6

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bAngle:[F

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    if-eqz v0, :cond_3

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    if-eqz v0, :cond_3

    move v0, v1

    :goto_0
    iget v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    if-ge v0, v3, :cond_3

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bAngle:[F

    aget v3, v3, v0

    neg-float v3, v3

    const/high16 v4, 0x41d00000    # 26.0f

    mul-float/2addr v3, v4

    iget-object v4, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    aget v4, v4, v0

    const v5, 0x40466666    # 3.1f

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    iget-object v4, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    aget v5, v4, v0

    mul-float/2addr v3, p1

    add-float/2addr v5, v3

    aput v5, v4, v0

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bAngle:[F

    aget v4, v3, v0

    iget-object v5, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    aget v5, v5, v0

    mul-float/2addr v5, p1

    add-float/2addr v4, v5

    aput v4, v3, v0

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bAngle:[F

    aget v3, v3, v0

    const v4, 0x3f59999a    # 0.85f

    cmpl-float v3, v3, v4

    const v5, -0x414ccccd    # -0.35f

    if-lez v3, :cond_0

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bAngle:[F

    aput v4, v3, v0

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    aget v4, v3, v0

    mul-float/2addr v4, v5

    aput v4, v3, v0

    goto :goto_1

    :cond_0
    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bAngle:[F

    aget v3, v3, v0

    const v4, -0x40a66666    # -0.85f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bAngle:[F

    aput v4, v3, v0

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    aget v4, v3, v0

    mul-float/2addr v4, v5

    aput v4, v3, v0

    :cond_1
    :goto_1
    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    aget v3, v3, v0

    cmpl-float v3, v3, v2

    if-lez v3, :cond_2

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    iget-object v4, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    aget v4, v4, v0

    const v5, 0x40066666    # 2.1f

    mul-float/2addr v5, p1

    sub-float/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    aput v4, v3, v0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    nop

    :goto_2
    const/16 v0, 0x30

    if-ge v1, v0, :cond_5

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spLife:[F

    aget v0, v0, v1

    cmpl-float v0, v0, v2

    if-lez v0, :cond_4

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spLife:[F

    aget v3, v0, v1

    sub-float/2addr v3, p1

    aput v3, v0, v1

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spX:[F

    aget v3, v0, v1

    iget-object v4, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spVx:[F

    aget v4, v4, v1

    mul-float/2addr v4, p1

    add-float/2addr v3, v4

    aput v3, v0, v1

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spY:[F

    aget v3, v0, v1

    iget-object v4, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spVy:[F

    aget v4, v4, v1

    mul-float/2addr v4, p1

    add-float/2addr v3, v4

    aput v3, v0, v1

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spVy:[F

    aget v3, v0, v1

    const/high16 v4, 0x42dc0000    # 110.0f

    mul-float/2addr v4, p1

    add-float/2addr v3, v4

    aput v3, v0, v1

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_5
    return-void
.end method

.method triggerBulb(IFF)V
    .locals 11

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    if-eqz v0, :cond_7

    if-ltz p1, :cond_7

    iget v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    if-lt p1, v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    const/high16 v1, 0x3f800000    # 1.0f

    aput v1, v0, p1

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    aget v1, v0, p1

    const v2, 0x40f9999a    # 7.8f

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    aput v1, v0, p1

    const v0, 0x3ee66666    # 0.45f

    const v1, 0x40733333    # 3.8f

    if-lez p1, :cond_1

    iget-object v2, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    add-int/lit8 v3, p1, -0x1

    aget v4, v2, v3

    mul-float v5, p2, v1

    add-float/2addr v4, v5

    aput v4, v2, v3

    iget-object v2, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    iget-object v4, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    aget v4, v4, v3

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v4

    aput v4, v2, v3

    :cond_1
    add-int/lit8 v2, p1, 0x1

    iget v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    if-ge v2, v3, :cond_2

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    aget v4, v3, v2

    mul-float/2addr v1, p2

    add-float/2addr v4, v1

    aput v4, v3, v2

    iget-object v1, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    aget v3, v3, v2

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    aput v0, v1, v2

    :cond_2
    const v0, 0x3fcccccd    # 1.6f

    const/4 v1, 0x1

    if-le p1, v1, :cond_3

    iget-object v2, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    add-int/lit8 v3, p1, -0x2

    aget v4, v2, v3

    mul-float v5, p2, v0

    add-float/2addr v4, v5

    aput v4, v2, v3

    :cond_3
    add-int/lit8 v2, p1, 0x2

    iget v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    if-ge v2, v3, :cond_4

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    aget v4, v3, v2

    mul-float/2addr p2, v0

    add-float/2addr v4, p2

    aput v4, v3, v2

    :cond_4
    iget-object p2, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bAx:[F

    aget p2, p2, p1

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bAy:[F

    aget v0, v0, p1

    iget-object v2, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bDrop:[F

    aget v2, v2, p1

    add-float/2addr v0, v2

    const/high16 v2, 0x41280000    # 10.5f

    mul-float/2addr v2, p3

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bScale:[F

    aget v3, v3, p1

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    iget-object v2, p0, Lher/mod/HerSceneFX$GarlandRenderer;->palColors:[I

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bSlot:[I

    aget p1, v3, p1

    aget p1, v2, p1

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x7

    if-ge v2, v3, :cond_6

    iget v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spCursor:I

    iget v4, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spCursor:I

    add-int/2addr v4, v1

    rem-int/lit8 v4, v4, 0x30

    iput v4, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spCursor:I

    int-to-double v4, v2

    const-wide v6, 0x3fecb91f3bbba140L    # 0.8975979010256552

    mul-double/2addr v4, v6

    iget-object v6, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spRng:Ljava/util/Random;

    invoke-virtual {v6}, Ljava/util/Random;->nextFloat()F

    move-result v6

    const/high16 v7, 0x3f000000    # 0.5f

    sub-float/2addr v6, v7

    const v7, 0x3ecccccd    # 0.4f

    mul-float/2addr v6, v7

    float-to-double v6, v6

    add-double/2addr v4, v6

    double-to-float v4, v4

    iget-object v5, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spRng:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    const/high16 v6, 0x42300000    # 44.0f

    mul-float/2addr v5, v6

    const/high16 v6, 0x42000000    # 32.0f

    add-float/2addr v5, v6

    mul-float/2addr v5, p3

    iget-object v6, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spX:[F

    aput p2, v6, v3

    iget-object v6, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spY:[F

    aput v0, v6, v3

    iget-object v6, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spVx:[F

    float-to-double v7, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    double-to-float v4, v9

    mul-float/2addr v4, v5

    aput v4, v6, v3

    iget-object v4, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spVy:[F

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, v5

    const/high16 v5, 0x41800000    # 16.0f

    mul-float/2addr v5, p3

    sub-float/2addr v6, v5

    aput v6, v4, v3

    iget-object v4, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spMaxLife:[F

    iget-object v5, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spRng:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    const v6, 0x3e75c28f    # 0.24f

    mul-float/2addr v5, v6

    const v6, 0x3ed70a3d    # 0.42f

    add-float/2addr v5, v6

    aput v5, v4, v3

    iget-object v4, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spLife:[F

    iget-object v5, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spMaxLife:[F

    aget v5, v5, v3

    aput v5, v4, v3

    iget-object v4, p0, Lher/mod/HerSceneFX$GarlandRenderer;->spColor:[I

    rem-int/lit8 v5, v2, 0x2

    const v6, 0xffffff

    if-nez v5, :cond_5

    const v5, 0x3f0ccccd    # 0.55f

    invoke-static {p1, v6, v5}, Lher/mod/HerSceneFX;->-$$Nest$smmixRgb(IIF)I

    move-result v5

    goto :goto_1

    :cond_5
    and-int v5, p1, v6

    :goto_1
    aput v5, v4, v3

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_6
    return-void

    :cond_7
    :goto_2
    return-void
.end method

.method triggerWave(FF)V
    .locals 5

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    if-eqz v0, :cond_3

    iget v0, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    if-gtz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    if-ge v0, v1, :cond_2

    int-to-float v1, v0

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    iget v2, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bulbCount:I

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v1, v2

    sub-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3fd9999a    # 1.7f

    mul-float/2addr v1, v2

    sub-float/2addr v3, v1

    const/4 v1, 0x0

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    cmpl-float v1, v2, v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bVel:[F

    aget v3, v1, v0

    const v4, 0x40c66666    # 6.2f

    mul-float/2addr v4, p2

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    aput v3, v1, v0

    iget-object v1, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    iget-object v3, p0, Lher/mod/HerSceneFX$GarlandRenderer;->bFlash:[F

    aget v3, v3, v0

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v4

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    aput v2, v1, v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void

    :cond_3
    :goto_1
    return-void
.end method
