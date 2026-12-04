.class Lher/mod/ModGlass$3;
.super Ljava/lang/Object;
.source "ModGlass.java"

# interfaces
.implements Lher/mod/HerMotion$SpringUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/ModGlass;->applyChatInputCapsuleNow(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$capsuleBg:Landroid/graphics/drawable/Drawable;

.field final synthetic val$focusGlow:[F


# direct methods
.method constructor <init>([FLandroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/ModGlass$3;->val$focusGlow:[F

    iput-object p2, p0, Lher/mod/ModGlass$3;->val$capsuleBg:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSpringUpdate(FF)V
    .locals 1

    iget-object p2, p0, Lher/mod/ModGlass$3;->val$focusGlow:[F

    const/4 v0, 0x0

    aput p1, p2, v0

    iget-object p1, p0, Lher/mod/ModGlass$3;->val$capsuleBg:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method
