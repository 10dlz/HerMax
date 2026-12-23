.class Lher/mod/HerChatsHeader$10;
.super Ljava/lang/Object;
.source "HerChatsHeader.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerChatsHeader;->showUnreadPeekSheet(Landroid/app/Activity;Ljava/lang/Object;[Landroid/widget/TextView;[[Ljava/lang/String;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$chatsWidget:Ljava/lang/Object;

.field final synthetic val$cid:J

.field final synthetic val$dlgRef:[Landroid/app/Dialog;


# direct methods
.method constructor <init>([Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/Object;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerChatsHeader$10;->val$dlgRef:[Landroid/app/Dialog;

    iput-object p2, p0, Lher/mod/HerChatsHeader$10;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lher/mod/HerChatsHeader$10;->val$chatsWidget:Ljava/lang/Object;

    iput-wide p4, p0, Lher/mod/HerChatsHeader$10;->val$cid:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerChatsHeader$10;->val$dlgRef:[Landroid/app/Dialog;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerChatsHeader$10;->val$dlgRef:[Landroid/app/Dialog;

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    iget-object p1, p0, Lher/mod/HerChatsHeader$10;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerChatsHeader$10;->val$chatsWidget:Ljava/lang/Object;

    iget-wide v1, p0, Lher/mod/HerChatsHeader$10;->val$cid:J

    invoke-static {p1, v0, v1, v2}, Lher/mod/HerChatsHeader;->openChatById(Landroid/app/Activity;Ljava/lang/Object;J)V

    return-void
.end method
