.class Lher/mod/HerBadgesUI$15;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Lher/mod/HerBadgesV3$InspectCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->showRedeemModal(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$infoTv:Landroid/widget/TextView;

.field final synthetic val$pal:Lher/mod/ModPrefs$Palette;

.field final synthetic val$previewBadgesRow:Landroid/widget/LinearLayout;

.field final synthetic val$previewIcon:Landroid/widget/ImageView;

.field final synthetic val$titleTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/app/Activity;Lher/mod/ModPrefs$Palette;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$15;->val$titleTv:Landroid/widget/TextView;

    iput-object p2, p0, Lher/mod/HerBadgesUI$15;->val$infoTv:Landroid/widget/TextView;

    iput-object p3, p0, Lher/mod/HerBadgesUI$15;->val$previewBadgesRow:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lher/mod/HerBadgesUI$15;->val$previewIcon:Landroid/widget/ImageView;

    iput-object p5, p0, Lher/mod/HerBadgesUI$15;->val$act:Landroid/app/Activity;

    iput-object p6, p0, Lher/mod/HerBadgesUI$15;->val$pal:Lher/mod/ModPrefs$Palette;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lher/mod/HerBadgesV3$CodeInfo;)V
    .locals 8

    iget-boolean v0, p1, Lher/mod/HerBadgesV3$CodeInfo;->ok:Z

    if-eqz v0, :cond_7

    iget-object v0, p1, Lher/mod/HerBadgesV3$CodeInfo;->titleRu:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lher/mod/HerBadgesUI$15;->val$titleTv:Landroid/widget/TextView;

    iget-object v1, p1, Lher/mod/HerBadgesV3$CodeInfo;->titleRu:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041e\u0441\u0442\u0430\u043b\u043e\u0441\u044c \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u0439: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lher/mod/HerBadgesV3$CodeInfo;->remaining:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0438\u0437 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lher/mod/HerBadgesV3$CodeInfo;->max:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p1, Lher/mod/HerBadgesV3$CodeInfo;->allowChats:Z

    if-eqz v1, :cond_1

    const-string v1, " \u2022 \u041c\u043e\u0436\u043d\u043e \u0434\u043b\u044f \u0433\u0440\u0443\u043f\u043f/\u043a\u0430\u043d\u0430\u043b\u043e\u0432"

    goto :goto_0

    :cond_1
    const-string v1, " \u2022 \u0422\u043e\u043b\u044c\u043a\u043e \u043f\u0440\u043e\u0444\u0438\u043b\u044c"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lher/mod/HerBadgesUI$15;->val$infoTv:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lher/mod/HerBadgesUI$15;->val$previewBadgesRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x0

    move v1, v0

    :goto_1
    iget-object v2, p1, Lher/mod/HerBadgesV3$CodeInfo;->presets:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_5

    iget-object v2, p1, Lher/mod/HerBadgesV3$CodeInfo;->presets:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lher/mod/HerBadgesCatalog;->get(Ljava/lang/String;)Lher/mod/HerBadgesCatalog$BadgeDef;

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_2

    :cond_2
    if-nez v1, :cond_3

    iget-object v3, p0, Lher/mod/HerBadgesUI$15;->val$previewIcon:Landroid/widget/ImageView;

    iget-object v4, p0, Lher/mod/HerBadgesUI$15;->val$act:Landroid/app/Activity;

    iget-object v5, v2, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    iget-object v6, p0, Lher/mod/HerBadgesUI$15;->val$act:Landroid/app/Activity;

    const/high16 v7, 0x42200000    # 40.0f

    invoke-static {v6, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v4, v5, v6}, Lher/mod/HerBadgesV3;->getBadgeDrawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_3
    iget-object v3, p0, Lher/mod/HerBadgesUI$15;->val$previewBadgesRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    const/4 v4, 0x1

    if-lez v3, :cond_4

    iget-object v3, p0, Lher/mod/HerBadgesUI$15;->val$previewBadgesRow:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lher/mod/HerBadgesUI$15;->val$act:Landroid/app/Activity;

    const/4 v6, 0x6

    invoke-static {v5, v6, v4}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_4
    iget-object v3, p0, Lher/mod/HerBadgesUI$15;->val$previewBadgesRow:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lher/mod/HerBadgesUI$15;->val$act:Landroid/app/Activity;

    iget-object v6, p0, Lher/mod/HerBadgesUI$15;->val$pal:Lher/mod/ModPrefs$Palette;

    invoke-static {v5, v6, v2, v4}, Lher/mod/HerBadgesUI;->access$200(Landroid/content/Context;Lher/mod/ModPrefs$Palette;Lher/mod/HerBadgesCatalog$BadgeDef;Z)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    iget-object p1, p0, Lher/mod/HerBadgesUI$15;->val$previewBadgesRow:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    if-lez p1, :cond_6

    iget-object p1, p0, Lher/mod/HerBadgesUI$15;->val$previewBadgesRow:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_6
    goto :goto_4

    :cond_7
    iget-object v0, p0, Lher/mod/HerBadgesUI$15;->val$infoTv:Landroid/widget/TextView;

    iget-object v1, p1, Lher/mod/HerBadgesV3$CodeInfo;->message:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    iget-object p1, p1, Lher/mod/HerBadgesV3$CodeInfo;->message:Ljava/lang/String;

    goto :goto_3

    :cond_8
    const-string p1, "\u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u043a\u043e\u0434 \u043f\u0435\u0440\u0435\u0434 \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u0435\u0439"

    :goto_3
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_4
    return-void
.end method
