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

.field final synthetic val$curVibe:Ljava/lang/String;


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

    iput-object p1, p0, Lher/mod/SettingsActivity$32;->this$0:Lher/mod/SettingsActivity;

    iput-object p2, p0, Lher/mod/SettingsActivity$32;->val$curVibe:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    iget-object v0, p0, Lher/mod/SettingsActivity$32;->this$0:Lher/mod/SettingsActivity;

    iget-object p1, p0, Lher/mod/SettingsActivity$32;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/SettingsActivity;->-$$Nest$fgettheme(Lher/mod/SettingsActivity;)Lher/mod/HerTheme;

    move-result-object v1

    iget-object v5, p0, Lher/mod/SettingsActivity$32;->val$curVibe:Ljava/lang/String;

    new-instance v7, Lher/mod/SettingsActivity$32$1;

    invoke-direct {v7, p0}, Lher/mod/SettingsActivity$32$1;-><init>(Lher/mod/SettingsActivity$32;)V

    const-string v2, "\u0421\u0442\u0430\u0442\u0443\u0441 (\u0432\u0430\u0439\u0431)"

    const-string v3, "\u0411\u0443\u0434\u0435\u0442 \u0432\u0438\u0434\u0435\u043d \u0440\u044f\u0434\u043e\u043c \u0441 \u0432\u0430\u0448\u0438\u043c \u0438\u043c\u0435\u043d\u0435\u043c \u0443 \u0434\u0440\u0443\u0437\u0435\u0439 \u0441 HerMax"

    const-string v4, "\u041d\u0430\u043f\u0440\u0438\u043c\u0435\u0440: \u041a\u043e\u0444\u0435 \u0438 \u043a\u043e\u0434"

    const-string v6, "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"

    invoke-static/range {v0 .. v7}, Lher/mod/HerSheet;->showInputSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lher/mod/HerSheet$OnTextSubmitListener;)Landroid/app/Dialog;

    return-void
.end method
