.class Lher/mod/ModGlass$DockController$1;
.super Ljava/lang/Object;
.source "ModGlass.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModGlass$DockController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/ModGlass$DockController;


# direct methods
.method constructor <init>(Lher/mod/ModGlass$DockController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/ModGlass$DockController$1;->this$0:Lher/mod/ModGlass$DockController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lher/mod/ModGlass$DockController$1;->this$0:Lher/mod/ModGlass$DockController;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lher/mod/ModGlass$DockController;->animScheduled:Z

    iget-object v0, p0, Lher/mod/ModGlass$DockController$1;->this$0:Lher/mod/ModGlass$DockController;

    invoke-static {v0}, Lher/mod/ModGlass$DockController;->access$000(Lher/mod/ModGlass$DockController;)V

    return-void
.end method
