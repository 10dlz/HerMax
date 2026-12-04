.class Lher/mod/SettingsActivity$14;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->buildHeroCard()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/SettingsActivity;


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/SettingsActivity$14;->this$0:Lher/mod/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lher/mod/SettingsActivity$14;->this$0:Lher/mod/SettingsActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lher/mod/ModCloud;->uploadSelfStateAsync(Landroid/content/Context;Z)V

    iget-object p1, p0, Lher/mod/SettingsActivity$14;->this$0:Lher/mod/SettingsActivity;

    new-instance v1, Lher/mod/SettingsActivity$14$1;

    invoke-direct {v1, p0}, Lher/mod/SettingsActivity$14$1;-><init>(Lher/mod/SettingsActivity$14;)V

    invoke-static {p1, v0, v1}, Lher/mod/HerBadgesV3;->syncAllAsync(Landroid/content/Context;ZLjava/lang/Runnable;)V

    return-void
.end method
