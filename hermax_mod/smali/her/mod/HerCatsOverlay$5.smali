.class Lher/mod/HerCatsOverlay$5;
.super Ljava/lang/Object;
.source "HerCatsOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerCatsOverlay;->showQuickMenu(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$dlg:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerCatsOverlay$5;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerCatsOverlay$5;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lher/mod/HerCatsOverlay$5;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerCatsOverlay$5;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lher/mod/HerSceneFX;->isSnowEnabled(Landroid/content/Context;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "her_snow_enabled"

    invoke-static {p1, v1, v0}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    invoke-static {}, Lher/mod/HerSceneFX;->refreshAll()V

    iget-object p1, p0, Lher/mod/HerCatsOverlay$5;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
