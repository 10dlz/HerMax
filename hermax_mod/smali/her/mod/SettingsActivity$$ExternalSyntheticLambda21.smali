.class public final synthetic Lher/mod/SettingsActivity$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lher/mod/SettingsActivity;

.field public final synthetic f$1:[Landroid/widget/TextView;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lher/mod/SettingsActivity$IntConsumer;


# direct methods
.method public synthetic constructor <init>(Lher/mod/SettingsActivity;[Landroid/widget/TextView;ILher/mod/SettingsActivity$IntConsumer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda21;->f$0:Lher/mod/SettingsActivity;

    iput-object p2, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda21;->f$1:[Landroid/widget/TextView;

    iput p3, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda21;->f$2:I

    iput-object p4, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda21;->f$3:Lher/mod/SettingsActivity$IntConsumer;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda21;->f$0:Lher/mod/SettingsActivity;

    iget-object v1, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda21;->f$1:[Landroid/widget/TextView;

    iget v2, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda21;->f$2:I

    iget-object v3, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda21;->f$3:Lher/mod/SettingsActivity$IntConsumer;

    invoke-virtual {v0, v1, v2, v3, p1}, Lher/mod/SettingsActivity;->lambda$buildSegmentedRow$48$her-mod-SettingsActivity([Landroid/widget/TextView;ILher/mod/SettingsActivity$IntConsumer;Landroid/view/View;)V

    return-void
.end method
