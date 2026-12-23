.class Lher/mod/HerBadgesUI$2;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->buildProfileBadgesStrip(Landroid/content/Context;JZ)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$hostAct:Landroid/app/Activity;

.field final synthetic val$ids:Ljava/util/List;

.field final synthetic val$isGroup:Z

.field final synthetic val$resolvedId:J


# direct methods
.method constructor <init>(ZLjava/util/List;Landroid/app/Activity;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-boolean p1, p0, Lher/mod/HerBadgesUI$2;->val$isGroup:Z

    iput-object p2, p0, Lher/mod/HerBadgesUI$2;->val$ids:Ljava/util/List;

    iput-object p3, p0, Lher/mod/HerBadgesUI$2;->val$hostAct:Landroid/app/Activity;

    iput-wide p4, p0, Lher/mod/HerBadgesUI$2;->val$resolvedId:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-boolean p1, p0, Lher/mod/HerBadgesUI$2;->val$isGroup:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lher/mod/HerBadgesUI$2;->val$ids:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    :cond_0
    iget-object p1, p0, Lher/mod/HerBadgesUI$2;->val$hostAct:Landroid/app/Activity;

    iget-wide v0, p0, Lher/mod/HerBadgesUI$2;->val$resolvedId:J

    iget-boolean v2, p0, Lher/mod/HerBadgesUI$2;->val$isGroup:Z

    if-eqz v2, :cond_1

    iget-wide v2, p0, Lher/mod/HerBadgesUI$2;->val$resolvedId:J

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0427\u0430\u0442 "

    goto :goto_0

    :cond_1
    iget-wide v2, p0, Lher/mod/HerBadgesUI$2;->val$resolvedId:J

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c "

    :goto_0
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lher/mod/HerBadgesUI$2;->val$ids:Ljava/util/List;

    const/4 v4, 0x0

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {p1, v0, v1, v2, v3}, Lher/mod/HerBadgesUI;->showHolderSheet(Landroid/app/Activity;JLjava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    :goto_1
    iget-object p1, p0, Lher/mod/HerBadgesUI$2;->val$hostAct:Landroid/app/Activity;

    iget-wide v0, p0, Lher/mod/HerBadgesUI$2;->val$resolvedId:J

    const/4 v2, 0x0

    const-string v3, ""

    invoke-static {p1, v3, v0, v1, v2}, Lher/mod/HerBadgesUI;->showRedeemModal(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/Runnable;)V

    :goto_2
    return-void
.end method
