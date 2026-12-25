.class Lher/mod/SettingsActivity$31;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Lher/mod/SettingsActivity$OnPickIntListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->renderProfileSection(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/SettingsActivity;

.field final synthetic val$vibes:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;[Ljava/lang/String;)V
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

    iput-object p1, p0, Lher/mod/SettingsActivity$31;->this$0:Lher/mod/SettingsActivity;

    iput-object p2, p0, Lher/mod/SettingsActivity$31;->val$vibes:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .locals 2

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lher/mod/SettingsActivity$31;->val$vibes:[Ljava/lang/String;

    aget-object p1, v0, p1

    :goto_0
    iget-object v0, p0, Lher/mod/SettingsActivity$31;->this$0:Lher/mod/SettingsActivity;

    const-string v1, "self_vibe"

    invoke-static {v0, v1, p1}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    iget-object p1, p0, Lher/mod/SettingsActivity$31;->this$0:Lher/mod/SettingsActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lher/mod/ModCloud;->uploadSelfStateAsync(Landroid/content/Context;Z)V

    iget-object p1, p0, Lher/mod/SettingsActivity$31;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1, v0}, Lher/mod/SettingsActivity;->-$$Nest$mrenderStageImmediate(Lher/mod/SettingsActivity;Z)V

    return-void
.end method
