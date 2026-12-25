.class Lher/mod/SettingsActivity$19;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->buildLiveShowcaseCard()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/SettingsActivity;

.field final synthetic val$hasRealLocalTrack:Z

.field final synthetic val$hasStreamUrl:Z

.field final synthetic val$previewUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;ZLjava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/SettingsActivity$19;->this$0:Lher/mod/SettingsActivity;

    iput-boolean p2, p0, Lher/mod/SettingsActivity$19;->val$hasStreamUrl:Z

    iput-object p3, p0, Lher/mod/SettingsActivity$19;->val$previewUrl:Ljava/lang/String;

    iput-boolean p4, p0, Lher/mod/SettingsActivity$19;->val$hasRealLocalTrack:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-boolean p1, p0, Lher/mod/SettingsActivity$19;->val$hasStreamUrl:Z

    if-eqz p1, :cond_0

    :try_start_0
    invoke-static {}, Lher/mod/ModMusic;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :goto_0
    iget-object p1, p0, Lher/mod/SettingsActivity$19;->this$0:Lher/mod/SettingsActivity;

    iget-object v0, p0, Lher/mod/SettingsActivity$19;->val$previewUrl:Ljava/lang/String;

    new-instance v1, Lher/mod/SettingsActivity$19$1;

    invoke-direct {v1, p0}, Lher/mod/SettingsActivity$19$1;-><init>(Lher/mod/SettingsActivity$19;)V

    invoke-static {p1, v0, v1}, Lher/mod/ModMusicV2;->toggleStreamPreview(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_2

    :cond_0
    iget-boolean p1, p0, Lher/mod/SettingsActivity$19;->val$hasRealLocalTrack:Z

    if-eqz p1, :cond_1

    :try_start_1
    invoke-static {}, Lher/mod/ModMusicV2;->stopStream()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :goto_1
    iget-object p1, p0, Lher/mod/SettingsActivity$19;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/ModMusic;->togglePlay(Landroid/content/Context;)Z

    iget-object p1, p0, Lher/mod/SettingsActivity$19;->this$0:Lher/mod/SettingsActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lher/mod/SettingsActivity;->-$$Nest$mrenderStageImmediate(Lher/mod/SettingsActivity;Z)V

    goto :goto_2

    :cond_1
    iget-object p1, p0, Lher/mod/SettingsActivity$19;->this$0:Lher/mod/SettingsActivity;

    new-instance v0, Lher/mod/SettingsActivity$19$2;

    invoke-direct {v0, p0}, Lher/mod/SettingsActivity$19$2;-><init>(Lher/mod/SettingsActivity$19;)V

    invoke-static {p1, v0}, Lher/mod/HerDialogs;->showMusicSearchDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V

    :goto_2
    return-void
.end method
