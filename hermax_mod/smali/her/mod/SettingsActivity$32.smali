.class Lher/mod/SettingsActivity$32;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$track:Lher/mod/ModMusic$TrackItem;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;Lher/mod/ModMusic$TrackItem;)V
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

    iput-object p1, p0, Lher/mod/SettingsActivity$32;->this$0:Lher/mod/SettingsActivity;

    iput-object p2, p0, Lher/mod/SettingsActivity$32;->val$track:Lher/mod/ModMusic$TrackItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lher/mod/SettingsActivity$32;->val$track:Lher/mod/ModMusic$TrackItem;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lher/mod/SettingsActivity$32;->val$track:Lher/mod/ModMusic$TrackItem;

    iget-object p1, p1, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lher/mod/SettingsActivity$32;->val$track:Lher/mod/ModMusic$TrackItem;

    iget-object p1, p1, Lher/mod/ModMusic$TrackItem;->path:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lher/mod/SettingsActivity$32;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/ModMusic;->togglePlay(Landroid/content/Context;)Z

    iget-object p1, p0, Lher/mod/SettingsActivity$32;->this$0:Lher/mod/SettingsActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lher/mod/SettingsActivity;->access$200(Lher/mod/SettingsActivity;Z)V

    goto :goto_1

    :cond_1
    :goto_0
    iget-object p1, p0, Lher/mod/SettingsActivity$32;->this$0:Lher/mod/SettingsActivity;

    new-instance v0, Lher/mod/SettingsActivity$32$1;

    invoke-direct {v0, p0}, Lher/mod/SettingsActivity$32$1;-><init>(Lher/mod/SettingsActivity$32;)V

    invoke-static {p1, v0}, Lher/mod/HerDialogs;->showMusicSearchDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V

    :goto_1
    return-void
.end method
