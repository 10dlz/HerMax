.class Lher/mod/HerWallpaper$5;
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

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$mini:Lher/mod/HerWallpaper$WallpaperView;

.field final synthetic val$onChanged:Ljava/lang/Runnable;

.field final synthetic val$onPickImage:Ljava/lang/Runnable;

.field final synthetic val$selMode:[I


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;Landroid/app/Dialog;[ILher/mod/HerWallpaper$WallpaperView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerWallpaper$5;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerWallpaper$5;->val$onPickImage:Ljava/lang/Runnable;

    iput-object p3, p0, Lher/mod/HerWallpaper$5;->val$dlg:Landroid/app/Dialog;

    iput-object p4, p0, Lher/mod/HerWallpaper$5;->val$selMode:[I

    iput-object p5, p0, Lher/mod/HerWallpaper$5;->val$mini:Lher/mod/HerWallpaper$WallpaperView;

    iput-object p6, p0, Lher/mod/HerWallpaper$5;->val$onChanged:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPick(I)V
    .locals 2

    const/4 v0, 0x7

    const/4 v1, 0x0

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lher/mod/HerWallpaper$5;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lher/mod/HerWallpaper;->hasCustomPhoto(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p1, p0, Lher/mod/HerWallpaper$5;->val$onPickImage:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lher/mod/HerWallpaper$5;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p1, p0, Lher/mod/HerWallpaper$5;->val$onPickImage:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_0
    iget-object p1, p0, Lher/mod/HerWallpaper$5;->val$act:Landroid/app/Activity;

    const-string v0, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0444\u043e\u0442\u043e \u0438\u0437 \u0433\u0430\u043b\u0435\u0440\u0435\u0438"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1
    iget-object v0, p0, Lher/mod/HerWallpaper$5;->val$selMode:[I

    aput p1, v0, v1

    iget-object v0, p0, Lher/mod/HerWallpaper$5;->val$act:Landroid/app/Activity;

    const-string v1, "her_wp_mode"

    invoke-static {v0, v1, p1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    iget-object p1, p0, Lher/mod/HerWallpaper$5;->val$mini:Lher/mod/HerWallpaper$WallpaperView;

    invoke-virtual {p1}, Lher/mod/HerWallpaper$WallpaperView;->reloadConfig()V

    invoke-static {}, Lher/mod/HerWallpaper;->refreshActiveViews()V

    iget-object p1, p0, Lher/mod/HerWallpaper$5;->val$onChanged:Ljava/lang/Runnable;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lher/mod/HerWallpaper$5;->val$onChanged:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_2
    return-void
.end method
