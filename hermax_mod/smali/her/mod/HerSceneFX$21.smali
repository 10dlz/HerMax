.class Lher/mod/HerSceneFX$21;
.super Ljava/lang/Object;
.source "HerSceneFX.java"

# interfaces
.implements Lher/mod/HerSceneFX$OnVal;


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

    iput-object p1, p0, Lher/mod/HerSceneFX$21;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerSceneFX$21;->val$miniGlow:Lher/mod/HerSceneFX$ChatGlowView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVal(I)V
    .locals 2

    iget-object v0, p0, Lher/mod/HerSceneFX$21;->val$act:Landroid/app/Activity;

    add-int/lit8 p1, p1, 0x19

    const-string v1, "her_glow_height"

    invoke-static {v0, v1, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    iget-object p1, p0, Lher/mod/HerSceneFX$21;->val$miniGlow:Lher/mod/HerSceneFX$ChatGlowView;

    invoke-virtual {p1}, Lher/mod/HerSceneFX$ChatGlowView;->reloadConfig()V

    invoke-static {}, Lher/mod/HerSceneFX;->refreshAll()V

    return-void
.end method
