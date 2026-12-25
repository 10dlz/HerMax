.class Lher/mod/HerLayoutEditor$21;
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
.field downY:F

.field startDp:I

.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$d:F

.field final synthetic val$garlandHandle:Landroid/widget/TextView;

.field final synthetic val$glp:Landroid/widget/FrameLayout$LayoutParams;

.field final synthetic val$statusH:I


# direct methods
.method constructor <init>(Landroid/app/Activity;FLandroid/widget/FrameLayout$LayoutParams;ILandroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerLayoutEditor$21;->val$act:Landroid/app/Activity;

    iput p2, p0, Lher/mod/HerLayoutEditor$21;->val$d:F

    iput-object p3, p0, Lher/mod/HerLayoutEditor$21;->val$glp:Landroid/widget/FrameLayout$LayoutParams;

    iput p4, p0, Lher/mod/HerLayoutEditor$21;->val$statusH:I

    iput-object p5, p0, Lher/mod/HerLayoutEditor$21;->val$garlandHandle:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lher/mod/HerLayoutEditor$21;->downY:F

    iget-object p1, p0, Lher/mod/HerLayoutEditor$21;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lher/mod/HerLayoutEditor;->getGarlandOffsetYDp(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lher/mod/HerLayoutEditor$21;->startDp:I

    return v0

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    iget p1, p0, Lher/mod/HerLayoutEditor$21;->startDp:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v1, p0, Lher/mod/HerLayoutEditor$21;->downY:F

    sub-float/2addr p2, v1

    iget v1, p0, Lher/mod/HerLayoutEditor$21;->val$d:F

    div-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    add-int/2addr p1, p2

    const/16 p2, 0x6e

    const/16 v1, -0x18

    invoke-static {p1, v1, p2}, Lher/mod/HerLayoutEditor;->-$$Nest$smclamp(III)I

    move-result p1

    iget-object p2, p0, Lher/mod/HerLayoutEditor$21;->val$act:Landroid/app/Activity;

    const-string v2, "her_ly_garland_y"

    invoke-static {p2, v2, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    iget-object p2, p0, Lher/mod/HerLayoutEditor$21;->val$glp:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, p0, Lher/mod/HerLayoutEditor$21;->val$statusH:I

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v1, v1, 0x10

    int-to-float v1, v1

    iget v3, p0, Lher/mod/HerLayoutEditor$21;->val$d:F

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v2, v1

    iput v2, p2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object p2, p0, Lher/mod/HerLayoutEditor$21;->val$garlandHandle:Landroid/widget/TextView;

    iget-object v1, p0, Lher/mod/HerLayoutEditor$21;->val$glp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p2, p0, Lher/mod/HerLayoutEditor$21;->val$garlandHandle:Landroid/widget/TextView;

    iget-object v1, p0, Lher/mod/HerLayoutEditor$21;->val$act:Landroid/app/Activity;

    invoke-static {v1}, Lher/mod/HerLayoutEditor;->getGarlandScalePct(Landroid/content/Context;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u2195 \u041b\u0435\u043d\u0442\u0430 ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " dp \u00b7 "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "%)"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Lher/mod/HerSceneFX;->refreshAll()V

    return v0

    :cond_1
    return v0
.end method
