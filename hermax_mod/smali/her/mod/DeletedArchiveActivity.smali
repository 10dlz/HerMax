.class public final Lher/mod/DeletedArchiveActivity;
.super Landroid/app/Activity;
.source "DeletedArchiveActivity.java"


# instance fields
.field private filter:Ljava/lang/String;

.field private filterRow:Landroid/widget/LinearLayout;

.field private listHost:Landroid/widget/LinearLayout;

.field private subtitleTv:Landroid/widget/TextView;

.field private theme:Lher/mod/HerTheme;


# direct methods
.method static bridge synthetic -$$Nest$fgetfilter(Lher/mod/DeletedArchiveActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lher/mod/DeletedArchiveActivity;->filter:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlistHost(Lher/mod/DeletedArchiveActivity;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lher/mod/DeletedArchiveActivity;->listHost:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputfilter(Lher/mod/DeletedArchiveActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lher/mod/DeletedArchiveActivity;->filter:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$mconfirmClearArchive(Lher/mod/DeletedArchiveActivity;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/DeletedArchiveActivity;->confirmClearArchive()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcopyText(Lher/mod/DeletedArchiveActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lher/mod/DeletedArchiveActivity;->copyText(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderFilters(Lher/mod/DeletedArchiveActivity;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/DeletedArchiveActivity;->renderFilters()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderList(Lher/mod/DeletedArchiveActivity;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/DeletedArchiveActivity;->renderList()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, "all"

    iput-object v0, p0, Lher/mod/DeletedArchiveActivity;->filter:Ljava/lang/String;

    return-void
.end method

.method private applySystemBars()V
    .locals 4

    :try_start_0
    invoke-virtual {p0}, Lher/mod/DeletedArchiveActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget-boolean v1, v1, Lher/mod/HerTheme;->isDark:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->bgCanvas:I

    iget-object v2, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->surfaceCard:I

    const v3, 0x3f3851ec    # 0.72f

    invoke-static {v1, v2, v3}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->surfaceCard:I

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    iget-object v1, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->bgCanvas:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    nop

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    iget-object v2, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget-boolean v2, v2, Lher/mod/HerTheme;->isDark:Z

    if-nez v2, :cond_2

    or-int/lit16 v1, v1, 0x2000

    goto :goto_1

    :cond_2
    and-int/lit16 v1, v1, -0x2001

    :goto_1
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    :goto_2
    nop

    return-void
.end method

.method private buildUi()V
    .locals 15

    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v0

    iput-object v0, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    invoke-direct {p0}, Lher/mod/DeletedArchiveActivity;->applySystemBars()V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->bgCanvas:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v3, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget-boolean v3, v3, Lher/mod/HerTheme;->isDark:Z

    if-eqz v3, :cond_0

    iget-object v3, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->bgCanvas:I

    iget-object v4, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->surfaceCard:I

    const v5, 0x3f3851ec    # 0.72f

    invoke-static {v3, v4, v5}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v3

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->surfaceCard:I

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {p0, v5}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {p0, v7}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v8

    invoke-direct {p0, v5}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v9

    const/high16 v10, 0x41200000    # 10.0f

    invoke-direct {p0, v10}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v11

    invoke-virtual {v3, v6, v8, v9, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v6, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->textPrimary:I

    iget-object v8, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v8, v8, Lher/mod/HerTheme;->surfaceElevated:I

    new-instance v9, Lher/mod/DeletedArchiveActivity$1;

    invoke-direct {v9, p0}, Lher/mod/DeletedArchiveActivity$1;-><init>(Lher/mod/DeletedArchiveActivity;)V

    invoke-direct {p0, v4, v6, v8, v9}, Lher/mod/DeletedArchiveActivity;->makeCircleIconBtn(IIILandroid/view/View$OnClickListener;)Landroid/widget/FrameLayout;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v8, v4, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {p0, v7}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v12, 0x41000000    # 8.0f

    invoke-direct {p0, v12}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v13, "\u0410\u0440\u0445\u0438\u0432 \u0438 \u0421\u0435\u0439\u0444 \u043c\u0435\u0434\u0438\u0430"

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v13, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v13, v13, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v13, 0x41900000    # 18.0f

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const-string v14, "sans-serif-medium"

    invoke-static {v14, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v14

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v12, p0, Lher/mod/DeletedArchiveActivity;->subtitleTv:Landroid/widget/TextView;

    iget-object v12, p0, Lher/mod/DeletedArchiveActivity;->subtitleTv:Landroid/widget/TextView;

    iget-object v14, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v14, v14, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v12, p0, Lher/mod/DeletedArchiveActivity;->subtitleTv:Landroid/widget/TextView;

    invoke-virtual {v12, v7}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v12, p0, Lher/mod/DeletedArchiveActivity;->subtitleTv:Landroid/widget/TextView;

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v12, p0, Lher/mod/DeletedArchiveActivity;->subtitleTv:Landroid/widget/TextView;

    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v12, p0, Lher/mod/DeletedArchiveActivity;->subtitleTv:Landroid/widget/TextView;

    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v6, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget-boolean v6, v6, Lher/mod/HerTheme;->isDark:Z

    if-eqz v6, :cond_1

    const/16 v6, -0x7683

    goto :goto_1

    :cond_1
    const v6, -0x6cfff6

    :goto_1
    iget-object v8, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget-boolean v8, v8, Lher/mod/HerTheme;->isDark:Z

    if-eqz v8, :cond_2

    const v8, 0x33ff5449

    goto :goto_2

    :cond_2
    const/16 v8, -0x252a

    :goto_2
    new-instance v12, Lher/mod/DeletedArchiveActivity$2;

    invoke-direct {v12, p0}, Lher/mod/DeletedArchiveActivity$2;-><init>(Lher/mod/DeletedArchiveActivity;)V

    const/16 v14, 0x1e

    invoke-direct {p0, v14, v6, v8, v12}, Lher/mod/DeletedArchiveActivity;->makeCircleIconBtn(IIILandroid/view/View$OnClickListener;)Landroid/widget/FrameLayout;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lher/mod/DeletedArchiveActivity;->filterRow:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lher/mod/DeletedArchiveActivity;->filterRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v3, p0, Lher/mod/DeletedArchiveActivity;->filterRow:Landroid/widget/LinearLayout;

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {p0, v6}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v8

    invoke-direct {p0, v6}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v12

    invoke-direct {p0, v6}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v14

    invoke-direct {p0, v6}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v6

    invoke-virtual {v3, v8, v12, v14, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v3, p0, Lher/mod/DeletedArchiveActivity;->filterRow:Landroid/widget/LinearLayout;

    iget-object v6, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->surfaceElevated:I

    iget-object v8, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v8, v8, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct {p0, v11}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v12

    const/4 v14, 0x2

    invoke-static {v14, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-direct {p0, v13}, Lher/mod/DeletedArchiveActivity;->dpf(F)F

    move-result v13

    invoke-static {v6, v8, v12, v13}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v3, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v5}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v8

    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-direct {p0, v5}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v8

    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-direct {p0, v10}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v8

    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v8, p0, Lher/mod/DeletedArchiveActivity;->filterRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/view/View;

    invoke-direct {v3, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget-object v8, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v8, v8, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-virtual {v3, v8}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v11}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v9

    invoke-static {v14, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-direct {v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lher/mod/DeletedArchiveActivity;->listHost:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lher/mod/DeletedArchiveActivity;->listHost:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v1, p0, Lher/mod/DeletedArchiveActivity;->listHost:Landroid/widget/LinearLayout;

    invoke-direct {p0, v5}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v7}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v5}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v5

    const/high16 v8, 0x41e00000    # 28.0f

    invoke-direct {p0, v8}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v8

    invoke-virtual {v1, v3, v7, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v1, p0, Lher/mod/DeletedArchiveActivity;->listHost:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v0}, Lher/mod/DeletedArchiveActivity;->setContentView(Landroid/view/View;)V

    invoke-direct {p0}, Lher/mod/DeletedArchiveActivity;->renderFilters()V

    invoke-direct {p0}, Lher/mod/DeletedArchiveActivity;->renderList()V

    return-void
.end method

.method private confirmClearArchive()V
    .locals 8

    iget-object v1, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    new-instance v5, Lher/mod/DeletedArchiveActivity$5;

    invoke-direct {v5, p0}, Lher/mod/DeletedArchiveActivity$5;-><init>(Lher/mod/DeletedArchiveActivity;)V

    const-string v6, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v7, 0x0

    const-string v2, "\u041e\u0447\u0438\u0441\u0442\u0438\u0442\u044c \u0430\u0440\u0445\u0438\u0432 \u0438 \u0441\u0435\u0439\u0444?"

    const-string v3, "\u0412\u0441\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d\u043d\u044b\u0435 \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f, \u0446\u0435\u043f\u043e\u0447\u043a\u0438 \u043f\u0440\u0430\u0432\u043e\u043a \u0438 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u044b\u0435 \u043c\u0435\u0434\u0438\u0430\u0444\u0430\u0439\u043b\u044b \u0431\u0443\u0434\u0443\u0442 \u0443\u0434\u0430\u043b\u0435\u043d\u044b."

    const-string v4, "\u041e\u0447\u0438\u0441\u0442\u0438\u0442\u044c \u0432\u0441\u0451"

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lher/mod/HerSheet;->showConfirm(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/app/Dialog;

    return-void
.end method

.method private copyText(Ljava/lang/String;)V
    .locals 2

    :try_start_0
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lher/mod/DeletedArchiveActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-eqz v0, :cond_0

    const-string v1, "HerMax Archive"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    const-string p1, "\u0422\u0435\u043a\u0441\u0442 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :cond_0
    :goto_0
    nop

    return-void
.end method

.method private dp(F)I
    .locals 1

    invoke-virtual {p0}, Lher/mod/DeletedArchiveActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private dpf(F)F
    .locals 1

    invoke-virtual {p0}, Lher/mod/DeletedArchiveActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private makeCircleIconBtn(IIILandroid/view/View$OnClickListener;)Landroid/widget/FrameLayout;
    .locals 3

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->primaryContainer:I

    invoke-static {p3, v1}, Lher/mod/HerShapes;->rippleOval(II)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p3, Landroid/widget/ImageView;

    invoke-direct {p3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v1, Lher/mod/HerShapes$GlyphDrawable;

    invoke-direct {v1, p1, p2}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 p2, 0x41a00000    # 20.0f

    invoke-direct {p0, p2}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result p2

    const/16 v2, 0x11

    invoke-direct {p1, v1, p2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, p3, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42200000    # 40.0f

    invoke-direct {p0, p2}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result p3

    invoke-direct {p0, p2}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result p2

    invoke-direct {p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v0}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance p1, Lher/mod/DeletedArchiveActivity$6;

    invoke-direct {p1, p0, p4}, Lher/mod/DeletedArchiveActivity$6;-><init>(Lher/mod/DeletedArchiveActivity;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private renderFilters()V
    .locals 10

    iget-object v0, p0, Lher/mod/DeletedArchiveActivity;->filterRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const-string v0, "all"

    const-string v1, "\u0412\u0441\u0435"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "del"

    const-string v2, "\u0423\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0435"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "edit"

    const-string v3, "\u041f\u0440\u0430\u0432\u043a\u0438"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "media"

    const-string v4, "\u041c\u0435\u0434\u0438\u0430"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_2

    aget-object v3, v0, v2

    aget-object v3, v3, v1

    iget-object v4, p0, Lher/mod/DeletedArchiveActivity;->filter:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v6, v0, v2

    const/4 v7, 0x1

    aget-object v6, v6, v7

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41480000    # 12.5f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    const-string v6, "sans-serif-medium"

    invoke-static {v6, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v6, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    if-eqz v4, :cond_0

    iget v6, v6, Lher/mod/HerTheme;->onPrimaryAccent:I

    goto :goto_1

    :cond_0
    iget v6, v6, Lher/mod/HerTheme;->textSecondary:I

    :goto_1
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {p0, v6}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v6}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v8

    invoke-direct {p0, v6}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v9

    invoke-direct {p0, v6}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v6

    invoke-virtual {v5, v7, v8, v9, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    nop

    if-eqz v4, :cond_1

    iget-object v4, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_2

    :cond_1
    move v4, v1

    :goto_2
    iget-object v6, p0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->primaryContainer:I

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {p0, v7}, Lher/mod/DeletedArchiveActivity;->dpf(F)F

    move-result v7

    invoke-static {v4, v6, v1, v1, v7}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v5}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v4, Lher/mod/DeletedArchiveActivity$3;

    invoke-direct {v4, p0, v3}, Lher/mod/DeletedArchiveActivity$3;-><init>(Lher/mod/DeletedArchiveActivity;Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iget-object v4, p0, Lher/mod/DeletedArchiveActivity;->filterRow:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_2
    return-void
.end method

.method private renderList()V
    .locals 25

    move-object/from16 v0, p0

    iget-object v1, v0, Lher/mod/DeletedArchiveActivity;->listHost:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-static {v0}, Lher/mod/ModAyu;->getArchiveSnapshot(Landroid/content/Context;)Ljava/util/List;

    move-result-object v7

    invoke-static {v0}, Lher/mod/HerAyuPro;->measureVaultBytes(Landroid/content/Context;)J

    move-result-wide v1

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-float v1, v1

    const/high16 v2, 0x49800000    # 1048576.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.1f \u041c\u0411"

    invoke-static {v3, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    const-string v10, "del"

    if-eqz v7, :cond_4

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lher/mod/ModAyu$ArchiveEntry;

    if-nez v12, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v1, v12, Lher/mod/ModAyu$ArchiveEntry;->chatId:J

    iget-wide v3, v12, Lher/mod/ModAyu$ArchiveEntry;->localId:J

    iget-wide v5, v12, Lher/mod/ModAyu$ArchiveEntry;->serverId:J

    invoke-static/range {v0 .. v6}, Lher/mod/HerAyuPro;->findMediaForEntry(Landroid/content/Context;JJJ)Lher/mod/HerAyuPro$MediaVaultItem;

    move-result-object v1

    iget-object v2, v0, Lher/mod/DeletedArchiveActivity;->filter:Ljava/lang/String;

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v12, Lher/mod/ModAyu$ArchiveEntry;->kind:Ljava/lang/String;

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v2, v0, Lher/mod/DeletedArchiveActivity;->filter:Ljava/lang/String;

    const-string v3, "edit"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, v12, Lher/mod/ModAyu$ArchiveEntry;->kind:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    const-string v2, "media"

    iget-object v3, v0, Lher/mod/DeletedArchiveActivity;->filter:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    invoke-interface {v9, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    iget-object v1, v0, Lher/mod/DeletedArchiveActivity;->subtitleTv:Landroid/widget/TextView;

    const/4 v11, 0x0

    if-nez v7, :cond_5

    move v2, v11

    goto :goto_1

    :cond_5
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v2

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0417\u0430\u043f\u0438\u0441\u0435\u0439: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 \u0421\u0435\u0439\u0444 \u043c\u0435\u0434\u0438\u0430: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v0, v7}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v1

    const/4 v8, 0x2

    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/high16 v13, 0x40800000    # 4.0f

    const/high16 v14, 0x41500000    # 13.0f

    const-string v15, "sans-serif-medium"

    const/high16 v2, 0x41c00000    # 24.0f

    const/4 v3, 0x1

    if-eqz v1, :cond_6

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x11

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-direct {v0, v2}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x42100000    # 36.0f

    invoke-direct {v0, v6}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v2}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v8

    invoke-direct {v0, v6}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v6

    invoke-virtual {v1, v5, v7, v8, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v5, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->surfaceCard:I

    iget-object v6, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct {v0, v2}, Lher/mod/DeletedArchiveActivity;->dpf(F)F

    move-result v2

    invoke-static {v5, v6, v12, v2}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v5, Lher/mod/HerShapes$ScallopedDrawable;

    iget-object v6, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v6, v6, Lher/mod/HerTheme;->primaryContainer:I

    iget-object v7, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->primaryAccent:I

    const/16 v8, 0xd

    const/16 v9, 0xc

    invoke-direct {v5, v6, v7, v8, v9}, Lher/mod/HerShapes$ScallopedDrawable;-><init>(IIII)V

    invoke-virtual {v2, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42600000    # 56.0f

    invoke-direct {v0, v6}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v6}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v6

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u041f\u043e\u043a\u0430 \u043f\u0443\u0441\u0442\u043e"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v5, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41840000    # 16.5f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v15, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {v0, v3}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v3

    invoke-direct {v0, v13}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v5

    invoke-virtual {v2, v11, v3, v11, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "\u0423\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0435 \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a\u0430\u043c\u0438 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f, \u0446\u0435\u043f\u043e\u0447\u043a\u0438 \u043f\u0440\u0430\u0432\u043e\u043a, \u0444\u043e\u0442\u043e, \u0413\u0421 \u0438 \u0432\u0438\u0434\u0435\u043e\u043a\u0440\u0443\u0436\u043a\u0438 \u043f\u043e\u044f\u0432\u044f\u0442\u0441\u044f \u0437\u0434\u0435\u0441\u044c \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438."

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v2, v0, Lher/mod/DeletedArchiveActivity;->listHost:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_6
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v4, "dd.MM HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-direct {v1, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v4

    move v5, v11

    :goto_2
    if-ge v5, v4, :cond_14

    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lher/mod/ModAyu$ArchiveEntry;

    iget-object v2, v6, Lher/mod/ModAyu$ArchiveEntry;->kind:Ljava/lang/String;

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    move-object/from16 v17, v1

    move/from16 v18, v2

    iget-wide v1, v6, Lher/mod/ModAyu$ArchiveEntry;->chatId:J

    move/from16 v20, v3

    move/from16 v19, v4

    iget-wide v3, v6, Lher/mod/ModAyu$ArchiveEntry;->localId:J

    move/from16 v21, v5

    move-object v13, v6

    iget-wide v5, v13, Lher/mod/ModAyu$ArchiveEntry;->serverId:J

    move/from16 v7, v18

    move/from16 v18, v19

    move/from16 v11, v20

    const/high16 v8, 0x41c00000    # 24.0f

    invoke-static/range {v0 .. v6}, Lher/mod/HerAyuPro;->findMediaForEntry(Landroid/content/Context;JJJ)Lher/mod/HerAyuPro$MediaVaultItem;

    move-result-object v1

    if-nez v7, :cond_7

    move-object v0, v1

    iget-wide v1, v13, Lher/mod/ModAyu$ArchiveEntry;->chatId:J

    iget-wide v3, v13, Lher/mod/ModAyu$ArchiveEntry;->localId:J

    iget-wide v5, v13, Lher/mod/ModAyu$ArchiveEntry;->serverId:J

    move-object/from16 v22, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lher/mod/HerAyuPro;->getEditHistory(Landroid/content/Context;JJJ)Ljava/util/List;

    move-result-object v1

    goto :goto_3

    :cond_7
    move-object/from16 v0, p0

    move-object/from16 v22, v1

    const/4 v1, 0x0

    :goto_3
    move/from16 v16, v12

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41700000    # 15.0f

    invoke-direct {v0, v2}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v3

    invoke-direct {v0, v14}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v4

    invoke-direct {v0, v2}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v2

    invoke-direct {v0, v14}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v5

    invoke-virtual {v12, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->setClickable(Z)V

    iget-object v2, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->surfaceCard:I

    iget-object v3, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->primaryContainer:I

    iget-object v4, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v4, v4, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-direct {v0, v8}, Lher/mod/DeletedArchiveActivity;->dpf(F)F

    move-result v19

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-direct {v0, v5}, Lher/mod/DeletedArchiveActivity;->dpf(F)F

    move-result v20

    move-object v6, v13

    move-object v5, v15

    move v13, v2

    move v15, v4

    move v4, v14

    move-object/from16 v2, v17

    move/from16 v17, v21

    move v14, v3

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static/range {v12 .. v20}, Lher/mod/HerShapes;->applyExpressiveIslandRow(Landroid/view/View;IIIIIIFF)Landroid/graphics/drawable/Drawable;

    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v14, 0x10

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v7, :cond_9

    move-object/from16 v15, v22

    if-eqz v15, :cond_8

    invoke-virtual {v15}, Lher/mod/HerAyuPro$MediaVaultItem;->mediaLabelRu()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0423\u0434\u0430\u043b\u0435\u043d\u043e \u00b7 "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_8
    const-string v1, "\u0423\u0434\u0430\u043b\u0435\u043d\u043e"

    goto :goto_4

    :cond_9
    move-object/from16 v15, v22

    if-eqz v1, :cond_a

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    const/4 v8, 0x2

    if-le v4, v8, :cond_a

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v11

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u041f\u0440\u0430\u0432\u043e\u043a: "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_a
    const-string v1, "\u0418\u0437\u043c\u0435\u043d\u0435\u043d\u043e"

    :goto_4
    iget-object v4, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget-boolean v4, v4, Lher/mod/HerTheme;->isDark:Z

    if-eqz v4, :cond_b

    const/16 v4, -0x7683

    goto :goto_5

    :cond_b
    const v4, -0x6cfff6

    :goto_5
    iget-object v8, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget-boolean v8, v8, Lher/mod/HerTheme;->isDark:Z

    if-eqz v8, :cond_c

    const v8, 0x33ff5449

    goto :goto_6

    :cond_c
    const/16 v8, -0x252a

    :goto_6
    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v5, v11}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz v7, :cond_d

    goto :goto_7

    :cond_d
    iget-object v3, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v4, v3, Lher/mod/HerTheme;->primaryAccent:I

    :goto_7
    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41100000    # 9.0f

    invoke-direct {v0, v3}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v4

    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {v0, v1}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v11

    invoke-direct {v0, v3}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v3

    move/from16 v23, v8

    invoke-direct {v0, v1}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v8

    invoke-virtual {v14, v4, v11, v3, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz v7, :cond_e

    move/from16 v8, v23

    goto :goto_8

    :cond_e
    iget-object v3, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v8, v3, Lher/mod/HerTheme;->primaryContainer:I

    :goto_8
    const v3, 0x4479c000    # 999.0f

    invoke-direct {v0, v3}, Lher/mod/DeletedArchiveActivity;->dpf(F)F

    move-result v3

    const/4 v4, 0x0

    invoke-static {v8, v4, v4, v3}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v4, v2

    iget-wide v1, v6, Lher/mod/ModAyu$ArchiveEntry;->senderUid:J

    move-object v11, v9

    iget-wide v8, v6, Lher/mod/ModAyu$ArchiveEntry;->chatId:J

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v24, v4

    const-string v4, "  ID "

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 \u0427\u0430\u0442 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41380000    # 11.5f

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    invoke-direct {v2, v14, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v3, Ljava/util/Date;

    iget-wide v8, v6, Lher/mod/ModAyu$ArchiveEntry;->timeMs:J

    invoke-direct {v3, v8, v9}, Ljava/util/Date;-><init>(J)V

    move-object/from16 v8, v24

    invoke-virtual {v8, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v2, v6, Lher/mod/ModAyu$ArchiveEntry;->text:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/high16 v3, 0x41680000    # 14.5f

    if-nez v2, :cond_11

    const-string v2, "[\u041c\u0435\u0434\u0438\u0430 / \u0412\u043b\u043e\u0436\u0435\u043d\u0438\u0435]"

    iget-object v9, v6, Lher/mod/ModAyu$ArchiveEntry;->text:Ljava/lang/String;

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v9, v6, Lher/mod/ModAyu$ArchiveEntry;->text:Ljava/lang/String;

    if-eqz v7, :cond_f

    goto :goto_9

    :cond_f
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u0411\u044b\u043b\u043e: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_9
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v9, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    if-eqz v7, :cond_10

    iget v9, v9, Lher/mod/HerTheme;->textPrimary:I

    goto :goto_a

    :cond_10
    iget v9, v9, Lher/mod/HerTheme;->textSecondary:I

    :goto_a
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {v0, v9}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v9

    const/4 v14, 0x0

    invoke-virtual {v2, v14, v9, v14, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_11
    if-nez v7, :cond_12

    iget-object v2, v6, Lher/mod/ModAyu$ArchiveEntry;->newText:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_12

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v9, v6, Lher/mod/ModAyu$ArchiveEntry;->newText:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u0421\u0442\u0430\u043b\u043e: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v9, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    iget v9, v9, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v14, 0x0

    invoke-static {v5, v14}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {v0, v3}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v9

    invoke-virtual {v2, v14, v9, v14, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_b

    :cond_12
    const/high16 v3, 0x40800000    # 4.0f

    const/4 v14, 0x0

    :goto_b
    const/4 v2, -0x1

    if-eqz v15, :cond_13

    iget-object v9, v0, Lher/mod/DeletedArchiveActivity;->theme:Lher/mod/HerTheme;

    invoke-static {v0, v9, v15}, Lher/mod/HerAyuPro;->buildMediaVaultPreview(Landroid/app/Activity;Lher/mod/HerTheme;Lher/mod/HerAyuPro$MediaVaultItem;)Landroid/view/View;

    move-result-object v9

    if-eqz v9, :cond_13

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v15, 0x41200000    # 10.0f

    invoke-direct {v0, v15}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v15

    iput v15, v13, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v12, v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_13
    new-instance v9, Lher/mod/DeletedArchiveActivity$4;

    invoke-direct {v9, v0, v7, v6}, Lher/mod/DeletedArchiveActivity$4;-><init>(Lher/mod/DeletedArchiveActivity;ZLher/mod/ModAyu$ArchiveEntry;)V

    invoke-virtual {v12, v9}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {v0, v2}, Lher/mod/DeletedArchiveActivity;->dp(F)I

    move-result v2

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v2, v0, Lher/mod/DeletedArchiveActivity;->listHost:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v21, 0x1

    move v13, v3

    move-object v15, v5

    move-object v9, v11

    move v11, v14

    move/from16 v12, v16

    move/from16 v4, v18

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v14, 0x41500000    # 13.0f

    move v3, v1

    move v5, v2

    move-object v1, v8

    const/high16 v2, 0x41c00000    # 24.0f

    const/4 v8, 0x2

    goto/16 :goto_2

    :cond_14
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0, v0}, Lher/mod/DeletedArchiveActivity;->requestWindowFeature(I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    const v0, 0x1030129

    :try_start_1
    invoke-virtual {p0, v0}, Lher/mod/DeletedArchiveActivity;->setTheme(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :goto_1
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    :try_start_2
    invoke-virtual {p0}, Lher/mod/DeletedArchiveActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lher/mod/DeletedArchiveActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/ActionBar;->hide()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p1

    :cond_0
    :goto_2
    invoke-static {p0}, Lher/mod/ModAyu;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {p0}, Lher/mod/HerAyuPro;->ensureLoaded(Landroid/content/Context;)V

    invoke-direct {p0}, Lher/mod/DeletedArchiveActivity;->buildUi()V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    invoke-static {}, Lher/mod/HerAyuPro;->stopActiveVoice()V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
