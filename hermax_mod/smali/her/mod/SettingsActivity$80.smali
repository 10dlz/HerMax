.class Lher/mod/SettingsActivity$80;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    iput-object p1, p0, Lher/mod/SettingsActivity$80;->this$0:Lher/mod/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lher/mod/SettingsActivity$80;->this$0:Lher/mod/SettingsActivity;

    const/16 v0, 0xe

    invoke-static {p1, v0}, Lher/mod/HerAyuPro;->cleanOldVaultMedia(Landroid/content/Context;I)J

    move-result-wide v0

    iget-object p1, p0, Lher/mod/SettingsActivity$80;->this$0:Lher/mod/SettingsActivity;

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-float v0, v0

    const/high16 v1, 0x49800000    # 1048576.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "\u0423\u0434\u0430\u043b\u0435\u043d\u043e \u0441\u0442\u0430\u0440\u044b\u0445 \u043c\u0435\u0434\u0438\u0430: %.1f \u041c\u0411"

    invoke-static {v2, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "\u041d\u0435\u0442 \u0444\u0430\u0439\u043b\u043e\u0432 \u0441\u0442\u0430\u0440\u0448\u0435 14 \u0434\u043d\u0435\u0439"

    :goto_0
    nop

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p1, p0, Lher/mod/SettingsActivity$80;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1, v1}, Lher/mod/SettingsActivity;->-$$Nest$mrenderStageImmediate(Lher/mod/SettingsActivity;Z)V

    return-void
.end method
