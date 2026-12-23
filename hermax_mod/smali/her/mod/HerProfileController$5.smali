.class Lher/mod/HerProfileController$5;
.super Ljava/lang/Object;
.source "HerProfileController.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerProfileController;->buildSelfLocalGlassPill(Landroid/content/Context;Lher/mod/ModMusic$TrackItem;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$playIcon:Landroid/widget/ImageView;

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/ImageView;Lher/mod/HerTheme;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerProfileController$5;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lher/mod/HerProfileController$5;->val$playIcon:Landroid/widget/ImageView;

    iput-object p3, p0, Lher/mod/HerProfileController$5;->val$theme:Lher/mod/HerTheme;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    :try_start_0
    invoke-static {}, Lher/mod/ModMusicV2;->stopStream()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :goto_0
    iget-object p1, p0, Lher/mod/HerProfileController$5;->val$ctx:Landroid/content/Context;

    invoke-static {p1}, Lher/mod/ModMusic;->togglePlay(Landroid/content/Context;)Z

    move-result p1

    iget-object v0, p0, Lher/mod/HerProfileController$5;->val$playIcon:Landroid/widget/ImageView;

    new-instance v1, Lher/mod/HerShapes$GlyphDrawable;

    if-eqz p1, :cond_0

    const/16 p1, 0x10

    goto :goto_1

    :cond_0
    const/16 p1, 0x14

    :goto_1
    iget-object v2, p0, Lher/mod/HerProfileController$5;->val$theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-direct {v1, p1, v2}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
