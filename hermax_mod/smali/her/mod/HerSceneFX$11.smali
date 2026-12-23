.class Lher/mod/HerSceneFX$11;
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


# direct methods
.method constructor <init>(Landroid/app/Activity;Lher/mod/HerSceneFX$ChatGlowView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerSceneFX$11;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerSceneFX$11;->val$miniGlow:Lher/mod/HerSceneFX$ChatGlowView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Lher/mod/HerSwitch;Z)V
    .locals 1

    iget-object p1, p0, Lher/mod/HerSceneFX$11;->val$act:Landroid/app/Activity;

    const-string v0, "her_garland_multi"

    invoke-static {p1, v0, p2}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    iget-object p1, p0, Lher/mod/HerSceneFX$11;->val$miniGlow:Lher/mod/HerSceneFX$ChatGlowView;

    invoke-virtual {p1}, Lher/mod/HerSceneFX$ChatGlowView;->reloadConfig()V

    invoke-static {}, Lher/mod/HerSceneFX;->refreshAll()V

    return-void
.end method
