.class Lher/mod/SettingsActivity$2;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->buildSliderRow(Ljava/lang/String;IIILjava/lang/String;Lher/mod/SettingsActivity$IntConsumer;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/SettingsActivity;

.field final synthetic val$min:I

.field final synthetic val$onChanged:Lher/mod/SettingsActivity$IntConsumer;

.field final synthetic val$tvVal:Landroid/widget/TextView;

.field final synthetic val$unit:Ljava/lang/String;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;ILandroid/widget/TextView;Ljava/lang/String;Lher/mod/SettingsActivity$IntConsumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 1185
    iput-object p1, p0, Lher/mod/SettingsActivity$2;->this$0:Lher/mod/SettingsActivity;

    iput p2, p0, Lher/mod/SettingsActivity$2;->val$min:I

    iput-object p3, p0, Lher/mod/SettingsActivity$2;->val$tvVal:Landroid/widget/TextView;

    iput-object p4, p0, Lher/mod/SettingsActivity$2;->val$unit:Ljava/lang/String;

    iput-object p5, p0, Lher/mod/SettingsActivity$2;->val$onChanged:Lher/mod/SettingsActivity$IntConsumer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    .line 1188
    iget p1, p0, Lher/mod/SettingsActivity$2;->val$min:I

    add-int/2addr p1, p2

    .line 1189
    iget-object p2, p0, Lher/mod/SettingsActivity$2;->val$tvVal:Landroid/widget/TextView;

    iget-object v0, p0, Lher/mod/SettingsActivity$2;->val$unit:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1190
    if-eqz p3, :cond_0

    iget-object p2, p0, Lher/mod/SettingsActivity$2;->val$onChanged:Lher/mod/SettingsActivity$IntConsumer;

    invoke-interface {p2, p1}, Lher/mod/SettingsActivity$IntConsumer;->accept(I)V

    .line 1191
    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 1192
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 1193
    return-void
.end method
