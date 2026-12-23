.class Lher/mod/HerLoginCustom$5;
.super Ljava/lang/Object;
.source "HerLoginCustom.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerLoginCustom;->showLoginCustomSheet(Landroid/app/Activity;Landroid/widget/FrameLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$host:Landroid/widget/FrameLayout;

.field final synthetic val$pid:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Landroid/app/Dialog;Landroid/widget/FrameLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerLoginCustom$5;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerLoginCustom$5;->val$pid:Ljava/lang/String;

    iput-object p3, p0, Lher/mod/HerLoginCustom$5;->val$dlg:Landroid/app/Dialog;

    iput-object p4, p0, Lher/mod/HerLoginCustom$5;->val$host:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lher/mod/HerLoginCustom$5;->val$act:Landroid/app/Activity;

    const-string v0, "theme_polarity"

    iget-object v1, p0, Lher/mod/HerLoginCustom$5;->val$pid:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lher/mod/ModTheme;->invalidateThemeCache()V

    iget-object p1, p0, Lher/mod/HerLoginCustom$5;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lher/mod/ModTheme;->notifyAppThemeRefresh(Landroid/content/Context;)V

    iget-object p1, p0, Lher/mod/HerLoginCustom$5;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerLoginCustom$5;->val$host:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lher/mod/HerLoginCustom$5;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lher/mod/HerLoginCustom$5;->val$host:Landroid/widget/FrameLayout;

    const v2, 0x7f6100e2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {p1, v0, v1}, Lher/mod/HerLoginCustom;->-$$Nest$smmountChromeBar(Landroid/widget/FrameLayout;Landroid/app/Activity;Z)V

    return-void
.end method
