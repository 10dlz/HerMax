.class Lher/mod/HerChatsHeader$4;
.super Ljava/lang/Object;
.source "HerChatsHeader.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$d:F

.field final synthetic val$defs:[[Ljava/lang/String;

.field final synthetic val$indicatorPill:Landroid/view/View;

.field final synthetic val$outer:Landroid/widget/LinearLayout;

.field final synthetic val$rootView:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>([[Ljava/lang/String;[Landroid/widget/TextView;Landroid/view/View;Landroid/view/ViewGroup;Landroid/widget/LinearLayout;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerChatsHeader$4;->val$defs:[[Ljava/lang/String;

    iput-object p2, p0, Lher/mod/HerChatsHeader$4;->val$chipViews:[Landroid/widget/TextView;

    iput-object p3, p0, Lher/mod/HerChatsHeader$4;->val$indicatorPill:Landroid/view/View;

    iput-object p4, p0, Lher/mod/HerChatsHeader$4;->val$rootView:Landroid/view/ViewGroup;

    iput-object p5, p0, Lher/mod/HerChatsHeader$4;->val$outer:Landroid/widget/LinearLayout;

    iput p6, p0, Lher/mod/HerChatsHeader$4;->val$d:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lher/mod/HerChatsHeader$4;->val$defs:[[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lher/mod/HerChatsHeader$4;->val$defs:[[Ljava/lang/String;

    aget-object v2, v2, v1

    aget-object v2, v2, v0

    invoke-static {}, Lher/mod/HerChatsHeader;->access$100()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lher/mod/HerChatsHeader$4;->val$chipViews:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Landroid/widget/TextView;->getWidth()I

    move-result v2

    if-lez v2, :cond_0

    iget-object v2, p0, Lher/mod/HerChatsHeader$4;->val$indicatorPill:Landroid/view/View;

    iget-object v3, p0, Lher/mod/HerChatsHeader$4;->val$chipViews:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Landroid/widget/TextView;->getLeft()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lher/mod/HerChatsHeader$4;->val$chipViews:[Landroid/widget/TextView;

    aget-object v1, v4, v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getWidth()I

    move-result v1

    invoke-static {v2, v3, v1, v0}, Lher/mod/HerMotion;->animateIndicatorPill(Landroid/view/View;FIZ)V

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    iget-object v1, p0, Lher/mod/HerChatsHeader$4;->val$rootView:Landroid/view/ViewGroup;

    invoke-static {v1}, Lher/mod/HerChatsHeader;->access$200(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v2, p0, Lher/mod/HerChatsHeader$4;->val$outer:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v2

    iget-object v3, p0, Lher/mod/HerChatsHeader$4;->val$rootView:Landroid/view/ViewGroup;

    const v4, 0x7f610035

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    instance-of v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_2

    move-object v5, v4

    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    iput v2, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    iget v5, p0, Lher/mod/HerChatsHeader$4;->val$d:F

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/2addr v3, v4

    add-int/2addr v2, v3

    :cond_3
    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    if-ge v3, v2, :cond_4

    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    invoke-virtual {v1, v3, v2, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_4

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    :cond_4
    return-void
.end method
