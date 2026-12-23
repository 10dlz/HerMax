.class Lher/mod/HerLoginCustom$2;
.super Ljava/lang/Object;
.source "HerLoginCustom.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerLoginCustom;->mountChromeBar(Landroid/widget/FrameLayout;Landroid/app/Activity;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$host:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/FrameLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerLoginCustom$2;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerLoginCustom$2;->val$host:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerLoginCustom$2;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerLoginCustom$2;->val$host:Landroid/widget/FrameLayout;

    invoke-static {p1, v0}, Lher/mod/HerLoginCustom;->-$$Nest$smshowLoginCustomSheet(Landroid/app/Activity;Landroid/widget/FrameLayout;)V

    return-void
.end method
