.class Lher/mod/HerWallpaper$6;
.super Ljava/lang/Object;
.source "HerWallpaper.java"

# interfaces
.implements Lher/mod/HerSheet$OnPickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerWallpaper;->showWallpaperSheet(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$mini:Lher/mod/HerWallpaper$WallpaperView;

.field final synthetic val$selPattern:[I


# direct methods
.method constructor <init>([ILandroid/app/Activity;Lher/mod/HerWallpaper$WallpaperView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerWallpaper$6;->val$selPattern:[I

    iput-object p2, p0, Lher/mod/HerWallpaper$6;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lher/mod/HerWallpaper$6;->val$mini:Lher/mod/HerWallpaper$WallpaperView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .locals 2

    iget-object v0, p0, Lher/mod/HerWallpaper$6;->val$selPattern:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    iget-object v0, p0, Lher/mod/HerWallpaper$6;->val$act:Landroid/app/Activity;

    const-string v1, "her_wp_pattern"

    invoke-static {v0, v1, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    iget-object p1, p0, Lher/mod/HerWallpaper$6;->val$mini:Lher/mod/HerWallpaper$WallpaperView;

    invoke-virtual {p1}, Lher/mod/HerWallpaper$WallpaperView;->reloadConfig()V

    invoke-static {}, Lher/mod/HerWallpaper;->refreshActiveViews()V

    return-void
.end method
