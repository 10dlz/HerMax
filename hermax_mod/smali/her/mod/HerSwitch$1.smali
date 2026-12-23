.class Lher/mod/HerSwitch$1;
.super Ljava/lang/Object;
.source "HerSwitch.java"

# interfaces
.implements Lher/mod/HerMotion$SpringUpdateListener;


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

    iput-object p1, p0, Lher/mod/HerSwitch$1;->this$0:Lher/mod/HerSwitch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSpringUpdate(FF)V
    .locals 0

    iget-object p1, p0, Lher/mod/HerSwitch$1;->this$0:Lher/mod/HerSwitch;

    iget-object p2, p0, Lher/mod/HerSwitch$1;->this$0:Lher/mod/HerSwitch;

    invoke-static {p2}, Lher/mod/HerSwitch;->-$$Nest$fgetprogressSpring(Lher/mod/HerSwitch;)Lher/mod/HerMotion$Spring;

    move-result-object p2

    invoke-virtual {p2}, Lher/mod/HerMotion$Spring;->getValue()F

    move-result p2

    invoke-static {p1, p2}, Lher/mod/HerSwitch;->-$$Nest$fputprogress(Lher/mod/HerSwitch;F)V

    iget-object p1, p0, Lher/mod/HerSwitch$1;->this$0:Lher/mod/HerSwitch;

    iget-object p2, p0, Lher/mod/HerSwitch$1;->this$0:Lher/mod/HerSwitch;

    invoke-static {p2}, Lher/mod/HerSwitch;->-$$Nest$fgetsquishSpring(Lher/mod/HerSwitch;)Lher/mod/HerMotion$Spring;

    move-result-object p2

    invoke-virtual {p2}, Lher/mod/HerMotion$Spring;->getValue()F

    move-result p2

    invoke-static {p1, p2}, Lher/mod/HerSwitch;->-$$Nest$fputsquish(Lher/mod/HerSwitch;F)V

    iget-object p1, p0, Lher/mod/HerSwitch$1;->this$0:Lher/mod/HerSwitch;

    invoke-virtual {p1}, Lher/mod/HerSwitch;->invalidate()V

    return-void
.end method
