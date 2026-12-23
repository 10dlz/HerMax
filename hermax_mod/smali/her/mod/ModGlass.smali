.class public final Lher/mod/ModGlass;
.super Ljava/lang/Object;
.source "ModGlass.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/ModGlass$DockController;,
        Lher/mod/ModGlass$BubbleShaderCache;,
        Lher/mod/ModGlass$Api33LiquidGlass;
    }
.end annotation


# static fields
.field private static final BUBBLE_CACHE:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/graphics/drawable/Drawable;",
            "Lher/mod/ModGlass$BubbleShaderCache;",
            ">;"
        }
    .end annotation
.end field

.field private static final DOCK_HEIGHT_DP:F = 64.0f

.field private static final ID_TAB_ICON:I = 0x7f09042d

.field private static final ID_TAB_LABEL:I = 0x7f09042e

.field public static final KEY_HIDE_CALLS_TAB:Ljava/lang/String; = "hide_calls_tab"

.field public static final KEY_HIDE_CONTACTS_TAB:Ljava/lang/String; = "hide_contacts_tab"

.field private static final RUNWAY_H_DP:F = 9.0f

.field private static final RUNWAY_V_DP:F = 11.0f

.field private static final SCREEN_MARGIN_H_DP:F = 10.0f

.field private static final TAG_CHAT_HEADER_STYLED:I = 0x7f610082

.field private static final TAG_CHAT_INPUT_STYLED:I = 0x7f610081

.field private static final TAG_DOCK_CTRL:I = 0x7f610032

.field private static final TAG_LAST_SEL:I = 0x7f610031

.field private static final TAG_LAST_STYLE:I = 0x7f610011

.field private static final TAG_OUTLINE:I = 0x7f610010

.field private static volatile cachedSuperDispatchDraw:Ljava/lang/reflect/Method;

.field private static volatile cachedY51Refresh:Ljava/lang/reflect/Method;


# direct methods
.method static bridge synthetic -$$Nest$smapplyChatInputCapsuleNow(Landroid/view/View;)V
    .locals 0

    invoke-static {p0}, Lher/mod/ModGlass;->applyChatInputCapsuleNow(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smblendColor(IIF)I
    .locals 0

    invoke-static {p0, p1, p2}, Lher/mod/ModGlass;->blendColor(IIF)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smclipOutPathCompat(Landroid/graphics/Canvas;Landroid/graphics/Path;)V
    .locals 0

    invoke-static {p0, p1}, Lher/mod/ModGlass;->clipOutPathCompat(Landroid/graphics/Canvas;Landroid/graphics/Path;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdisableParentClipping(Landroid/view/View;)V
    .locals 0

    invoke-static {p0}, Lher/mod/ModGlass;->disableParentClipping(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sminvokeSuperDispatchDraw(Landroid/view/View;Landroid/graphics/Canvas;)V
    .locals 0

    invoke-static {p0, p1}, Lher/mod/ModGlass;->invokeSuperDispatchDraw(Landroid/view/View;Landroid/graphics/Canvas;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sminvokeTabRefresh(Landroid/view/View;)V
    .locals 0

    invoke-static {p0}, Lher/mod/ModGlass;->invokeTabRefresh(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smnormalizeDockChildrenLayout(Landroid/view/ViewGroup;F)V
    .locals 0

    invoke-static {p0, p1}, Lher/mod/ModGlass;->normalizeDockChildrenLayout(Landroid/view/ViewGroup;F)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lher/mod/ModGlass;->BUBBLE_CACHE:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyChatInputCapsuleNow(Landroid/view/View;)V
    .locals 9

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_4

    const-string v1, "chat_liquid_input"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_0

    :cond_1
    invoke-static {v0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p0}, Lher/mod/ModGlass;->disableParentClipping(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    instance-of v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v4, :cond_3

    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v6, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-ne v6, v4, :cond_2

    iget v6, v3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-ne v6, v4, :cond_2

    iget v6, v3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-ge v6, v5, :cond_3

    :cond_2
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iget v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {p0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    const/high16 v3, 0x41d00000    # 26.0f

    mul-float/2addr v3, v0

    new-array v4, v2, [F

    const/4 v5, 0x0

    const/4 v6, 0x0

    aput v6, v4, v5

    new-instance v7, Lher/mod/HerMotion$Spring;

    invoke-direct {v7, v6}, Lher/mod/HerMotion$Spring;-><init>(F)V

    const/high16 v6, 0x43d20000    # 420.0f

    const v8, 0x3f3851ec    # 0.72f

    invoke-virtual {v7, v6, v8}, Lher/mod/HerMotion$Spring;->configure(FF)Lher/mod/HerMotion$Spring;

    move-result-object v6

    new-instance v7, Lher/mod/ModGlass$2;

    invoke-direct {v7, v0, v3, v1, v4}, Lher/mod/ModGlass$2;-><init>(FFLher/mod/HerTheme;[F)V

    new-instance v1, Lher/mod/ModGlass$3;

    invoke-direct {v1, v4, v7}, Lher/mod/ModGlass$3;-><init>([FLandroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v1}, Lher/mod/HerMotion$Spring;->setListener(Lher/mod/HerMotion$SpringUpdateListener;)Lher/mod/HerMotion$Spring;

    invoke-virtual {p0, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41100000    # 9.0f

    mul-float/2addr v0, v1

    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V

    new-instance v0, Lher/mod/ModGlass$4;

    invoke-direct {v0, v3}, Lher/mod/ModGlass$4;-><init>(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setClipToOutline(Z)V

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0, v6, v5}, Lher/mod/ModGlass;->clearOpaqueInputChildren(Landroid/view/ViewGroup;Lher/mod/HerMotion$Spring;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_4
    :goto_0
    return-void

    :catchall_0
    move-exception p0

    :cond_5
    :goto_1
    nop

    return-void
.end method

.method private static applyTabsVisibility(Landroid/view/View;)V
    .locals 16

    move-object/from16 v0, p0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "hide_calls_tab"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    const-string v4, "hide_contacts_tab"

    invoke-static {v1, v4, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v2, :cond_1

    if-nez v1, :cond_1

    return-void

    :cond_1
    move-object v4, v0

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    nop

    nop

    move v6, v3

    move v7, v6

    move v8, v7

    :goto_0
    if-ge v6, v5, :cond_c

    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    if-nez v9, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {v9}, Lher/mod/ModGlass;->collectLabels(Landroid/view/View;)Ljava/util/List;

    move-result-object v10

    nop

    nop

    move v11, v3

    move v12, v11

    move v13, v12

    :goto_1
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v14

    const/4 v15, 0x1

    if-ge v11, v14, :cond_7

    invoke-interface {v10, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v14, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v14, "\u0437\u0432\u043e\u043d\u043a"

    invoke-virtual {v3, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_3

    const-string v14, "call"

    invoke-virtual {v3, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_4

    :cond_3
    move v12, v15

    :cond_4
    const-string v14, "\u043a\u043e\u043d\u0442\u0430\u043a\u0442"

    invoke-virtual {v3, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_5

    const-string v14, "contact"

    invoke-virtual {v3, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    :cond_5
    move v13, v15

    :cond_6
    add-int/lit8 v11, v11, 0x1

    const/4 v3, 0x0

    goto :goto_1

    :cond_7
    if-eqz v2, :cond_8

    if-nez v12, :cond_9

    :cond_8
    if-eqz v1, :cond_a

    if-eqz v13, :cond_a

    :cond_9
    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/16 v10, 0x8

    if-eq v3, v10, :cond_b

    invoke-virtual {v9, v10}, Landroid/view/View;->setVisibility(I)V

    move v7, v15

    goto :goto_2

    :cond_a
    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_b

    add-int/lit8 v8, v8, 0x1

    :cond_b
    :goto_2
    add-int/lit8 v6, v6, 0x1

    const/4 v3, 0x0

    goto :goto_0

    :cond_c
    if-eqz v7, :cond_d

    instance-of v1, v0, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_d

    if-lez v8, :cond_d

    check-cast v0, Landroid/widget/LinearLayout;

    int-to-float v1, v8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    :cond_d
    return-void
.end method

.method private static blendColor(IIF)I
    .locals 5

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, p2

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    int-to-float v3, v3

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v3, p0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v0, v1, v2, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static bubbleStyleName(I)Ljava/lang/String;
    .locals 0

    packed-switch p0, :pswitch_data_0

    const-string p0, "\u041a\u043b\u0430\u0441\u0441\u0438\u0447\u0435\u0441\u043a\u0438\u0439"

    return-object p0

    :pswitch_0
    const-string p0, "Liquid Glass"

    return-object p0

    :pswitch_1
    const-string p0, "Aurora \u0413\u0440\u0430\u0434\u0438\u0435\u043d\u0442"

    return-object p0

    :pswitch_2
    const-string p0, "Expressive Tonal"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static buildBubbleShaders(Lher/mod/HerTheme;Landroid/graphics/Rect;IZLher/mod/ModGlass$BubbleShaderCache;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p4

    const/4 v4, 0x0

    iput-object v4, v3, Lher/mod/ModGlass$BubbleShaderCache;->rimShader:Landroid/graphics/Shader;

    const v4, 0x3e3851ec    # 0.18f

    const/4 v5, -0x1

    const/4 v6, 0x1

    if-ne v2, v6, :cond_5

    if-eqz p3, :cond_1

    iget v2, v0, Lher/mod/HerTheme;->primaryAccent:I

    iget-boolean v6, v0, Lher/mod/HerTheme;->isDark:Z

    if-eqz v6, :cond_0

    const v6, 0x3da3d70a    # 0.08f

    goto :goto_0

    :cond_0
    const v6, 0x3d23d70a    # 0.04f

    :goto_0
    invoke-static {v2, v5, v6}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v2

    move v10, v2

    goto :goto_1

    :cond_1
    iget v2, v0, Lher/mod/HerTheme;->surfaceElevated:I

    move v10, v2

    :goto_1
    if-eqz p3, :cond_3

    iget v2, v0, Lher/mod/HerTheme;->primaryAccent:I

    iget v5, v0, Lher/mod/HerTheme;->primaryContainer:I

    iget-boolean v6, v0, Lher/mod/HerTheme;->isDark:Z

    if-eqz v6, :cond_2

    const v4, 0x3eae147b    # 0.34f

    :cond_2
    invoke-static {v2, v5, v4}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v2

    move v11, v2

    goto :goto_2

    :cond_3
    iget v2, v0, Lher/mod/HerTheme;->surfaceCard:I

    move v11, v2

    :goto_2
    new-instance v5, Landroid/graphics/LinearGradient;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    int-to-float v6, v2

    iget v2, v1, Landroid/graphics/Rect;->top:I

    int-to-float v7, v2

    iget v2, v1, Landroid/graphics/Rect;->right:I

    int-to-float v8, v2

    iget v2, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v9, v2

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v5, v3, Lher/mod/ModGlass$BubbleShaderCache;->fillShader:Landroid/graphics/Shader;

    if-nez p3, :cond_4

    new-instance v6, Landroid/graphics/LinearGradient;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    int-to-float v7, v2

    iget v2, v1, Landroid/graphics/Rect;->top:I

    int-to-float v8, v2

    iget v2, v1, Landroid/graphics/Rect;->left:I

    int-to-float v9, v2

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v10, v1

    iget v11, v0, Lher/mod/HerTheme;->strokeSubtle:I

    const v12, 0x10ffffff

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v6, v3, Lher/mod/ModGlass$BubbleShaderCache;->rimShader:Landroid/graphics/Shader;

    :cond_4
    goto/16 :goto_8

    :cond_5
    const/4 v7, 0x2

    const/4 v8, 0x3

    if-ne v2, v7, :cond_7

    if-eqz p3, :cond_6

    new-array v2, v8, [F

    iget v4, v0, Lher/mod/HerTheme;->primaryAccent:I

    const/high16 v9, -0x1000000

    or-int/2addr v4, v9

    invoke-static {v4, v2}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 v4, 0x0

    aget v9, v2, v4

    const/high16 v10, 0x42180000    # 38.0f

    add-float/2addr v9, v10

    const/high16 v10, 0x43b40000    # 360.0f

    rem-float/2addr v9, v10

    aget v10, v2, v6

    const v11, 0x3f8a3d71    # 1.08f

    mul-float/2addr v10, v11

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v10}, Ljava/lang/Math;->min(FF)F

    move-result v10

    aget v2, v2, v7

    const v11, 0x3f6b851f    # 0.92f

    mul-float/2addr v2, v11

    const v11, 0x3eb33333    # 0.35f

    invoke-static {v11, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    new-array v11, v8, [F

    aput v9, v11, v4

    aput v10, v11, v6

    aput v2, v11, v7

    iget v2, v0, Lher/mod/HerTheme;->primaryAccent:I

    const/16 v4, 0xff

    invoke-static {v4, v11}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v4

    iget v0, v0, Lher/mod/HerTheme;->primaryAccent:I

    const v6, 0x3e23d70a    # 0.16f

    invoke-static {v0, v5, v6}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v0

    new-instance v9, Landroid/graphics/LinearGradient;

    iget v5, v1, Landroid/graphics/Rect;->left:I

    int-to-float v10, v5

    iget v5, v1, Landroid/graphics/Rect;->top:I

    int-to-float v11, v5

    iget v5, v1, Landroid/graphics/Rect;->right:I

    int-to-float v12, v5

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v13, v1

    filled-new-array {v0, v2, v4}, [I

    move-result-object v14

    new-array v15, v8, [F

    fill-array-data v15, :array_0

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v9, v3, Lher/mod/ModGlass$BubbleShaderCache;->fillShader:Landroid/graphics/Shader;

    goto/16 :goto_8

    :cond_6
    iget v2, v0, Lher/mod/HerTheme;->surfaceElevated:I

    iget v4, v0, Lher/mod/HerTheme;->primaryContainer:I

    const v5, 0x3e0f5c29    # 0.14f

    invoke-static {v2, v4, v5}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v11

    iget v12, v0, Lher/mod/HerTheme;->surfaceCard:I

    new-instance v6, Landroid/graphics/LinearGradient;

    iget v0, v1, Landroid/graphics/Rect;->left:I

    int-to-float v7, v0

    iget v0, v1, Landroid/graphics/Rect;->top:I

    int-to-float v8, v0

    iget v0, v1, Landroid/graphics/Rect;->right:I

    int-to-float v9, v0

    iget v0, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v10, v0

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v6, v3, Lher/mod/ModGlass$BubbleShaderCache;->fillShader:Landroid/graphics/Shader;

    goto/16 :goto_8

    :cond_7
    iget-boolean v2, v0, Lher/mod/HerTheme;->isDark:Z

    if-eqz v2, :cond_8

    const/16 v2, 0xc4

    goto :goto_3

    :cond_8
    const/16 v2, 0xdc

    :goto_3
    if-eqz p3, :cond_9

    iget v6, v0, Lher/mod/HerTheme;->primaryAccent:I

    invoke-static {v6, v5, v4}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v4

    invoke-static {v4, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v4

    move v14, v4

    goto :goto_4

    :cond_9
    iget v4, v0, Lher/mod/HerTheme;->surfaceElevated:I

    invoke-static {v4, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v4

    move v14, v4

    :goto_4
    if-eqz p3, :cond_a

    iget v4, v0, Lher/mod/HerTheme;->primaryAccent:I

    iget v5, v0, Lher/mod/HerTheme;->surfaceCard:I

    const v6, 0x3e8f5c29    # 0.28f

    invoke-static {v4, v5, v6}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v4

    const/16 v5, 0xf2

    add-int/lit8 v2, v2, 0x12

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v4, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v2

    move v15, v2

    goto :goto_5

    :cond_a
    iget v4, v0, Lher/mod/HerTheme;->surfaceCard:I

    const/16 v5, 0xf4

    add-int/lit8 v2, v2, 0x12

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v4, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v2

    move v15, v2

    :goto_5
    new-instance v9, Landroid/graphics/LinearGradient;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    int-to-float v10, v2

    iget v2, v1, Landroid/graphics/Rect;->top:I

    int-to-float v11, v2

    iget v2, v1, Landroid/graphics/Rect;->right:I

    int-to-float v12, v2

    iget v2, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v13, v2

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v9, v3, Lher/mod/ModGlass$BubbleShaderCache;->fillShader:Landroid/graphics/Shader;

    if-eqz p3, :cond_b

    const v2, 0x7affffff

    goto :goto_6

    :cond_b
    iget-boolean v2, v0, Lher/mod/HerTheme;->isDark:Z

    if-eqz v2, :cond_c

    const v2, 0x44ffffff    # 2047.9999f

    goto :goto_6

    :cond_c
    const v2, -0x77000001

    :goto_6
    iget v4, v0, Lher/mod/HerTheme;->primaryAccent:I

    const/16 v5, 0x4c

    invoke-static {v4, v5}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v4

    if-eqz p3, :cond_d

    const v0, 0x26ffffff

    goto :goto_7

    :cond_d
    iget v0, v0, Lher/mod/HerTheme;->strokeSubtle:I

    :goto_7
    new-instance v9, Landroid/graphics/LinearGradient;

    iget v5, v1, Landroid/graphics/Rect;->left:I

    int-to-float v10, v5

    iget v5, v1, Landroid/graphics/Rect;->top:I

    int-to-float v11, v5

    iget v5, v1, Landroid/graphics/Rect;->right:I

    int-to-float v12, v5

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v13, v1

    filled-new-array {v2, v4, v0}, [I

    move-result-object v14

    new-array v15, v8, [F

    fill-array-data v15, :array_1

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v9, v3, Lher/mod/ModGlass$BubbleShaderCache;->rimShader:Landroid/graphics/Shader;

    :goto_8
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f051eb8    # 0.52f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static clearOpaqueInputChildren(Landroid/view/ViewGroup;Lher/mod/HerMotion$Spring;I)V
    .locals 5

    if-eqz p0, :cond_6

    const/4 v0, 0x4

    if-le p2, v0, :cond_0

    goto :goto_3

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_5

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_2

    :cond_1
    const/4 v3, 0x1

    if-gt p2, v3, :cond_2

    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    instance-of v3, v3, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v3, :cond_2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    instance-of v3, v2, Landroid/widget/EditText;

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Landroid/view/View;->getOnFocusChangeListener()Landroid/view/View$OnFocusChangeListener;

    move-result-object v3

    new-instance v4, Lher/mod/ModGlass$5;

    invoke-direct {v4, p1, v3}, Lher/mod/ModGlass$5;-><init>(Lher/mod/HerMotion$Spring;Landroid/view/View$OnFocusChangeListener;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    goto :goto_1

    :cond_3
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_4

    check-cast v2, Landroid/view/ViewGroup;

    add-int/lit8 v3, p2, 0x1

    invoke-static {v2, p1, v3}, Lher/mod/ModGlass;->clearOpaqueInputChildren(Landroid/view/ViewGroup;Lher/mod/HerMotion$Spring;I)V

    goto :goto_2

    :cond_4
    :goto_1
    nop

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-void

    :cond_6
    :goto_3
    return-void
.end method

.method private static clipOutPathCompat(Landroid/graphics/Canvas;Landroid/graphics/Path;)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    invoke-virtual {p0, p1}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    goto :goto_0

    :cond_0
    sget-object v0, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {p0, p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z

    :goto_0
    return-void
.end method

.method private static collectLabels(Landroid/view/View;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_3

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_0
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_4

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v4, v3, Landroid/widget/TextView;

    if-eqz v4, :cond_1

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_2

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_2

    invoke-static {v3}, Lher/mod/ModGlass;->collectLabels(Landroid/view/View;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_2

    :cond_2
    :goto_1
    nop

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_3
    nop

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    return-object v0
.end method

.method private static disableParentClipping(Landroid/view/View;)V
    .locals 3

    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    move v0, v1

    :goto_0
    const/4 v2, 0x3

    if-ge v0, v2, :cond_1

    instance-of v2, p0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static dispatchDrawBottomBar(Landroid/view/View;Landroid/graphics/Canvas;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const v1, 0x7f610032

    :try_start_0
    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Lher/mod/ModGlass$DockController;

    if-nez v1, :cond_1

    return v0

    :cond_1
    check-cast p0, Lher/mod/ModGlass$DockController;

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->isActive()Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    :cond_2
    invoke-virtual {p0, p1}, Lher/mod/ModGlass$DockController;->dispatchDraw(Landroid/graphics/Canvas;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    return v0

    :cond_3
    :goto_0
    return v0
.end method

.method public static drawCustomBubble(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;ZI)Z
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    const/4 v4, 0x0

    if-eqz v0, :cond_9

    if-eqz p1, :cond_9

    if-eqz p2, :cond_9

    if-nez v1, :cond_0

    goto/16 :goto_1

    :cond_0
    :try_start_0
    sget-object v5, Lher/mod/Boot;->app:Landroid/app/Application;

    if-nez v5, :cond_1

    return v4

    :cond_1
    const-string v6, "bubble_style"

    invoke-static {v5, v6, v4}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    if-gtz v6, :cond_2

    return v4

    :cond_2
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v8

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v9

    if-lez v8, :cond_8

    if-gtz v9, :cond_3

    goto/16 :goto_0

    :cond_3
    invoke-static {v5}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v10

    invoke-static {}, Lher/mod/ModPrefs;->getConfigVersion()I

    move-result v11

    sget-object v12, Lher/mod/ModGlass;->BUBBLE_CACHE:Ljava/util/WeakHashMap;

    monitor-enter v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget-object v13, Lher/mod/ModGlass;->BUBBLE_CACHE:Ljava/util/WeakHashMap;

    invoke-virtual {v13, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lher/mod/ModGlass$BubbleShaderCache;

    const/4 v14, 0x0

    if-nez v13, :cond_4

    new-instance v13, Lher/mod/ModGlass$BubbleShaderCache;

    invoke-direct {v13, v14}, Lher/mod/ModGlass$BubbleShaderCache;-><init>(Lher/mod/ModGlass-IA;)V

    sget-object v15, Lher/mod/ModGlass;->BUBBLE_CACHE:Ljava/util/WeakHashMap;

    invoke-virtual {v15, v0, v13}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    monitor-exit v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object v0, v13, Lher/mod/ModGlass$BubbleShaderCache;->fillShader:Landroid/graphics/Shader;

    if-eqz v0, :cond_5

    iget v0, v13, Lher/mod/ModGlass$BubbleShaderCache;->w:I

    if-ne v0, v8, :cond_5

    iget v0, v13, Lher/mod/ModGlass$BubbleShaderCache;->h:I

    if-ne v0, v9, :cond_5

    iget v0, v13, Lher/mod/ModGlass$BubbleShaderCache;->style:I

    if-ne v0, v6, :cond_5

    iget-boolean v0, v13, Lher/mod/ModGlass$BubbleShaderCache;->outgoing:Z

    if-ne v0, v2, :cond_5

    iget v0, v13, Lher/mod/ModGlass$BubbleShaderCache;->cfgVer:I

    if-eq v0, v11, :cond_6

    :cond_5
    iput v8, v13, Lher/mod/ModGlass$BubbleShaderCache;->w:I

    iput v9, v13, Lher/mod/ModGlass$BubbleShaderCache;->h:I

    iput v6, v13, Lher/mod/ModGlass$BubbleShaderCache;->style:I

    iput-boolean v2, v13, Lher/mod/ModGlass$BubbleShaderCache;->outgoing:Z

    iput v11, v13, Lher/mod/ModGlass$BubbleShaderCache;->cfgVer:I

    invoke-static {v10, v7, v6, v2, v13}, Lher/mod/ModGlass;->buildBubbleShaders(Lher/mod/HerTheme;Landroid/graphics/Rect;IZLher/mod/ModGlass$BubbleShaderCache;)V

    :cond_6
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v13, Lher/mod/ModGlass$BubbleShaderCache;->fillShader:Landroid/graphics/Shader;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual/range {p1 .. p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v0, v13, Lher/mod/ModGlass$BubbleShaderCache;->rimShader:Landroid/graphics/Shader;

    if-eqz v0, :cond_7

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v0, v2

    const v2, 0x3fb33333    # 1.4f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, v13, Lher/mod/ModGlass$BubbleShaderCache;->rimShader:Landroid/graphics/Shader;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/16 v0, 0xff

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual/range {p1 .. p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_7
    const/4 v0, 0x1

    return v0

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v12
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :cond_8
    :goto_0
    return v4

    :catchall_1
    move-exception v0

    return v4

    :cond_9
    :goto_1
    return v4
.end method

.method private static fixDockLabelsRecursively(Landroid/view/ViewGroup;F)V
    .locals 6

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_0

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-static {v3, p1}, Lher/mod/ModGlass;->fixDockLabelsRecursively(Landroid/view/ViewGroup;F)V

    goto :goto_1

    :cond_0
    instance-of v4, v3, Landroid/widget/TextView;

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v4

    const v5, 0x7f09042e

    if-ne v4, v5, :cond_1

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setHorizontallyScrolling(Z)V

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    const/16 v5, 0x9

    if-lt v4, v5, :cond_2

    invoke-virtual {v3}, Landroid/widget/TextView;->getTextSize()F

    move-result v4

    const v5, 0x41233333    # 10.2f

    mul-float/2addr v5, p1

    cmpl-float v4, v4, v5

    if-lez v4, :cond_2

    const v4, 0x411ccccd    # 9.8f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_2

    :cond_1
    :goto_1
    nop

    :cond_2
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private static getOrCreateController(Landroid/view/View;)Lher/mod/ModGlass$DockController;
    .locals 3

    const v0, 0x7f610032

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lher/mod/ModGlass$DockController;

    if-eqz v2, :cond_0

    check-cast v1, Lher/mod/ModGlass$DockController;

    return-object v1

    :cond_0
    new-instance v1, Lher/mod/ModGlass$DockController;

    invoke-direct {v1, p0}, Lher/mod/ModGlass$DockController;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    return-object v1
.end method

.method private static invokeSuperDispatchDraw(Landroid/view/View;Landroid/graphics/Canvas;)V
    .locals 3

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    sget-object v0, Lher/mod/ModGlass;->cachedSuperDispatchDraw:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "superDispatchDraw"

    const-class v2, Landroid/graphics/Canvas;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    sput-object v0, Lher/mod/ModGlass;->cachedSuperDispatchDraw:Ljava/lang/reflect/Method;

    :cond_1
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method private static invokeTabRefresh(Landroid/view/View;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    sget-object v0, Lher/mod/ModGlass;->cachedY51Refresh:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "w"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    sput-object v0, Lher/mod/ModGlass;->cachedY51Refresh:Ljava/lang/reflect/Method;

    :cond_1
    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void
.end method

.method public static measureBottomBarHeight(Landroid/view/View;)I
    .locals 5

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    invoke-static {v1}, Lher/mod/ModPrefs;->getBarStyle(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_2

    return v0

    :cond_2
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41300000    # 11.0f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x41500000    # 13.0f

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    if-ne v4, v3, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    if-ne v4, v2, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    if-ne v4, v3, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    if-eq v4, v2, :cond_4

    :cond_3
    invoke-virtual {p0, v3, v2, v3, v2}, Landroid/view/View;->setPadding(IIII)V

    :cond_4
    instance-of v2, p0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_5

    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0, v1}, Lher/mod/ModGlass;->normalizeDockChildrenLayout(Landroid/view/ViewGroup;F)V

    :cond_5
    const/high16 p0, 0x42ac0000    # 86.0f

    mul-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    return v0
.end method

.method private static normalizeDockChildrenLayout(Landroid/view/ViewGroup;F)V
    .locals 11

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    nop

    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    const v4, 0x3c23d70a    # 0.01f

    if-ge v2, v0, :cond_c

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_b

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    instance-of v7, v6, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v7, :cond_9

    check-cast v6, Landroid/widget/LinearLayout$LayoutParams;

    nop

    iget v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/4 v8, 0x1

    if-eqz v7, :cond_1

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    move v7, v8

    goto :goto_1

    :cond_1
    move v7, v1

    :goto_1
    iget v9, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    if-eqz v9, :cond_2

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    move v7, v8

    :cond_2
    iget v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    if-eqz v9, :cond_3

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    move v7, v8

    :cond_3
    iget v9, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    if-eqz v9, :cond_4

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    move v7, v8

    :cond_4
    iget v9, v6, Landroid/widget/LinearLayout$LayoutParams;->width:I

    if-eqz v9, :cond_5

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->width:I

    move v7, v8

    :cond_5
    iget v9, v6, Landroid/widget/LinearLayout$LayoutParams;->height:I

    const/4 v10, -0x1

    if-eq v9, v10, :cond_6

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->height:I

    move v7, v8

    :cond_6
    iget v9, v6, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/high16 v10, 0x3f800000    # 1.0f

    sub-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpl-float v4, v9, v4

    if-lez v4, :cond_7

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    move v7, v8

    :cond_7
    iget v4, v6, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v9, 0x11

    if-eq v4, v9, :cond_8

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    goto :goto_2

    :cond_8
    move v8, v7

    :goto_2
    if-eqz v8, :cond_9

    invoke-virtual {v5, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_9
    invoke-virtual {v5}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    if-ne v4, p1, :cond_a

    invoke-virtual {v5}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    if-eqz v4, :cond_b

    :cond_a
    invoke-virtual {v5, v1, p1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    :cond_b
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_c
    instance-of p1, p0, Landroid/widget/LinearLayout;

    if-eqz p1, :cond_d

    if-lez v3, :cond_d

    check-cast p0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getWeightSum()F

    move-result p1

    int-to-float v0, v3

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v4

    if-lez p1, :cond_d

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    :cond_d
    return-void
.end method

.method public static onBarDispatchTouch(Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 1

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    const v0, 0x7f610032

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Lher/mod/ModGlass$DockController;

    if-eqz v0, :cond_1

    check-cast p0, Lher/mod/ModGlass$DockController;

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->isActive()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lher/mod/ModGlass$DockController;->handleDispatchTouch(Landroid/view/MotionEvent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public static onBarInterceptTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const v1, 0x7f610032

    :try_start_0
    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Lher/mod/ModGlass$DockController;

    if-eqz v1, :cond_1

    check-cast p0, Lher/mod/ModGlass$DockController;

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->isActive()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, p1}, Lher/mod/ModGlass$DockController;->handleInterceptTouch(Landroid/view/MotionEvent;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    :cond_1
    nop

    return v0

    :cond_2
    :goto_0
    return v0
.end method

.method public static onBarTouchEvent(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const v1, 0x7f610032

    :try_start_0
    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Lher/mod/ModGlass$DockController;

    if-eqz v1, :cond_1

    check-cast p0, Lher/mod/ModGlass$DockController;

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->isActive()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, p1}, Lher/mod/ModGlass$DockController;->handleTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    :cond_1
    nop

    return v0

    :cond_2
    :goto_0
    return v0
.end method

.method public static onSelectionChanged(Landroid/view/View;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f610032

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Lher/mod/ModGlass$DockController;

    if-eqz v0, :cond_1

    check-cast p0, Lher/mod/ModGlass$DockController;

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->isActive()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lher/mod/ModGlass$DockController;->markTabsDirty()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lher/mod/ModGlass$DockController;->syncSelectionFromBar(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    return-void
.end method

.method public static resolveMainBubbleRadius(F)F
    .locals 3

    :try_start_0
    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    if-nez v0, :cond_0

    invoke-static {p0}, Lher/mod/ModTheme;->getBubbleMainRadiusPx(F)F

    move-result p0

    return p0

    :cond_0
    const-string v1, "bubble_radius_dp"

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x6

    if-lt v1, v2, :cond_1

    const/16 v2, 0x1c

    if-gt v1, v2, :cond_1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget p0, v0, Landroid/util/DisplayMetrics;->density:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    mul-float/2addr v1, p0

    return v1

    :catchall_0
    move-exception v0

    :cond_1
    nop

    invoke-static {p0}, Lher/mod/ModTheme;->getBubbleMainRadiusPx(F)F

    move-result p0

    return p0
.end method

.method private static resolveNavBottom(Landroid/view/View;)I
    .locals 2

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    if-eqz p0, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    return p0

    :cond_0
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    :cond_1
    nop

    const/4 p0, 0x0

    return p0
.end method

.method public static resolveSmallBubbleRadius(F)F
    .locals 3

    :try_start_0
    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    if-eqz v0, :cond_0

    const-string v1, "bubble_tails"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    const v0, 0x40266666    # 2.6f

    mul-float/2addr v0, p0

    invoke-static {v0}, Lher/mod/ModGlass;->resolveMainBubbleRadius(F)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception v0

    :cond_0
    nop

    invoke-static {p0}, Lher/mod/ModTheme;->getBubbleSmallRadiusPx(F)F

    move-result p0

    return p0
.end method

.method public static styleBottomBar(Landroid/view/View;)V
    .locals 14

    const-string v0, ":"

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-static {v1}, Lher/mod/ModZoom;->applyToContext(Landroid/content/Context;)V

    invoke-static {v1}, Lher/mod/ModPrefs;->getBarStyle(Landroid/content/Context;)I

    move-result v2

    invoke-static {v1}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v3

    const-string v4, "theme_mode"

    const-string v5, "violet"

    invoke-static {v1, v4, v5}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v5

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p0}, Lher/mod/ModGlass;->resolveNavBottom(Landroid/view/View;)I

    move-result v6

    invoke-static {p0}, Lher/mod/ModGlass;->applyTabsVisibility(Landroid/view/View;)V

    const/4 v7, 0x0

    const v8, 0x7f610011

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    if-eq v2, v9, :cond_a

    const/4 v12, 0x2

    if-ne v2, v12, :cond_2

    goto/16 :goto_0

    :cond_2
    const v0, 0x7f610032

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lher/mod/ModGlass$DockController;

    if-eqz v1, :cond_3

    check-cast v0, Lher/mod/ModGlass$DockController;

    invoke-virtual {v0}, Lher/mod/ModGlass$DockController;->deactivate()V

    :cond_3
    const v0, 0x7f610010

    invoke-virtual {p0, v0, v10}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {p0, v7}, Landroid/view/View;->setElevation(F)V

    sget-object v0, Landroid/view/ViewOutlineProvider;->BACKGROUND:Landroid/view/ViewOutlineProvider;

    invoke-virtual {p0, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    invoke-virtual {p0, v11}, Landroid/view/View;->setClipToOutline(Z)V

    invoke-virtual {p0, v11}, Landroid/view/View;->setMinimumHeight(I)V

    invoke-virtual {p0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p0, v10}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v0

    if-eq v0, v6, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    invoke-virtual {p0, v0, v11, v1, v6}, Landroid/view/View;->setPadding(IIII)V

    :cond_5
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v1, :cond_7

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-nez v1, :cond_6

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-nez v1, :cond_6

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eqz v1, :cond_7

    :cond_6
    iput v11, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v11, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iput v11, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    const-string v0, "default"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    iget v0, v5, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static {v0, v3}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "0:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v8}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    invoke-virtual {p0, v8, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_8
    goto/16 :goto_5

    :cond_9
    invoke-virtual {p0, v8, v10}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    goto/16 :goto_5

    :cond_a
    :goto_0
    invoke-static {p0}, Lher/mod/ModGlass;->disableParentClipping(Landroid/view/View;)V

    invoke-virtual {p0, v11}, Landroid/view/View;->setWillNotDraw(Z)V

    invoke-virtual {p0, v7}, Landroid/view/View;->setElevation(F)V

    invoke-virtual {p0, v10}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    invoke-virtual {p0, v11}, Landroid/view/View;->setClipToOutline(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_b

    invoke-virtual {p0, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_b
    invoke-virtual {p0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_c

    invoke-virtual {p0, v10}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :cond_c
    const/high16 v4, 0x41300000    # 11.0f

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/high16 v10, 0x41500000    # 13.0f

    mul-float/2addr v10, v1

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v12

    if-ne v12, v10, :cond_d

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v12

    if-ne v12, v7, :cond_d

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v12

    if-ne v12, v10, :cond_d

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v12

    if-eq v12, v7, :cond_e

    :cond_d
    invoke-virtual {p0, v10, v7, v10, v7}, Landroid/view/View;->setPadding(IIII)V

    :cond_e
    instance-of v7, p0, Landroid/view/ViewGroup;

    if-eqz v7, :cond_f

    move-object v7, p0

    check-cast v7, Landroid/view/ViewGroup;

    invoke-static {v7, v1}, Lher/mod/ModGlass;->normalizeDockChildrenLayout(Landroid/view/ViewGroup;F)V

    move-object v7, p0

    check-cast v7, Landroid/view/ViewGroup;

    invoke-static {v7, v1}, Lher/mod/ModGlass;->fixDockLabelsRecursively(Landroid/view/ViewGroup;F)V

    :cond_f
    const/high16 v7, 0x42ac0000    # 86.0f

    mul-float/2addr v7, v1

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {p0}, Landroid/view/View;->getMinimumHeight()I

    move-result v10

    if-eq v10, v7, :cond_10

    invoke-virtual {p0, v7}, Landroid/view/View;->setMinimumHeight(I)V

    :cond_10
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    instance-of v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v12, :cond_17

    check-cast v10, Landroid/view/ViewGroup$MarginLayoutParams;

    const/high16 v12, 0x41200000    # 10.0f

    mul-float/2addr v12, v1

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    if-lez v6, :cond_12

    const/high16 v13, 0x42000000    # 32.0f

    mul-float/2addr v13, v1

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    if-le v6, v13, :cond_11

    const/high16 v13, 0x40c00000    # 6.0f

    goto :goto_1

    :cond_11
    const/high16 v13, 0x40000000    # 2.0f

    :goto_1
    mul-float/2addr v13, v1

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v6, v1

    goto :goto_2

    :cond_12
    const/high16 v6, 0x41400000    # 12.0f

    mul-float/2addr v1, v6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v6

    :goto_2
    sub-int/2addr v6, v4

    invoke-static {v11, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    nop

    iget v4, v10, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-eq v4, v12, :cond_13

    iput v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    move v4, v9

    goto :goto_3

    :cond_13
    move v4, v11

    :goto_3
    iget v6, v10, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-eq v6, v12, :cond_14

    iput v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    move v4, v9

    :cond_14
    iget v6, v10, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eq v6, v1, :cond_15

    iput v1, v10, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    move v4, v9

    :cond_15
    iget v1, v10, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    if-lez v1, :cond_16

    iget v1, v10, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    if-eq v1, v7, :cond_16

    iput v7, v10, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    goto :goto_4

    :cond_16
    move v9, v4

    :goto_4
    if-eqz v9, :cond_17

    invoke-virtual {p0, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_17
    invoke-static {p0}, Lher/mod/ModGlass;->getOrCreateController(Landroid/view/View;)Lher/mod/ModGlass$DockController;

    move-result-object v1

    invoke-virtual {v1, v2, v5, v3}, Lher/mod/ModGlass$DockController;->configure(ILher/mod/ModPrefs$Palette;I)V

    iget-boolean v4, v5, Lher/mod/ModPrefs$Palette;->dark:Z

    iget v6, v5, Lher/mod/ModPrefs$Palette;->surface:I

    iget v5, v5, Lher/mod/ModPrefs$Palette;->accent:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v8}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_18

    invoke-virtual {p0, v8, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {v1}, Lher/mod/ModGlass$DockController;->markSurfacesDirty()V

    :cond_18
    invoke-virtual {v1, v11}, Lher/mod/ModGlass$DockController;->syncSelectionFromBar(Z)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception p0

    :goto_5
    nop

    return-void
.end method

.method public static styleChatInputBar(Landroid/view/View;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v1, "chat_liquid_input"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v1, 0x7f610081

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    :cond_3
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance v0, Lher/mod/ModGlass$1;

    invoke-direct {v0, p0}, Lher/mod/ModGlass$1;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void
.end method

.method public static styleChatToolbar(Landroid/view/View;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v1, "chat_liquid_header"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v3, 0x7f610082

    invoke-virtual {p0, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :cond_2
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v3, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    new-instance v2, Lher/mod/ModGlass$6;

    invoke-direct {v2, v0, v1}, Lher/mod/ModGlass$6;-><init>(Landroid/content/Context;F)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_3
    :goto_0
    return-void

    :catchall_0
    move-exception p0

    :goto_1
    nop

    return-void
.end method
