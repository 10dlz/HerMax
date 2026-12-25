.class Lher/mod/SettingsActivity$104;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->attachAutoIslandGrouping(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/SettingsActivity;

.field final synthetic val$container:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/SettingsActivity$104;->this$0:Lher/mod/SettingsActivity;

    iput-object p2, p0, Lher/mod/SettingsActivity$104;->val$container:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lher/mod/SettingsActivity$104;->this$0:Lher/mod/SettingsActivity;

    iget-object p2, p0, Lher/mod/SettingsActivity$104;->val$container:Landroid/widget/LinearLayout;

    invoke-static {p1, p2}, Lher/mod/SettingsActivity;->-$$Nest$mrestackIslandChildren(Lher/mod/SettingsActivity;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lher/mod/SettingsActivity$104;->this$0:Lher/mod/SettingsActivity;

    iget-object p2, p0, Lher/mod/SettingsActivity$104;->val$container:Landroid/widget/LinearLayout;

    invoke-static {p1, p2}, Lher/mod/SettingsActivity;->-$$Nest$mrestackIslandChildren(Lher/mod/SettingsActivity;Landroid/widget/LinearLayout;)V

    return-void
.end method
