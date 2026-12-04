.class Lher/mod/HerChatsHeader$3;
.super Ljava/lang/Object;
.source "HerChatsHeader.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerChatsHeader;->mountFilterStrip(Ljava/lang/Object;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$chatsWidget:Ljava/lang/Object;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerChatsHeader$3;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lher/mod/HerChatsHeader$3;->val$chatsWidget:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    invoke-static {p1}, Lher/mod/HerMotion;->hapticConfirm(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerChatsHeader$3;->val$ctx:Landroid/content/Context;

    invoke-static {p1}, Lher/mod/HerDialogs;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lher/mod/HerChatsHeader$3;->val$chatsWidget:Ljava/lang/Object;

    invoke-static {p1, v0}, Lher/mod/HerPrivacy;->unlockAndOpenVault(Landroid/app/Activity;Ljava/lang/Object;)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
