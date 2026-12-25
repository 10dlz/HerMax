.class Lher/mod/SettingsActivity$3;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->buildShell()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/SettingsActivity;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/SettingsActivity$3;->this$0:Lher/mod/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lher/mod/SettingsActivity$3;->this$0:Lher/mod/SettingsActivity;

    iget-object v0, p0, Lher/mod/SettingsActivity$3;->this$0:Lher/mod/SettingsActivity;

    invoke-static {v0}, Lher/mod/SettingsActivity;->-$$Nest$fgettheme(Lher/mod/SettingsActivity;)Lher/mod/HerTheme;

    move-result-object v0

    iget-boolean v0, v0, Lher/mod/HerTheme;->isDark:Z

    if-eqz v0, :cond_0

    const-string v0, "light"

    goto :goto_0

    :cond_0
    const-string v0, "dark"

    :goto_0
    const-string v1, "theme_polarity"

    invoke-static {p1, v1, v0}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lher/mod/ModTheme;->invalidateThemeCache()V

    iget-object p1, p0, Lher/mod/SettingsActivity$3;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/ModTheme;->notifyAppThemeRefresh(Landroid/content/Context;)V

    iget-object p1, p0, Lher/mod/SettingsActivity$3;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/SettingsActivity;->-$$Nest$mmarkNeedsRestart(Lher/mod/SettingsActivity;)V

    iget-object p1, p0, Lher/mod/SettingsActivity$3;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/SettingsActivity;->-$$Nest$mrestyleKeepingScroll(Lher/mod/SettingsActivity;)V

    return-void
.end method
