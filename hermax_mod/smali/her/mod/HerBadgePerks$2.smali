.class Lher/mod/HerBadgePerks$2;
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

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$onChanged:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgePerks$2;->val$dlg:Landroid/app/Dialog;

    iput-object p2, p0, Lher/mod/HerBadgePerks$2;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lher/mod/HerBadgePerks$2;->val$onChanged:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lher/mod/HerBadgePerks$2;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerBadgePerks$2;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerBadgePerks$2;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v0

    iget-object v2, p0, Lher/mod/HerBadgePerks$2;->val$onChanged:Ljava/lang/Runnable;

    const-string v3, ""

    invoke-static {p1, v3, v0, v1, v2}, Lher/mod/HerBadgesUI;->showRedeemModal(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/Runnable;)V

    return-void
.end method
