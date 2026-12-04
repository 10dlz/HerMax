.class Lher/mod/HerPrivacy$10;
.super Ljava/lang/Object;
.source "HerPrivacy.java"

# interfaces
.implements Lher/mod/HerSheet$OnPickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerPrivacy;->showChatPickerSheet(Landroid/app/Activity;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$forVault:Z

.field final synthetic val$ids:[J

.field final synthetic val$onChanged:Ljava/lang/Runnable;

.field final synthetic val$titles:[Ljava/lang/String;


# direct methods
.method constructor <init>([JZLandroid/app/Activity;[Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerPrivacy$10;->val$ids:[J

    iput-boolean p2, p0, Lher/mod/HerPrivacy$10;->val$forVault:Z

    iput-object p3, p0, Lher/mod/HerPrivacy$10;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lher/mod/HerPrivacy$10;->val$titles:[Ljava/lang/String;

    iput-object p5, p0, Lher/mod/HerPrivacy$10;->val$onChanged:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .locals 8

    iget-object v0, p0, Lher/mod/HerPrivacy$10;->val$ids:[J

    aget-wide v2, v0, p1

    iget-boolean v0, p0, Lher/mod/HerPrivacy$10;->val$forVault:Z

    const/4 v7, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lher/mod/HerPrivacy$10;->val$act:Landroid/app/Activity;

    invoke-static {v0, v2, v3}, Lher/mod/HerPrivacy;->isChatHidden(Landroid/content/Context;J)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lher/mod/HerPrivacy$10;->val$act:Landroid/app/Activity;

    iget-object v4, p0, Lher/mod/HerPrivacy$10;->val$titles:[Ljava/lang/String;

    aget-object v5, v4, p1

    const-string v6, ""

    move v4, v0

    invoke-static/range {v1 .. v6}, Lher/mod/HerPrivacy;->setChatHidden(Landroid/content/Context;JZLjava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lher/mod/HerPrivacy$10;->val$act:Landroid/app/Activity;

    if-eqz v0, :cond_0

    const-string v0, "\u0427\u0430\u0442 \u0441\u043a\u0440\u044b\u0442 \u0432 \u0421\u0435\u0439\u0444"

    goto :goto_0

    :cond_0
    const-string v0, "\u0427\u0430\u0442 \u0432\u043e\u0437\u0432\u0440\u0430\u0449\u0451\u043d \u0438\u0437 \u0421\u0435\u0439\u0444\u0430"

    :goto_0
    invoke-static {p1, v0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_2

    :cond_1
    iget-object v0, p0, Lher/mod/HerPrivacy$10;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lher/mod/HerPrivacy$10;->val$titles:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-static {v0, v2, v3, p1}, Lher/mod/HerPrivacy;->toggleWhitelist(Landroid/content/Context;JLjava/lang/String;)V

    iget-object p1, p0, Lher/mod/HerPrivacy$10;->val$act:Landroid/app/Activity;

    invoke-static {p1, v2, v3}, Lher/mod/HerPrivacy;->isWhitelisted(Landroid/content/Context;J)Z

    move-result p1

    iget-object v0, p0, Lher/mod/HerPrivacy$10;->val$act:Landroid/app/Activity;

    if-eqz p1, :cond_2

    const-string p1, "\u0414\u043e\u0431\u0430\u0432\u043b\u0435\u043d \u0432 \u0431\u0435\u043b\u044b\u0439 \u0441\u043f\u0438\u0441\u043e\u043a Ghost"

    goto :goto_1

    :cond_2
    const-string p1, "\u0423\u0431\u0440\u0430\u043d \u0438\u0437 \u0431\u0435\u043b\u043e\u0433\u043e \u0441\u043f\u0438\u0441\u043a\u0430"

    :goto_1
    invoke-static {v0, p1, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_2
    iget-object p1, p0, Lher/mod/HerPrivacy$10;->val$onChanged:Ljava/lang/Runnable;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lher/mod/HerPrivacy$10;->val$onChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_3
    return-void
.end method
