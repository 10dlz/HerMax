.class Lher/mod/HerLoginCustom$1;
.super Ljava/lang/Object;
.source "HerLoginCustom.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerLoginCustom;->attachLoginChrome(Landroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$isCodeScreen:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerLoginCustom$1;->val$ctx:Landroid/content/Context;

    iput-boolean p2, p0, Lher/mod/HerLoginCustom$1;->val$isCodeScreen:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lher/mod/HerLoginCustom$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lher/mod/HerDialogs;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    instance-of v2, v1, Landroid/widget/FrameLayout;

    if-nez v2, :cond_2

    return-void

    :cond_2
    check-cast v1, Landroid/widget/FrameLayout;

    iget-boolean v2, p0, Lher/mod/HerLoginCustom$1;->val$isCodeScreen:Z

    invoke-static {v1, v0, v2}, Lher/mod/HerLoginCustom;->-$$Nest$smmountChromeBar(Landroid/widget/FrameLayout;Landroid/app/Activity;Z)V

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lher/mod/HerSceneFX;->syncSnowOnActivity(Landroid/app/Activity;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_3
    :goto_1
    return-void

    :catchall_0
    move-exception v0

    :goto_2
    nop

    return-void
.end method
