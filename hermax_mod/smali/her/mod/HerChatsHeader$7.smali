.class Lher/mod/HerChatsHeader$7;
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
.field final synthetic val$outer:Landroid/widget/LinearLayout;

.field final synthetic val$syncTopOffsets:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerChatsHeader$7;->val$outer:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lher/mod/HerChatsHeader$7;->val$syncTopOffsets:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-eq p5, p9, :cond_0

    iget-object p1, p0, Lher/mod/HerChatsHeader$7;->val$outer:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lher/mod/HerChatsHeader$7;->val$syncTopOffsets:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
