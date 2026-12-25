.class Lher/mod/SettingsActivity$5;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

.field final synthetic val$clearBtn:Landroid/widget/FrameLayout;

.field final synthetic val$kbdHint:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;Landroid/widget/FrameLayout;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    iput-object p1, p0, Lher/mod/SettingsActivity$5;->this$0:Lher/mod/SettingsActivity;

    iput-object p2, p0, Lher/mod/SettingsActivity$5;->val$clearBtn:Landroid/widget/FrameLayout;

    iput-object p3, p0, Lher/mod/SettingsActivity$5;->val$kbdHint:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v2

    if-lez v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    iget-object v3, p0, Lher/mod/SettingsActivity$5;->val$clearBtn:Landroid/widget/FrameLayout;

    const/16 v4, 0x8

    if-eqz v2, :cond_1

    move v5, v1

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    invoke-virtual {v3, v5}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v3, p0, Lher/mod/SettingsActivity$5;->val$kbdHint:Landroid/widget/TextView;

    if-eqz v2, :cond_2

    move v1, v4

    :cond_2
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    if-nez p1, :cond_3

    const-string p1, ""

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_2
    iget-object v1, p0, Lher/mod/SettingsActivity$5;->this$0:Lher/mod/SettingsActivity;

    invoke-static {v1}, Lher/mod/SettingsActivity;->-$$Nest$fgetsearchQuery(Lher/mod/SettingsActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lher/mod/SettingsActivity$5;->this$0:Lher/mod/SettingsActivity;

    invoke-static {v1, p1}, Lher/mod/SettingsActivity;->-$$Nest$fputsearchQuery(Lher/mod/SettingsActivity;Ljava/lang/String;)V

    iget-object p1, p0, Lher/mod/SettingsActivity$5;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1, v0}, Lher/mod/SettingsActivity;->-$$Nest$mrenderStageImmediate(Lher/mod/SettingsActivity;Z)V

    :cond_4
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
