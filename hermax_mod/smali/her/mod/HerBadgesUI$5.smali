.class Lher/mod/HerBadgesUI$5;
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

.field final synthetic val$btnChat:Landroid/widget/TextView;

.field final synthetic val$btnSelf:Landroid/widget/TextView;

.field final synthetic val$chatRow:Landroid/widget/LinearLayout;

.field final synthetic val$pal:Lher/mod/ModPrefs$Palette;

.field final synthetic val$targetChat:[Z


# direct methods
.method constructor <init>([ZLandroid/widget/TextView;Landroid/app/Activity;Landroid/widget/TextView;Lher/mod/ModPrefs$Palette;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$5;->val$targetChat:[Z

    iput-object p2, p0, Lher/mod/HerBadgesUI$5;->val$btnChat:Landroid/widget/TextView;

    iput-object p3, p0, Lher/mod/HerBadgesUI$5;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lher/mod/HerBadgesUI$5;->val$btnSelf:Landroid/widget/TextView;

    iput-object p5, p0, Lher/mod/HerBadgesUI$5;->val$pal:Lher/mod/ModPrefs$Palette;

    iput-object p6, p0, Lher/mod/HerBadgesUI$5;->val$chatRow:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lher/mod/HerBadgesUI$5;->val$targetChat:[Z

    iget-object v1, p0, Lher/mod/HerBadgesUI$5;->val$btnChat:Landroid/widget/TextView;

    const/4 v2, 0x0

    if-ne p1, v1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v2

    :goto_0
    aput-boolean p1, v0, v2

    iget-object p1, p0, Lher/mod/HerBadgesUI$5;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerBadgesUI$5;->val$btnSelf:Landroid/widget/TextView;

    iget-object v1, p0, Lher/mod/HerBadgesUI$5;->val$targetChat:[Z

    aget-boolean v1, v1, v2

    if-eqz v1, :cond_1

    iget-object v1, p0, Lher/mod/HerBadgesUI$5;->val$pal:Lher/mod/ModPrefs$Palette;

    iget v1, v1, Lher/mod/ModPrefs$Palette;->surface:I

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lher/mod/HerBadgesUI$5;->val$pal:Lher/mod/ModPrefs$Palette;

    iget v1, v1, Lher/mod/ModPrefs$Palette;->accent:I

    :goto_1
    iget-object v3, p0, Lher/mod/HerBadgesUI$5;->val$targetChat:[Z

    aget-boolean v3, v3, v2

    if-eqz v3, :cond_2

    iget-object v3, p0, Lher/mod/HerBadgesUI$5;->val$pal:Lher/mod/ModPrefs$Palette;

    iget v3, v3, Lher/mod/ModPrefs$Palette;->ink:I

    goto :goto_2

    :cond_2
    iget-object v3, p0, Lher/mod/HerBadgesUI$5;->val$pal:Lher/mod/ModPrefs$Palette;

    iget v3, v3, Lher/mod/ModPrefs$Palette;->onAccent:I

    :goto_2
    invoke-static {p1, v0, v1, v3}, Lher/mod/HerBadgesUI;->access$000(Landroid/content/Context;Landroid/widget/TextView;II)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$5;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerBadgesUI$5;->val$btnChat:Landroid/widget/TextView;

    iget-object v1, p0, Lher/mod/HerBadgesUI$5;->val$targetChat:[Z

    aget-boolean v1, v1, v2

    if-eqz v1, :cond_3

    iget-object v1, p0, Lher/mod/HerBadgesUI$5;->val$pal:Lher/mod/ModPrefs$Palette;

    iget v1, v1, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_3

    :cond_3
    iget-object v1, p0, Lher/mod/HerBadgesUI$5;->val$pal:Lher/mod/ModPrefs$Palette;

    iget v1, v1, Lher/mod/ModPrefs$Palette;->surface:I

    :goto_3
    iget-object v3, p0, Lher/mod/HerBadgesUI$5;->val$targetChat:[Z

    aget-boolean v3, v3, v2

    if-eqz v3, :cond_4

    iget-object v3, p0, Lher/mod/HerBadgesUI$5;->val$pal:Lher/mod/ModPrefs$Palette;

    iget v3, v3, Lher/mod/ModPrefs$Palette;->onAccent:I

    goto :goto_4

    :cond_4
    iget-object v3, p0, Lher/mod/HerBadgesUI$5;->val$pal:Lher/mod/ModPrefs$Palette;

    iget v3, v3, Lher/mod/ModPrefs$Palette;->ink:I

    :goto_4
    invoke-static {p1, v0, v1, v3}, Lher/mod/HerBadgesUI;->access$000(Landroid/content/Context;Landroid/widget/TextView;II)V

    iget-object p1, p0, Lher/mod/HerBadgesUI$5;->val$chatRow:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lher/mod/HerBadgesUI$5;->val$targetChat:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_5

    goto :goto_5

    :cond_5
    const/16 v2, 0x8

    :goto_5
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method
