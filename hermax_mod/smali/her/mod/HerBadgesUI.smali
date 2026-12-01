.class public final Lher/mod/HerBadgesUI;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Landroid/widget/TextView;II)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lher/mod/HerBadgesUI;->stylePill(Landroid/content/Context;Landroid/widget/TextView;II)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, Lher/mod/HerBadgesUI;->rebuildSettingsIfPossible(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Lher/mod/HerBadgesCatalog$BadgeDef;Z)Landroid/widget/LinearLayout;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lher/mod/HerBadgesUI;->makeBadgeChipPill(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Lher/mod/HerBadgesCatalog$BadgeDef;Z)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method public static appendSettingsBadgesSection(Landroid/app/Activity;Landroid/widget/LinearLayout;Lher/mod/ModPrefs$Palette;)V
    .locals 25

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    if-eqz v10, :cond_6

    if-eqz v11, :cond_6

    if-nez v12, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v7

    const/4 v13, 0x1

    const/4 v14, 0x0

    invoke-static {v10, v7, v8, v13, v14}, Lher/mod/HerBadgesV3;->getOrderedBadgeIds(Landroid/content/Context;JZI)Ljava/util/List;

    move-result-object v0

    const/16 v1, 0xc

    invoke-static {v10, v13, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0410\u043a\u0442\u0438\u0432\u043d\u044b\u0435 \u0437\u043d\u0430\u0447\u043a\u0438 ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u0438\u0437 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lher/mod/HerBadgesCatalog;->BADGES:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v15, ")"

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, v12, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41580000    # 13.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v9, 0x8

    invoke-static {v10, v13, v9}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, v10}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v14}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v6, 0x6

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lher/mod/HerBadgesCatalog;->get(Ljava/lang/String;)Lher/mod/HerBadgesCatalog$BadgeDef;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    if-lez v5, :cond_2

    invoke-static {v10, v6, v13}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_2
    invoke-static {v10, v12, v4, v14}, Lher/mod/HerBadgesUI;->makeBadgeChipPill(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Lher/mod/HerBadgesCatalog$BadgeDef;Z)Landroid/widget/LinearLayout;

    move-result-object v5

    new-instance v6, Lher/mod/HerBadgesUI$3;

    invoke-direct {v6, v10, v4}, Lher/mod/HerBadgesUI$3;-><init>(Landroid/app/Activity;Lher/mod/HerBadgesCatalog$BadgeDef;)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_3
    invoke-virtual {v1, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v0, 0xe

    invoke-static {v10, v13, v0}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v0, v12, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {v10, v0, v1}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v10, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v5, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "\u0410\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u044f \u043a\u043e\u0434\u0430 \u0438\u043b\u0438 \u0441\u0441\u044b\u043b\u043a\u0438 (\u043f\u0440\u043e\u0444\u0438\u043b\u044c, \u0433\u0440\u0443\u043f\u043f\u0430, \u043a\u0430\u043d\u0430\u043b)"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v1, v12, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "\u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u043a\u043e\u0434 \u0444\u043e\u0440\u043c\u0430\u0442\u0430 ABCD_123FHG456, \u0441\u0441\u044b\u043b\u043a\u0443 herstore.pages.dev/#hermax-code=... \u0438\u043b\u0438 \u0441\u0442\u0430\u0440\u044b\u0439 HMX1-\u0442\u043e\u043a\u0435\u043d."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v1, v12, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const v1, 0x413ccccd    # 11.8f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v10, v13, v9}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "\u041a\u043e\u0434: ABCD_123FHG456"

    const-string v1, ""

    invoke-static {v10, v12, v0, v1}, Lher/mod/HerBadgesUI;->makeInput(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v10, v13, v9}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-array v2, v13, [Z

    aput-boolean v14, v2, v14

    const-string v0, "ID \u0433\u0440\u0443\u043f\u043f\u044b/\u043a\u0430\u043d\u0430\u043b\u0430 (\u043d\u0430\u043f\u0440. -70123456789)"

    invoke-static {v10, v12, v0, v1}, Lher/mod/HerBadgesUI;->makeInput(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v1

    const/16 v0, 0x1002

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setInputType(I)V

    move-object/from16 v16, v5

    invoke-static/range {p0 .. p0}, Lher/mod/HerBadgesV3;->getLastViewedChatId(Landroid/content/Context;)J

    move-result-wide v4

    const-wide/16 v17, 0x0

    cmp-long v0, v4, v17

    if-eqz v0, :cond_4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v14, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v0, :cond_5

    invoke-static {v10, v13, v6}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041f\u043e\u0434\u0441\u0442\u0430\u0432\u0438\u0442\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044b\u0439 \u0447\u0430\u0442 ("

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v6, v12, Lher/mod/ModPrefs$Palette;->surface:I

    iget v9, v12, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v10, v0, v6, v9}, Lher/mod/HerBadgesUI;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v9, Lher/mod/HerBadgesUI$4;

    invoke-direct {v9, v1, v4, v5}, Lher/mod/HerBadgesUI$4;-><init>(Landroid/widget/EditText;J)V

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    :cond_5
    const/high16 v6, 0x41400000    # 12.0f

    :goto_1
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v0, v12, Lher/mod/ModPrefs$Palette;->accent:I

    iget v4, v12, Lher/mod/ModPrefs$Palette;->onAccent:I

    const-string v5, "\u041c\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c"

    invoke-static {v10, v5, v0, v4}, Lher/mod/HerBadgesUI;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    iget v0, v12, Lher/mod/ModPrefs$Palette;->surface:I

    iget v4, v12, Lher/mod/ModPrefs$Palette;->ink:I

    const-string v6, "\u0413\u0440\u0443\u043f\u043f\u0430 / \u041a\u0430\u043d\u0430\u043b"

    invoke-static {v10, v6, v0, v4}, Lher/mod/HerBadgesUI;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    move-object/from16 v19, v1

    const/4 v1, 0x0

    invoke-direct {v0, v1, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lher/mod/HerBadgesUI$5;

    move-object v0, v1

    move-object v13, v1

    move-object v1, v2

    move-object/from16 v20, v2

    move-object v2, v6

    move-object/from16 v21, v3

    move-object/from16 v3, p0

    move-object/from16 v22, v15

    const/high16 v15, 0x41400000    # 12.0f

    move-object v4, v5

    move-object v11, v5

    move-object/from16 v15, v16

    move-object/from16 v5, p2

    move-wide/from16 v23, v7

    const/4 v8, 0x6

    move-object v7, v6

    move-object v6, v14

    invoke-direct/range {v0 .. v6}, Lher/mod/HerBadgesUI$5;-><init>([ZLandroid/widget/TextView;Landroid/app/Activity;Landroid/widget/TextView;Lher/mod/ModPrefs$Palette;Landroid/widget/LinearLayout;)V

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v0, 0x8

    const/4 v1, 0x1

    invoke-static {v10, v0, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v15, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v10, v1, v8}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v15, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v9, 0x8

    invoke-static {v10, v1, v9}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget v0, v12, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {v15, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget v0, v12, Lher/mod/ModPrefs$Palette;->accent:I

    iget v1, v12, Lher/mod/ModPrefs$Palette;->onAccent:I

    const-string v2, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0437\u043d\u0430\u0447\u043e\u043a"

    invoke-static {v10, v2, v0, v1}, Lher/mod/HerBadgesUI;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v11

    new-instance v13, Lher/mod/HerBadgesUI$6;

    move-object v0, v13

    move-object/from16 v1, v21

    move-object/from16 v2, p0

    move-wide/from16 v3, v23

    move-object/from16 v5, v20

    move-object/from16 v6, v19

    move-object v7, v11

    move v14, v9

    move-object/from16 v9, p2

    invoke-direct/range {v0 .. v9}, Lher/mod/HerBadgesUI$6;-><init>(Landroid/widget/EditText;Landroid/app/Activity;J[ZLandroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Lher/mod/ModPrefs$Palette;)V

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v15, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, p1

    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v1, 0xa

    const/4 v2, 0x1

    invoke-static {v10, v2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v3, v12, Lher/mod/ModPrefs$Palette;->accentSoft:I

    iget v4, v12, Lher/mod/ModPrefs$Palette;->accent:I

    const-string v5, "\u0412\u0441\u0435 34 \u0437\u043d\u0430\u0447\u043a\u0430"

    invoke-static {v10, v5, v3, v4}, Lher/mod/HerBadgesUI;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v4, v2, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lher/mod/HerBadgesUI$7;

    invoke-direct {v2, v10}, Lher/mod/HerBadgesUI$7;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041e\u0431\u043b\u0430\u043a\u043e ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static/range {p0 .. p0}, Lher/mod/HerBadgesV3;->getLoadedCloudPeerCount(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v4, v22

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v4, v12, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    iget v5, v12, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-static {v10, v2, v4, v5}, Lher/mod/HerBadgesUI;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    invoke-direct {v4, v7, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Lher/mod/HerBadgesUI$8;

    invoke-direct {v4, v2, v10}, Lher/mod/HerBadgesUI$8;-><init>(Landroid/widget/TextView;Landroid/app/Activity;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v3, 0x1

    invoke-static {v10, v14, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_6
    :goto_2
    return-void
.end method

.method public static buildProfileBadgesStrip(Landroid/content/Context;JZ)Landroid/view/View;
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    const-wide/16 v1, 0x0

    cmp-long v1, p1, v1

    if-nez v1, :cond_0

    if-nez p3, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    invoke-static {p0, p1, p2, p3, v1}, Lher/mod/HerBadgesV3;->getOrderedBadgeIds(Landroid/content/Context;JZI)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1

    return-object v0

    :cond_1
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object p2

    new-instance p3, Landroid/widget/HorizontalScrollView;

    invoke-direct {p3, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    move v3, v1

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_4

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lher/mod/HerBadgesCatalog;->get(Ljava/lang/String;)Lher/mod/HerBadgesCatalog$BadgeDef;

    move-result-object v4

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    if-lez v5, :cond_3

    const/4 v5, 0x6

    const/4 v6, 0x1

    invoke-static {p0, v5, v6}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_3
    invoke-static {p0, p2, v4, v1}, Lher/mod/HerBadgesUI;->makeBadgeChipPill(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Lher/mod/HerBadgesCatalog$BadgeDef;Z)Landroid/widget/LinearLayout;

    move-result-object v5

    new-instance v6, Lher/mod/HerBadgesUI$1;

    invoke-direct {v6, p0, v4}, Lher/mod/HerBadgesUI$1;-><init>(Landroid/content/Context;Lher/mod/HerBadgesCatalog$BadgeDef;)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p0

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    invoke-virtual {p3, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    return-object p3

    :cond_6
    :goto_2
    return-object v0
.end method

.method private static findActivity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 1

    nop

    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static makeBadgeChipPill(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Lher/mod/HerBadgesCatalog$BadgeDef;Z)Landroid/widget/LinearLayout;
    .locals 4

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget v1, p1, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    const/16 v2, 0xb9

    invoke-static {p0}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v1

    invoke-static {p0, v1}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41300000    # 11.0f

    if-eqz p3, :cond_0

    const/high16 v2, 0x41100000    # 9.0f

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    if-eqz p3, :cond_1

    const/high16 v3, 0x40a00000    # 5.0f

    goto :goto_1

    :cond_1
    const/high16 v3, 0x40c00000    # 6.0f

    :goto_1
    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-static {v0}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    if-eqz p3, :cond_2

    const/high16 v2, 0x41800000    # 16.0f

    goto :goto_2

    :cond_2
    const/high16 v2, 0x41900000    # 18.0f

    :goto_2
    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p2, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    invoke-static {p0, v3, v2}, Lher/mod/HerBadgesV3;->getBadgeDrawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x6

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object p0, p2, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p0, p1, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p3, :cond_3

    const/high16 p0, 0x41380000    # 11.5f

    goto :goto_3

    :cond_3
    const/high16 p0, 0x41480000    # 12.5f

    :goto_3
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private static makeInput(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 1

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget p2, p1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHintTextColor(I)V

    iget p2, p1, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextColor(I)V

    const/high16 p2, 0x41580000    # 13.5f

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextSize(F)V

    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setSingleLine(Z)V

    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget p1, p1, Lher/mod/ModPrefs$Palette;->surface:I

    const/high16 p2, 0x41600000    # 14.0f

    invoke-static {p0, p1, p2}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p1, 0x41400000    # 12.0f

    invoke-static {p0, p1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p1

    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p0, p2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p1, p0, p1, p0}, Landroid/widget/EditText;->setPadding(IIII)V

    return-object v0
.end method

.method private static makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x41580000    # 13.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-static {p0, v0, p2, p3}, Lher/mod/HerBadgesUI;->stylePill(Landroid/content/Context;Landroid/widget/TextView;II)V

    const/high16 p1, 0x41600000    # 14.0f

    invoke-static {p0, p1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p1

    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p0, p2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p1, p0, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-static {v0}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    return-object v0
.end method

.method private static rebuildSettingsIfPossible(Landroid/app/Activity;)V
    .locals 4

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "her.mod.SettingsActivity"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "buildScreen"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    return-void
.end method

.method public static showAllBadgesDialog(Landroid/content/Context;)V
    .locals 15

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lher/mod/HerBadgesUI;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_1

    :cond_1
    nop

    nop

    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v3, v0, Lher/mod/ModPrefs$Palette;->surface:I

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {p0, v3, v4}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u041a\u0430\u0442\u0430\u043b\u043e\u0433 \u0437\u043d\u0430\u0447\u043a\u043e\u0432 HerMax ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lher/mod/HerBadgesCatalog;->BADGES:Ljava/util/LinkedHashMap;

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v4, v0, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x418c0000    # 17.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "\u0421\u0442\u0438\u043b\u044c Material You 3 Duotone \u2022 \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u043d\u0430 \u0437\u043d\u0430\u0447\u043e\u043a \u0434\u043b\u044f \u043e\u043f\u0438\u0441\u0430\u043d\u0438\u044f"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v4, v0, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v3, 0xa

    invoke-static {p0, v2, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    sget-object v8, Lher/mod/HerBadgesCatalog;->BADGES:Ljava/util/LinkedHashMap;

    invoke-virtual {v8}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lher/mod/HerBadgesCatalog$BadgeDef;

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget v11, v0, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {p0, v11, v12}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {p0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v10, v11, v11, v11, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-static {v10}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    const/high16 v11, 0x41e00000    # 28.0f

    invoke-static {p0, v11}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget-object v13, v9, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    invoke-static {p0, v13, v11}, Lher/mod/HerBadgesV3;->getBadgeDrawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0, v3, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v14, v9, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "  ("

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget-object v14, v9, Lher/mod/HerBadgesCatalog$BadgeDef;->category:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v13, v0, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v13, 0x41580000    # 13.5f

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v13, v9, Lher/mod/HerBadgesCatalog$BadgeDef;->descRu:Ljava/lang/String;

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v13, v0, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextColor(I)V

    const v13, 0x413ccccd    # 11.8f

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v12, v6, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v11, Lher/mod/HerBadgesUI$9;

    invoke-direct {v11, p0, v9}, Lher/mod/HerBadgesUI$9;-><init>(Landroid/content/Context;Lher/mod/HerBadgesCatalog$BadgeDef;)V

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v9, 0x6

    invoke-static {p0, v2, v9}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_0

    :cond_2
    invoke-virtual {v4, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x43b40000    # 360.0f

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v3, 0xc

    invoke-static {p0, v2, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    iget v3, v0, Lher/mod/ModPrefs$Palette;->accent:I

    iget v0, v0, Lher/mod/ModPrefs$Palette;->onAccent:I

    const-string v4, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-static {p0, v4, v3, v0}, Lher/mod/HerBadgesUI;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    new-instance v0, Lher/mod/HerBadgesUI$10;

    invoke-direct {v0, v2}, Lher/mod/HerBadgesUI$10;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    invoke-virtual {v2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {v2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const v0, 0x106000d

    invoke-virtual {p0, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    :cond_3
    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method public static showBadgeDetailDialog(Landroid/content/Context;Lher/mod/HerBadgesCatalog$BadgeDef;)V
    .locals 10

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-static {p0}, Lher/mod/HerBadgesUI;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_0

    :cond_1
    nop

    invoke-static {v0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object p0

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v3, p0, Lher/mod/ModPrefs$Palette;->surface:I

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {v0, v3, v4}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {v0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x42280000    # 42.0f

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget-object v7, p1, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    invoke-static {v0, v7, v5}, Lher/mod/HerBadgesV3;->getBadgeDrawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v5, 0xe

    invoke-static {v0, v5, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v8, p1, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v8, p0, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41900000    # 18.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p1, Lher/mod/HerBadgesCatalog$BadgeDef;->category:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "  \u2022  #"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, p1, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v8, p0, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v4, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0, v1, v5}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object p1, p1, Lher/mod/HerBadgesCatalog$BadgeDef;->descRu:Ljava/lang/String;

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p1, p0, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41580000    # 13.5f

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 p1, 0x40000000    # 2.0f

    invoke-static {v0, p1}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v3, p1, v9}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 p1, 0x12

    invoke-static {v0, v1, p1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iget v1, p0, Lher/mod/ModPrefs$Palette;->accent:I

    iget p0, p0, Lher/mod/ModPrefs$Palette;->onAccent:I

    const-string v3, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    invoke-static {v0, v3, v1, p0}, Lher/mod/HerBadgesUI;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    new-instance v0, Lher/mod/HerBadgesUI$2;

    invoke-direct {v0, p1}, Lher/mod/HerBadgesUI$2;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const p1, 0x106000d

    invoke-virtual {p0, p1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    :cond_2
    return-void

    :cond_3
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u2014 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lher/mod/HerBadgesCatalog$BadgeDef;->descRu:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method public static showRedeemModal(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/Runnable;)V
    .locals 29

    move-object/from16 v12, p0

    move-object/from16 v7, p4

    if-eqz v12, :cond_e

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_a

    :cond_0
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v13

    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v8

    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x1

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v0, v13, Lher/mod/ModPrefs$Palette;->surface:I

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-static {v12, v0, v1}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v12, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v14, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v12}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {v12, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    const-string v2, "supporter"

    invoke-static {v12, v2, v1}, Lher/mod/HerBadgesV3;->getBadgeDrawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v6, 0xc

    invoke-static {v12, v6, v15}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "\u0410\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u044f \u043a\u043e\u0434\u0430 HerMax"

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, v13, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u0435\u043c \u043a\u043e\u0434..."

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, v13, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const v2, 0x41433333    # 12.2f

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v2, v10, v3, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x8

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/16 v0, 0xa

    const/4 v6, 0x1

    invoke-static {v12, v6, v0}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v12, v6, v0}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v18, ""

    if-eqz p1, :cond_1

    move-object/from16 v0, p1

    goto :goto_0

    :cond_1
    move-object/from16 v0, v18

    :goto_0
    const-string v3, "ABCD_123FHG456"

    invoke-static {v12, v13, v3, v0}, Lher/mod/HerBadgesUI;->makeInput(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v6

    invoke-virtual {v14, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v0, 0x1

    invoke-static {v12, v0, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-wide/16 v19, 0x0

    cmp-long v3, p2, v19

    if-gez v3, :cond_2

    move/from16 v21, v0

    goto :goto_1

    :cond_2
    move/from16 v21, v10

    :goto_1
    new-array v15, v0, [Z

    aput-boolean v21, v15, v10

    if-gez v3, :cond_3

    move-wide/from16 v23, p2

    goto :goto_2

    :cond_3
    invoke-static/range {p0 .. p0}, Lher/mod/HerBadgesV3;->getLastViewedChatId(Landroid/content/Context;)J

    move-result-wide v23

    :goto_2
    cmp-long v0, v23, v19

    if-eqz v0, :cond_4

    invoke-static/range {v23 .. v24}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_4
    move-object/from16 v0, v18

    :goto_3
    const-string v3, "ID \u0433\u0440\u0443\u043f\u043f\u044b/\u043a\u0430\u043d\u0430\u043b\u0430 (\u043d\u0430\u043f\u0440. -70...)"

    invoke-static {v12, v13, v3, v0}, Lher/mod/HerBadgesUI;->makeInput(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    const/16 v0, 0x1002

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setInputType(I)V

    if-eqz v21, :cond_5

    move v0, v10

    goto :goto_4

    :cond_5
    move v0, v1

    :goto_4
    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setVisibility(I)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    if-eqz v21, :cond_6

    iget v1, v13, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    goto :goto_5

    :cond_6
    iget v1, v13, Lher/mod/ModPrefs$Palette;->accent:I

    :goto_5
    if-eqz v21, :cond_7

    iget v10, v13, Lher/mod/ModPrefs$Palette;->ink:I

    goto :goto_6

    :cond_7
    iget v10, v13, Lher/mod/ModPrefs$Palette;->onAccent:I

    :goto_6
    move-object/from16 v23, v0

    const-string v0, "\u041c\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c"

    invoke-static {v12, v0, v1, v10}, Lher/mod/HerBadgesUI;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    if-eqz v21, :cond_8

    iget v0, v13, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_7

    :cond_8
    iget v0, v13, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_7
    if-eqz v21, :cond_9

    iget v1, v13, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_8

    :cond_9
    iget v1, v13, Lher/mod/ModPrefs$Palette;->ink:I

    :goto_8
    move-object/from16 v21, v2

    const-string v2, "\u0413\u0440\u0443\u043f\u043f\u0430 / \u041a\u0430\u043d\u0430\u043b"

    invoke-static {v12, v2, v0, v1}, Lher/mod/HerBadgesUI;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v17, v3

    move-object/from16 v24, v4

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v3, -0x2

    const/4 v4, 0x0

    invoke-direct {v0, v4, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v4, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Lher/mod/HerBadgesUI$11;

    move-object/from16 v1, v23

    move-object v0, v4

    move-wide/from16 v25, v8

    move-object/from16 v23, v11

    const/16 v8, 0x8

    move-object v11, v1

    move-object v1, v15

    move-object v9, v2

    move-object/from16 v19, v21

    move-object/from16 v21, v17

    move-object/from16 v3, p0

    move-object v8, v4

    move-object/from16 v17, v24

    move-object v4, v10

    move-object/from16 v27, v5

    move-object v5, v13

    move-object/from16 v16, v6

    move-object/from16 v28, v15

    const/16 v15, 0xc

    move-object/from16 v6, v21

    invoke-direct/range {v0 .. v6}, Lher/mod/HerBadgesUI$11;-><init>([ZLandroid/widget/TextView;Landroid/app/Activity;Landroid/widget/TextView;Lher/mod/ModPrefs$Palette;Landroid/widget/EditText;)V

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v0, 0x1

    const/16 v8, 0x8

    invoke-static {v12, v8, v0}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v14, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v12, v0, v8}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v9, v21

    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v12, v0, v15}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, v12}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v14}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v15

    if-eqz v7, :cond_a

    new-instance v0, Lher/mod/HerBadgesUI$12;

    invoke-direct {v0, v7}, Lher/mod/HerBadgesUI$12;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v15, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    :cond_a
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v0, v13, Lher/mod/ModPrefs$Palette;->accent:I

    iget v1, v13, Lher/mod/ModPrefs$Palette;->onAccent:I

    const-string v2, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    invoke-static {v12, v2, v0, v1}, Lher/mod/HerBadgesUI;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    iget v0, v13, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    iget v1, v13, Lher/mod/ModPrefs$Palette;->ink:I

    const-string v2, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-static {v12, v2, v0, v1}, Lher/mod/HerBadgesUI;->makePillButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v1, 0x3fb33333    # 1.4f

    const/4 v2, -0x2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v3, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lher/mod/HerBadgesUI$13;

    invoke-direct {v0, v15}, Lher/mod/HerBadgesUI$13;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v7, Lher/mod/HerBadgesUI$14;

    move-object v0, v7

    move-object/from16 v1, v16

    move-object/from16 v2, p0

    move-wide/from16 v3, p2

    move-object/from16 v5, v28

    move-object/from16 v16, v13

    move-object/from16 v20, v14

    move-object v13, v6

    move-object v14, v7

    move-wide/from16 v6, v25

    move-object v8, v9

    move-object v9, v10

    move-object v12, v10

    move-object v10, v15

    move-object/from16 v22, v15

    move-object/from16 v21, v23

    move-object v15, v11

    move-object/from16 v11, v17

    invoke-direct/range {v0 .. v11}, Lher/mod/HerBadgesUI$14;-><init>(Landroid/widget/EditText;Landroid/app/Activity;J[ZJLandroid/widget/EditText;Landroid/widget/TextView;Landroid/app/AlertDialog;Landroid/widget/TextView;)V

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v15, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v0, v12

    const/16 v1, 0x8

    const/4 v2, 0x1

    move-object/from16 v5, p0

    invoke-static {v5, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, v20

    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual/range {v22 .. v22}, Landroid/app/AlertDialog;->show()V

    invoke-virtual/range {v22 .. v22}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual/range {v22 .. v22}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    :cond_b
    if-eqz p1, :cond_c

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v18

    :cond_c
    move-object/from16 v7, v18

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HMX1-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    new-instance v8, Lher/mod/HerBadgesUI$15;

    move-object v0, v8

    move-object/from16 v1, v27

    move-object/from16 v2, v17

    move-object/from16 v3, v19

    move-object/from16 v4, v21

    move-object/from16 v5, p0

    move-object/from16 v6, v16

    invoke-direct/range {v0 .. v6}, Lher/mod/HerBadgesUI$15;-><init>(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)V

    const/4 v0, 0x0

    invoke-static {v7, v0, v8}, Lher/mod/HerBadgesV3;->inspectCodeAsync(Ljava/lang/String;Ljava/lang/Runnable;Lher/mod/HerBadgesV3$InspectCallback;)V

    goto :goto_9

    :cond_d
    const-string v0, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u0438\u043b\u0438 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u043a\u043e\u0434 \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u0438"

    move-object/from16 v1, v17

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_9
    return-void

    :cond_e
    :goto_a
    return-void
.end method

.method private static stylePill(Landroid/content/Context;Landroid/widget/TextView;II)V
    .locals 0

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {p0, p2}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
