.class Lher/mod/HerBadgesUI$10;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->showRedeemModal(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$peerIdInput:Landroid/widget/EditText;

.field final synthetic val$refreshTargetChips:Ljava/lang/Runnable;

.field final synthetic val$selfId:J

.field final synthetic val$targetIdHolder:[J


# direct methods
.method constructor <init>([JJLandroid/widget/EditText;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$10;->val$targetIdHolder:[J

    iput-wide p2, p0, Lher/mod/HerBadgesUI$10;->val$selfId:J

    iput-object p4, p0, Lher/mod/HerBadgesUI$10;->val$peerIdInput:Landroid/widget/EditText;

    iput-object p5, p0, Lher/mod/HerBadgesUI$10;->val$refreshTargetChips:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$10;->val$targetIdHolder:[J

    const/4 v0, 0x0

    iget-wide v1, p0, Lher/mod/HerBadgesUI$10;->val$selfId:J

    aput-wide v1, p1, v0

    iget-wide v0, p0, Lher/mod/HerBadgesUI$10;->val$selfId:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerBadgesUI$10;->val$peerIdInput:Landroid/widget/EditText;

    iget-wide v0, p0, Lher/mod/HerBadgesUI$10;->val$selfId:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    iget-object p1, p0, Lher/mod/HerBadgesUI$10;->val$refreshTargetChips:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
