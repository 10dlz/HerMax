.class Lher/mod/HerBadgesUI$17;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->showCreatorGrantSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$chipsRow:Landroid/widget/LinearLayout;

.field final synthetic val$d:F

.field final synthetic val$selIdx:[I

.field final synthetic val$theme:Lher/mod/HerTheme;

.field final synthetic val$titles:[Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;[Ljava/lang/String;[ILandroid/app/Activity;Lher/mod/HerTheme;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$17;->val$chipsRow:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lher/mod/HerBadgesUI$17;->val$titles:[Ljava/lang/String;

    iput-object p3, p0, Lher/mod/HerBadgesUI$17;->val$selIdx:[I

    iput-object p4, p0, Lher/mod/HerBadgesUI$17;->val$act:Landroid/app/Activity;

    iput-object p5, p0, Lher/mod/HerBadgesUI$17;->val$theme:Lher/mod/HerTheme;

    iput p6, p0, Lher/mod/HerBadgesUI$17;->val$d:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    iget-object v0, p0, Lher/mod/HerBadgesUI$17;->val$chipsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lher/mod/HerBadgesUI$17;->val$titles:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_3

    nop

    iget-object v2, p0, Lher/mod/HerBadgesUI$17;->val$selIdx:[I

    aget v2, v2, v0

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    move v2, v3

    goto :goto_1

    :cond_0
    move v2, v0

    :goto_1
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lher/mod/HerBadgesUI$17;->val$act:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v5, p0, Lher/mod/HerBadgesUI$17;->val$titles:[Ljava/lang/String;

    aget-object v5, v5, v1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41480000    # 12.5f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v5, "sans-serif-medium"

    invoke-static {v5, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v3, p0, Lher/mod/HerBadgesUI$17;->val$theme:Lher/mod/HerTheme;

    if-eqz v2, :cond_1

    iget v3, v3, Lher/mod/HerTheme;->onPrimaryAccent:I

    goto :goto_2

    :cond_1
    iget v3, v3, Lher/mod/HerTheme;->textPrimary:I

    :goto_2
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget v3, p0, Lher/mod/HerBadgesUI$17;->val$d:F

    const/high16 v5, 0x41500000    # 13.0f

    mul-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget v6, p0, Lher/mod/HerBadgesUI$17;->val$d:F

    const/high16 v7, 0x41000000    # 8.0f

    mul-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget v8, p0, Lher/mod/HerBadgesUI$17;->val$d:F

    mul-float/2addr v8, v5

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v8, p0, Lher/mod/HerBadgesUI$17;->val$d:F

    mul-float/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v4, v3, v6, v5, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    nop

    if-eqz v2, :cond_2

    iget-object v2, p0, Lher/mod/HerBadgesUI$17;->val$theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_3

    :cond_2
    iget-object v2, p0, Lher/mod/HerBadgesUI$17;->val$theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->surfaceElevated:I

    :goto_3
    iget-object v3, p0, Lher/mod/HerBadgesUI$17;->val$theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->primaryContainer:I

    const/high16 v5, 0x41600000    # 14.0f

    iget v6, p0, Lher/mod/HerBadgesUI$17;->val$d:F

    mul-float/2addr v6, v5

    invoke-static {v2, v3, v0, v6}, Lher/mod/HerShapes;->rippleSquircle(IIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    nop

    new-instance v2, Lher/mod/HerBadgesUI$17$1;

    invoke-direct {v2, p0, v1, p0}, Lher/mod/HerBadgesUI$17$1;-><init>(Lher/mod/HerBadgesUI$17;ILjava/lang/Runnable;)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x40c00000    # 6.0f

    iget v5, p0, Lher/mod/HerBadgesUI$17;->val$d:F

    mul-float/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v3, p0, Lher/mod/HerBadgesUI$17;->val$chipsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method
