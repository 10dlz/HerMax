.class Lher/mod/SettingsActivity$69;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Lher/mod/SettingsActivity$OnPickIntListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->renderFontsSection(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/SettingsActivity;

.field final synthetic val$weights:[I


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;[I)V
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

    iput-object p1, p0, Lher/mod/SettingsActivity$69;->this$0:Lher/mod/SettingsActivity;

    iput-object p2, p0, Lher/mod/SettingsActivity$69;->val$weights:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .locals 2

    iget-object v0, p0, Lher/mod/SettingsActivity$69;->this$0:Lher/mod/SettingsActivity;

    iget-object v1, p0, Lher/mod/SettingsActivity$69;->val$weights:[I

    aget p1, v1, p1

    const-string v1, "font_weight"

    invoke-static {v0, v1, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {}, Lher/mod/ModFonts;->invalidateCache()V

    iget-object p1, p0, Lher/mod/SettingsActivity$69;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/SettingsActivity;->-$$Nest$mmarkNeedsRestart(Lher/mod/SettingsActivity;)V

    iget-object p1, p0, Lher/mod/SettingsActivity$69;->this$0:Lher/mod/SettingsActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lher/mod/SettingsActivity;->-$$Nest$mrenderStageImmediate(Lher/mod/SettingsActivity;Z)V

    return-void
.end method
