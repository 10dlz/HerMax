.class Lher/mod/SettingsActivity$12;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->renderTabsStrip()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/SettingsActivity;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/SettingsActivity$12;->this$0:Lher/mod/SettingsActivity;

    iput-object p2, p0, Lher/mod/SettingsActivity$12;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lher/mod/SettingsActivity$12;->val$id:Ljava/lang/String;

    if-nez p1, :cond_0

    iget-object p1, p0, Lher/mod/SettingsActivity$12;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/SettingsActivity;->-$$Nest$fgetcurrentSection(Lher/mod/SettingsActivity;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lher/mod/SettingsActivity$12;->val$id:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lher/mod/SettingsActivity$12;->val$id:Ljava/lang/String;

    iget-object v0, p0, Lher/mod/SettingsActivity$12;->this$0:Lher/mod/SettingsActivity;

    invoke-static {v0}, Lher/mod/SettingsActivity;->-$$Nest$fgetcurrentSection(Lher/mod/SettingsActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    :cond_1
    iget-object p1, p0, Lher/mod/SettingsActivity$12;->this$0:Lher/mod/SettingsActivity;

    iget-object v0, p0, Lher/mod/SettingsActivity$12;->val$id:Ljava/lang/String;

    invoke-static {p1, v0}, Lher/mod/SettingsActivity;->-$$Nest$mnavigateToSection(Lher/mod/SettingsActivity;Ljava/lang/String;)V

    return-void
.end method
