.class Lher/mod/ModUpdater$5$3;
.super Ljava/lang/Object;
.source "ModUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModUpdater$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/ModUpdater$5;


# direct methods
.method constructor <init>(Lher/mod/ModUpdater$5;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/ModUpdater$5$3;->this$0:Lher/mod/ModUpdater$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lher/mod/ModUpdater$5$3;->this$0:Lher/mod/ModUpdater$5;

    iget-object v0, v0, Lher/mod/ModUpdater$5;->val$statusTv:Landroid/widget/TextView;

    const-string v1, "\u041f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0430\u0435\u043c\u0441\u044f \u043d\u0430 \u0440\u0435\u0437\u0435\u0440\u0432\u043d\u043e\u0435 \u0437\u0435\u0440\u043a\u0430\u043b\u043e..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
