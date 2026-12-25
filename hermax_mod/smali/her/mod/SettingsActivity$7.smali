.class Lher/mod/SettingsActivity$7;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->buildShell()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/SettingsActivity;

.field final synthetic val$initStatusPad:I

.field final synthetic val$rlp:Landroid/widget/FrameLayout$LayoutParams;

.field final synthetic val$topBar:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;ILandroid/widget/LinearLayout;Landroid/widget/FrameLayout$LayoutParams;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/SettingsActivity$7;->this$0:Lher/mod/SettingsActivity;

    iput p2, p0, Lher/mod/SettingsActivity$7;->val$initStatusPad:I

    iput-object p3, p0, Lher/mod/SettingsActivity$7;->val$topBar:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lher/mod/SettingsActivity$7;->val$rlp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 7

    nop

    iget-object p1, p0, Lher/mod/SettingsActivity$7;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/HerSheet;->resolveNavBarHeight(Landroid/content/Context;)I

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p1, v0, :cond_0

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p1

    iget v0, p1, Landroid/graphics/Insets;->top:I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result p1

    :goto_0
    iget-object v1, p0, Lher/mod/SettingsActivity$7;->val$topBar:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lher/mod/SettingsActivity$7;->this$0:Lher/mod/SettingsActivity;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v2, v3}, Lher/mod/SettingsActivity;->-$$Nest$mdp(Lher/mod/SettingsActivity;F)I

    move-result v2

    iget-object v4, p0, Lher/mod/SettingsActivity$7;->this$0:Lher/mod/SettingsActivity;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v4, v5}, Lher/mod/SettingsActivity;->-$$Nest$mdp(Lher/mod/SettingsActivity;F)I

    move-result v4

    add-int/2addr v0, v4

    iget-object v4, p0, Lher/mod/SettingsActivity$7;->this$0:Lher/mod/SettingsActivity;

    invoke-static {v4, v3}, Lher/mod/SettingsActivity;->-$$Nest$mdp(Lher/mod/SettingsActivity;F)I

    move-result v4

    iget-object v6, p0, Lher/mod/SettingsActivity$7;->this$0:Lher/mod/SettingsActivity;

    invoke-static {v6, v5}, Lher/mod/SettingsActivity;->-$$Nest$mdp(Lher/mod/SettingsActivity;F)I

    move-result v5

    invoke-virtual {v1, v2, v0, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lher/mod/SettingsActivity$7;->this$0:Lher/mod/SettingsActivity;

    invoke-static {v0}, Lher/mod/SettingsActivity;->-$$Nest$fgetstageHost(Lher/mod/SettingsActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lher/mod/SettingsActivity$7;->this$0:Lher/mod/SettingsActivity;

    invoke-static {v1, v3}, Lher/mod/SettingsActivity;->-$$Nest$mdp(Lher/mod/SettingsActivity;F)I

    move-result v1

    iget-object v2, p0, Lher/mod/SettingsActivity$7;->this$0:Lher/mod/SettingsActivity;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v2, v4}, Lher/mod/SettingsActivity;->-$$Nest$mdp(Lher/mod/SettingsActivity;F)I

    move-result v2

    iget-object v4, p0, Lher/mod/SettingsActivity$7;->this$0:Lher/mod/SettingsActivity;

    invoke-static {v4, v3}, Lher/mod/SettingsActivity;->-$$Nest$mdp(Lher/mod/SettingsActivity;F)I

    move-result v3

    iget-object v4, p0, Lher/mod/SettingsActivity$7;->this$0:Lher/mod/SettingsActivity;

    const/high16 v5, 0x42d00000    # 104.0f

    invoke-static {v4, v5}, Lher/mod/SettingsActivity;->-$$Nest$mdp(Lher/mod/SettingsActivity;F)I

    move-result v4

    add-int/2addr v4, p1

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lher/mod/SettingsActivity$7;->val$rlp:Landroid/widget/FrameLayout$LayoutParams;

    iget-object v1, p0, Lher/mod/SettingsActivity$7;->this$0:Lher/mod/SettingsActivity;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v1, v2}, Lher/mod/SettingsActivity;->-$$Nest$mdp(Lher/mod/SettingsActivity;F)I

    move-result v1

    add-int/2addr p1, v1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object p1, p0, Lher/mod/SettingsActivity$7;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/SettingsActivity;->-$$Nest$fgetrestartBar(Lher/mod/SettingsActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    iget-object v0, p0, Lher/mod/SettingsActivity$7;->val$rlp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object p2
.end method
