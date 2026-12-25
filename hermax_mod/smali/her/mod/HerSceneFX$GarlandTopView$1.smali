.class Lher/mod/HerSceneFX$GarlandTopView$1;
.super Ljava/lang/Object;
.source "HerSceneFX.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerSceneFX$GarlandTopView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerSceneFX$GarlandTopView;


# direct methods
.method constructor <init>(Lher/mod/HerSceneFX$GarlandTopView;)V
    .locals 0

    iput-object p1, p0, Lher/mod/HerSceneFX$GarlandTopView$1;->this$0:Lher/mod/HerSceneFX$GarlandTopView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView$1;->this$0:Lher/mod/HerSceneFX$GarlandTopView;

    invoke-static {v0}, Lher/mod/HerSceneFX$GarlandTopView;->-$$Nest$fgetdownBulb(Lher/mod/HerSceneFX$GarlandTopView;)I

    move-result v0

    if-ltz v0, :cond_1

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView$1;->this$0:Lher/mod/HerSceneFX$GarlandTopView;

    invoke-static {v0}, Lher/mod/HerSceneFX$GarlandTopView;->-$$Nest$fgetswiped(Lher/mod/HerSceneFX$GarlandTopView;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView$1;->this$0:Lher/mod/HerSceneFX$GarlandTopView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lher/mod/HerSceneFX$GarlandTopView;->-$$Nest$fputlongFired(Lher/mod/HerSceneFX$GarlandTopView;Z)V

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView$1;->this$0:Lher/mod/HerSceneFX$GarlandTopView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lher/mod/HerSceneFX$GarlandTopView;->performHapticFeedback(I)Z

    iget-object v0, p0, Lher/mod/HerSceneFX$GarlandTopView$1;->this$0:Lher/mod/HerSceneFX$GarlandTopView;

    invoke-virtual {v0}, Lher/mod/HerSceneFX$GarlandTopView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGarlandStyle(Landroid/content/Context;)I

    move-result v3

    add-int/2addr v3, v1

    invoke-static {}, Lher/mod/HerSceneFX;->-$$Nest$sfgetGARLAND_STYLE_NAMES()[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    rem-int/2addr v3, v1

    const-string v1, "her_garland_style"

    invoke-static {v0, v1, v3}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {}, Lher/mod/HerSceneFX;->refreshAll()V

    invoke-static {}, Lher/mod/HerSceneFX;->-$$Nest$sfgetGARLAND_STYLE_NAMES()[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0413\u0438\u0440\u043b\u044f\u043d\u0434\u0430: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method
