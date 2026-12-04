.class Lher/mod/HerDialogs$14$1;
.super Ljava/lang/Object;
.source "HerDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerDialogs$14;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerDialogs$14;


# direct methods
.method constructor <init>(Lher/mod/HerDialogs$14;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerDialogs$14$1;->this$0:Lher/mod/HerDialogs$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lher/mod/HerDialogs$14$1;->this$0:Lher/mod/HerDialogs$14;

    iget-object v0, v0, Lher/mod/HerDialogs$14;->val$playBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lher/mod/HerDialogs$14$1;->this$0:Lher/mod/HerDialogs$14;

    iget-object v1, v1, Lher/mod/HerDialogs$14;->val$url:Ljava/lang/String;

    invoke-static {v1}, Lher/mod/ModMusicV2;->isStreamingUrl(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u041f\u0430\u0443\u0437\u0430 \u043f\u0440\u0435\u0432\u044c\u044e"

    goto :goto_0

    :cond_0
    const-string v1, "\u0421\u043b\u0443\u0448\u0430\u0442\u044c \u043f\u0440\u0435\u0432\u044c\u044e (30 \u0441\u0435\u043a)"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
