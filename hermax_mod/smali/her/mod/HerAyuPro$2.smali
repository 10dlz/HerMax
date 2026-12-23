.class Lher/mod/HerAyuPro$2;
.super Ljava/lang/Object;
.source "HerAyuPro.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerAyuPro;->extractAndSaveSingleAttach(Landroid/content/Context;Ljava/lang/Object;JJJJI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$dlUrl:Ljava/lang/String;

.field final synthetic val$dst:Ljava/io/File;

.field final synthetic val$item:Lher/mod/HerAyuPro$MediaVaultItem;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/io/File;Lher/mod/HerAyuPro$MediaVaultItem;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerAyuPro$2;->val$dlUrl:Ljava/lang/String;

    iput-object p2, p0, Lher/mod/HerAyuPro$2;->val$dst:Ljava/io/File;

    iput-object p3, p0, Lher/mod/HerAyuPro$2;->val$item:Lher/mod/HerAyuPro$MediaVaultItem;

    iput-object p4, p0, Lher/mod/HerAyuPro$2;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lher/mod/HerAyuPro$2;->val$dlUrl:Ljava/lang/String;

    iget-object v1, p0, Lher/mod/HerAyuPro$2;->val$dst:Ljava/io/File;

    invoke-static {v0, v1}, Lher/mod/HerAyuPro;->-$$Nest$smdownloadFile(Ljava/lang/String;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/HerAyuPro$2;->val$item:Lher/mod/HerAyuPro$MediaVaultItem;

    iget-object v1, p0, Lher/mod/HerAyuPro$2;->val$dst:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lher/mod/HerAyuPro$MediaVaultItem;->localFilePath:Ljava/lang/String;

    iget-object v0, p0, Lher/mod/HerAyuPro$2;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lher/mod/HerAyuPro;->-$$Nest$smenforceVaultQuota(Landroid/content/Context;)V

    iget-object v0, p0, Lher/mod/HerAyuPro$2;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lher/mod/HerAyuPro;->-$$Nest$smsaveVaultMetaLocked(Landroid/content/Context;)V

    :cond_0
    return-void
.end method
