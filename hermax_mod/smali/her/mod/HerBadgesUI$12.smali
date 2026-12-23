.class Lher/mod/HerBadgesUI$12;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->showRedeemModal(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$d:F

.field final synthetic val$lastChatId:J

.field final synthetic val$selfId:J

.field final synthetic val$targetChipChat:Landroid/widget/TextView;

.field final synthetic val$targetChipSelf:Landroid/widget/TextView;

.field final synthetic val$targetIdHolder:[J

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>([JJJLandroid/widget/TextView;Lher/mod/HerTheme;FLandroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$12;->val$targetIdHolder:[J

    iput-wide p2, p0, Lher/mod/HerBadgesUI$12;->val$lastChatId:J

    iput-wide p4, p0, Lher/mod/HerBadgesUI$12;->val$selfId:J

    iput-object p6, p0, Lher/mod/HerBadgesUI$12;->val$targetChipSelf:Landroid/widget/TextView;

    iput-object p7, p0, Lher/mod/HerBadgesUI$12;->val$theme:Lher/mod/HerTheme;

    iput p8, p0, Lher/mod/HerBadgesUI$12;->val$d:F

    iput-object p9, p0, Lher/mod/HerBadgesUI$12;->val$targetChipChat:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    iget-object v0, p0, Lher/mod/HerBadgesUI$12;->val$targetIdHolder:[J

    const/4 v1, 0x0

    aget-wide v2, v0, v1

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/HerBadgesUI$12;->val$targetIdHolder:[J

    aget-wide v2, v0, v1

    iget-wide v6, p0, Lher/mod/HerBadgesUI$12;->val$lastChatId:J

    cmp-long v0, v2, v6

    if-nez v0, :cond_0

    iget-wide v2, p0, Lher/mod/HerBadgesUI$12;->val$lastChatId:J

    iget-wide v6, p0, Lher/mod/HerBadgesUI$12;->val$selfId:J

    cmp-long v0, v2, v6

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iget-object v2, p0, Lher/mod/HerBadgesUI$12;->val$targetChipSelf:Landroid/widget/TextView;

    iget-wide v6, p0, Lher/mod/HerBadgesUI$12;->val$selfId:J

    cmp-long v3, v6, v4

    const-string v6, ")"

    if-eqz v3, :cond_1

    iget-wide v7, p0, Lher/mod/HerBadgesUI$12;->val$selfId:J

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u041c\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c ("

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    const-string v3, "\u041c\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c"

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lher/mod/HerBadgesUI$12;->val$targetChipSelf:Landroid/widget/TextView;

    iget-object v3, p0, Lher/mod/HerBadgesUI$12;->val$theme:Lher/mod/HerTheme;

    if-nez v0, :cond_2

    iget v3, v3, Lher/mod/HerTheme;->onPrimaryAccent:I

    goto :goto_2

    :cond_2
    iget v3, v3, Lher/mod/HerTheme;->textSecondary:I

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, p0, Lher/mod/HerBadgesUI$12;->val$targetChipSelf:Landroid/widget/TextView;

    iget-object v3, p0, Lher/mod/HerBadgesUI$12;->val$theme:Lher/mod/HerTheme;

    if-nez v0, :cond_3

    iget v3, v3, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_3

    :cond_3
    iget v3, v3, Lher/mod/HerTheme;->surfaceElevated:I

    :goto_3
    iget-object v7, p0, Lher/mod/HerBadgesUI$12;->val$theme:Lher/mod/HerTheme;

    iget v7, v7, Lher/mod/HerTheme;->primaryContainer:I

    iget v8, p0, Lher/mod/HerBadgesUI$12;->val$d:F

    const/high16 v9, 0x41600000    # 14.0f

    mul-float/2addr v8, v9

    invoke-static {v3, v7, v1, v8}, Lher/mod/HerShapes;->rippleSquircle(IIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-wide v2, p0, Lher/mod/HerBadgesUI$12;->val$lastChatId:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_6

    iget-wide v2, p0, Lher/mod/HerBadgesUI$12;->val$lastChatId:J

    iget-wide v4, p0, Lher/mod/HerBadgesUI$12;->val$selfId:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_6

    iget-object v2, p0, Lher/mod/HerBadgesUI$12;->val$targetChipChat:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v2, p0, Lher/mod/HerBadgesUI$12;->val$targetChipChat:Landroid/widget/TextView;

    iget-wide v3, p0, Lher/mod/HerBadgesUI$12;->val$lastChatId:J

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0427\u0430\u0442 ("

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lher/mod/HerBadgesUI$12;->val$targetChipChat:Landroid/widget/TextView;

    iget-object v3, p0, Lher/mod/HerBadgesUI$12;->val$theme:Lher/mod/HerTheme;

    if-eqz v0, :cond_4

    iget v3, v3, Lher/mod/HerTheme;->onPrimaryAccent:I

    goto :goto_4

    :cond_4
    iget v3, v3, Lher/mod/HerTheme;->textSecondary:I

    :goto_4
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, p0, Lher/mod/HerBadgesUI$12;->val$targetChipChat:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lher/mod/HerBadgesUI$12;->val$theme:Lher/mod/HerTheme;

    iget v0, v0, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_5

    :cond_5
    iget-object v0, p0, Lher/mod/HerBadgesUI$12;->val$theme:Lher/mod/HerTheme;

    iget v0, v0, Lher/mod/HerTheme;->surfaceElevated:I

    :goto_5
    iget-object v3, p0, Lher/mod/HerBadgesUI$12;->val$theme:Lher/mod/HerTheme;

    iget v3, v3, Lher/mod/HerTheme;->primaryContainer:I

    iget v4, p0, Lher/mod/HerBadgesUI$12;->val$d:F

    mul-float/2addr v4, v9

    invoke-static {v0, v3, v1, v4}, Lher/mod/HerShapes;->rippleSquircle(IIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_6

    :cond_6
    iget-object v0, p0, Lher/mod/HerBadgesUI$12;->val$targetChipChat:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_6
    return-void
.end method
