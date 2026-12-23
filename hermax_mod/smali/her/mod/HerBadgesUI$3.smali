.class Lher/mod/HerBadgesUI$3;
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
.field final synthetic val$bId:Ljava/lang/String;

.field final synthetic val$hostAct:Landroid/app/Activity;

.field final synthetic val$isGroup:Z

.field final synthetic val$resolvedId:J


# direct methods
.method constructor <init>(Landroid/app/Activity;JZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$3;->val$hostAct:Landroid/app/Activity;

    iput-wide p2, p0, Lher/mod/HerBadgesUI$3;->val$resolvedId:J

    iput-boolean p4, p0, Lher/mod/HerBadgesUI$3;->val$isGroup:Z

    iput-object p5, p0, Lher/mod/HerBadgesUI$3;->val$bId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$3;->val$hostAct:Landroid/app/Activity;

    iget-wide v0, p0, Lher/mod/HerBadgesUI$3;->val$resolvedId:J

    iget-boolean v2, p0, Lher/mod/HerBadgesUI$3;->val$isGroup:Z

    if-eqz v2, :cond_0

    iget-wide v2, p0, Lher/mod/HerBadgesUI$3;->val$resolvedId:J

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0427\u0430\u0442 "

    goto :goto_0

    :cond_0
    iget-wide v2, p0, Lher/mod/HerBadgesUI$3;->val$resolvedId:J

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MAX "

    :goto_0
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lher/mod/HerBadgesUI$3;->val$bId:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2, v3}, Lher/mod/HerBadgesUI;->showHolderSheet(Landroid/app/Activity;JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
