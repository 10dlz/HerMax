.class public Lher/mod/DeletedArchiveActivity;
.super Landroid/app/Activity;
.source "DeletedArchiveActivity.java"


# instance fields
.field private filterMode:I

.field private listHost:Landroid/widget/LinearLayout;

.field private pal:Lher/mod/ModPrefs$Palette;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 24
    const/4 v0, 0x0

    iput v0, p0, Lher/mod/DeletedArchiveActivity;->filterMode:I

    return-void
.end method

.method private buildUi()V
    .locals 15

    .line 37
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 38
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 39
    iget-object v2, p0, Lher/mod/DeletedArchiveActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->bg:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 40
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 41
    const/high16 v3, 0x42280000    # 42.0f

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v3, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 44
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 45
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 46
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 48
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 49
    const-string v5, "\u2190"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 50
    const/high16 v5, 0x41a00000    # 20.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 51
    iget-object v5, p0, Lher/mod/DeletedArchiveActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v5, v5, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 52
    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {p0, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v4, v5, v7, v9, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 53
    iget-object v5, p0, Lher/mod/DeletedArchiveActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v5, v5, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 54
    invoke-static {v4}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 55
    new-instance v5, Lher/mod/DeletedArchiveActivity$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0}, Lher/mod/DeletedArchiveActivity$$ExternalSyntheticLambda0;-><init>(Lher/mod/DeletedArchiveActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 57
    const/16 v4, 0xc

    invoke-static {p0, v4, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 59
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 60
    const-string v5, "\u0410\u0440\u0445\u0438\u0432 \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0445 \u0438 \u043f\u0440\u0430\u0432\u043e\u043a"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 61
    iget-object v5, p0, Lher/mod/DeletedArchiveActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v5, v5, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 62
    const/high16 v5, 0x41980000    # 19.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 63
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v6, 0x2bc

    invoke-static {p0, v5, v6}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 64
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 65
    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 68
    const-string v5, "\u041e\u0447\u0438\u0441\u0442\u0438\u0442\u044c"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    const v5, -0xbc0a2

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 70
    const/high16 v5, 0x41480000    # 12.5f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 71
    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v9, 0x40e00000    # 7.0f

    invoke-static {p0, v9}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v9}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v4, v5, v10, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 72
    iget-object v5, p0, Lher/mod/DeletedArchiveActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v5, v5, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 73
    invoke-static {v4}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 74
    new-instance v5, Lher/mod/DeletedArchiveActivity$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0}, Lher/mod/DeletedArchiveActivity$$ExternalSyntheticLambda1;-><init>(Lher/mod/DeletedArchiveActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    const/16 v2, 0xe

    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 85
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 86
    const-string v5, "\u0423\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0435"

    const-string v8, "\u041f\u0440\u0430\u0432\u043a\u0438"

    const-string v9, "\u0412\u0441\u0435"

    filled-new-array {v9, v5, v8}, [Ljava/lang/String;

    move-result-object v5

    .line 87
    move v8, v3

    :goto_0
    const/4 v9, 0x3

    if-ge v8, v9, :cond_4

    .line 88
    nop

    .line 89
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 90
    aget-object v10, v5, v8

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 92
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v11, 0x258

    invoke-static {p0, v10, v11}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 93
    const/16 v10, 0x11

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 94
    iget v10, p0, Lher/mod/DeletedArchiveActivity;->filterMode:I

    if-ne v10, v8, :cond_0

    move v10, v1

    goto :goto_1

    :cond_0
    move v10, v3

    .line 95
    :goto_1
    iget-object v11, p0, Lher/mod/DeletedArchiveActivity;->pal:Lher/mod/ModPrefs$Palette;

    if-eqz v10, :cond_1

    iget v11, v11, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_2

    :cond_1
    iget v11, v11, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_2
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 96
    if-eqz v10, :cond_2

    iget-object v10, p0, Lher/mod/DeletedArchiveActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v10, v10, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_3

    :cond_2
    iget-object v10, p0, Lher/mod/DeletedArchiveActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v10, v10, Lher/mod/ModPrefs$Palette;->surface:I

    :goto_3
    invoke-static {p0, v10}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 97
    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {p0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {p0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {p0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v9, v11, v13, v10, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 98
    invoke-static {v9}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 99
    new-instance v10, Lher/mod/DeletedArchiveActivity$$ExternalSyntheticLambda2;

    invoke-direct {v10, p0, v8}, Lher/mod/DeletedArchiveActivity$$ExternalSyntheticLambda2;-><init>(Lher/mod/DeletedArchiveActivity;I)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 101
    if-lez v8, :cond_3

    invoke-static {p0, v12}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 102
    :cond_3
    invoke-virtual {v4, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 104
    :cond_4
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 105
    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 108
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lher/mod/DeletedArchiveActivity;->listHost:Landroid/widget/LinearLayout;

    .line 109
    iget-object v4, p0, Lher/mod/DeletedArchiveActivity;->listHost:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 110
    iget-object v1, p0, Lher/mod/DeletedArchiveActivity;->listHost:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 111
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v1, v4, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    invoke-virtual {p0, v0}, Lher/mod/DeletedArchiveActivity;->setContentView(Landroid/view/View;)V

    .line 114
    invoke-direct {p0}, Lher/mod/DeletedArchiveActivity;->refreshList()V

    .line 115
    return-void
.end method

.method private refreshList()V
    .locals 19

    .line 118
    move-object/from16 v0, p0

    iget-object v1, v0, Lher/mod/DeletedArchiveActivity;->listHost:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 119
    invoke-static/range {p0 .. p0}, Lher/mod/ModAyu;->getArchiveSnapshot(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 120
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "dd.MM HH:mm:ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 121
    nop

    .line 123
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/high16 v6, 0x41600000    # 14.0f

    const/4 v7, 0x1

    if-eqz v5, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lher/mod/ModAyu$ArchiveEntry;

    .line 124
    iget v8, v0, Lher/mod/DeletedArchiveActivity;->filterMode:I

    const-string v9, "del"

    if-ne v8, v7, :cond_0

    iget-object v8, v5, Lher/mod/ModAyu$ArchiveEntry;->kind:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    goto :goto_0

    .line 125
    :cond_0
    iget v8, v0, Lher/mod/DeletedArchiveActivity;->filterMode:I

    const/4 v10, 0x2

    if-ne v8, v10, :cond_1

    const-string v8, "edit"

    iget-object v10, v5, Lher/mod/ModAyu$ArchiveEntry;->kind:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1

    goto :goto_0

    .line 126
    :cond_1
    add-int/lit8 v4, v4, 0x1

    .line 128
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 129
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 130
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v10

    .line 131
    iget-object v11, v0, Lher/mod/DeletedArchiveActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v11, v11, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static {v11, v10}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v10

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getCardRadiusDp(Landroid/content/Context;)I

    move-result v11

    int-to-float v11, v11

    invoke-static {v0, v10, v11}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 132
    invoke-static {v0, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    .line 133
    invoke-virtual {v8, v10, v10, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 134
    invoke-static {v8}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 136
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 137
    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 138
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 139
    iget-object v12, v5, Lher/mod/ModAyu$ArchiveEntry;->kind:Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    .line 140
    if-eqz v9, :cond_2

    const-string v12, "\ud83d\uddd1 \u0423\u0414\u0410\u041b\u0415\u041d\u041e"

    goto :goto_1

    :cond_2
    const-string v12, "\u270f\ufe0f \u0418\u0417\u041c\u0415\u041d\u0415\u041d\u041e"

    :goto_1
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 141
    if-eqz v9, :cond_3

    const v12, -0xbc0a2

    goto :goto_2

    :cond_3
    iget-object v12, v0, Lher/mod/DeletedArchiveActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v12, v12, Lher/mod/ModPrefs$Palette;->accent:I

    :goto_2
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 142
    const/high16 v12, 0x41380000    # 11.5f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 143
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v14, 0x2bc

    invoke-static {v0, v13, v14}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 144
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v13, v3, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 147
    iget-wide v13, v5, Lher/mod/ModAyu$ArchiveEntry;->timeMs:J

    const-wide/16 v16, 0x0

    cmp-long v13, v13, v16

    const-string v14, ""

    if-lez v13, :cond_4

    new-instance v13, Ljava/util/Date;

    move/from16 v18, v4

    iget-wide v3, v5, Lher/mod/ModAyu$ArchiveEntry;->timeMs:J

    invoke-direct {v13, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v13}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_4
    move/from16 v18, v4

    move-object v3, v14

    .line 148
    :goto_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v6, v5, Lher/mod/ModAyu$ArchiveEntry;->senderUid:J

    cmp-long v6, v6, v16

    if-lez v6, :cond_5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "UID "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v13, v5, Lher/mod/ModAyu$ArchiveEntry;->senderUid:J

    invoke-virtual {v6, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v13, " \u2022 "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    :cond_5
    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    iget-object v3, v0, Lher/mod/DeletedArchiveActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v3, v3, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 150
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 151
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 152
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    const/4 v3, 0x6

    const/4 v4, 0x1

    invoke-static {v0, v4, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 156
    if-eqz v9, :cond_6

    iget-object v4, v5, Lher/mod/ModAyu$ArchiveEntry;->text:Ljava/lang/String;

    goto :goto_4

    :cond_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0411\u044b\u043b\u043e: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, v5, Lher/mod/ModAyu$ArchiveEntry;->text:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "\n\u0421\u0442\u0430\u043b\u043e: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, v5, Lher/mod/ModAyu$ArchiveEntry;->newText:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    iget-object v4, v0, Lher/mod/DeletedArchiveActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v4, v4, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 158
    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 159
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
    new-instance v3, Lher/mod/DeletedArchiveActivity$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0, v5}, Lher/mod/DeletedArchiveActivity$$ExternalSyntheticLambda3;-><init>(Lher/mod/DeletedArchiveActivity;Lher/mod/ModAyu$ArchiveEntry;)V

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 164
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v0, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 165
    iget-object v4, v0, Lher/mod/DeletedArchiveActivity;->listHost:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    move/from16 v4, v18

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 168
    :cond_7
    if-nez v4, :cond_8

    .line 169
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 170
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 171
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 172
    iget-object v3, v0, Lher/mod/DeletedArchiveActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v3, v3, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getCardRadiusDp(Landroid/content/Context;)I

    move-result v4

    int-to-float v4, v4

    invoke-static {v0, v3, v4}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 173
    const/high16 v3, 0x41c00000    # 24.0f

    invoke-static {v0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 174
    invoke-virtual {v1, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-static {v0}, Lher/mod/ModCat;->buildArchiveCatView(Landroid/content/Context;)Landroid/widget/ImageView;

    move-result-object v3

    if-eqz v3, :cond_cat_skip

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_cat_skip
    .line 175
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 176
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 177
    iget-object v2, v0, Lher/mod/DeletedArchiveActivity;->pal:Lher/mod/ModPrefs$Palette;

    iget v2, v2, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 178
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 179
    const-string v2, "\u041f\u043e\u043a\u0430 \u0437\u0434\u0435\u0441\u044c \u043f\u0443\u0441\u0442\u043e.\n\u0423\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0435 \u0438\u043b\u0438 \u0438\u0437\u043c\u0435\u043d\u0451\u043d\u043d\u044b\u0435 \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a\u043e\u043c \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f \u0441\u0440\u0430\u0437\u0443 \u043f\u043e\u044f\u0432\u044f\u0442\u0441\u044f \u0432 \u044d\u0442\u043e\u043c \u0430\u0440\u0445\u0438\u0432\u0435."

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 181
    iget-object v2, v0, Lher/mod/DeletedArchiveActivity;->listHost:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 183
    :cond_8
    return-void
.end method


# virtual methods
.method synthetic lambda$buildUi$0$her-mod-DeletedArchiveActivity(Landroid/view/View;)V
    .locals 0

    .line 55
    invoke-virtual {p0}, Lher/mod/DeletedArchiveActivity;->finish()V

    return-void
.end method

.method synthetic lambda$buildUi$1$her-mod-DeletedArchiveActivity(Landroid/view/View;)V
    .locals 1

    .line 75
    invoke-static {p0}, Lher/mod/ModAyu;->clearArchive(Landroid/content/Context;)V

    .line 76
    const-string p1, "\u0410\u0440\u0445\u0438\u0432 \u043e\u0447\u0438\u0449\u0435\u043d"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 77
    invoke-direct {p0}, Lher/mod/DeletedArchiveActivity;->refreshList()V

    .line 78
    return-void
.end method

.method synthetic lambda$buildUi$2$her-mod-DeletedArchiveActivity(ILandroid/view/View;)V
    .locals 0

    .line 99
    iput p1, p0, Lher/mod/DeletedArchiveActivity;->filterMode:I

    invoke-direct {p0}, Lher/mod/DeletedArchiveActivity;->buildUi()V

    return-void
.end method

.method synthetic lambda$refreshList$3$her-mod-DeletedArchiveActivity(Lher/mod/ModAyu$ArchiveEntry;Landroid/view/View;)V
    .locals 1

    .line 161
    iget-object p1, p1, Lher/mod/ModAyu$ArchiveEntry;->text:Ljava/lang/String;

    const-string p2, "\u0422\u0435\u043a\u0441\u0442 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d"

    const-string v0, "HerMax"

    invoke-static {p0, v0, p1, p2}, Lher/mod/ModCore;->copyToClipboard(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 30
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 31
    invoke-static {p0}, Lher/mod/ModZoom;->applyToContext(Landroid/content/Context;)V

    .line 32
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object p1

    iput-object p1, p0, Lher/mod/DeletedArchiveActivity;->pal:Lher/mod/ModPrefs$Palette;

    .line 33
    invoke-direct {p0}, Lher/mod/DeletedArchiveActivity;->buildUi()V

    .line 34
    return-void
.end method
