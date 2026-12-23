.class Lher/mod/HerSceneFX$8;
.super Ljava/lang/Object;
.source "HerSceneFX.java"

# interfaces
.implements Lher/mod/HerSwitch$OnCheckedChangeListener;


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

.field final synthetic val$miniGlow:Lher/mod/HerSceneFX$ChatGlowView;

.field final synthetic val$onChanged:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lher/mod/HerSceneFX$ChatGlowView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerSceneFX$8;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerSceneFX$8;->val$miniGlow:Lher/mod/HerSceneFX$ChatGlowView;

    iput-object p3, p0, Lher/mod/HerSceneFX$8;->val$onChanged:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Lher/mod/HerSwitch;Z)V
    .locals 1

    iget-object p1, p0, Lher/mod/HerSceneFX$8;->val$act:Landroid/app/Activity;

    const-string v0, "her_glow_enabled"

    invoke-static {p1, v0, p2}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    iget-object p1, p0, Lher/mod/HerSceneFX$8;->val$miniGlow:Lher/mod/HerSceneFX$ChatGlowView;

    invoke-virtual {p1}, Lher/mod/HerSceneFX$ChatGlowView;->reloadConfig()V

    invoke-static {}, Lher/mod/HerSceneFX;->refreshAll()V

    iget-object p1, p0, Lher/mod/HerSceneFX$8;->val$onChanged:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerSceneFX$8;->val$onChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
