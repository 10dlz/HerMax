.class Lher/mod/HerBadgesUI$10;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->showHolderSheet(Landroid/app/Activity;JLjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$peerId:J


# direct methods
.method constructor <init>(Landroid/app/Activity;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$10;->val$act:Landroid/app/Activity;

    iput-wide p2, p0, Lher/mod/HerBadgesUI$10;->val$peerId:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lher/mod/HerBadgesUI$10;->val$act:Landroid/app/Activity;

    iget-wide v0, p0, Lher/mod/HerBadgesUI$10;->val$peerId:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "MAX ID \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d"

    const-string v2, "MAX ID"

    invoke-static {p1, v2, v0, v1}, Lher/mod/ModCore;->copyToClipboard(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
