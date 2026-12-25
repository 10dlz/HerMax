.class public final Lher/mod/HerWhatsNew;
.super Ljava/lang/Object;
.source "HerWhatsNew.java"


# static fields
.field public static final PREF_SEEN:Ljava/lang/String; = "her_whatsnew_seen_271"

.field private static volatile shownThisSession:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lher/mod/HerWhatsNew;->shownThisSession:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addItem(Landroid/app/Activity;Lher/mod/HerTheme;IFLandroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 7

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41500000    # 13.0f

    mul-float/2addr v2, p3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x41300000    # 11.0f

    mul-float/2addr v3, p3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v2, p1, Lher/mod/HerTheme;->surfaceElevated:I

    iget v4, p1, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v5, 0x41800000    # 16.0f

    mul-float/2addr v5, p3

    invoke-static {v2, v4, p2, v5}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p5, p1, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v4, p5}, Landroid/widget/TextView;->setTextColor(I)V

    const p5, 0x415ccccd    # 13.8f

    invoke-virtual {v4, p5}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p5, "sans-serif-medium"

    invoke-static {p5, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p5

    invoke-virtual {v4, p5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p5, Landroid/widget/TextView;

    invoke-direct {p5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p5, p6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p6, p1, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {p5, p6}, Landroid/widget/TextView;->setTextColor(I)V

    const p6, 0x41366666    # 11.4f

    invoke-virtual {p5, p6}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p6, 0x0

    const v2, 0x3f970a3d    # 1.18f

    invoke-virtual {p5, p6, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-virtual {p2, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p6, 0x3f800000    # 1.0f

    const/4 v2, -0x2

    invoke-direct {p5, v1, v2, p6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p2, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0, p1, p7, v1, p8}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p0

    const/high16 p1, 0x41380000    # 11.5f

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/high16 p2, 0x40e00000    # 7.0f

    mul-float/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result p6

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p5, p6, p2}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x41000000    # 8.0f

    mul-float/2addr p3, p2

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v0, p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p1, -0x1

    invoke-direct {p0, p1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p4, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static maybeShow(Landroid/app/Activity;)V
    .locals 4

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_5

    sget-boolean v0, Lher/mod/HerWhatsNew;->shownThisSession:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "one.me.android.MainActivity"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v0, "her_whatsnew_seen_271"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    :cond_2
    const/4 v0, 0x1

    sput-boolean v0, Lher/mod/HerWhatsNew;->shownThisSession:Z

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_4

    return-void

    :cond_4
    new-instance v1, Lher/mod/HerWhatsNew$1;

    invoke-direct {v1, p0}, Lher/mod/HerWhatsNew$1;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0x352

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_5
    :goto_1
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 13

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const-string v0, "her_whatsnew_seen_271"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v3

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v5, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v0, 0x2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {p0, v1}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v0

    invoke-static {p0, v3, v1}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v11

    const-string v2, "\u0427\u0442\u043e \u043d\u043e\u0432\u043e\u0433\u043e \u0432 HerMax 2.7"

    const-string v6, "\u0421\u0430\u043c\u043e\u0435 \u043a\u0440\u0443\u043f\u043d\u043e\u0435 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435: \u0433\u0438\u0440\u043b\u044f\u043d\u0434\u0430 \u042d\u0434\u0438\u0441\u043e\u043d\u0430, \u0444\u0438\u0437\u0438\u043a\u0430, \u043a\u043e\u0442\u0438\u043a\u0438 2.0, \u043e\u0441\u0442\u0440\u043e\u0432\u043e\u043a \u043c\u0443\u0437\u044b\u043a\u0438 \u0438 \u043f\u043e\u043b\u043d\u044b\u0439 \u0440\u0435\u0434\u0430\u043a\u0442\u043e\u0440 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0438."

    invoke-static {v11, v3, v2, v6}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v12, Landroid/widget/ScrollView;

    invoke-direct {v12, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v12, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v10, Lher/mod/HerWhatsNew$2;

    invoke-direct {v10, p0}, Lher/mod/HerWhatsNew$2;-><init>(Landroid/app/Activity;)V

    const-string v7, "\u0413\u0438\u0440\u043b\u044f\u043d\u0434\u0430 \u042d\u0434\u0438\u0441\u043e\u043d\u0430 \u0438 \u0444\u0438\u0437\u0438\u043a\u0430"

    const-string v8, "4 \u0441\u0442\u0438\u043b\u044f (\u042d\u0434\u0438\u0441\u043e\u043d, \u0420\u043e\u0441\u0430, \u0421\u043a\u0430\u043d\u0434\u0438, \u041b\u0430\u0432\u0430\u043d\u0434\u0430), \u043f\u043e\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0435 \u043e\u0442 \u043d\u0430\u043a\u043b\u043e\u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430, \u043f\u0443\u043b\u044c\u0441\u0430\u0446\u0438\u044f \u043f\u043e\u0434 \u043c\u0443\u0437\u044b\u043a\u0443, \u0443\u0433\u043e\u043b\u044c\u043a\u0438 \u0438 \u0438\u043d\u0435\u0439."

    const-string v9, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c"

    move-object v2, p0

    invoke-static/range {v2 .. v10}, Lher/mod/HerWhatsNew;->addItem(Landroid/app/Activity;Lher/mod/HerTheme;IFLandroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    new-instance v10, Lher/mod/HerWhatsNew$3;

    invoke-direct {v10, v0, v2}, Lher/mod/HerWhatsNew$3;-><init>(Landroid/app/Dialog;Landroid/app/Activity;)V

    const-string v7, "\u0420\u0435\u0434\u0430\u043a\u0442\u043e\u0440 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0438"

    const-string v8, "\u041f\u043e\u0434\u0432\u0438\u0433\u0430\u0439\u0442\u0435 \u043b\u0435\u043d\u0442\u0443 \u0438 \u043e\u0441\u0442\u0440\u043e\u0432\u043e\u043a \u043f\u0430\u043b\u044c\u0446\u0435\u043c, \u0443\u043c\u0435\u043d\u044c\u0448\u0438\u0442\u0435 \u043c\u0430\u0441\u0448\u0442\u0430\u0431 \u0438\u043b\u0438 \u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c, \u0447\u0442\u043e\u0431\u044b \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u043f\u0435\u0440\u0435\u043a\u0440\u044b\u0432\u0430\u043b\u043e \u043a\u043d\u043e\u043f\u043a\u0438."

    const-string v9, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c"

    invoke-static/range {v2 .. v10}, Lher/mod/HerWhatsNew;->addItem(Landroid/app/Activity;Lher/mod/HerTheme;IFLandroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    new-instance v10, Lher/mod/HerWhatsNew$4;

    invoke-direct {v10, v2}, Lher/mod/HerWhatsNew$4;-><init>(Landroid/app/Activity;)V

    const-string v7, "\u041a\u043e\u0442\u0438\u043a\u0438 Her 2.0"

    const-string v8, "\u0421\u0432\u043e\u0431\u043e\u0434\u043d\u044b\u0435 \u043f\u0440\u043e\u0433\u0443\u043b\u043a\u0438, \u0441\u043e\u043d (zZ), \u0443\u0440\u043e\u0432\u0435\u043d\u044c \u0434\u0440\u0443\u0436\u0431\u044b, 6 \u0430\u043a\u0441\u0435\u0441\u0441\u0443\u0430\u0440\u043e\u0432 (\u043a\u043e\u043b\u043f\u0430\u043a, \u0448\u0430\u0440\u0444, \u043d\u0430\u0443\u0448\u043d\u0438\u043a\u0438, \u043e\u0447\u043a\u0438, \u043a\u043e\u0440\u043e\u043d\u0430) \u0438 \u043c\u0435\u043d\u044e \u043f\u043e \u0434\u043e\u043b\u0433\u043e\u043c\u0443 \u0442\u0430\u043f\u0443."

    const-string v9, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c"

    invoke-static/range {v2 .. v10}, Lher/mod/HerWhatsNew;->addItem(Landroid/app/Activity;Lher/mod/HerTheme;IFLandroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    new-instance v10, Lher/mod/HerWhatsNew$5;

    invoke-direct {v10, v0, v2}, Lher/mod/HerWhatsNew$5;-><init>(Landroid/app/Dialog;Landroid/app/Activity;)V

    const-string v7, "\u041d\u0430\u0431\u043e\u0440\u044b \u0432 1 \u0442\u0430\u043f \u0438 \u043e\u0431\u043c\u0435\u043d \u043a\u043e\u0434\u043e\u043c"

    const-string v8, "\u042d\u0434\u0438\u0441\u043e\u043d \u041a\u0430\u0444\u0435, \u0417\u0438\u043c\u0430 Her, \u041a\u0438\u0431\u0435\u0440 \u041b\u0430\u0432\u0430\u043d\u0434\u0430, \u0421\u043a\u0430\u043d\u0434\u0438 \u041d\u043e\u0447\u044c \u0438\u043b\u0438 \u0422\u0438\u0445\u0438\u0439 \u043c\u0438\u043d\u0438\u043c\u0443\u043c \u2014 \u043f\u043b\u044e\u0441 \u043a\u043e\u0434 HMX2 \u0434\u043b\u044f \u0434\u0440\u0443\u0437\u0435\u0439."

    const-string v9, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c"

    invoke-static/range {v2 .. v10}, Lher/mod/HerWhatsNew;->addItem(Landroid/app/Activity;Lher/mod/HerTheme;IFLandroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v12, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0xe6

    invoke-static {v2, v4}, Lher/mod/HerSheet;->resolveMaxBodyHeight(Landroid/content/Context;I)I

    move-result v4

    const/4 v6, -0x1

    invoke-direct {p0, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41400000    # 12.0f

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, p0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v11, v12, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Lher/mod/HerWhatsNew$6;

    invoke-direct {p0, v0}, Lher/mod/HerWhatsNew$6;-><init>(Landroid/app/Dialog;)V

    const-string v4, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e, \u043f\u043e\u0435\u0445\u0430\u043b\u0438!"

    invoke-static {v2, v3, v4, v1, p0}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v11, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v11}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    invoke-static {v0, v11, v1}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method
