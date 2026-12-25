.class Lher/mod/HerLayoutEditor$14;
.super Ljava/lang/Object;
.source "HerLayoutEditor.java"

# interfaces
.implements Lher/mod/HerSwitch$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerLayoutEditor;->show(Landroid/app/Activity;Ljava/lang/Runnable;)V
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

    iput-object p1, p0, Lher/mod/HerLayoutEditor$14;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Lher/mod/HerSwitch;Z)V
    .locals 1

    iget-object p1, p0, Lher/mod/HerLayoutEditor$14;->val$act:Landroid/app/Activity;

    const-string v0, "her_embers_enabled"

    invoke-static {p1, v0, p2}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    invoke-static {}, Lher/mod/HerLayoutEditor;->applyAll()V

    return-void
.end method
