.class Lher/mod/HerLayoutEditor$7;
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

    iput-object p1, p0, Lher/mod/HerLayoutEditor$7;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Lher/mod/HerSwitch;Z)V
    .locals 1

    iget-object p1, p0, Lher/mod/HerLayoutEditor$7;->val$act:Landroid/app/Activity;

    xor-int/lit8 p2, p2, 0x1

    const-string v0, "her_ly_island_dock"

    invoke-static {p1, v0, p2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {}, Lher/mod/HerLayoutEditor;->applyAll()V

    return-void
.end method
