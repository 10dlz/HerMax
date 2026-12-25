.class Lher/mod/SettingsActivity$54;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Lher/mod/SettingsActivity$OnPickIntListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->renderThemeSection(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/SettingsActivity;

.field final synthetic val$modes:[Ljava/lang/String;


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

    iput-object p1, p0, Lher/mod/SettingsActivity$54;->this$0:Lher/mod/SettingsActivity;

    iput-object p2, p0, Lher/mod/SettingsActivity$54;->val$modes:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .locals 2

    iget-object v0, p0, Lher/mod/SettingsActivity$54;->this$0:Lher/mod/SettingsActivity;

    iget-object v1, p0, Lher/mod/SettingsActivity$54;->val$modes:[Ljava/lang/String;

    aget-object p1, v1, p1

    const-string v1, "theme_polarity"

    invoke-static {v0, v1, p1}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lher/mod/ModTheme;->invalidateThemeCache()V

    iget-object p1, p0, Lher/mod/SettingsActivity$54;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/ModTheme;->notifyAppThemeRefresh(Landroid/content/Context;)V

    iget-object p1, p0, Lher/mod/SettingsActivity$54;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/SettingsActivity;->-$$Nest$mrestyleKeepingScroll(Lher/mod/SettingsActivity;)V

    return-void
.end method
