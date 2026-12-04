.class Lher/mod/HerDialogs$14;
.super Ljava/lang/Object;
.source "HerDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerDialogs;->showPeerPreviewDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$playBtn:Landroid/widget/TextView;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerDialogs$14;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerDialogs$14;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lher/mod/HerDialogs$14;->val$playBtn:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lher/mod/HerDialogs$14;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerDialogs$14;->val$url:Ljava/lang/String;

    new-instance v1, Lher/mod/HerDialogs$14$1;

    invoke-direct {v1, p0}, Lher/mod/HerDialogs$14$1;-><init>(Lher/mod/HerDialogs$14;)V

    invoke-static {p1, v0, v1}, Lher/mod/ModMusicV2;->toggleStreamPreview(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
