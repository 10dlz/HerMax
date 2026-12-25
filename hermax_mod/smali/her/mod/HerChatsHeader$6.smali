.class Lher/mod/HerChatsHeader$6;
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

.field final synthetic val$lastHadStreak:[Z

.field final synthetic val$outer:Landroid/widget/LinearLayout;

.field final synthetic val$rootView:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/view/ViewGroup;[[Ljava/lang/String;[Landroid/widget/TextView;Landroid/view/View;F[Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerChatsHeader$6;->val$outer:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lher/mod/HerChatsHeader$6;->val$rootView:Landroid/view/ViewGroup;

    iput-object p3, p0, Lher/mod/HerChatsHeader$6;->val$defs:[[Ljava/lang/String;

    iput-object p4, p0, Lher/mod/HerChatsHeader$6;->val$chipViews:[Landroid/widget/TextView;

    iput-object p5, p0, Lher/mod/HerChatsHeader$6;->val$indicatorPill:Landroid/view/View;

    iput p6, p0, Lher/mod/HerChatsHeader$6;->val$d:F

    iput-object p7, p0, Lher/mod/HerChatsHeader$6;->val$lastHadStreak:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-object v0, p0, Lher/mod/HerChatsHeader$6;->val$outer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lher/mod/HerChatsHeader$6;->val$rootView:Landroid/view/ViewGroup;

    iget-object v1, p0, Lher/mod/HerChatsHeader$6;->val$outer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    iget-object v1, p0, Lher/mod/HerChatsHeader$6;->val$rootView:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lher/mod/HerChatsHeader$6;->val$outer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->bringToFront()V

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v3, p0, Lher/mod/HerChatsHeader$6;->val$defs:[[Ljava/lang/String;

    array-length v3, v3

    if-ge v1, v3, :cond_3

    iget-object v3, p0, Lher/mod/HerChatsHeader$6;->val$defs:[[Ljava/lang/String;

    aget-object v3, v3, v1

    aget-object v3, v3, v0

    invoke-static {}, Lher/mod/HerChatsHeader;->-$$Nest$sfgetactiveFilter()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lher/mod/HerChatsHeader$6;->val$chipViews:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Landroid/widget/TextView;->getWidth()I

    move-result v3

    if-lez v3, :cond_2

    iget-object v3, p0, Lher/mod/HerChatsHeader$6;->val$indicatorPill:Landroid/view/View;

    iget-object v4, p0, Lher/mod/HerChatsHeader$6;->val$chipViews:[Landroid/widget/TextView;

    aget-object v4, v4, v1

    invoke-virtual {v4}, Landroid/widget/TextView;->getLeft()I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lher/mod/HerChatsHeader$6;->val$chipViews:[Landroid/widget/TextView;

    aget-object v1, v5, v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getWidth()I

    move-result v1

    invoke-static {v3, v4, v1, v0}, Lher/mod/HerMotion;->animateIndicatorPill(Landroid/view/View;FIZ)V

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    iget-object v1, p0, Lher/mod/HerChatsHeader$6;->val$outer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v1

    if-gtz v1, :cond_4

    const/high16 v1, 0x42500000    # 52.0f

    iget v3, p0, Lher/mod/HerChatsHeader$6;->val$d:F

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    :cond_4
    nop

    iget-object v3, p0, Lher/mod/HerChatsHeader$6;->val$rootView:Landroid/view/ViewGroup;

    const v4, 0x7f610035

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_5

    goto :goto_2

    :cond_5
    move v2, v0

    :goto_2
    iget-object v4, p0, Lher/mod/HerChatsHeader$6;->val$lastHadStreak:[Z

    aput-boolean v2, v4, v0

    if-eqz v2, :cond_8

    const/high16 v2, 0x41900000    # 18.0f

    iget v4, p0, Lher/mod/HerChatsHeader$6;->val$d:F

    mul-float/2addr v4, v2

    invoke-virtual {v3, v4}, Landroid/view/View;->setElevation(F)V

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v4, v2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v4, :cond_6

    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v4, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eq v4, v1, :cond_6

    iput v1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v3, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6
    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v2

    if-gtz v2, :cond_7

    const/high16 v2, 0x42580000    # 54.0f

    iget v3, p0, Lher/mod/HerChatsHeader$6;->val$d:F

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    :cond_7
    const/high16 v3, 0x41200000    # 10.0f

    iget v4, p0, Lher/mod/HerChatsHeader$6;->val$d:F

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v2, v3

    goto :goto_3

    :cond_8
    move v2, v0

    :goto_3
    iget-object v3, p0, Lher/mod/HerChatsHeader$6;->val$rootView:Landroid/view/ViewGroup;

    invoke-static {v3, v0}, Lher/mod/HerChatsHeader;->-$$Nest$smfindRecyclerView(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_a

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    instance-of v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_9

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eq v5, v1, :cond_9

    iput v1, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_9
    invoke-virtual {v3}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    if-eq v4, v2, :cond_a

    invoke-virtual {v3}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    invoke-virtual {v3}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    invoke-virtual {v3}, Landroid/view/View;->getPaddingBottom()I

    move-result v6

    invoke-virtual {v3, v4, v2, v5, v6}, Landroid/view/View;->setPadding(IIII)V

    instance-of v2, v3, Landroid/view/ViewGroup;

    if-eqz v2, :cond_a

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    :cond_a
    iget-object v0, p0, Lher/mod/HerChatsHeader$6;->val$rootView:Landroid/view/ViewGroup;

    const v2, 0x7f0904e1

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_b

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eq v3, v1, :cond_b

    iput v1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_b
    return-void
.end method
