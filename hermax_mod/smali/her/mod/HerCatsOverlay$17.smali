.class Lher/mod/HerCatsOverlay$17;
.super Ljava/lang/Object;
.source "HerCatsOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerCatsOverlay;->makeChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$d:F

.field final synthetic val$hairline:I

.field final synthetic val$idx:I

.field final synthetic val$onPick:Lher/mod/HerSheet$OnPickListener;

.field final synthetic val$theme:Lher/mod/HerTheme;

.field final synthetic val$views:[Landroid/widget/TextView;


# direct methods
.method constructor <init>([Landroid/widget/TextView;Lher/mod/HerTheme;IFILher/mod/HerSheet$OnPickListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerCatsOverlay$17;->val$views:[Landroid/widget/TextView;

    iput-object p2, p0, Lher/mod/HerCatsOverlay$17;->val$theme:Lher/mod/HerTheme;

    iput p3, p0, Lher/mod/HerCatsOverlay$17;->val$hairline:I

    iput p4, p0, Lher/mod/HerCatsOverlay$17;->val$d:F

    iput p5, p0, Lher/mod/HerCatsOverlay$17;->val$idx:I

    iput-object p6, p0, Lher/mod/HerCatsOverlay$17;->val$onPick:Lher/mod/HerSheet$OnPickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    const/4 p1, 0x0

    move v0, p1

    :goto_0
    iget-object v1, p0, Lher/mod/HerCatsOverlay$17;->val$views:[Landroid/widget/TextView;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lher/mod/HerCatsOverlay$17;->val$views:[Landroid/widget/TextView;

    aget-object v1, v1, v0

    iget-object v2, p0, Lher/mod/HerCatsOverlay$17;->val$theme:Lher/mod/HerTheme;

    iget v3, p0, Lher/mod/HerCatsOverlay$17;->val$hairline:I

    iget v4, p0, Lher/mod/HerCatsOverlay$17;->val$d:F

    iget v5, p0, Lher/mod/HerCatsOverlay$17;->val$idx:I

    if-ne v0, v5, :cond_0

    const/4 v5, 0x1

    goto :goto_1

    :cond_0
    move v5, p1

    :goto_1
    invoke-static {v1, v2, v3, v4, v5}, Lher/mod/HerCatsOverlay;->-$$Nest$smstyleChip(Landroid/widget/TextView;Lher/mod/HerTheme;IFZ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lher/mod/HerCatsOverlay$17;->val$onPick:Lher/mod/HerSheet$OnPickListener;

    iget v0, p0, Lher/mod/HerCatsOverlay$17;->val$idx:I

    invoke-interface {p1, v0}, Lher/mod/HerSheet$OnPickListener;->onPick(I)V

    return-void
.end method
