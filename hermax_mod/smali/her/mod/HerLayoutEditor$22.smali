.class Lher/mod/HerLayoutEditor$22;
.super Ljava/lang/Object;
.source "HerLayoutEditor.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerLayoutEditor;->showDragOverlay(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field downX:F

.field downY:F

.field startX:I

.field startY:I

.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$d:F

.field final synthetic val$dockBot:Z

.field final synthetic val$ilp:Landroid/widget/FrameLayout$LayoutParams;

.field final synthetic val$islandHandle:Landroid/widget/TextView;

.field final synthetic val$navH:I

.field final synthetic val$root:Landroid/widget/FrameLayout;

.field final synthetic val$statusH:I


# direct methods
.method constructor <init>(Landroid/app/Activity;FZLandroid/widget/FrameLayout;Landroid/widget/FrameLayout$LayoutParams;IILandroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerLayoutEditor$22;->val$act:Landroid/app/Activity;

    iput p2, p0, Lher/mod/HerLayoutEditor$22;->val$d:F

    iput-boolean p3, p0, Lher/mod/HerLayoutEditor$22;->val$dockBot:Z

    iput-object p4, p0, Lher/mod/HerLayoutEditor$22;->val$root:Landroid/widget/FrameLayout;

    iput-object p5, p0, Lher/mod/HerLayoutEditor$22;->val$ilp:Landroid/widget/FrameLayout$LayoutParams;

    iput p6, p0, Lher/mod/HerLayoutEditor$22;->val$navH:I

    iput p7, p0, Lher/mod/HerLayoutEditor$22;->val$statusH:I

    iput-object p8, p0, Lher/mod/HerLayoutEditor$22;->val$islandHandle:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lher/mod/HerLayoutEditor$22;->downX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lher/mod/HerLayoutEditor$22;->downY:F

    iget-object p1, p0, Lher/mod/HerLayoutEditor$22;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lher/mod/HerLayoutEditor;->getIslandOffsetYDp(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lher/mod/HerLayoutEditor$22;->startY:I

    iget-object p1, p0, Lher/mod/HerLayoutEditor$22;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lher/mod/HerLayoutEditor;->getIslandXPct(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lher/mod/HerLayoutEditor$22;->startX:I

    return v0

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v1, p0, Lher/mod/HerLayoutEditor$22;->downY:F

    sub-float/2addr p1, v1

    iget v1, p0, Lher/mod/HerLayoutEditor$22;->val$d:F

    div-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget v1, p0, Lher/mod/HerLayoutEditor$22;->startY:I

    iget-boolean v2, p0, Lher/mod/HerLayoutEditor$22;->val$dockBot:Z

    if-eqz v2, :cond_1

    neg-int p1, p1

    :cond_1
    add-int/2addr v1, p1

    const/4 p1, 0x0

    const/16 v2, 0x8c

    invoke-static {v1, p1, v2}, Lher/mod/HerLayoutEditor;->-$$Nest$smclamp(III)I

    move-result p1

    iget-object v1, p0, Lher/mod/HerLayoutEditor$22;->val$root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, p0, Lher/mod/HerLayoutEditor$22;->startX:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p2

    iget v3, p0, Lher/mod/HerLayoutEditor$22;->downX:F

    sub-float/2addr p2, v3

    int-to-float v1, v1

    div-float/2addr p2, v1

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    add-int/2addr v2, p2

    const/16 p2, 0xc

    const/16 v1, 0x58

    invoke-static {v2, p2, v1}, Lher/mod/HerLayoutEditor;->-$$Nest$smclamp(III)I

    move-result p2

    iget-object v1, p0, Lher/mod/HerLayoutEditor$22;->val$act:Landroid/app/Activity;

    const-string v2, "her_ly_island_y"

    invoke-static {v1, v2, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    iget-object v1, p0, Lher/mod/HerLayoutEditor$22;->val$act:Landroid/app/Activity;

    const-string v2, "her_ly_island_x"

    invoke-static {v1, v2, p2}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    iget-boolean v1, p0, Lher/mod/HerLayoutEditor$22;->val$dockBot:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lher/mod/HerLayoutEditor$22;->val$ilp:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, p0, Lher/mod/HerLayoutEditor$22;->val$navH:I

    add-int/lit8 v3, p1, 0x56

    int-to-float v3, v3

    iget v4, p0, Lher/mod/HerLayoutEditor$22;->val$d:F

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v2, v3

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lher/mod/HerLayoutEditor$22;->val$ilp:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, p0, Lher/mod/HerLayoutEditor$22;->val$statusH:I

    add-int/lit8 v3, p1, 0x34

    int-to-float v3, v3

    iget v4, p0, Lher/mod/HerLayoutEditor$22;->val$d:F

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v2, v3

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    :goto_0
    iget-object v1, p0, Lher/mod/HerLayoutEditor$22;->val$islandHandle:Landroid/widget/TextView;

    iget-object v2, p0, Lher/mod/HerLayoutEditor$22;->val$ilp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lher/mod/HerLayoutEditor$22;->val$islandHandle:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u2725 \u041e\u0441\u0442\u0440\u043e\u0432\u043e\u043a ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " dp \u00b7 X "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "%)"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Lher/mod/HerMusicIsland;->refreshAll()V

    return v0

    :cond_3
    return v0
.end method
