.class Lher/mod/HerBadgesUI$14$1;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerBadgesUI$14;

.field final synthetic val$c:Ljava/lang/String;

.field final synthetic val$self:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lher/mod/HerBadgesUI$14;Ljava/lang/String;Ljava/lang/Runnable;)V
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

    iput-object p1, p0, Lher/mod/HerBadgesUI$14$1;->this$0:Lher/mod/HerBadgesUI$14;

    iput-object p2, p0, Lher/mod/HerBadgesUI$14$1;->val$c:Ljava/lang/String;

    iput-object p3, p0, Lher/mod/HerBadgesUI$14$1;->val$self:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$14$1;->this$0:Lher/mod/HerBadgesUI$14;

    iget-object p1, p1, Lher/mod/HerBadgesUI$14;->val$activeCat:[Ljava/lang/String;

    const/4 v0, 0x0

    iget-object v1, p0, Lher/mod/HerBadgesUI$14$1;->val$c:Ljava/lang/String;

    aput-object v1, p1, v0

    iget-object p1, p0, Lher/mod/HerBadgesUI$14$1;->val$self:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
