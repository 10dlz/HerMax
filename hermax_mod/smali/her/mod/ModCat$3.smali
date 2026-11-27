.class Lher/mod/ModCat$3;
.super Ljava/lang/Object;
.source "ModCat.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic val$catView:Landroid/widget/ImageView;

.field final synthetic val$counterTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModCat$3;->val$catView:Landroid/widget/ImageView;

    iput-object p2, p0, Lher/mod/ModCat$3;->val$counterTv:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lher/mod/ModCat$3;->val$catView:Landroid/widget/ImageView;

    invoke-static {p1}, Lher/mod/ModCat;->bounce(Landroid/view/View;)V

    invoke-static {}, Lher/mod/ModCat;->nextPetCount()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041f\u043e\u0433\u043b\u0430\u0436\u0435\u043d\u043e: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lher/mod/ModCat$3;->val$counterTv:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
