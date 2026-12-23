.class Lher/mod/HerSceneFX$5;
.super Ljava/lang/Object;
.source "HerSceneFX.java"

# interfaces
.implements Lher/mod/HerSheet$OnPickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerSceneFX;->showSnowSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$crystalUnlocked:Z


# direct methods
.method constructor <init>(ZLandroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-boolean p1, p0, Lher/mod/HerSceneFX$5;->val$crystalUnlocked:Z

    iput-object p2, p0, Lher/mod/HerSceneFX$5;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .locals 2

    if-lez p1, :cond_0

    iget-boolean v0, p0, Lher/mod/HerSceneFX$5;->val$crystalUnlocked:Z

    if-nez v0, :cond_0

    iget-object p1, p0, Lher/mod/HerSceneFX$5;->val$act:Landroid/app/Activity;

    const-string v0, "\u041a\u0440\u0438\u0441\u0442\u0430\u043b\u043b\u044b \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u044e\u0442\u0441\u044f \u0441\u043e \u0437\u043d\u0430\u0447\u043a\u043e\u043c \u0411\u0435\u0442\u0430, \u0411\u0430\u0433-\u0445\u0430\u043d\u0442\u0435\u0440, \u0414\u0438\u0437\u0430\u0439\u043d\u0435\u0440 \u0438\u043b\u0438 \u041b\u0435\u0433\u0435\u043d\u0434\u0430"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    iget-object v0, p0, Lher/mod/HerSceneFX$5;->val$act:Landroid/app/Activity;

    const-string v1, "her_snow_style"

    invoke-static {v0, v1, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {}, Lher/mod/HerSceneFX;->refreshAll()V

    return-void
.end method
