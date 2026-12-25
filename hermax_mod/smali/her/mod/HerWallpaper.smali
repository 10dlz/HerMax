.class public final Lher/mod/HerWallpaper;
.super Ljava/lang/Object;
.source "HerWallpaper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerWallpaper$WallpaperView;,
        Lher/mod/HerWallpaper$OnVal;,
        Lher/mod/HerWallpaper$PatternOverlayView;
    }
.end annotation


# static fields
.field private static final ACTIVE_ROOTS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/ViewGroup;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final ACTIVE_VIEWS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final CUSTOM_FILE:Ljava/lang/String; = "hermax_chat_bg.jpg"

.field private static final ID_CHAT_WALLPAPER:I = 0x7f6100b1

.field private static final ID_MAX_CHAT_BG:I = 0x7f0901f2

.field private static final ID_MAX_CHAT_BOTTOM:I = 0x7f0901f4

.field private static final ID_MAX_CHAT_BOTTOM_V2:I = 0x7f0901f3

.field private static final ID_MAX_CHAT_MAIN:I = 0x7f0901fb

.field private static final ID_MAX_CHAT_MESSAGES:I = 0x7f0901fe

.field private static final ID_MAX_CHAT_PINBARS:I = 0x7f0901ff

.field private static final ID_MAX_CHAT_ROOT:I = 0x7f090200

.field private static final ID_MAX_CHAT_SEARCH:I = 0x7f090201

.field private static final ID_MAX_CHAT_SUGGEST:I = 0x7f090202

.field private static final ID_MAX_CHAT_TOOLBAR:I = 0x7f090203

.field public static final MODE_LABELS:[Ljava/lang/String;

.field public static final PATTERN_LABELS:[Ljava/lang/String;

.field private static final PREF_ALPHA:Ljava/lang/String; = "her_wp_alpha"

.field private static final PREF_BLUR:Ljava/lang/String; = "her_wp_blur"

.field private static final PREF_DIM:Ljava/lang/String; = "her_wp_dim"

.field private static final PREF_MODE:Ljava/lang/String; = "her_wp_mode"

.field public static final PREF_PARALLAX:Ljava/lang/String; = "her_wp_parallax"

.field private static final PREF_PATTERN:Ljava/lang/String; = "her_wp_pattern"

.field private static final TAG_WP_WATCHER:I = 0x7f6100b2

.field private static volatile cachedBlurBmp:Landroid/graphics/Bitmap;

.field private static volatile cachedBlurDp:I

.field private static volatile cachedBlurMtime:J

.field private static volatile cachedCustomBmp:Landroid/graphics/Bitmap;

.field private static volatile cachedCustomMtime:J


# direct methods
.method static bridge synthetic -$$Nest$smloadCustomBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 0

    invoke-static {p0, p1}, Lher/mod/HerWallpaper;->loadCustomBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smstyleChip(Landroid/widget/TextView;Lher/mod/HerTheme;IFZ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lher/mod/HerWallpaper;->styleChip(Landroid/widget/TextView;Lher/mod/HerTheme;IFZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsyncOnRoot(Landroid/view/ViewGroup;)V
    .locals 0

    invoke-static {p0}, Lher/mod/HerWallpaper;->syncOnRoot(Landroid/view/ViewGroup;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 9

    const-string v7, "\u0421\u0432\u043e\u0451 \u0444\u043e\u0442\u043e"

    const-string v8, "\u041a\u0430\u043c\u0438\u043d"

    const-string v0, "\u0421\u0442\u0430\u043d\u0434\u0430\u0440\u0442"

    const-string v1, "\u0422\u0435\u043c\u0430"

    const-string v2, "\u0417\u0438\u043c\u043d\u044f\u044f \u043d\u043e\u0447\u044c"

    const-string v3, "\u0410\u0432\u0440\u043e\u0440\u0430"

    const-string v4, "\u0417\u0430\u043a\u0430\u0442"

    const-string v5, "\u041b\u0435\u0441"

    const-string v6, "AMOLED"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lher/mod/HerWallpaper;->MODE_LABELS:[Ljava/lang/String;

    const-string v0, "\u0421\u0435\u0442\u043a\u0430"

    const-string v1, "\u0422\u043e\u0447\u043a\u0438"

    const-string v2, "\u0411\u0435\u0437 \u0443\u0437\u043e\u0440\u0430"

    const-string v3, "\u0417\u0432\u0451\u0437\u0434\u044b"

    const-string v4, "\u0421\u043d\u0435\u0436\u0438\u043d\u043a\u0438"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lher/mod/HerWallpaper;->PATTERN_LABELS:[Ljava/lang/String;

    const-wide/16 v0, -0x1

    sput-wide v0, Lher/mod/HerWallpaper;->cachedCustomMtime:J

    const/4 v2, -0x1

    sput v2, Lher/mod/HerWallpaper;->cachedBlurDp:I

    sput-wide v0, Lher/mod/HerWallpaper;->cachedBlurMtime:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lher/mod/HerWallpaper;->ACTIVE_VIEWS:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lher/mod/HerWallpaper;->ACTIVE_ROOTS:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachToChatScreen(Landroid/view/View;)V
    .locals 3

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-static {p0}, Lher/mod/HerWallpaper;->registerRoot(Landroid/view/ViewGroup;)V

    :try_start_0
    invoke-static {p0}, Lher/mod/HerWallpaper;->syncOnRoot(Landroid/view/ViewGroup;)V

    new-instance v0, Lher/mod/HerWallpaper$1;

    invoke-direct {v0, p0}, Lher/mod/HerWallpaper$1;-><init>(Landroid/view/ViewGroup;)V

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    new-instance v0, Lher/mod/HerWallpaper$2;

    invoke-direct {v0, p0}, Lher/mod/HerWallpaper$2;-><init>(Landroid/view/ViewGroup;)V

    const-wide/16 v1, 0xb4

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/ViewGroup;->postDelayed(Ljava/lang/Runnable;J)Z

    new-instance v0, Lher/mod/HerWallpaper$3;

    invoke-direct {v0, p0}, Lher/mod/HerWallpaper$3;-><init>(Landroid/view/ViewGroup;)V

    const-wide/16 v1, 0x258

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/ViewGroup;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void
.end method

.method public static buildPresetDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object p0

    new-instance v0, Lher/mod/HerWallpaper$4;

    invoke-direct {v0, p1, p0}, Lher/mod/HerWallpaper$4;-><init>(ILher/mod/HerTheme;)V

    return-object v0
.end method

.method private static clamp(III)I
    .locals 0

    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static clearMessageContainerChain(Landroid/view/ViewGroup;I)V
    .locals 6

    if-eqz p0, :cond_9

    const/4 v0, 0x4

    if-gt p1, v0, :cond_9

    invoke-static {p0}, Lher/mod/HerWallpaper;->isProtectedChatChrome(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getId()I

    move-result v1

    const v2, 0x7f0901fb

    const-string v3, "RecyclerView"

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v1, v2, :cond_2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getId()I

    move-result v1

    const v2, 0x7f0901fe

    if-eq v1, v2, :cond_2

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "MessagesList"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, ".pm1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "pm1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, ".pl3"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "pl3"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v4

    goto :goto_1

    :cond_2
    :goto_0
    move v1, v5

    :goto_1
    if-nez v1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    :cond_4
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    return-void

    :cond_5
    nop

    :goto_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v4, v0, :cond_8

    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-static {v0}, Lher/mod/HerWallpaper;->isProtectedChatChrome(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_3

    :cond_6
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_7

    check-cast v0, Landroid/view/ViewGroup;

    add-int/lit8 v1, p1, 0x1

    invoke-static {v0, v1}, Lher/mod/HerWallpaper;->clearMessageContainerChain(Landroid/view/ViewGroup;I)V

    :cond_7
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_8
    return-void

    :cond_9
    :goto_4
    return-void
.end method

.method public static getAlphaPct(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_wp_alpha"

    const/16 v1, 0x64

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x14

    invoke-static {p0, v0, v1}, Lher/mod/HerWallpaper;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getBlur(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_wp_blur"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x18

    invoke-static {p0, v1, v0}, Lher/mod/HerWallpaper;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getCustomFile(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "hermax_chat_bg.jpg"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static getDim(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_wp_dim"

    const/16 v1, 0x1c

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x0

    const/16 v1, 0x55

    invoke-static {p0, v0, v1}, Lher/mod/HerWallpaper;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getMode(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_wp_mode"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static getPattern(Landroid/content/Context;)I
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_wp_pattern"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x4

    invoke-static {p0, v1, v0}, Lher/mod/HerWallpaper;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static hasCustomPhoto(Landroid/content/Context;)Z
    .locals 4

    invoke-static {p0}, Lher/mod/HerWallpaper;->getCustomFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x64

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static importCustomWallpaper(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 7

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_b

    if-nez p1, :cond_0

    goto/16 :goto_4

    :cond_0
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3

    if-nez v3, :cond_2

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    :cond_1
    return v0

    :cond_2
    const/4 v4, 0x0

    :try_start_1
    invoke-static {v3, v4, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-eqz v3, :cond_3

    :try_start_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    :cond_3
    nop

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v1, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v3, v2

    :goto_0
    div-int v5, v1, v3

    const/16 v6, 0x5a0

    if-le v5, v6, :cond_4

    mul-int/lit8 v3, v3, 0x2

    goto :goto_0

    :cond_4
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-nez p1, :cond_6

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    :cond_5
    return v0

    :cond_6
    :try_start_3
    invoke-static {p1, v4, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p1, :cond_7

    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_7
    if-nez v1, :cond_8

    return v0

    :cond_8
    invoke-static {p0}, Lher/mod/HerWallpaper;->getCustomFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    :try_start_5
    sget-object p1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x58

    invoke-virtual {v1, p1, v5, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    sput-object v4, Lher/mod/HerWallpaper;->cachedCustomBmp:Landroid/graphics/Bitmap;

    const-wide/16 v3, -0x1

    sput-wide v3, Lher/mod/HerWallpaper;->cachedCustomMtime:J

    const-string p1, "her_wp_mode"

    const/4 v1, 0x7

    invoke-static {p0, p1, v1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {}, Lher/mod/HerWallpaper;->refreshActiveViews()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    return v2

    :catchall_0
    move-exception p0

    :try_start_7
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_8
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    :catchall_2
    move-exception p0

    if-eqz p1, :cond_9

    :try_start_9
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    :try_start_a
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_2
    throw p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    :catchall_4
    move-exception p0

    if-eqz v3, :cond_a

    :try_start_b
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_3

    :catchall_5
    move-exception p1

    :try_start_c
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    :goto_3
    throw p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    :catchall_6
    move-exception p0

    return v0

    :cond_b
    :goto_4
    return v0
.end method

.method public static isParallaxOn(Landroid/content/Context;)Z
    .locals 2

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "her_wp_parallax"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static isProtectedChatChrome(Landroid/view/View;)Z
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result p0

    const v0, 0x7f090203

    if-eq p0, v0, :cond_1

    const v0, 0x7f0901f4

    if-eq p0, v0, :cond_1

    const v0, 0x7f0901f3

    if-eq p0, v0, :cond_1

    const v0, 0x7f0901ff

    if-eq p0, v0, :cond_1

    const v0, 0x7f090201

    if-eq p0, v0, :cond_1

    const v0, 0x7f090202

    if-eq p0, v0, :cond_1

    const v0, 0x7f6100b1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static loadCustomBitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 7

    invoke-static {p0}, Lher/mod/HerWallpaper;->getCustomFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    sget-object v0, Lher/mod/HerWallpaper;->cachedCustomBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    sget-object v0, Lher/mod/HerWallpaper;->cachedCustomBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    sget-wide v4, Lher/mod/HerWallpaper;->cachedCustomMtime:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_3

    :cond_1
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_2

    sput-object p0, Lher/mod/HerWallpaper;->cachedCustomBmp:Landroid/graphics/Bitmap;

    sput-wide v2, Lher/mod/HerWallpaper;->cachedCustomMtime:J

    sput-object v1, Lher/mod/HerWallpaper;->cachedBlurBmp:Landroid/graphics/Bitmap;

    const/4 p0, -0x1

    sput p0, Lher/mod/HerWallpaper;->cachedBlurDp:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_2
    nop

    :cond_3
    sget-object p0, Lher/mod/HerWallpaper;->cachedCustomBmp:Landroid/graphics/Bitmap;

    if-nez p0, :cond_4

    return-object v1

    :cond_4
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1f

    if-ge p0, v0, :cond_7

    if-lez p1, :cond_7

    sget-object p0, Lher/mod/HerWallpaper;->cachedBlurBmp:Landroid/graphics/Bitmap;

    if-eqz p0, :cond_5

    sget-object p0, Lher/mod/HerWallpaper;->cachedBlurBmp:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_5

    sget p0, Lher/mod/HerWallpaper;->cachedBlurDp:I

    if-ne p0, p1, :cond_5

    sget-wide v0, Lher/mod/HerWallpaper;->cachedBlurMtime:J

    cmp-long p0, v0, v2

    if-nez p0, :cond_5

    sget-object p0, Lher/mod/HerWallpaper;->cachedBlurBmp:Landroid/graphics/Bitmap;

    return-object p0

    :cond_5
    :try_start_1
    sget-object p0, Lher/mod/HerWallpaper;->cachedCustomBmp:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    sget-object v0, Lher/mod/HerWallpaper;->cachedCustomBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v1, p1

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v1, v4

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v1, v4

    int-to-float v4, p0

    div-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/16 v5, 0x18

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v6, v0

    div-float/2addr v6, v1

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    sget-object v5, Lher/mod/HerWallpaper;->cachedCustomBmp:Landroid/graphics/Bitmap;

    const/4 v6, 0x1

    invoke-static {v5, v4, v1, v6}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v1, p0, v0, v6}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eq v1, p0, :cond_6

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_6
    sput-object p0, Lher/mod/HerWallpaper;->cachedBlurBmp:Landroid/graphics/Bitmap;

    sput p1, Lher/mod/HerWallpaper;->cachedBlurDp:I

    sput-wide v2, Lher/mod/HerWallpaper;->cachedBlurMtime:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    :cond_7
    sget-object p0, Lher/mod/HerWallpaper;->cachedCustomBmp:Landroid/graphics/Bitmap;

    return-object p0

    :catchall_1
    move-exception p0

    return-object v1
.end method

.method private static makeFillLp(Landroid/view/ViewGroup;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    instance-of p0, p0, Landroid/widget/FrameLayout;

    const/4 v0, -0x1

    if-eqz p0, :cond_0

    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object p0

    :cond_0
    new-instance p0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p0, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    return-object p0
.end method

.method private static makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p0, p1, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p0, 0x41400000    # 12.0f

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p0, "sans-serif-medium"

    const/4 p1, 0x1

    invoke-static {p0, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p0, 0x41200000    # 10.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/high16 p1, 0x40c00000    # 6.0f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 p2, 0x0

    invoke-virtual {v1, p2, p0, p2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v1
.end method

.method private static makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IILjava/lang/String;Lher/mod/HerWallpaper$OnVal;)Landroid/view/View;
    .locals 8

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-static/range {v0 .. v7}, Lher/mod/HerWallpaper;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IILjava/lang/String;Lher/mod/HerWallpaper$OnVal;I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IILjava/lang/String;Lher/mod/HerWallpaper$OnVal;I)Landroid/view/View;
    .locals 7

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    move-object v2, p1

    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    add-int v3, p3, p7

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, v2, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p1, v4, v4, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/SeekBar;

    invoke-direct {v2, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/high16 p0, 0x42080000    # 34.0f

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/SeekBar;->setMinimumHeight(I)V

    invoke-virtual {v2, p4}, Landroid/widget/SeekBar;->setMax(I)V

    invoke-static {p3, v4, p4}, Lher/mod/HerWallpaper;->clamp(III)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/SeekBar;->setProgress(I)V

    new-instance p0, Lher/mod/HerWallpaper$14;

    move-object p4, p5

    move-object p5, p6

    move p3, p7

    invoke-direct/range {p0 .. p5}, Lher/mod/HerWallpaper$14;-><init>(Landroid/widget/TextView;Ljava/lang/String;ILjava/lang/String;Lher/mod/HerWallpaper$OnVal;)V

    invoke-virtual {v2, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method private static makeWrapChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;
    .locals 14

    move-object/from16 v0, p2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v6, v1, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v5

    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    invoke-virtual {v1, v9}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    array-length v2, v0

    new-array v3, v2, [Landroid/widget/TextView;

    move v7, v9

    :goto_0
    array-length v2, v0

    if-ge v7, v2, :cond_1

    nop

    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v2, v0, v7

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x1

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    const v4, 0x41433333    # 12.2f

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v4, 0x41400000    # 12.0f

    mul-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/high16 v12, 0x41000000    # 8.0f

    mul-float/2addr v12, v6

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-virtual {v11, v8, v13, v4, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    move/from16 v12, p3

    if-ne v7, v12, :cond_0

    goto :goto_1

    :cond_0
    move v2, v9

    :goto_1
    invoke-static {v11, p1, v5, v6, v2}, Lher/mod/HerWallpaper;->styleChip(Landroid/widget/TextView;Lher/mod/HerTheme;IFZ)V

    new-instance v2, Lher/mod/HerWallpaper$13;

    move-object v4, p1

    move-object/from16 v8, p4

    invoke-direct/range {v2 .. v8}, Lher/mod/HerWallpaper$13;-><init>([Landroid/widget/TextView;Lher/mod/HerTheme;IFILher/mod/HerSheet$OnPickListener;)V

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    aput-object v11, v3, v7

    invoke-virtual {v10, v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v1, v10}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method public static refreshActiveViews()V
    .locals 4

    sget-object v0, Lher/mod/HerWallpaper;->ACTIVE_ROOTS:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lher/mod/HerWallpaper;->ACTIVE_ROOTS:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_2

    sget-object v2, Lher/mod/HerWallpaper;->ACTIVE_ROOTS:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {v2}, Lher/mod/HerWallpaper;->syncOnRoot(Landroid/view/ViewGroup;)V

    goto :goto_2

    :cond_1
    :goto_1
    sget-object v2, Lher/mod/HerWallpaper;->ACTIVE_ROOTS:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :goto_2
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    sget-object v1, Lher/mod/HerWallpaper;->ACTIVE_VIEWS:Ljava/util/List;

    monitor-enter v1

    :try_start_1
    sget-object v0, Lher/mod/HerWallpaper;->ACTIVE_VIEWS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_3
    if-ltz v0, :cond_6

    sget-object v2, Lher/mod/HerWallpaper;->ACTIVE_VIEWS:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_4

    :cond_3
    instance-of v3, v2, Lher/mod/HerWallpaper$WallpaperView;

    if-eqz v3, :cond_5

    check-cast v2, Lher/mod/HerWallpaper$WallpaperView;

    invoke-virtual {v2}, Lher/mod/HerWallpaper$WallpaperView;->reloadConfig()V

    goto :goto_5

    :cond_4
    :goto_4
    sget-object v2, Lher/mod/HerWallpaper;->ACTIVE_VIEWS:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_5
    :goto_5
    add-int/lit8 v0, v0, -0x1

    goto :goto_3

    :cond_6
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :catchall_1
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method private static registerRoot(Landroid/view/ViewGroup;)V
    .locals 5

    sget-object v0, Lher/mod/HerWallpaper;->ACTIVE_ROOTS:Ljava/util/List;

    monitor-enter v0

    nop

    :try_start_0
    sget-object v1, Lher/mod/HerWallpaper;->ACTIVE_ROOTS:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    :goto_0
    if-ltz v1, :cond_2

    sget-object v4, Lher/mod/HerWallpaper;->ACTIVE_ROOTS:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    if-nez v4, :cond_0

    sget-object v4, Lher/mod/HerWallpaper;->ACTIVE_ROOTS:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    if-ne v4, p0, :cond_1

    move v3, v2

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_2
    if-nez v3, :cond_3

    sget-object v1, Lher/mod/HerWallpaper;->ACTIVE_ROOTS:Ljava/util/List;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static showWallpaperSheet(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 22

    move-object/from16 v0, p0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static {v0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v7

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v8, v1, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x2

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v9

    const/4 v10, 0x1

    invoke-static {v0, v10}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v3

    invoke-static {v0, v7, v10}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v11

    const-string v1, "\u041e\u0431\u043e\u0438 \u0447\u0430\u0442\u043e\u0432"

    const-string v2, "\u0424\u043e\u043d \u043f\u043e\u0434 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f\u043c\u0438, \u0443\u0437\u043e\u0440, \u0437\u0430\u0442\u0435\u043c\u043d\u0435\u043d\u0438\u0435 \u0438 \u0440\u0430\u0437\u043c\u044b\u0442\u0438\u0435. \u041f\u0440\u0438\u043c\u0435\u043d\u044f\u0435\u0442\u0441\u044f \u043c\u0433\u043d\u043e\u0432\u0435\u043d\u043d\u043e."

    invoke-static {v11, v7, v1, v2}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v10}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    const/high16 v2, 0x42c40000    # 98.0f

    mul-float/2addr v2, v8

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setMinimumHeight(I)V

    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget v4, v7, Lher/mod/HerTheme;->surfaceElevated:I

    iget v5, v7, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v6, 0x41a00000    # 20.0f

    mul-float/2addr v6, v8

    invoke-static {v4, v5, v9, v6}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Lher/mod/HerWallpaper$WallpaperView;

    invoke-direct {v5, v0}, Lher/mod/HerWallpaper$WallpaperView;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v4, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41600000    # 14.0f

    mul-float/2addr v4, v8

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/high16 v13, 0x41400000    # 12.0f

    mul-float v14, v8, v13

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {v2, v6, v15, v12, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v10, "\u041f\u0440\u0438\u0432\u0435\u0442! \u041a\u0430\u043a \u043d\u043e\u0432\u044b\u0435 \u043e\u0431\u043e\u0438?"

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v10, 0x1

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget v10, v7, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v10

    const/high16 v12, 0x40c00000    # 6.0f

    mul-float/2addr v12, v8

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v13

    move-object/from16 v16, v3

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v6, v10, v15, v13, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v3, v7, Lher/mod/HerTheme;->surfaceCard:I

    iget v10, v7, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-static {v3, v10, v9, v4}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v3, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const v13, 0x800003

    iput v13, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/high16 v13, 0x41000000    # 8.0f

    mul-float/2addr v13, v8

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v15

    iput v15, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v2, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "\u0412\u044b\u0433\u043b\u044f\u0434\u044f\u0442 \u0447\u0438\u0441\u0442\u043e, 0 \u043b\u0430\u0433\u043e\u0432"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget v6, v7, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v10

    move-object/from16 v17, v5

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v3, v6, v15, v10, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v5, v7, Lher/mod/HerTheme;->primaryAccent:I

    const/4 v10, 0x0

    invoke-static {v5, v10, v10, v4}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const v6, 0x800005

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v15, 0x10

    const/4 v4, -0x1

    invoke-direct {v3, v4, v5, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42e00000    # 112.0f

    mul-float/2addr v3, v8

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41200000    # 10.0f

    mul-float v18, v8, v3

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v11, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v10}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v0}, Lher/mod/HerWallpaper;->getMode(Landroid/content/Context;)I

    move-result v3

    filled-new-array {v3}, [I

    move-result-object v4

    invoke-static {v0}, Lher/mod/HerWallpaper;->getPattern(Landroid/content/Context;)I

    move-result v3

    filled-new-array {v3}, [I

    move-result-object v3

    const-string v5, "\u0424\u043e\u043d \u0447\u0430\u0442\u0430"

    invoke-static {v0, v7, v5}, Lher/mod/HerWallpaper;->makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    sget-object v5, Lher/mod/HerWallpaper;->MODE_LABELS:[Ljava/lang/String;

    aget v6, v4, v10

    new-instance v0, Lher/mod/HerWallpaper$5;

    move-object/from16 v19, v1

    move-object v15, v2

    move/from16 v20, v8

    move/from16 v21, v12

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v8, v5

    move v12, v6

    move-object/from16 v5, v17

    move-object/from16 v6, p2

    move/from16 v17, v10

    move-object v10, v3

    move-object/from16 v3, v16

    invoke-direct/range {v0 .. v6}, Lher/mod/HerWallpaper$5;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;Landroid/app/Dialog;[ILher/mod/HerWallpaper$WallpaperView;Ljava/lang/Runnable;)V

    move-object v2, v0

    move-object v0, v1

    move-object v1, v5

    invoke-static {v0, v7, v8, v12, v2}, Lher/mod/HerWallpaper;->makeWrapChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u041f\u043e\u0432\u0435\u0440\u0445\u043d\u043e\u0441\u0442\u043d\u044b\u0439 \u0443\u0437\u043e\u0440"

    invoke-static {v0, v7, v2}, Lher/mod/HerWallpaper;->makeLabel(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    sget-object v2, Lher/mod/HerWallpaper;->PATTERN_LABELS:[Ljava/lang/String;

    aget v4, v10, v17

    new-instance v5, Lher/mod/HerWallpaper$6;

    invoke-direct {v5, v10, v0, v1}, Lher/mod/HerWallpaper$6;-><init>([ILandroid/app/Activity;Lher/mod/HerWallpaper$WallpaperView;)V

    invoke-static {v0, v7, v2, v4, v5}, Lher/mod/HerWallpaper;->makeWrapChips(Landroid/content/Context;Lher/mod/HerTheme;[Ljava/lang/String;ILher/mod/HerSheet$OnPickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v2, v3

    invoke-static {v0}, Lher/mod/HerWallpaper;->getDim(Landroid/content/Context;)I

    move-result v3

    new-instance v6, Lher/mod/HerWallpaper$7;

    invoke-direct {v6, v0, v1}, Lher/mod/HerWallpaper$7;-><init>(Landroid/app/Activity;Lher/mod/HerWallpaper$WallpaperView;)V

    move-object v4, v2

    const-string v2, "\u0417\u0430\u0442\u0435\u043c\u043d\u0435\u043d\u0438\u0435"

    move-object v5, v4

    const/16 v4, 0x55

    move-object v8, v5

    const-string v5, "%"

    move-object v10, v1

    move-object v1, v7

    invoke-static/range {v0 .. v6}, Lher/mod/HerWallpaper;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IILjava/lang/String;Lher/mod/HerWallpaper$OnVal;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lher/mod/HerWallpaper;->getBlur(Landroid/content/Context;)I

    move-result v3

    new-instance v6, Lher/mod/HerWallpaper$8;

    invoke-direct {v6, v0, v10}, Lher/mod/HerWallpaper$8;-><init>(Landroid/app/Activity;Lher/mod/HerWallpaper$WallpaperView;)V

    const-string v2, "\u0420\u0430\u0437\u043c\u044b\u0442\u0438\u0435 (Android 12+)"

    const/16 v4, 0x18

    const-string v5, " dp"

    invoke-static/range {v0 .. v6}, Lher/mod/HerWallpaper;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IILjava/lang/String;Lher/mod/HerWallpaper$OnVal;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v0}, Lher/mod/HerWallpaper;->getAlphaPct(Landroid/content/Context;)I

    move-result v2

    add-int/lit8 v3, v2, -0x14

    new-instance v6, Lher/mod/HerWallpaper$9;

    invoke-direct {v6, v0, v10}, Lher/mod/HerWallpaper$9;-><init>(Landroid/app/Activity;Lher/mod/HerWallpaper$WallpaperView;)V

    const/16 v7, 0x14

    const-string v2, "\u041d\u0430\u0441\u044b\u0449\u0435\u043d\u043d\u043e\u0441\u0442\u044c / \u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c"

    const/16 v4, 0x50

    const-string v5, "%"

    invoke-static/range {v0 .. v7}, Lher/mod/HerWallpaper;->makeSlider(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;IILjava/lang/String;Lher/mod/HerWallpaper$OnVal;I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move/from16 v3, v17

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v3, v1, Lher/mod/HerTheme;->surfaceElevated:I

    iget v4, v1, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v5, 0x41800000    # 16.0f

    mul-float v5, v5, v20

    invoke-static {v3, v4, v9, v5}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u0416\u0438\u0432\u043e\u0439 \u043f\u0430\u0440\u0430\u043b\u043b\u0430\u043a\u0441"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v5, v1, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41580000    # 13.5f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v5, "sans-serif-medium"

    const/4 v6, 0x1

    invoke-static {v5, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\u041e\u0431\u043e\u0438 \u043f\u043b\u0430\u0432\u043d\u043e \u0441\u043c\u0435\u0449\u0430\u044e\u0442\u0441\u044f \u043f\u0440\u0438 \u043d\u0430\u043a\u043b\u043e\u043d\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v5, v1, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const v5, 0x4134cccd    # 11.3f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    const/4 v7, 0x0

    invoke-direct {v4, v7, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42480000    # 50.0f

    mul-float v4, v4, v20

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v6, 0x41f00000    # 30.0f

    mul-float v6, v6, v20

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    new-instance v4, Lher/mod/HerSwitch;

    invoke-static {v0}, Lher/mod/HerWallpaper;->isParallaxOn(Landroid/content/Context;)Z

    move-result v6

    invoke-direct {v4, v0, v1, v6}, Lher/mod/HerSwitch;-><init>(Landroid/content/Context;Lher/mod/HerTheme;Z)V

    new-instance v6, Lher/mod/HerWallpaper$10;

    invoke-direct {v6, v0, v10}, Lher/mod/HerWallpaper$10;-><init>(Landroid/app/Activity;Lher/mod/HerWallpaper$WallpaperView;)V

    invoke-virtual {v4, v6}, Lher/mod/HerSwitch;->setOnCheckedChangeListener(Lher/mod/HerSwitch$OnCheckedChangeListener;)V

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v15, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v2, v19

    invoke-virtual {v2, v15}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    const/16 v3, 0x13b

    invoke-static {v0, v3}, Lher/mod/HerSheet;->resolveMaxBodyHeight(Landroid/content/Context;I)I

    move-result v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v4, v6, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v2, v3, v4, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Lher/mod/HerWallpaper$11;

    move-object/from16 v6, p1

    invoke-direct {v4, v8, v6}, Lher/mod/HerWallpaper$11;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    const-string v6, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0444\u043e\u0442\u043e"

    const/4 v10, 0x1

    invoke-static {v0, v1, v6, v10, v4}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    new-instance v6, Lher/mod/HerWallpaper$12;

    move-object/from16 v7, p2

    invoke-direct {v6, v8, v7}, Lher/mod/HerWallpaper$12;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    const-string v7, "\u0413\u043e\u0442\u043e\u0432\u043e"

    invoke-static {v0, v1, v7, v3, v6}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v1, v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v11}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    const/4 v6, 0x1

    invoke-static {v8, v11, v6}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static styleChip(Landroid/widget/TextView;Lher/mod/HerTheme;IFZ)V
    .locals 2

    if-eqz p4, :cond_0

    iget v0, p1, Lher/mod/HerTheme;->onPrimaryAccent:I

    goto :goto_0

    :cond_0
    iget v0, p1, Lher/mod/HerTheme;->textPrimary:I

    :goto_0
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v0, "sans-serif-medium"

    invoke-static {v0, p4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    nop

    if-eqz p4, :cond_1

    iget v0, p1, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_1

    :cond_1
    iget v0, p1, Lher/mod/HerTheme;->surfaceElevated:I

    :goto_1
    iget v1, p1, Lher/mod/HerTheme;->primaryContainer:I

    if-eqz p4, :cond_2

    const/4 p1, 0x0

    goto :goto_2

    :cond_2
    iget p1, p1, Lher/mod/HerTheme;->strokeSubtle:I

    :goto_2
    const p4, 0x4479c000    # 999.0f

    mul-float/2addr p3, p4

    invoke-static {v0, v1, p1, p2, p3}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static syncNativeLayerVisibility(Landroid/view/ViewGroup;)V
    .locals 7

    :try_start_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerWallpaper;->getMode(Landroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f0901f2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_1
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    const v2, 0x7f090200

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_2
    const v2, 0x7f0901fb

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_3

    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v2, v1}, Lher/mod/HerWallpaper;->clearMessageContainerChain(Landroid/view/ViewGroup;I)V

    :cond_3
    const v2, 0x7f0901fe

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p0

    instance-of v3, p0, Landroid/view/ViewGroup;

    if-eqz v3, :cond_4

    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0, v1}, Lher/mod/HerWallpaper;->clearMessageContainerChain(Landroid/view/ViewGroup;I)V

    :cond_4
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/view/ViewGroup;

    if-eqz p0, :cond_8

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    move v3, v1

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_8

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_7

    if-eq v4, v0, :cond_7

    invoke-static {v4}, Lher/mod/HerWallpaper;->isProtectedChatChrome(Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".pl3"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "pl3"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    invoke-virtual {v4, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_7

    :cond_6
    invoke-virtual {v4, v1}, Landroid/view/View;->setBackgroundColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_7
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_8
    nop

    return-void
.end method

.method private static syncOnRoot(Landroid/view/ViewGroup;)V
    .locals 8

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-static {v0}, Lher/mod/HerWallpaper;->getMode(Landroid/content/Context;)I

    move-result v1

    const v2, 0x7f0901f2

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f6100b1

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v4

    const/4 v5, 0x0

    if-nez v1, :cond_4

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/view/ViewGroup;

    if-eqz p0, :cond_2

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-virtual {v2, p0}, Landroid/view/View;->setAlpha(F)V

    :cond_3
    return-void

    :cond_4
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_5

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_5
    move-object v1, p0

    :goto_0
    if-eqz v2, :cond_6

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_6
    move v6, v5

    :goto_1
    if-gez v6, :cond_7

    move v6, v5

    :cond_7
    instance-of v7, v4, Lher/mod/HerWallpaper$WallpaperView;

    if-eqz v7, :cond_b

    check-cast v4, Lher/mod/HerWallpaper$WallpaperView;

    invoke-virtual {v4}, Lher/mod/HerWallpaper$WallpaperView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eq v0, v1, :cond_9

    invoke-virtual {v4}, Lher/mod/HerWallpaper$WallpaperView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_8

    invoke-virtual {v4}, Lher/mod/HerWallpaper$WallpaperView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_8
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1}, Lher/mod/HerWallpaper;->makeFillLp(Landroid/view/ViewGroup;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v4, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    :cond_9
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    if-eqz v2, :cond_a

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v3

    if-gt v0, v3, :cond_a

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1}, Lher/mod/HerWallpaper;->makeFillLp(Landroid/view/ViewGroup;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v4, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    :cond_a
    :goto_2
    invoke-virtual {v4}, Lher/mod/HerWallpaper$WallpaperView;->reloadConfig()V

    goto :goto_3

    :cond_b
    if-eqz v4, :cond_c

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_c

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_c
    new-instance v2, Lher/mod/HerWallpaper$WallpaperView;

    invoke-direct {v2, v0}, Lher/mod/HerWallpaper$WallpaperView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Lher/mod/HerWallpaper$WallpaperView;->setId(I)V

    invoke-virtual {v2, v5}, Lher/mod/HerWallpaper$WallpaperView;->setClickable(Z)V

    invoke-virtual {v2, v5}, Lher/mod/HerWallpaper$WallpaperView;->setFocusable(Z)V

    const/4 v0, 0x2

    invoke-virtual {v2, v0}, Lher/mod/HerWallpaper$WallpaperView;->setImportantForAccessibility(I)V

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1}, Lher/mod/HerWallpaper;->makeFillLp(Landroid/view/ViewGroup;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    sget-object v0, Lher/mod/HerWallpaper;->ACTIVE_VIEWS:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lher/mod/HerWallpaper;->ACTIVE_VIEWS:Ljava/util/List;

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_3
    invoke-static {p0}, Lher/mod/HerWallpaper;->syncNativeLayerVisibility(Landroid/view/ViewGroup;)V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
