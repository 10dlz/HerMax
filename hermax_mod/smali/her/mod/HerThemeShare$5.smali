.class Lher/mod/HerThemeShare$5;
.super Ljava/lang/Object;
.source "HerThemeShare.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerThemeShare;->showImportThemeSheet(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$data:Lorg/json/JSONObject;

.field final synthetic val$dlg:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lorg/json/JSONObject;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerThemeShare$5;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerThemeShare$5;->val$data:Lorg/json/JSONObject;

    iput-object p3, p0, Lher/mod/HerThemeShare$5;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lher/mod/HerThemeShare$5;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerThemeShare$5;->val$data:Lorg/json/JSONObject;

    invoke-static {p1, v0}, Lher/mod/HerThemeShare;->applyDecodedStyle(Landroid/content/Context;Lorg/json/JSONObject;)V

    iget-object p1, p0, Lher/mod/HerThemeShare$5;->val$act:Landroid/app/Activity;

    const-string v0, "\u0421\u0442\u0438\u043b\u044c \u043f\u0440\u0438\u043c\u0435\u043d\u0451\u043d!"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p1, p0, Lher/mod/HerThemeShare$5;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerThemeShare$5;->val$act:Landroid/app/Activity;

    instance-of p1, p1, Lher/mod/SettingsActivity;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerThemeShare$5;->val$act:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->recreate()V

    :cond_0
    return-void
.end method
