.class Lher/mod/HerProfileController$2;
.super Ljava/lang/Object;
.source "HerProfileController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerProfileController;->buildSelfStreamGlassPill(Landroid/content/Context;Lher/mod/ModMusic$TrackItem;Ljava/lang/String;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$playIcon:Landroid/widget/ImageView;

.field final synthetic val$previewUrl:Ljava/lang/String;

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/widget/ImageView;Lher/mod/HerTheme;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerProfileController$2;->val$previewUrl:Ljava/lang/String;

    iput-object p2, p0, Lher/mod/HerProfileController$2;->val$playIcon:Landroid/widget/ImageView;

    iput-object p3, p0, Lher/mod/HerProfileController$2;->val$theme:Lher/mod/HerTheme;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lher/mod/HerProfileController$2;->val$previewUrl:Ljava/lang/String;

    invoke-static {v0}, Lher/mod/ModMusicV2;->isStreamingUrl(Ljava/lang/String;)Z

    move-result v0

    iget-object v1, p0, Lher/mod/HerProfileController$2;->val$playIcon:Landroid/widget/ImageView;

    new-instance v2, Lher/mod/HerShapes$GlyphDrawable;

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    goto :goto_0

    :cond_0
    const/16 v0, 0x14

    :goto_0
    iget-object v3, p0, Lher/mod/HerProfileController$2;->val$theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-direct {v2, v0, v3}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
