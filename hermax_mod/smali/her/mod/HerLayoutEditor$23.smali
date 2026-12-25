.class Lher/mod/HerLayoutEditor$23;
.super Ljava/lang/Object;
.source "HerLayoutEditor.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerLayoutEditor;->showDragOverlay(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$garlandHandle:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerLayoutEditor$23;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerLayoutEditor$23;->val$garlandHandle:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lher/mod/HerLayoutEditor$23;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lher/mod/HerLayoutEditor;->getGarlandScalePct(Landroid/content/Context;)I

    move-result p1

    add-int/lit8 p1, p1, -0xa

    const/16 v0, 0x32

    const/16 v1, 0x82

    invoke-static {p1, v0, v1}, Lher/mod/HerLayoutEditor;->-$$Nest$smclamp(III)I

    move-result p1

    iget-object v0, p0, Lher/mod/HerLayoutEditor$23;->val$act:Landroid/app/Activity;

    const-string v1, "her_ly_garland_sc"

    invoke-static {v0, v1, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    iget-object v0, p0, Lher/mod/HerLayoutEditor$23;->val$garlandHandle:Landroid/widget/TextView;

    iget-object v1, p0, Lher/mod/HerLayoutEditor$23;->val$act:Landroid/app/Activity;

    invoke-static {v1}, Lher/mod/HerLayoutEditor;->getGarlandOffsetYDp(Landroid/content/Context;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u2195 \u041b\u0435\u043d\u0442\u0430 ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " dp \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "%)"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Lher/mod/HerSceneFX;->refreshAll()V

    return-void
.end method
