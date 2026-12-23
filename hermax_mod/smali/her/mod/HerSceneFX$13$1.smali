.class Lher/mod/HerSceneFX$13$1;
.super Ljava/lang/Object;
.source "HerSceneFX.java"

# interfaces
.implements Lher/mod/HerSheet$OnTextSubmitListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerSceneFX$13;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerSceneFX$13;


# direct methods
.method constructor <init>(Lher/mod/HerSceneFX$13;)V
    .locals 0

    iput-object p1, p0, Lher/mod/HerSceneFX$13$1;->this$0:Lher/mod/HerSceneFX$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSubmit(Landroid/app/Dialog;Ljava/lang/String;)V
    .locals 2

    const-string v0, "#"

    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_0
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    const/high16 v0, -0x1000000

    or-int/2addr p2, v0

    iget-object v0, p0, Lher/mod/HerSceneFX$13$1;->this$0:Lher/mod/HerSceneFX$13;

    iget-object v0, v0, Lher/mod/HerSceneFX$13;->val$act:Landroid/app/Activity;

    const-string v1, "her_glow_color"

    invoke-static {v0, v1, p2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    iget-object p2, p0, Lher/mod/HerSceneFX$13$1;->this$0:Lher/mod/HerSceneFX$13;

    iget-object p2, p2, Lher/mod/HerSceneFX$13;->val$act:Landroid/app/Activity;

    invoke-static {p2}, Lher/mod/HerSceneFX;->getGlowMode(Landroid/content/Context;)I

    move-result p2

    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    iget-object p2, p0, Lher/mod/HerSceneFX$13$1;->this$0:Lher/mod/HerSceneFX$13;

    iget-object p2, p2, Lher/mod/HerSceneFX$13;->val$act:Landroid/app/Activity;

    const-string v0, "her_glow_mode"

    const/4 v1, 0x1

    invoke-static {p2, v0, v1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_1
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerSceneFX$13$1;->this$0:Lher/mod/HerSceneFX$13;

    iget-object p1, p1, Lher/mod/HerSceneFX$13;->val$miniGlow:Lher/mod/HerSceneFX$ChatGlowView;

    invoke-virtual {p1}, Lher/mod/HerSceneFX$ChatGlowView;->reloadConfig()V

    invoke-static {}, Lher/mod/HerSceneFX;->refreshAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    iget-object p1, p0, Lher/mod/HerSceneFX$13$1;->this$0:Lher/mod/HerSceneFX$13;

    iget-object p1, p1, Lher/mod/HerSceneFX$13;->val$act:Landroid/app/Activity;

    const-string p2, "\u041d\u0435\u0432\u0435\u0440\u043d\u044b\u0439 HEX-\u0446\u0432\u0435\u0442"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
