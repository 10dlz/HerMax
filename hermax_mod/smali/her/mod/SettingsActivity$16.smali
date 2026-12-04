.class Lher/mod/SettingsActivity$16;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->buildHeroCard()Landroid/widget/LinearLayout;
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

    iput-object p1, p0, Lher/mod/SettingsActivity$16;->this$0:Lher/mod/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/SettingsActivity$16;->this$0:Lher/mod/SettingsActivity;

    const-string v0, "\u041e\u0431\u043d\u043e\u0432\u043b\u044f\u0435\u043c \u043f\u0440\u043e\u0444\u0438\u043b\u0438 \u0438 \u043e\u0431\u043b\u0430\u043a\u043e..."

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p1, p0, Lher/mod/SettingsActivity$16;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/ModCloud;->fetchKnownPeersAsync(Landroid/content/Context;)V

    iget-object p1, p0, Lher/mod/SettingsActivity$16;->this$0:Lher/mod/SettingsActivity;

    new-instance v0, Lher/mod/SettingsActivity$16$1;

    invoke-direct {v0, p0}, Lher/mod/SettingsActivity$16$1;-><init>(Lher/mod/SettingsActivity$16;)V

    const/4 v1, 0x1

    invoke-static {p1, v1, v0}, Lher/mod/HerBadgesV3;->syncAllAsync(Landroid/content/Context;ZLjava/lang/Runnable;)V

    return-void
.end method
