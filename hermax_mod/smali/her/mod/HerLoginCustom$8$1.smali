.class Lher/mod/HerLoginCustom$8$1;
.super Ljava/lang/Object;
.source "HerLoginCustom.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerLoginCustom$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerLoginCustom$8;


# direct methods
.method constructor <init>(Lher/mod/HerLoginCustom$8;)V
    .locals 0

    iput-object p1, p0, Lher/mod/HerLoginCustom$8$1;->this$0:Lher/mod/HerLoginCustom$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lher/mod/HerLoginCustom$8$1;->this$0:Lher/mod/HerLoginCustom$8;

    iget-object v0, v0, Lher/mod/HerLoginCustom$8;->val$host:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lher/mod/HerLoginCustom$8$1;->this$0:Lher/mod/HerLoginCustom$8;

    iget-object v1, v1, Lher/mod/HerLoginCustom$8;->val$act:Landroid/app/Activity;

    iget-object v2, p0, Lher/mod/HerLoginCustom$8$1;->this$0:Lher/mod/HerLoginCustom$8;

    iget-object v2, v2, Lher/mod/HerLoginCustom$8;->val$host:Landroid/widget/FrameLayout;

    const v3, 0x7f6100e2

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-static {v0, v1, v2}, Lher/mod/HerLoginCustom;->-$$Nest$smmountChromeBar(Landroid/widget/FrameLayout;Landroid/app/Activity;Z)V

    return-void
.end method
