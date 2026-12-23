.class Lher/mod/HerWallpaper$2;
.super Ljava/lang/Object;
.source "HerWallpaper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerWallpaper;->attachToChatScreen(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$root:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Landroid/view/ViewGroup;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerWallpaper$2;->val$root:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lher/mod/HerWallpaper$2;->val$root:Landroid/view/ViewGroup;

    invoke-static {v0}, Lher/mod/HerWallpaper;->-$$Nest$smsyncOnRoot(Landroid/view/ViewGroup;)V

    return-void
.end method
