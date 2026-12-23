.class Lher/mod/HerAddonsStore$3;
.super Ljava/lang/Object;
.source "HerAddonsStore.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerAddonsStore;->renderAddonItems(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$btn:Landroid/widget/TextView;

.field final synthetic val$item:Lher/mod/HerAddonsStore$AddonEntry;

.field final synthetic val$onApplied:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lher/mod/HerAddonsStore$AddonEntry;Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerAddonsStore$3;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerAddonsStore$3;->val$item:Lher/mod/HerAddonsStore$AddonEntry;

    iput-object p3, p0, Lher/mod/HerAddonsStore$3;->val$btn:Landroid/widget/TextView;

    iput-object p4, p0, Lher/mod/HerAddonsStore$3;->val$onApplied:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerAddonsStore$3;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerAddonsStore$3;->val$item:Lher/mod/HerAddonsStore$AddonEntry;

    iget-object v1, p0, Lher/mod/HerAddonsStore$3;->val$btn:Landroid/widget/TextView;

    iget-object v2, p0, Lher/mod/HerAddonsStore$3;->val$onApplied:Ljava/lang/Runnable;

    invoke-static {p1, v0, v1, v2}, Lher/mod/HerAddonsStore;->-$$Nest$sminstallAddon(Landroid/app/Activity;Lher/mod/HerAddonsStore$AddonEntry;Landroid/widget/TextView;Ljava/lang/Runnable;)V

    return-void
.end method
