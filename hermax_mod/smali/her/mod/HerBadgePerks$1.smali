.class Lher/mod/HerBadgePerks$1;
.super Ljava/lang/Object;
.source "HerBadgePerks.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgePerks;->showPerksSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$bid:Ljava/lang/String;

.field final synthetic val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$onChanged:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Lher/mod/HerBadgesCatalog$BadgeDef;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgePerks$1;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerBadgePerks$1;->val$bid:Ljava/lang/String;

    iput-object p3, p0, Lher/mod/HerBadgePerks$1;->val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

    iput-object p4, p0, Lher/mod/HerBadgePerks$1;->val$dlg:Landroid/app/Dialog;

    iput-object p5, p0, Lher/mod/HerBadgePerks$1;->val$onChanged:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-static {p1}, Lher/mod/HerMotion;->hapticConfirm(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerBadgePerks$1;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerBadgePerks$1;->val$bid:Ljava/lang/String;

    invoke-static {p1, v0}, Lher/mod/HerBadgePerks;->setPrimaryBadgeId(Landroid/content/Context;Ljava/lang/String;)V

    iget-object p1, p0, Lher/mod/HerBadgePerks$1;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerBadgePerks$1;->val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

    iget-object v0, v0, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0413\u043b\u0430\u0432\u043d\u044b\u0439 \u0437\u043d\u0430\u0447\u043e\u043a: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p1, p0, Lher/mod/HerBadgePerks$1;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerBadgePerks$1;->val$onChanged:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerBadgePerks$1;->val$onChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
