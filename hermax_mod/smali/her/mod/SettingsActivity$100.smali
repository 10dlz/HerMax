.class Lher/mod/SettingsActivity$100;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->openTutorialSheet(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/SettingsActivity;

.field final synthetic val$idx:I

.field final synthetic val$steps:[[Ljava/lang/String;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;I[[Ljava/lang/String;)V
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

    iput-object p1, p0, Lher/mod/SettingsActivity$100;->this$0:Lher/mod/SettingsActivity;

    iput p2, p0, Lher/mod/SettingsActivity$100;->val$idx:I

    iput-object p3, p0, Lher/mod/SettingsActivity$100;->val$steps:[[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget p1, p0, Lher/mod/SettingsActivity$100;->val$idx:I

    iget-object v0, p0, Lher/mod/SettingsActivity$100;->val$steps:[[Ljava/lang/String;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    if-ge p1, v0, :cond_0

    iget-object p1, p0, Lher/mod/SettingsActivity$100;->this$0:Lher/mod/SettingsActivity;

    iget v0, p0, Lher/mod/SettingsActivity$100;->val$idx:I

    add-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lher/mod/SettingsActivity;->-$$Nest$mopenTutorialSheet(Lher/mod/SettingsActivity;I)V

    :cond_0
    return-void
.end method
