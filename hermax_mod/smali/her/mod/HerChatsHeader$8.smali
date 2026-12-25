.class Lher/mod/HerChatsHeader$8;
.super Ljava/lang/Object;
.source "HerChatsHeader.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerChatsHeader;->mountFilterStrip(Ljava/lang/Object;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$lastHadStreak:[Z

.field final synthetic val$outer:Landroid/widget/LinearLayout;

.field final synthetic val$rootView:Landroid/view/ViewGroup;

.field final synthetic val$syncTopOffsets:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/view/ViewGroup;[ZLandroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerChatsHeader$8;->val$rootView:Landroid/view/ViewGroup;

    iput-object p2, p0, Lher/mod/HerChatsHeader$8;->val$lastHadStreak:[Z

    iput-object p3, p0, Lher/mod/HerChatsHeader$8;->val$outer:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lher/mod/HerChatsHeader$8;->val$syncTopOffsets:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    iget-object p1, p0, Lher/mod/HerChatsHeader$8;->val$rootView:Landroid/view/ViewGroup;

    const p2, 0x7f610035

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x1

    const/4 p3, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    move p1, p2

    goto :goto_0

    :cond_0
    move p1, p3

    :goto_0
    iget-object p4, p0, Lher/mod/HerChatsHeader$8;->val$lastHadStreak:[Z

    aget-boolean p3, p4, p3

    if-ne p1, p3, :cond_1

    iget-object p1, p0, Lher/mod/HerChatsHeader$8;->val$rootView:Landroid/view/ViewGroup;

    iget-object p3, p0, Lher/mod/HerChatsHeader$8;->val$outer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p1

    iget-object p3, p0, Lher/mod/HerChatsHeader$8;->val$rootView:Landroid/view/ViewGroup;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p3

    sub-int/2addr p3, p2

    if-eq p1, p3, :cond_2

    :cond_1
    iget-object p1, p0, Lher/mod/HerChatsHeader$8;->val$outer:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lher/mod/HerChatsHeader$8;->val$syncTopOffsets:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-void
.end method
