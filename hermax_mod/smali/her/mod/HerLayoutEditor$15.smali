.class Lher/mod/HerLayoutEditor$15;
.super Ljava/lang/Object;
.source "HerLayoutEditor.java"

# interfaces
.implements Lher/mod/HerLayoutEditor$OnVal;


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

    iput-object p1, p0, Lher/mod/HerLayoutEditor$15;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVal(I)V
    .locals 2

    iget-object v0, p0, Lher/mod/HerLayoutEditor$15;->val$act:Landroid/app/Activity;

    add-int/lit8 p1, p1, 0x14

    const-string v1, "her_ly_embers_al"

    invoke-static {v0, v1, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {}, Lher/mod/HerLayoutEditor;->applyAll()V

    return-void
.end method
