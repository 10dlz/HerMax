.class Lher/mod/HerAyuPro$12$1;
.super Ljava/lang/Object;
.source "HerAyuPro.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerAyuPro$12;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerAyuPro$12;


# direct methods
.method constructor <init>(Lher/mod/HerAyuPro$12;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerAyuPro$12$1;->this$0:Lher/mod/HerAyuPro$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 3

    iget-object p1, p0, Lher/mod/HerAyuPro$12$1;->this$0:Lher/mod/HerAyuPro$12;

    iget-object p1, p1, Lher/mod/HerAyuPro$12;->val$pb:Landroid/widget/ProgressBar;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object p1, p0, Lher/mod/HerAyuPro$12$1;->this$0:Lher/mod/HerAyuPro$12;

    iget-object p1, p1, Lher/mod/HerAyuPro$12;->val$icon:Landroid/widget/ImageView;

    new-instance v0, Lher/mod/HerShapes$GlyphDrawable;

    iget-object v1, p0, Lher/mod/HerAyuPro$12$1;->this$0:Lher/mod/HerAyuPro$12;

    iget-object v1, v1, Lher/mod/HerAyuPro$12;->val$theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->onPrimaryAccent:I

    const/16 v2, 0x14

    invoke-direct {v0, v2, v1}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-static {}, Lher/mod/HerAyuPro;->stopActiveVoice()V

    return-void
.end method
