.class Lher/mod/HerChatsHeader$5;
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

.field final synthetic val$chipViews:[Landroid/widget/TextView;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$defs:[[Ljava/lang/String;

.field final synthetic val$indicatorPill:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Object;[Landroid/widget/TextView;[[Ljava/lang/String;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerChatsHeader$5;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lher/mod/HerChatsHeader$5;->val$chatsWidget:Ljava/lang/Object;

    iput-object p3, p0, Lher/mod/HerChatsHeader$5;->val$chipViews:[Landroid/widget/TextView;

    iput-object p4, p0, Lher/mod/HerChatsHeader$5;->val$defs:[[Ljava/lang/String;

    iput-object p5, p0, Lher/mod/HerChatsHeader$5;->val$indicatorPill:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 4

    invoke-static {p1}, Lher/mod/HerMotion;->hapticConfirm(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerChatsHeader$5;->val$ctx:Landroid/content/Context;

    invoke-static {p1}, Lher/mod/HerDialogs;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lher/mod/HerChatsHeader$5;->val$chatsWidget:Ljava/lang/Object;

    iget-object v1, p0, Lher/mod/HerChatsHeader$5;->val$chipViews:[Landroid/widget/TextView;

    iget-object v2, p0, Lher/mod/HerChatsHeader$5;->val$defs:[[Ljava/lang/String;

    iget-object v3, p0, Lher/mod/HerChatsHeader$5;->val$indicatorPill:Landroid/view/View;

    invoke-static {p1, v0, v1, v2, v3}, Lher/mod/HerChatsHeader;->-$$Nest$smshowUnreadPeekSheet(Landroid/app/Activity;Ljava/lang/Object;[Landroid/widget/TextView;[[Ljava/lang/String;Landroid/view/View;)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
