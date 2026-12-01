.class Lher/mod/HerBadgesUI$3;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->appendSettingsBadgesSection(Landroid/app/Activity;Landroid/widget/LinearLayout;Lher/mod/ModPrefs$Palette;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$def:Lher/mod/HerBadgesCatalog$BadgeDef;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lher/mod/HerBadgesCatalog$BadgeDef;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$3;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerBadgesUI$3;->val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lher/mod/HerBadgesUI$3;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerBadgesUI$3;->val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

    invoke-static {p1, v0}, Lher/mod/HerBadgesUI;->showBadgeDetailDialog(Landroid/content/Context;Lher/mod/HerBadgesCatalog$BadgeDef;)V

    return-void
.end method
