.class Lher/mod/HerWhatsNew$2;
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

    iput-object p1, p0, Lher/mod/HerWhatsNew$2;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lher/mod/HerWhatsNew$2;->val$act:Landroid/app/Activity;

    const-string v0, "her_glow_garland"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    iget-object p1, p0, Lher/mod/HerWhatsNew$2;->val$act:Landroid/app/Activity;

    const-string v0, "her_garland_top"

    invoke-static {p1, v0, v1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    iget-object p1, p0, Lher/mod/HerWhatsNew$2;->val$act:Landroid/app/Activity;

    const-string v0, "her_garland_style"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {}, Lher/mod/HerSceneFX;->refreshAll()V

    iget-object p1, p0, Lher/mod/HerWhatsNew$2;->val$act:Landroid/app/Activity;

    const-string v0, "\u0413\u0438\u0440\u043b\u044f\u043d\u0434\u0430 \u042d\u0434\u0438\u0441\u043e\u043d\u0430 \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u0430"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
