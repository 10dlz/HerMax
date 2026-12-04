.class Lher/mod/HerAyuPro$5;
.super Ljava/lang/Object;
.source "HerAyuPro.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerAyuPro;->showEditHistorySheet(Landroid/app/Activity;JJJLjava/lang/String;Ljava/lang/String;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$rev:Lher/mod/HerAyuPro$EditRevision;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lher/mod/HerAyuPro$EditRevision;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerAyuPro$5;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerAyuPro$5;->val$rev:Lher/mod/HerAyuPro$EditRevision;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-static {p1}, Lher/mod/HerMotion;->hapticTick(Landroid/view/View;)V

    iget-object p1, p0, Lher/mod/HerAyuPro$5;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lher/mod/HerAyuPro$5;->val$rev:Lher/mod/HerAyuPro$EditRevision;

    iget-object v0, v0, Lher/mod/HerAyuPro$EditRevision;->text:Ljava/lang/String;

    const-string v1, "\u0412\u0435\u0440\u0441\u0438\u044f \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u0430"

    const-string v2, "HerMax Edit"

    invoke-static {p1, v2, v0, v1}, Lher/mod/ModCore;->copyToClipboard(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
