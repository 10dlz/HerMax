.class Lher/mod/HerDialogs$10;
.super Ljava/lang/Object;
.source "HerDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerDialogs;->showMusicSearchDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$d:F

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$onApplied:Ljava/lang/Runnable;

.field final synthetic val$queryEt:Landroid/widget/EditText;

.field final synthetic val$resultsBox:Landroid/widget/LinearLayout;

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/app/Activity;Lher/mod/HerTheme;FLandroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerDialogs$10;->val$queryEt:Landroid/widget/EditText;

    iput-object p2, p0, Lher/mod/HerDialogs$10;->val$resultsBox:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lher/mod/HerDialogs$10;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lher/mod/HerDialogs$10;->val$theme:Lher/mod/HerTheme;

    iput p5, p0, Lher/mod/HerDialogs$10;->val$d:F

    iput-object p6, p0, Lher/mod/HerDialogs$10;->val$dlg:Landroid/app/Dialog;

    iput-object p7, p0, Lher/mod/HerDialogs$10;->val$onApplied:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerDialogs$10;->val$queryEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lher/mod/HerDialogs$10;->val$queryEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lher/mod/HerDialogs$10;->val$resultsBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lher/mod/HerDialogs$10;->val$act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0418\u0449\u0435\u043c \u00ab"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u00bb..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lher/mod/HerDialogs$10;->val$theme:Lher/mod/HerTheme;

    iget v1, v1, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v1, p0, Lher/mod/HerDialogs$10;->val$resultsBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {}, Lher/mod/HerDialogs;->-$$Nest$sfgetPOOL()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lher/mod/HerDialogs$10$1;

    invoke-direct {v1, p0, p1}, Lher/mod/HerDialogs$10$1;-><init>(Lher/mod/HerDialogs$10;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
