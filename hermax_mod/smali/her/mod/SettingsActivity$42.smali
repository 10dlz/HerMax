.class Lher/mod/SettingsActivity$42;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Lher/mod/HerSheet$OnTextSubmitListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->showCustomMonetPickerSheet()V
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

    iput-object p1, p0, Lher/mod/SettingsActivity$42;->this$0:Lher/mod/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSubmit(Landroid/app/Dialog;Ljava/lang/String;)V
    .locals 2

    const-string v0, "#"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    :try_start_0
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iget-object v0, p0, Lher/mod/SettingsActivity$42;->this$0:Lher/mod/SettingsActivity;

    const-string v1, "custom_accent_color"

    invoke-static {v0, v1, p2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    iget-object v0, p0, Lher/mod/SettingsActivity$42;->this$0:Lher/mod/SettingsActivity;

    const-string v1, "monet_seed"

    invoke-static {v0, v1, p2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/SettingsActivity$42;->this$0:Lher/mod/SettingsActivity;

    const-string p2, "custom"

    invoke-static {p1, p2}, Lher/mod/SettingsActivity;->-$$Nest$mapplyThemePreset(Lher/mod/SettingsActivity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    iget-object p1, p0, Lher/mod/SettingsActivity$42;->this$0:Lher/mod/SettingsActivity;

    const-string p2, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043a\u043e\u0440\u0440\u0435\u043a\u0442\u043d\u044b\u0439 HEX, \u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 #CBE96B"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_1
    return-void
.end method
