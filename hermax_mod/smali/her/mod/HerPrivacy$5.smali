.class Lher/mod/HerPrivacy$5;
.super Ljava/lang/Object;
.source "HerPrivacy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerPrivacy;->showPinSetupOrVerifySheet(Landroid/app/Activity;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$d:F

.field final synthetic val$dots:[Landroid/view/View;

.field final synthetic val$entered:Ljava/lang/StringBuilder;

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(Ljava/lang/StringBuilder;[Landroid/view/View;Lher/mod/HerTheme;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerPrivacy$5;->val$entered:Ljava/lang/StringBuilder;

    iput-object p2, p0, Lher/mod/HerPrivacy$5;->val$dots:[Landroid/view/View;

    iput-object p3, p0, Lher/mod/HerPrivacy$5;->val$theme:Lher/mod/HerTheme;

    iput p4, p0, Lher/mod/HerPrivacy$5;->val$d:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_3

    iget-object v2, p0, Lher/mod/HerPrivacy$5;->val$entered:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    move v2, v0

    :goto_1
    iget-object v3, p0, Lher/mod/HerPrivacy$5;->val$dots:[Landroid/view/View;

    aget-object v3, v3, v1

    iget-object v4, p0, Lher/mod/HerPrivacy$5;->val$theme:Lher/mod/HerTheme;

    if-eqz v2, :cond_1

    iget v4, v4, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_2

    :cond_1
    iget v4, v4, Lher/mod/HerTheme;->surfaceElevated:I

    :goto_2
    if-eqz v2, :cond_2

    move v2, v0

    goto :goto_3

    :cond_2
    iget-object v2, p0, Lher/mod/HerPrivacy$5;->val$theme:Lher/mod/HerTheme;

    iget v2, v2, Lher/mod/HerTheme;->strokeSubtle:I

    :goto_3
    iget v5, p0, Lher/mod/HerPrivacy$5;->val$d:F

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/4 v6, 0x2

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v4, v2, v5}, Lher/mod/HerShapes;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method
