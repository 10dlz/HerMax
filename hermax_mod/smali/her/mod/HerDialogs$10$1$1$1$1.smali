.class Lher/mod/HerDialogs$10$1$1$1$1;
.super Ljava/lang/Object;
.source "HerDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerDialogs$10$1$1$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lher/mod/HerDialogs$10$1$1$1;


# direct methods
.method constructor <init>(Lher/mod/HerDialogs$10$1$1$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerDialogs$10$1$1$1$1;->this$3:Lher/mod/HerDialogs$10$1$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lher/mod/HerDialogs$10$1$1$1$1;->this$3:Lher/mod/HerDialogs$10$1$1$1;

    iget-object v0, v0, Lher/mod/HerDialogs$10$1$1$1;->val$playIv:Landroid/widget/ImageView;

    new-instance v1, Lher/mod/HerShapes$GlyphDrawable;

    iget-object v2, p0, Lher/mod/HerDialogs$10$1$1$1$1;->this$3:Lher/mod/HerDialogs$10$1$1$1;

    iget-object v2, v2, Lher/mod/HerDialogs$10$1$1$1;->val$previewUrl:Ljava/lang/String;

    invoke-static {v2}, Lher/mod/ModMusicV2;->isStreamingUrl(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x10

    goto :goto_0

    :cond_0
    const/16 v2, 0x14

    :goto_0
    iget-object v3, p0, Lher/mod/HerDialogs$10$1$1$1$1;->this$3:Lher/mod/HerDialogs$10$1$1$1;

    iget-object v3, v3, Lher/mod/HerDialogs$10$1$1$1;->this$2:Lher/mod/HerDialogs$10$1$1;

    iget-object v3, v3, Lher/mod/HerDialogs$10$1$1;->this$1:Lher/mod/HerDialogs$10$1;

    iget-object v3, v3, Lher/mod/HerDialogs$10$1;->this$0:Lher/mod/HerDialogs$10;

    iget-object v3, v3, Lher/mod/HerDialogs$10;->val$theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->primaryAccent:I

    invoke-direct {v1, v2, v3}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
