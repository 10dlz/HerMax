.class public final Lher/mod/HerBadgesUI;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"


# direct methods
.method static bridge synthetic -$$Nest$smrenderCodePreview(Landroid/content/Context;Landroid/widget/LinearLayout;Lher/mod/HerTheme;Lher/mod/HerBadgesV3$CodeInfo;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lher/mod/HerBadgesUI;->renderCodePreview(Landroid/content/Context;Landroid/widget/LinearLayout;Lher/mod/HerTheme;Lher/mod/HerBadgesV3$CodeInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrenderInspectError(Landroid/content/Context;Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lher/mod/HerBadgesUI;->renderInspectError(Landroid/content/Context;Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrenderInspectLoading(Landroid/content/Context;Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lher/mod/HerBadgesUI;->renderInspectLoading(Landroid/content/Context;Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static appendSettingsBadgesSection(Landroid/app/Activity;Landroid/widget/LinearLayout;Lher/mod/ModPrefs$Palette;)V
    .locals 1

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object p2

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string p0, "\u041e\u0431\u043b\u0430\u0447\u043d\u044b\u0435 \u0437\u043d\u0430\u0447\u043a\u0438 HerMax 2.4 \u0443\u043f\u0440\u0430\u0432\u043b\u044f\u044e\u0442\u0441\u044f \u0432 \u0440\u0430\u0437\u0434\u0435\u043b\u0435 \u00ab\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u0438 \u0437\u043d\u0430\u0447\u043a\u0438\u00bb."

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p0, p2, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p0, 0x41500000    # 13.0f

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static buildProfileBadgesStrip(Landroid/content/Context;JZ)Landroid/view/View;
    .locals 25

    move-object/from16 v0, p0

    move/from16 v1, p3

    const/4 v2, 0x0

    if-eqz v0, :cond_c

    const-wide/16 v3, 0x0

    cmp-long v5, p1, v3

    if-nez v5, :cond_0

    if-nez v1, :cond_0

    goto/16 :goto_9

    :cond_0
    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v6

    if-nez v5, :cond_1

    if-eqz v1, :cond_1

    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v7

    goto :goto_0

    :cond_1
    move-wide/from16 v7, p1

    :goto_0
    cmp-long v3, v7, v3

    if-nez v3, :cond_2

    return-object v2

    :cond_2
    const/4 v2, 0x0

    invoke-static {v0, v7, v8, v1, v2}, Lher/mod/HerBadgesV3;->getOrderedBadgeIds(Landroid/content/Context;JZI)Ljava/util/List;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Lher/mod/HerBadgesV3;->isShowBadgesEnabled(Landroid/content/Context;)Z

    move-result v4

    const/4 v5, 0x1

    if-gez v3, :cond_3

    move v3, v5

    goto :goto_1

    :cond_3
    move v3, v2

    :goto_1
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v15, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v13, 0x41600000    # 14.0f

    invoke-static {v0, v13}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x41300000    # 11.0f

    invoke-static {v0, v10}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v15, v9, v10, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v9, v6, Lher/mod/HerTheme;->surfaceCard:I

    iget v10, v6, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v11, 0x41a00000    # 20.0f

    invoke-static {v0, v11}, Lher/mod/HerShapes;->dpf(Landroid/content/Context;F)F

    move-result v11

    invoke-static {v9, v10, v11}, Lher/mod/HerShapes;->squircleCard(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    invoke-virtual {v14, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v3, :cond_4

    const-string v10, "ID \u0447\u0430\u0442\u0430: "

    goto :goto_2

    :cond_4
    const-string v10, "MAX ID: "

    :goto_2
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v10, v6, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x41480000    # 12.5f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v10, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v9, v10, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v0, v11}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {v0, v2}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v11}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v2}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v9, v10, v12, v13, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v10, v6, Lher/mod/HerTheme;->primaryContainer:I

    iget v11, v6, Lher/mod/HerTheme;->primaryAccent:I

    iget v12, v6, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v0, v13}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v5, 0x2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v0, v5}, Lher/mod/HerShapes;->dpf(Landroid/content/Context;F)F

    move-result v13

    invoke-static {v10, v11, v12, v2, v13}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v9}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v2, Lher/mod/HerBadgesUI$1;

    invoke-direct {v2, v0, v7, v8}, Lher/mod/HerBadgesUI$1;-><init>(Landroid/content/Context;J)V

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v9, v11, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static/range {p0 .. p0}, Lher/mod/HerDialogs;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v2

    const-string v12, "sans-serif-medium"

    if-eqz v2, :cond_7

    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v3, :cond_5

    const-string v9, "\u0412\u044b\u0434\u0430\u0442\u044c \u043a\u043e\u0434\u043e\u043c"

    goto :goto_3

    :cond_5
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_6

    const-string v9, "\u0417\u043d\u0430\u0447\u043a\u0438"

    goto :goto_3

    :cond_6
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v9

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u0412\u0441\u0435\u0433\u043e: "

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_3
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v9, v6, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v9, 0x1

    invoke-static {v12, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v0, v11}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v13, 0x40a00000    # 5.0f

    invoke-static {v0, v13}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v5

    move-object/from16 v20, v12

    invoke-static {v0, v11}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v13}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v10, v9, v5, v12, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v5, v6, Lher/mod/HerTheme;->surfaceElevated:I

    iget v9, v6, Lher/mod/HerTheme;->primaryContainer:I

    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v0, v11}, Lher/mod/HerShapes;->dpf(Landroid/content/Context;F)F

    move-result v12

    const/4 v11, 0x0

    invoke-static {v5, v9, v11, v12}, Lher/mod/HerShapes;->rippleSquircle(IIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v10}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v5, Lher/mod/HerBadgesUI$2;

    move-object v9, v5

    move-object v13, v10

    move v10, v3

    move/from16 v16, v3

    const/high16 v3, 0x41200000    # 10.0f

    const/high16 v12, 0x41000000    # 8.0f

    move-object v11, v1

    move-object/from16 v22, v20

    const/16 v3, 0x10

    move-object v12, v2

    move-object/from16 p3, v2

    move-object v2, v13

    move-object v3, v14

    move-wide v13, v7

    invoke-direct/range {v9 .. v14}, Lher/mod/HerBadgesUI$2;-><init>(ZLjava/util/List;Landroid/app/Activity;J)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_4

    :cond_7
    move-object/from16 p3, v2

    move/from16 v16, v3

    move-object/from16 v22, v12

    move-object v3, v14

    :goto_4
    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v4, :cond_b

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b

    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x41100000    # 9.0f

    invoke-static {v0, v5}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v3, v5, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/16 v5, 0xa

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v5, 0x0

    :goto_5
    if-ge v5, v3, :cond_a

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    move-object v14, v9

    check-cast v14, Ljava/lang/String;

    invoke-static {v14}, Lher/mod/HerBadgesCatalog;->get(Ljava/lang/String;)Lher/mod/HerBadgesCatalog$BadgeDef;

    move-result-object v9

    if-nez v9, :cond_8

    move-object/from16 p2, v1

    move/from16 v19, v3

    move-object/from16 v24, v15

    move-object/from16 v17, v22

    const/high16 v18, 0x41000000    # 8.0f

    const/high16 v21, 0x3f800000    # 1.0f

    const/16 v22, 0x10

    const/16 v23, 0x1

    goto/16 :goto_7

    :cond_8
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    invoke-virtual {v13, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v0, v12}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v10

    move-object/from16 p2, v1

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {v0, v1}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v11

    move/from16 v19, v3

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v0, v3}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v1}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v13, v10, v11, v12, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v3, v6, Lher/mod/HerTheme;->surfaceElevated:I

    iget v10, v6, Lher/mod/HerTheme;->primaryContainer:I

    iget v11, v6, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v0, v12}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v1

    move-object/from16 v24, v15

    const/4 v15, 0x2

    invoke-static {v15, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/high16 v15, 0x41600000    # 14.0f

    invoke-static {v0, v15}, Lher/mod/HerShapes;->dpf(Landroid/content/Context;F)F

    move-result v12

    invoke-static {v3, v10, v11, v1, v12}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {v0, v3}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v14, v3}, Lher/mod/HerBadgesV3;->createBadgeDrawable(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v1, v10}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v3, v9, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v3, v6, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v11, v22

    const/4 v12, 0x1

    invoke-static {v11, v12}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-static {v0, v9}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v10

    const/4 v3, 0x0

    invoke-virtual {v1, v10, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v1, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v0, v9}, Lher/mod/HerShapes;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    if-eqz p3, :cond_9

    invoke-static {v13}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v10, Lher/mod/HerBadgesUI$3;

    move-object v9, v10

    move-object v3, v10

    move-object/from16 v10, p3

    move-object/from16 v17, v11

    move/from16 v23, v12

    const/high16 v18, 0x41000000    # 8.0f

    const/high16 v21, 0x3f800000    # 1.0f

    const/16 v22, 0x10

    move-wide v11, v7

    move-object v15, v13

    move/from16 v13, v16

    invoke-direct/range {v9 .. v14}, Lher/mod/HerBadgesUI$3;-><init>(Landroid/app/Activity;JZLjava/lang/String;)V

    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_6

    :cond_9
    move-object/from16 v17, v11

    move/from16 v23, v12

    move-object v15, v13

    const/high16 v18, 0x41000000    # 8.0f

    const/high16 v21, 0x3f800000    # 1.0f

    const/16 v22, 0x10

    :goto_6
    invoke-virtual {v4, v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_7
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, p2

    move-object/from16 v22, v17

    move/from16 v3, v19

    move-object/from16 v15, v24

    goto/16 :goto_5

    :cond_a
    move-object/from16 v24, v15

    invoke-virtual {v2, v4}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    move-object/from16 v0, v24

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_8

    :cond_b
    move-object v0, v15

    :goto_8
    return-object v0

    :cond_c
    :goto_9
    return-object v2
.end method

.method private static renderCodePreview(Landroid/content/Context;Landroid/widget/LinearLayout;Lher/mod/HerTheme;Lher/mod/HerBadgesV3$CodeInfo;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    if-eqz v3, :cond_6

    iget-boolean v4, v3, Lher/mod/HerBadgesV3$CodeInfo;->ok:Z

    if-nez v4, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v8, v3, Lher/mod/HerBadgesV3$CodeInfo;->presets:Ljava/util/List;

    const/high16 v9, 0x41000000    # 8.0f

    const/4 v10, 0x1

    const-string v11, "sans-serif-medium"

    if-eqz v8, :cond_2

    iget-object v8, v3, Lher/mod/HerBadgesV3$CodeInfo;->presets:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Lher/mod/HerBadgesCatalog;->get(Ljava/lang/String;)Lher/mod/HerBadgesCatalog$BadgeDef;

    move-result-object v12

    if-nez v12, :cond_1

    goto :goto_0

    :cond_1
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    mul-float v14, v4, v9

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    const/high16 v15, 0x40a00000    # 5.0f

    mul-float/2addr v15, v4

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/high16 v16, 0x41200000    # 10.0f

    mul-float v16, v16, v4

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-virtual {v13, v14, v7, v9, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v7, v2, Lher/mod/HerTheme;->primaryContainer:I

    const/high16 v9, 0x41600000    # 14.0f

    mul-float/2addr v9, v4

    invoke-static {v7, v6, v9}, Lher/mod/HerShapes;->squircleCard(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/ImageView;

    invoke-direct {v7, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/high16 v9, 0x41a00000    # 20.0f

    mul-float/2addr v9, v4

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    iget-object v14, v12, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    invoke-static {v14, v9}, Lher/mod/HerBadgesV3;->createBadgeDrawable(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-virtual {v7, v14}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v7, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v9, v12, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v9, v2, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v9, 0x41480000    # 12.5f

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v11, v10}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v9, 0x40c00000    # 6.0f

    mul-float/2addr v9, v4

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-virtual {v7, v12, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v7, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v5, v13, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v7, 0x10

    const/high16 v9, 0x41000000    # 8.0f

    goto/16 :goto_0

    :cond_2
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v5, v3, Lher/mod/HerBadgesV3$CodeInfo;->titleRu:Ljava/lang/String;

    if-eqz v5, :cond_3

    iget-object v5, v3, Lher/mod/HerBadgesV3$CodeInfo;->titleRu:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    iget-object v5, v3, Lher/mod/HerBadgesV3$CodeInfo;->titleRu:Ljava/lang/String;

    goto :goto_1

    :cond_3
    iget-object v5, v3, Lher/mod/HerBadgesV3$CodeInfo;->code:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u041a\u043e\u0434 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_1
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v5, v2, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41680000    # 14.5f

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v11, v10}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v5, 0x41000000    # 8.0f

    mul-float v9, v4, v5

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v7, v6, v5, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-boolean v0, v3, Lher/mod/HerBadgesV3$CodeInfo;->allowChats:Z

    if-eqz v0, :cond_4

    const-string v0, "\u041f\u0440\u043e\u0444\u0438\u043b\u0438, \u0433\u0440\u0443\u043f\u043f\u044b \u0438 \u043a\u0430\u043d\u0430\u043b\u044b"

    goto :goto_2

    :cond_4
    const-string v0, "\u0422\u043e\u043b\u044c\u043a\u043e \u043b\u0438\u0447\u043d\u044b\u0435 \u043f\u0440\u043e\u0444\u0438\u043b\u0438"

    :goto_2
    iget v7, v3, Lher/mod/HerBadgesV3$CodeInfo;->max:I

    if-lez v7, :cond_5

    iget v7, v3, Lher/mod/HerBadgesV3$CodeInfo;->remaining:I

    iget v3, v3, Lher/mod/HerBadgesV3$CodeInfo;->max:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u041e\u0441\u0442\u0430\u043b\u043e\u0441\u044c "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " \u0438\u0437 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_5
    const-string v3, "\u0410\u043a\u0442\u0438\u0432\u0435\u043d"

    :goto_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " \u00b7 "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v0, v2, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v5, v6, v0, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_6
    :goto_4
    if-nez v3, :cond_7

    const-string v3, "\u041a\u043e\u0434 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d"

    goto :goto_5

    :cond_7
    iget-object v3, v3, Lher/mod/HerBadgesV3$CodeInfo;->message:Ljava/lang/String;

    :goto_5
    invoke-static {v0, v1, v2, v3}, Lher/mod/HerBadgesUI;->renderInspectError(Landroid/content/Context;Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;)V

    return-void
.end method

.method private static renderInspectError(Landroid/content/Context;Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u043a\u043e\u0434"

    :goto_0
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean p0, p2, Lher/mod/HerTheme;->isDark:Z

    if-eqz p0, :cond_1

    const/16 p0, -0x7580

    goto :goto_1

    :cond_1
    const p0, -0x39d7d8

    :goto_1
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p0, 0x41500000    # 13.0f

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p0, "sans-serif-medium"

    const/4 p2, 0x1

    invoke-static {p0, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static renderInspectLoading(Landroid/content/Context;Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;)V
    .locals 6

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x1c

    invoke-static {p0, v2}, Lher/mod/HerExpressiveLoader;->makeView(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41e00000    # 28.0f

    mul-float/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p0, p2, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p0, 0x41500000    # 13.0f

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method public static showCatalogSheet(Landroid/app/Activity;)V
    .locals 19

    move-object/from16 v9, p0

    if-eqz v9, :cond_1

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v10

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v11, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v12, 0x1

    invoke-static {v9, v12}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v13

    invoke-static {v9, v10, v12}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v14

    const-string v0, "\u041a\u0430\u0442\u0430\u043b\u043e\u0433 \u0437\u043d\u0430\u0447\u043a\u043e\u0432"

    const-string v1, "34 \u0432\u0435\u043a\u0442\u043e\u0440\u043d\u044b\u0445 \u0431\u0435\u0439\u0434\u0436\u0430 Material You 3 \u0434\u043b\u044f \u043f\u0440\u043e\u0444\u0438\u043b\u0435\u0439, \u0433\u0440\u0443\u043f\u043f \u0438 \u043a\u0430\u043d\u0430\u043b\u043e\u0432"

    invoke-static {v14, v10, v0, v1}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    const-string v7, "\u0420\u0435\u0434\u043a\u0438\u0435"

    const-string v8, "\u0421\u0442\u0438\u043b\u044c"

    const-string v2, "\u0412\u0441\u0435"

    const-string v3, "\u041e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0435"

    const-string v4, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0430"

    const-string v5, "\u042d\u043a\u043e\u0441\u0438\u0441\u0442\u0435\u043c\u0430"

    const-string v6, "\u041a\u043e\u043c\u044c\u044e\u043d\u0438\u0442\u0438"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "\u0412\u0441\u0435"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v3

    new-instance v15, Landroid/widget/HorizontalScrollView;

    invoke-direct {v15, v9}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    invoke-virtual {v15, v8}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v6, Landroid/widget/ScrollView;

    invoke-direct {v6, v9}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v8}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v6, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v16, Lher/mod/HerBadgesUI$17;

    move-object/from16 v0, v16

    move-object v1, v7

    move-object/from16 v4, p0

    move-object/from16 v17, v5

    move-object v5, v10

    move-object v12, v6

    move v6, v11

    move-object/from16 v18, v10

    move-object v10, v7

    move-object/from16 v7, v17

    move-object v8, v13

    invoke-direct/range {v0 .. v8}, Lher/mod/HerBadgesUI$17;-><init>(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;Landroid/app/Activity;Lher/mod/HerTheme;FLandroid/widget/LinearLayout;Landroid/app/Dialog;)V

    invoke-virtual {v15, v10}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, v11

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v14, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-interface/range {v16 .. v16}, Ljava/lang/Runnable;->run()V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v3, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-direct {v0, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41400000    # 12.0f

    mul-float/2addr v1, v11

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v14, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Lher/mod/HerBadgesUI$18;

    invoke-direct {v3, v13}, Lher/mod/HerBadgesUI$18;-><init>(Landroid/app/Dialog;)V

    const-string v4, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    move-object/from16 v5, v18

    invoke-static {v9, v5, v4, v1, v3}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x41000000    # 8.0f

    mul-float/2addr v11, v6

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Lher/mod/HerBadgesUI$19;

    invoke-direct {v3, v13, v9}, Lher/mod/HerBadgesUI$19;-><init>(Landroid/app/Dialog;Landroid/app/Activity;)V

    const-string v4, "\u0412\u0432\u0435\u0441\u0442\u0438 \u043a\u043e\u0434"

    const/4 v6, 0x1

    invoke-static {v9, v5, v4, v6, v3}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const v5, 0x3f99999a    # 1.2f

    invoke-direct {v4, v1, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v14}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    invoke-static {v13, v14, v6}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static showCreatorGrantSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 19

    move-object/from16 v7, p0

    if-eqz v7, :cond_1

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v8

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v9, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v10, 0x1

    invoke-static {v7, v10}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v11

    invoke-static {v7, v8, v10}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v12

    const-string v0, "\u041f\u0430\u043d\u0435\u043b\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u0435\u043b\u044f"

    const-string v1, "\u0411\u044b\u0441\u0442\u0440\u0430\u044f \u0432\u044b\u0434\u0430\u0447\u0430 \u043e\u0431\u043b\u0430\u0447\u043d\u043e\u0433\u043e \u0441\u0442\u0430\u0442\u0443\u0441\u0430 \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044e \u0438\u043b\u0438 \u0447\u0430\u0442\u0443 \u043f\u043e MAX ID"

    invoke-static {v12, v8, v0, v1}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    nop

    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "MAX ID (\u0438\u043b\u0438 -ID \u0447\u0430\u0442\u0430)"

    invoke-static {v7, v8, v1, v0}, Lher/mod/HerSheet;->makeMaterialInput(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v13

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    const/4 v15, -0x2

    invoke-direct {v0, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v12, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x4

    const/4 v1, 0x7

    const/4 v2, 0x2

    const/4 v6, 0x0

    filled-new-array {v2, v0, v10, v1, v6}, [I

    move-result-object v16

    const-string v0, "\u0412\u0441\u0435"

    const-string v1, "\u0421\u043d\u044f\u0442\u044c"

    const-string v2, "\u0413\u0430\u043b\u043e\u0447\u043a\u0430"

    const-string v3, "\u0414\u0440\u0443\u0433"

    const-string v4, "HerMax"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v6}, [I

    move-result-object v17

    new-instance v5, Landroid/widget/HorizontalScrollView;

    invoke-direct {v5, v7}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v6}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v18, Lher/mod/HerBadgesUI$20;

    move-object/from16 v0, v18

    move-object v1, v4

    move-object/from16 v3, v17

    move-object v10, v4

    move-object/from16 v4, p0

    move-object v14, v5

    move-object v5, v8

    move v6, v9

    invoke-direct/range {v0 .. v6}, Lher/mod/HerBadgesUI$20;-><init>(Landroid/widget/LinearLayout;[Ljava/lang/String;[ILandroid/app/Activity;Lher/mod/HerTheme;F)V

    invoke-interface/range {v18 .. v18}, Ljava/lang/Runnable;->run()V

    invoke-virtual {v14, v10}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41600000    # 14.0f

    mul-float/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v12, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x0

    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v0, Lher/mod/HerBadgesUI$21;

    invoke-direct {v0, v11}, Lher/mod/HerBadgesUI$21;-><init>(Landroid/app/Dialog;)V

    const-string v1, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-static {v7, v8, v1, v14, v0}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v14, v15, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v9, v2

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v10, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Lher/mod/HerBadgesUI$22;

    move-object v0, v9

    move-object v1, v13

    move-object/from16 v2, p0

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    move-object/from16 v5, p1

    move-object v6, v11

    invoke-direct/range {v0 .. v6}, Lher/mod/HerBadgesUI$22;-><init>(Landroid/widget/EditText;Landroid/app/Activity;[I[ILjava/lang/Runnable;Landroid/app/Dialog;)V

    const-string v0, "\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c"

    const/4 v1, 0x1

    invoke-static {v7, v8, v0, v1, v9}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const v3, 0x3f99999a    # 1.2f

    invoke-direct {v2, v14, v15, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v12, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v12}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    invoke-static {v11, v12, v1}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static showHolderSheet(Landroid/app/Activity;JLjava/lang/String;Ljava/lang/String;)V
    .locals 53

    move-object/from16 v15, p0

    move-wide/from16 v13, p1

    if-eqz v15, :cond_e

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_b

    :cond_0
    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v12

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v11, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-static/range {p4 .. p4}, Lher/mod/HerBadgesCatalog;->get(Ljava/lang/String;)Lher/mod/HerBadgesCatalog$BadgeDef;

    move-result-object v0

    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v1

    cmp-long v1, v13, v1

    const/4 v7, 0x1

    const/4 v10, 0x0

    if-nez v1, :cond_1

    move v1, v7

    goto :goto_0

    :cond_1
    move v1, v10

    :goto_0
    invoke-static {v15, v13, v14, v1, v10}, Lher/mod/HerBadgesV3;->getOrderedBadgeIds(Landroid/content/Context;JZI)Ljava/util/List;

    move-result-object v9

    if-nez v0, :cond_2

    if-eqz v9, :cond_2

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lher/mod/HerBadgesCatalog;->get(Ljava/lang/String;)Lher/mod/HerBadgesCatalog$BadgeDef;

    move-result-object v0

    :cond_2
    new-array v8, v7, [Lher/mod/HerBadgesCatalog$BadgeDef;

    aput-object v0, v8, v10

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-array v6, v7, [Landroid/widget/TextView;

    new-array v5, v7, [Landroid/widget/ImageView;

    new-array v4, v7, [Landroid/widget/TextView;

    new-array v3, v7, [Landroid/widget/TextView;

    new-array v2, v7, [Landroid/widget/TextView;

    new-array v1, v7, [Landroid/widget/TextView;

    const-wide/16 v16, 0x0

    cmp-long v16, v13, v16

    if-lez v16, :cond_3

    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v16

    cmp-long v16, v13, v16

    if-nez v16, :cond_3

    move/from16 v16, v7

    goto :goto_1

    :cond_3
    move/from16 v16, v10

    :goto_1
    new-array v10, v7, [Landroid/graphics/drawable/Drawable;

    new-array v14, v7, [Landroid/widget/LinearLayout;

    const/high16 v13, 0x42880000    # 68.0f

    mul-float/2addr v13, v11

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    const/high16 v17, 0x3f800000    # 1.0f

    mul-float v17, v17, v11

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v7

    move-object/from16 v17, v0

    const/4 v0, 0x2

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/16 v19, 0x0

    aget-object v20, v8, v19

    const/high16 v19, 0x41100000    # 9.0f

    const/high16 v21, 0x40c00000    # 6.0f

    const/high16 v23, 0x41200000    # 10.0f

    const-string v0, "sans-serif-medium"

    move-object/from16 v26, v9

    if-eqz v20, :cond_8

    const/4 v9, 0x2

    new-array v9, v9, [F

    fill-array-data v9, :array_0

    move-object/from16 v22, v14

    new-instance v14, Landroid/widget/FrameLayout;

    invoke-direct {v14, v15}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v27, v1

    const/4 v1, 0x0

    invoke-virtual {v14, v1}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    invoke-virtual {v14, v1}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v28, v2

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41900000    # 18.0f

    mul-float v29, v11, v2

    invoke-static/range {v29 .. v29}, Ljava/lang/Math;->round(F)I

    move-result v2

    move-object/from16 v30, v3

    invoke-static/range {v29 .. v29}, Ljava/lang/Math;->round(F)I

    move-result v3

    move-object/from16 v31, v4

    invoke-static/range {v29 .. v29}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v29, 0x41800000    # 16.0f

    mul-float v29, v29, v11

    move-object/from16 v32, v5

    invoke-static/range {v29 .. v29}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v5, Lher/mod/HerBadgesUI$4;

    move-object v4, v1

    move-object v1, v5

    move-object v2, v8

    move-object/from16 v29, v30

    move v3, v7

    move-object/from16 v30, v31

    move/from16 v31, v7

    move-object v7, v4

    move v4, v11

    move-object/from16 v33, v14

    move-object v14, v5

    move-object v5, v12

    move-object/from16 v34, v6

    move-object v6, v9

    invoke-direct/range {v1 .. v6}, Lher/mod/HerBadgesUI$4;-><init>([Lher/mod/HerBadgesCatalog$BadgeDef;IFLher/mod/HerTheme;[F)V

    invoke-virtual {v7, v14}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    aget-object v2, v8, v1

    invoke-virtual {v2}, Lher/mod/HerBadgesCatalog$BadgeDef;->tierLabelRu()Ljava/lang/String;

    move-result-object v2

    aget-object v3, v8, v1

    iget-object v1, v3, Lher/mod/HerBadgesCatalog$BadgeDef;->category:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v1, v12, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    mul-float v1, v11, v23

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v3, v11

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v5

    move-object/from16 v35, v9

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v6, v2, v4, v5, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v2, v12, Lher/mod/HerTheme;->primaryContainer:I

    const v4, 0x4479c000    # 999.0f

    mul-float/2addr v4, v11

    const/4 v5, 0x0

    invoke-static {v2, v5, v5, v4}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v2, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/ImageView;

    invoke-direct {v9, v15}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    aget-object v2, v8, v5

    iget-object v2, v2, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    invoke-static {v2, v13}, Lher/mod/HerBadgesV3;->createBadgeDrawable(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41400000    # 12.0f

    mul-float v24, v11, v5

    invoke-static/range {v24 .. v24}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v7, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move/from16 v37, v13

    const/4 v2, 0x0

    aget-object v13, v8, v2

    iget-object v2, v13, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, v12, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v13, 0x11

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v2, 0x1

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v39, v5

    const/4 v2, 0x0

    aget-object v5, v8, v2

    iget-object v2, v5, Lher/mod/HerBadgesCatalog$BadgeDef;->descRu:Ljava/lang/String;

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, v12, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v2, 0x11

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v11

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    move-object/from16 v40, v10

    const/4 v10, 0x0

    invoke-virtual {v13, v5, v3, v2, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v2, v8, v10

    iget-object v2, v2, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    invoke-static {v2}, Lher/mod/HerBadgePerks;->getPerkSummary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u041f\u043e\u043b\u044c\u0437\u0430: "

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, v12, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const v2, 0x413ccccd    # 11.8f

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v2, 0x11

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v2, 0x1

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v2

    mul-float v3, v11, v21

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    move-object/from16 v38, v14

    const/4 v14, 0x0

    invoke-virtual {v5, v2, v10, v1, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v16, :cond_7

    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v1, v8, v14

    iget-object v1, v1, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    invoke-static/range {p0 .. p0}, Lher/mod/HerBadgePerks;->getPrimaryBadgeId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u043d \u0433\u043b\u0430\u0432\u043d\u044b\u043c \u0437\u043d\u0430\u0447\u043a\u043e\u043c"

    goto :goto_2

    :cond_4
    const-string v2, "\u0421\u0434\u0435\u043b\u0430\u0442\u044c \u0433\u043b\u0430\u0432\u043d\u044b\u043c"

    :goto_2
    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41380000    # 11.5f

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v2, 0x1

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v14

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz v1, :cond_5

    iget v2, v12, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_3

    :cond_5
    iget v2, v12, Lher/mod/HerTheme;->onPrimaryAccent:I

    :goto_3
    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static/range {v24 .. v24}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v14

    move-object/from16 v16, v0

    invoke-static/range {v24 .. v24}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v10, v2, v14, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    nop

    if-eqz v1, :cond_6

    iget v0, v12, Lher/mod/HerTheme;->primaryContainer:I

    goto :goto_4

    :cond_6
    iget v0, v12, Lher/mod/HerTheme;->primaryAccent:I

    :goto_4
    iget v1, v12, Lher/mod/HerTheme;->primaryContainer:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v4}, Lher/mod/HerShapes;->rippleSquircle(IIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {v14, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    mul-float v0, v11, v19

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v14, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-static {v10}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v4, Lher/mod/HerBadgesUI$5;

    move-object/from16 v1, v16

    move-object/from16 v3, v17

    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v16, 0x41900000    # 18.0f

    move-object v0, v4

    move-object/from16 v41, v1

    move-object v1, v8

    move-object/from16 v2, p0

    move-object/from16 v17, v8

    move-object v8, v3

    move-object v3, v10

    move-object v15, v4

    move-object v4, v12

    move-object/from16 v36, v5

    move-object/from16 v25, v39

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lher/mod/HerBadgesUI$5;-><init>([Lher/mod/HerBadgesCatalog$BadgeDef;Landroid/app/Activity;Landroid/widget/TextView;Lher/mod/HerTheme;F)V

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v7, v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    aput-object v10, v27, v0

    goto :goto_5

    :cond_7
    move-object/from16 v41, v0

    move-object/from16 v36, v5

    move v0, v14

    move-object/from16 v25, v39

    const/high16 v16, 0x41900000    # 18.0f

    move-object/from16 v52, v17

    move-object/from16 v17, v8

    move-object/from16 v8, v52

    :goto_5
    aput-object v6, v34, v0

    aput-object v9, v32, v0

    aput-object v25, v30, v0

    aput-object v13, v29, v0

    aput-object v36, v28, v0

    aput-object v38, v40, v0

    aput-object v7, v22, v0

    new-instance v0, Lher/mod/HerBadgesUI$6;

    move-object/from16 v1, v35

    move-object/from16 v2, v38

    invoke-direct {v0, v1, v2}, Lher/mod/HerBadgesUI$6;-><init>([FLandroid/graphics/drawable/Drawable;)V

    invoke-static {v7, v0}, Lher/mod/HerMotion;->attach3DTilt(Landroid/view/View;Lher/mod/HerMotion$TiltListener;)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v9, -0x2

    invoke-direct {v0, v1, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    move-object/from16 v2, v33

    invoke-virtual {v2, v7, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static/range {v24 .. v24}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v8, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_6

    :cond_8
    move-object/from16 v41, v0

    move-object/from16 v27, v1

    move-object/from16 v28, v2

    move-object/from16 v29, v3

    move-object/from16 v30, v4

    move-object/from16 v32, v5

    move-object/from16 v34, v6

    move/from16 v31, v7

    move-object/from16 v40, v10

    move/from16 v37, v13

    move-object/from16 v22, v14

    const/4 v9, -0x2

    const/high16 v16, 0x41900000    # 18.0f

    move-object/from16 v52, v17

    move-object/from16 v17, v8

    move-object/from16 v8, v52

    :goto_6
    if-eqz v26, :cond_c

    invoke-interface/range {v26 .. v26}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    new-instance v0, Landroid/widget/TextView;

    move-object/from16 v15, p0

    invoke-direct {v0, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-interface/range {v26 .. v26}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, "\u0412\u0441\u0435 \u0437\u043d\u0430\u0447\u043a\u0438 \u043f\u0440\u043e\u0444\u0438\u043b\u044f ("

    const/4 v3, 0x1

    if-le v1, v3, :cond_9

    invoke-interface/range {v26 .. v26}, Ljava/util/List;->size()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") \u00b7 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u0434\u043b\u044f \u043e\u0431\u0437\u043e\u0440\u0430"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_7

    :cond_9
    invoke-interface/range {v26 .. v26}, Ljava/util/List;->size()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_7
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v1, v12, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41480000    # 12.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v1, v41

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, v11

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    mul-float v21, v21, v11

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v14, Landroid/widget/HorizontalScrollView;

    invoke-direct {v14, v15}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v14, v3}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v18, Lher/mod/HerBadgesUI$7;

    move-object/from16 v1, v18

    move-object/from16 v2, v17

    move-object v3, v10

    move-object v4, v7

    move-object v5, v12

    move/from16 v6, v31

    move-object/from16 v42, v7

    move v7, v11

    move-object/from16 v43, v8

    move-object v8, v0

    invoke-direct/range {v1 .. v8}, Lher/mod/HerBadgesUI$7;-><init>([Lher/mod/HerBadgesCatalog$BadgeDef;Ljava/util/List;Ljava/util/List;Lher/mod/HerTheme;IFLjava/util/List;)V

    invoke-interface/range {v26 .. v26}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_8
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lher/mod/HerBadgesCatalog;->get(Ljava/lang/String;)Lher/mod/HerBadgesCatalog$BadgeDef;

    move-result-object v8

    if-nez v8, :cond_a

    goto :goto_8

    :cond_a
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    mul-float v2, v11, v19

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v3

    mul-float v4, v11, v23

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v7, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v15}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    mul-float v3, v11, v16

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v1, v3}, Lher/mod/HerBadgesV3;->createBadgeDrawable(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v1, v8, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v1, v12, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v4, 0x0

    invoke-virtual {v6, v1, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v7}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v3, Lher/mod/HerBadgesUI$8;

    move-object v2, v0

    move-object v0, v3

    move-object/from16 v1, v17

    move-object/from16 v44, v2

    move-object v2, v8

    move-object/from16 v45, v3

    move-object/from16 v3, v34

    move/from16 v24, v4

    move-object/from16 v4, v32

    move/from16 v25, v5

    move/from16 v5, v37

    move-object/from16 v46, v6

    move-object/from16 v6, v30

    move-object/from16 v47, v7

    move-object/from16 v7, v29

    move-object/from16 v48, v8

    move-object/from16 v8, v28

    move-object/from16 v9, v27

    move-object/from16 v49, v10

    move/from16 v26, v24

    move-object/from16 v24, v40

    move-object/from16 v10, p0

    move/from16 v31, v11

    move-object v11, v12

    move-object/from16 v33, v12

    move/from16 v12, v31

    move-object/from16 v50, v13

    move/from16 v35, v37

    move-object/from16 v13, v24

    move-object/from16 v51, v14

    move-object/from16 v14, v22

    move-object/from16 v15, v18

    invoke-direct/range {v0 .. v15}, Lher/mod/HerBadgesUI$8;-><init>([Lher/mod/HerBadgesCatalog$BadgeDef;Lher/mod/HerBadgesCatalog$BadgeDef;[Landroid/widget/TextView;[Landroid/widget/ImageView;I[Landroid/widget/TextView;[Landroid/widget/TextView;[Landroid/widget/TextView;[Landroid/widget/TextView;Landroid/app/Activity;Lher/mod/HerTheme;F[Landroid/graphics/drawable/Drawable;[Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    move-object/from16 v1, v45

    move-object/from16 v0, v47

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object/from16 v1, v49

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v44

    move-object/from16 v3, v46

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v3, v48

    iget-object v3, v3, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    move-object/from16 v4, v42

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    move-object/from16 v6, v50

    invoke-virtual {v6, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v15, p0

    move-object v10, v1

    move-object v0, v2

    move v9, v5

    move-object v13, v6

    move/from16 v11, v31

    move-object/from16 v12, v33

    move-object/from16 v14, v51

    goto/16 :goto_8

    :cond_b
    move-object/from16 v33, v12

    move-object v6, v13

    move-object/from16 v51, v14

    invoke-interface/range {v18 .. v18}, Ljava/lang/Runnable;->run()V

    move-object/from16 v0, v51

    invoke-virtual {v0, v6}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    move-object/from16 v4, v43

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_9

    :cond_c
    move-object v4, v8

    move-object/from16 v33, v12

    :goto_9
    if-eqz p3, :cond_d

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    move-wide/from16 v1, p1

    move-object/from16 v3, p3

    goto :goto_a

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MAX ID "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v1, p1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    :goto_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ID: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lher/mod/HerBadgesUI$9;

    move-object/from16 v0, p0

    invoke-direct {v6, v0, v1, v2}, Lher/mod/HerBadgesUI$9;-><init>(Landroid/app/Activity;J)V

    new-instance v8, Lher/mod/HerBadgesUI$10;

    invoke-direct {v8, v0, v1, v2}, Lher/mod/HerBadgesUI$10;-><init>(Landroid/app/Activity;J)V

    const-string v7, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043a\u043e\u0434"

    const-string v9, "\u041a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c ID"

    move-object/from16 v1, v33

    move-object v2, v3

    move-object v3, v5

    move-object v5, v7

    move-object v7, v9

    invoke-static/range {v0 .. v8}, Lher/mod/HerSheet;->showBottomSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/app/Dialog;

    return-void

    :cond_e
    :goto_b
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public static showRedeemModal(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/Runnable;)V
    .locals 34

    move-object/from16 v5, p0

    move-object/from16 v0, p4

    if-eqz v5, :cond_7

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/4 v3, 0x1

    invoke-static {v5, v3}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v2

    if-eqz v0, :cond_1

    new-instance v6, Lher/mod/HerBadgesUI$11;

    invoke-direct {v6, v0}, Lher/mod/HerBadgesUI$11;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2, v6}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    :cond_1
    invoke-static {v5, v4, v3}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v6, "\u0410\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u044f \u043a\u043e\u0434\u0430"

    const-string v7, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043a\u043e\u0434 \u043e\u0442 @dlzher \u0438\u043b\u0438 \u0441\u0441\u044b\u043b\u043a\u0443 \u0438\u0437 HerStore (\u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u044e\u0442\u0441\u044f \u043f\u0440\u043e\u0444\u0438\u043b\u0438, \u0433\u0440\u0443\u043f\u043f\u044b \u0438 \u043a\u0430\u043d\u0430\u043b\u044b)"

    invoke-static {v0, v4, v6, v7}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, ""

    if-nez p1, :cond_2

    move-object v7, v6

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, Lher/mod/HerBadgesV3;->extractCodeFromInput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_0
    if-eqz p1, :cond_3

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "HMX1-"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    move-object v15, v7

    goto :goto_1

    :cond_3
    move-object v15, v7

    :goto_1
    const-string v7, "\u041a\u043e\u0434 (\u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 HER_VIP2026) \u0438\u043b\u0438 \u0441\u0441\u044b\u043b\u043a\u0430"

    invoke-static {v5, v4, v7, v15}, Lher/mod/HerSheet;->makeMaterialInput(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v14

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    const/4 v12, -0x2

    invoke-direct {v7, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x41200000    # 10.0f

    mul-float v16, v1, v8

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v14, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v19

    invoke-static/range {p0 .. p0}, Lher/mod/HerBadgesV3;->getLastViewedChatId(Landroid/content/Context;)J

    move-result-wide v23

    const-wide/16 v7, 0x0

    cmp-long v9, p2, v7

    if-eqz v9, :cond_4

    move-wide/from16 v9, p2

    goto :goto_2

    :cond_4
    move-wide/from16 v9, v19

    :goto_2
    new-array v11, v3, [J

    const/4 v3, 0x0

    aput-wide v9, v11, v3

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v12

    iput v12, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    nop

    aget-wide v21, v11, v3

    const-wide/16 v17, 0x0

    cmp-long v8, v21, v17

    if-eqz v8, :cond_5

    aget-wide v17, v11, v3

    invoke-static/range {v17 .. v18}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    :cond_5
    const-string v8, "ID \u043f\u043e\u043b\u0443\u0447\u0430\u0442\u0435\u043b\u044f (\u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0438\u043b\u0438 -ID \u0447\u0430\u0442\u0430)"

    invoke-static {v5, v4, v8, v6}, Lher/mod/HerSheet;->makeMaterialInput(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v8

    new-instance v27, Lher/mod/HerBadgesUI$12;

    move-object/from16 v6, v27

    move-object/from16 p2, v7

    move-object v7, v11

    move-object/from16 p3, v8

    move-object/from16 v28, v9

    move-wide/from16 v8, v23

    move-object/from16 v30, v10

    move-object/from16 v29, v11

    move-wide/from16 v10, v19

    move-object/from16 v31, v2

    move-object/from16 p4, v12

    const/4 v2, -0x2

    move-object v13, v4

    move-object/from16 v32, v14

    move v14, v1

    move-object/from16 v33, v15

    move-object/from16 v15, p2

    invoke-direct/range {v6 .. v15}, Lher/mod/HerBadgesUI$12;-><init>([JJJLandroid/widget/TextView;Lher/mod/HerTheme;FLandroid/widget/TextView;)V

    const/high16 v6, 0x41480000    # 12.5f

    move-object/from16 v7, p4

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v8, 0x11

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v9, 0x1

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const-string v10, "sans-serif-medium"

    invoke-static {v10, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v9, 0x41400000    # 12.0f

    mul-float/2addr v9, v1

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v11

    const/high16 v12, 0x41100000    # 9.0f

    mul-float/2addr v12, v1

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-virtual {v7, v11, v13, v14, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-static {v7}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v11, Lher/mod/HerBadgesUI$13;

    move-object/from16 v17, v11

    move-object/from16 v18, v29

    move-object/from16 v21, p3

    move-object/from16 v22, v27

    invoke-direct/range {v17 .. v22}, Lher/mod/HerBadgesUI$13;-><init>([JJLandroid/widget/EditText;Ljava/lang/Runnable;)V

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v11, v3, v2, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v14, v30

    invoke-virtual {v14, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v7, p2

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v6, 0x1

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-static {v10, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v7, v6, v8, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-static {v7}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v6, Lher/mod/HerBadgesUI$14;

    move-object/from16 v21, v6

    move-object/from16 v22, v29

    move-object/from16 v25, p3

    move-object/from16 v26, v27

    invoke-direct/range {v21 .. v26}, Lher/mod/HerBadgesUI$14;-><init>([JJLandroid/widget/EditText;Ljava/lang/Runnable;)V

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v3, v2, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v8, 0x41000000    # 8.0f

    mul-float v10, v1, v8

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v14, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-interface/range {v27 .. v27}, Ljava/lang/Runnable;->run()V

    move-object/from16 v6, v28

    invoke-virtual {v0, v14, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    move-object/from16 v8, p3

    invoke-virtual {v0, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x1

    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v11, 0x41600000    # 14.0f

    mul-float/2addr v11, v1

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-virtual {v6, v12, v14, v11, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v11, v4, Lher/mod/HerTheme;->surfaceElevated:I

    const/high16 v12, 0x41900000    # 18.0f

    mul-float/2addr v1, v12

    invoke-static {v11, v3, v1}, Lher/mod/HerShapes;->squircleCard(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x8

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v1, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c"

    const/4 v7, 0x0

    invoke-static {v5, v4, v1, v3, v7}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v11

    const-string v1, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    const/4 v12, 0x1

    invoke-static {v5, v4, v1, v12, v7}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v14

    new-instance v1, Lher/mod/HerBadgesUI$15;

    move-object/from16 v7, v32

    invoke-direct {v1, v7, v6, v5, v4}, Lher/mod/HerBadgesUI$15;-><init>(Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/app/Activity;Lher/mod/HerTheme;)V

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v15, Lher/mod/HerBadgesUI$16;

    move-object v1, v0

    move-object v0, v15

    move-object v12, v1

    move-object v1, v7

    move-object/from16 v16, v12

    move-object/from16 v7, v31

    move v12, v2

    move-object/from16 v2, v29

    move-object/from16 p1, v9

    move v9, v3

    move-object v3, v8

    move-object v8, v4

    move-object v4, v6

    move-object/from16 v5, p0

    move-object v6, v8

    move-object v7, v14

    move-object/from16 v8, v31

    invoke-direct/range {v0 .. v8}, Lher/mod/HerBadgesUI$16;-><init>(Landroid/widget/EditText;[JLandroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/app/Activity;Lher/mod/HerTheme;Landroid/widget/TextView;Landroid/app/Dialog;)V

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    move-object/from16 v1, p1

    invoke-virtual {v1, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3fa00000    # 1.25f

    invoke-direct {v0, v9, v12, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v0, v16

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual/range {v33 .. v33}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {v11}, Landroid/widget/TextView;->performClick()Z

    :cond_6
    invoke-static {v0}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    move-object/from16 v1, v31

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_7
    :goto_3
    return-void
.end method
