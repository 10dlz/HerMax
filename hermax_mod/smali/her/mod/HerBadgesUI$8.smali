.class Lher/mod/HerBadgesUI$8;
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

.field final synthetic val$syncBtn:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$8;->val$syncBtn:Landroid/widget/TextView;

    iput-object p2, p0, Lher/mod/HerBadgesUI$8;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$syncBtn:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$syncBtn:Landroid/widget/TextView;

    const-string v0, "\u0421\u0438\u043d\u0445\u0440..."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lher/mod/ModCloud;->fetchKnownPeersAsync(Landroid/content/Context;)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$8;->val$act:Landroid/app/Activity;

    new-instance v0, Lher/mod/HerBadgesUI$8$1;

    invoke-direct {v0, p0}, Lher/mod/HerBadgesUI$8$1;-><init>(Lher/mod/HerBadgesUI$8;)V

    const/4 v1, 0x1

    invoke-static {p1, v1, v0}, Lher/mod/HerBadgesV3;->syncAllAsync(Landroid/content/Context;ZLjava/lang/Runnable;)V

    return-void
.end method
