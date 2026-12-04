.class Lher/mod/HerBadgesUI$5;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Lher/mod/HerMotion$TiltListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI;->showHolderSheet(Landroid/app/Activity;JLjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$holoBg:Landroid/graphics/drawable/Drawable;

.field final synthetic val$shimmerXY:[F


# direct methods
.method constructor <init>([FLandroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$5;->val$shimmerXY:[F

    iput-object p2, p0, Lher/mod/HerBadgesUI$5;->val$holoBg:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTilt(FFZ)V
    .locals 1

    iget-object p3, p0, Lher/mod/HerBadgesUI$5;->val$shimmerXY:[F

    const/4 v0, 0x0

    aput p1, p3, v0

    iget-object p1, p0, Lher/mod/HerBadgesUI$5;->val$shimmerXY:[F

    const/4 p3, 0x1

    aput p2, p1, p3

    iget-object p1, p0, Lher/mod/HerBadgesUI$5;->val$holoBg:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method
