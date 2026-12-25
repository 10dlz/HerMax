.class Lher/mod/SettingsActivity$41;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->buildThemeSwatchPreviewCard()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/SettingsActivity;

.field final synthetic val$k:Ljava/lang/String;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;Ljava/lang/String;)V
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

    iput-object p1, p0, Lher/mod/SettingsActivity$41;->this$0:Lher/mod/SettingsActivity;

    iput-object p2, p0, Lher/mod/SettingsActivity$41;->val$k:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    const-string p1, "custom"

    iget-object v0, p0, Lher/mod/SettingsActivity$41;->val$k:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/SettingsActivity$41;->this$0:Lher/mod/SettingsActivity;

    invoke-static {p1}, Lher/mod/SettingsActivity;->-$$Nest$mshowCustomMonetPickerSheet(Lher/mod/SettingsActivity;)V

    return-void

    :cond_0
    iget-object p1, p0, Lher/mod/SettingsActivity$41;->this$0:Lher/mod/SettingsActivity;

    iget-object v0, p0, Lher/mod/SettingsActivity$41;->val$k:Ljava/lang/String;

    invoke-static {p1, v0}, Lher/mod/SettingsActivity;->-$$Nest$mapplyThemePreset(Lher/mod/SettingsActivity;Ljava/lang/String;)V

    return-void
.end method
