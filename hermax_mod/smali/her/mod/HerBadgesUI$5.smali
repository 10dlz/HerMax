.class Lher/mod/HerBadgesUI$5;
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

.field final synthetic val$setPrimaryBtn:Landroid/widget/TextView;

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>([Lher/mod/HerBadgesCatalog$BadgeDef;Landroid/app/Activity;Landroid/widget/TextView;Lher/mod/HerTheme;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$5;->val$activeFocus:[Lher/mod/HerBadgesCatalog$BadgeDef;

    iput-object p2, p0, Lher/mod/HerBadgesUI$5;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lher/mod/HerBadgesUI$5;->val$setPrimaryBtn:Landroid/widget/TextView;

    iput-object p4, p0, Lher/mod/HerBadgesUI$5;->val$theme:Lher/mod/HerTheme;

    iput p5, p0, Lher/mod/HerBadgesUI$5;->val$d:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    iget-object v0, p0, Lher/mod/HerBadgesUI$5;->val$activeFocus:[Lher/mod/HerBadgesCatalog$BadgeDef;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lher/mod/HerMotion;->hapticConfirm(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$5;->val$act:Landroid/app/Activity;

    iget-object v2, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    invoke-static {p1, v2}, Lher/mod/HerBadgePerks;->setPrimaryBadgeId(Landroid/content/Context;Ljava/lang/String;)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$5;->val$setPrimaryBtn:Landroid/widget/TextView;

    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u043d \u0433\u043b\u0430\u0432\u043d\u044b\u043c \u0437\u043d\u0430\u0447\u043a\u043e\u043c"

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$5;->val$setPrimaryBtn:Landroid/widget/TextView;

    iget-object v2, p0, Lher/mod/HerBadgesUI$5;->val$theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$5;->val$setPrimaryBtn:Landroid/widget/TextView;

    iget-object v2, p0, Lher/mod/HerBadgesUI$5;->val$theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->primaryContainer:I

    iget-object v3, p0, Lher/mod/HerBadgesUI$5;->val$theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->primaryAccent:I

    const v4, 0x4479c000    # 999.0f

    iget v5, p0, Lher/mod/HerBadgesUI$5;->val$d:F

    mul-float/2addr v5, v4

    invoke-static {v2, v3, v1, v5}, Lher/mod/HerShapes;->rippleSquircle(IIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$5;->val$act:Landroid/app/Activity;

    iget-object v0, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0413\u043b\u0430\u0432\u043d\u044b\u0439 \u0437\u043d\u0430\u0447\u043e\u043a: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
