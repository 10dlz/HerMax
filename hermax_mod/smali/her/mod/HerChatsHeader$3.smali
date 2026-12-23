.class Lher/mod/HerChatsHeader$3;
.super Ljava/lang/Object;
.source "HerChatsHeader.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerChatsHeader;->mountFilterStrip(Ljava/lang/Object;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$chipViews:[Landroid/widget/TextView;

.field final synthetic val$defs:[[Ljava/lang/String;

.field final synthetic val$indicatorPill:Landroid/view/View;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(Ljava/lang/String;[Landroid/widget/TextView;[[Ljava/lang/String;Lher/mod/HerTheme;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerChatsHeader$3;->val$key:Ljava/lang/String;

    iput-object p2, p0, Lher/mod/HerChatsHeader$3;->val$chipViews:[Landroid/widget/TextView;

    iput-object p3, p0, Lher/mod/HerChatsHeader$3;->val$defs:[[Ljava/lang/String;

    iput-object p4, p0, Lher/mod/HerChatsHeader$3;->val$theme:Lher/mod/HerTheme;

    iput-object p5, p0, Lher/mod/HerChatsHeader$3;->val$indicatorPill:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    iget-object v0, p0, Lher/mod/HerChatsHeader$3;->val$key:Ljava/lang/String;

    invoke-static {}, Lher/mod/HerChatsHeader;->-$$Nest$sfgetactiveFilter()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object v0, p0, Lher/mod/HerChatsHeader$3;->val$key:Ljava/lang/String;

    invoke-static {v0}, Lher/mod/HerChatsHeader;->-$$Nest$sfputactiveFilter(Ljava/lang/String;)V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lher/mod/HerChatsHeader$3;->val$chipViews:[Landroid/widget/TextView;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    iget-object v2, p0, Lher/mod/HerChatsHeader$3;->val$defs:[[Ljava/lang/String;

    aget-object v2, v2, v1

    aget-object v2, v2, v0

    invoke-static {}, Lher/mod/HerChatsHeader;->-$$Nest$sfgetactiveFilter()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iget-object v3, p0, Lher/mod/HerChatsHeader$3;->val$chipViews:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    iget-object v4, p0, Lher/mod/HerChatsHeader$3;->val$theme:Lher/mod/HerTheme;

    if-eqz v2, :cond_1

    iget v4, v4, Lher/mod/HerTheme;->onPrimaryAccent:I

    goto :goto_1

    :cond_1
    iget v4, v4, Lher/mod/HerTheme;->textSecondary:I

    :goto_1
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v3, p0, Lher/mod/HerChatsHeader$3;->val$chipViews:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    const-string v4, "sans-serif-medium"

    invoke-static {v4, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lher/mod/HerChatsHeader$3;->val$indicatorPill:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    const/4 v2, 0x1

    invoke-static {v0, v1, p1, v2}, Lher/mod/HerMotion;->animateIndicatorPill(Landroid/view/View;FIZ)V

    invoke-static {}, Lher/mod/HerChatsHeader;->requestRefreshActiveList()V

    return-void
.end method
