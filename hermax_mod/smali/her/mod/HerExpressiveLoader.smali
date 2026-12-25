.class public final Lher/mod/HerExpressiveLoader;
.super Ljava/lang/Object;
.source "HerExpressiveLoader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerExpressiveLoader$LoaderView;,
        Lher/mod/HerExpressiveLoader$MorphDrawable;
    }
.end annotation


# static fields
.field public static final PREF_STYLE:Ljava/lang/String; = "her_loader_style"

.field private static final SHAPES:[[F

.field private static final STEPS:I = 0x48

.field public static final STYLE_NAMES:[Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgetSHAPES()[[F
    .locals 1

    sget-object v0, Lher/mod/HerExpressiveLoader;->SHAPES:[[F

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smeaseBackOut(F)F
    .locals 0

    invoke-static {p0}, Lher/mod/HerExpressiveLoader;->easeBackOut(F)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smstyleCard(Landroid/widget/LinearLayout;Lher/mod/HerTheme;IFZ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lher/mod/HerExpressiveLoader;->styleCard(Landroid/widget/LinearLayout;Lher/mod/HerTheme;IFZ)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 8

    const-string v0, "\u041c\u043e\u0440\u0444\u0438\u043d\u0433"

    const-string v1, "\u041a\u043e\u043d\u0442\u0443\u0440"

    const-string v2, "\u041a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440 M3"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lher/mod/HerExpressiveLoader;->STYLE_NAMES:[Ljava/lang/String;

    const/4 v0, 0x4

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    new-array v2, v0, [F

    fill-array-data v2, :array_1

    new-array v3, v0, [F

    fill-array-data v3, :array_2

    new-array v4, v0, [F

    fill-array-data v4, :array_3

    new-array v5, v0, [F

    fill-array-data v5, :array_4

    new-array v6, v0, [F

    fill-array-data v6, :array_5

    new-array v7, v0, [F

    fill-array-data v7, :array_6

    filled-new-array/range {v1 .. v7}, [[F

    move-result-object v0

    sput-object v0, Lher/mod/HerExpressiveLoader;->SHAPES:[[F

    return-void

    nop

    :array_0
    .array-data 4
        0x40800000    # 4.0f
        0x0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x41100000    # 9.0f
        0x3e051eb8    # 0.13f
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x40800000    # 4.0f
        0x3e2e147b    # 0.17f
        0x0
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x40e00000    # 7.0f
        0x3dd70a3d    # 0.105f
        0x0
        0x0
    .end array-data

    :array_4
    .array-data 4
        0x40800000    # 4.0f
        0x3db851ec    # 0.09f
        0x41000000    # 8.0f
        -0x435c28f6    # -0.02f
    .end array-data

    :array_5
    .array-data 4
        0x41000000    # 8.0f
        0x3deb851f    # 0.115f
        0x0
        0x0
    .end array-data

    :array_6
    .array-data 4
        0x40a00000    # 5.0f
        0x3e051eb8    # 0.13f
        0x0
        0x0
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static easeBackOut(F)F
    .locals 2

    nop

    nop

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v1, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    sub-float/2addr p0, v0

    const v1, 0x4029999a    # 2.65f

    mul-float/2addr v1, p0

    mul-float/2addr v1, p0

    mul-float/2addr v1, p0

    add-float/2addr v1, v0

    const v0, 0x3fd33333    # 1.65f

    mul-float/2addr v0, p0

    mul-float/2addr v0, p0

    add-float/2addr v1, v0

    return v1
.end method

.method public static getStyle(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_loader_style"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x2

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static makeDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 2

    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object p0

    new-instance v0, Lher/mod/HerExpressiveLoader$MorphDrawable;

    iget v1, p0, Lher/mod/HerTheme;->primaryAccent:I

    iget p0, p0, Lher/mod/HerTheme;->primaryContainer:I

    invoke-direct {v0, v1, p0, p1}, Lher/mod/HerExpressiveLoader$MorphDrawable;-><init>(III)V

    return-object v0
.end method

.method public static makeView(Landroid/content/Context;I)Landroid/view/View;
    .locals 1

    invoke-static {p0}, Lher/mod/HerExpressiveLoader;->getStyle(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0, p1, v0}, Lher/mod/HerExpressiveLoader;->makeView(Landroid/content/Context;II)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static makeView(Landroid/content/Context;II)Landroid/view/View;
    .locals 1

    new-instance v0, Lher/mod/HerExpressiveLoader$LoaderView;

    invoke-direct {v0, p0, p2}, Lher/mod/HerExpressiveLoader$LoaderView;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p1, p0, p0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Lher/mod/HerExpressiveLoader$LoaderView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static showSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 18

    move-object/from16 v1, p0

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {v1}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v4

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v6, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v8, 0x2

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v9, 0x1

    invoke-static {v1, v9}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v10

    invoke-static {v1, v4, v9}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v11

    const-string v0, "M3 Expressive \u043b\u043e\u0430\u0434\u0435\u0440"

    const-string v2, "\u041f\u043b\u0430\u0432\u043d\u044b\u0439 \u043c\u043e\u0440\u0444\u0438\u043d\u0433 \u0444\u0438\u0433\u0443\u0440 \u0432 \u0441\u0442\u0438\u043b\u0435 Material 3 Expressive (\u043a\u0440\u0443\u0433 \u2192 \u0432\u0441\u043f\u044b\u0448\u043a\u0430 \u2192 \u043a\u043b\u0435\u0432\u0435\u0440 \u2192 \u043f\u0435\u0447\u0435\u043d\u044c\u043a\u0430 \u2192 \u0446\u0432\u0435\u0442\u043e\u043a)."

    invoke-static {v11, v4, v0, v2}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x11

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v14, 0x3

    new-array v3, v14, [Landroid/widget/LinearLayout;

    invoke-static {v1}, Lher/mod/HerExpressiveLoader;->getStyle(Landroid/content/Context;)I

    move-result v15

    move v2, v13

    :goto_0
    if-ge v2, v14, :cond_3

    nop

    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v16, 0x41000000    # 8.0f

    mul-float v16, v16, v6

    const/high16 v17, 0x41600000    # 14.0f

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v0

    mul-float v17, v17, v6

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v13

    const/high16 v17, 0x41400000    # 12.0f

    mul-float v17, v17, v6

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v14, v0, v8, v13, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-ne v2, v15, :cond_1

    move v0, v9

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    invoke-static {v14, v4, v5, v6, v0}, Lher/mod/HerExpressiveLoader;->styleCard(Landroid/widget/LinearLayout;Lher/mod/HerTheme;IFZ)V

    const/16 v0, 0x30

    invoke-static {v1, v0, v2}, Lher/mod/HerExpressiveLoader;->makeView(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42400000    # 48.0f

    mul-float/2addr v8, v6

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-direct {v7, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sget-object v7, Lher/mod/HerExpressiveLoader;->STYLE_NAMES:[Ljava/lang/String;

    aget-object v7, v7, v2

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41380000    # 11.5f

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget v7, v4, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v13

    iput v13, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v14, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v14}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v0, Lher/mod/HerExpressiveLoader$1;

    move-object/from16 v7, p1

    invoke-direct/range {v0 .. v7}, Lher/mod/HerExpressiveLoader$1;-><init>(Landroid/app/Activity;I[Landroid/widget/LinearLayout;Lher/mod/HerTheme;IFLjava/lang/Runnable;)V

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    invoke-direct {v0, v13, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v7, 0x2

    if-ge v2, v7, :cond_2

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    :cond_2
    aput-object v14, v3, v2

    invoke-virtual {v12, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    move v8, v7

    const/4 v14, 0x3

    goto/16 :goto_0

    :cond_3
    const/4 v8, -0x2

    const/high16 v17, 0x41600000    # 14.0f

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    mul-float v6, v6, v17

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v11, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lher/mod/HerExpressiveLoader$2;

    invoke-direct {v0, v10}, Lher/mod/HerExpressiveLoader$2;-><init>(Landroid/app/Dialog;)V

    const-string v2, "\u0413\u043e\u0442\u043e\u0432\u043e"

    invoke-static {v1, v4, v2, v9, v0}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v11}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    invoke-static {v10, v11, v9}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_4
    :goto_2
    return-void
.end method

.method private static styleCard(Landroid/widget/LinearLayout;Lher/mod/HerTheme;IFZ)V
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
    const/high16 p4, 0x41a00000    # 20.0f

    mul-float/2addr p3, p4

    invoke-static {v0, v1, p1, p2, p3}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
