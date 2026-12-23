.class Lher/mod/HerBadgesUI$15;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->showRedeemModal(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$codeInput:Landroid/widget/EditText;

.field final synthetic val$previewBox:Landroid/widget/LinearLayout;

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/app/Activity;Lher/mod/HerTheme;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$15;->val$codeInput:Landroid/widget/EditText;

    iput-object p2, p0, Lher/mod/HerBadgesUI$15;->val$previewBox:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lher/mod/HerBadgesUI$15;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lher/mod/HerBadgesUI$15;->val$theme:Lher/mod/HerTheme;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$15;->val$codeInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lher/mod/HerBadgesUI$15;->val$codeInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_0
    iget-object v0, p0, Lher/mod/HerBadgesUI$15;->val$previewBox:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$15;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lher/mod/HerBadgesUI$15;->val$previewBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lher/mod/HerBadgesUI$15;->val$theme:Lher/mod/HerTheme;

    const-string v3, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u0435\u043c \u043a\u043e\u0434 \u0432 HerStore..."

    invoke-static {v0, v1, v2, v3}, Lher/mod/HerBadgesUI;->-$$Nest$smrenderInspectLoading(Landroid/content/Context;Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;)V

    new-instance v0, Lher/mod/HerBadgesUI$15$1;

    invoke-direct {v0, p0}, Lher/mod/HerBadgesUI$15$1;-><init>(Lher/mod/HerBadgesUI$15;)V

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lher/mod/HerBadgesV3;->inspectCodeAsync(Ljava/lang/String;Ljava/lang/Runnable;Lher/mod/HerBadgesV3$InspectCallback;)V

    return-void
.end method
