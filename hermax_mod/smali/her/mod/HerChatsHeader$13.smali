.class Lher/mod/HerChatsHeader$13;
.super Ljava/lang/Object;
.source "HerChatsHeader.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerChatsHeader;->showUnreadPeekSheet(Landroid/app/Activity;Ljava/lang/Object;[Landroid/widget/TextView;[[Ljava/lang/String;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$chipViews:[Landroid/widget/TextView;

.field final synthetic val$defs:[[Ljava/lang/String;

.field final synthetic val$indicatorPill:Landroid/view/View;

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>([Landroid/widget/TextView;[[Ljava/lang/String;Lher/mod/HerTheme;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerChatsHeader$13;->val$chipViews:[Landroid/widget/TextView;

    iput-object p2, p0, Lher/mod/HerChatsHeader$13;->val$defs:[[Ljava/lang/String;

    iput-object p3, p0, Lher/mod/HerChatsHeader$13;->val$theme:Lher/mod/HerTheme;

    iput-object p4, p0, Lher/mod/HerChatsHeader$13;->val$indicatorPill:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    const-string p1, "unread"

    invoke-static {p1}, Lher/mod/HerChatsHeader;->-$$Nest$sfputactiveFilter(Ljava/lang/String;)V

    const/4 p1, 0x0

    move v0, p1

    :goto_0
    iget-object v1, p0, Lher/mod/HerChatsHeader$13;->val$chipViews:[Landroid/widget/TextView;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lher/mod/HerChatsHeader$13;->val$defs:[[Ljava/lang/String;

    aget-object v1, v1, v0

    aget-object v1, v1, p1

    invoke-static {}, Lher/mod/HerChatsHeader;->-$$Nest$sfgetactiveFilter()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    iget-object v2, p0, Lher/mod/HerChatsHeader$13;->val$chipViews:[Landroid/widget/TextView;

    aget-object v2, v2, v0

    iget-object v3, p0, Lher/mod/HerChatsHeader$13;->val$theme:Lher/mod/HerTheme;

    if-eqz v1, :cond_0

    iget v3, v3, Lher/mod/HerTheme;->onPrimaryAccent:I

    goto :goto_1

    :cond_0
    iget v3, v3, Lher/mod/HerTheme;->textSecondary:I

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, p0, Lher/mod/HerChatsHeader$13;->val$chipViews:[Landroid/widget/TextView;

    aget-object v2, v2, v0

    const-string v3, "sans-serif-medium"

    invoke-static {v3, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lher/mod/HerChatsHeader$13;->val$chipViews:[Landroid/widget/TextView;

    array-length p1, p1

    const/4 v0, 0x1

    if-le p1, v0, :cond_2

    iget-object p1, p0, Lher/mod/HerChatsHeader$13;->val$indicatorPill:Landroid/view/View;

    iget-object v1, p0, Lher/mod/HerChatsHeader$13;->val$chipViews:[Landroid/widget/TextView;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/widget/TextView;->getLeft()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lher/mod/HerChatsHeader$13;->val$chipViews:[Landroid/widget/TextView;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Landroid/widget/TextView;->getWidth()I

    move-result v2

    invoke-static {p1, v1, v2, v0}, Lher/mod/HerMotion;->animateIndicatorPill(Landroid/view/View;FIZ)V

    :cond_2
    invoke-static {}, Lher/mod/HerChatsHeader;->requestRefreshActiveList()V

    return-void
.end method
