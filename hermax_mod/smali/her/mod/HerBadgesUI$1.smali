.class Lher/mod/HerBadgesUI$1;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->buildProfileBadgesStrip(Landroid/content/Context;JZ)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$def:Lher/mod/HerBadgesCatalog$BadgeDef;


# direct methods
.method constructor <init>(Landroid/content/Context;Lher/mod/HerBadgesCatalog$BadgeDef;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$1;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lher/mod/HerBadgesUI$1;->val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lher/mod/HerBadgesUI$1;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Lher/mod/HerBadgesUI$1;->val$def:Lher/mod/HerBadgesCatalog$BadgeDef;

    invoke-static {p1, v0}, Lher/mod/HerBadgesUI;->showBadgeDetailDialog(Landroid/content/Context;Lher/mod/HerBadgesCatalog$BadgeDef;)V

    return-void
.end method
