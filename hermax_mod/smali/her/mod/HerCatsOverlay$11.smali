.class Lher/mod/HerCatsOverlay$11;
.super Ljava/lang/Object;
.source "HerCatsOverlay.java"

# interfaces
.implements Lher/mod/HerSwitch$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerCatsOverlay;->showCatsSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerCatsOverlay$11;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Lher/mod/HerSwitch;Z)V
    .locals 1

    iget-object p1, p0, Lher/mod/HerCatsOverlay$11;->val$act:Landroid/app/Activity;

    const-string v0, "her_ly_cat_lock"

    invoke-static {p1, v0, p2}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    invoke-static {}, Lher/mod/HerCatsOverlay;->refreshAll()V

    return-void
.end method
