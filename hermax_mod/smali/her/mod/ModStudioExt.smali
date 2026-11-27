.class public final Lher/mod/ModStudioExt;
.super Ljava/lang/Object;
.source "ModStudioExt.java"


# static fields
.field public static final KEY_CUSTOM_ACCENT:Ljava/lang/String; = "custom_accent_color"

.field private static final MONET_SWATCHES:[I

.field private static final VIBES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 33
    const-string v6, "\u2764\ufe0f \u0420\u044f\u0434\u043e\u043c"

    const-string v7, "\u2728 \u041c\u0435\u0447\u0442\u0430\u044e"

    const-string v0, ""

    const-string v1, "\ud83d\udd25 \u041d\u0430 \u0432\u0430\u0439\u0431\u0435"

    const-string v2, "\ud83c\udfa7 \u0412 \u043d\u0430\u0443\u0448\u043d\u0438\u043a\u0430\u0445"

    const-string v3, "\u26a1 \u0417\u0430\u043d\u044f\u0442"

    const-string v4, "\ud83c\udf19 \u041d\u043e\u0447\u043d\u043e\u0439"

    const-string v5, "\ud83d\udc8e \u041f\u0440\u043e"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lher/mod/ModStudioExt;->VIBES:[Ljava/lang/String;

    .line 34
    const/16 v0, 0xa

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lher/mod/ModStudioExt;->MONET_SWATCHES:[I

    return-void

    :array_0
    .array-data 4
        0x0
        -0x83c513
        -0x13b767
        -0xbc0a2
        -0x68cea
        -0xef467f
        -0xf9492c
        -0xc47d0a
        -0x9c990f
        -0x154cf8
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static appendCategoryExtras(Landroid/app/Activity;ILandroid/widget/LinearLayout;)V
    .locals 4

    .line 84
    if-eqz p0, :cond_9

    if-nez p2, :cond_0

    goto/16 :goto_1

    .line 86
    :cond_0
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v0

    .line 88
    const/16 v1, 0x10

    const/4 v2, 0x1

    if-eqz p1, :cond_1

    if-ne p1, v2, :cond_2

    .line 89
    :cond_1
    invoke-static {p0, v2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 90
    const-string v3, "\u041c\u0430\u0441\u0448\u0442\u0430\u0431, \u0441\u0442\u0435\u043a\u043b\u043e \u0438 \u0441\u0432\u043e\u0439 \u0446\u0432\u0435\u0442"

    invoke-static {p0, v0, v3}, Lher/mod/ModStudioExt;->sectionTitle(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    invoke-static {p0, v0}, Lher/mod/ModStudioExt;->buildZoomAndGlassCard(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 94
    :cond_2
    if-eqz p1, :cond_3

    const/4 v3, 0x2

    if-eq p1, v3, :cond_3

    if-ne p1, v2, :cond_4

    .line 95
    :cond_3
    invoke-static {p0, v2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 96
    const-string v3, "\u041d\u043e\u0432\u044b\u0435 \u0444\u043e\u0440\u043c\u044b \u0440\u0430\u043c\u043e\u043a, \u043c\u0443\u0437\u044b\u043a\u0430 \u0438 \u0432\u0430\u0439\u0431"

    invoke-static {p0, v0, v3}, Lher/mod/ModStudioExt;->sectionTitle(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 97
    invoke-static {p0, v0}, Lher/mod/ModStudioExt;->buildProfileAndFramesExtCard(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    :cond_4
    if-eqz p1, :cond_5

    const/4 v3, 0x3

    if-ne p1, v3, :cond_6

    .line 101
    :cond_5
    invoke-static {p0, v2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 102
    const-string v3, "\u041e\u0431\u043b\u0430\u0447\u043d\u0430\u044f \u0441\u0438\u043d\u0445\u0440\u043e\u043d\u0438\u0437\u0430\u0446\u0438\u044f HerMax"

    invoke-static {p0, v0, v3}, Lher/mod/ModStudioExt;->sectionTitle(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 103
    invoke-static {p0, v0}, Lher/mod/ModStudioExt;->buildCloudSyncCard(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    :cond_6
    if-eqz p1, :cond_7

    const/4 v3, 0x4

    if-ne p1, v3, :cond_8

    .line 107
    :cond_7
    invoke-static {p0, v2, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    const-string p1, "AyuGram \u0438 \u0430\u043d\u0442\u0438-\u0443\u0434\u0430\u043b\u0435\u043d\u0438\u0435"

    invoke-static {p0, v0, p1}, Lher/mod/ModStudioExt;->sectionTitle(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    invoke-static {p0, v0}, Lher/mod/ModStudioExt;->buildAyuCard(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 111
    :catchall_0
    move-exception p0

    :cond_8
    :goto_0
    nop

    .line 112
    return-void

    .line 84
    :cond_9
    :goto_1
    return-void
.end method

.method public static appendVibeToName(Landroid/content/Context;Ljava/lang/CharSequence;JZ)Ljava/lang/CharSequence;
    .locals 7

    .line 590
    if-eqz p1, :cond_8

    if-nez p0, :cond_0

    goto/16 :goto_3

    .line 591
    :cond_0
    invoke-static {p0, p2, p3, p4}, Lher/mod/ModCloud;->getUserNickColor(Landroid/content/Context;JZ)I

    move-result v0

    .line 592
    invoke-static {p0, p2, p3, p4}, Lher/mod/ModCloud;->getUserVibe(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object p2

    .line 593
    const/4 p3, 0x0

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p4

    if-nez p4, :cond_1

    const/4 p4, 0x1

    goto :goto_0

    :cond_1
    move p4, p3

    .line 594
    :goto_0
    if-nez v0, :cond_2

    if-nez p4, :cond_2

    return-object p1

    .line 596
    :cond_2
    instance-of v1, p1, Landroid/text/SpannableStringBuilder;

    if-eqz v1, :cond_3

    .line 597
    check-cast p1, Landroid/text/SpannableStringBuilder;

    goto :goto_1

    .line 598
    :cond_3
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    move-object p1, v1

    .line 599
    :goto_1
    const/16 v1, 0x21

    if-eqz v0, :cond_6

    .line 600
    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    .line 601
    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    const-class v4, Landroid/text/style/ImageSpan;

    invoke-virtual {p1, p3, v3, v4}, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/text/style/ImageSpan;

    .line 602
    if-eqz v3, :cond_5

    .line 603
    array-length v4, v3

    move v5, p3

    :goto_2
    if-ge v5, v4, :cond_5

    aget-object v6, v3, v5

    .line 604
    invoke-virtual {p1, v6}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    move-result v6

    .line 605
    if-lez v6, :cond_4

    if-ge v6, v2, :cond_4

    move v2, v6

    .line 603
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 608
    :cond_5
    if-lez v2, :cond_6

    .line 609
    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v3, v0}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {p1, v3, p3, v2, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 612
    :cond_6
    if-eqz p4, :cond_7

    .line 613
    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p3

    .line 614
    const-string p4, "  "

    invoke-virtual {p1, p4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p4

    invoke-virtual {p4, p2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 615
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object p0

    .line 616
    new-instance p2, Landroid/text/style/ForegroundColorSpan;

    iget p0, p0, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-direct {p2, p0}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p0

    invoke-virtual {p1, p2, p3, p0, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 618
    :cond_7
    return-object p1

    .line 590
    :cond_8
    :goto_3
    return-object p1
.end method

.method public static applyCustomAccent(Landroid/content/Context;Lher/mod/ModPrefs$Palette;)Lher/mod/ModPrefs$Palette;
    .locals 13

    .line 53
    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 55
    :cond_0
    :try_start_0
    const-string v0, "custom_accent_color"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    .line 56
    if-nez p0, :cond_1

    return-object p1

    .line 57
    :cond_1
    const/high16 v0, -0x1000000

    or-int v6, p0, v0

    .line 58
    iget-boolean p0, p1, Lher/mod/ModPrefs$Palette;->dark:Z

    const/4 v0, -0x1

    if-eqz p0, :cond_2

    .line 59
    iget p0, p1, Lher/mod/ModPrefs$Palette;->surface:I

    const/high16 v1, 0x3e800000    # 0.25f

    invoke-static {v6, p0, v1}, Lher/mod/ModStudioExt;->blend(IIF)I

    move-result p0

    move v7, p0

    goto :goto_0

    .line 60
    :cond_2
    const p0, 0x3e23d70a    # 0.16f

    invoke-static {v6, v0, p0}, Lher/mod/ModStudioExt;->blend(IIF)I

    move-result p0

    move v7, p0

    .line 61
    :goto_0
    invoke-static {v6}, Landroid/graphics/Color;->red(I)I

    move-result p0

    int-to-double v1, p0

    const-wide v3, 0x3fd322d0e5604189L    # 0.299

    mul-double/2addr v1, v3

    invoke-static {v6}, Landroid/graphics/Color;->green(I)I

    move-result p0

    int-to-double v3, p0

    const-wide v8, 0x3fe2c8b439581062L    # 0.587

    mul-double/2addr v3, v8

    add-double/2addr v1, v3

    invoke-static {v6}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-double v3, p0

    const-wide v8, 0x3fbd2f1a9fbe76c9L    # 0.114

    mul-double/2addr v3, v8

    add-double/2addr v1, v3

    const-wide v3, 0x406fe00000000000L    # 255.0

    div-double/2addr v1, v3

    .line 62
    const-wide v3, 0x3fe3d70a3d70a3d7L    # 0.62

    cmpl-double p0, v1, v3

    if-lez p0, :cond_3

    const p0, -0xeee7d9

    move v8, p0

    goto :goto_1

    :cond_3
    move v8, v0

    .line 63
    :goto_1
    new-instance p0, Lher/mod/ModPrefs$Palette;

    iget-boolean v2, p1, Lher/mod/ModPrefs$Palette;->dark:Z

    iget v3, p1, Lher/mod/ModPrefs$Palette;->bg:I

    iget v4, p1, Lher/mod/ModPrefs$Palette;->surface:I

    iget v5, p1, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    iget v9, p1, Lher/mod/ModPrefs$Palette;->ink:I

    iget v10, p1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    iget v11, p1, Lher/mod/ModPrefs$Palette;->flameBg:I

    iget v12, p1, Lher/mod/ModPrefs$Palette;->flameInk:I

    move-object v1, p0

    invoke-direct/range {v1 .. v12}, Lher/mod/ModPrefs$Palette;-><init>(ZIIIIIIIIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 67
    :catchall_0
    move-exception p0

    .line 68
    return-object p1
.end method

.method private static blend(IIF)I
    .locals 4

    .line 73
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 74
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p2

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 75
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 76
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, p2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, v0

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 77
    const/16 p1, 0xff

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p2, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static buildAyuCard(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;
    .locals 12

    .line 512
    invoke-static {p0, p1}, Lher/mod/ModStudioExt;->card(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 513
    const/4 v6, 0x1

    const/4 v7, 0x0

    const-string v3, "\u0410\u043d\u0442\u0438-\u0423\u0434\u0430\u043b\u0435\u043d\u0438\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0439"

    const-string v4, "\u0421\u043e\u0445\u0440\u0430\u043d\u044f\u0435\u0442 \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0435 \u0441\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a\u043e\u043c \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f \u043f\u0440\u044f\u043c\u043e \u0432 \u0447\u0430\u0442\u0435"

    const-string v5, "anti_delete"

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v7}, Lher/mod/ModStudioExt;->switchRow(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 514
    const/4 v1, 0x1

    const/16 v2, 0xa

    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 515
    const/4 v9, 0x1

    const/4 v10, 0x0

    const-string v6, "\u0410\u043d\u0442\u0438-\u0420\u0435\u0434\u0430\u043a\u0442\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u0435 (\u0438\u0441\u0442\u043e\u0440\u0438\u044f)"

    const-string v7, "\u041f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0435\u0442 \u043f\u0440\u0435\u0436\u043d\u0438\u0439 \u0442\u0435\u043a\u0441\u0442 \u043f\u0440\u0430\u0432\u043e\u043a ([\u0411\u044b\u043b\u043e: ...])"

    const-string v8, "anti_edit"

    move-object v4, p0

    move-object v5, p1

    invoke-static/range {v4 .. v10}, Lher/mod/ModStudioExt;->switchRow(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 516
    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 517
    const/4 v9, 0x0

    const-string v6, "\u041d\u0435 \u043e\u0442\u043c\u0435\u0447\u0430\u0442\u044c \u043f\u0440\u043e\u0441\u043b\u0443\u0448\u043a\u0443 \u0413\u0421"

    const-string v7, "\u0421\u043a\u0440\u044b\u0432\u0430\u0435\u0442 \u0441\u0442\u0430\u0442\u0443\u0441 \u043f\u0440\u043e\u0441\u043b\u0443\u0448\u0438\u0432\u0430\u043d\u0438\u044f \u0433\u043e\u043b\u043e\u0441\u043e\u0432\u044b\u0445 (AUDIO_PLAY)"

    const-string v8, "nolisten"

    invoke-static/range {v4 .. v10}, Lher/mod/ModStudioExt;->switchRow(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 518
    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 519
    const-string v6, "\u0424\u043e\u0442\u043e \u0432 \u043c\u0430\u043a\u0441\u0438\u043c\u0430\u043b\u044c\u043d\u043e\u043c \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u0435"

    const-string v7, "\u0423\u0431\u0438\u0440\u0430\u0435\u0442 \u0441\u0438\u043b\u044c\u043d\u043e\u0435 JPEG-\u0441\u0436\u0430\u0442\u0438\u0435 \u043f\u0440\u0438 \u043e\u0442\u043f\u0440\u0430\u0432\u043a\u0435 \u0444\u043e\u0442\u043e"

    const-string v8, "orig_media"

    invoke-static/range {v4 .. v10}, Lher/mod/ModStudioExt;->switchRow(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 520
    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 521
    new-instance v9, Lher/mod/ModStudioExt$$ExternalSyntheticLambda1;

    invoke-direct {v9}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda1;-><init>()V

    const-string v5, "\u041f\u043b\u0430\u0448\u043a\u0430 \u00ab\ud83d\udd25 \u041e\u0433\u043e\u043d\u044c\u043a\u0438\u00bb \u0432 \u0447\u0430\u0442\u0430\u0445"

    const-string v6, "\u041f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c \u0431\u0430\u043d\u043d\u0435\u0440 \u0441 \u0441\u0435\u0440\u0438\u044f\u043c\u0438 \u0432 \u0441\u043f\u0438\u0441\u043a\u0435 \u0447\u0430\u0442\u043e\u0432"

    const-string v7, "show_streak_banner"

    const/4 v8, 0x1

    move-object v3, p0

    move-object v4, p1

    invoke-static/range {v3 .. v9}, Lher/mod/ModStudioExt;->switchRow(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 522
    const/16 v2, 0xe

    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 524
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 525
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\ud83d\uddc2 \u041e\u0442\u043a\u0440\u044b\u0442\u044c \u0430\u0440\u0445\u0438\u0432 \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0445 \u0438 \u043f\u0440\u0430\u0432\u043e\u043a ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p0}, Lher/mod/ModAyu;->getArchiveSnapshot(Landroid/content/Context;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 526
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 527
    iget v4, p1, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 528
    const/high16 v4, 0x41580000    # 13.5f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 529
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v6, 0x258

    invoke-static {p0, v5, v6}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 530
    iget v5, p1, Lher/mod/ModPrefs$Palette;->accentSoft:I

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 531
    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41300000    # 11.0f

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v2, v7, v9, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 532
    invoke-static {v2}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 533
    new-instance v7, Lher/mod/ModStudioExt$$ExternalSyntheticLambda2;

    invoke-direct {v7, p0}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 534
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 536
    const/16 v2, 0x8

    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 537
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 538
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\ud83d\udd25 \u0426\u0435\u043d\u0442\u0440 \u043e\u0433\u043e\u043d\u044c\u043a\u043e\u0432 \u0438 \u0437\u0430\u043c\u043e\u0440\u043e\u0437\u043e\u043a ("

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p0}, Lher/mod/ModStreaksV2;->getFreezeCount(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " \u2744\ufe0f)"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 539
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 540
    iget v2, p1, Lher/mod/ModPrefs$Palette;->flameInk:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 541
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 542
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-static {p0, v2, v6}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 543
    iget p1, p1, Lher/mod/ModPrefs$Palette;->flameBg:I

    invoke-static {p0, p1}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 544
    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v1, p1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 545
    invoke-static {v1}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 546
    new-instance p1, Lher/mod/ModStudioExt$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 547
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 548
    return-object v0
.end method

.method private static buildCloudSyncCard(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;
    .locals 16

    .line 427
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {p0 .. p1}, Lher/mod/ModStudioExt;->card(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 428
    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v3

    .line 430
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 431
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u041e\u0431\u043b\u0430\u0447\u043d\u044b\u0439 \u0441\u0435\u0440\u0432\u0435\u0440 HerMax (Firebase RTDB) \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442! \u0417\u043d\u0430\u0447\u043a\u0438, \u043c\u0443\u0437\u044b\u043a\u0430, \u043f\u0440\u0435\u0432\u044c\u044e \u0438 \u0440\u0430\u043c\u043a\u0438 \u0442\u0435\u043f\u0435\u0440\u044c \u0441\u0438\u043d\u0445\u0440\u043e\u043d\u0438\u0437\u0438\u0440\u0443\u044e\u0442\u0441\u044f \u043c\u0435\u0436\u0434\u0443 \u0434\u0440\u0443\u0437\u044c\u044f\u043c\u0438 \u043d\u0430\u043f\u0440\u044f\u043c\u0443\u044e \u0431\u0435\u0437 \u043d\u0435\u043e\u0431\u0445\u043e\u0434\u0438\u043c\u043e\u0441\u0442\u0438 \u0441\u043b\u0430\u0442\u044c \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f.\n\u0412\u0430\u0448 ID: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-wide/16 v7, 0x0

    cmp-long v7, v3, v7

    if-lez v7, :cond_0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    goto :goto_0

    :cond_0
    const-string v3, "\u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0447\u0430\u0442\u044b \u0434\u043b\u044f \u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0435\u043d\u0438\u044f"

    :goto_0
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\u0421\u0442\u0430\u0442\u0443\u0441: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 432
    invoke-static {}, Lher/mod/ModCloud;->getStatusText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 431
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 433
    iget v3, v1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 434
    const/high16 v3, 0x41480000    # 12.5f

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 435
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 436
    const/16 v3, 0xa

    const/4 v4, 0x1

    invoke-static {v0, v4, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 438
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 439
    const-string v5, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u0438 \u0438 \u0441\u0438\u043d\u0445\u0440\u043e\u043d\u0438\u0437\u0430\u0446\u0438\u044e"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 440
    const/16 v5, 0x11

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 441
    iget v6, v1, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 442
    const/high16 v6, 0x41580000    # 13.5f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 443
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v8, 0x258

    invoke-static {v0, v7, v8}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 444
    iget v7, v1, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v0, v7}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 445
    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v3, v9, v11, v7, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 446
    invoke-static {v3}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 447
    new-instance v7, Lher/mod/ModStudioExt$$ExternalSyntheticLambda9;

    invoke-direct {v7, v0}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda9;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 452
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 454
    invoke-static/range {p0 .. p0}, Lher/mod/ModBadges;->isDeveloper(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 455
    const/16 v3, 0xc

    invoke-static {v0, v4, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 456
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 457
    const-string v7, "\ud83d\udc51 \u0411\u044b\u0441\u0442\u0440\u0430\u044f \u0432\u044b\u0434\u0430\u0447\u0430 \u0437\u043d\u0430\u0447\u043a\u0430 \u0434\u0440\u0443\u0433\u0443 \u0432 \u043e\u0431\u043b\u0430\u043a\u043e (\u0431\u0435\u0437 \u0442\u043e\u043a\u0435\u043d\u0430)"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 458
    iget v7, v1, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 459
    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 460
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v9, 0x2bc

    invoke-static {v0, v7, v9}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 461
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 462
    const/4 v3, 0x6

    invoke-static {v0, v4, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 464
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 465
    const-string v7, "ID \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044f (\u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 123456789)"

    invoke-virtual {v3, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 466
    iget v7, v1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v3, v7}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 467
    iget v7, v1, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v3, v7}, Landroid/widget/EditText;->setTextColor(I)V

    .line 468
    invoke-virtual {v3, v6}, Landroid/widget/EditText;->setTextSize(F)V

    .line 469
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 470
    iget v6, v1, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v0, v6, v7}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 471
    invoke-static {v0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 472
    invoke-virtual {v3, v6, v6, v6, v6}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 473
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 474
    const/16 v6, 0x8

    invoke-static {v0, v4, v6}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 476
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 477
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 478
    const/4 v9, 0x5

    const/4 v11, 0x7

    const/4 v12, 0x3

    filled-new-array {v12, v9, v11}, [I

    move-result-object v9

    .line 479
    const-string v11, "\u2605 \u0414\u0440\u0443\u0433"

    const-string v13, "\u2713+\u2605 \u0412\u0441\u0451"

    const-string v14, "\u2713 \u0413\u0430\u043b\u043e\u0447\u043a\u0430"

    filled-new-array {v14, v11, v13}, [Ljava/lang/String;

    move-result-object v11

    .line 480
    move v13, v6

    :goto_1
    if-ge v13, v12, :cond_2

    .line 481
    aget v14, v9, v13

    .line 482
    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 483
    aget-object v12, v11, v13

    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 484
    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 485
    iget v12, v1, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 486
    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 487
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-static {v0, v12, v8}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 488
    iget v12, v1, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v0, v12}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 489
    invoke-static {v0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v15, v12, v7, v8, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 490
    invoke-static {v15}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 491
    new-instance v5, Lher/mod/ModStudioExt$$ExternalSyntheticLambda10;

    invoke-direct {v5, v3, v0, v14}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda10;-><init>(Landroid/widget/EditText;Landroid/app/Activity;I)V

    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 502
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 503
    if-lez v13, :cond_1

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {v0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 504
    :cond_1
    invoke-virtual {v4, v15, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 480
    add-int/lit8 v13, v13, 0x1

    const/16 v5, 0x11

    const/high16 v7, 0x41400000    # 12.0f

    const/16 v8, 0x258

    const/4 v12, 0x3

    goto :goto_1

    .line 506
    :cond_2
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 508
    :cond_3
    return-object v2
.end method

.method private static buildProfileAndFramesExtCard(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;
    .locals 17

    .line 283
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {p0 .. p1}, Lher/mod/ModStudioExt;->card(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 286
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 287
    const-string v4, "\ud83c\udfb5 \u041d\u0430\u0439\u0442\u0438 \u0438 \u043f\u043e\u0441\u0442\u0430\u0432\u0438\u0442\u044c \u043f\u0435\u0441\u043d\u044e \u0438\u0437 \u0441\u0435\u0442\u0438 (\u043f\u0440\u0435\u0432\u044c\u044e 30\u0441)"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 288
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 289
    iget v4, v1, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 290
    const/high16 v4, 0x41580000    # 13.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 291
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v6, 0x258

    invoke-static {v0, v5, v6}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 292
    iget v5, v1, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 293
    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41300000    # 11.0f

    invoke-static {v0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v3, v7, v9, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 294
    invoke-static {v3}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 295
    new-instance v7, Lher/mod/ModStudioExt$$ExternalSyntheticLambda11;

    invoke-direct {v7, v0}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda11;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 296
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 297
    const/4 v3, 0x1

    const/16 v7, 0xe

    invoke-static {v0, v3, v7}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 300
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 301
    const-string v10, "\u041d\u043e\u0432\u044b\u0435 \u0444\u043e\u0440\u043c\u044b \u0440\u0430\u043c\u043e\u043a (\u0444\u043e\u0442\u043e \u043f\u043e\u0434\u0441\u0442\u0440\u0430\u0438\u0432\u0430\u0435\u0442\u0441\u044f \u043f\u043e\u0434 \u0444\u043e\u0440\u043c\u0443)"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 302
    iget v10, v1, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 303
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 304
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-static {v0, v10, v6}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 305
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 306
    const/16 v9, 0x8

    invoke-static {v0, v3, v9}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 308
    new-instance v9, Landroid/widget/HorizontalScrollView;

    invoke-direct {v9, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 309
    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 310
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 311
    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 312
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getFrameStyle(Landroid/content/Context;)I

    move-result v12

    .line 313
    const/16 v13, 0x9

    new-array v14, v13, [I

    fill-array-data v14, :array_0

    .line 314
    move v15, v10

    :goto_0
    if-ge v15, v13, :cond_5

    .line 315
    aget v13, v14, v15

    .line 316
    if-ne v12, v13, :cond_0

    move/from16 v16, v3

    goto :goto_1

    :cond_0
    move/from16 v16, v10

    .line 317
    :goto_1
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 318
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 319
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 320
    if-eqz v16, :cond_1

    iget v4, v1, Lher/mod/ModPrefs$Palette;->accentSoft:I

    goto :goto_2

    :cond_1
    iget v4, v1, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_2
    invoke-static {v0, v4, v5}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 321
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v0, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v6, v5, v10, v4, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 322
    const/16 v4, 0x2a

    invoke-static {v0, v13, v4}, Lher/mod/ModFramesV2;->makeFramePreviewView(Landroid/content/Context;II)Landroid/widget/FrameLayout;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 323
    const/4 v4, 0x4

    invoke-static {v0, v3, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 324
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 325
    invoke-static {v13}, Lher/mod/ModFramesV2;->styleName(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 326
    if-eqz v16, :cond_2

    iget v5, v1, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_3

    :cond_2
    iget v5, v1, Lher/mod/ModPrefs$Palette;->ink:I

    :goto_3
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 327
    const/high16 v5, 0x41380000    # 11.5f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 328
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    if-eqz v16, :cond_3

    const/16 v8, 0x2bc

    goto :goto_4

    :cond_3
    const/16 v8, 0x1f4

    :goto_4
    invoke-static {v0, v5, v8}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 329
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 330
    invoke-static {v6}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 331
    new-instance v4, Lher/mod/ModStudioExt$$ExternalSyntheticLambda12;

    invoke-direct {v4, v0, v13}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda12;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 339
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 340
    if-lez v15, :cond_4

    invoke-static {v0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 341
    :cond_4
    invoke-virtual {v11, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 314
    add-int/lit8 v15, v15, 0x1

    const/high16 v4, 0x41580000    # 13.5f

    const/high16 v5, 0x41600000    # 14.0f

    const/16 v6, 0x258

    const/16 v7, 0xe

    const/high16 v8, 0x41300000    # 11.0f

    const/4 v10, 0x0

    const/16 v13, 0x9

    goto/16 :goto_0

    .line 343
    :cond_5
    invoke-virtual {v9, v11}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 344
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 345
    const/16 v4, 0xc

    invoke-static {v0, v3, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 348
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 349
    const-string v5, "\u0426\u0432\u0435\u0442 \u0440\u0430\u043c\u043a\u0438 (\u0432\u0438\u0434\u0435\u043d \u0443 \u0434\u0440\u0443\u0437\u0435\u0439)"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 350
    iget v5, v1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 351
    const/high16 v5, 0x41480000    # 12.5f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 352
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 353
    const/4 v4, 0x6

    invoke-static {v0, v3, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 355
    new-instance v5, Landroid/widget/HorizontalScrollView;

    invoke-direct {v5, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 356
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 357
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 358
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 359
    const-string v8, "frame_color"

    invoke-static {v0, v8, v6}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v8

    .line 360
    const/4 v6, 0x0

    :goto_5
    const/high16 v9, 0x41400000    # 12.0f

    const/high16 v10, 0x40c00000    # 6.0f

    const/4 v11, 0x5

    if-gt v6, v11, :cond_a

    .line 361
    nop

    .line 362
    if-ne v8, v6, :cond_6

    move v11, v3

    goto :goto_6

    :cond_6
    const/4 v11, 0x0

    .line 363
    :goto_6
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 364
    invoke-static {v6}, Lher/mod/ModFramesV2;->colorName(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 365
    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 366
    if-eqz v11, :cond_7

    iget v13, v1, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_7

    :cond_7
    iget v13, v1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_7
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 367
    if-eqz v11, :cond_8

    iget v11, v1, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_8

    :cond_8
    iget v11, v1, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_8
    invoke-static {v0, v11}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 368
    invoke-static {v0, v9}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v9}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v12, v11, v13, v9, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 369
    invoke-static {v12}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 370
    new-instance v9, Lher/mod/ModStudioExt$$ExternalSyntheticLambda13;

    invoke-direct {v9, v0, v6}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda13;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 377
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v9, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 378
    if-lez v6, :cond_9

    invoke-static {v0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 379
    :cond_9
    invoke-virtual {v7, v12, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 360
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 381
    :cond_a
    invoke-virtual {v5, v7}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 382
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 383
    const/16 v5, 0xe

    invoke-static {v0, v3, v5}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 386
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 387
    const-string v6, "\u0412\u0430\u0439\u0431-\u0441\u0442\u0430\u0442\u0443\u0441 \u0440\u044f\u0434\u043e\u043c \u0441 \u0438\u043c\u0435\u043d\u0435\u043c"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 388
    iget v6, v1, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 389
    const/high16 v6, 0x41580000    # 13.5f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 390
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v7, 0x258

    invoke-static {v0, v6, v7}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 391
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 392
    invoke-static {v0, v3, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 394
    new-instance v3, Landroid/widget/HorizontalScrollView;

    invoke-direct {v3, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 395
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 396
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 397
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 398
    const-string v6, "self_vibe"

    const-string v7, ""

    invoke-static {v0, v6, v7}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 399
    nop

    :goto_9
    sget-object v7, Lher/mod/ModStudioExt;->VIBES:[Ljava/lang/String;

    array-length v7, v7

    if-ge v4, v7, :cond_f

    .line 400
    sget-object v7, Lher/mod/ModStudioExt;->VIBES:[Ljava/lang/String;

    aget-object v7, v7, v4

    .line 401
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 402
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 403
    if-nez v4, :cond_b

    const-string v12, "\u0423\u0431\u0440\u0430\u0442\u044c"

    goto :goto_a

    :cond_b
    move-object v12, v7

    :goto_a
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 404
    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 405
    if-eqz v8, :cond_c

    iget v12, v1, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_b

    :cond_c
    iget v12, v1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_b
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 406
    if-eqz v8, :cond_d

    iget v8, v1, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_c

    :cond_d
    iget v8, v1, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_c
    invoke-static {v0, v8}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 407
    const/high16 v8, 0x41300000    # 11.0f

    invoke-static {v0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v11, v12, v13, v14, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 408
    invoke-static {v11}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 409
    new-instance v12, Lher/mod/ModStudioExt$$ExternalSyntheticLambda14;

    invoke-direct {v12, v0, v7}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda14;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 417
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v7, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 418
    if-lez v4, :cond_e

    invoke-static {v0, v10}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 419
    :cond_e
    invoke-virtual {v5, v11, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 399
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 421
    :cond_f
    invoke-virtual {v3, v5}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 422
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 423
    return-object v2

    :array_0
    .array-data 4
        0x0
        0x2
        0x6
        0x7
        0x8
        0x1
        0x3
        0x4
        0x5
    .end array-data
.end method

.method private static buildZoomAndGlassCard(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;
    .locals 17

    .line 135
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-static/range {p0 .. p1}, Lher/mod/ModStudioExt;->card(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 138
    invoke-static/range {p0 .. p0}, Lher/mod/ModZoom;->getZoomPercent(Landroid/content/Context;)I

    move-result v0

    .line 139
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 140
    const/4 v10, 0x0

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 141
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 142
    const-string v3, "\u041f\u0440\u0438\u0431\u043b\u0438\u0436\u0435\u043d\u0438\u0435 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430 (UI Zoom)"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    iget v3, v8, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 144
    const/high16 v11, 0x41600000    # 14.0f

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 145
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v12, 0x258

    invoke-static {v7, v3, v12}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 146
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v10, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 149
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "%"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    iget v3, v8, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 151
    const/high16 v3, 0x41580000    # 13.5f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 152
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v6, 0x2bc

    invoke-static {v7, v3, v6}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 153
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 156
    new-instance v1, Landroid/widget/SeekBar;

    invoke-direct {v1, v7}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 157
    const/16 v3, 0x2d

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setMax(I)V

    .line 158
    add-int/lit8 v6, v0, -0x55

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v10, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 159
    new-instance v3, Lher/mod/ModStudioExt$1;

    invoke-direct {v3, v2, v7}, Lher/mod/ModStudioExt$1;-><init>(Landroid/widget/TextView;Landroid/app/Activity;)V

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 169
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 172
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 173
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 174
    const/16 v2, 0x70

    const/16 v3, 0x7a

    const/16 v6, 0x5f

    const/16 v13, 0x64

    filled-new-array {v6, v13, v2, v3}, [I

    move-result-object v2

    .line 175
    const-string v3, "\u041f\u043e\u0431\u043b\u0438\u0436\u0435"

    const-string v6, "\u041a\u0440\u0443\u043f\u043d\u043e"

    const-string v13, "\u041a\u043e\u043c\u043f\u0430\u043a\u0442"

    const-string v14, "100%"

    filled-new-array {v13, v14, v3, v6}, [Ljava/lang/String;

    move-result-object v3

    .line 176
    move v6, v10

    :goto_0
    const/16 v13, 0x11

    const/high16 v14, 0x41000000    # 8.0f

    const/4 v12, 0x4

    if-ge v6, v12, :cond_4

    .line 177
    aget v12, v2, v6

    .line 178
    sub-int v16, v0, v12

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->abs(I)I

    move-result v11

    const/4 v15, 0x2

    if-gt v11, v15, :cond_0

    const/4 v15, 0x1

    goto :goto_1

    :cond_0
    move v15, v10

    .line 179
    :goto_1
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 180
    aget-object v4, v3, v6

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 181
    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 182
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 183
    if-eqz v15, :cond_1

    iget v4, v8, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_2

    :cond_1
    iget v4, v8, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_2
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 184
    if-eqz v15, :cond_2

    iget v4, v8, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_3

    :cond_2
    iget v4, v8, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_3
    invoke-static {v7, v4}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 185
    invoke-static {v7, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-static {v7, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v7, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v7, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v11, v4, v15, v14, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 186
    invoke-static {v11}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 187
    new-instance v4, Lher/mod/ModStudioExt$$ExternalSyntheticLambda4;

    invoke-direct {v4, v7, v12}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 192
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v4, v10, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 193
    if-lez v6, :cond_3

    invoke-static {v7, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 194
    :cond_3
    invoke-virtual {v1, v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    add-int/lit8 v6, v6, 0x1

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v11, 0x41600000    # 14.0f

    const/16 v12, 0x258

    goto :goto_0

    .line 196
    :cond_4
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 197
    const/16 v11, 0xe

    const/4 v0, 0x1

    invoke-static {v7, v0, v11}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 200
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 201
    const-string v1, "\u0421\u0442\u0435\u043a\u043b\u044f\u043d\u043d\u0430\u044f \u043d\u0438\u0436\u043d\u044f\u044f \u043f\u0430\u043d\u0435\u043b\u044c"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 202
    iget v1, v8, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 203
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 204
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v2, 0x258

    invoke-static {v7, v1, v2}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 205
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 206
    const/4 v0, 0x6

    const/4 v1, 0x1

    invoke-static {v7, v1, v0}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 208
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 209
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 210
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getBarStyle(Landroid/content/Context;)I

    move-result v1

    .line 211
    const-string v2, "\u041f\u0438\u043b\u044e\u043b\u044f"

    const-string v3, "\u0416\u0438\u0434\u043a\u043e\u0435"

    const-string v4, "\u0421\u0442\u0435\u043a\u043b\u043e"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 212
    move v3, v10

    :goto_4
    const/4 v4, 0x3

    if-ge v3, v4, :cond_9

    .line 213
    nop

    .line 214
    if-ne v1, v3, :cond_5

    const/4 v4, 0x1

    goto :goto_5

    :cond_5
    move v4, v10

    .line 215
    :goto_5
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 216
    aget-object v6, v2, v3

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 217
    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 218
    const/high16 v6, 0x41480000    # 12.5f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 219
    if-eqz v4, :cond_6

    iget v6, v8, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_6

    :cond_6
    iget v6, v8, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_6
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 220
    if-eqz v4, :cond_7

    iget v4, v8, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_7

    :cond_7
    iget v4, v8, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    :goto_7
    invoke-static {v7, v4}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 221
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v7, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v7, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v7, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v5, v6, v12, v4, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 222
    invoke-static {v5}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 223
    new-instance v4, Lher/mod/ModStudioExt$$ExternalSyntheticLambda5;

    invoke-direct {v4, v7, v3}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 229
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v4, v10, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 230
    if-lez v3, :cond_8

    invoke-static {v7, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v15

    iput v15, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 231
    :cond_8
    invoke-virtual {v0, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 233
    :cond_9
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 234
    const/16 v0, 0xc

    const/4 v1, 0x1

    invoke-static {v7, v1, v0}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 236
    new-instance v6, Lher/mod/ModStudioExt$$ExternalSyntheticLambda6;

    invoke-direct {v6}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda6;-><init>()V

    const-string v2, "\u0421\u043a\u0440\u044b\u0442\u044c \u0432\u043a\u043b\u0430\u0434\u043a\u0443 \u00ab\u0417\u0432\u043e\u043d\u043a\u0438\u00bb"

    const-string v3, "\u041e\u0441\u0442\u0430\u0432\u043b\u044f\u0435\u0442 \u0442\u043e\u043b\u044c\u043a\u043e \u043d\u0443\u0436\u043d\u044b\u0435 \u0440\u0430\u0437\u0434\u0435\u043b\u044b \u0432\u043d\u0438\u0437\u0443"

    const-string v4, "hide_calls_tab"

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v6}, Lher/mod/ModStudioExt;->switchRow(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 237
    const/16 v12, 0x8

    const/4 v0, 0x1

    invoke-static {v7, v0, v12}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 238
    new-instance v6, Lher/mod/ModStudioExt$$ExternalSyntheticLambda7;

    invoke-direct {v6}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda7;-><init>()V

    const-string v2, "\u0421\u043a\u0440\u044b\u0442\u044c \u0432\u043a\u043b\u0430\u0434\u043a\u0443 \u00ab\u041a\u043e\u043d\u0442\u0430\u043a\u0442\u044b\u00bb"

    const-string v3, "\u0423\u0431\u0438\u0440\u0430\u0435\u0442 \u043b\u0438\u0448\u043d\u044e\u044e \u0438\u043a\u043e\u043d\u043a\u0443 \u0438\u0437 \u043d\u0438\u0436\u043d\u0435\u0439 \u043f\u0430\u043d\u0435\u043b\u0438"

    const-string v4, "hide_contacts_tab"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v6}, Lher/mod/ModStudioExt;->switchRow(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 239
    const/4 v0, 0x1

    invoke-static {v7, v0, v11}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 242
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 243
    const-string v1, "\u0421\u0432\u043e\u0439 \u0430\u043a\u0446\u0435\u043d\u0442\u043d\u044b\u0439 \u0446\u0432\u0435\u0442 (Monet)"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    iget v1, v8, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 245
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 246
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v2, 0x258

    invoke-static {v7, v1, v2}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 247
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 248
    const/4 v0, 0x1

    invoke-static {v7, v0, v12}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 250
    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, v7}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 251
    invoke-virtual {v1, v10}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 252
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 253
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 254
    const-string v3, "custom_accent_color"

    invoke-static {v7, v3, v10}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    .line 255
    const/high16 v4, 0x42080000    # 34.0f

    invoke-static {v7, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 256
    move v5, v10

    :goto_8
    sget-object v6, Lher/mod/ModStudioExt;->MONET_SWATCHES:[I

    array-length v6, v6

    if-ge v5, v6, :cond_10

    .line 257
    sget-object v6, Lher/mod/ModStudioExt;->MONET_SWATCHES:[I

    aget v6, v6, v5

    .line 258
    if-ne v3, v6, :cond_a

    move v11, v0

    goto :goto_9

    :cond_a
    move v11, v10

    .line 259
    :goto_9
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 260
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 261
    if-nez v5, :cond_b

    const-string v11, "\u21ba"

    goto :goto_a

    :cond_b
    if-eqz v11, :cond_c

    const-string v11, "\u2713"

    goto :goto_a

    :cond_c
    const-string v11, ""

    :goto_a
    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 262
    if-nez v5, :cond_d

    iget v11, v8, Lher/mod/ModPrefs$Palette;->ink:I

    goto :goto_b

    :cond_d
    const/4 v11, -0x1

    :goto_b
    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 263
    const/high16 v11, 0x41500000    # 13.0f

    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 264
    if-nez v6, :cond_e

    iget v11, v8, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    goto :goto_c

    :cond_e
    move v11, v6

    :goto_c
    invoke-static {v7, v11}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 265
    invoke-static {v12}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 266
    new-instance v11, Lher/mod/ModStudioExt$$ExternalSyntheticLambda8;

    invoke-direct {v11, v7, v6}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda8;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 273
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 274
    if-lez v5, :cond_f

    invoke-static {v7, v14}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 275
    :cond_f
    invoke-virtual {v2, v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    .line 277
    :cond_10
    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 278
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 279
    return-object v9
.end method

.method private static card(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;
    .locals 2

    .line 126
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 127
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 128
    iget p1, p1, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static {p0}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v1

    invoke-static {p1, v1}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result p1

    invoke-static {p0}, Lher/mod/ModPrefs;->getCardRadiusDp(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p0, p1, v1}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 129
    const/high16 p1, 0x41800000    # 16.0f

    invoke-static {p0, p1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p0

    .line 130
    invoke-virtual {v0, p0, p0, p0, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 131
    return-object v0
.end method

.method static synthetic lambda$buildAyuCard$13(Landroid/view/View;)V
    .locals 0

    .line 521
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    return-void
.end method

.method static synthetic lambda$buildAyuCard$14(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 533
    invoke-static {p0}, Lher/mod/ModAyu;->openArchiveScreen(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$buildAyuCard$15(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 546
    invoke-static {p0}, Lher/mod/ModStreaksV2;->showStreaksHubDialog(Landroid/app/Activity;)V

    return-void
.end method

.method public static buildBadgeRefreshHintCard(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)Landroid/widget/LinearLayout;
    .locals 10

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v2, p1, Lher/mod/ModPrefs$Palette;->accentSoft:I

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p0, v2, v3}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u041a\u0430\u043a \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0437\u043d\u0430\u0447\u043a\u0438 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u044f\u0445"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v5, p1, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v7, 0x258

    invoke-static {p0, v6, v7}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v4, 0x4

    invoke-static {p0, v1, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "\u0427\u0442\u043e\u0431\u044b \u043f\u043e\u044f\u0432\u0438\u043b\u0438\u0441\u044c \u0437\u043d\u0430\u0447\u043a\u0438, \u043e\u0431\u043d\u043e\u0432\u0438\u0442\u0435 \u043f\u0440\u043e\u0444\u0438\u043b\u0438 \u0438 \u0441\u0438\u043d\u0445\u0440\u043e\u043d\u0438\u0437\u0430\u0446\u0438\u044e \u0441 \u043e\u0431\u043b\u0430\u043a\u043e\u043c."

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v6, p1, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v4, 0xa

    invoke-static {p0, v1, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u0438"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v4, 0x11

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    iget v4, p1, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-static {p0, v4, v7}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v4, p1, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {p0, v4}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {p0, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41100000    # 9.0f

    invoke-static {p0, v5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v4, v5, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-static {v1}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    new-instance v4, Lher/mod/ModStudioExt$$ExternalSyntheticLambda9;

    invoke-direct {v4, p0}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda9;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method static synthetic lambda$buildCloudSyncCard$10(Landroid/app/Activity;Landroid/view/View;)V
    .locals 4

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lher/mod/ModCloud;->uploadSelfStateAsync(Landroid/content/Context;Z)V

    invoke-static {p0}, Lher/mod/ModCloud;->fetchKnownPeersAsync(Landroid/content/Context;)V

    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    const-string p1, "\u041f\u0440\u043e\u0444\u0438\u043b\u0438 \u0438 \u0437\u043d\u0430\u0447\u043a\u0438 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u044b"

    goto :goto_0

    :cond_0
    const-string p1, "\u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0441\u0432\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0432 MAX, \u0437\u0430\u0442\u0435\u043c \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u043a\u043d\u043e\u043f\u043a\u0443 \u0441\u043d\u043e\u0432\u0430"

    :goto_0
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$buildCloudSyncCard$11(Landroid/app/Activity;J)V
    .locals 2

    .line 495
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0417\u043d\u0430\u0447\u043e\u043a \u0432\u044b\u0434\u0430\u043d UID "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u043e \u0438 \u0432 \u043e\u0431\u043b\u0430\u043a\u043e!"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 496
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 497
    return-void
.end method

.method static synthetic lambda$buildCloudSyncCard$12(Landroid/widget/EditText;Landroid/app/Activity;ILandroid/view/View;)V
    .locals 2

    .line 493
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 494
    new-instance p0, Lher/mod/ModStudioExt$$ExternalSyntheticLambda16;

    invoke-direct {p0, p1, v0, v1}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda16;-><init>(Landroid/app/Activity;J)V

    invoke-static {p1, v0, v1, p2, p0}, Lher/mod/ModCloud;->pushOwnerGrantAsync(Landroid/content/Context;JILjava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 500
    goto :goto_0

    .line 498
    :catchall_0
    move-exception p0

    .line 499
    const-string p0, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043a\u043e\u0440\u0440\u0435\u043a\u0442\u043d\u044b\u0439 \u0447\u0438\u0441\u043b\u043e\u0432\u043e\u0439 ID"

    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 501
    :goto_0
    return-void
.end method

.method static synthetic lambda$buildProfileAndFramesExtCard$5(Landroid/app/Activity;)V
    .locals 0

    .line 295
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    return-void
.end method

.method static synthetic lambda$buildProfileAndFramesExtCard$6(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 295
    new-instance p1, Lher/mod/ModStudioExt$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, p1}, Lher/mod/ModMusicV2;->showOnlineSearchDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$buildProfileAndFramesExtCard$7(Landroid/app/Activity;ILandroid/view/View;)V
    .locals 0

    .line 332
    const-string p2, "frame_style"

    invoke-static {p0, p2, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 333
    invoke-static {}, Lher/mod/ModPrefs;->bumpConfigVersion()V

    .line 334
    invoke-static {}, Lher/mod/ModFrames;->invalidateCache()V

    .line 335
    const/4 p1, 0x1

    invoke-static {p0, p1}, Lher/mod/ModCloud;->uploadSelfStateAsync(Landroid/content/Context;Z)V

    .line 336
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 337
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    .line 338
    return-void
.end method

.method static synthetic lambda$buildProfileAndFramesExtCard$8(Landroid/app/Activity;ILandroid/view/View;)V
    .locals 0

    .line 371
    const-string p2, "frame_color"

    invoke-static {p0, p2, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 372
    invoke-static {}, Lher/mod/ModPrefs;->bumpConfigVersion()V

    .line 373
    const/4 p1, 0x1

    invoke-static {p0, p1}, Lher/mod/ModCloud;->uploadSelfStateAsync(Landroid/content/Context;Z)V

    .line 374
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 375
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    .line 376
    return-void
.end method

.method static synthetic lambda$buildProfileAndFramesExtCard$9(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 410
    const-string p2, "self_vibe"

    invoke-static {p0, p2, p1}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    invoke-static {}, Lher/mod/ModPrefs;->bumpConfigVersion()V

    .line 412
    const/4 p1, 0x1

    invoke-static {p0, p1}, Lher/mod/ModCloud;->uploadSelfStateAsync(Landroid/content/Context;Z)V

    .line 413
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 414
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 415
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    .line 416
    return-void
.end method

.method static synthetic lambda$buildZoomAndGlassCard$0(Landroid/app/Activity;ILandroid/view/View;)V
    .locals 0

    .line 188
    invoke-static {p0, p1}, Lher/mod/ModZoom;->setZoomPercent(Landroid/content/Context;I)V

    .line 189
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 190
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    .line 191
    return-void
.end method

.method static synthetic lambda$buildZoomAndGlassCard$1(Landroid/app/Activity;ILandroid/view/View;)V
    .locals 0

    .line 224
    const-string p2, "bar_style"

    invoke-static {p0, p2, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 225
    invoke-static {}, Lher/mod/ModPrefs;->bumpConfigVersion()V

    .line 226
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 227
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    .line 228
    return-void
.end method

.method static synthetic lambda$buildZoomAndGlassCard$2(Landroid/view/View;)V
    .locals 0

    .line 236
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    return-void
.end method

.method static synthetic lambda$buildZoomAndGlassCard$3(Landroid/view/View;)V
    .locals 0

    .line 238
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    return-void
.end method

.method static synthetic lambda$buildZoomAndGlassCard$4(Landroid/app/Activity;ILandroid/view/View;)V
    .locals 0

    .line 267
    const-string p2, "custom_accent_color"

    invoke-static {p0, p2, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 268
    invoke-static {}, Lher/mod/ModPrefs;->bumpConfigVersion()V

    .line 269
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 270
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    .line 271
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    .line 272
    return-void
.end method

.method static synthetic lambda$switchRow$16([ZLandroid/app/Activity;Ljava/lang/String;Landroid/widget/FrameLayout;Lher/mod/ModPrefs$Palette;Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .locals 2

    .line 576
    const/4 v0, 0x0

    aget-boolean v1, p0, v0

    xor-int/lit8 v1, v1, 0x1

    aput-boolean v1, p0, v0

    .line 577
    aget-boolean v1, p0, v0

    invoke-static {p1, p2, v1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 578
    invoke-static {}, Lher/mod/ModPrefs;->bumpConfigVersion()V

    .line 579
    aget-boolean p0, p0, v0

    invoke-static {p3, p4, p0}, Lher/mod/DuotoneUI;->updateFlatSwitch(Landroid/widget/FrameLayout;Lher/mod/ModPrefs$Palette;Z)V

    .line 580
    if-eqz p5, :cond_0

    invoke-interface {p5, p6}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 581
    :cond_0
    return-void
.end method

.method private static sectionTitle(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 1

    .line 115
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 116
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    iget p1, p1, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 118
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 119
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 p2, 0x2bc

    invoke-static {p0, p1, p2}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 120
    const/high16 p1, 0x40800000    # 4.0f

    invoke-static {p0, p1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 121
    const/high16 p2, 0x41000000    # 8.0f

    invoke-static {p0, p2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 p2, 0x0

    invoke-virtual {v0, p1, p2, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 122
    return-object v0
.end method

.method private static switchRow(Landroid/app/Activity;Lher/mod/ModPrefs$Palette;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;
    .locals 10

    .line 552
    move-object v2, p0

    move-object v5, p1

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 553
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 554
    const/16 v1, 0x10

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 556
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 557
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 558
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 559
    move-object v6, p2

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 560
    iget v6, v5, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 561
    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 562
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v8, 0x1f4

    invoke-static {p0, v6, v8}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 563
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 565
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 566
    move-object v6, p3

    invoke-virtual {v4, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 567
    iget v6, v5, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 568
    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 569
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 570
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v4, v0, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 571
    const/16 v1, 0xa

    invoke-static {p0, v1, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 573
    move-object v4, p4

    move v1, p5

    invoke-static {p0, p4, p5}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    new-array v3, v3, [Z

    aput-boolean v1, v3, v0

    .line 574
    aget-boolean v0, v3, v0

    invoke-static {p0, p1, v0}, Lher/mod/DuotoneUI;->makeFlatSwitch(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Z)Landroid/widget/FrameLayout;

    move-result-object v8

    .line 575
    new-instance v9, Lher/mod/ModStudioExt$$ExternalSyntheticLambda15;

    move-object v0, v9

    move-object v1, v3

    move-object v3, p4

    move-object v4, v8

    move-object/from16 v6, p6

    invoke-direct/range {v0 .. v6}, Lher/mod/ModStudioExt$$ExternalSyntheticLambda15;-><init>([ZLandroid/app/Activity;Ljava/lang/String;Landroid/widget/FrameLayout;Lher/mod/ModPrefs$Palette;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 582
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 583
    return-object v7
.end method
