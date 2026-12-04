.class Lher/mod/HerBadgesUI$19$1;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI$19;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerBadgesUI$19;


# direct methods
.method constructor <init>(Lher/mod/HerBadgesUI$19;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$19$1;->this$0:Lher/mod/HerBadgesUI$19;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lher/mod/HerBadgesUI$19$1;->this$0:Lher/mod/HerBadgesUI$19;

    iget-object v0, v0, Lher/mod/HerBadgesUI$19;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lher/mod/HerBadgesUI$19$1;->this$0:Lher/mod/HerBadgesUI$19;

    iget-object v1, v1, Lher/mod/HerBadgesUI$19;->val$onDone:Ljava/lang/Runnable;

    const/4 v2, 0x1

    invoke-static {v0, v2, v1}, Lher/mod/HerBadgesV3;->syncAllAsync(Landroid/content/Context;ZLjava/lang/Runnable;)V

    return-void
.end method
