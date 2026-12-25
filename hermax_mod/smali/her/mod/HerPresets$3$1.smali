.class Lher/mod/HerPresets$3$1;
.super Ljava/lang/Object;
.source "HerPresets.java"

# interfaces
.implements Lher/mod/HerSheet$OnTextSubmitListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerPresets$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerPresets$3;


# direct methods
.method constructor <init>(Lher/mod/HerPresets$3;)V
    .locals 0

    iput-object p1, p0, Lher/mod/HerPresets$3$1;->this$0:Lher/mod/HerPresets$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSubmit(Landroid/app/Dialog;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lher/mod/HerPresets$3$1;->this$0:Lher/mod/HerPresets$3;

    iget-object v0, v0, Lher/mod/HerPresets$3;->val$act:Landroid/app/Activity;

    invoke-static {v0, p2}, Lher/mod/HerPresets;->importCode(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerPresets$3$1;->this$0:Lher/mod/HerPresets$3;

    iget-object p1, p1, Lher/mod/HerPresets$3;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerPresets$3$1;->this$0:Lher/mod/HerPresets$3;

    iget-object p1, p1, Lher/mod/HerPresets$3;->val$act:Landroid/app/Activity;

    const-string p2, "\u041d\u0430\u0431\u043e\u0440 \u0438\u043c\u043f\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u0430\u043d!"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p1, p0, Lher/mod/HerPresets$3$1;->this$0:Lher/mod/HerPresets$3;

    iget-object p1, p1, Lher/mod/HerPresets$3;->val$onChanged:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lher/mod/HerPresets$3$1;->this$0:Lher/mod/HerPresets$3;

    iget-object p1, p1, Lher/mod/HerPresets$3;->val$onChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lher/mod/HerPresets$3$1;->this$0:Lher/mod/HerPresets$3;

    iget-object p1, p1, Lher/mod/HerPresets$3;->val$act:Landroid/app/Activity;

    const-string p2, "\u041d\u0435\u0432\u0435\u0440\u043d\u044b\u0439 \u043a\u043e\u0434 HMX2"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_1
    :goto_0
    return-void
.end method
