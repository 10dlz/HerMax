.class Lher/mod/HerBadgesUI$14;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->showCatalogSheet(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$activeCat:[Ljava/lang/String;

.field final synthetic val$catRow:Landroid/widget/LinearLayout;

.field final synthetic val$cats:[Ljava/lang/String;

.field final synthetic val$d:F

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$list:Landroid/widget/LinearLayout;

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;Landroid/app/Activity;Lher/mod/HerTheme;FLandroid/widget/LinearLayout;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$14;->val$catRow:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lher/mod/HerBadgesUI$14;->val$cats:[Ljava/lang/String;

    iput-object p3, p0, Lher/mod/HerBadgesUI$14;->val$activeCat:[Ljava/lang/String;

    iput-object p4, p0, Lher/mod/HerBadgesUI$14;->val$act:Landroid/app/Activity;

    iput-object p5, p0, Lher/mod/HerBadgesUI$14;->val$theme:Lher/mod/HerTheme;

    iput p6, p0, Lher/mod/HerBadgesUI$14;->val$d:F

    iput-object p7, p0, Lher/mod/HerBadgesUI$14;->val$list:Landroid/widget/LinearLayout;

    iput-object p8, p0, Lher/mod/HerBadgesUI$14;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lher/mod/HerBadgesUI$14;->val$catRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v1, v0, Lher/mod/HerBadgesUI$14;->val$cats:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const-string v5, "sans-serif-medium"

    const/4 v6, -0x2

    const/high16 v7, 0x40e00000    # 7.0f

    const/4 v8, 0x1

    if-ge v4, v2, :cond_2

    aget-object v9, v1, v4

    iget-object v10, v0, Lher/mod/HerBadgesUI$14;->val$activeCat:[Ljava/lang/String;

    aget-object v10, v10, v3

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    new-instance v11, Landroid/widget/TextView;

    iget-object v12, v0, Lher/mod/HerBadgesUI$14;->val$act:Landroid/app/Activity;

    invoke-direct {v11, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v12, 0x41480000    # 12.5f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-static {v5, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v5, v0, Lher/mod/HerBadgesUI$14;->val$theme:Lher/mod/HerTheme;

    if-eqz v10, :cond_0

    iget v5, v5, Lher/mod/HerTheme;->onPrimaryAccent:I

    goto :goto_1

    :cond_0
    iget v5, v5, Lher/mod/HerTheme;->textSecondary:I

    :goto_1
    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setTextColor(I)V

    iget v5, v0, Lher/mod/HerBadgesUI$14;->val$d:F

    const/high16 v8, 0x41500000    # 13.0f

    mul-float/2addr v5, v8

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v12, v0, Lher/mod/HerBadgesUI$14;->val$d:F

    mul-float/2addr v12, v7

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    iget v13, v0, Lher/mod/HerBadgesUI$14;->val$d:F

    mul-float/2addr v13, v8

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v8

    iget v13, v0, Lher/mod/HerBadgesUI$14;->val$d:F

    mul-float/2addr v13, v7

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-virtual {v11, v5, v12, v8, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    nop

    iget-object v5, v0, Lher/mod/HerBadgesUI$14;->val$theme:Lher/mod/HerTheme;

    if-eqz v10, :cond_1

    iget v5, v5, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_2

    :cond_1
    iget v5, v5, Lher/mod/HerTheme;->surfaceElevated:I

    :goto_2
    iget-object v8, v0, Lher/mod/HerBadgesUI$14;->val$theme:Lher/mod/HerTheme;

    iget v8, v8, Lher/mod/HerTheme;->primaryContainer:I

    const/high16 v10, 0x41800000    # 16.0f

    iget v12, v0, Lher/mod/HerBadgesUI$14;->val$d:F

    mul-float/2addr v12, v10

    invoke-static {v5, v8, v3, v12}, Lher/mod/HerShapes;->rippleSquircle(IIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v11}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    nop

    new-instance v5, Lher/mod/HerBadgesUI$14$1;

    invoke-direct {v5, v0, v9, v0}, Lher/mod/HerBadgesUI$14$1;-><init>(Lher/mod/HerBadgesUI$14;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget v6, v0, Lher/mod/HerBadgesUI$14;->val$d:F

    mul-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v6, v0, Lher/mod/HerBadgesUI$14;->val$catRow:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_2
    iget-object v1, v0, Lher/mod/HerBadgesUI$14;->val$list:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    sget-object v1, Lher/mod/HerBadgesCatalog;->BADGES:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lher/mod/HerBadgesCatalog$BadgeDef;

    iget-object v4, v0, Lher/mod/HerBadgesUI$14;->val$activeCat:[Ljava/lang/String;

    aget-object v4, v4, v3

    const-string v9, "\u0412\u0441\u0435"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, v0, Lher/mod/HerBadgesUI$14;->val$activeCat:[Ljava/lang/String;

    aget-object v4, v4, v3

    iget-object v9, v2, Lher/mod/HerBadgesCatalog$BadgeDef;->category:Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_3

    :cond_3
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lher/mod/HerBadgesUI$14;->val$act:Landroid/app/Activity;

    invoke-direct {v4, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget v9, v0, Lher/mod/HerBadgesUI$14;->val$d:F

    const/high16 v10, 0x41400000    # 12.0f

    mul-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    iget v11, v0, Lher/mod/HerBadgesUI$14;->val$d:F

    const/high16 v12, 0x41200000    # 10.0f

    mul-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    iget v13, v0, Lher/mod/HerBadgesUI$14;->val$d:F

    mul-float/2addr v13, v10

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    iget v14, v0, Lher/mod/HerBadgesUI$14;->val$d:F

    mul-float/2addr v14, v12

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-virtual {v4, v9, v11, v13, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v9, v0, Lher/mod/HerBadgesUI$14;->val$theme:Lher/mod/HerTheme;

    iget v9, v9, Lher/mod/HerTheme;->surfaceElevated:I

    iget-object v11, v0, Lher/mod/HerBadgesUI$14;->val$theme:Lher/mod/HerTheme;

    iget v11, v11, Lher/mod/HerTheme;->primaryContainer:I

    iget-object v12, v0, Lher/mod/HerBadgesUI$14;->val$theme:Lher/mod/HerTheme;

    iget v12, v12, Lher/mod/HerTheme;->strokeSubtle:I

    iget v13, v0, Lher/mod/HerBadgesUI$14;->val$d:F

    const/high16 v14, 0x3f800000    # 1.0f

    mul-float/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    const/4 v15, 0x2

    invoke-static {v15, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    const/high16 v15, 0x41900000    # 18.0f

    iget v7, v0, Lher/mod/HerBadgesUI$14;->val$d:F

    mul-float/2addr v7, v15

    invoke-static {v9, v11, v12, v13, v7}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/ImageView;

    iget-object v9, v0, Lher/mod/HerBadgesUI$14;->val$act:Landroid/app/Activity;

    invoke-direct {v7, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/high16 v9, 0x42100000    # 36.0f

    iget v11, v0, Lher/mod/HerBadgesUI$14;->val$d:F

    mul-float/2addr v11, v9

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v9

    iget-object v11, v2, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    invoke-static {v11, v9}, Lher/mod/HerBadgesV3;->createBadgeDrawable(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lher/mod/HerBadgesUI$14;->val$act:Landroid/app/Activity;

    invoke-direct {v7, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v3, v6, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iget v11, v0, Lher/mod/HerBadgesUI$14;->val$d:F

    mul-float/2addr v11, v10

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    new-instance v11, Landroid/widget/TextView;

    iget-object v12, v0, Lher/mod/HerBadgesUI$14;->val$act:Landroid/app/Activity;

    invoke-direct {v11, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v2, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " ("

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget-object v13, v2, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ")"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v12, v0, Lher/mod/HerBadgesUI$14;->val$theme:Lher/mod/HerTheme;

    iget v12, v12, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v5, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v11, Landroid/widget/TextView;

    iget-object v12, v0, Lher/mod/HerBadgesUI$14;->val$act:Landroid/app/Activity;

    invoke-direct {v11, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v2, Lher/mod/HerBadgesCatalog$BadgeDef;->category:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " \u00b7 "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget-object v2, v2, Lher/mod/HerBadgesCatalog$BadgeDef;->descRu:Ljava/lang/String;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v0, Lher/mod/HerBadgesUI$14;->val$theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v2, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget v7, v0, Lher/mod/HerBadgesUI$14;->val$d:F

    const/high16 v9, 0x40e00000    # 7.0f

    mul-float/2addr v7, v9

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-static {v4}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v7, Lher/mod/HerBadgesUI$14$2;

    invoke-direct {v7, v0}, Lher/mod/HerBadgesUI$14$2;-><init>(Lher/mod/HerBadgesUI$14;)V

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v7, v0, Lher/mod/HerBadgesUI$14;->val$list:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v7, v9

    goto/16 :goto_3

    :cond_4
    return-void
.end method
