.class Lher/mod/SettingsActivity$35$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity$35;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lher/mod/SettingsActivity$35;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity$35;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/SettingsActivity$35$1;->this$1:Lher/mod/SettingsActivity$35;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lher/mod/SettingsActivity$35$1;->this$1:Lher/mod/SettingsActivity$35;

    iget-object v0, v0, Lher/mod/SettingsActivity$35;->this$0:Lher/mod/SettingsActivity;

    invoke-static {v0}, Lher/mod/SettingsActivity;->-$$Nest$mmarkNeedsRestart(Lher/mod/SettingsActivity;)V

    iget-object v0, p0, Lher/mod/SettingsActivity$35$1;->this$1:Lher/mod/SettingsActivity$35;

    iget-object v0, v0, Lher/mod/SettingsActivity$35;->this$0:Lher/mod/SettingsActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lher/mod/SettingsActivity;->-$$Nest$mrenderStageImmediate(Lher/mod/SettingsActivity;Z)V

    return-void
.end method
