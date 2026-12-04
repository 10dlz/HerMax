.class Lher/mod/HerBadgesUI$17$1;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerBadgesUI$17;

.field final synthetic val$idx:I

.field final synthetic val$self:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lher/mod/HerBadgesUI$17;ILjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$17$1;->this$0:Lher/mod/HerBadgesUI$17;

    iput p2, p0, Lher/mod/HerBadgesUI$17$1;->val$idx:I

    iput-object p3, p0, Lher/mod/HerBadgesUI$17$1;->val$self:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$17$1;->this$0:Lher/mod/HerBadgesUI$17;

    iget-object p1, p1, Lher/mod/HerBadgesUI$17;->val$selIdx:[I

    const/4 v0, 0x0

    iget v1, p0, Lher/mod/HerBadgesUI$17$1;->val$idx:I

    aput v1, p1, v0

    iget-object p1, p0, Lher/mod/HerBadgesUI$17$1;->val$self:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
