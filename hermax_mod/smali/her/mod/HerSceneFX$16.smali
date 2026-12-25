.class Lher/mod/HerSceneFX$16;
.super Ljava/lang/Object;
.source "HerSceneFX.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerSceneFX;->showGlowSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$col:I

.field final synthetic val$miniGlow:Lher/mod/HerSceneFX$ChatGlowView;


# direct methods
.method constructor <init>(Landroid/app/Activity;ILher/mod/HerSceneFX$ChatGlowView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerSceneFX$16;->val$act:Landroid/app/Activity;

    iput p2, p0, Lher/mod/HerSceneFX$16;->val$col:I

    iput-object p3, p0, Lher/mod/HerSceneFX$16;->val$miniGlow:Lher/mod/HerSceneFX$ChatGlowView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerSceneFX$16;->val$act:Landroid/app/Activity;

    const-string v0, "her_glow_color"

    iget v1, p0, Lher/mod/HerSceneFX$16;->val$col:I

    invoke-static {p1, v0, v1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    iget-object p1, p0, Lher/mod/HerSceneFX$16;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lher/mod/HerSceneFX;->getGlowMode(Landroid/content/Context;)I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lher/mod/HerSceneFX$16;->val$act:Landroid/app/Activity;

    const-string v0, "her_glow_mode"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_0
    iget-object p1, p0, Lher/mod/HerSceneFX$16;->val$miniGlow:Lher/mod/HerSceneFX$ChatGlowView;

    invoke-virtual {p1}, Lher/mod/HerSceneFX$ChatGlowView;->reloadConfig()V

    invoke-static {}, Lher/mod/HerSceneFX;->refreshAll()V

    return-void
.end method
