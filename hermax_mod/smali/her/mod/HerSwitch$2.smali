.class Lher/mod/HerSwitch$2;
.super Ljava/lang/Object;
.source "HerSwitch.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerSwitch;-><init>(Landroid/content/Context;Lher/mod/HerTheme;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerSwitch;


# direct methods
.method constructor <init>(Lher/mod/HerSwitch;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerSwitch$2;->this$0:Lher/mod/HerSwitch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerSwitch$2;->this$0:Lher/mod/HerSwitch;

    iget-object v0, p0, Lher/mod/HerSwitch$2;->this$0:Lher/mod/HerSwitch;

    invoke-static {v0}, Lher/mod/HerSwitch;->access$400(Lher/mod/HerSwitch;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-virtual {p1, v0, v1}, Lher/mod/HerSwitch;->setChecked(ZZ)V

    iget-object p1, p0, Lher/mod/HerSwitch$2;->this$0:Lher/mod/HerSwitch;

    invoke-static {p1}, Lher/mod/HerSwitch;->access$500(Lher/mod/HerSwitch;)Lher/mod/HerSwitch$OnCheckedChangeListener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerSwitch$2;->this$0:Lher/mod/HerSwitch;

    invoke-static {p1}, Lher/mod/HerSwitch;->access$500(Lher/mod/HerSwitch;)Lher/mod/HerSwitch$OnCheckedChangeListener;

    move-result-object p1

    iget-object v0, p0, Lher/mod/HerSwitch$2;->this$0:Lher/mod/HerSwitch;

    iget-object v1, p0, Lher/mod/HerSwitch$2;->this$0:Lher/mod/HerSwitch;

    invoke-static {v1}, Lher/mod/HerSwitch;->access$400(Lher/mod/HerSwitch;)Z

    move-result v1

    invoke-interface {p1, v0, v1}, Lher/mod/HerSwitch$OnCheckedChangeListener;->onCheckedChanged(Lher/mod/HerSwitch;Z)V

    :cond_0
    return-void
.end method
