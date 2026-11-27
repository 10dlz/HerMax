.class Lher/mod/ModCat$1;
.super Ljava/lang/Object;
.source "ModCat.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$taps:[I


# direct methods
.method constructor <init>(Landroid/app/Activity;[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModCat$1;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/ModCat$1;->val$taps:[I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lher/mod/ModCat$1;->val$taps:[I

    const/4 v0, 0x0

    aget v1, p1, v0

    add-int/lit8 v1, v1, 0x1

    aput v1, p1, v0

    const/4 v2, 0x5

    if-lt v1, v2, :cond_0

    aput v0, p1, v0

    iget-object p1, p0, Lher/mod/ModCat$1;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lher/mod/ModCat;->showEasterEgg(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method
