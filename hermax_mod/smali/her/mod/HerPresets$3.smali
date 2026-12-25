.class Lher/mod/HerPresets$3;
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

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lher/mod/HerTheme;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerPresets$3;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerPresets$3;->val$theme:Lher/mod/HerTheme;

    iput-object p3, p0, Lher/mod/HerPresets$3;->val$dlg:Landroid/app/Dialog;

    iput-object p4, p0, Lher/mod/HerPresets$3;->val$onChanged:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    iget-object v0, p0, Lher/mod/HerPresets$3;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lher/mod/HerPresets$3;->val$theme:Lher/mod/HerTheme;

    new-instance v7, Lher/mod/HerPresets$3$1;

    invoke-direct {v7, p0}, Lher/mod/HerPresets$3$1;-><init>(Lher/mod/HerPresets$3;)V

    const-string v2, "\u0418\u043c\u043f\u043e\u0440\u0442 \u043d\u0430\u0431\u043e\u0440\u0430"

    const-string v3, "\u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u043a\u043e\u0434 HMX2:... \u0438\u0437 \u043a\u0430\u043d\u0430\u043b\u0430 \u0438\u043b\u0438 \u0447\u0430\u0442\u0430"

    const-string v4, "HMX2:..."

    const-string v5, ""

    const-string v6, "\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c"

    invoke-static/range {v0 .. v7}, Lher/mod/HerSheet;->showInputSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lher/mod/HerSheet$OnTextSubmitListener;)Landroid/app/Dialog;

    return-void
.end method
