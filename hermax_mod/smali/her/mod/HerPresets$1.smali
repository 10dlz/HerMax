.class Lher/mod/HerPresets$1;
.super Ljava/lang/Object;
.source "HerPresets.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerPresets;->showSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$onChanged:Ljava/lang/Runnable;

.field final synthetic val$p:Lher/mod/HerPresets$Preset;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lher/mod/HerPresets$Preset;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerPresets$1;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerPresets$1;->val$p:Lher/mod/HerPresets$Preset;

    iput-object p3, p0, Lher/mod/HerPresets$1;->val$dlg:Landroid/app/Dialog;

    iput-object p4, p0, Lher/mod/HerPresets$1;->val$onChanged:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerPresets$1;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerPresets$1;->val$p:Lher/mod/HerPresets$Preset;

    invoke-static {p1, v0}, Lher/mod/HerPresets;->-$$Nest$smapplyPreset(Landroid/content/Context;Lher/mod/HerPresets$Preset;)V

    iget-object p1, p0, Lher/mod/HerPresets$1;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerPresets$1;->val$p:Lher/mod/HerPresets$Preset;

    iget-object v0, v0, Lher/mod/HerPresets$Preset;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041d\u0430\u0431\u043e\u0440 \u00ab"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00bb \u043f\u0440\u0438\u043c\u0435\u043d\u0451\u043d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p1, p0, Lher/mod/HerPresets$1;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerPresets$1;->val$onChanged:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerPresets$1;->val$onChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
