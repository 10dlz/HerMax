.class Lher/mod/HerBadgesUI$8;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->showHolderSheet(Landroid/app/Activity;JLjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$activeFocus:[Lher/mod/HerBadgesCatalog$BadgeDef;

.field final synthetic val$d:F

.field final synthetic val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

.field final synthetic val$descRef:[Landroid/widget/TextView;

.field final synthetic val$heroIconSz:I

.field final synthetic val$heroRef:[Landroid/widget/LinearLayout;

.field final synthetic val$holoBgRef:[Landroid/graphics/drawable/Drawable;

.field final synthetic val$iconRef:[Landroid/widget/ImageView;

.field final synthetic val$perkRef:[Landroid/widget/TextView;

.field final synthetic val$primaryBtnRef:[Landroid/widget/TextView;

.field final synthetic val$syncChips:Ljava/lang/Runnable;

.field final synthetic val$theme:Lher/mod/HerTheme;

.field final synthetic val$tierPillRef:[Landroid/widget/TextView;

.field final synthetic val$titleRef:[Landroid/widget/TextView;


# direct methods
.method constructor <init>([Lher/mod/HerBadgesCatalog$BadgeDef;Lher/mod/HerBadgesCatalog$BadgeDef;[Landroid/widget/TextView;[Landroid/widget/ImageView;I[Landroid/widget/TextView;[Landroid/widget/TextView;[Landroid/widget/TextView;[Landroid/widget/TextView;Landroid/app/Activity;Lher/mod/HerTheme;F[Landroid/graphics/drawable/Drawable;[Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$8;->val$activeFocus:[Lher/mod/HerBadgesCatalog$BadgeDef;

    iput-object p2, p0, Lher/mod/HerBadgesUI$8;->val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

    iput-object p3, p0, Lher/mod/HerBadgesUI$8;->val$tierPillRef:[Landroid/widget/TextView;

    iput-object p4, p0, Lher/mod/HerBadgesUI$8;->val$iconRef:[Landroid/widget/ImageView;

    iput p5, p0, Lher/mod/HerBadgesUI$8;->val$heroIconSz:I

    iput-object p6, p0, Lher/mod/HerBadgesUI$8;->val$titleRef:[Landroid/widget/TextView;

    iput-object p7, p0, Lher/mod/HerBadgesUI$8;->val$descRef:[Landroid/widget/TextView;

    iput-object p8, p0, Lher/mod/HerBadgesUI$8;->val$perkRef:[Landroid/widget/TextView;

    iput-object p9, p0, Lher/mod/HerBadgesUI$8;->val$primaryBtnRef:[Landroid/widget/TextView;

    iput-object p10, p0, Lher/mod/HerBadgesUI$8;->val$act:Landroid/app/Activity;

    iput-object p11, p0, Lher/mod/HerBadgesUI$8;->val$theme:Lher/mod/HerTheme;

    iput p12, p0, Lher/mod/HerBadgesUI$8;->val$d:F

    iput-object p13, p0, Lher/mod/HerBadgesUI$8;->val$holoBgRef:[Landroid/graphics/drawable/Drawable;

    iput-object p14, p0, Lher/mod/HerBadgesUI$8;->val$heroRef:[Landroid/widget/LinearLayout;

    iput-object p15, p0, Lher/mod/HerBadgesUI$8;->val$syncChips:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$activeFocus:[Lher/mod/HerBadgesCatalog$BadgeDef;

    iget-object v0, p0, Lher/mod/HerBadgesUI$8;->val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

    const/4 v1, 0x0

    aput-object v0, p1, v1

    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$tierPillRef:[Landroid/widget/TextView;

    aget-object p1, p1, v1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$tierPillRef:[Landroid/widget/TextView;

    aget-object p1, p1, v1

    iget-object v0, p0, Lher/mod/HerBadgesUI$8;->val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

    invoke-virtual {v0}, Lher/mod/HerBadgesCatalog$BadgeDef;->tierLabelRu()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lher/mod/HerBadgesUI$8;->val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

    iget-object v2, v2, Lher/mod/HerBadgesCatalog$BadgeDef;->category:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$iconRef:[Landroid/widget/ImageView;

    aget-object p1, p1, v1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$iconRef:[Landroid/widget/ImageView;

    aget-object p1, p1, v1

    iget-object v0, p0, Lher/mod/HerBadgesUI$8;->val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

    iget-object v0, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    iget v2, p0, Lher/mod/HerBadgesUI$8;->val$heroIconSz:I

    invoke-static {v0, v2}, Lher/mod/HerBadgesV3;->createBadgeDrawable(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$titleRef:[Landroid/widget/TextView;

    aget-object p1, p1, v1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$titleRef:[Landroid/widget/TextView;

    aget-object p1, p1, v1

    iget-object v0, p0, Lher/mod/HerBadgesUI$8;->val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

    iget-object v0, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$descRef:[Landroid/widget/TextView;

    aget-object p1, p1, v1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$descRef:[Landroid/widget/TextView;

    aget-object p1, p1, v1

    iget-object v0, p0, Lher/mod/HerBadgesUI$8;->val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

    iget-object v0, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->descRu:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$perkRef:[Landroid/widget/TextView;

    aget-object p1, p1, v1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$perkRef:[Landroid/widget/TextView;

    aget-object p1, p1, v1

    iget-object v0, p0, Lher/mod/HerBadgesUI$8;->val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

    iget-object v0, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    invoke-static {v0}, Lher/mod/HerBadgePerks;->getPerkSummary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041f\u043e\u043b\u044c\u0437\u0430: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$primaryBtnRef:[Landroid/widget/TextView;

    aget-object p1, p1, v1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

    iget-object p1, p1, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    iget-object v0, p0, Lher/mod/HerBadgesUI$8;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lher/mod/HerBadgePerks;->getPrimaryBadgeId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iget-object v0, p0, Lher/mod/HerBadgesUI$8;->val$primaryBtnRef:[Landroid/widget/TextView;

    aget-object v0, v0, v1

    if-eqz p1, :cond_5

    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u043d \u0433\u043b\u0430\u0432\u043d\u044b\u043c \u0437\u043d\u0430\u0447\u043a\u043e\u043c"

    goto :goto_0

    :cond_5
    const-string v2, "\u0421\u0434\u0435\u043b\u0430\u0442\u044c \u0433\u043b\u0430\u0432\u043d\u044b\u043c"

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$8;->val$primaryBtnRef:[Landroid/widget/TextView;

    aget-object v0, v0, v1

    iget-object v2, p0, Lher/mod/HerBadgesUI$8;->val$theme:Lher/mod/HerTheme;

    if-eqz p1, :cond_6

    iget v2, v2, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_1

    :cond_6
    iget v2, v2, Lher/mod/HerTheme;->onPrimaryAccent:I

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$8;->val$primaryBtnRef:[Landroid/widget/TextView;

    aget-object v0, v0, v1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$theme:Lher/mod/HerTheme;

    iget p1, p1, Lher/mod/HerTheme;->primaryContainer:I

    goto :goto_2

    :cond_7
    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$theme:Lher/mod/HerTheme;

    iget p1, p1, Lher/mod/HerTheme;->primaryAccent:I

    :goto_2
    iget-object v2, p0, Lher/mod/HerBadgesUI$8;->val$theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->primaryContainer:I

    const v3, 0x4479c000    # 999.0f

    iget v4, p0, Lher/mod/HerBadgesUI$8;->val$d:F

    mul-float/2addr v4, v3

    invoke-static {p1, v2, v1, v4}, Lher/mod/HerShapes;->rippleSquircle(IIIF)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_8
    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$holoBgRef:[Landroid/graphics/drawable/Drawable;

    aget-object p1, p1, v1

    if-eqz p1, :cond_9

    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$holoBgRef:[Landroid/graphics/drawable/Drawable;

    aget-object p1, p1, v1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_9
    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$heroRef:[Landroid/widget/LinearLayout;

    aget-object p1, p1, v1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$heroRef:[Landroid/widget/LinearLayout;

    aget-object p1, p1, v1

    invoke-static {p1}, Lher/mod/HerMotion;->pop(Landroid/view/View;)V

    :cond_a
    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$syncChips:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
