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

    const-string v4, "\u0417\u0430\u043c\u043e\u0440\u043e\u0437\u043a\u0430 ("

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
    .locals 0

    invoke-static {p0, p1}, Lher/mod/HerDialogs;->buildChatsDiscoveryBanner(Landroid/content/Context;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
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
    const-string p1, "\u0417\u0430\u043c\u043e\u0440\u043e\u0437\u043a\u0430 \u043f\u0440\u0438\u043c\u0435\u043d\u0435\u043d\u0430! \u0421\u0435\u0440\u0438\u044f \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0430."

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
    .locals 0

    invoke-static {p0}, Lher/mod/HerDialogs;->showStreaksHubDialog(Landroid/app/Activity;)V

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

    const-string p2, "\u0421\u0435\u0440\u0438\u044f \u0437\u0430\u0449\u0438\u0449\u0435\u043d\u0430 \u043d\u0430 24 \u0447\u0430\u0441\u0430! \u041e\u0441\u0442\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043c\u043e\u0440\u043e\u0437\u043e\u043a: "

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
