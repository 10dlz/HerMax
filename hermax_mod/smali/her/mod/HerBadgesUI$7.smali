.class Lher/mod/HerBadgesUI$7;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->showHolderSheet(Landroid/app/Activity;JLjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activeFocus:[Lher/mod/HerBadgesCatalog$BadgeDef;

.field final synthetic val$chipIds:Ljava/util/List;

.field final synthetic val$chipTexts:Ljava/util/List;

.field final synthetic val$chipViews:Ljava/util/List;

.field final synthetic val$d:F

.field final synthetic val$hairline:I

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>([Lher/mod/HerBadgesCatalog$BadgeDef;Ljava/util/List;Ljava/util/List;Lher/mod/HerTheme;IFLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$7;->val$activeFocus:[Lher/mod/HerBadgesCatalog$BadgeDef;

    iput-object p2, p0, Lher/mod/HerBadgesUI$7;->val$chipViews:Ljava/util/List;

    iput-object p3, p0, Lher/mod/HerBadgesUI$7;->val$chipIds:Ljava/util/List;

    iput-object p4, p0, Lher/mod/HerBadgesUI$7;->val$theme:Lher/mod/HerTheme;

    iput p5, p0, Lher/mod/HerBadgesUI$7;->val$hairline:I

    iput p6, p0, Lher/mod/HerBadgesUI$7;->val$d:F

    iput-object p7, p0, Lher/mod/HerBadgesUI$7;->val$chipTexts:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    iget-object v0, p0, Lher/mod/HerBadgesUI$7;->val$activeFocus:[Lher/mod/HerBadgesCatalog$BadgeDef;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/HerBadgesUI$7;->val$activeFocus:[Lher/mod/HerBadgesCatalog$BadgeDef;

    aget-object v0, v0, v1

    iget-object v0, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    nop

    :goto_1
    iget-object v2, p0, Lher/mod/HerBadgesUI$7;->val$chipViews:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    iget-object v2, p0, Lher/mod/HerBadgesUI$7;->val$chipIds:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iget-object v3, p0, Lher/mod/HerBadgesUI$7;->val$chipViews:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lher/mod/HerBadgesUI$7;->val$theme:Lher/mod/HerTheme;

    if-eqz v2, :cond_1

    iget v4, v4, Lher/mod/HerTheme;->primaryContainer:I

    goto :goto_2

    :cond_1
    iget v4, v4, Lher/mod/HerTheme;->surfaceElevated:I

    :goto_2
    iget-object v5, p0, Lher/mod/HerBadgesUI$7;->val$theme:Lher/mod/HerTheme;

    iget v5, v5, Lher/mod/HerTheme;->primaryContainer:I

    iget-object v6, p0, Lher/mod/HerBadgesUI$7;->val$theme:Lher/mod/HerTheme;

    if-eqz v2, :cond_2

    iget v6, v6, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_3

    :cond_2
    iget v6, v6, Lher/mod/HerTheme;->strokeSubtle:I

    :goto_3
    iget v7, p0, Lher/mod/HerBadgesUI$7;->val$hairline:I

    const/high16 v8, 0x41600000    # 14.0f

    iget v9, p0, Lher/mod/HerBadgesUI$7;->val$d:F

    mul-float/2addr v9, v8

    invoke-static {v4, v5, v6, v7, v9}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v3, p0, Lher/mod/HerBadgesUI$7;->val$chipTexts:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lher/mod/HerBadgesUI$7;->val$theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_4

    :cond_3
    iget-object v2, p0, Lher/mod/HerBadgesUI$7;->val$theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->textPrimary:I

    :goto_4
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    return-void
.end method
