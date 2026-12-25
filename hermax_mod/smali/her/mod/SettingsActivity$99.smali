.class Lher/mod/SettingsActivity$99;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->renderSystemSection(Ljava/lang/String;)V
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

    iput-object p1, p0, Lher/mod/SettingsActivity$99;->this$0:Lher/mod/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    iget-object v0, p0, Lher/mod/SettingsActivity$99;->this$0:Lher/mod/SettingsActivity;

    iget-object p1, p0, Lher/mod/SettingsActivity$99;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/SettingsActivity;->-$$Nest$fgettheme(Lher/mod/SettingsActivity;)Lher/mod/HerTheme;

    move-result-object v1

    new-instance v5, Lher/mod/SettingsActivity$99$1;

    invoke-direct {v5, p0}, Lher/mod/SettingsActivity$99$1;-><init>(Lher/mod/SettingsActivity$99;)V

    const-string v6, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v7, 0x0

    const-string v2, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 HerMax?"

    const-string v3, "\u0412\u0441\u0435 \u043f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u044b \u0442\u0435\u043c, \u0440\u0430\u043c\u043e\u043a, \u043f\u0430\u043d\u0435\u043b\u0435\u0439 \u0438 \u043f\u0440\u0438\u0432\u0430\u0442\u043d\u043e\u0441\u0442\u0438 \u0432\u0435\u0440\u043d\u0443\u0442\u0441\u044f \u043a \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u044f\u043c \u043f\u043e \u0443\u043c\u043e\u043b\u0447\u0430\u043d\u0438\u044e."

    const-string v4, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c"

    invoke-static/range {v0 .. v7}, Lher/mod/HerSheet;->showConfirm(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/app/Dialog;

    return-void
.end method
