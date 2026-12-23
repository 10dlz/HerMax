.class Lher/mod/HerWallpaper$13;
.super Ljava/lang/Object;
.source "HerWallpaper.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerWallpaper;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IILjava/lang/String;Lher/mod/HerWallpaper$OnVal;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lher/mod/HerWallpaper$OnVal;

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$offset:I

.field final synthetic val$suffix:Ljava/lang/String;

.field final synthetic val$tv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Ljava/lang/String;ILjava/lang/String;Lher/mod/HerWallpaper$OnVal;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerWallpaper$13;->val$tv:Landroid/widget/TextView;

    iput-object p2, p0, Lher/mod/HerWallpaper$13;->val$label:Ljava/lang/String;

    iput p3, p0, Lher/mod/HerWallpaper$13;->val$offset:I

    iput-object p4, p0, Lher/mod/HerWallpaper$13;->val$suffix:Ljava/lang/String;

    iput-object p5, p0, Lher/mod/HerWallpaper$13;->val$cb:Lher/mod/HerWallpaper$OnVal;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4

    iget-object p1, p0, Lher/mod/HerWallpaper$13;->val$tv:Landroid/widget/TextView;

    iget-object v0, p0, Lher/mod/HerWallpaper$13;->val$label:Ljava/lang/String;

    iget v1, p0, Lher/mod/HerWallpaper$13;->val$offset:I

    add-int/2addr v1, p2

    iget-object v2, p0, Lher/mod/HerWallpaper$13;->val$suffix:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ": "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_0

    iget-object p1, p0, Lher/mod/HerWallpaper$13;->val$cb:Lher/mod/HerWallpaper$OnVal;

    invoke-interface {p1, p2}, Lher/mod/HerWallpaper$OnVal;->onVal(I)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
