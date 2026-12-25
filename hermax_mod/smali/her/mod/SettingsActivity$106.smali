.class Lher/mod/SettingsActivity$106;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Lher/mod/HerSwitch$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->addSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLher/mod/SettingsActivity$OnToggleListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/SettingsActivity;

.field final synthetic val$listener:Lher/mod/SettingsActivity$OnToggleListener;

.field final synthetic val$prefKey:Ljava/lang/String;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;Ljava/lang/String;Lher/mod/SettingsActivity$OnToggleListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    iput-object p1, p0, Lher/mod/SettingsActivity$106;->this$0:Lher/mod/SettingsActivity;

    iput-object p2, p0, Lher/mod/SettingsActivity$106;->val$prefKey:Ljava/lang/String;

    iput-object p3, p0, Lher/mod/SettingsActivity$106;->val$listener:Lher/mod/SettingsActivity$OnToggleListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Lher/mod/HerSwitch;Z)V
    .locals 1

    iget-object p1, p0, Lher/mod/SettingsActivity$106;->val$prefKey:Ljava/lang/String;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/SettingsActivity$106;->this$0:Lher/mod/SettingsActivity;

    iget-object v0, p0, Lher/mod/SettingsActivity$106;->val$prefKey:Ljava/lang/String;

    invoke-static {p1, v0, p2}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_0
    iget-object p1, p0, Lher/mod/SettingsActivity$106;->val$listener:Lher/mod/SettingsActivity$OnToggleListener;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lher/mod/SettingsActivity$106;->val$listener:Lher/mod/SettingsActivity$OnToggleListener;

    invoke-interface {p1, p2}, Lher/mod/SettingsActivity$OnToggleListener;->onToggle(Z)V

    :cond_1
    return-void
.end method
