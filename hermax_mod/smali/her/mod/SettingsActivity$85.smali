.class Lher/mod/SettingsActivity$85;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Lher/mod/SettingsActivity$OnToggleListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->renderAyuSection(Ljava/lang/String;)V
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

    iput-object p1, p0, Lher/mod/SettingsActivity$85;->this$0:Lher/mod/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onToggle(Z)V
    .locals 1

    iget-object v0, p0, Lher/mod/SettingsActivity$85;->this$0:Lher/mod/SettingsActivity;

    invoke-static {v0, p1}, Lher/mod/HerPrivacy;->setGlobalHideTyping(Landroid/content/Context;Z)V

    return-void
.end method
