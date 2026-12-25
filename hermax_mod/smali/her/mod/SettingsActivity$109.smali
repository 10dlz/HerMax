.class Lher/mod/SettingsActivity$109;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->addChoiceChipsRow(Landroid/widget/LinearLayout;[Ljava/lang/String;[Ljava/lang/String;ILher/mod/SettingsActivity$OnPickIntListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/SettingsActivity;

.field final synthetic val$idx:I

.field final synthetic val$onPick:Lher/mod/SettingsActivity$OnPickIntListener;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;Lher/mod/SettingsActivity$OnPickIntListener;I)V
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

    iput-object p1, p0, Lher/mod/SettingsActivity$109;->this$0:Lher/mod/SettingsActivity;

    iput-object p2, p0, Lher/mod/SettingsActivity$109;->val$onPick:Lher/mod/SettingsActivity$OnPickIntListener;

    iput p3, p0, Lher/mod/SettingsActivity$109;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/SettingsActivity$109;->val$onPick:Lher/mod/SettingsActivity$OnPickIntListener;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/SettingsActivity$109;->val$onPick:Lher/mod/SettingsActivity$OnPickIntListener;

    iget v0, p0, Lher/mod/SettingsActivity$109;->val$idx:I

    invoke-interface {p1, v0}, Lher/mod/SettingsActivity$OnPickIntListener;->onPick(I)V

    :cond_0
    return-void
.end method
