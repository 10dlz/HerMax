.class final Lher/mod/HerExpressiveLoader$LoaderView;
.super Landroid/view/View;
.source "HerExpressiveLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerExpressiveLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LoaderView"
.end annotation


# instance fields
.field private final drawable:Lher/mod/HerExpressiveLoader$MorphDrawable;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-static {p1}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object p1

    new-instance v0, Lher/mod/HerExpressiveLoader$MorphDrawable;

    iget v1, p1, Lher/mod/HerTheme;->primaryAccent:I

    iget p1, p1, Lher/mod/HerTheme;->primaryContainer:I

    invoke-direct {v0, v1, p1, p2}, Lher/mod/HerExpressiveLoader$MorphDrawable;-><init>(III)V

    iput-object v0, p0, Lher/mod/HerExpressiveLoader$LoaderView;->drawable:Lher/mod/HerExpressiveLoader$MorphDrawable;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    iget-object v0, p0, Lher/mod/HerExpressiveLoader$LoaderView;->drawable:Lher/mod/HerExpressiveLoader$MorphDrawable;

    invoke-virtual {p0}, Lher/mod/HerExpressiveLoader$LoaderView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lher/mod/HerExpressiveLoader$LoaderView;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Lher/mod/HerExpressiveLoader$MorphDrawable;->setBounds(IIII)V

    iget-object v0, p0, Lher/mod/HerExpressiveLoader$LoaderView;->drawable:Lher/mod/HerExpressiveLoader$MorphDrawable;

    invoke-virtual {v0, p1}, Lher/mod/HerExpressiveLoader$MorphDrawable;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lher/mod/HerExpressiveLoader$LoaderView;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lher/mod/HerExpressiveLoader$LoaderView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lher/mod/HerExpressiveLoader$LoaderView;->postInvalidateOnAnimation()V

    :cond_0
    return-void
.end method
