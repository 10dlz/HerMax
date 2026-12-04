.class public final Lher/mod/HerTheme;
.super Ljava/lang/Object;
.source "HerTheme.java"


# static fields
.field private static volatile cachedCustomSeed:I


# instance fields
.field public final badgeBg:I

.field public final badgeTint:I

.field public final bgCanvas:I

.field public final categoryBg:[I

.field public final categoryFg:[I

.field public final dividerColor:I

.field public final dockBg:I

.field public final dockPillBg:I

.field public final flameBg:I

.field public final flameInk:I

.field public final glassActivePill:I

.field public final glassRimBottom:I

.field public final glassRimTop:I

.field public final glassTint:I

.field public final heroBg:I

.field public final heroButtonBg:I

.field public final heroButtonText:I

.field public final heroTextPrimary:I

.field public final heroTextSecondary:I

.field public final id:Ljava/lang/String;

.field public final isAmoled:Z

.field public final isDark:Z

.field public final name:Ljava/lang/String;

.field public final onPrimaryAccent:I

.field public final primaryAccent:I

.field public final primaryContainer:I

.field public final secondarySoft:I

.field public final strokeSubtle:I

.field public final surfaceCard:I

.field public final surfaceElevated:I

.field public final textPrimary:I

.field public final textSecondary:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const v0, -0x341695

    sput v0, Lher/mod/HerTheme;->cachedCustomSeed:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V
    .locals 2

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, Lher/mod/HerTheme;->id:Ljava/lang/String;

    move-object v1, p2

    iput-object v1, v0, Lher/mod/HerTheme;->name:Ljava/lang/String;

    move v1, p3

    iput v1, v0, Lher/mod/HerTheme;->bgCanvas:I

    move v1, p4

    iput v1, v0, Lher/mod/HerTheme;->surfaceCard:I

    move v1, p5

    iput v1, v0, Lher/mod/HerTheme;->surfaceElevated:I

    move v1, p6

    iput v1, v0, Lher/mod/HerTheme;->primaryContainer:I

    move v1, p7

    iput v1, v0, Lher/mod/HerTheme;->primaryAccent:I

    move v1, p8

    iput v1, v0, Lher/mod/HerTheme;->onPrimaryAccent:I

    move v1, p9

    iput v1, v0, Lher/mod/HerTheme;->secondarySoft:I

    move v1, p10

    iput v1, v0, Lher/mod/HerTheme;->textPrimary:I

    move v1, p11

    iput v1, v0, Lher/mod/HerTheme;->textSecondary:I

    move v1, p12

    iput v1, v0, Lher/mod/HerTheme;->badgeTint:I

    move v1, p13

    iput v1, v0, Lher/mod/HerTheme;->badgeBg:I

    move/from16 v1, p14

    iput v1, v0, Lher/mod/HerTheme;->dockBg:I

    move/from16 v1, p15

    iput v1, v0, Lher/mod/HerTheme;->dockPillBg:I

    move/from16 v1, p16

    iput v1, v0, Lher/mod/HerTheme;->strokeSubtle:I

    move/from16 v1, p17

    iput v1, v0, Lher/mod/HerTheme;->glassTint:I

    move/from16 v1, p18

    iput v1, v0, Lher/mod/HerTheme;->glassActivePill:I

    move/from16 v1, p19

    iput v1, v0, Lher/mod/HerTheme;->glassRimTop:I

    move/from16 v1, p20

    iput v1, v0, Lher/mod/HerTheme;->glassRimBottom:I

    move/from16 v1, p21

    iput-boolean v1, v0, Lher/mod/HerTheme;->isDark:Z

    move/from16 v1, p22

    iput-boolean v1, v0, Lher/mod/HerTheme;->isAmoled:Z

    move/from16 v1, p23

    iput v1, v0, Lher/mod/HerTheme;->heroBg:I

    move/from16 v1, p24

    iput v1, v0, Lher/mod/HerTheme;->heroTextPrimary:I

    move/from16 v1, p25

    iput v1, v0, Lher/mod/HerTheme;->heroTextSecondary:I

    move/from16 v1, p26

    iput v1, v0, Lher/mod/HerTheme;->heroButtonBg:I

    move/from16 v1, p27

    iput v1, v0, Lher/mod/HerTheme;->heroButtonText:I

    move/from16 v1, p28

    iput v1, v0, Lher/mod/HerTheme;->dividerColor:I

    move/from16 v1, p29

    iput v1, v0, Lher/mod/HerTheme;->flameBg:I

    move/from16 v1, p30

    iput v1, v0, Lher/mod/HerTheme;->flameInk:I

    move-object/from16 v1, p31

    iput-object v1, v0, Lher/mod/HerTheme;->categoryBg:[I

    move-object/from16 v1, p32

    iput-object v1, v0, Lher/mod/HerTheme;->categoryFg:[I

    return-void
.end method

.method public static amberDark()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x1

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "amber"

    const-string v2, "Gold"

    const v3, -0xeaecf0

    const v4, -0xdfe3e9

    const v5, -0xd3d8e0

    const v6, -0xb2c4e7

    const v7, -0xb3a96

    const v8, -0xd0dffc

    const v9, -0xc2cee2

    const v10, -0xa0f1a

    const v11, -0x4f596b

    const/16 v12, -0x1848

    const v13, -0xb4c6e9

    const v14, -0x1fe4e7ed

    const v15, 0x44f4c56a

    const v16, -0x47b9c3d5

    const v17, 0x741b1813

    const v18, 0x5ef4c56a

    const v19, 0x58ffffff

    const v20, 0x30f4c56a

    const/16 v21, 0x1

    const/16 v22, 0x0

    const v23, -0xc4d1e9

    const v24, -0xa0f1a

    const v25, -0x4f596b

    const v26, -0xb3a96

    const v27, -0xd0dffc

    const v28, 0x1affffff

    const v29, -0xbbd5ee

    const/16 v30, -0x3e9a

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method

.method public static amberLight()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x0

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "amber"

    const-string v2, "Gold"

    const v3, -0x2040a

    const/4 v4, -0x1

    const v5, -0x141b2c

    const/16 v6, -0x1b52

    const v7, -0x73a300

    const/4 v8, -0x1

    const v9, -0x91735

    const v10, -0xdee3ed

    const v11, -0x99a2b2

    const v12, -0x8fb600

    const/16 v13, -0x1745

    const v14, -0x15090e18

    const/16 v15, -0x1b52

    const v16, -0x47273144

    const v17, -0x73050912

    const v18, 0x448c5d00    # 1122.9062f

    const v19, -0x33000001    # -1.3421772E8f

    const v20, 0x338c5d00

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, -0x1b52

    const v24, -0xdee3ed

    const v25, -0x99a2b2

    const v26, -0x73a300

    const/16 v27, -0x1

    const/high16 v28, 0x15000000

    const/16 v29, -0x1e50

    const v30, -0x59ae00

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method

.method private asAmoled()Lher/mod/HerTheme;
    .locals 35

    move-object/from16 v0, p0

    new-instance v34, Lher/mod/HerTheme;

    move-object/from16 v1, v34

    iget-object v2, v0, Lher/mod/HerTheme;->id:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lher/mod/HerTheme;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " AMOLED"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v7, v0, Lher/mod/HerTheme;->primaryContainer:I

    iget v8, v0, Lher/mod/HerTheme;->primaryAccent:I

    iget v9, v0, Lher/mod/HerTheme;->onPrimaryAccent:I

    iget v10, v0, Lher/mod/HerTheme;->secondarySoft:I

    iget v11, v0, Lher/mod/HerTheme;->textPrimary:I

    iget v12, v0, Lher/mod/HerTheme;->textSecondary:I

    iget v13, v0, Lher/mod/HerTheme;->badgeTint:I

    iget v14, v0, Lher/mod/HerTheme;->badgeBg:I

    iget v4, v0, Lher/mod/HerTheme;->dockPillBg:I

    move/from16 v16, v4

    iget v4, v0, Lher/mod/HerTheme;->glassActivePill:I

    move/from16 v19, v4

    iget v4, v0, Lher/mod/HerTheme;->glassRimTop:I

    move/from16 v20, v4

    iget v4, v0, Lher/mod/HerTheme;->glassRimBottom:I

    move/from16 v21, v4

    iget v4, v0, Lher/mod/HerTheme;->heroBg:I

    move/from16 v24, v4

    iget v4, v0, Lher/mod/HerTheme;->heroTextPrimary:I

    move/from16 v25, v4

    iget v4, v0, Lher/mod/HerTheme;->heroTextSecondary:I

    move/from16 v26, v4

    iget v4, v0, Lher/mod/HerTheme;->heroButtonBg:I

    move/from16 v27, v4

    iget v4, v0, Lher/mod/HerTheme;->heroButtonText:I

    move/from16 v28, v4

    iget v4, v0, Lher/mod/HerTheme;->flameBg:I

    move/from16 v30, v4

    iget v4, v0, Lher/mod/HerTheme;->flameInk:I

    move/from16 v31, v4

    iget-object v4, v0, Lher/mod/HerTheme;->categoryBg:[I

    move-object/from16 v32, v4

    iget-object v4, v0, Lher/mod/HerTheme;->categoryFg:[I

    move-object/from16 v33, v4

    const/high16 v4, -0x1000000

    const v5, -0xefeeec

    const v6, -0xe5e3e0

    const v15, -0x19f4f3f2

    const v17, 0x22ffffff

    const v18, 0x740c0d10

    const/16 v22, 0x1

    const/16 v23, 0x1

    const v29, 0x1fffffff

    invoke-direct/range {v1 .. v33}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v34
.end method

.method public static blend(IIF)I
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v0, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method public static blossomDark()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x1

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "blossom"

    const-string v2, "Blossom"

    const v3, -0xe9eded

    const v4, -0xdee4e4

    const v5, -0xd2dada

    const v6, -0xa5cacb

    const v7, -0xd474b

    const v8, -0xc1e6e8

    const v9, -0xb9d5d4

    const v10, -0xa1314

    const v11, -0x475657

    const/16 v12, -0x2528

    const v13, -0xa7cccd

    const v14, -0x1fe3e8e8

    const v15, 0x44f2b8b5

    const v16, -0x47b5c7c6

    const v17, 0x741c1718

    const v18, 0x5ef2b8b5

    const v19, 0x58ffffff

    const v20, 0x30f2b8b5

    const/16 v21, 0x1

    const/16 v22, 0x0

    const v23, -0xbbd8d8

    const v24, -0xa1314

    const v25, -0x475657

    const v26, -0xd474b

    const v27, -0xc1e6e8

    const v28, 0x1af5e5e5

    const v29, -0xb9d8e4

    const/16 v30, -0x456e

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method

.method public static blossomLight()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x0

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "blossom"

    const-string v2, "Blossom"

    const/16 v3, -0x709

    const/4 v4, -0x1

    const v5, -0xa1518

    const/16 v6, -0x2528

    const v7, -0x73b5b9

    const/4 v8, -0x1

    const v9, -0x82023

    const v10, -0xdce6e7

    const v11, -0x94a6a8

    const v12, -0x8cccd0

    const/16 v13, -0x2528

    const v14, -0x15040e10

    const v15, -0x32528

    const v16, -0x4725393c

    const v17, -0x73030c0e

    const v18, 0x448c4a47

    const v19, -0x33000001    # -1.3421772E8f

    const v20, 0x338c4a47

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, -0x2528

    const v24, -0xdce6e7

    const v25, -0x94a6a8

    const v26, -0x73b5b9

    const/16 v27, -0x1

    const/high16 v28, 0x15000000

    const/16 v29, -0x202f

    const v30, -0x4db6e1

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method

.method public static bySpec(Ljava/lang/String;ZZI)Lher/mod/HerTheme;
    .locals 1

    invoke-static {p0}, Lher/mod/HerTheme;->normalizePresetId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "blossom"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    invoke-static {}, Lher/mod/HerTheme;->blossomDark()Lher/mod/HerTheme;

    move-result-object p0

    goto/16 :goto_1

    :cond_0
    invoke-static {}, Lher/mod/HerTheme;->blossomLight()Lher/mod/HerTheme;

    move-result-object p0

    goto/16 :goto_1

    :cond_1
    const-string v0, "ocean"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz p1, :cond_2

    invoke-static {}, Lher/mod/HerTheme;->oceanDark()Lher/mod/HerTheme;

    move-result-object p0

    goto/16 :goto_1

    :cond_2
    invoke-static {}, Lher/mod/HerTheme;->oceanLight()Lher/mod/HerTheme;

    move-result-object p0

    goto/16 :goto_1

    :cond_3
    const-string v0, "emerald"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    if-eqz p1, :cond_4

    invoke-static {}, Lher/mod/HerTheme;->sageDark()Lher/mod/HerTheme;

    move-result-object p0

    goto/16 :goto_1

    :cond_4
    invoke-static {}, Lher/mod/HerTheme;->sageLight()Lher/mod/HerTheme;

    move-result-object p0

    goto/16 :goto_1

    :cond_5
    const-string v0, "lavender"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    if-eqz p1, :cond_6

    invoke-static {}, Lher/mod/HerTheme;->lavenderDark()Lher/mod/HerTheme;

    move-result-object p0

    goto/16 :goto_1

    :cond_6
    invoke-static {}, Lher/mod/HerTheme;->lavenderLight()Lher/mod/HerTheme;

    move-result-object p0

    goto :goto_1

    :cond_7
    const-string v0, "violet"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    if-eqz p1, :cond_8

    invoke-static {}, Lher/mod/HerTheme;->violetDark()Lher/mod/HerTheme;

    move-result-object p0

    goto :goto_1

    :cond_8
    invoke-static {}, Lher/mod/HerTheme;->violetLight()Lher/mod/HerTheme;

    move-result-object p0

    goto :goto_1

    :cond_9
    const-string v0, "amber"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    if-eqz p1, :cond_a

    invoke-static {}, Lher/mod/HerTheme;->amberDark()Lher/mod/HerTheme;

    move-result-object p0

    goto :goto_1

    :cond_a
    invoke-static {}, Lher/mod/HerTheme;->amberLight()Lher/mod/HerTheme;

    move-result-object p0

    goto :goto_1

    :cond_b
    const-string v0, "mono"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    if-eqz p1, :cond_c

    invoke-static {}, Lher/mod/HerTheme;->monoDark()Lher/mod/HerTheme;

    move-result-object p0

    goto :goto_1

    :cond_c
    invoke-static {}, Lher/mod/HerTheme;->monoLight()Lher/mod/HerTheme;

    move-result-object p0

    goto :goto_1

    :cond_d
    const-string v0, "custom"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    if-eqz p3, :cond_e

    goto :goto_0

    :cond_e
    const p3, -0x98af5c

    :goto_0
    const-string p0, "Monet"

    invoke-static {p3, p1, p0}, Lher/mod/HerTheme;->fromAccentSeed(IZLjava/lang/String;)Lher/mod/HerTheme;

    move-result-object p0

    goto :goto_1

    :cond_f
    if-eqz p1, :cond_10

    invoke-static {}, Lher/mod/HerTheme;->pixelDark()Lher/mod/HerTheme;

    move-result-object p0

    goto :goto_1

    :cond_10
    invoke-static {}, Lher/mod/HerTheme;->pixelLight()Lher/mod/HerTheme;

    move-result-object p0

    :goto_1
    if-eqz p2, :cond_11

    if-eqz p1, :cond_11

    invoke-direct {p0}, Lher/mod/HerTheme;->asAmoled()Lher/mod/HerTheme;

    move-result-object p0

    :cond_11
    return-object p0
.end method

.method public static defaultCatBg(Z)[I
    .locals 8

    const/4 v0, 0x6

    const/4 v1, 0x5

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x7

    if-eqz p0, :cond_0

    new-array p0, v7, [I

    const v7, -0xccbde8

    aput v7, p0, v6

    const v6, -0xe0c7ae

    aput v6, p0, v5

    const v5, -0xb8d0cf

    aput v5, p0, v4

    const v4, -0xbdcbe6

    aput v4, p0, v3

    const v3, -0xe2c1ce

    aput v3, p0, v2

    const v2, -0xcbd4b1

    aput v2, p0, v1

    const v1, -0xd7d3cc

    aput v1, p0, v0

    goto :goto_0

    :cond_0
    new-array p0, v7, [I

    const v7, -0x1c0a56

    aput v7, p0, v6

    const v6, -0x2d1701

    aput v6, p0, v5

    const/16 v5, -0x2528

    aput v5, p0, v4

    const/16 v4, -0x1540

    aput v4, p0, v3

    const v3, -0x330d20

    aput v3, p0, v2

    const v2, -0x162201

    aput v2, p0, v1

    const v1, -0x191610

    aput v1, p0, v0

    :goto_0
    return-object p0
.end method

.method public static defaultCatFg(Z)[I
    .locals 8

    const/4 v0, 0x6

    const/4 v1, 0x5

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x7

    if-eqz p0, :cond_0

    new-array p0, v7, [I

    const v7, -0x341695

    aput v7, p0, v6

    const v6, -0x733b01

    aput v6, p0, v5

    const v5, -0xd474b

    aput v5, p0, v4

    const v4, -0xb3a96

    aput v4, p0, v3

    const v3, -0x7f2046

    aput v3, p0, v2

    const v2, -0x2f4301

    aput v2, p0, v1

    const v1, -0x373228

    aput v1, p0, v0

    goto :goto_0

    :cond_0
    new-array p0, v7, [I

    const v7, -0xc3ad00

    aput v7, p0, v6

    const v6, -0xeba76a

    aput v6, p0, v5

    const v5, -0x72c1c5

    aput v5, p0, v4

    const v4, -0x7bab00

    aput v4, p0, v3

    const v3, -0xeb9bba

    aput v3, p0, v2

    const v2, -0xa2bd5a

    aput v2, p0, v1

    const v1, -0xc1bbae

    aput v1, p0, v0

    :goto_0
    return-object p0
.end method

.method public static fromAccentSeed(IZLjava/lang/String;)Lher/mod/HerTheme;
    .locals 40

    const/4 v0, 0x3

    new-array v1, v0, [F

    const/high16 v2, -0x1000000

    or-int v2, p0, v2

    invoke-static {v2, v1}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 v2, 0x0

    aget v3, v1, v2

    const/4 v4, 0x1

    aget v1, v1, v4

    const v5, 0x3f6147ae    # 0.88f

    invoke-static {v5, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v5, 0x3e3851ec    # 0.18f

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    if-eqz p2, :cond_1

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_0

    :cond_0
    move-object/from16 v9, p2

    goto :goto_1

    :cond_1
    :goto_0
    const-string v6, "Monet"

    move-object v9, v6

    :goto_1
    const/high16 v6, -0x48000000

    const v7, 0x3f3851ec    # 0.72f

    const v8, 0xffffff

    const/4 v11, 0x2

    if-eqz p1, :cond_4

    new-array v10, v0, [F

    aput v3, v10, v2

    const v12, 0x3da3d70a    # 0.08f

    aput v12, v10, v4

    const v12, 0x3dae147b    # 0.085f

    aput v12, v10, v11

    invoke-static {v10}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v10

    new-array v12, v0, [F

    aput v3, v12, v2

    const v13, 0x3db851ec    # 0.09f

    aput v13, v12, v4

    const/high16 v13, 0x3e000000    # 0.125f

    aput v13, v12, v11

    invoke-static {v12}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v12

    new-array v13, v0, [F

    aput v3, v13, v2

    const v14, 0x3dcccccd    # 0.1f

    aput v14, v13, v4

    const v14, 0x3e333333    # 0.175f

    aput v14, v13, v11

    invoke-static {v13}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v13

    mul-float/2addr v1, v7

    add-float/2addr v5, v1

    const v7, 0x3f2e147b    # 0.68f

    invoke-static {v7, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    new-array v7, v0, [F

    aput v3, v7, v2

    aput v5, v7, v4

    const v5, 0x3f70a3d7    # 0.94f

    aput v5, v7, v11

    invoke-static {v7}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v5

    const v7, 0x3f19999a    # 0.6f

    invoke-static {v7, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    new-array v7, v0, [F

    aput v3, v7, v2

    aput v1, v7, v4

    const v1, 0x3e99999a    # 0.3f

    aput v1, v7, v11

    invoke-static {v7}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    invoke-static {v5}, Lher/mod/HerTheme;->luminance(I)F

    move-result v7

    const v14, 0x3f0f5c29    # 0.56f

    cmpl-float v7, v7, v14

    if-lez v7, :cond_2

    move v7, v4

    goto :goto_2

    :cond_2
    move v7, v2

    :goto_2
    const/4 v15, -0x1

    if-eqz v7, :cond_3

    new-array v0, v0, [F

    aput v3, v0, v2

    const/high16 v2, 0x3f400000    # 0.75f

    aput v2, v0, v4

    const v2, 0x3e19999a    # 0.15f

    aput v2, v0, v11

    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    move/from16 v34, v0

    goto :goto_3

    :cond_3
    move/from16 v34, v15

    :goto_3
    invoke-static {v12, v1, v14}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v30

    nop

    nop

    new-instance v0, Lher/mod/HerTheme;

    move-object v7, v0

    const v2, 0x3ecccccd    # 0.4f

    invoke-static {v5, v15, v2}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v19

    and-int v2, v12, v8

    const/high16 v3, -0x21000000

    or-int v21, v2, v3

    and-int v2, v5, v8

    const/high16 v3, 0x42000000    # 32.0f

    or-int v22, v2, v3

    and-int v3, v13, v8

    or-int v23, v3, v6

    and-int v3, v10, v8

    const/high16 v6, 0x76000000

    or-int v24, v3, v6

    const/high16 v3, 0x5e000000

    or-int v25, v2, v3

    const/high16 v3, 0x2f000000

    or-int v27, v2, v3

    invoke-static {v4}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v38

    invoke-static {v4}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v39

    const-string v8, "custom"

    const v17, -0x13110e

    const v18, -0x5d5952

    const v26, 0x55ffffff    # 3.518437E13f

    const/16 v28, 0x1

    const/16 v29, 0x0

    const v31, -0x13110e

    const v32, -0x5d5952

    const v35, 0x1affffff

    const v36, -0xc1d6e8

    const/16 v37, -0x3e88

    move v11, v12

    move v12, v13

    move v13, v1

    move v14, v5

    move/from16 v15, v34

    move/from16 v16, v1

    move/from16 v20, v1

    move/from16 v33, v5

    invoke-direct/range {v7 .. v39}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v0

    :cond_4
    new-array v10, v0, [F

    aput v3, v10, v2

    const v12, 0x3d23d70a    # 0.04f

    aput v12, v10, v4

    const v12, 0x3f7c28f6    # 0.985f

    aput v12, v10, v11

    invoke-static {v10}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v10

    nop

    new-array v12, v0, [F

    aput v3, v12, v2

    const v13, 0x3d75c28f    # 0.06f

    aput v13, v12, v4

    const v13, 0x3f6f5c29    # 0.935f

    aput v13, v12, v11

    invoke-static {v12}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v15

    move v12, v15

    const v13, 0x3f59999a    # 0.85f

    mul-float/2addr v13, v1

    add-float/2addr v13, v5

    const v5, 0x3f570a3d    # 0.84f

    invoke-static {v5, v13}, Ljava/lang/Math;->min(FF)F

    move-result v5

    new-array v13, v0, [F

    aput v3, v13, v2

    aput v5, v13, v4

    const v5, 0x3f1eb852    # 0.62f

    aput v5, v13, v11

    invoke-static {v13}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v5

    move v14, v5

    move/from16 v19, v5

    move/from16 v33, v5

    const v13, 0x3ee66666    # 0.45f

    mul-float/2addr v1, v13

    const v13, 0x3eae147b    # 0.34f

    invoke-static {v13, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    new-array v0, v0, [F

    aput v3, v0, v2

    aput v1, v0, v4

    const v1, 0x3f75c28f    # 0.96f

    aput v1, v0, v11

    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    move/from16 v16, v0

    move/from16 v20, v0

    move v13, v0

    const/4 v1, -0x1

    move v11, v1

    invoke-static {v1, v0, v7}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v30

    nop

    nop

    new-instance v1, Lher/mod/HerTheme;

    move-object v7, v1

    and-int/2addr v0, v8

    const/high16 v3, -0x12000000

    or-int v22, v0, v3

    and-int v0, v15, v8

    or-int v23, v0, v6

    and-int v0, v5, v8

    const/high16 v3, 0x44000000    # 512.0f

    or-int v25, v0, v3

    const/high16 v3, 0x33000000

    or-int v27, v0, v3

    invoke-static {v2}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v38

    invoke-static {v2}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v39

    const-string v8, "custom"

    const/4 v15, -0x1

    const v17, -0xe5e3e2

    const v18, -0xa29f99

    const v21, -0x15000001

    const v24, -0x73000001

    const v26, -0x33000001    # -1.3421772E8f

    const/16 v28, 0x0

    const/16 v29, 0x0

    const v31, -0xe5e3e2

    const v32, -0xa29f99

    const/16 v34, -0x1

    const/high16 v35, 0x15000000

    const/16 v36, -0x1b3e

    const v37, -0x52aa00

    invoke-direct/range {v7 .. v39}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v1
.end method

.method public static getCustomSeed(Landroid/content/Context;)I
    .locals 3

    const-string v0, "custom_accent_color"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    const/high16 v2, -0x1000000

    if-eqz v0, :cond_0

    or-int p0, v0, v2

    sput p0, Lher/mod/HerTheme;->cachedCustomSeed:I

    sget p0, Lher/mod/HerTheme;->cachedCustomSeed:I

    return p0

    :cond_0
    const-string v0, "monet_seed"

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :cond_1

    or-int/2addr p0, v2

    sput p0, Lher/mod/HerTheme;->cachedCustomSeed:I

    sget p0, Lher/mod/HerTheme;->cachedCustomSeed:I

    return p0

    :cond_1
    sget p0, Lher/mod/HerTheme;->cachedCustomSeed:I

    return p0
.end method

.method public static getPolarityMode(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const-string v0, "theme_polarity"

    const-string v1, "auto"

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    :cond_1
    :goto_0
    return-object v1
.end method

.method public static getThemePreset(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const-string v0, "theme_mode"

    const-string v1, "violet"

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lher/mod/HerTheme;->normalizePresetId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isAmoled(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "amoled"

    invoke-static {p0}, Lher/mod/HerTheme;->getPolarityMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isTotalGlass(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "total_glass"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static lavenderDark()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x1

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "lavender"

    const-string v2, "Lavender"

    const v3, -0xeaede2

    const v4, -0xdee3d2

    const v5, -0xd0d7bf

    const v6, -0xc1cca6

    const v7, -0x223002

    const v8, -0xd8e8b6

    const v9, -0xc9d1b2

    const v10, -0xa0f01

    const v11, -0x4f5b34

    const v12, -0x121b01

    const v13, -0xbcc99f

    const v14, -0x1fe6e7e0

    const v15, 0x44ddcffe

    const v16, -0x47bbc69f

    const v17, 0x74191820

    const v18, 0x5eddcffe

    const v19, 0x58ffffff

    const v20, 0x30ddcffe

    const/16 v21, 0x1

    const/16 v22, 0x0

    const v23, -0xced7b5

    const v24, -0xa0f01

    const v25, -0x4f5b34

    const v26, -0x223002

    const v27, -0xd8e8b6

    const v28, 0x1affffff

    const v29, -0xc0d4e6

    const/16 v30, -0x4090

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method

.method public static lavenderLight()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x0

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "lavender"

    const-string v2, "Lavender"

    const v3, -0x80b03

    const/4 v4, -0x1

    const v5, -0x151d07

    const v6, -0x1f2a07

    const v7, -0x8ea94b

    const/4 v8, -0x1

    const v9, -0x182205

    const v10, -0xdbe4c5

    const v11, -0x919d72

    const v12, -0xa2bd5f

    const v13, -0x182205

    const v14, -0x150b0e06

    const v15, -0x1f2a07

    const v16, -0x47303b18

    const v17, -0x73070a03

    const v18, 0x447156b5

    const v19, -0x33000001    # -1.3421772E8f

    const v20, 0x337156b5

    const/16 v21, 0x0

    const/16 v22, 0x0

    const v23, -0x1f2a07

    const v24, -0xdbe4c5

    const v25, -0x919d72

    const v26, -0x8ea94b

    const/16 v27, -0x1

    const/high16 v28, 0x15000000

    const/16 v29, -0x1a43

    const v30, -0x4fa800

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method

.method private static luminance(I)F
    .locals 3

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3e991687    # 0.299f

    mul-float/2addr v0, v1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f1645a2    # 0.587f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    const v1, 0x3de978d5    # 0.114f

    mul-float/2addr p0, v1

    add-float/2addr v0, p0

    const/high16 p0, 0x437f0000    # 255.0f

    div-float/2addr v0, p0

    return v0
.end method

.method public static monoDark()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x1

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "mono"

    const-string v2, "Mono"

    const v3, -0xeeeeec

    const v4, -0xe4e4e0

    const v5, -0xd9d9d3

    const v6, -0xcacac1

    const v7, -0x1b1b14

    const v8, -0xebebe8

    const v9, -0xd1d1ca

    const v10, -0x13130f

    const v11, -0x66665a

    const v12, -0xf0f0b

    const v13, -0xcacac1

    const v14, -0x1fe9e9e6

    const v15, 0x44e4e4ec

    const v16, -0x47c4c4bb

    const v17, 0x7416161a

    const v18, 0x55e4e4ec

    const v19, 0x66ffffff

    const v20, 0x30d8dae0

    const/16 v21, 0x1

    const/16 v22, 0x0

    const v23, -0xd7d7ce

    const v24, -0x13130f

    const v25, -0x66665a

    const v26, -0x1b1b14

    const v27, -0xebebe8

    const v28, 0x1affffff

    const v29, -0xd2d1cc

    const v30, -0x171512

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method

.method public static monoLight()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x0

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "mono"

    const-string v2, "Mono"

    const v3, -0x90909

    const/4 v4, -0x1

    const v5, -0x1a1a16

    const v6, -0x1f1f1a

    const v7, -0xe0e0dc

    const/4 v8, -0x1

    const v9, -0x191915

    const v10, -0xe7e7e5

    const v11, -0x9f9f95

    const v12, -0xebebe9

    const v13, -0x1f1f1a

    const v14, -0x1510100e

    const v15, -0x1f1f1a

    const v16, -0x4733332c

    const v17, -0x73090909

    const v18, 0x441f1f24

    const v19, -0x33000001    # -1.3421772E8f

    const v20, 0x331f1f24

    const/16 v21, 0x0

    const/16 v22, 0x0

    const v23, -0x1f1f1a

    const v24, -0xe7e7e5

    const v25, -0x9f9f95

    const v26, -0xe0e0dc

    const/16 v27, -0x1

    const/high16 v28, 0x15000000

    const v29, -0x1c1a14

    const v30, -0xdbd9d5

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method

.method public static normalizePresetId(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "violet"

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "default"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "gold"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "amber"

    return-object p0

    :cond_2
    const-string v0, "sage"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "emerald"

    return-object p0

    :cond_3
    return-object p0

    :cond_4
    :goto_0
    return-object v0
.end method

.method public static oceanDark()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x1

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "ocean"

    const-string v2, "Ocean"

    const v3, -0xf0ebe7

    const v4, -0xe8e1da

    const v5, -0xded4ca

    const v6, -0xffb58b

    const v7, -0x702f01

    const v8, -0xffccad

    const v9, -0xd7c9bb

    const v10, -0x1d1610

    const v11, -0x6c5c4d

    const v12, -0x301a01

    const v13, -0xffb58b

    const v14, -0x1fece6e0

    const v15, 0x448fd0ff

    const v16, -0x47cdbfb1

    const v17, 0x74131920

    const v18, 0x5e8fd0ff

    const v19, 0x58ffffff

    const v20, 0x308fd0ff

    const/16 v21, 0x1

    const/16 v22, 0x0

    const v23, -0xe9cab2

    const v24, -0x1d1610

    const v25, -0x6c5c4d

    const v26, -0x702f01

    const v27, -0xffccad

    const v28, 0x1affffff

    const v29, -0xccd9e8

    const/16 v30, -0x408d

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method

.method public static oceanLight()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x0

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "ocean"

    const-string v2, "Ocean"

    const v3, -0xb0704

    const/4 v4, -0x1

    const v5, -0x1e130a

    const v6, -0x2e1804

    const v7, -0xe4a274

    const/4 v8, -0x1

    const v9, -0x271a0e

    const v10, -0xe8e3de

    const v11, -0xae9f92

    const v12, -0xffe2cb

    const v13, -0x2e1804

    const v14, -0x15120b06

    const v15, -0x2e1804

    const v16, -0x473d3027

    const v17, -0x730b0704

    const v18, 0x441b5d8c

    const v19, -0x33000001    # -1.3421772E8f

    const v20, 0x331b5d8c

    const/16 v21, 0x0

    const/16 v22, 0x0

    const v23, -0x2e1804

    const v24, -0xe8e3de

    const v25, -0xae9f92

    const v26, -0xe4a274

    const/16 v27, -0x1

    const/high16 v28, 0x15000000

    const/16 v29, -0x1a3e

    const v30, -0x4fa800

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method

.method public static pixelDark()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x1

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "pixel"

    const-string v2, "Pixel Lime"

    const v3, -0xedecea

    const v4, -0xe3e1de

    const v5, -0xd7d5d0

    const v6, -0xc8b8e7

    const v7, -0x371795

    const v8, -0xe4dbfc

    const v9, -0x1c0a56

    const v10, -0x13110e

    const v11, -0x5d5952

    const v12, -0x200b65

    const v13, -0xcdbfea

    const v14, -0x1fe7e5e2

    const v15, 0x44c8e86b

    const v16, 0x60384028

    const v17, 0x74181a1e

    const v18, 0x5ec8e86b

    const v19, 0x58ffffff

    const v20, 0x30c8e86b

    const/16 v21, 0x1

    const/16 v22, 0x0

    const v23, -0xd4cae7

    const v24, -0x13110e

    const v25, -0x5d5952

    const v26, -0x371795

    const v27, -0xe4dbfc

    const v28, 0x1affffff

    const v29, -0xc5d2ec

    const/16 v30, -0x3e9a

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method

.method public static pixelLight()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x0

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "pixel"

    const-string v2, "Pixel Lime"

    const v3, -0x4060b

    const/4 v4, -0x1

    const v5, -0xd0f16

    const v6, -0x200c64

    const v7, -0xb39a00

    const/4 v8, -0x1

    const v9, -0x171020

    const v10, -0xe5e3e8

    const v11, -0xa29fa9

    const v12, -0xc4af00

    const v13, -0x1a0958

    const v14, -0x1505070d

    const v15, -0x261170

    const v16, -0x47393746

    const v17, -0x730b0d14

    const v18, 0x444c6600    # 817.59375f

    const v19, -0x33000001    # -1.3421772E8f

    const v20, 0x334c6600

    const/16 v21, 0x0

    const/16 v22, 0x0

    const v23, -0x200c64

    const v24, -0xe5e3e8

    const v25, -0xb4adc0

    const v26, -0xb39a00

    const/16 v27, -0x1

    const/high16 v28, 0x15000000

    const/16 v29, -0x1a43

    const v30, -0x4faa00

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method

.method public static recolorArgb(ILjava/lang/String;Z)I
    .locals 21

    move/from16 v0, p0

    ushr-int/lit8 v1, v0, 0x18

    and-int/lit16 v1, v1, 0xff

    if-eqz v0, :cond_16

    const/4 v2, 0x5

    if-ge v1, v2, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-static/range {p1 .. p1}, Lher/mod/HerTheme;->normalizePresetId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "default"

    move-object/from16 v4, p1

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v0

    :cond_1
    const/4 v3, 0x3

    new-array v4, v3, [F

    invoke-static {v0, v4}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 v5, 0x0

    aget v6, v4, v5

    const/4 v7, 0x1

    aget v8, v4, v7

    const/4 v9, 0x2

    aget v10, v4, v9

    const/high16 v11, 0x43520000    # 210.0f

    const-string v12, "emerald"

    const-string v14, "ocean"

    const-string v15, "lavender"

    const v16, 0x3e23d70a    # 0.16f

    const-string v3, "violet"

    const v9, 0x3e8f5c29    # 0.28f

    const-string v7, "mono"

    const v17, 0x43938000    # 295.0f

    const/high16 v18, 0x435c0000    # 220.0f

    const v13, 0x3e0f5c29    # 0.14f

    if-eqz p2, :cond_7

    const v19, 0x3d23d70a    # 0.04f

    cmpl-float v20, v8, v19

    if-ltz v20, :cond_7

    const v20, 0x3e75c28f    # 0.24f

    cmpg-float v20, v8, v20

    if-gtz v20, :cond_7

    cmpl-float v20, v6, v18

    if-ltz v20, :cond_7

    cmpg-float v20, v6, v17

    if-gtz v20, :cond_7

    cmpg-float v20, v10, v9

    if-gtz v20, :cond_7

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v14, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    aput v11, v4, v5

    const v0, 0x3e3851ec    # 0.18f

    const/4 v3, 0x1

    aput v0, v4, v3

    goto :goto_1

    :cond_3
    const/4 v3, 0x1

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/high16 v0, 0x430e0000    # 142.0f

    aput v0, v4, v5

    aput v13, v4, v3

    goto :goto_1

    :cond_4
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/high16 v0, 0x43700000    # 240.0f

    aput v0, v4, v5

    aput v19, v4, v3

    goto :goto_1

    :cond_5
    aput v18, v4, v5

    aput v13, v4, v3

    goto :goto_1

    :cond_6
    const/4 v3, 0x1

    :goto_0
    const/high16 v0, 0x43830000    # 262.0f

    aput v0, v4, v5

    aput v16, v4, v3

    :goto_1
    invoke-static {v1, v4}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v0

    return v0

    :cond_7
    cmpg-float v19, v8, v13

    if-gtz v19, :cond_8

    return v0

    :cond_8
    const/high16 v19, 0x43340000    # 180.0f

    cmpl-float v19, v6, v19

    if-ltz v19, :cond_9

    cmpg-float v6, v6, v17

    if-gtz v6, :cond_9

    const/4 v6, 0x1

    goto :goto_2

    :cond_9
    move v6, v5

    :goto_2
    if-nez v6, :cond_a

    return v0

    :cond_a
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    aput v18, v4, v5

    const v0, 0x3d4ccccd    # 0.05f

    invoke-static {v8, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x1

    aput v0, v4, v2

    const v0, 0x3ee66666    # 0.45f

    if-eqz p2, :cond_b

    cmpl-float v2, v8, v0

    if-lez v2, :cond_b

    const v2, 0x3f428f5c    # 0.76f

    invoke-static {v2, v10}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v3, 0x3f666666    # 0.9f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v3, 0x2

    aput v2, v4, v3

    :cond_b
    if-nez p2, :cond_c

    cmpl-float v2, v8, v0

    if-lez v2, :cond_c

    mul-float/2addr v10, v0

    invoke-static {v13, v10}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v9, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x2

    aput v0, v4, v2

    :cond_c
    invoke-static {v1, v4}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v0

    return v0

    :cond_d
    const-string v6, "pixel"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const v7, 0x3f266666    # 0.65f

    if-eqz v6, :cond_e

    nop

    const/high16 v11, 0x42980000    # 76.0f

    goto/16 :goto_3

    :cond_e
    const-string v6, "blossom"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_f

    nop

    const/high16 v11, 0x40800000    # 4.0f

    const v7, 0x3ed70a3d    # 0.42f

    goto :goto_3

    :cond_f
    invoke-virtual {v14, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_10

    nop

    goto :goto_3

    :cond_10
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_11

    nop

    const/high16 v11, 0x431c0000    # 156.0f

    const v7, 0x3f147ae1    # 0.58f

    goto :goto_3

    :cond_11
    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_12

    nop

    const/high16 v11, 0x43800000    # 256.0f

    const v7, 0x3f051eb8    # 0.52f

    goto :goto_3

    :cond_12
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    nop

    const/high16 v11, 0x43840000    # 264.0f

    const v7, 0x3f1eb852    # 0.62f

    goto :goto_3

    :cond_13
    const-string v3, "amber"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    nop

    const/high16 v11, 0x42180000    # 38.0f

    const v7, 0x3f2e147b    # 0.68f

    goto :goto_3

    :cond_14
    const-string v3, "custom"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    const/4 v0, 0x3

    new-array v0, v0, [F

    sget v2, Lher/mod/HerTheme;->cachedCustomSeed:I

    invoke-static {v2, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    aget v11, v0, v5

    const v2, 0x3f59999a    # 0.85f

    const/4 v3, 0x1

    aget v0, v0, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v2, 0x3e99999a    # 0.3f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v7

    nop

    :goto_3
    aput v11, v4, v5

    mul-float/2addr v8, v7

    add-float v8, v8, v16

    const v0, 0x3e3851ec    # 0.18f

    invoke-static {v0, v8}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v2, 0x3f51eb85    # 0.82f

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x1

    aput v0, v4, v2

    invoke-static {v1, v4}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v0

    return v0

    :cond_15
    return v0

    :cond_16
    :goto_4
    return v0
.end method

.method public static resolve(Landroid/content/Context;)Lher/mod/HerTheme;
    .locals 3

    invoke-static {p0}, Lher/mod/HerTheme;->getThemePreset(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lher/mod/HerTheme;->resolveIsDark(Landroid/content/Context;)Z

    move-result v1

    invoke-static {p0}, Lher/mod/HerTheme;->isAmoled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-static {p0}, Lher/mod/HerTheme;->getCustomSeed(Landroid/content/Context;)I

    move-result p0

    invoke-static {v0, v1, v2, p0}, Lher/mod/HerTheme;->bySpec(Ljava/lang/String;ZZI)Lher/mod/HerTheme;

    move-result-object p0

    return-object p0
.end method

.method public static resolveIsDark(Landroid/content/Context;)Z
    .locals 4

    invoke-static {p0}, Lher/mod/HerTheme;->getPolarityMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "dark"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_5

    const-string v1, "amoled"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "light"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    if-eqz p0, :cond_4

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit8 v0, v0, 0x30

    const/16 v3, 0x20

    if-ne v0, v3, :cond_2

    return v2

    :cond_2
    const/16 v3, 0x10

    if-ne v0, v3, :cond_3

    return v1

    :catchall_0
    move-exception v0

    :cond_3
    nop

    :try_start_1
    invoke-static {p0}, Lher/mod/ModPrefs;->isDarkMode(Landroid/content/Context;)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return p0

    :catchall_1
    move-exception p0

    :cond_4
    return v2

    :cond_5
    :goto_0
    return v2
.end method

.method public static sageDark()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x1

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "emerald"

    const-string v2, "Sage"

    const v3, -0xefeaef

    const v4, -0xe7e0e7

    const v5, -0xddd4dd

    const v6, -0xe4aed7

    const v7, -0x632b5d

    const v8, -0xfdc6eb

    const v9, -0xd4c7d3

    const v10, -0x1d161e

    const v11, -0x6a5b6a

    const v12, -0x480f41

    const v13, -0xe4aed7

    const v14, -0x1febe5eb

    const v15, 0x449cd4a3

    const v16, -0x47cabeca

    const v17, 0x74141a15

    const v18, 0x5e9cd4a3

    const v19, 0x58ffffff

    const v20, 0x309cd4a3

    const/16 v21, 0x1

    const/16 v22, 0x0

    const v23, -0xe6c7de

    const v24, -0x1d161e

    const v25, -0x6a5b6a

    const v26, -0x632b5d

    const v27, -0xfdc6eb

    const v28, 0x1affffff

    const v29, -0xc4d3ea

    const/16 v30, -0x3e9a

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method

.method public static sageLight()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x0

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "emerald"

    const-string v2, "Sage"

    const v3, -0xb070d

    const/4 v4, -0x1

    const v5, -0x1f1420

    const v6, -0x480f41

    const v7, -0xcb96c1

    const/4 v8, -0x1

    const v9, -0x251727

    const v10, -0xe8e2e8

    const v11, -0xad9eab

    const v12, -0xffdef7

    const v13, -0x480f41

    const v14, -0x15130c15

    const v15, -0x480f41

    const v16, -0x473c303c

    const v17, -0x730b070d

    const v18, 0x4434693f

    const v19, -0x33000001    # -1.3421772E8f

    const v20, 0x3334693f

    const/16 v21, 0x0

    const/16 v22, 0x0

    const v23, -0x480f41

    const v24, -0xe8e2e8

    const v25, -0xad9eab

    const v26, -0xcb96c1

    const/16 v27, -0x1

    const/high16 v28, 0x15000000

    const/16 v29, -0x1a43

    const v30, -0x50a900

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method

.method public static violetDark()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x1

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "violet"

    const-string v2, "Violet"

    const v3, -0xeceee8

    const v4, -0xe2e5dc

    const v5, -0xd7dcce

    const v6, -0xb0c875

    const v7, -0x2f4301

    const v8, -0xc7e18e

    const v9, -0xc6cdb6

    const v10, -0x161b10

    const v11, -0x575f4b

    const v12, -0x152201

    const v13, -0xb0c875

    const v14, -0x1fe7eae2

    const v15, 0x44d0bcff

    const v16, -0x47c2c8b6

    const v17, 0x7418151e

    const v18, 0x5ed0bcff

    const v19, 0x58ffffff

    const v20, 0x30d0bcff

    const/16 v21, 0x1

    const/16 v22, 0x0

    const v23, -0xc9d7a7

    const v24, -0x161b10

    const v25, -0x575f4b

    const v26, -0x2f4301

    const v27, -0xc7e18e

    const v28, 0x1affffff

    const v29, -0xc0d4e6

    const/16 v30, -0x4090

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method

.method public static violetLight()Lher/mod/HerTheme;
    .locals 34

    new-instance v33, Lher/mod/HerTheme;

    move-object/from16 v0, v33

    const/4 v1, 0x0

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatBg(Z)[I

    move-result-object v31

    invoke-static {v1}, Lher/mod/HerTheme;->defaultCatFg(Z)[I

    move-result-object v32

    const-string v1, "violet"

    const-string v2, "Violet"

    const v3, -0x70a04

    const/4 v4, -0x1

    const v5, -0x141b0b

    const v6, -0x162201

    const v7, -0x98af5c

    const/4 v8, -0x1

    const v9, -0x172108

    const v10, -0xe2e4e0

    const v11, -0xa5aa9b

    const v12, -0xddffa3

    const v13, -0x162201

    const v14, -0x150c1007

    const v15, -0x162201

    const v16, -0x47343b2c

    const v17, -0x73070a04

    const v18, 0x446750a4    # 925.26f

    const v19, -0x33000001    # -1.3421772E8f

    const v20, 0x336750a4

    const/16 v21, 0x0

    const/16 v22, 0x0

    const v23, -0x162201

    const v24, -0xe2e4e0

    const v25, -0xa5aa9b

    const v26, -0x98af5c

    const/16 v27, -0x1

    const/high16 v28, 0x15000000

    const/16 v29, -0x1a3e

    const v30, -0x4fa800

    invoke-direct/range {v0 .. v32}, Lher/mod/HerTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIIIIIIIIIIIIIIIIZZIIIIIIII[I[I)V

    return-object v33
.end method


# virtual methods
.method public catBg(I)I
    .locals 2

    iget-object v0, p0, Lher/mod/HerTheme;->categoryBg:[I

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/HerTheme;->categoryBg:[I

    array-length v0, v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lher/mod/HerTheme;->categoryBg:[I

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget-object v1, p0, Lher/mod/HerTheme;->categoryBg:[I

    array-length v1, v1

    rem-int/2addr p1, v1

    aget p1, v0, p1

    return p1

    :cond_1
    :goto_0
    iget p1, p0, Lher/mod/HerTheme;->primaryContainer:I

    return p1
.end method

.method public catFg(I)I
    .locals 2

    iget-object v0, p0, Lher/mod/HerTheme;->categoryFg:[I

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/HerTheme;->categoryFg:[I

    array-length v0, v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lher/mod/HerTheme;->categoryFg:[I

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget-object v1, p0, Lher/mod/HerTheme;->categoryFg:[I

    array-length v1, v1

    rem-int/2addr p1, v1

    aget p1, v0, p1

    return p1

    :cond_1
    :goto_0
    iget p1, p0, Lher/mod/HerTheme;->primaryAccent:I

    return p1
.end method

.method public toLegacyPalette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;
    .locals 12

    new-instance p1, Lher/mod/ModPrefs$Palette;

    iget-boolean v1, p0, Lher/mod/HerTheme;->isDark:Z

    iget v2, p0, Lher/mod/HerTheme;->bgCanvas:I

    iget v3, p0, Lher/mod/HerTheme;->surfaceCard:I

    iget v4, p0, Lher/mod/HerTheme;->surfaceElevated:I

    iget v5, p0, Lher/mod/HerTheme;->primaryAccent:I

    iget v6, p0, Lher/mod/HerTheme;->primaryContainer:I

    iget v7, p0, Lher/mod/HerTheme;->onPrimaryAccent:I

    iget v8, p0, Lher/mod/HerTheme;->textPrimary:I

    iget v9, p0, Lher/mod/HerTheme;->textSecondary:I

    iget v10, p0, Lher/mod/HerTheme;->flameBg:I

    iget v11, p0, Lher/mod/HerTheme;->flameInk:I

    move-object v0, p1

    invoke-direct/range {v0 .. v11}, Lher/mod/ModPrefs$Palette;-><init>(ZIIIIIIIIII)V

    return-object p1
.end method
