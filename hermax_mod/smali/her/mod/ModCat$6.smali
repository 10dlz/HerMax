.class Lher/mod/ModCat$6;
.super Ljava/lang/Object;
.source "ModCat.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic val$catView:Landroid/widget/ImageView;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/ImageView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModCat$6;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lher/mod/ModCat$6;->val$catView:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lher/mod/ModCat$6;->val$catView:Landroid/widget/ImageView;

    invoke-static {p1}, Lher/mod/ModCat;->bounce(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/ModCat$6;->val$ctx:Landroid/content/Context;

    const-string v0, "\u041a\u043e\u0442\u0438\u043a \u043e\u0445\u0440\u0430\u043d\u044f\u0435\u0442 \u0442\u0432\u043e\u0438 \u0443\u0434\u0430\u043b\u0451\u043d\u043d\u044b\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
