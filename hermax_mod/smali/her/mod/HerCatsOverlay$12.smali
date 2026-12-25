.class Lher/mod/HerCatsOverlay$12;
.super Ljava/lang/Object;
.source "HerCatsOverlay.java"

# interfaces
.implements Lher/mod/HerSheet$OnPickListener;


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


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerCatsOverlay$12;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .locals 2

    const/4 v0, 0x5

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lher/mod/HerCatsOverlay$12;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lher/mod/HerBadgePerks;->hasKittyPerk(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lher/mod/HerCatsOverlay$12;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lher/mod/HerBadgePerks;->hasVipCosmetics(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p1, p0, Lher/mod/HerCatsOverlay$12;->val$act:Landroid/app/Activity;

    const-string v0, "\u041a\u043e\u0440\u043e\u043d\u0430 \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442\u0441\u044f \u0441\u043e \u0437\u043d\u0430\u0447\u043a\u043e\u043c \u041a\u043e\u0442\u0438\u043a HerMax, \u0414\u0440\u0443\u0433 \u0438\u043b\u0438 VIP"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    iget-object v0, p0, Lher/mod/HerCatsOverlay$12;->val$act:Landroid/app/Activity;

    const-string v1, "her_cat_acc"

    invoke-static {v0, v1, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {}, Lher/mod/HerCatsOverlay;->refreshAll()V

    return-void
.end method
