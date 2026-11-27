.class Lher/mod/ModCat$2;
.super Ljava/lang/Object;
.source "ModCat.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModCat$2;->val$act:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 0

    iget-object p1, p0, Lher/mod/ModCat$2;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lher/mod/ModCat;->showEasterEgg(Landroid/app/Activity;)V

    const/4 p1, 0x1

    return p1
.end method
