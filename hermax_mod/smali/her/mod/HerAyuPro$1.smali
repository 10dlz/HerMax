.class Lher/mod/HerAyuPro$1;
.super Ljava/lang/Object;
.source "HerAyuPro.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerAyuPro;->onBeforeMessagesDeleted(JLjava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    invoke-static {}, Lher/mod/HerAyuPro;->-$$Nest$smrefreshVisibleChatCells()V

    return-void
.end method
