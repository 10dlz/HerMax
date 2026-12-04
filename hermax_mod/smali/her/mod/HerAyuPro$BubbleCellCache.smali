.class final Lher/mod/HerAyuPro$BubbleCellCache;
.super Ljava/lang/Object;
.source "HerAyuPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerAyuPro;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BubbleCellCache"
.end annotation


# instance fields
.field deleted:Z

.field edited:Z

.field lastTextHash:I

.field newlyLiveDeleted:Z

.field final pillFill:Landroid/graphics/Paint;

.field final pillRect:Landroid/graphics/RectF;

.field final pillStroke:Landroid/graphics/Paint;

.field final pillText:Landroid/graphics/Paint;


# direct methods
.method constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerAyuPro$BubbleCellCache;->pillFill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerAyuPro$BubbleCellCache;->pillStroke:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lher/mod/HerAyuPro$BubbleCellCache;->pillText:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lher/mod/HerAyuPro$BubbleCellCache;->pillRect:Landroid/graphics/RectF;

    iget-object v0, p0, Lher/mod/HerAyuPro$BubbleCellCache;->pillFill:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lher/mod/HerAyuPro$BubbleCellCache;->pillStroke:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lher/mod/HerAyuPro$BubbleCellCache;->pillText:Landroid/graphics/Paint;

    const-string v2, "sans-serif-medium"

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method
