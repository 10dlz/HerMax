.class Lher/mod/ModFrames$3;
.super Landroid/view/View;
.source "ModFrames.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModFrames;->makeFramePreviewView(Landroid/content/Context;II)Landroid/widget/FrameLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$style:I


# direct methods
.method constructor <init>(Landroid/content/Context;ILandroid/content/Context;)V
    .locals 0

    .line 395
    iput p2, p0, Lher/mod/ModFrames$3;->val$style:I

    iput-object p3, p0, Lher/mod/ModFrames$3;->val$c:Landroid/content/Context;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 398
    iget v0, p0, Lher/mod/ModFrames$3;->val$style:I

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lher/mod/ModFrames$3;->getWidth()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lher/mod/ModFrames$3;->getHeight()I

    move-result v0

    if-lez v0, :cond_1

    .line 399
    iget v0, p0, Lher/mod/ModFrames$3;->val$style:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lher/mod/ModFrames$3;->val$c:Landroid/content/Context;

    invoke-static {v0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 400
    :goto_0
    iget-object v1, p0, Lher/mod/ModFrames$3;->val$c:Landroid/content/Context;

    invoke-virtual {p0}, Lher/mod/ModFrames$3;->getWidth()I

    move-result v2

    int-to-float v5, v2

    invoke-virtual {p0}, Lher/mod/ModFrames$3;->getHeight()I

    move-result v2

    int-to-float v6, v2

    iget v7, p0, Lher/mod/ModFrames$3;->val$style:I

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    move v9, v0

    invoke-static/range {v1 .. v9}, Lher/mod/ModFrames;->-$$Nest$smdrawFrameInternal(Landroid/content/Context;Landroid/graphics/Canvas;FFFFIZZ)V

    .line 401
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lher/mod/ModFrames$3;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 402
    const-wide/16 v0, 0x28

    invoke-virtual {p0, v0, v1}, Lher/mod/ModFrames$3;->postInvalidateDelayed(J)V

    .line 405
    :cond_1
    return-void
.end method
