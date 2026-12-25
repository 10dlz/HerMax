.class Lher/mod/HerWhatsNew$4;
.super Ljava/lang/Object;
.source "HerWhatsNew.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerWhatsNew;->show(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerWhatsNew$4;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lher/mod/HerWhatsNew$4;->val$act:Landroid/app/Activity;

    const-string v0, "her_cats_enabled"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    invoke-static {}, Lher/mod/HerCatsOverlay;->refreshAll()V

    iget-object p1, p0, Lher/mod/HerWhatsNew$4;->val$act:Landroid/app/Activity;

    const-string v0, "\u041a\u043e\u0442\u0438\u043a Her \u043f\u043e\u0441\u0435\u043b\u0438\u043b\u0441\u044f \u0432 \u0447\u0430\u0442\u0430\u0445!"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
