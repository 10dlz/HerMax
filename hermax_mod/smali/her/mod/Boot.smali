.class public Lher/mod/Boot;
.super Landroid/content/ContentProvider;
.source "Boot.java"


# static fields
.field public static volatile app:Landroid/app/Application;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    .line 45
    const/4 p1, 0x0

    return p1
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    .line 35
    const/4 p1, 0x0

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 0

    .line 40
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()Z
    .locals 2

    .line 17
    invoke-virtual {p0}, Lher/mod/Boot;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 18
    if-eqz v0, :cond_0

    .line 19
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 20
    instance-of v1, v0, Landroid/app/Application;

    if-eqz v1, :cond_0

    .line 21
    check-cast v0, Landroid/app/Application;

    sput-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    .line 22
    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    new-instance v1, Lher/mod/Cb;

    invoke-direct {v1}, Lher/mod/Cb;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 25
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 0

    .line 30
    const/4 p1, 0x0

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    .line 50
    const/4 p1, 0x0

    return p1
.end method
