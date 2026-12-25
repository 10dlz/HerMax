.class Lher/mod/HerCatsOverlay$15;
.super Ljava/lang/Object;
.source "HerCatsOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerCatsOverlay;->showCatsSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$d:F

.field final synthetic val$hairline:I

.field final synthetic val$idx:I

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$locked:Z

.field final synthetic val$sViews:[Landroid/widget/TextView;

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(ZLandroid/app/Activity;Ljava/lang/String;[Landroid/widget/TextView;Lher/mod/HerTheme;IFI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-boolean p1, p0, Lher/mod/HerCatsOverlay$15;->val$locked:Z

    iput-object p2, p0, Lher/mod/HerCatsOverlay$15;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lher/mod/HerCatsOverlay$15;->val$key:Ljava/lang/String;

    iput-object p4, p0, Lher/mod/HerCatsOverlay$15;->val$sViews:[Landroid/widget/TextView;

    iput-object p5, p0, Lher/mod/HerCatsOverlay$15;->val$theme:Lher/mod/HerTheme;

    iput p6, p0, Lher/mod/HerCatsOverlay$15;->val$hairline:I

    iput p7, p0, Lher/mod/HerCatsOverlay$15;->val$d:F

    iput p8, p0, Lher/mod/HerCatsOverlay$15;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    iget-boolean v0, p0, Lher/mod/HerCatsOverlay$15;->val$locked:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object p1, p0, Lher/mod/HerCatsOverlay$15;->val$act:Landroid/app/Activity;

    const-string v0, "gold"

    iget-object v2, p0, Lher/mod/HerCatsOverlay$15;->val$key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u0417\u043e\u043b\u043e\u0442\u043e\u0439 Her-\u043a\u043e\u0442\u0438\u043a \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442\u0441\u044f \u0441\u043e \u0437\u043d\u0430\u0447\u043a\u043e\u043c VIP / \u0421\u0430\u043f\u043f\u043e\u0440\u0442\u0435\u0440"

    goto :goto_0

    :cond_0
    const-string v0, "\u0420\u0430\u0434\u0443\u0436\u043d\u044b\u0439 Her-\u043a\u043e\u0442\u0438\u043a \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442\u0441\u044f \u0441\u043e \u0437\u043d\u0430\u0447\u043a\u043e\u043c \u041a\u043e\u0442\u0438\u043a HerMax / \u0414\u0440\u0443\u0433"

    :goto_0
    nop

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1
    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerCatsOverlay$15;->val$act:Landroid/app/Activity;

    const-string v0, "her_cats_skin"

    iget-object v2, p0, Lher/mod/HerCatsOverlay$15;->val$key:Ljava/lang/String;

    invoke-static {p1, v0, v2}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    move v0, p1

    :goto_1
    iget-object v2, p0, Lher/mod/HerCatsOverlay$15;->val$sViews:[Landroid/widget/TextView;

    array-length v2, v2

    if-ge v0, v2, :cond_3

    iget-object v2, p0, Lher/mod/HerCatsOverlay$15;->val$sViews:[Landroid/widget/TextView;

    aget-object v2, v2, v0

    iget-object v3, p0, Lher/mod/HerCatsOverlay$15;->val$theme:Lher/mod/HerTheme;

    iget v4, p0, Lher/mod/HerCatsOverlay$15;->val$hairline:I

    iget v5, p0, Lher/mod/HerCatsOverlay$15;->val$d:F

    iget v6, p0, Lher/mod/HerCatsOverlay$15;->val$idx:I

    if-ne v0, v6, :cond_2

    move v6, v1

    goto :goto_2

    :cond_2
    move v6, p1

    :goto_2
    invoke-static {v2, v3, v4, v5, v6}, Lher/mod/HerCatsOverlay;->-$$Nest$smstyleChip(Landroid/widget/TextView;Lher/mod/HerTheme;IFZ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    invoke-static {}, Lher/mod/HerCatsOverlay;->refreshAll()V

    return-void
.end method
