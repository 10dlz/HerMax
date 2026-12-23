.class Lher/mod/HerAddonsStore$4;
.super Ljava/lang/Object;
.source "HerAddonsStore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerAddonsStore;->installAddon(Landroid/app/Activity;Lher/mod/HerAddonsStore$AddonEntry;Landroid/widget/TextView;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$item:Lher/mod/HerAddonsStore$AddonEntry;

.field final synthetic val$onApplied:Ljava/lang/Runnable;

.field final synthetic val$statusBtn:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lher/mod/HerAddonsStore$AddonEntry;Landroid/app/Activity;Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerAddonsStore$4;->val$item:Lher/mod/HerAddonsStore$AddonEntry;

    iput-object p2, p0, Lher/mod/HerAddonsStore$4;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lher/mod/HerAddonsStore$4;->val$statusBtn:Landroid/widget/TextView;

    iput-object p4, p0, Lher/mod/HerAddonsStore$4;->val$onApplied:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lher/mod/HerAddonsStore$4;->val$item:Lher/mod/HerAddonsStore$AddonEntry;

    iget-object v0, v0, Lher/mod/HerAddonsStore$AddonEntry;->payload:Ljava/lang/String;

    invoke-static {v0}, Lher/mod/HerAddonsStore;->-$$Nest$smdownloadBytes(Ljava/lang/String;)[B

    move-result-object v0

    nop

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    array-length v2, v0

    const/16 v3, 0x400

    if-le v2, v3, :cond_0

    iget-object v2, p0, Lher/mod/HerAddonsStore$4;->val$act:Landroid/app/Activity;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v2, v3, v1}, Lher/mod/ModFonts;->importFontFromStream(Landroid/content/Context;Ljava/io/InputStream;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lher/mod/ModFonts;->invalidateCache()V

    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    :cond_0
    nop

    invoke-static {}, Lher/mod/HerAddonsStore;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lher/mod/HerAddonsStore$4$1;

    invoke-direct {v2, p0, v1}, Lher/mod/HerAddonsStore$4$1;-><init>(Lher/mod/HerAddonsStore$4;Z)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
