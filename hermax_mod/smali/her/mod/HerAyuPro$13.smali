.class Lher/mod/HerAyuPro$13;
.super Ljava/lang/Object;
.source "HerAyuPro.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerAyuPro;->saveVaultMetaAsync(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerAyuPro$13;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-class v0, Lher/mod/HerAyuPro;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lher/mod/HerAyuPro$13;->val$ctx:Landroid/content/Context;

    invoke-static {v1}, Lher/mod/HerAyuPro;->-$$Nest$smsaveVaultMetaLocked(Landroid/content/Context;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
