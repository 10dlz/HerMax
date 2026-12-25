.class Lher/mod/SettingsActivity$32$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Lher/mod/HerSheet$OnTextSubmitListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity$32;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lher/mod/SettingsActivity$32;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity$32;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/SettingsActivity$32$1;->this$1:Lher/mod/SettingsActivity$32;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSubmit(Landroid/app/Dialog;Ljava/lang/String;)V
    .locals 3

    invoke-static {p2}, Lher/mod/HerDialogs;->cleanVibeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x12

    if-le v0, v2, :cond_0

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    :cond_0
    iget-object v0, p0, Lher/mod/SettingsActivity$32$1;->this$1:Lher/mod/SettingsActivity$32;

    iget-object v0, v0, Lher/mod/SettingsActivity$32;->this$0:Lher/mod/SettingsActivity;

    const-string v2, "self_vibe"

    invoke-static {v0, v2, p2}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    iget-object p2, p0, Lher/mod/SettingsActivity$32$1;->this$1:Lher/mod/SettingsActivity$32;

    iget-object p2, p2, Lher/mod/SettingsActivity$32;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p2, v1}, Lher/mod/ModCloud;->uploadSelfStateAsync(Landroid/content/Context;Z)V

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/SettingsActivity$32$1;->this$1:Lher/mod/SettingsActivity$32;

    iget-object p1, p1, Lher/mod/SettingsActivity$32;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1, v1}, Lher/mod/SettingsActivity;->-$$Nest$mrenderStageImmediate(Lher/mod/SettingsActivity;Z)V

    return-void
.end method
