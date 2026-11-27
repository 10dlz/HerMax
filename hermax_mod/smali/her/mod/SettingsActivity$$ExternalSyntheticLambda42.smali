.class public final synthetic Lher/mod/SettingsActivity$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lher/mod/SettingsActivity;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:[I


# direct methods
.method public synthetic constructor <init>(Lher/mod/SettingsActivity;Landroid/widget/EditText;[I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda42;->f$0:Lher/mod/SettingsActivity;

    iput-object p2, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda42;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda42;->f$2:[I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda42;->f$0:Lher/mod/SettingsActivity;

    iget-object v1, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda42;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lher/mod/SettingsActivity$$ExternalSyntheticLambda42;->f$2:[I

    invoke-virtual {v0, v1, v2, p1}, Lher/mod/SettingsActivity;->lambda$buildBadgesAndNickCard$28$her-mod-SettingsActivity(Landroid/widget/EditText;[ILandroid/view/View;)V

    return-void
.end method
