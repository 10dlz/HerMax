.class Lher/mod/HerAyuPro$3;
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


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerAyuPro$3;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lher/mod/HerAyuPro$3;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lher/mod/HerAyuPro;->-$$Nest$smenforceVaultQuota(Landroid/content/Context;)V

    return-void
.end method
