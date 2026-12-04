.class Lher/mod/HerDialogs$10$1$1;
.super Ljava/lang/Object;
.source "HerDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerDialogs$10$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lher/mod/HerDialogs$10$1;

.field final synthetic val$found:Ljava/util/List;


# direct methods
.method constructor <init>(Lher/mod/HerDialogs$10$1;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iput-object p2, p0, Lher/mod/HerDialogs$10$1$1;->val$found:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v1, v1, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v1, v1, Lher/mod/HerDialogs$10;->val$resultsBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v1, v0, Lher/mod/HerDialogs$10$1$1;->val$found:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Landroid/widget/TextView;

    iget-object v2, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v2, v2, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v2, v2, Lher/mod/HerDialogs$10;->val$act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "\u041d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u043e. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u043e\u0439 \u0437\u0430\u043f\u0440\u043e\u0441."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v2, v2, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v2, v2, Lher/mod/HerDialogs$10;->val$theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v2, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v2, v2, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v2, v2, Lher/mod/HerDialogs$10;->val$resultsBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_0
    iget-object v1, v0, Lher/mod/HerDialogs$10$1$1;->val$found:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v4, v2, v3

    const/4 v5, 0x1

    aget-object v6, v2, v5

    const/4 v7, 0x2

    aget-object v2, v2, v7

    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v9, v9, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v9, v9, Lher/mod/HerDialogs$10;->val$act:Landroid/app/Activity;

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v9, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v9, v9, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v9, v9, Lher/mod/HerDialogs$10;->val$d:F

    const/high16 v10, 0x41400000    # 12.0f

    mul-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    iget-object v11, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v11, v11, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v11, v11, Lher/mod/HerDialogs$10;->val$d:F

    const/high16 v12, 0x41200000    # 10.0f

    mul-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    iget-object v13, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v13, v13, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v13, v13, Lher/mod/HerDialogs$10;->val$d:F

    mul-float/2addr v13, v10

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    iget-object v14, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v14, v14, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v14, v14, Lher/mod/HerDialogs$10;->val$d:F

    mul-float/2addr v14, v12

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-virtual {v8, v9, v11, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v9, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v9, v9, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v9, v9, Lher/mod/HerDialogs$10;->val$theme:Lher/mod/HerTheme;

    iget v9, v9, Lher/mod/HerTheme;->surfaceElevated:I

    iget-object v11, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v11, v11, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v11, v11, Lher/mod/HerDialogs$10;->val$d:F

    const/high16 v13, 0x41800000    # 16.0f

    mul-float/2addr v11, v13

    invoke-static {v9, v3, v11}, Lher/mod/HerShapes;->squircleCard(IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v9, Landroid/widget/FrameLayout;

    iget-object v11, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v11, v11, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v11, v11, Lher/mod/HerDialogs$10;->val$act:Landroid/app/Activity;

    invoke-direct {v9, v11}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v11, Lher/mod/HerShapes$SoftEmblemDrawable;

    iget-object v13, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v13, v13, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v13, v13, Lher/mod/HerDialogs$10;->val$theme:Lher/mod/HerTheme;

    iget v13, v13, Lher/mod/HerTheme;->primaryContainer:I

    invoke-direct {v11, v13, v3, v5}, Lher/mod/HerShapes$SoftEmblemDrawable;-><init>(IIZ)V

    invoke-virtual {v9, v11}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v11, Landroid/widget/ImageView;

    iget-object v13, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v13, v13, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v13, v13, Lher/mod/HerDialogs$10;->val$act:Landroid/app/Activity;

    invoke-direct {v11, v13}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v13, Lher/mod/HerShapes$GlyphDrawable;

    iget-object v14, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v14, v14, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v14, v14, Lher/mod/HerDialogs$10;->val$theme:Lher/mod/HerTheme;

    iget v14, v14, Lher/mod/HerTheme;->primaryAccent:I

    const/16 v15, 0x14

    invoke-direct {v13, v15, v14}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v14, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v14, v14, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v14, v14, Lher/mod/HerDialogs$10;->val$d:F

    const/high16 v15, 0x41900000    # 18.0f

    mul-float/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    iget-object v10, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v10, v10, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v10, v10, Lher/mod/HerDialogs$10;->val$d:F

    mul-float/2addr v10, v15

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    const/16 v15, 0x11

    invoke-direct {v13, v14, v10, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v9, v11, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_1

    new-instance v10, Lher/mod/HerDialogs$10$1$1$1;

    invoke-direct {v10, v0, v2, v11}, Lher/mod/HerDialogs$10$1$1$1;-><init>(Lher/mod/HerDialogs$10$1$1;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-virtual {v9, v10}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v11, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v11, v11, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v11, v11, Lher/mod/HerDialogs$10;->val$d:F

    const/high16 v13, 0x42180000    # 38.0f

    mul-float/2addr v11, v13

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    iget-object v14, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v14, v14, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v14, v14, Lher/mod/HerDialogs$10;->val$d:F

    mul-float/2addr v14, v13

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-direct {v10, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v10, v10, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v10, v10, Lher/mod/HerDialogs$10;->val$act:Landroid/app/Activity;

    invoke-direct {v9, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v13, -0x2

    invoke-direct {v10, v3, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iget-object v11, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v11, v11, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v11, v11, Lher/mod/HerDialogs$10;->val$d:F

    mul-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object v11, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v11, v11, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v11, v11, Lher/mod/HerDialogs$10;->val$d:F

    const/high16 v12, 0x41000000    # 8.0f

    mul-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    new-instance v11, Landroid/widget/TextView;

    iget-object v12, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v12, v12, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v12, v12, Lher/mod/HerDialogs$10;->val$act:Landroid/app/Activity;

    invoke-direct {v11, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v12, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v12, v12, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v12, v12, Lher/mod/HerDialogs$10;->val$theme:Lher/mod/HerTheme;

    iget v12, v12, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const-string v7, "sans-serif-medium"

    invoke-static {v7, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v14

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v11, Landroid/widget/TextView;

    iget-object v14, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v14, v14, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v14, v14, Lher/mod/HerDialogs$10;->val$act:Landroid/app/Activity;

    invoke-direct {v11, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v14, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v14, v14, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v14, v14, Lher/mod/HerDialogs$10;->val$theme:Lher/mod/HerTheme;

    iget v14, v14, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x41400000    # 12.0f

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/TextView;

    iget-object v10, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v10, v10, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v10, v10, Lher/mod/HerDialogs$10;->val$act:Landroid/app/Activity;

    invoke-direct {v9, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v10, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v10, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v10, v10, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v10, v10, Lher/mod/HerDialogs$10;->val$theme:Lher/mod/HerTheme;

    iget v10, v10, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v7, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v5, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v5, v5, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v5, v5, Lher/mod/HerDialogs$10;->val$d:F

    mul-float/2addr v5, v10

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget-object v7, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v7, v7, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v7, v7, Lher/mod/HerDialogs$10;->val$d:F

    const/high16 v11, 0x40e00000    # 7.0f

    mul-float/2addr v7, v11

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iget-object v14, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v14, v14, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v14, v14, Lher/mod/HerDialogs$10;->val$d:F

    mul-float/2addr v14, v10

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v10

    iget-object v14, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v14, v14, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v14, v14, Lher/mod/HerDialogs$10;->val$d:F

    mul-float/2addr v14, v11

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-virtual {v9, v5, v7, v10, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v5, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v5, v5, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v5, v5, Lher/mod/HerDialogs$10;->val$theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->primaryAccent:I

    iget-object v7, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v7, v7, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v7, v7, Lher/mod/HerDialogs$10;->val$theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->primaryContainer:I

    iget-object v10, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v10, v10, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v10, v10, Lher/mod/HerDialogs$10;->val$d:F

    mul-float/2addr v10, v12

    invoke-static {v5, v7, v3, v10}, Lher/mod/HerShapes;->rippleSquircle(IIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Lher/mod/HerDialogs$10$1$1$2;

    invoke-direct {v3, v0, v4, v6, v2}, Lher/mod/HerDialogs$10$1$1$2;-><init>(Lher/mod/HerDialogs$10$1$1;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v3, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v3, v3, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget v3, v3, Lher/mod/HerDialogs$10;->val$d:F

    mul-float/2addr v3, v11

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v3, v0, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v3, v3, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v3, v3, Lher/mod/HerDialogs$10;->val$resultsBox:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_0

    :cond_2
    return-void
.end method
