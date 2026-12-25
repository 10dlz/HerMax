.class Lher/mod/HerWallpaper$4;
.super Landroid/graphics/drawable/Drawable;
.source "HerWallpaper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerWallpaper;->buildPresetDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final glow:Landroid/graphics/Paint;

.field private final p:Landroid/graphics/Paint;

.field final synthetic val$mode:I

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(ILher/mod/HerTheme;)V
    .locals 0

    iput p1, p0, Lher/mod/HerWallpaper$4;->val$mode:I

    iput-object p2, p0, Lher/mod/HerWallpaper$4;->val$theme:Lher/mod/HerTheme;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerWallpaper$4;->p:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lher/mod/HerWallpaper$4;->glow:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lher/mod/HerWallpaper$4;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    :cond_0
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v7, v3

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v8, v3

    iget v3, v0, Lher/mod/HerWallpaper$4;->val$mode:I

    const v12, 0x3f0ccccd    # 0.55f

    packed-switch v3, :pswitch_data_0

    :pswitch_0
    iget-object v3, v0, Lher/mod/HerWallpaper$4;->val$theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->bgCanvas:I

    iget-object v4, v0, Lher/mod/HerWallpaper$4;->val$theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->bgCanvas:I

    iget-object v5, v0, Lher/mod/HerWallpaper$4;->val$theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->primaryContainer:I

    iget-object v6, v0, Lher/mod/HerWallpaper$4;->val$theme:Lher/mod/HerTheme;

    iget-boolean v6, v6, Lher/mod/HerTheme;->isDark:Z

    if-eqz v6, :cond_1

    const v6, 0x3ed70a3d    # 0.42f

    goto/16 :goto_0

    :pswitch_1
    nop

    nop

    const v3, -0xebf2ee

    const v4, -0xd7e9e9    # -2.23425E38f

    const v5, -0xe6efeb

    const v6, 0x4dffae52    # 5.36201792E8f

    const v9, 0x3bd86c44

    move/from16 v17, v6

    move/from16 v22, v9

    goto/16 :goto_2

    :pswitch_2
    nop

    nop

    const/4 v6, 0x0

    const/high16 v3, -0x1000000

    move v4, v3

    move v5, v4

    move/from16 v17, v6

    move/from16 v22, v17

    goto/16 :goto_2

    :pswitch_3
    nop

    nop

    const v3, -0xf1e4ea

    const v4, -0xe8ccd8

    const v5, -0xf5edf1

    const v6, 0x3b72d69a

    const v9, 0x22a5d6a7

    move/from16 v17, v6

    move/from16 v22, v9

    goto/16 :goto_2

    :pswitch_4
    nop

    nop

    const v3, -0xd7ecda

    const v4, -0xb8dfc8

    const v5, -0xe7eee2

    const v6, 0x46ff8a65

    const v9, 0x30ffb74d

    move/from16 v17, v6

    move/from16 v22, v9

    goto :goto_2

    :pswitch_5
    nop

    nop

    const v3, -0xf7ebdf

    const v4, -0xecccbe

    const v5, -0xe3e9cb

    const v6, 0x484ce89d

    const v9, 0x3a9d7cff

    move/from16 v17, v6

    move/from16 v22, v9

    goto :goto_2

    :pswitch_6
    nop

    nop

    const v3, -0xf5ebda

    const v4, -0xefdbbe

    const v5, -0xf7f1e4

    const v6, 0x4467c3ff

    const v9, 0x26d0bcff

    move/from16 v17, v6

    move/from16 v22, v9

    goto :goto_2

    :cond_1
    const v6, 0x3f266666    # 0.65f

    :goto_0
    invoke-static {v4, v5, v6}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v4

    iget-object v5, v0, Lher/mod/HerWallpaper$4;->val$theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->bgCanvas:I

    iget-object v6, v0, Lher/mod/HerWallpaper$4;->val$theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->surfaceElevated:I

    invoke-static {v5, v6, v12}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v5

    iget-object v6, v0, Lher/mod/HerWallpaper$4;->val$theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->primaryAccent:I

    const v9, 0xffffff

    and-int/2addr v6, v9

    iget-object v10, v0, Lher/mod/HerWallpaper$4;->val$theme:Lher/mod/HerTheme;

    iget-boolean v10, v10, Lher/mod/HerTheme;->isDark:Z

    if-eqz v10, :cond_2

    const/high16 v10, 0x2a000000

    goto :goto_1

    :cond_2
    const/high16 v10, 0x24000000

    :goto_1
    or-int/2addr v6, v10

    iget-object v10, v0, Lher/mod/HerWallpaper$4;->val$theme:Lher/mod/HerTheme;

    iget v10, v10, Lher/mod/HerTheme;->primaryContainer:I

    and-int/2addr v9, v10

    const/high16 v10, 0x20000000

    or-int/2addr v9, v10

    move/from16 v17, v6

    move/from16 v22, v9

    :goto_2
    iget-object v13, v0, Lher/mod/HerWallpaper$4;->p:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/LinearGradient;

    filled-new-array {v3, v4, v5}, [I

    move-result-object v9

    const/4 v10, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    move-object v4, v6

    const/4 v6, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v13, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, v0, Lher/mod/HerWallpaper$4;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    iget-object v3, v0, Lher/mod/HerWallpaper$4;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    if-eqz v17, :cond_3

    iget-object v3, v0, Lher/mod/HerWallpaper$4;->glow:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/RadialGradient;

    const v5, 0x3e4ccccd    # 0.2f

    mul-float v14, v7, v5

    const v5, 0x3e3851ec    # 0.18f

    mul-float v15, v8, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v5

    mul-float v16, v5, v12

    const/16 v18, 0x0

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v13 .. v19}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, v0, Lher/mod/HerWallpaper$4;->glow:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    iget-object v3, v0, Lher/mod/HerWallpaper$4;->glow:Landroid/graphics/Paint;

    new-instance v18, Landroid/graphics/RadialGradient;

    const v5, 0x3f59999a    # 0.85f

    mul-float v19, v7, v5

    const v5, 0x3f51eb85    # 0.82f

    mul-float v20, v8, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v21, v5, v6

    const/16 v23, 0x0

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v18 .. v24}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v5, v18

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v3, v0, Lher/mod/HerWallpaper$4;->glow:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    iget-object v1, v0, Lher/mod/HerWallpaper$4;->glow:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
