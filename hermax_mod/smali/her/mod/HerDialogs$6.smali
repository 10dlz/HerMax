.class Lher/mod/HerDialogs$6;
.super Ljava/lang/Object;
.source "HerDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerDialogs;->buildChatsDiscoveryBanner(Landroid/content/Context;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$onDismiss:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerDialogs$6;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lher/mod/HerDialogs$6;->val$onDismiss:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerDialogs$6;->val$ctx:Landroid/content/Context;

    const-string v0, "streak_banner_dismissed_v2"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    iget-object p1, p0, Lher/mod/HerDialogs$6;->val$onDismiss:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerDialogs$6;->val$onDismiss:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
