.class Lher/mod/HerAyuPro$12;
.super Ljava/lang/Object;
.source "HerAyuPro.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerAyuPro;->buildVoicePlayerRow(Landroid/app/Activity;Lher/mod/HerTheme;Ljava/io/File;J)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$audioFile:Ljava/io/File;

.field final synthetic val$holder:[Landroid/media/MediaPlayer;

.field final synthetic val$icon:Landroid/widget/ImageView;

.field final synthetic val$pb:Landroid/widget/ProgressBar;

.field final synthetic val$theme:Lher/mod/HerTheme;

.field final synthetic val$ticker:Ljava/lang/Runnable;


# direct methods
.method constructor <init>([Landroid/media/MediaPlayer;Landroid/widget/ImageView;Lher/mod/HerTheme;Ljava/io/File;Landroid/widget/ProgressBar;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerAyuPro$12;->val$holder:[Landroid/media/MediaPlayer;

    iput-object p2, p0, Lher/mod/HerAyuPro$12;->val$icon:Landroid/widget/ImageView;

    iput-object p3, p0, Lher/mod/HerAyuPro$12;->val$theme:Lher/mod/HerTheme;

    iput-object p4, p0, Lher/mod/HerAyuPro$12;->val$audioFile:Ljava/io/File;

    iput-object p5, p0, Lher/mod/HerAyuPro$12;->val$pb:Landroid/widget/ProgressBar;

    iput-object p6, p0, Lher/mod/HerAyuPro$12;->val$ticker:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    :try_start_0
    iget-object p1, p0, Lher/mod/HerAyuPro$12;->val$holder:[Landroid/media/MediaPlayer;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-eqz p1, :cond_0

    invoke-static {}, Lher/mod/HerAyuPro;->-$$Nest$sfgetactiveVoicePlayer()Landroid/media/MediaPlayer;

    move-result-object p1

    iget-object v1, p0, Lher/mod/HerAyuPro$12;->val$holder:[Landroid/media/MediaPlayer;

    aget-object v1, v1, v0

    if-ne p1, v1, :cond_0

    iget-object p1, p0, Lher/mod/HerAyuPro$12;->val$holder:[Landroid/media/MediaPlayer;

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerAyuPro$12;->val$holder:[Landroid/media/MediaPlayer;

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->pause()V

    iget-object p1, p0, Lher/mod/HerAyuPro$12;->val$icon:Landroid/widget/ImageView;

    new-instance v0, Lher/mod/HerShapes$GlyphDrawable;

    iget-object v1, p0, Lher/mod/HerAyuPro$12;->val$theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->onPrimaryAccent:I

    const/16 v2, 0x14

    invoke-direct {v0, v2, v1}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_0
    invoke-static {}, Lher/mod/HerAyuPro;->stopActiveVoice()V

    new-instance p1, Landroid/media/MediaPlayer;

    invoke-direct {p1}, Landroid/media/MediaPlayer;-><init>()V

    iget-object v1, p0, Lher/mod/HerAyuPro$12;->val$audioFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V

    new-instance v1, Lher/mod/HerAyuPro$12$1;

    invoke-direct {v1, p0}, Lher/mod/HerAyuPro$12$1;-><init>(Lher/mod/HerAyuPro$12;)V

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v1, p0, Lher/mod/HerAyuPro$12;->val$holder:[Landroid/media/MediaPlayer;

    aput-object p1, v1, v0

    invoke-static {p1}, Lher/mod/HerAyuPro;->-$$Nest$sfputactiveVoicePlayer(Landroid/media/MediaPlayer;)V

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    iget-object p1, p0, Lher/mod/HerAyuPro$12;->val$icon:Landroid/widget/ImageView;

    new-instance v0, Lher/mod/HerShapes$GlyphDrawable;

    iget-object v1, p0, Lher/mod/HerAyuPro$12;->val$theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->onPrimaryAccent:I

    const/16 v2, 0x10

    invoke-direct {v0, v2, v1}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-static {}, Lher/mod/HerAyuPro;->-$$Nest$sfgetMAIN()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lher/mod/HerAyuPro$12;->val$ticker:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :goto_0
    nop

    return-void
.end method
