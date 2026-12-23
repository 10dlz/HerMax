.class Lher/mod/HerAyuPro$7;
.super Ljava/lang/Object;
.source "HerAyuPro.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerAyuPro;->buildMediaVaultPreview(Landroid/app/Activity;Lher/mod/HerTheme;Lher/mod/HerAyuPro$MediaVaultItem;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$localFile:Ljava/io/File;

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lher/mod/HerTheme;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerAyuPro$7;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerAyuPro$7;->val$theme:Lher/mod/HerTheme;

    iput-object p3, p0, Lher/mod/HerAyuPro$7;->val$localFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerAyuPro$7;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerAyuPro$7;->val$theme:Lher/mod/HerTheme;

    iget-object v1, p0, Lher/mod/HerAyuPro$7;->val$localFile:Ljava/io/File;

    invoke-static {p1, v0, v1}, Lher/mod/HerAyuPro;->-$$Nest$smshowFullPhotoSheet(Landroid/app/Activity;Lher/mod/HerTheme;Ljava/io/File;)V

    return-void
.end method
