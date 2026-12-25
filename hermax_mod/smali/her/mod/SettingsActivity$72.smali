.class Lher/mod/SettingsActivity$72;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    iput-object p1, p0, Lher/mod/SettingsActivity$72;->this$0:Lher/mod/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lher/mod/SettingsActivity$72;->this$0:Lher/mod/SettingsActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lher/mod/SettingsActivity;->-$$Nest$fputfontImportForNickOnly(Lher/mod/SettingsActivity;Z)V

    iget-object p1, p0, Lher/mod/SettingsActivity$72;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/SettingsActivity;->-$$Nest$mlaunchFontPicker(Lher/mod/SettingsActivity;)V

    return-void
.end method
