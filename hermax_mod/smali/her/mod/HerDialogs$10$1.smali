.class Lher/mod/HerDialogs$10$1;
.super Ljava/lang/Object;
.source "HerDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerDialogs$10;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerDialogs$10;

.field final synthetic val$q:Ljava/lang/String;


# direct methods
.method constructor <init>(Lher/mod/HerDialogs$10;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iput-object p2, p0, Lher/mod/HerDialogs$10$1;->val$q:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lher/mod/HerDialogs$10$1;->val$q:Ljava/lang/String;

    invoke-static {v0}, Lher/mod/HerDialogs;->-$$Nest$smsearchItunesBlocking(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lher/mod/HerDialogs;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lher/mod/HerDialogs$10$1$1;

    invoke-direct {v2, p0, v0}, Lher/mod/HerDialogs$10$1$1;-><init>(Lher/mod/HerDialogs$10$1;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
