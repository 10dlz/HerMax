.class public final Lher/mod/HerAppIcons;
.super Ljava/lang/Object;
.source "HerAppIcons.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerAppIcons$IconOption;
    }
.end annotation


# static fields
.field public static final OPTIONS:[Lher/mod/HerAppIcons$IconOption;

.field public static final PREF_ICON:Ljava/lang/String; = "her_app_icon_key"


# direct methods
.method static constructor <clinit>()V
    .locals 16

    const/16 v0, 0x8

    new-array v0, v0, [Lher/mod/HerAppIcons$IconOption;

    new-instance v1, Lher/mod/HerAppIcons$IconOption;

    const v6, -0xc1301

    const/4 v7, 0x0

    const-string v2, "default"

    const-string v3, "\u0424\u0438\u043e\u043b\u0435\u0442"

    const-string v4, "her.mod.LauncherDefault"

    const v5, -0xb2d075

    invoke-direct/range {v1 .. v7}, Lher/mod/HerAppIcons$IconOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v3, Lher/mod/HerAppIcons$IconOption;

    const v8, -0x2f4301

    const/4 v9, 0x0

    const-string v4, "amoled"

    const-string v5, "AMOLED"

    const-string v6, "her.mod.LauncherAmoled"

    const v7, -0xf5f4f2

    invoke-direct/range {v3 .. v9}, Lher/mod/HerAppIcons$IconOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V

    const/4 v1, 0x1

    aput-object v3, v0, v1

    new-instance v4, Lher/mod/HerAppIcons$IconOption;

    const v9, -0x341695

    const/4 v10, 0x0

    const-string v5, "lime"

    const-string v6, "Pixel"

    const-string v7, "her.mod.LauncherLime"

    const v8, -0xe2d7ee

    invoke-direct/range {v4 .. v10}, Lher/mod/HerAppIcons$IconOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V

    const/4 v1, 0x2

    aput-object v4, v0, v1

    new-instance v5, Lher/mod/HerAppIcons$IconOption;

    const v10, -0x652f01

    const/4 v11, 0x0

    const-string v6, "ocean"

    const-string v7, "\u041e\u043a\u0435\u0430\u043d"

    const-string v8, "her.mod.LauncherOcean"

    const v9, -0xf3c9ac

    invoke-direct/range {v5 .. v11}, Lher/mod/HerAppIcons$IconOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V

    const/4 v1, 0x3

    aput-object v5, v0, v1

    new-instance v6, Lher/mod/HerAppIcons$IconOption;

    const/16 v11, -0x3b26

    const/4 v12, 0x0

    const-string v7, "blossom"

    const-string v8, "\u0411\u043b\u043e\u0441\u0441\u043e\u043c"

    const-string v9, "her.mod.LauncherBlossom"

    const v10, -0xb5e6cf

    invoke-direct/range {v6 .. v12}, Lher/mod/HerAppIcons$IconOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V

    const/4 v1, 0x4

    aput-object v6, v0, v1

    new-instance v7, Lher/mod/HerAppIcons$IconOption;

    const v12, -0x190b01

    const/4 v13, 0x0

    const-string v8, "winter"

    const-string v9, "\u0417\u0438\u043c\u0430"

    const-string v10, "her.mod.LauncherWinter"

    const v11, -0xf2dac1

    invoke-direct/range {v7 .. v13}, Lher/mod/HerAppIcons$IconOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V

    const/4 v1, 0x5

    aput-object v7, v0, v1

    new-instance v8, Lher/mod/HerAppIcons$IconOption;

    const v13, -0xd0d09

    const/4 v14, 0x0

    const-string v9, "mono"

    const-string v10, "\u041c\u043e\u043d\u043e"

    const-string v11, "her.mod.LauncherMono"

    const v12, -0xe1e1dc

    invoke-direct/range {v8 .. v14}, Lher/mod/HerAppIcons$IconOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V

    const/4 v1, 0x6

    aput-object v8, v0, v1

    new-instance v9, Lher/mod/HerAppIcons$IconOption;

    const v14, -0xa3695

    const/4 v15, 0x1

    const-string v10, "gold"

    const-string v11, "\u0417\u043e\u043b\u043e\u0442\u043e"

    const-string v12, "her.mod.LauncherGold"

    const v13, -0xd5e2fa

    invoke-direct/range {v9 .. v15}, Lher/mod/HerAppIcons$IconOption;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V

    const/4 v1, 0x7

    aput-object v9, v0, v1

    sput-object v0, Lher/mod/HerAppIcons;->OPTIONS:[Lher/mod/HerAppIcons$IconOption;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyIcon(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 10

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    nop

    sget-object v1, Lher/mod/HerAppIcons;->OPTIONS:[Lher/mod/HerAppIcons$IconOption;

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    iget-object v5, v4, Lher/mod/HerAppIcons$IconOption;->key:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_1
    if-nez v4, :cond_3

    return v0

    :cond_3
    iget-boolean p1, v4, Lher/mod/HerAppIcons$IconOption;->vipOnly:Z

    const/4 v1, 0x1

    if-eqz p1, :cond_4

    invoke-static {p0}, Lher/mod/HerBadgePerks;->hasVipCosmetics(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "\u0417\u043e\u043b\u043e\u0442\u0430\u044f \u0438\u043a\u043e\u043d\u043a\u0430 \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442\u0441\u044f \u0441\u043e \u0437\u043d\u0430\u0447\u043a\u043e\u043c VIP, \u0421\u0430\u043f\u043f\u043e\u0440\u0442\u0435\u0440 \u0438\u043b\u0438 \u0421\u043e\u0437\u0434\u0430\u0442\u0435\u043b\u044c"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v0

    :cond_4
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/content/ComponentName;

    iget-object v5, v4, Lher/mod/HerAppIcons$IconOption;->aliasName:Ljava/lang/String;

    invoke-direct {v3, v2, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v3, v1, v1}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    sget-object v3, Lher/mod/HerAppIcons;->OPTIONS:[Lher/mod/HerAppIcons$IconOption;

    array-length v5, v3

    move v6, v0

    :goto_2
    if-ge v6, v5, :cond_6

    aget-object v7, v3, v6

    iget-object v8, v7, Lher/mod/HerAppIcons$IconOption;->key:Ljava/lang/String;

    iget-object v9, v4, Lher/mod/HerAppIcons$IconOption;->key:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_3

    :cond_5
    new-instance v8, Landroid/content/ComponentName;

    iget-object v7, v7, Lher/mod/HerAppIcons$IconOption;->aliasName:Ljava/lang/String;

    invoke-direct {v8, v2, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x2

    invoke-virtual {p1, v8, v7, v1}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_6
    const-string p1, "her_app_icon_key"

    iget-object v2, v4, Lher/mod/HerAppIcons$IconOption;->key:Ljava/lang/String;

    invoke-static {p0, p1, v2}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v4, Lher/mod/HerAppIcons$IconOption;->label:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0418\u043a\u043e\u043d\u043a\u0430 \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0430 \u043d\u0430 \u00ab"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "\u00bb \u2014 \u043e\u0431\u043d\u043e\u0432\u0438\u0442\u0441\u044f \u043d\u0430 \u0440\u0430\u0431\u043e\u0447\u0435\u043c \u0441\u0442\u043e\u043b\u0435 \u0447\u0435\u0440\u0435\u0437 \u043f\u0430\u0440\u0443 \u0441\u0435\u043a\u0443\u043d\u0434"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v1

    :catchall_0
    move-exception p1

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0438\u043a\u043e\u043d\u043a\u0443 \u043d\u0430 \u044d\u0442\u043e\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v0
.end method

.method public static createPreviewDrawable(Lher/mod/HerAppIcons$IconOption;)Landroid/graphics/drawable/Drawable;
    .locals 1

    new-instance v0, Lher/mod/HerAppIcons$1;

    invoke-direct {v0, p0}, Lher/mod/HerAppIcons$1;-><init>(Lher/mod/HerAppIcons$IconOption;)V

    return-object v0
.end method

.method public static getCurrentKey(Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "her_app_icon_key"

    const-string v2, "default"

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lher/mod/HerAppIcons;->OPTIONS:[Lher/mod/HerAppIcons$IconOption;

    array-length v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v1, v4

    iget-object v6, v5, Lher/mod/HerAppIcons$IconOption;->key:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    iget-boolean v1, v5, Lher/mod/HerAppIcons$IconOption;->vipOnly:Z

    if-eqz v1, :cond_0

    invoke-static {p0}, Lher/mod/HerBadgePerks;->hasVipCosmetics(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_0

    return-object v2

    :cond_0
    return-object v0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return-object v2
.end method

.method public static getCurrentLabel(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    invoke-static {p0}, Lher/mod/HerAppIcons;->getCurrentKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lher/mod/HerAppIcons;->OPTIONS:[Lher/mod/HerAppIcons$IconOption;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget-object v4, v3, Lher/mod/HerAppIcons$IconOption;->key:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object p0, v3, Lher/mod/HerAppIcons$IconOption;->label:Ljava/lang/String;

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const-string p0, "\u0424\u0438\u043e\u043b\u0435\u0442"

    return-object p0
.end method

.method public static showIconPickerSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 23

    move-object/from16 v0, p0

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_a

    :cond_0
    invoke-static {v0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v1

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/4 v3, 0x2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v0}, Lher/mod/HerAppIcons;->getCurrentKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0}, Lher/mod/HerBadgePerks;->hasVipCosmetics(Landroid/content/Context;)Z

    move-result v5

    const/4 v6, 0x1

    invoke-static {v0, v6}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v7

    invoke-static {v0, v1, v6}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v8

    const-string v9, "\u0418\u043a\u043e\u043d\u043a\u0430 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f"

    const-string v10, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043e\u0431\u043b\u043e\u0436\u043a\u0443 HerMax \u0434\u043b\u044f \u0440\u0430\u0431\u043e\u0447\u0435\u0433\u043e \u0441\u0442\u043e\u043b\u0430. \u0417\u043e\u043b\u043e\u0442\u0430\u044f \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442\u0441\u044f \u0437\u0430 \u0437\u043d\u0430\u0447\u043e\u043a VIP / \u0421\u0430\u043f\u043f\u043e\u0440\u0442\u0435\u0440."

    invoke-static {v8, v1, v9, v10}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    nop

    const/4 v10, 0x0

    move v11, v10

    :goto_0
    sget-object v12, Lher/mod/HerAppIcons;->OPTIONS:[Lher/mod/HerAppIcons$IconOption;

    array-length v12, v12

    if-ge v11, v12, :cond_d

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v14, v10

    :goto_1
    const/high16 v16, 0x41200000    # 10.0f

    const/4 v13, 0x4

    if-ge v14, v13, :cond_c

    add-int v13, v11, v14

    sget-object v15, Lher/mod/HerAppIcons;->OPTIONS:[Lher/mod/HerAppIcons$IconOption;

    array-length v15, v15

    const/high16 v17, 0x40c00000    # 6.0f

    const/high16 v6, 0x3f800000    # 1.0f

    if-lt v13, v15, :cond_2

    new-instance v13, Landroid/view/View;

    invoke-direct {v13, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v18, v2

    const/4 v2, 0x1

    invoke-direct {v15, v10, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v14, :cond_1

    mul-float v2, v18, v17

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v15, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :cond_1
    invoke-virtual {v12, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move/from16 v17, v3

    move-object/from16 v20, v4

    move/from16 v21, v5

    move/from16 v19, v11

    move-object/from16 v4, p1

    goto/16 :goto_9

    :cond_2
    move/from16 v18, v2

    sget-object v2, Lher/mod/HerAppIcons;->OPTIONS:[Lher/mod/HerAppIcons$IconOption;

    aget-object v2, v2, v13

    iget-object v13, v2, Lher/mod/HerAppIcons$IconOption;->key:Ljava/lang/String;

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    iget-boolean v15, v2, Lher/mod/HerAppIcons$IconOption;->vipOnly:Z

    if-eqz v15, :cond_3

    if-nez v5, :cond_3

    const/4 v15, 0x1

    goto :goto_2

    :cond_3
    move v15, v10

    :goto_2
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    mul-float v10, v18, v17

    move/from16 v17, v3

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v3

    mul-float v19, v18, v16

    move-object/from16 v20, v4

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v4

    move/from16 v21, v5

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v5

    move/from16 v22, v10

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {v6, v3, v4, v5, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    nop

    if-eqz v13, :cond_4

    iget v3, v1, Lher/mod/HerTheme;->primaryContainer:I

    goto :goto_3

    :cond_4
    iget v3, v1, Lher/mod/HerTheme;->surfaceElevated:I

    :goto_3
    iget v4, v1, Lher/mod/HerTheme;->primaryAccent:I

    if-eqz v13, :cond_5

    iget v5, v1, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_4

    :cond_5
    iget v5, v1, Lher/mod/HerTheme;->strokeSubtle:I

    :goto_4
    if-eqz v13, :cond_6

    const/high16 v10, 0x40000000    # 2.0f

    mul-float v10, v10, v18

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    move/from16 v19, v11

    const/4 v11, 0x3

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    goto :goto_5

    :cond_6
    move/from16 v19, v11

    move/from16 v10, v17

    :goto_5
    const/high16 v11, 0x41900000    # 18.0f

    mul-float v11, v11, v18

    invoke-static {v3, v4, v5, v10, v11}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-static {v2}, Lher/mod/HerAppIcons;->createPreviewDrawable(Lher/mod/HerAppIcons$IconOption;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v15, :cond_7

    const v4, 0x3f0ccccd    # 0.55f

    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    :cond_7
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42380000    # 46.0f

    mul-float v5, v5, v18

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-direct {v4, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v4, v2, Lher/mod/HerAppIcons$IconOption;->label:Ljava/lang/String;

    if-eqz v15, :cond_8

    const-string v5, " *"

    goto :goto_6

    :cond_8
    const-string v5, ""

    :goto_6
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v13, :cond_a

    iget-boolean v4, v1, Lher/mod/HerTheme;->isDark:Z

    if-eqz v4, :cond_9

    goto :goto_7

    :cond_9
    iget v4, v1, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_8

    :cond_a
    :goto_7
    iget v4, v1, Lher/mod/HerTheme;->textPrimary:I

    :goto_8
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41300000    # 11.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v10, 0x1

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    const-string v4, "sans-serif-medium"

    invoke-static {v4, v13}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-static/range {v22 .. v22}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v10, -0x2

    invoke-direct {v4, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v6}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v3, Lher/mod/HerAppIcons$2;

    move-object/from16 v4, p1

    invoke-direct {v3, v0, v2, v7, v4}, Lher/mod/HerAppIcons$2;-><init>(Landroid/app/Activity;Lher/mod/HerAppIcons$IconOption;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v5, v10, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v14, :cond_b

    invoke-static/range {v22 .. v22}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :cond_b
    invoke-virtual {v12, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_9
    add-int/lit8 v14, v14, 0x1

    move/from16 v3, v17

    move/from16 v2, v18

    move/from16 v11, v19

    move-object/from16 v4, v20

    move/from16 v5, v21

    const/4 v6, 0x1

    const/4 v10, 0x0

    goto/16 :goto_1

    :cond_c
    move/from16 v18, v2

    move/from16 v17, v3

    move-object/from16 v20, v4

    move/from16 v21, v5

    move/from16 v19, v11

    move-object/from16 v4, p1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v10, -0x2

    invoke-direct {v2, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x40e00000    # 7.0f

    mul-float v3, v3, v18

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v9, v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v11, v19, 0x4

    move/from16 v3, v17

    move/from16 v2, v18

    move-object/from16 v4, v20

    move/from16 v5, v21

    const/4 v6, 0x1

    const/4 v10, 0x0

    goto/16 :goto_0

    :cond_d
    move/from16 v18, v2

    const/high16 v16, 0x41200000    # 10.0f

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "\u041d\u0435\u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u044b \u043e\u0431\u043d\u043e\u0432\u043b\u044f\u044e\u0442 \u044f\u0440\u043b\u044b\u043a \u0432 \u0442\u0435\u0447\u0435\u043d\u0438\u0435 2\u20135 \u0441\u0435\u043a\u0443\u043d\u0434 \u043f\u043e\u0441\u043b\u0435 \u0441\u043c\u0435\u043d\u044b."

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v3, v1, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41380000    # 11.5f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    mul-float v3, v18, v16

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    mul-float v4, v4, v18

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v3, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Lher/mod/HerAppIcons$3;

    invoke-direct {v2, v7}, Lher/mod/HerAppIcons$3;-><init>(Landroid/app/Dialog;)V

    const-string v3, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-static {v0, v1, v3, v5, v2}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v8}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    const/4 v10, 0x1

    invoke-static {v7, v8, v10}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_e
    :goto_a
    return-void
.end method
