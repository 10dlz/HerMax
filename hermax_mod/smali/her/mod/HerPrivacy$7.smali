.class Lher/mod/HerPrivacy$7;
.super Ljava/lang/Object;
.source "HerPrivacy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerPrivacy;->showHiddenVaultSheet(Landroid/app/Activity;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$cid:J

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$optChatsWidget:Ljava/lang/Object;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/Object;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerPrivacy$7;->val$dlg:Landroid/app/Dialog;

    iput-object p2, p0, Lher/mod/HerPrivacy$7;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lher/mod/HerPrivacy$7;->val$optChatsWidget:Ljava/lang/Object;

    iput-wide p4, p0, Lher/mod/HerPrivacy$7;->val$cid:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerPrivacy$7;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerPrivacy$7;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerPrivacy$7;->val$optChatsWidget:Ljava/lang/Object;

    iget-wide v1, p0, Lher/mod/HerPrivacy$7;->val$cid:J

    invoke-static {p1, v0, v1, v2}, Lher/mod/HerChatsHeader;->openChatById(Landroid/app/Activity;Ljava/lang/Object;J)V

    return-void
.end method
