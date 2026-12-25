.class public final Lher/mod/HerAvatarShape;
.super Ljava/lang/Object;
.source "HerAvatarShape.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerAvatarShape$ShapePreviewView;
    }
.end annotation


# static fields
.field private static final CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Path;",
            ">;"
        }
    .end annotation
.end field

.field public static final LABELS:[Ljava/lang/String;

.field public static final PREF_AVATAR_SHAPE:Ljava/lang/String; = "her_avatar_shape"

.field public static final SHAPE_CIRCLE:I = 0x0

.field public static final SHAPE_CLOVER:I = 0x4

.field public static final SHAPE_COOKIE:I = 0x6

.field public static final SHAPE_DIAMOND:I = 0x5

.field public static final SHAPE_HEX:I = 0x3

.field public static final SHAPE_SCALLOP:I = 0x2

.field public static final SHAPE_SQUIRCLE:I = 0x1


# direct methods
.method static bridge synthetic -$$Nest$smstyleCell(Landroid/widget/LinearLayout;Lher/mod/HerTheme;IFZ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lher/mod/HerAvatarShape;->styleCell(Landroid/widget/LinearLayout;Lher/mod/HerTheme;IFZ)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 7

    const-string v5, "\u0420\u043e\u043c\u0431"

    const-string v6, "\u041f\u0435\u0447\u0435\u043d\u044c\u043a\u0430"

    const-string v0, "\u041a\u0440\u0443\u0433"

    const-string v1, "\u0421\u043a\u0432\u0438\u0440\u043a\u043b"

    const-string v2, "\u0412\u043e\u043b\u043d\u044b"

    const-string v3, "\u0421\u043e\u0442\u044b"

    const-string v4, "\u041a\u043b\u0435\u0432\u0435\u0440"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lher/mod/HerAvatarShape;->LABELS:[Ljava/lang/String;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/HerAvatarShape;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildPolarWave(Landroid/graphics/Path;FIFFI)V
    .locals 7

    const/4 v0, 0x0

    :goto_0
    if-gt v0, p5, :cond_1

    const-wide v1, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v3, v0

    mul-double/2addr v3, v1

    int-to-double v1, p5

    div-double/2addr v3, v1

    const-wide v1, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double/2addr v3, v1

    int-to-double v1, p2

    mul-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, p3

    add-float/2addr v1, p4

    mul-float/2addr v1, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v2, v5

    mul-float/2addr v2, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v1, v3

    if-nez v0, :cond_0

    invoke-virtual {p0, v2, v1}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    :cond_0
    invoke-virtual {p0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    return-void
.end method

.method private static buildRoundedPolygon(Landroid/graphics/Path;FIFD)V
    .locals 14

    move/from16 v0, p2

    const-wide v1, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v3, v0

    div-double/2addr v1, v3

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    add-int/lit8 v4, v3, -0x1

    int-to-double v4, v4

    mul-double/2addr v4, v1

    add-double v4, p4, v4

    int-to-double v6, v3

    mul-double/2addr v6, v1

    add-double v6, p4, v6

    add-int/lit8 v8, v3, 0x1

    int-to-double v9, v8

    mul-double/2addr v9, v1

    add-double v9, p4, v9

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    double-to-float v11, v11

    mul-float/2addr v11, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, p1

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    double-to-float v5, v12

    mul-float/2addr v5, p1

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, p1

    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    double-to-float v7, v12

    mul-float/2addr v7, p1

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v9, v9

    mul-float/2addr v9, p1

    sub-float/2addr v11, v5

    mul-float v11, v11, p3

    add-float/2addr v11, v5

    sub-float/2addr v4, v6

    mul-float v4, v4, p3

    add-float/2addr v4, v6

    sub-float/2addr v7, v5

    mul-float v7, v7, p3

    add-float/2addr v7, v5

    sub-float/2addr v9, v6

    mul-float v9, v9, p3

    add-float/2addr v9, v6

    if-nez v3, :cond_0

    invoke-virtual {p0, v11, v4}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    :cond_0
    invoke-virtual {p0, v11, v4}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_1
    invoke-virtual {p0, v5, v6, v7, v9}, Landroid/graphics/Path;->quadTo(FFFF)V

    move v3, v8

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    return-void
.end method

.method private static getCachedUnitPath(IF)Landroid/graphics/Path;
    .locals 9

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x4

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lher/mod/HerAvatarShape;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Path;

    if-eqz v2, :cond_0

    return-object v2

    :cond_0
    sget-object v2, Lher/mod/HerAvatarShape;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v2

    const/16 v3, 0xa0

    if-le v2, v3, :cond_1

    sget-object v2, Lher/mod/HerAvatarShape;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    :cond_1
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    const/4 v2, 0x1

    if-ne p0, v2, :cond_2

    new-instance p0, Landroid/graphics/RectF;

    neg-float v1, p1

    invoke-direct {p0, v1, v1, p1, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v1, 0x3f0f5c29    # 0.56f

    mul-float/2addr p1, v1

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v3, p0, p1, p1, v1}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    goto :goto_0

    :cond_2
    const/4 v2, 0x2

    if-ne p0, v2, :cond_3

    const v7, 0x3f6ccccd    # 0.925f

    const/16 v8, 0x60

    const/16 v5, 0xa

    const v6, 0x3d99999a    # 0.075f

    move v4, p1

    invoke-static/range {v3 .. v8}, Lher/mod/HerAvatarShape;->buildPolarWave(Landroid/graphics/Path;FIFFI)V

    goto :goto_0

    :cond_3
    move v4, p1

    const/4 p1, 0x3

    if-ne p0, p1, :cond_4

    const v6, 0x3e6147ae    # 0.22f

    const-wide v7, -0x4006de04abbbd2e8L    # -1.5707963267948966

    const/4 v5, 0x6

    invoke-static/range {v3 .. v8}, Lher/mod/HerAvatarShape;->buildRoundedPolygon(Landroid/graphics/Path;FIFD)V

    goto :goto_0

    :cond_4
    if-ne p0, v1, :cond_5

    const v7, 0x3f5ae148    # 0.855f

    const/16 v8, 0x60

    const/4 v5, 0x4

    const v6, 0x3e147ae1    # 0.145f

    invoke-static/range {v3 .. v8}, Lher/mod/HerAvatarShape;->buildPolarWave(Landroid/graphics/Path;FIFFI)V

    goto :goto_0

    :cond_5
    const/4 p1, 0x5

    if-ne p0, p1, :cond_6

    const v6, 0x3ea3d70a    # 0.32f

    const-wide v7, -0x4006de04abbbd2e8L    # -1.5707963267948966

    const/4 v5, 0x4

    invoke-static/range {v3 .. v8}, Lher/mod/HerAvatarShape;->buildRoundedPolygon(Landroid/graphics/Path;FIFD)V

    goto :goto_0

    :cond_6
    const/4 p1, 0x6

    if-ne p0, p1, :cond_7

    const v7, 0x3f67ae14    # 0.905f

    const/16 v8, 0x60

    const/16 v5, 0x9

    const v6, 0x3dc28f5c    # 0.095f

    invoke-static/range {v3 .. v8}, Lher/mod/HerAvatarShape;->buildPolarWave(Landroid/graphics/Path;FIFFI)V

    goto :goto_0

    :cond_7
    sget-object p0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 p1, 0x0

    invoke-virtual {v3, p1, p1, v4, p0}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    :goto_0
    sget-object p0, Lher/mod/HerAvatarShape;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v3
.end method

.method public static getCurrentLabel(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lher/mod/HerAvatarShape;->LABELS:[Ljava/lang/String;

    invoke-static {p0}, Lher/mod/HerAvatarShape;->getShape(Landroid/content/Context;)I

    move-result p0

    aget-object p0, v0, p0

    return-object p0
.end method

.method public static getOffsetPath(IFFF)Landroid/graphics/Path;
    .locals 0

    invoke-static {p0, p1}, Lher/mod/HerAvatarShape;->getCachedUnitPath(IF)Landroid/graphics/Path;

    move-result-object p0

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {p0, p2, p3, p1}, Landroid/graphics/Path;->offset(FFLandroid/graphics/Path;)V

    return-object p1
.end method

.method public static getShape(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "her_avatar_shape"

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    sget-object v1, Lher/mod/HerAvatarShape;->LABELS:[Ljava/lang/String;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static invalidateCache()V
    .locals 1

    sget-object v0, Lher/mod/HerAvatarShape;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    return-void
.end method

.method public static needsGlobalClip(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0}, Lher/mod/HerAvatarShape;->getShape(Landroid/content/Context;)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static showSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 25

    move-object/from16 v1, p0

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-static {v1}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v4

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v6, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v0, 0x2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v8, 0x1

    invoke-static {v1, v8}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v9

    invoke-static {v1, v4, v8}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v10

    const-string v0, "\u0424\u043e\u0440\u043c\u0430 \u0430\u0432\u0430\u0442\u0430\u0440\u043e\u043a"

    const-string v2, "Material 3 Expressive \u0444\u043e\u0440\u043c\u044b \u043f\u0440\u0438\u043c\u0435\u043d\u044f\u044e\u0442\u0441\u044f \u043a\u043e \u0432\u0441\u0435\u043c \u0430\u0432\u0430\u0442\u0430\u0440\u043a\u0430\u043c \u0432 \u0441\u043f\u0438\u0441\u043a\u0430\u0445, \u0447\u0430\u0442\u0430\u0445 \u0438 \u043f\u0440\u043e\u0444\u0438\u043b\u044f\u0445."

    invoke-static {v10, v4, v0, v2}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lher/mod/HerAvatarShape;->getShape(Landroid/content/Context;)I

    move-result v11

    new-instance v12, Landroid/widget/ScrollView;

    invoke-direct {v12, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v14, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    sget-object v0, Lher/mod/HerAvatarShape;->LABELS:[Ljava/lang/String;

    array-length v0, v0

    new-array v3, v0, [Landroid/view/View;

    move v15, v13

    :goto_0
    sget-object v0, Lher/mod/HerAvatarShape;->LABELS:[Ljava/lang/String;

    array-length v0, v0

    const/4 v2, 0x3

    add-int/2addr v0, v2

    const/4 v7, 0x4

    div-int/2addr v0, v7

    if-ge v15, v0, :cond_6

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v8, v13

    :goto_1
    const/4 v2, -0x2

    if-ge v8, v7, :cond_5

    mul-int/lit8 v17, v15, 0x4

    add-int v7, v17, v8

    move/from16 v17, v15

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v19, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v15, v13, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v3, 0x3

    if-ge v8, v3, :cond_1

    const/high16 v16, 0x40e00000    # 7.0f

    mul-float v16, v16, v6

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v15, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    :cond_1
    sget-object v3, Lher/mod/HerAvatarShape;->LABELS:[Ljava/lang/String;

    array-length v3, v3

    if-lt v7, v3, :cond_2

    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v2, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move/from16 v21, v8

    move-object/from16 v3, v19

    const/16 v18, 0x4

    const/16 v20, 0x3

    move-object v8, v0

    goto/16 :goto_4

    :cond_2
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x1

    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v13, 0x40c00000    # 6.0f

    mul-float/2addr v13, v6

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v21, 0x41200000    # 10.0f

    mul-float v21, v21, v6

    move-object/from16 v22, v0

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v0

    move/from16 v21, v8

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/high16 v23, 0x41100000    # 9.0f

    mul-float v23, v23, v6

    move/from16 v24, v13

    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-virtual {v3, v2, v0, v8, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-ne v7, v11, :cond_3

    const/4 v0, 0x1

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    :goto_2
    invoke-static {v3, v4, v5, v6, v0}, Lher/mod/HerAvatarShape;->styleCell(Landroid/widget/LinearLayout;Lher/mod/HerTheme;IFZ)V

    new-instance v0, Lher/mod/HerAvatarShape$ShapePreviewView;

    iget v2, v4, Lher/mod/HerTheme;->primaryAccent:I

    iget v8, v4, Lher/mod/HerTheme;->primaryContainer:I

    invoke-direct {v0, v1, v7, v2, v8}, Lher/mod/HerAvatarShape$ShapePreviewView;-><init>(Landroid/content/Context;III)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42380000    # 46.0f

    mul-float/2addr v8, v6

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-direct {v2, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sget-object v2, Lher/mod/HerAvatarShape;->LABELS:[Ljava/lang/String;

    aget-object v2, v2, v7

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v13, 0x1

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    const v2, 0x412ccccd    # 10.8f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    iget v2, v4, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    if-ne v7, v11, :cond_4

    const/4 v13, 0x1

    goto :goto_3

    :cond_4
    const/4 v13, 0x0

    :goto_3
    const-string v2, "sans-serif-medium"

    invoke-static {v2, v13}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/4 v13, -0x1

    invoke-direct {v2, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static/range {v24 .. v24}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v3}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v0, Lher/mod/HerAvatarShape$1;

    move-object v13, v3

    move v2, v7

    move-object/from16 v3, v19

    move-object/from16 v8, v22

    const/16 v18, 0x4

    const/16 v20, 0x3

    move-object/from16 v7, p1

    invoke-direct/range {v0 .. v7}, Lher/mod/HerAvatarShape$1;-><init>(Landroid/app/Activity;I[Landroid/view/View;Lher/mod/HerTheme;IFLjava/lang/Runnable;)V

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    aput-object v13, v3, v2

    invoke-virtual {v8, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_4
    add-int/lit8 v0, v21, 0x1

    move-object v2, v8

    move v8, v0

    move-object v0, v2

    move/from16 v15, v17

    move/from16 v7, v18

    move/from16 v2, v20

    const/4 v13, 0x0

    goto/16 :goto_1

    :cond_5
    move-object v8, v0

    move/from16 v17, v15

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v13, -0x1

    invoke-direct {v0, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v14, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v15, v17, 0x1

    const/4 v8, 0x1

    const/4 v13, 0x0

    goto/16 :goto_0

    :cond_6
    invoke-virtual {v12, v14}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0xfa

    invoke-static {v1, v2}, Lher/mod/HerSheet;->resolveMaxBodyHeight(Landroid/content/Context;I)I

    move-result v2

    const/4 v13, -0x1

    invoke-direct {v0, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v10, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lher/mod/HerAvatarShape$2;

    move-object/from16 v7, p1

    invoke-direct {v0, v9, v7}, Lher/mod/HerAvatarShape$2;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    const-string v2, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const/4 v13, 0x1

    invoke-static {v1, v4, v2, v13, v0}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v10}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    invoke-static {v9, v10, v13}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_7
    :goto_5
    return-void
.end method

.method private static styleCell(Landroid/widget/LinearLayout;Lher/mod/HerTheme;IFZ)V
    .locals 2

    nop

    if-eqz p4, :cond_0

    iget v0, p1, Lher/mod/HerTheme;->primaryContainer:I

    goto :goto_0

    :cond_0
    iget v0, p1, Lher/mod/HerTheme;->surfaceElevated:I

    :goto_0
    iget v1, p1, Lher/mod/HerTheme;->primaryContainer:I

    if-eqz p4, :cond_1

    iget p1, p1, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_1

    :cond_1
    iget p1, p1, Lher/mod/HerTheme;->strokeSubtle:I

    :goto_1
    if-eqz p4, :cond_2

    mul-int/lit8 p2, p2, 0x2

    const/4 p4, 0x3

    invoke-static {p4, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    :cond_2
    const/high16 p4, 0x41800000    # 16.0f

    mul-float/2addr p3, p4

    invoke-static {v0, v1, p1, p2, p3}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
