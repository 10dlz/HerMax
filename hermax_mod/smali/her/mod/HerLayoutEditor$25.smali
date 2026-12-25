.class Lher/mod/HerLayoutEditor$25;
.super Ljava/lang/Object;
.source "HerLayoutEditor.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerLayoutEditor;->showDragOverlay(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$overlay:Landroid/widget/FrameLayout;

.field final synthetic val$root:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerLayoutEditor$25;->val$root:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lher/mod/HerLayoutEditor$25;->val$overlay:Landroid/widget/FrameLayout;

    iput-object p3, p0, Lher/mod/HerLayoutEditor$25;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lher/mod/HerLayoutEditor$25;->val$root:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lher/mod/HerLayoutEditor$25;->val$overlay:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerLayoutEditor$25;->val$act:Landroid/app/Activity;

    const-string v0, "\u0420\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0430"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
