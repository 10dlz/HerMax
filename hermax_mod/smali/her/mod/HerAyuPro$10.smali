.class Lher/mod/HerAyuPro$10;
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
.field final synthetic val$playBadge:Landroid/widget/FrameLayout;

.field final synthetic val$vv:Landroid/widget/VideoView;


# direct methods
.method constructor <init>(Landroid/widget/VideoView;Landroid/widget/FrameLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerAyuPro$10;->val$vv:Landroid/widget/VideoView;

    iput-object p2, p0, Lher/mod/HerAyuPro$10;->val$playBadge:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerAyuPro$10;->val$vv:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerAyuPro$10;->val$vv:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->pause()V

    iget-object p1, p0, Lher/mod/HerAyuPro$10;->val$playBadge:Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lher/mod/HerAyuPro$10;->val$playBadge:Landroid/widget/FrameLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object p1, p0, Lher/mod/HerAyuPro$10;->val$vv:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->start()V

    :goto_0
    return-void
.end method
