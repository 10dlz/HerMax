.class public final Lher/mod/ModStreaksV2;
.super Ljava/lang/Object;
.source "ModStreaksV2.java"


# static fields
.field private static final BANNER_VIEW_ID:I = 0x7f610035

.field private static final KEY_BANNER_DISMISSED:Ljava/lang/String; = "streak_banner_dismissed_v2"

.field public static final KEY_FREEZE_COUNT:Ljava/lang/String; = "streak_freeze_count"

.field public static final KEY_SHOW_BANNER:Ljava/lang/String; = "show_streak_banner"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachChatsWidgetBanner(Ljava/lang/Object;Landroid/view/View;)V
    .locals 2

    .line 50
    if-nez p1, :cond_0

    return-void

    .line 52
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 53
    if-eqz p0, :cond_4

    const-string v0, "streaks_enabled"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 54
    :cond_1
    invoke-static {p0}, Lher/mod/ModStreaksV2;->isBannerEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "streak_banner_dismissed_v2"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 56
    :cond_2
    new-instance v0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, p0}, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda1;-><init>(Landroid/view/View;Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 54
    :cond_3
    :goto_0
    return-void

    .line 53
    :cond_4
    :goto_1
    return-void

    .line 93
    :catchall_0
    move-exception p0

    :goto_2
    nop

    .line 94
    return-void
.end method

.method public static attachFreezeButton(Landroid/app/Activity;Landroid/widget/LinearLayout;JLandroid/app/AlertDialog;)V
    .locals 5

    .line 358
    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 360
    :cond_0
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v0

    .line 361
    invoke-static {p0}, Lher/mod/ModStreaksV2;->getFreezeCount(Landroid/content/Context;)I

    move-result v1

    .line 362
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 363
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u2744\ufe0f \u0417\u0430\u043c\u043e\u0440\u043e\u0437\u043a\u0430 ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ")"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 364
    iget v0, v0, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 365
    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 366
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v1, 0x258

    invoke-static {p0, v0, v1}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 367
    const v0, -0xf15a17

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 368
    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v1, v4, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 369
    invoke-static {v2}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 370
    new-instance v0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2, p3, p4}, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;JLandroid/app/AlertDialog;)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 374
    const/4 p2, 0x0

    invoke-virtual {p1, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 375
    const/16 p2, 0x8

    const/4 p3, 0x1

    invoke-static {p0, p2, p3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 376
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 377
    return-void

    .line 358
    :cond_1
    :goto_1
    return-void
.end method

.method private static buildDiscoveryBanner(Landroid/content/Context;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;
    .locals 14

    .line 111
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v0

    .line 112
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 113
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 114
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 116
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    iget v5, v0, Lher/mod/ModPrefs$Palette;->flameBg:I

    .line 119
    iget-boolean v6, v0, Lher/mod/ModPrefs$Palette;->dark:Z

    const/16 v7, 0xeb

    if-eqz v6, :cond_0

    move v6, v7

    goto :goto_0

    :cond_0
    const/16 v6, 0xf5

    :goto_0
    invoke-static {v5, v6}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v5

    iget v6, v0, Lher/mod/ModPrefs$Palette;->accentSoft:I

    .line 120
    iget-boolean v8, v0, Lher/mod/ModPrefs$Palette;->dark:Z

    if-eqz v8, :cond_1

    const/16 v7, 0xe1

    :cond_1
    invoke-static {v6, v7}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v6

    filled-new-array {v5, v6}, [I

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 122
    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {p0, v4}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 123
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {p0, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    iget v6, v0, Lher/mod/ModPrefs$Palette;->flameInk:I

    const/16 v7, 0x5f

    invoke-static {v6, v7}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v6

    invoke-virtual {v3, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 124
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 126
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 127
    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 128
    invoke-virtual {v1, v3, v6, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 129
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    const/4 v6, -0x2

    const/high16 v7, 0x40c00000    # 6.0f

    const/high16 v8, 0x40800000    # 4.0f

    if-nez v3, :cond_2

    .line 130
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v3, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 131
    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    .line 132
    invoke-static {p0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v3, v9, v10, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 133
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    :cond_2
    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 136
    invoke-static {v1}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 138
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 139
    const-string v9, "\ud83d\udd25"

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 140
    const/high16 v9, 0x41b00000    # 22.0f

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 141
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    const/16 v3, 0xa

    const/4 v9, 0x1

    invoke-static {p0, v3, v9}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 145
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 147
    invoke-static {p0}, Lher/mod/ModStreaks;->countActiveStreaks(Landroid/content/Context;)I

    move-result v10

    .line 148
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 149
    if-lez v10, :cond_3

    .line 150
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u041e\u0433\u043e\u043d\u044c\u043a\u0438 HerMax \u2022 \u0410\u043a\u0442\u0438\u0432\u043d\u044b\u0445 \u0441\u0435\u0440\u0438\u0439: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_1

    .line 151
    :cond_3
    const-string v10, "\u0412 HerMax \u0435\u0441\u0442\u044c \u041e\u0433\u043e\u043d\u044c\u043a\u0438 \ud83d\udd25"

    .line 149
    :goto_1
    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    iget v10, v0, Lher/mod/ModPrefs$Palette;->flameInk:I

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 153
    const/high16 v10, 0x41580000    # 13.5f

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 154
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v12, 0x2bc

    invoke-static {p0, v10, v12}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 155
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 157
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 158
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u041f\u0438\u0448\u0438\u0442\u0435 \u0434\u0440\u0443\u0433 \u0434\u0440\u0443\u0433\u0443 \u043a\u0430\u0436\u0434\u044b\u0439 \u0434\u0435\u043d\u044c, \u043a\u043e\u043f\u0438\u0442\u0435 \u0441\u0435\u0440\u0438\u044e \u0441 3-\u0433\u043e \u0434\u043d\u044f \u2022 \u2744\ufe0f \u0417\u0430\u043c\u043e\u0440\u043e\u0437\u043e\u043a: "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-static {p0}, Lher/mod/ModStreaksV2;->getFreezeCount(Landroid/content/Context;)I

    move-result v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    iget v11, v0, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 160
    const/high16 v11, 0x41380000    # 11.5f

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 161
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 163
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v2, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    const/16 v2, 0x8

    invoke-static {p0, v2, v9}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 166
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 167
    const-string v3, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    iget v3, v0, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 169
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 170
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-static {p0, v3, v12}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 171
    iget v3, v0, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 172
    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 173
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 174
    const/4 v3, 0x6

    invoke-static {p0, v3, v9}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 177
    const-string v4, "\u2715"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 178
    iget v0, v0, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 179
    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 180
    invoke-static {p0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v3, v0, v4, v5, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 181
    new-instance p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda7;

    invoke-direct {p0, p1}, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda7;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 184
    new-instance p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda8;

    invoke-direct {p0}, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda8;-><init>()V

    .line 188
    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 189
    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 190
    return-object v1
.end method

.method private static findRecycler(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    .line 97
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 98
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 99
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Recycler"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "zo6"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 102
    :cond_0
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    .line 103
    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1}, Lher/mod/ModStreaksV2;->findRecycler(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 104
    if-eqz v1, :cond_1

    return-object v1

    .line 97
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 100
    :cond_2
    :goto_1
    return-object v1

    .line 107
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getFreezeCount(Landroid/content/Context;)I
    .locals 2

    .line 43
    const-string v0, "streak_freeze_count"

    const/4 v1, 0x2

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static isBannerEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 39
    const-string v0, "show_streak_banner"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$attachChatsWidgetBanner$0(Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 2

    .line 64
    const-string v0, "streak_banner_dismissed_v2"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 65
    const p0, 0x7f610035

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 66
    if-eqz p0, :cond_0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 67
    :cond_0
    if-eqz p2, :cond_1

    .line 68
    invoke-virtual {p2}, Landroid/view/View;->getPaddingLeft()I

    move-result p0

    invoke-virtual {p2}, Landroid/view/View;->getPaddingRight()I

    move-result p1

    invoke-virtual {p2}, Landroid/view/View;->getPaddingBottom()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p2, p0, v1, p1, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 70
    :cond_1
    return-void
.end method

.method static synthetic lambda$attachChatsWidgetBanner$1(Landroid/widget/LinearLayout;Landroid/content/Context;Landroid/view/View;)V
    .locals 2

    .line 82
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result p0

    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {p1, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p1

    add-int/2addr p0, p1

    .line 83
    invoke-virtual {p2}, Landroid/view/View;->getPaddingTop()I

    move-result p1

    if-ge p1, p0, :cond_0

    .line 84
    invoke-virtual {p2}, Landroid/view/View;->getPaddingLeft()I

    move-result p1

    invoke-virtual {p2}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    invoke-virtual {p2, p1, p0, v0, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 86
    :cond_0
    return-void
.end method

.method static synthetic lambda$attachChatsWidgetBanner$2(Landroid/view/View;Landroid/content/Context;)V
    .locals 7

    .line 58
    :try_start_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 59
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 60
    const v0, 0x7f610035

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    return-void

    .line 62
    :cond_1
    invoke-static {p0}, Lher/mod/ModStreaksV2;->findRecycler(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 63
    new-instance v2, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda5;

    invoke-direct {v2, p1, p0, v1}, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda5;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/View;)V

    invoke-static {p1, v2}, Lher/mod/ModStreaksV2;->buildDiscoveryBanner(Landroid/content/Context;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 71
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setId(I)V

    .line 73
    instance-of v0, p0, Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    .line 74
    invoke-virtual {p0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    goto :goto_0

    .line 75
    :cond_2
    instance-of v0, p0, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_4

    .line 76
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    const/16 v5, 0x30

    const/4 v6, -0x1

    invoke-direct {v0, v6, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 77
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p1, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 78
    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {p1, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v4, v5, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 79
    invoke-virtual {p0, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    if-eqz v1, :cond_3

    .line 81
    new-instance p0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda6;

    invoke-direct {p0, v2, p1, v1}, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda6;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 88
    :cond_3
    goto :goto_0

    .line 89
    :cond_4
    invoke-virtual {p0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 91
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 92
    return-void
.end method

.method static synthetic lambda$attachFreezeButton$8(Landroid/app/Activity;JLandroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 371
    invoke-static {p0, p1, p2}, Lher/mod/ModStreaksV2;->useFreezeForChat(Landroid/content/Context;J)V

    .line 372
    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/app/AlertDialog;->dismiss()V

    .line 373
    :cond_0
    return-void
.end method

.method static synthetic lambda$buildDiscoveryBanner$3(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 181
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$buildDiscoveryBanner$4(Landroid/view/View;)V
    .locals 0

    .line 185
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object p0

    .line 186
    if-eqz p0, :cond_0

    invoke-static {p0}, Lher/mod/ModStreaksV2;->showStreaksHubDialog(Landroid/app/Activity;)V

    .line 187
    :cond_0
    return-void
.end method

.method static synthetic lambda$showStreaksHubDialog$5(Ljava/util/Map$Entry;Ljava/util/Map$Entry;)I
    .locals 0

    .line 248
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lher/mod/ModStreaks$StreakState;

    iget p1, p1, Lher/mod/ModStreaks$StreakState;->streak:I

    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lher/mod/ModStreaks$StreakState;

    iget p0, p0, Lher/mod/ModStreaks$StreakState;->streak:I

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$showStreaksHubDialog$6(Landroid/app/Activity;Lher/mod/ModStreaks$StreakState;JJLandroid/view/View;)V
    .locals 1

    .line 284
    invoke-static {p0}, Lher/mod/ModStreaksV2;->getFreezeCount(Landroid/content/Context;)I

    move-result p6

    .line 285
    if-gtz p6, :cond_0

    return-void

    .line 286
    :cond_0
    add-int/lit8 p6, p6, -0x1

    const-string v0, "streak_freeze_count"

    invoke-static {p0, v0, p6}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 287
    iput-wide p2, p1, Lher/mod/ModStreaks$StreakState;->lastMutual:J

    .line 288
    invoke-static {p0, p4, p5, p1}, Lher/mod/ModStreaks;->persistState(Landroid/content/Context;JLher/mod/ModStreaks$StreakState;)V

    .line 289
    invoke-static {}, Lher/mod/ModStreaks;->invalidateCache()V

    .line 290
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 291
    const-string p1, "\u2744\ufe0f \u0417\u0430\u043c\u043e\u0440\u043e\u0437\u043a\u0430 \u043f\u0440\u0438\u043c\u0435\u043d\u0435\u043d\u0430! \u0421\u0435\u0440\u0438\u044f \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0430."

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 292
    invoke-static {p0}, Lher/mod/ModStreaksV2;->showStreaksHubDialog(Landroid/app/Activity;)V

    .line 293
    return-void
.end method

.method static synthetic lambda$showStreaksHubDialog$7(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 323
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method public static showStreaksHubDialog(Landroid/app/Activity;)V
    .locals 25

    .line 194
    move-object/from16 v7, p0

    if-eqz v7, :cond_b

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_8

    .line 195
    :cond_0
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v8

    .line 196
    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaks;->ensureLoaded(Landroid/content/Context;)V

    .line 198
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 199
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 200
    iget v0, v8, Lher/mod/ModPrefs$Palette;->bg:I

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-static {v7, v0, v1}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 201
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v7, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 202
    invoke-virtual {v9, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 204
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 205
    const-string v1, "\ud83d\udd25 \u041e\u0433\u043e\u043d\u044c\u043a\u0438 \u0432 HerMax"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 206
    iget v1, v8, Lher/mod/ModPrefs$Palette;->flameInk:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 207
    const/high16 v1, 0x41980000    # 19.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 208
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v11, 0x2bc

    invoke-static {v7, v1, v11}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 209
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 210
    const/4 v0, 0x6

    invoke-static {v7, v10, v0}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 212
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 213
    const-string v1, "\u041e\u0431\u043c\u0435\u043d\u0438\u0432\u0430\u0439\u0442\u0435\u0441\u044c \u0445\u043e\u0442\u044f \u0431\u044b \u043e\u0434\u043d\u0438\u043c \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435\u043c \u0432 \u043b\u0438\u0447\u043d\u043e\u043c \u0447\u0430\u0442\u0435 \u043a\u0430\u0436\u0434\u044b\u0439 \u0434\u0435\u043d\u044c:\n\u2022 \u0414\u043d\u0438 1\u20132: \u043f\u0440\u043e\u0433\u0440\u0435\u0441\u0441 \u0440\u0430\u0437\u0436\u0438\u0433\u0430\u043d\u0438\u044f (1/3, 2/3)\n\u2022 \u0421 3-\u0433\u043e \u0434\u043d\u044f: \u043f\u043e\u044f\u0432\u043b\u044f\u0435\u0442\u0441\u044f \u044f\u0440\u043a\u0438\u0439 \u043e\u0433\u043e\u043d\u0451\u043a \ud83d\udd25 \u0440\u044f\u0434\u043e\u043c \u0441 \u0438\u043c\u0435\u043d\u0435\u043c\n\u2022 \u0417\u0430\u043c\u043e\u0440\u043e\u0437\u043a\u0430 \u2744\ufe0f: \u0441\u043f\u0430\u0441\u0430\u0435\u0442 \u0441\u0435\u0440\u0438\u044e \u043d\u0430 24 \u0447\u0430\u0441\u0430, \u0435\u0441\u043b\u0438 \u0437\u0430\u0431\u044b\u043b\u0438 \u043d\u0430\u043f\u0438\u0441\u0430\u0442\u044c!"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 217
    iget v1, v8, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 218
    const/high16 v12, 0x41500000    # 13.0f

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 219
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 220
    const/16 v0, 0xc

    invoke-static {v7, v10, v0}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 223
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 224
    const/4 v13, 0x0

    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 225
    const/16 v14, 0x10

    invoke-virtual {v1, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 226
    iget v2, v8, Lher/mod/ModPrefs$Palette;->surface:I

    const/high16 v15, 0x41600000    # 14.0f

    invoke-static {v7, v2, v15}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 227
    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v7, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v7, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v7, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v1, v2, v3, v4, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 228
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 229
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u2744\ufe0f \u0414\u043e\u0441\u0442\u0443\u043f\u043d\u043e \u0437\u0430\u043c\u043e\u0440\u043e\u0437\u043e\u043a: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaksV2;->getFreezeCount(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 230
    iget v3, v8, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 231
    const/high16 v12, 0x41580000    # 13.5f

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 232
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v4, 0x258

    invoke-static {v7, v3, v4}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 233
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v3, v13, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 235
    invoke-static {v7, v10, v0}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 237
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 238
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 239
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 241
    invoke-static {}, Lher/mod/ModStreaks;->todayEpochDay()J

    move-result-wide v17

    .line 242
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 243
    sget-object v0, Lher/mod/ModStreaks;->STATE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v0, :cond_2

    .line 244
    sget-object v0, Lher/mod/ModStreaks;->STATE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v4, v19

    check-cast v4, Ljava/util/Map$Entry;

    .line 245
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v19

    if-eqz v19, :cond_1

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v10, v19

    check-cast v10, Lher/mod/ModStreaks$StreakState;

    iget v10, v10, Lher/mod/ModStreaks$StreakState;->streak:I

    if-lez v10, :cond_1

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 246
    :cond_1
    const/16 v4, 0x258

    const/4 v10, 0x1

    goto :goto_0

    .line 248
    :cond_2
    new-instance v0, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 250
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 251
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Ljava/lang/Long;

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    .line 252
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lher/mod/ModStreaks$StreakState;

    .line 253
    iget-wide v4, v0, Lher/mod/ModStreaks$StreakState;->lastMutual:J

    sub-long v4, v17, v4

    const-wide/16 v21, 0x1

    cmp-long v4, v4, v21

    if-gtz v4, :cond_3

    const/4 v4, 0x1

    goto :goto_2

    :cond_3
    move v4, v13

    .line 255
    :goto_2
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 256
    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 257
    invoke-virtual {v5, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 258
    iget v14, v8, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static {v7, v14, v15}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v5, v14}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 259
    invoke-static {v7, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v14

    .line 260
    invoke-virtual {v5, v14, v14, v14, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 262
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 263
    iget v6, v0, Lher/mod/ModStreaks$StreakState;->streak:I

    const/4 v15, 0x3

    if-lt v6, v15, :cond_4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\ud83d\udd25 "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v13, v0, Lher/mod/ModStreaks$StreakState;->streak:I

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v13, " \u0434\u043d."

    goto :goto_3

    :cond_4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\ud83c\udf31 "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v13, v0, Lher/mod/ModStreaks$StreakState;->streak:I

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v13, "/3"

    :goto_3
    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 264
    iget v6, v0, Lher/mod/ModStreaks$StreakState;->streak:I

    if-lt v6, v15, :cond_5

    iget v6, v8, Lher/mod/ModPrefs$Palette;->flameInk:I

    goto :goto_4

    :cond_5
    iget v6, v8, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_4
    invoke-virtual {v14, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 265
    const/high16 v13, 0x41580000    # 13.5f

    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 266
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v13, 0x2bc

    invoke-static {v7, v6, v13}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v14, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 267
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v20, v10

    const/4 v10, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v6, v10, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v14, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 270
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u0427\u0430\u0442 #"

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    if-eqz v4, :cond_6

    const-string v14, ""

    goto :goto_5

    :cond_6
    const-string v14, " (\u043e\u0441\u0442\u044b\u0432\u0430\u0435\u0442!)"

    :goto_5
    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 271
    iget v10, v8, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 272
    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 273
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 275
    const/high16 v14, 0x41000000    # 8.0f

    if-nez v4, :cond_7

    iget v4, v0, Lher/mod/ModStreaks$StreakState;->streak:I

    const/4 v6, 0x3

    if-lt v4, v6, :cond_7

    invoke-static/range {p0 .. p0}, Lher/mod/ModStreaksV2;->getFreezeCount(Landroid/content/Context;)I

    move-result v4

    if-lez v4, :cond_7

    .line 276
    const/16 v4, 0x8

    const/4 v6, 0x1

    invoke-static {v7, v4, v6}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 277
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 278
    const-string v4, "\u2744\ufe0f \u0421\u043f\u0430\u0441\u0442\u0438"

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 279
    iget v4, v8, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 280
    const/high16 v4, 0x41380000    # 11.5f

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 281
    const v4, -0xf15a17

    invoke-static {v7, v4}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 282
    invoke-static {v7, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v10, 0x40a00000    # 5.0f

    invoke-static {v7, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v7, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v7, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v6, v4, v13, v15, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 283
    new-instance v10, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda3;

    move-object v4, v0

    move-object v0, v10

    move-object v13, v1

    move-object/from16 v1, p0

    move-object v15, v2

    move-object v2, v4

    move-object/from16 v24, v3

    const/4 v14, -0x1

    move-wide/from16 v3, v17

    move-object v14, v5

    move-object/from16 v22, v8

    move-object/from16 v16, v9

    const/4 v8, -0x2

    const/high16 v23, 0x41400000    # 12.0f

    move-object v9, v6

    move-wide v5, v11

    invoke-direct/range {v0 .. v6}, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;Lher/mod/ModStreaks$StreakState;JJ)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 294
    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_6

    .line 275
    :cond_7
    move-object v13, v1

    move-object/from16 v24, v3

    move-object v14, v5

    move-object/from16 v22, v8

    move-object/from16 v16, v9

    move/from16 v23, v10

    move v8, v15

    move-object v15, v2

    .line 297
    :goto_6
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 298
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v7, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 299
    invoke-virtual {v15, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 300
    move v5, v8

    move-object v1, v13

    move-object v2, v15

    move-object/from16 v9, v16

    move-object/from16 v10, v20

    move-object/from16 v8, v22

    move-object/from16 v3, v24

    const/high16 v6, 0x41200000    # 10.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x41580000    # 13.5f

    const/4 v13, 0x0

    const/16 v14, 0x10

    const/high16 v15, 0x41600000    # 14.0f

    goto/16 :goto_1

    .line 302
    :cond_8
    move-object v13, v1

    move-object v15, v2

    move-object/from16 v24, v3

    move-object/from16 v22, v8

    move-object/from16 v16, v9

    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 303
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 304
    const-string v1, "\u0423 \u0432\u0430\u0441 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442 \u0430\u043a\u0442\u0438\u0432\u043d\u044b\u0445 \u043e\u0433\u043e\u043d\u044c\u043a\u043e\u0432. \u041e\u0442\u043f\u0440\u0430\u0432\u044c\u0442\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u0434\u0440\u0443\u0433\u0443 \u0432 \u043b\u0438\u0447\u043d\u043e\u043c \u0447\u0430\u0442\u0435 \u2014 \u0441\u0432\u0435\u0440\u0445\u0443 \u043f\u043e\u044f\u0432\u0438\u0442\u0441\u044f \u0438\u043d\u0434\u0438\u043a\u0430\u0442\u043e\u0440 \u0441\u0435\u0440\u0438\u0438!"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 305
    move-object/from16 v1, v22

    iget v2, v1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 306
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 307
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_7

    .line 302
    :cond_9
    move-object/from16 v1, v22

    .line 309
    :goto_7
    move-object/from16 v0, v24

    invoke-virtual {v0, v15}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 310
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x43480000    # 200.0f

    invoke-static {v7, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v3, v16

    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 313
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_a

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    const v4, 0x106000d

    invoke-virtual {v2, v4}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 314
    :cond_a
    const/16 v2, 0xa

    const/4 v4, 0x1

    invoke-static {v7, v4, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 315
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 316
    const-string v4, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 317
    const/16 v4, 0x11

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 318
    iget v4, v1, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 319
    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 320
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v5, 0x258

    invoke-static {v7, v4, v5}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 321
    iget v1, v1, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v7, v1}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 322
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v7, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v7, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v7, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v2, v4, v6, v1, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 323
    new-instance v1, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Lher/mod/ModStreaksV2$$ExternalSyntheticLambda4;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 324
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 326
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 327
    return-void

    .line 194
    :cond_b
    :goto_8
    return-void
.end method

.method public static useFreezeForChat(Landroid/content/Context;J)V
    .locals 5

    .line 333
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 334
    if-nez p0, :cond_0

    return-void

    .line 335
    :cond_0
    invoke-static {p0}, Lher/mod/ModStreaks;->ensureLoaded(Landroid/content/Context;)V

    .line 336
    invoke-static {p0}, Lher/mod/ModStreaksV2;->getFreezeCount(Landroid/content/Context;)I

    move-result v0

    .line 337
    const/4 v1, 0x0

    if-gtz v0, :cond_1

    .line 338
    const-string p1, "\u0417\u0430\u043c\u043e\u0440\u043e\u0437\u043a\u0438 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u0438\u0441\u044c"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 339
    return-void

    .line 341
    :cond_1
    sget-object v2, Lher/mod/ModStreaks;->STATE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v2, :cond_2

    sget-object v2, Lher/mod/ModStreaks;->STATE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lher/mod/ModStreaks$StreakState;

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    .line 342
    :goto_0
    if-eqz v2, :cond_4

    iget v3, v2, Lher/mod/ModStreaks$StreakState;->streak:I

    if-gtz v3, :cond_3

    goto :goto_1

    .line 346
    :cond_3
    add-int/lit8 v0, v0, -0x1

    const-string v3, "streak_freeze_count"

    invoke-static {p0, v3, v0}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 347
    invoke-static {}, Lher/mod/ModStreaks;->todayEpochDay()J

    move-result-wide v3

    iput-wide v3, v2, Lher/mod/ModStreaks$StreakState;->lastMutual:J

    .line 348
    invoke-static {p0, p1, p2, v2}, Lher/mod/ModStreaks;->persistState(Landroid/content/Context;JLher/mod/ModStreaks$StreakState;)V

    .line 349
    invoke-static {}, Lher/mod/ModStreaks;->invalidateCache()V

    .line 350
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 351
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u2744\ufe0f \u0421\u0435\u0440\u0438\u044f \u0437\u0430\u0449\u0438\u0449\u0435\u043d\u0430 \u043d\u0430 24 \u0447\u0430\u0441\u0430! \u041e\u0441\u0442\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043c\u043e\u0440\u043e\u0437\u043e\u043a: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 352
    return-void

    .line 343
    :cond_4
    :goto_1
    const-string p1, "\u0421\u0435\u0440\u0438\u044f \u0432 \u044d\u0442\u043e\u043c \u0447\u0430\u0442\u0435 \u0435\u0449\u0451 \u043d\u0435 \u043d\u0430\u0447\u0430\u0442\u0430"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 344
    return-void
.end method
