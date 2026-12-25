.class Lher/mod/SettingsActivity$27$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity$27;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lher/mod/SettingsActivity$27;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity$27;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/SettingsActivity$27$1;->this$1:Lher/mod/SettingsActivity$27;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lher/mod/SettingsActivity$27$1;->this$1:Lher/mod/SettingsActivity$27;

    iget-object v0, v0, Lher/mod/SettingsActivity$27;->this$0:Lher/mod/SettingsActivity;

    const-string v1, "\u041f\u0440\u043e\u0444\u0438\u043b\u0438 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u044b"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lher/mod/SettingsActivity$27$1;->this$1:Lher/mod/SettingsActivity$27;

    iget-object v0, v0, Lher/mod/SettingsActivity$27;->this$0:Lher/mod/SettingsActivity;

    invoke-static {v0, v2}, Lher/mod/SettingsActivity;->-$$Nest$mrenderStageImmediate(Lher/mod/SettingsActivity;Z)V

    return-void
.end method
