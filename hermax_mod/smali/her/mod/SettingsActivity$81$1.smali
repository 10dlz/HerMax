.class Lher/mod/SettingsActivity$81$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity$81;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lher/mod/SettingsActivity$81;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity$81;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/SettingsActivity$81$1;->this$1:Lher/mod/SettingsActivity$81;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lher/mod/SettingsActivity$81$1;->this$1:Lher/mod/SettingsActivity$81;

    iget-object v0, v0, Lher/mod/SettingsActivity$81;->this$0:Lher/mod/SettingsActivity;

    invoke-static {v0}, Lher/mod/HerAyuPro;->clearAllVaultMedia(Landroid/content/Context;)J

    move-result-wide v0

    iget-object v2, p0, Lher/mod/SettingsActivity$81$1;->this$1:Lher/mod/SettingsActivity$81;

    iget-object v2, v2, Lher/mod/SettingsActivity$81;->this$0:Lher/mod/SettingsActivity;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-float v0, v0

    const/high16 v1, 0x49800000    # 1048576.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "\u0421\u0435\u0439\u0444 \u043e\u0447\u0438\u0449\u0435\u043d: %.1f \u041c\u0411"

    invoke-static {v3, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v2, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lher/mod/SettingsActivity$81$1;->this$1:Lher/mod/SettingsActivity$81;

    iget-object v0, v0, Lher/mod/SettingsActivity$81;->this$0:Lher/mod/SettingsActivity;

    invoke-static {v0, v1}, Lher/mod/SettingsActivity;->-$$Nest$mrenderStageImmediate(Lher/mod/SettingsActivity;Z)V

    return-void
.end method
