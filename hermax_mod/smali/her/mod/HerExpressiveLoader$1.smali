.class Lher/mod/HerExpressiveLoader$1;
.super Ljava/lang/Object;
.source "HerExpressiveLoader.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerExpressiveLoader;->showSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$cards:[Landroid/widget/LinearLayout;

.field final synthetic val$d:F

.field final synthetic val$hairline:I

.field final synthetic val$idx:I

.field final synthetic val$onChanged:Ljava/lang/Runnable;

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(Landroid/app/Activity;I[Landroid/widget/LinearLayout;Lher/mod/HerTheme;IFLjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerExpressiveLoader$1;->val$act:Landroid/app/Activity;

    iput p2, p0, Lher/mod/HerExpressiveLoader$1;->val$idx:I

    iput-object p3, p0, Lher/mod/HerExpressiveLoader$1;->val$cards:[Landroid/widget/LinearLayout;

    iput-object p4, p0, Lher/mod/HerExpressiveLoader$1;->val$theme:Lher/mod/HerTheme;

    iput p5, p0, Lher/mod/HerExpressiveLoader$1;->val$hairline:I

    iput p6, p0, Lher/mod/HerExpressiveLoader$1;->val$d:F

    iput-object p7, p0, Lher/mod/HerExpressiveLoader$1;->val$onChanged:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerExpressiveLoader$1;->val$act:Landroid/app/Activity;

    const-string v0, "her_loader_style"

    iget v1, p0, Lher/mod/HerExpressiveLoader$1;->val$idx:I

    invoke-static {p1, v0, v1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const/4 p1, 0x0

    move v0, p1

    :goto_0
    iget-object v1, p0, Lher/mod/HerExpressiveLoader$1;->val$cards:[Landroid/widget/LinearLayout;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lher/mod/HerExpressiveLoader$1;->val$cards:[Landroid/widget/LinearLayout;

    aget-object v1, v1, v0

    iget-object v2, p0, Lher/mod/HerExpressiveLoader$1;->val$theme:Lher/mod/HerTheme;

    iget v3, p0, Lher/mod/HerExpressiveLoader$1;->val$hairline:I

    iget v4, p0, Lher/mod/HerExpressiveLoader$1;->val$d:F

    iget v5, p0, Lher/mod/HerExpressiveLoader$1;->val$idx:I

    if-ne v0, v5, :cond_0

    const/4 v5, 0x1

    goto :goto_1

    :cond_0
    move v5, p1

    :goto_1
    invoke-static {v1, v2, v3, v4, v5}, Lher/mod/HerExpressiveLoader;->-$$Nest$smstyleCard(Landroid/widget/LinearLayout;Lher/mod/HerTheme;IFZ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lher/mod/HerExpressiveLoader$1;->val$onChanged:Ljava/lang/Runnable;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lher/mod/HerExpressiveLoader$1;->val$onChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_2
    return-void
.end method
