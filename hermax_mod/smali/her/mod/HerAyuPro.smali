.class public final Lher/mod/HerAyuPro;
.super Ljava/lang/Object;
.source "HerAyuPro.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerAyuPro$BubbleCellCache;,
        Lher/mod/HerAyuPro$MediaVaultItem;,
        Lher/mod/HerAyuPro$EditRevision;
    }
.end annotation


# static fields
.field private static final EDIT_HISTORY:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lher/mod/HerAyuPro$EditRevision;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final LIVE_DELETED_SNIPPETS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAIN:Landroid/os/Handler;

.field public static final MARK_DELETED:Ljava/lang/String; = "\u2063\u200d"

.field public static final MARK_EDITED:Ljava/lang/String; = "\u2063\u200e"

.field public static final MEDIA_NONE:I = 0x0

.field public static final MEDIA_PHOTO:I = 0x1

.field public static final MEDIA_ROUND:I = 0x4

.field private static final MEDIA_VAULT:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lher/mod/HerAyuPro$MediaVaultItem;",
            ">;"
        }
    .end annotation
.end field

.field public static final MEDIA_VIDEO:I = 0x3

.field public static final MEDIA_VOICE:I = 0x2

.field private static final TAG_BUBBLE_STATE:I = 0x7f610091

.field private static final VAULT_POOL:Ljava/util/concurrent/ExecutorService;

.field private static volatile activeVoicePlayer:Landroid/media/MediaPlayer;

.field private static volatile fK5bAttaches:Ljava/lang/reflect/Field;

.field private static volatile fK5bChat:Ljava/lang/reflect/Field;

.field private static volatile fK5bLocal:Ljava/lang/reflect/Field;

.field private static volatile fK5bSender:Ljava/lang/reflect/Field;

.field private static volatile fK5bServer:Ljava/lang/reflect/Field;

.field private static volatile fK5bText:Ljava/lang/reflect/Field;

.field private static volatile fK5bTime:Ljava/lang/reflect/Field;

.field private static volatile fLpcB:Ljava/lang/reflect/Field;

.field private static volatile loaded:Z

.field private static volatile mLs86D:Ljava/lang/reflect/Method;


# direct methods
.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lher/mod/HerAyuPro;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetactiveVoicePlayer()Landroid/media/MediaPlayer;
    .locals 1

    sget-object v0, Lher/mod/HerAyuPro;->activeVoicePlayer:Landroid/media/MediaPlayer;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputactiveVoicePlayer(Landroid/media/MediaPlayer;)V
    .locals 0

    sput-object p0, Lher/mod/HerAyuPro;->activeVoicePlayer:Landroid/media/MediaPlayer;

    return-void
.end method

.method static bridge synthetic -$$Nest$smdownloadFile(Ljava/lang/String;Ljava/io/File;)Z
    .locals 0

    invoke-static {p0, p1}, Lher/mod/HerAyuPro;->downloadFile(Ljava/lang/String;Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smenforceVaultQuota(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lher/mod/HerAyuPro;->enforceVaultQuota(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrefreshVisibleChatCells()V
    .locals 0

    invoke-static {}, Lher/mod/HerAyuPro;->refreshVisibleChatCells()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsaveVaultMetaLocked(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lher/mod/HerAyuPro;->saveVaultMetaLocked(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smshowFullPhotoSheet(Landroid/app/Activity;Lher/mod/HerTheme;Ljava/io/File;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lher/mod/HerAyuPro;->showFullPhotoSheet(Landroid/app/Activity;Lher/mod/HerTheme;Ljava/io/File;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lher/mod/HerAyuPro;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lher/mod/HerAyuPro;->VAULT_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/HerAyuPro;->EDIT_HISTORY:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/HerAyuPro;->MEDIA_VAULT:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lher/mod/HerAyuPro;->LIVE_DELETED_SNIPPETS:Ljava/util/Set;

    const/4 v0, 0x0

    sput-boolean v0, Lher/mod/HerAyuPro;->loaded:Z

    const/4 v0, 0x0

    sput-object v0, Lher/mod/HerAyuPro;->activeVoicePlayer:Landroid/media/MediaPlayer;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyBubbleAlpha(Landroid/view/View;F)V
    .locals 2

    invoke-static {p0}, Lher/mod/HerAyuPro;->resolveBubbleWrapper(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    sub-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3ca3d70a    # 0.02f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    return-void
.end method

.method public static buildMediaVaultPreview(Landroid/app/Activity;Lher/mod/HerTheme;Lher/mod/HerAyuPro$MediaVaultItem;)Landroid/view/View;
    .locals 10

    const/4 v0, 0x0

    if-eqz p0, :cond_b

    if-nez p2, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iget-object v2, p2, Lher/mod/HerAyuPro$MediaVaultItem;->localFilePath:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, p2, Lher/mod/HerAyuPro$MediaVaultItem;->localFilePath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v0, Ljava/io/File;

    iget-object v2, p2, Lher/mod/HerAyuPro$MediaVaultItem;->localFilePath:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    nop

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_2

    move v4, v3

    goto :goto_1

    :cond_2
    move v4, v2

    :goto_1
    iget v5, p2, Lher/mod/HerAyuPro$MediaVaultItem;->mediaType:I

    const/4 v6, -0x1

    if-ne v5, v3, :cond_4

    if-eqz v4, :cond_4

    new-instance p2, Landroid/widget/FrameLayout;

    invoke-direct {p2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x43a00000    # 320.0f

    mul-float/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/high16 v7, 0x435c0000    # 220.0f

    mul-float/2addr v7, v1

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v4, v5, v7}, Lher/mod/HerAyuPro;->decodeSampledBitmap(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_3
    const/high16 v4, 0x41800000    # 16.0f

    mul-float/2addr v4, v1

    new-instance v5, Lher/mod/HerAyuPro$6;

    invoke-direct {v5, v4}, Lher/mod/HerAyuPro$6;-><init>(F)V

    invoke-virtual {p2, v5}, Landroid/widget/FrameLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    invoke-virtual {p2, v3}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x433a0000    # 186.0f

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {v3, v6, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p2}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v1, Lher/mod/HerAyuPro$7;

    invoke-direct {v1, p0, p1, v0}, Lher/mod/HerAyuPro$7;-><init>(Landroid/app/Activity;Lher/mod/HerTheme;Ljava/io/File;)V

    invoke-virtual {p2, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2

    :cond_4
    iget v5, p2, Lher/mod/HerAyuPro$MediaVaultItem;->mediaType:I

    const/4 v7, 0x2

    if-ne v5, v7, :cond_5

    if-eqz v4, :cond_5

    iget-wide v1, p2, Lher/mod/HerAyuPro$MediaVaultItem;->durationMs:J

    invoke-static {p0, p1, v0, v1, v2}, Lher/mod/HerAyuPro;->buildVoicePlayerRow(Landroid/app/Activity;Lher/mod/HerTheme;Ljava/io/File;J)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_5
    iget v5, p2, Lher/mod/HerAyuPro$MediaVaultItem;->mediaType:I

    const/4 v8, 0x4

    if-eq v5, v8, :cond_6

    iget v5, p2, Lher/mod/HerAyuPro$MediaVaultItem;->mediaType:I

    const/4 v9, 0x3

    if-ne v5, v9, :cond_a

    :cond_6
    if-eqz v4, :cond_a

    iget p1, p2, Lher/mod/HerAyuPro$MediaVaultItem;->mediaType:I

    if-ne p1, v8, :cond_7

    move v2, v3

    :cond_7
    const/high16 p1, 0x43440000    # 196.0f

    if-eqz v2, :cond_8

    mul-float p2, v1, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    goto :goto_2

    :cond_8
    move p2, v6

    :goto_2
    if-eqz v2, :cond_9

    goto :goto_3

    :cond_9
    const/high16 p1, 0x433e0000    # 190.0f

    :goto_3
    mul-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v7, -0x1000000

    invoke-virtual {v5, v7}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    new-instance v7, Lher/mod/HerAyuPro$8;

    invoke-direct {v7, v2, v1}, Lher/mod/HerAyuPro$8;-><init>(ZF)V

    invoke-virtual {v5, v7}, Landroid/widget/FrameLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    invoke-virtual {v5, v3}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    new-instance v2, Landroid/widget/VideoView;

    invoke-direct {v2, p0}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/VideoView;->setVideoPath(Ljava/lang/String;)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x11

    invoke-direct {v0, v6, v6, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v5, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v7, 0x3f99999a    # 1.2f

    mul-float/2addr v7, v1

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const v8, -0x55e9ece0

    const v9, 0x55ffffff    # 3.518437E13f

    invoke-static {v8, v9, v7}, Lher/mod/HerShapes;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/ImageView;

    invoke-direct {v7, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance p0, Lher/mod/HerShapes$GlyphDrawable;

    const/16 v8, 0x14

    invoke-direct {p0, v8, v6}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v7, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x41b00000    # 22.0f

    mul-float/2addr v6, v1

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-direct {p0, v8, v6, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v7, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x42400000    # 48.0f

    mul-float/2addr v1, v6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {p0, v6, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v5, v0, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Lher/mod/HerAyuPro$9;

    invoke-direct {p0, v0}, Lher/mod/HerAyuPro$9;-><init>(Landroid/widget/FrameLayout;)V

    invoke-virtual {v2, p0}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    new-instance p0, Lher/mod/HerAyuPro$10;

    invoke-direct {p0, v2, v0}, Lher/mod/HerAyuPro$10;-><init>(Landroid/widget/VideoView;Landroid/widget/FrameLayout;)V

    invoke-virtual {v5, p0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p2, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v4

    :cond_a
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2}, Lher/mod/HerAyuPro$MediaVaultItem;->mediaLabelRu()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e \u0432\u043b\u043e\u0436\u0435\u043d\u0438\u0435: "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p0, 0x41480000    # 12.5f

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    iget p0, p1, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p0, 0x41400000    # 12.0f

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, p2, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    iget p2, p1, Lher/mod/HerTheme;->surfaceElevated:I

    iget p1, p1, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {p2, p1, v1, p0}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0

    :cond_b
    :goto_4
    return-object v0
.end method

.method private static buildVoicePlayerRow(Landroid/app/Activity;Lher/mod/HerTheme;Ljava/io/File;J)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/high16 v6, 0x41100000    # 9.0f

    mul-float/2addr v6, v1

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/high16 v9, 0x41400000    # 12.0f

    mul-float/2addr v9, v1

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v7, v5, v8, v9, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v5, v3, Lher/mod/HerTheme;->surfaceElevated:I

    iget v6, v3, Lher/mod/HerTheme;->strokeSubtle:I

    const/4 v8, 0x2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    const/high16 v9, 0x41800000    # 16.0f

    mul-float/2addr v9, v1

    invoke-static {v5, v6, v8, v9}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget v5, v3, Lher/mod/HerTheme;->primaryAccent:I

    invoke-static {v5, v2, v2}, Lher/mod/HerShapes;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v8, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v6, Lher/mod/HerShapes$GlyphDrawable;

    const/16 v9, 0x14

    iget v10, v3, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-direct {v6, v9, v10}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v9, 0x41900000    # 18.0f

    mul-float/2addr v9, v1

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    const/16 v11, 0x11

    invoke-direct {v6, v10, v9, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v8, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42180000    # 38.0f

    mul-float/2addr v9, v1

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-direct {v6, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v2, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-wide/16 v11, 0x3e8

    div-long v11, p3, v11

    const-wide/16 v13, 0x1

    invoke-static {v13, v14, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    const-wide/16 v13, 0x0

    cmp-long v13, p3, v13

    if-lez v13, :cond_0

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-wide/16 v14, 0x3c

    div-long v16, v11, v14

    move-wide/from16 p3, v14

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    rem-long v11, v11, p3

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    filled-new-array {v14, v11}, [Ljava/lang/Object;

    move-result-object v11

    const-string v12, "\u0413\u043e\u043b\u043e\u0441\u043e\u0432\u043e\u0435 \u00b7 %d:%02d"

    invoke-static {v13, v12, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    goto :goto_0

    :cond_0
    const-string v11, "\u0413\u043e\u043b\u043e\u0441\u043e\u0432\u043e\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435"

    :goto_0
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v11, v3, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v11, 0x41500000    # 13.0f

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v11, "sans-serif-medium"

    invoke-static {v11, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v11

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v4, v5

    new-instance v5, Landroid/widget/ProgressBar;

    const/4 v11, 0x0

    const v12, 0x1010078

    invoke-direct {v5, v0, v11, v12}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 v0, 0x3e8

    invoke-virtual {v5, v0}, Landroid/widget/ProgressBar;->setMax(I)V

    invoke-virtual {v5, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-array v1, v9, [Landroid/media/MediaPlayer;

    new-instance v6, Lher/mod/HerAyuPro$11;

    invoke-direct {v6, v1, v5}, Lher/mod/HerAyuPro$11;-><init>([Landroid/media/MediaPlayer;Landroid/widget/ProgressBar;)V

    invoke-static {v8}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v0, Lher/mod/HerAyuPro$12;

    move-object v2, v4

    move-object/from16 v4, p2

    invoke-direct/range {v0 .. v6}, Lher/mod/HerAyuPro$12;-><init>([Landroid/media/MediaPlayer;Landroid/widget/ImageView;Lher/mod/HerTheme;Ljava/io/File;Landroid/widget/ProgressBar;Ljava/lang/Runnable;)V

    invoke-virtual {v8, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v7
.end method

.method public static declared-synchronized cleanOldVaultMedia(Landroid/content/Context;I)J
    .locals 14

    const-class v0, Lher/mod/HerAyuPro;

    monitor-enter v0

    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v1, 0x0

    if-nez p0, :cond_0

    monitor-exit v0

    return-wide v1

    :cond_0
    :try_start_1
    invoke-static {p0}, Lher/mod/HerAyuPro;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x1

    invoke-static {v5, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-long v5, p1

    const-wide/32 v7, 0x5265c00

    mul-long/2addr v5, v7

    sub-long/2addr v3, v5

    nop

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    invoke-static {p0}, Lher/mod/HerAyuPro;->vaultDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_3

    array-length v6, v5

    const/4 v7, 0x0

    move-wide v8, v1

    :goto_0
    if-ge v7, v6, :cond_2

    aget-object v10, v5, v7

    if-eqz v10, :cond_1

    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-virtual {v10}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    cmp-long v11, v11, v1

    if-lez v11, :cond_1

    invoke-virtual {v10}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    cmp-long v11, v11, v3

    if-gez v11, :cond_1

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v11

    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-result v10

    if-eqz v10, :cond_1

    add-long/2addr v8, v11

    invoke-virtual {p1, v13}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    move-wide v1, v8

    :cond_3
    invoke-virtual {p1}, Ljava/util/HashSet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_8

    sget-object v3, Lher/mod/HerAyuPro;->MEDIA_VAULT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lher/mod/HerAyuPro$MediaVaultItem;

    if-nez v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    :cond_4
    iget-object v5, v4, Lher/mod/HerAyuPro$MediaVaultItem;->localFilePath:Ljava/lang/String;

    if-eqz v5, :cond_6

    iget-object v5, v4, Lher/mod/HerAyuPro$MediaVaultItem;->localFilePath:Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    const-string v5, ""

    iput-object v5, v4, Lher/mod/HerAyuPro$MediaVaultItem;->localFilePath:Ljava/lang/String;

    iget-object v5, v4, Lher/mod/HerAyuPro$MediaVaultItem;->sourceUrl:Ljava/lang/String;

    if-eqz v5, :cond_5

    iget-object v4, v4, Lher/mod/HerAyuPro$MediaVaultItem;->sourceUrl:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6

    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    :cond_6
    goto :goto_1

    :cond_7
    invoke-static {p0}, Lher/mod/HerAyuPro;->saveVaultMetaLocked(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_8
    monitor-exit v0

    return-wide v1

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized clearAllVaultMedia(Landroid/content/Context;)J
    .locals 3

    const-class v0, Lher/mod/HerAyuPro;

    monitor-enter v0

    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_0

    monitor-exit v0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    :try_start_1
    invoke-static {p0}, Lher/mod/HerAyuPro;->measureVaultBytes(Landroid/content/Context;)J

    move-result-wide v1

    invoke-static {p0}, Lher/mod/HerAyuPro;->clearMediaVault(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-wide v1

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized clearMediaVault(Landroid/content/Context;)V
    .locals 5

    const-class v0, Lher/mod/HerAyuPro;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lher/mod/HerAyuPro;->stopActiveVoice()V

    sget-object v1, Lher/mod/HerAyuPro;->MEDIA_VAULT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    invoke-static {p0}, Lher/mod/HerAyuPro;->vaultDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :try_start_1
    invoke-static {p0}, Lher/mod/HerAyuPro;->vaultMetaFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :goto_1
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;)Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 p1, 0x4000

    :try_start_2
    new-array p1, p1, [B

    :goto_0
    invoke-virtual {v1, p1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    invoke-virtual {p0, p1, v0, v2}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :cond_0
    nop

    :try_start_3
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p1

    :try_start_5
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_6
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p0

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    :try_start_8
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception p0

    return v0
.end method

.method private static decodeSampledBitmap(Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 5

    :try_start_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-static {p0, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move v2, v1

    :goto_0
    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    div-int/2addr v3, v2

    mul-int/lit8 v4, p1, 0x2

    if-gt v3, v4, :cond_1

    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v3, v2

    mul-int/lit8 v4, p2, 0x2

    if-le v3, v4, :cond_0

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    invoke-static {p0, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :cond_1
    :goto_1
    mul-int/lit8 v2, v2, 0x2

    goto :goto_0

    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static downloadFile(Ljava/lang/String;Ljava/io/File;)Z
    .locals 6

    nop

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    const/16 v1, 0x1f40

    :try_start_1
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x3a98

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-lt v2, v3, :cond_6

    const/16 v3, 0x12c

    if-lt v2, v3, :cond_0

    goto :goto_4

    :cond_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    :try_start_2
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const/16 v4, 0x4000

    :try_start_3
    new-array v4, v4, [B

    :goto_0
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_1

    invoke-virtual {v3, v4, v0, v5}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :cond_1
    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz v2, :cond_2

    :try_start_5
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-lez p1, :cond_3

    move v0, v1

    :cond_3
    if-eqz p0, :cond_4

    :try_start_6
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :cond_4
    :goto_1
    return v0

    :catchall_1
    move-exception p1

    :try_start_7
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    :try_start_8
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception p1

    if-eqz v2, :cond_5

    :try_start_9
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception v1

    :try_start_a
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    throw p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    :cond_6
    :goto_4
    if-eqz p0, :cond_7

    :try_start_b
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception p0

    :cond_7
    :goto_5
    return v0

    :catchall_6
    move-exception p1

    move-object v1, p0

    goto :goto_6

    :catchall_7
    move-exception p0

    :goto_6
    nop

    if-eqz v1, :cond_8

    :try_start_c
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    goto :goto_7

    :catchall_8
    move-exception p0

    :cond_8
    :goto_7
    return v0
.end method

.method private static drawGhostDeletedPill(Landroid/content/Context;Landroid/view/View;Landroid/graphics/Canvas;Lher/mod/HerAyuPro$BubbleCellCache;)V
    .locals 11

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object p0

    nop

    iget-object v1, p3, Lher/mod/HerAyuPro$BubbleCellCache;->pillText:Landroid/graphics/Paint;

    const/high16 v2, 0x41180000    # 9.5f

    mul-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, p3, Lher/mod/HerAyuPro$BubbleCellCache;->pillText:Landroid/graphics/Paint;

    iget-boolean v2, p0, Lher/mod/HerTheme;->isDark:Z

    if-eqz v2, :cond_0

    const v2, -0xf1901

    goto :goto_0

    :cond_0
    const v2, -0xccd9b1

    :goto_0
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p3, Lher/mod/HerAyuPro$BubbleCellCache;->pillText:Landroid/graphics/Paint;

    const-string v2, "\u0443\u0434\u0430\u043b\u0435\u043d\u043e"

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v3, v0

    const/high16 v4, 0x41780000    # 15.5f

    mul-float/2addr v4, v0

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v6, v3, v5

    add-float/2addr v1, v6

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x40400000    # 3.0f

    mul-float/2addr v7, v0

    sub-float/2addr v6, v7

    const/high16 v7, 0x3fc00000    # 1.5f

    mul-float/2addr v7, v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v8

    const/high16 v9, 0x41e00000    # 28.0f

    mul-float/2addr v9, v0

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    const/high16 v10, 0x3f000000    # 0.5f

    if-lt v8, v9, :cond_1

    mul-float/2addr v5, v0

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr p1, v4

    mul-float v5, p1, v10

    :goto_1
    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 v5, 0x40800000    # 4.0f

    mul-float/2addr v5, v0

    add-float/2addr v5, v1

    cmpg-float v5, v6, v5

    if-gtz v5, :cond_2

    return-void

    :cond_2
    iget-object v5, p3, Lher/mod/HerAyuPro$BubbleCellCache;->pillRect:Landroid/graphics/RectF;

    sub-float v1, v6, v1

    add-float v7, p1, v4

    invoke-virtual {v5, v1, p1, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p1, p3, Lher/mod/HerAyuPro$BubbleCellCache;->pillFill:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lher/mod/HerTheme;->isDark:Z

    if-eqz v1, :cond_3

    const v1, -0x27d9e1cc

    goto :goto_2

    :cond_3
    const v1, -0x19162201

    :goto_2
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p3, Lher/mod/HerAyuPro$BubbleCellCache;->pillRect:Landroid/graphics/RectF;

    mul-float/2addr v4, v10

    iget-object v1, p3, Lher/mod/HerAyuPro$BubbleCellCache;->pillFill:Landroid/graphics/Paint;

    invoke-virtual {p2, p1, v4, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object p1, p3, Lher/mod/HerAyuPro$BubbleCellCache;->pillStroke:Landroid/graphics/Paint;

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v0, v1

    const v1, 0x3f8ccccd    # 1.1f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p3, Lher/mod/HerAyuPro$BubbleCellCache;->pillStroke:Landroid/graphics/Paint;

    iget p0, p0, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p0, p3, Lher/mod/HerAyuPro$BubbleCellCache;->pillRect:Landroid/graphics/RectF;

    iget-object p1, p3, Lher/mod/HerAyuPro$BubbleCellCache;->pillStroke:Landroid/graphics/Paint;

    invoke-virtual {p2, p0, v4, v4, p1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object p0, p3, Lher/mod/HerAyuPro$BubbleCellCache;->pillText:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p0

    iget-object p1, p3, Lher/mod/HerAyuPro$BubbleCellCache;->pillRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    iget v0, p0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget p0, p0, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v0, p0

    mul-float/2addr v0, v10

    sub-float/2addr p1, v0

    iget-object p0, p3, Lher/mod/HerAyuPro$BubbleCellCache;->pillRect:Landroid/graphics/RectF;

    iget p0, p0, Landroid/graphics/RectF;->left:F

    add-float/2addr p0, v3

    iget-object p3, p3, Lher/mod/HerAyuPro$BubbleCellCache;->pillText:Landroid/graphics/Paint;

    invoke-virtual {p2, v2, p0, p1, p3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static editsFile(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "hermax_ayu_edits_v2.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static enforceVaultQuota(Landroid/content/Context;)V
    .locals 10

    const-string v0, "ayu_vault_quota_mb"

    const/16 v1, 0xfa

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-gtz v0, :cond_0

    return-void

    :cond_0
    int-to-long v0, v0

    const-wide/16 v2, 0x400

    mul-long/2addr v0, v2

    mul-long/2addr v0, v2

    invoke-static {p0}, Lher/mod/HerAyuPro;->vaultDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_8

    array-length v2, p0

    const/4 v3, 0x1

    if-gt v2, v3, :cond_1

    goto :goto_3

    :cond_1
    nop

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    array-length v3, p0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v3, :cond_3

    aget-object v7, p0, v6

    if-eqz v7, :cond_2

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v8

    add-long/2addr v4, v8

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_3
    cmp-long p0, v4, v0

    if-gtz p0, :cond_4

    return-void

    :cond_4
    new-instance p0, Lher/mod/HerAyuPro$4;

    invoke-direct {p0}, Lher/mod/HerAyuPro$4;-><init>()V

    invoke-static {v2, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    cmp-long v3, v4, v0

    if-gtz v3, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_6

    sub-long/2addr v4, v6

    :cond_6
    goto :goto_1

    :cond_7
    :goto_2
    return-void

    :cond_8
    :goto_3
    return-void
.end method

.method public static ensureLoaded(Landroid/content/Context;)V
    .locals 2

    sget-boolean v0, Lher/mod/HerAyuPro;->loaded:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    const-class v0, Lher/mod/HerAyuPro;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lher/mod/HerAyuPro;->loaded:Z

    if-eqz v1, :cond_2

    monitor-exit v0

    return-void

    :cond_2
    invoke-static {p0}, Lher/mod/HerAyuPro;->loadEditsLocked(Landroid/content/Context;)V

    invoke-static {p0}, Lher/mod/HerAyuPro;->loadVaultMetaLocked(Landroid/content/Context;)V

    const/4 p0, 0x1

    sput-boolean p0, Lher/mod/HerAyuPro;->loaded:Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static extractAndSaveSingleAttach(Landroid/content/Context;Ljava/lang/Object;JJJJI)V
    .locals 20

    move-object/from16 v1, p1

    const-string v7, "_"

    const-string v2, "a"

    const-string v3, "e"

    const-string v4, "b"

    :try_start_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "t"

    invoke-static {v5, v1, v6}, Lher/mod/HerAyuPro;->optStrField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_0

    const-string v6, "u"

    invoke-static {v5, v1, v6}, Lher/mod/HerAyuPro;->optStrField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :cond_0
    move-object v8, v6

    invoke-static {v5, v1, v4}, Lher/mod/HerAyuPro;->optObjField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    const-string v9, "d"

    invoke-static {v5, v1, v9}, Lher/mod/HerAyuPro;->optObjField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v5, v1, v3}, Lher/mod/HerAyuPro;->optObjField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    nop

    nop

    nop

    const-string v5, ".bin"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v10, "h"

    const-string v11, ""

    const/4 v12, 0x1

    const-wide/16 v16, 0x0

    if-eqz v6, :cond_1

    nop

    :try_start_1
    const-string v5, ".jpg"

    nop

    invoke-static {v6, v2}, Lher/mod/HerAyuPro;->invokeNoArgStr(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3, v6, v2}, Lher/mod/HerAyuPro;->optStrField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3, v6, v4}, Lher/mod/HerAyuPro;->optStrField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-static {v4, v6, v10}, Lher/mod/HerAyuPro;->optStrField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lher/mod/HerAyuPro;->firstNonEmpty([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v13, v1

    move-object v9, v5

    move-wide/from16 v14, v16

    goto/16 :goto_3

    :cond_1
    const-string v2, "c"

    if-eqz v1, :cond_2

    nop

    :try_start_2
    const-string v5, ".ogg"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-static {v6, v1, v2}, Lher/mod/HerAyuPro;->optLongField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v9

    nop

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2, v1, v3}, Lher/mod/HerAyuPro;->optStrField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3, v1, v4}, Lher/mod/HerAyuPro;->optStrField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v6, "f"

    invoke-static {v4, v1, v6}, Lher/mod/HerAyuPro;->optStrField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v2, v3, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lher/mod/HerAyuPro;->firstNonEmpty([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v12, 0x2

    move-object v13, v1

    move-wide v14, v9

    move-object v9, v5

    goto/16 :goto_3

    :cond_2
    const/4 v1, 0x0

    if-eqz v9, :cond_6

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-static {v5, v9, v10}, Lher/mod/HerAyuPro;->optBoolField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-static {v5, v9, v4}, Lher/mod/HerAyuPro;->optIntField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)I

    move-result v4

    if-ne v4, v12, :cond_3

    goto :goto_0

    :cond_3
    move v12, v1

    goto :goto_1

    :cond_4
    :goto_0
    nop

    :goto_1
    if-eqz v12, :cond_5

    const/4 v1, 0x4

    goto :goto_2

    :cond_5
    const/4 v1, 0x3

    :goto_2
    move v12, v1

    const-string v5, ".mp4"

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1, v9, v2}, Lher/mod/HerAyuPro;->optLongField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v1

    nop

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v6, "i"

    invoke-static {v4, v9, v6}, Lher/mod/HerAyuPro;->optStrField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-static {v6, v9, v3}, Lher/mod/HerAyuPro;->optStrField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v10, "j"

    invoke-static {v6, v9, v10}, Lher/mod/HerAyuPro;->optStrField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    const-string v13, "o"

    invoke-static {v10, v9, v13}, Lher/mod/HerAyuPro;->optStrField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    filled-new-array {v4, v3, v6, v9}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lher/mod/HerAyuPro;->firstNonEmpty([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-wide v14, v1

    move-object v13, v3

    move-object v9, v5

    goto :goto_3

    :cond_6
    move v12, v1

    move-object v9, v5

    move-object v13, v11

    move-wide/from16 v14, v16

    :goto_3
    if-nez v12, :cond_7

    return-void

    :cond_7
    move-wide/from16 v1, p2

    move-wide/from16 v5, p4

    move-wide/from16 v3, p6

    invoke-static/range {v1 .. v6}, Lher/mod/HerAyuPro;->msgKey(JJJ)Ljava/lang/String;

    move-result-object v10

    move-wide/from16 v5, p4

    invoke-static {v3, v4, v5, v6}, Lher/mod/HerAyuPro;->fallbackKey(JJ)Ljava/lang/String;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Lher/mod/HerAyuPro;->vaultDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    new-instance v0, Ljava/io/File;

    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    cmp-long v18, p6, v16

    if-eqz v18, :cond_8

    move-wide/from16 v18, p6

    goto :goto_4

    :cond_8
    move-wide/from16 v18, v5

    :goto_4
    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    move-object/from16 p1, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v10

    const-string v10, "m_"

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v3, p10

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "file://"

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    new-instance v1, Ljava/io/File;

    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :cond_9
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    cmp-long v2, v2, v16

    if-lez v2, :cond_a

    invoke-static {v1, v0}, Lher/mod/HerAyuPro;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    :cond_a
    new-instance v1, Lher/mod/HerAyuPro$MediaVaultItem;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    :cond_b
    move v2, v12

    move-object v12, v11

    move v11, v2

    move-wide/from16 v3, p2

    move-wide/from16 v5, p4

    move-wide/from16 v7, p6

    move-wide/from16 v9, p8

    move-object/from16 v19, v0

    move-object/from16 v2, v18

    move-object/from16 v0, p1

    invoke-direct/range {v1 .. v15}, Lher/mod/HerAyuPro$MediaVaultItem;-><init>(Ljava/lang/String;JJJJILjava/lang/String;Ljava/lang/String;J)V

    sget-object v3, Lher/mod/HerAyuPro;->MEDIA_VAULT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lher/mod/HerAyuPro;->MEDIA_VAULT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static/range {p0 .. p0}, Lher/mod/HerAyuPro;->saveVaultMetaAsync(Landroid/content/Context;)V

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->length()J

    move-result-wide v2

    cmp-long v0, v2, v16

    if-nez v0, :cond_c

    goto :goto_5

    :cond_c
    move-object/from16 v3, p0

    move-object/from16 v4, v19

    goto :goto_6

    :cond_d
    :goto_5
    const-string v0, "http"

    invoke-virtual {v13, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    nop

    sget-object v0, Lher/mod/HerAyuPro;->VAULT_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lher/mod/HerAyuPro$2;

    move-object/from16 v3, p0

    move-object/from16 v4, v19

    invoke-direct {v2, v13, v4, v1, v3}, Lher/mod/HerAyuPro$2;-><init>(Ljava/lang/String;Ljava/io/File;Lher/mod/HerAyuPro$MediaVaultItem;Landroid/content/Context;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_7

    :cond_e
    move-object/from16 v3, p0

    move-object/from16 v4, v19

    :goto_6
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object v0, Lher/mod/HerAyuPro;->VAULT_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lher/mod/HerAyuPro$3;

    invoke-direct {v1, v3}, Lher/mod/HerAyuPro$3;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_8

    :cond_f
    :goto_7
    goto :goto_8

    :catchall_0
    move-exception v0

    :goto_8
    nop

    return-void
.end method

.method private static extractLpcText(Landroid/view/View;)Ljava/lang/CharSequence;
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lher/mod/HerAyuPro;->fLpcB:Ljava/lang/reflect/Field;

    const/4 v2, 0x1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "b"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    sput-object v1, Lher/mod/HerAyuPro;->fLpcB:Ljava/lang/reflect/Field;

    :cond_0
    sget-object v1, Lher/mod/HerAyuPro;->fLpcB:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    sget-object v1, Lher/mod/HerAyuPro;->mLs86D:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    if-nez v1, :cond_2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v4, "d"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    sput-object v1, Lher/mod/HerAyuPro;->mLs86D:Ljava/lang/reflect/Method;

    :cond_2
    sget-object v1, Lher/mod/HerAyuPro;->mLs86D:Ljava/lang/reflect/Method;

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Landroid/text/Layout;

    if-eqz v1, :cond_3

    check-cast p0, Landroid/text/Layout;

    invoke-virtual {p0}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    :cond_3
    nop

    return-object v0
.end method

.method private static fallbackKey(JJ)Ljava/lang/String;
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-eqz v0, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "gs:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "gl:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    nop

    :goto_0
    if-eqz p0, :cond_0

    const-class v0, Ljava/lang/Object;

    if-eq p0, v0, :cond_0

    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static findMediaForEntry(Landroid/content/Context;JJJ)Lher/mod/HerAyuPro$MediaVaultItem;
    .locals 2

    invoke-static {p0}, Lher/mod/HerAyuPro;->ensureLoaded(Landroid/content/Context;)V

    sget-object p0, Lher/mod/HerAyuPro;->MEDIA_VAULT:Ljava/util/concurrent/ConcurrentHashMap;

    move-wide v0, p5

    move-wide p5, p3

    move-wide p3, v0

    invoke-static/range {p1 .. p6}, Lher/mod/HerAyuPro;->msgKey(JJJ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lher/mod/HerAyuPro$MediaVaultItem;

    if-nez p0, :cond_0

    sget-object p0, Lher/mod/HerAyuPro;->MEDIA_VAULT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p3, p4, p5, p6}, Lher/mod/HerAyuPro;->fallbackKey(JJ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lher/mod/HerAyuPro$MediaVaultItem;

    :cond_0
    if-eqz p0, :cond_1

    iget-object p1, p0, Lher/mod/HerAyuPro$MediaVaultItem;->localFilePath:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lher/mod/HerAyuPro$MediaVaultItem;->localFilePath:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lher/mod/HerAyuPro$MediaVaultItem;->localFilePath:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    return-object p0

    :cond_1
    if-eqz p0, :cond_2

    iget-object p1, p0, Lher/mod/HerAyuPro$MediaVaultItem;->sourceUrl:Ljava/lang/String;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lher/mod/HerAyuPro$MediaVaultItem;->sourceUrl:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static varargs firstNonEmpty([Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static formatDecoratedMessage(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string p0, "\u2063\u200d"

    const-string v0, "\n\u0411\u044b\u043b\u043e: "

    const-string v1, "[\u0423\u0434\u0430\u043b\u0435\u043d\u043e] "

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    :try_start_0
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "[\u0423\u0434\u0430\u043b\u0435\u043d\u043e]"

    if-nez v2, :cond_2

    :try_start_1
    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v2, 0x1

    :goto_1
    nop

    if-eqz v2, :cond_5

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_4
    move-object v1, p1

    :goto_2
    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_5
    move-object v1, p1

    :cond_6
    :goto_3
    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_7

    const-string p0, "\u2063\u200e\n\u270e \u0431\u044b\u043b\u043e: "

    invoke-virtual {v1, v0, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_7
    return-object v1

    :catchall_0
    move-exception p0

    return-object p1
.end method

.method public static getEditHistory(Landroid/content/Context;JJJ)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "JJJ)",
            "Ljava/util/List<",
            "Lher/mod/HerAyuPro$EditRevision;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Lher/mod/HerAyuPro;->ensureLoaded(Landroid/content/Context;)V

    sget-object p0, Lher/mod/HerAyuPro;->EDIT_HISTORY:Ljava/util/concurrent/ConcurrentHashMap;

    move-wide v0, p5

    move-wide p5, p3

    move-wide p3, v0

    invoke-static/range {p1 .. p6}, Lher/mod/HerAyuPro;->msgKey(JJJ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-nez p0, :cond_0

    sget-object p0, Lher/mod/HerAyuPro;->EDIT_HISTORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p3, p4, p5, p6}, Lher/mod/HerAyuPro;->fallbackKey(JJ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    :cond_0
    if-nez p0, :cond_1

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object p0, p1

    :goto_0
    return-object p0
.end method

.method private static getLong(Ljava/lang/reflect/Field;Ljava/lang/Object;)J
    .locals 2

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    return-wide v0
.end method

.method private static getStr(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    const/4 p0, 0x0

    :goto_0
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_1

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :cond_1
    return-object v0

    :goto_1
    return-object v0
.end method

.method private static initK5bReflection(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    sget-object v0, Lher/mod/HerAyuPro;->fK5bLocal:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "b"

    invoke-static {p0, v0}, Lher/mod/HerAyuPro;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lher/mod/HerAyuPro;->fK5bLocal:Ljava/lang/reflect/Field;

    const-string v0, "c"

    invoke-static {p0, v0}, Lher/mod/HerAyuPro;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lher/mod/HerAyuPro;->fK5bServer:Ljava/lang/reflect/Field;

    const-string v0, "d"

    invoke-static {p0, v0}, Lher/mod/HerAyuPro;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lher/mod/HerAyuPro;->fK5bTime:Ljava/lang/reflect/Field;

    const-string v0, "e"

    invoke-static {p0, v0}, Lher/mod/HerAyuPro;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lher/mod/HerAyuPro;->fK5bSender:Ljava/lang/reflect/Field;

    const-string v0, "f"

    invoke-static {p0, v0}, Lher/mod/HerAyuPro;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lher/mod/HerAyuPro;->fK5bChat:Ljava/lang/reflect/Field;

    const-string v0, "g"

    invoke-static {p0, v0}, Lher/mod/HerAyuPro;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lher/mod/HerAyuPro;->fK5bText:Ljava/lang/reflect/Field;

    const-string v0, "n"

    invoke-static {p0, v0}, Lher/mod/HerAyuPro;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    sput-object p0, Lher/mod/HerAyuPro;->fK5bAttaches:Ljava/lang/reflect/Field;

    return-void
.end method

.method private static invalidateLpcTree(Landroid/view/View;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "lpc"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const v0, 0x7f610091    # 2.9907924E38f

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lher/mod/HerAyuPro$BubbleCellCache;

    if-eqz v0, :cond_1

    iput v1, v0, Lher/mod/HerAyuPro$BubbleCellCache;->lastTextHash:I

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :cond_2
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    :goto_0
    if-ge v1, v0, :cond_3

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lher/mod/HerAyuPro;->invalidateLpcTree(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private static invokeNoArgStr(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, ""

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :cond_0
    return-object v0

    :catchall_0
    move-exception p0

    return-object v0
.end method

.method private static isRecyclerInstance(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    const-class v1, Ljava/lang/Object;

    if-eq p0, v1, :cond_2

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RecyclerView"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_0

    :cond_2
    return v0
.end method

.method private static loadEditsLocked(Landroid/content/Context;)V
    .locals 10

    :try_start_0
    invoke-static {p0}, Lher/mod/HerAyuPro;->editsFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lher/mod/HerAyuPro;->readString(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_3

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_2

    new-instance v6, Lher/mod/HerAyuPro$EditRevision;

    const-string v7, "t"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    const-string v9, "v"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v7, v8, v5}, Lher/mod/HerAyuPro$EditRevision;-><init>(JLjava/lang/String;)V

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    sget-object v2, Lher/mod/HerAyuPro;->EDIT_HISTORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v1, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_5
    nop

    return-void
.end method

.method private static loadVaultMetaLocked(Landroid/content/Context;)V
    .locals 18

    :try_start_0
    invoke-static/range {p0 .. p0}, Lher/mod/HerAyuPro;->vaultMetaFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerAyuPro;->readString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_2

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_1

    move/from16 p0, v0

    goto :goto_1

    :cond_1
    new-instance v3, Lher/mod/HerAyuPro$MediaVaultItem;

    const-string v4, "k"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "c"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    const-string v7, "l"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    const-string v9, "s"

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v9

    const-string v11, "t"

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v11

    const-string v13, "m"

    invoke-virtual {v2, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    const-string v14, "p"

    invoke-virtual {v2, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "u"

    invoke-virtual {v2, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move/from16 p0, v0

    const-string v0, "d"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v16

    invoke-direct/range {v3 .. v17}, Lher/mod/HerAyuPro$MediaVaultItem;-><init>(Ljava/lang/String;JJJJILjava/lang/String;Ljava/lang/String;J)V

    sget-object v0, Lher/mod/HerAyuPro;->MEDIA_VAULT:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v2, v3, Lher/mod/HerAyuPro$MediaVaultItem;->key:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lher/mod/HerAyuPro;->MEDIA_VAULT:Ljava/util/concurrent/ConcurrentHashMap;

    iget-wide v4, v3, Lher/mod/HerAyuPro$MediaVaultItem;->serverId:J

    iget-wide v6, v3, Lher/mod/HerAyuPro$MediaVaultItem;->localId:J

    invoke-static {v4, v5, v6, v7}, Lher/mod/HerAyuPro;->fallbackKey(JJ)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    add-int/lit8 v0, p0, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_2
    nop

    return-void
.end method

.method public static measureVaultBytes(Landroid/content/Context;)J
    .locals 6

    nop

    invoke-static {p0}, Lher/mod/HerAyuPro;->vaultDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_1

    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, p0, v3

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    add-long/2addr v0, v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-wide v0
.end method

.method private static msgKey(JJJ)Ljava/lang/String;
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    const-string v1, ":"

    if-eqz v0, :cond_0

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "s:"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "l:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static onBeforeMessagesDeleted(JLjava/util/List;)V
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    if-eqz p2, :cond_b

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-static {v1}, Lher/mod/ModAyu;->isAntiDelete(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_2

    :cond_1
    invoke-static {v1}, Lher/mod/HerAyuPro;->ensureLoaded(Landroid/content/Context;)V

    nop

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    move v3, v2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2

    move v2, v3

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-static {v4}, Lher/mod/HerAyuPro;->initK5bReflection(Ljava/lang/Class;)V

    sget-object v4, Lher/mod/HerAyuPro;->fK5bLocal:Ljava/lang/reflect/Field;

    invoke-static {v4, v2}, Lher/mod/HerAyuPro;->getLong(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v5

    sget-object v4, Lher/mod/HerAyuPro;->fK5bServer:Ljava/lang/reflect/Field;

    invoke-static {v4, v2}, Lher/mod/HerAyuPro;->getLong(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v7

    sget-object v4, Lher/mod/HerAyuPro;->fK5bChat:Ljava/lang/reflect/Field;

    invoke-static {v4, v2}, Lher/mod/HerAyuPro;->getLong(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v4, v9, v11

    if-gtz v4, :cond_3

    move-wide v9, p0

    :cond_3
    sget-object v4, Lher/mod/HerAyuPro;->fK5bTime:Ljava/lang/reflect/Field;

    invoke-static {v4, v2}, Lher/mod/HerAyuPro;->getLong(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v13

    cmp-long v4, v13, v11

    if-gtz v4, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    :cond_4
    sget-object v4, Lher/mod/HerAyuPro;->fK5bText:Ljava/lang/reflect/Field;

    invoke-static {v4, v2}, Lher/mod/HerAyuPro;->getStr(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lher/mod/HerAyuPro;->stripModMarkers(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    const/4 v12, 0x1

    if-nez v11, :cond_6

    sget-object v3, Lher/mod/HerAyuPro;->LIVE_DELETED_SNIPPETS:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    const/16 v11, 0xa0

    if-le v3, v11, :cond_5

    sget-object v3, Lher/mod/HerAyuPro;->LIVE_DELETED_SNIPPETS:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->clear()V

    :cond_5
    sget-object v3, Lher/mod/HerAyuPro;->LIVE_DELETED_SNIPPETS:Ljava/util/Set;

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move v11, v12

    goto :goto_1

    :cond_6
    move v11, v3

    :goto_1
    const-string v3, "ayu_save_media"

    invoke-static {v1, v3, v12}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_7

    move-wide v3, v9

    move-wide v9, v13

    invoke-static/range {v1 .. v10}, Lher/mod/HerAyuPro;->preserveMessageAttachments(Landroid/content/Context;Ljava/lang/Object;JJJJ)V

    :cond_7
    move v2, v11

    goto :goto_0

    :cond_8
    move v3, v2

    if-eqz v3, :cond_a

    sget-object v0, Lher/mod/HerAyuPro;->MAIN:Landroid/os/Handler;

    new-instance v1, Lher/mod/HerAyuPro$1;

    invoke-direct {v1}, Lher/mod/HerAyuPro$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :cond_9
    :goto_2
    return-void

    :catchall_0
    move-exception v0

    :cond_a
    :goto_3
    nop

    return-void

    :cond_b
    :goto_4
    return-void
.end method

.method private static optBoolField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p2}, Lher/mod/HerAyuPro;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :catchall_0
    move-exception p0

    return v0
.end method

.method private static optIntField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p2}, Lher/mod/HerAyuPro;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return v0

    :catchall_0
    move-exception p0

    return v0
.end method

.method private static optLongField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")J"
        }
    .end annotation

    const-wide/16 v0, 0x0

    :try_start_0
    invoke-static {p0, p2}, Lher/mod/HerAyuPro;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-wide v0

    :catchall_0
    move-exception p0

    return-wide v0
.end method

.method private static optObjField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p2}, Lher/mod/HerAyuPro;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    :catchall_0
    move-exception p0

    return-object v0
.end method

.method private static optStrField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lher/mod/HerAyuPro;->optObjField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method public static postDrawChatCell(Landroid/view/View;Landroid/graphics/Canvas;)V
    .locals 8

    if-eqz p0, :cond_11

    if-nez p1, :cond_0

    goto/16 :goto_b

    :cond_0
    :try_start_0
    const-string v0, "lpc"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_10

    const-string v1, "ayu_ghost_bubbles"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_9

    :cond_2
    invoke-static {p0}, Lher/mod/HerAyuPro;->extractLpcText(Landroid/view/View;)Ljava/lang/CharSequence;

    move-result-object v1

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v4

    mul-int/lit8 v4, v4, 0x1f

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v5

    add-int/2addr v4, v5

    goto :goto_0

    :cond_3
    move v4, v3

    :goto_0
    const v5, 0x7f610091    # 2.9907924E38f

    invoke-virtual {p0, v5}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lher/mod/HerAyuPro$BubbleCellCache;

    if-nez v6, :cond_4

    new-instance v6, Lher/mod/HerAyuPro$BubbleCellCache;

    invoke-direct {v6}, Lher/mod/HerAyuPro$BubbleCellCache;-><init>()V

    invoke-virtual {p0, v5, v6}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_4
    iget v5, v6, Lher/mod/HerAyuPro$BubbleCellCache;->lastTextHash:I

    if-eq v5, v4, :cond_e

    iput v4, v6, Lher/mod/HerAyuPro$BubbleCellCache;->lastTextHash:I

    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_5
    const-string v1, ""

    :goto_1
    const-string v4, "\u2063\u200d"

    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-gez v4, :cond_7

    const-string v4, "[\u0423\u0434\u0430\u043b\u0435\u043d\u043e]"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_2

    :cond_6
    move v4, v3

    goto :goto_3

    :cond_7
    :goto_2
    move v4, v2

    :goto_3
    nop

    if-nez v4, :cond_8

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_8

    sget-object v5, Lher/mod/HerAyuPro;->LIVE_DELETED_SNIPPETS:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_8

    invoke-static {v1}, Lher/mod/HerAyuPro;->stripModMarkers(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_8

    sget-object v7, Lher/mod/HerAyuPro;->LIVE_DELETED_SNIPPETS:Ljava/util/Set;

    invoke-interface {v7, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    move v5, v2

    goto :goto_4

    :cond_8
    move v5, v3

    :goto_4
    if-nez v4, :cond_a

    if-eqz v5, :cond_9

    goto :goto_5

    :cond_9
    move v7, v3

    goto :goto_6

    :cond_a
    :goto_5
    move v7, v2

    :goto_6
    iput-boolean v7, v6, Lher/mod/HerAyuPro$BubbleCellCache;->deleted:Z

    if-eqz v5, :cond_b

    if-nez v4, :cond_b

    move v4, v2

    goto :goto_7

    :cond_b
    move v4, v3

    :goto_7
    iput-boolean v4, v6, Lher/mod/HerAyuPro$BubbleCellCache;->newlyLiveDeleted:Z

    const-string v4, "\u2063\u200e"

    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-gez v4, :cond_d

    const-string v4, "\u270e \u0431\u044b\u043b\u043e:"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_8

    :cond_c
    move v2, v3

    :cond_d
    :goto_8
    iput-boolean v2, v6, Lher/mod/HerAyuPro$BubbleCellCache;->edited:Z

    :cond_e
    iget-boolean v1, v6, Lher/mod/HerAyuPro$BubbleCellCache;->deleted:Z

    if-eqz v1, :cond_f

    const v1, 0x3f0a3d71    # 0.54f

    invoke-static {p0, v1}, Lher/mod/HerAyuPro;->applyBubbleAlpha(Landroid/view/View;F)V

    invoke-static {v0, p0, p1, v6}, Lher/mod/HerAyuPro;->drawGhostDeletedPill(Landroid/content/Context;Landroid/view/View;Landroid/graphics/Canvas;Lher/mod/HerAyuPro$BubbleCellCache;)V

    goto :goto_a

    :cond_f
    invoke-static {p0}, Lher/mod/HerAyuPro;->resetBubbleAlphaIfNeeded(Landroid/view/View;)V

    goto :goto_a

    :cond_10
    :goto_9
    invoke-static {p0}, Lher/mod/HerAyuPro;->resetBubbleAlphaIfNeeded(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    :goto_a
    nop

    return-void

    :cond_11
    :goto_b
    return-void
.end method

.method private static preserveMessageAttachments(Landroid/content/Context;Ljava/lang/Object;JJJJ)V
    .locals 15

    :try_start_0
    sget-object v0, Lher/mod/HerAyuPro;->fK5bAttaches:Ljava/lang/reflect/Field;

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lher/mod/HerAyuPro;->fK5bAttaches:Ljava/lang/reflect/Field;

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "g"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "e"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-gtz v1, :cond_2

    return-void

    :cond_2
    move v14, v3

    :goto_0
    if-ge v14, v1, :cond_4

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_3

    goto :goto_1

    :cond_3
    move-object v4, p0

    move-wide/from16 v6, p2

    move-wide/from16 v8, p4

    move-wide/from16 v10, p6

    move-wide/from16 v12, p8

    invoke-static/range {v4 .. v14}, Lher/mod/HerAyuPro;->extractAndSaveSingleAttach(Landroid/content/Context;Ljava/lang/Object;JJJJI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_4
    nop

    return-void
.end method

.method private static readString(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    const-string v0, ""

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_3

    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v2, 0x2000

    :try_start_2
    new-array v2, v2, [B

    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    new-instance v2, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    return-object v2

    :catchall_0
    move-exception v2

    :try_start_5
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_6
    invoke-virtual {v2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p0

    :try_start_7
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v1

    :try_start_8
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception p0

    return-object v0

    :cond_2
    :goto_3
    return-object v0
.end method

.method public static recordEditFromEntry(Lher/mod/ModAyu$ArchiveEntry;)V
    .locals 11

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-wide v1, p0, Lher/mod/ModAyu$ArchiveEntry;->chatId:J

    iget-wide v3, p0, Lher/mod/ModAyu$ArchiveEntry;->localId:J

    iget-wide v5, p0, Lher/mod/ModAyu$ArchiveEntry;->serverId:J

    iget-wide v7, p0, Lher/mod/ModAyu$ArchiveEntry;->timeMs:J

    iget-object v9, p0, Lher/mod/ModAyu$ArchiveEntry;->text:Ljava/lang/String;

    iget-object v10, p0, Lher/mod/ModAyu$ArchiveEntry;->newText:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static/range {v0 .. v10}, Lher/mod/HerAyuPro;->recordEditRevision(Landroid/content/Context;JJJJLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static recordEditRevision(Landroid/content/Context;JJJJLjava/lang/String;Ljava/lang/String;)V
    .locals 9

    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lher/mod/HerAyuPro;->ensureLoaded(Landroid/content/Context;)V

    invoke-static/range {p9 .. p9}, Lher/mod/HerAyuPro;->stripModMarkers(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {p10 .. p10}, Lher/mod/HerAyuPro;->stripModMarkers(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    :cond_1
    move-wide v3, p1

    move-wide v7, p3

    move-wide v5, p5

    invoke-static/range {v3 .. v8}, Lher/mod/HerAyuPro;->msgKey(JJJ)Ljava/lang/String;

    move-result-object p1

    const-class p2, Lher/mod/HerAyuPro;

    monitor-enter p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget-object v2, Lher/mod/HerAyuPro;->EDIT_HISTORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_2

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sget-object v3, Lher/mod/HerAyuPro;->EDIT_HISTORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, p1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const-wide/16 v3, 0x1

    if-eqz p1, :cond_3

    new-instance p1, Lher/mod/HerAyuPro$EditRevision;

    const-wide/16 v5, 0x3e8

    sub-long v5, p7, v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    invoke-direct {p1, v3, v4, v0}, Lher/mod/HerAyuPro$EditRevision;-><init>(JLjava/lang/String;)V

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lher/mod/HerAyuPro$EditRevision;

    iget-object p1, p1, Lher/mod/HerAyuPro$EditRevision;->text:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    new-instance p1, Lher/mod/HerAyuPro$EditRevision;

    const-wide/16 v5, 0x1f4

    sub-long v5, p7, v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    invoke-direct {p1, v3, v4, v0}, Lher/mod/HerAyuPro$EditRevision;-><init>(JLjava/lang/String;)V

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_0
    new-instance p1, Lher/mod/HerAyuPro$EditRevision;

    const-wide/16 v3, 0x0

    cmp-long v0, p7, v3

    if-lez v0, :cond_5

    move-wide/from16 v3, p7

    goto :goto_1

    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    :goto_1
    invoke-direct {p1, v3, v4, v1}, Lher/mod/HerAyuPro$EditRevision;-><init>(JLjava/lang/String;)V

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    const/16 v0, 0x19

    if-le p1, v0, :cond_6

    const/4 p1, 0x0

    invoke-interface {v2, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_2

    :cond_6
    sget-object p1, Lher/mod/HerAyuPro;->EDIT_HISTORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p5, p6, p3, p4}, Lher/mod/HerAyuPro;->fallbackKey(JJ)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lher/mod/HerAyuPro;->saveEditsLocked(Landroid/content/Context;)V

    monitor-exit p2

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object p0, v0

    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_7
    :goto_3
    return-void

    :catchall_1
    move-exception v0

    :goto_4
    nop

    return-void
.end method

.method private static refreshVisibleChatCells()V
    .locals 2

    :try_start_0
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerAyuPro;->invalidateLpcTree(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    :goto_1
    nop

    return-void
.end method

.method private static resetBubbleAlphaIfNeeded(Landroid/view/View;)V
    .locals 2

    invoke-static {p0}, Lher/mod/HerAyuPro;->resolveBubbleWrapper(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const v1, 0x3f147ae1    # 0.58f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    return-void
.end method

.method private static resolveBubbleWrapper(Landroid/view/View;)Landroid/view/View;
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-static {v1}, Lher/mod/HerAyuPro;->isRecyclerInstance(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x5

    if-gt v1, v2, :cond_1

    :cond_0
    return-object v0

    :cond_1
    return-object p0
.end method

.method private static saveEditsLocked(Landroid/content/Context;)V
    .locals 10

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sget-object v1, Lher/mod/HerAyuPro;->EDIT_HISTORY:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "g"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lher/mod/HerAyuPro$EditRevision;

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "t"

    iget-wide v8, v5, Lher/mod/HerAyuPro$EditRevision;->timeMs:J

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v7, "v"

    iget-object v5, v5, Lher/mod/HerAyuPro$EditRevision;->text:Ljava/lang/String;

    invoke-virtual {v6, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    :cond_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_2
    invoke-static {p0}, Lher/mod/HerAyuPro;->editsFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lher/mod/HerAyuPro;->writeString(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    :goto_2
    nop

    return-void
.end method

.method private static saveVaultMetaAsync(Landroid/content/Context;)V
    .locals 2

    sget-object v0, Lher/mod/HerAyuPro;->VAULT_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lher/mod/HerAyuPro$13;

    invoke-direct {v1, p0}, Lher/mod/HerAyuPro$13;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static saveVaultMetaLocked(Landroid/content/Context;)V
    .locals 8

    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sget-object v2, Lher/mod/HerAyuPro;->MEDIA_VAULT:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lher/mod/HerAyuPro$MediaVaultItem;

    if-eqz v3, :cond_0

    iget-object v4, v3, Lher/mod/HerAyuPro$MediaVaultItem;->key:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "k"

    iget-object v6, v3, Lher/mod/HerAyuPro$MediaVaultItem;->key:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "c"

    iget-wide v6, v3, Lher/mod/HerAyuPro$MediaVaultItem;->chatId:J

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v5, "l"

    iget-wide v6, v3, Lher/mod/HerAyuPro$MediaVaultItem;->localId:J

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v5, "s"

    iget-wide v6, v3, Lher/mod/HerAyuPro$MediaVaultItem;->serverId:J

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v5, "t"

    iget-wide v6, v3, Lher/mod/HerAyuPro$MediaVaultItem;->timeMs:J

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v5, "m"

    iget v6, v3, Lher/mod/HerAyuPro$MediaVaultItem;->mediaType:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v5, "p"

    iget-object v6, v3, Lher/mod/HerAyuPro$MediaVaultItem;->localFilePath:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "u"

    iget-object v6, v3, Lher/mod/HerAyuPro$MediaVaultItem;->sourceUrl:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "d"

    iget-wide v6, v3, Lher/mod/HerAyuPro$MediaVaultItem;->durationMs:J

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_2
    invoke-static {p0}, Lher/mod/HerAyuPro;->vaultMetaFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lher/mod/HerAyuPro;->writeString(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :goto_1
    nop

    return-void
.end method

.method public static showEditHistorySheet(Landroid/app/Activity;JJJLjava/lang/String;Ljava/lang/String;J)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p7

    move-object/from16 v2, p8

    move-wide/from16 v3, p9

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v5

    if-eqz v5, :cond_0

    goto/16 :goto_6

    :cond_0
    invoke-static {v0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v5

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    const/high16 v7, 0x3f800000    # 1.0f

    mul-float v8, v6, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/4 v9, 0x2

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static/range {p0 .. p6}, Lher/mod/HerAyuPro;->getEditHistory(Landroid/content/Context;JJJ)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_2

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_1

    new-instance v10, Lher/mod/HerAyuPro$EditRevision;

    invoke-direct {v10, v3, v4, v1}, Lher/mod/HerAyuPro$EditRevision;-><init>(JLjava/lang/String;)V

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Lher/mod/HerAyuPro$EditRevision;

    invoke-direct {v1, v3, v4, v2}, Lher/mod/HerAyuPro$EditRevision;-><init>(JLjava/lang/String;)V

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Ljava/text/SimpleDateFormat;

    new-instance v4, Ljava/util/Locale;

    const-string v10, "ru"

    invoke-direct {v4, v10}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    const-string v10, "dd MMM, HH:mm:ss"

    invoke-direct {v3, v10, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v4

    const/4 v11, 0x0

    :goto_0
    if-ge v11, v4, :cond_a

    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lher/mod/HerAyuPro$EditRevision;

    if-nez v11, :cond_3

    move v13, v2

    goto :goto_1

    :cond_3
    const/4 v13, 0x0

    :goto_1
    add-int/lit8 v14, v4, -0x1

    if-ne v11, v14, :cond_4

    if-le v4, v2, :cond_4

    move v15, v2

    goto :goto_2

    :cond_4
    const/4 v15, 0x0

    :goto_2
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v16, 0x41600000    # 14.0f

    mul-float v16, v16, v6

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v10

    const/high16 v17, 0x41400000    # 12.0f

    mul-float v17, v17, v6

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v2

    move/from16 p7, v4

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v4

    move/from16 v16, v6

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v7, v10, v2, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v2, 0x1

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    nop

    iget v2, v5, Lher/mod/HerTheme;->surfaceElevated:I

    if-eqz v15, :cond_5

    iget v4, v5, Lher/mod/HerTheme;->primaryContainer:I

    const/high16 v6, 0x3e800000    # 0.25f

    invoke-static {v2, v4, v6}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v2

    :cond_5
    iget v4, v5, Lher/mod/HerTheme;->primaryAccent:I

    iget v6, v5, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v10, 0x41b00000    # 22.0f

    mul-float v10, v10, v16

    const/high16 v17, 0x40c00000    # 6.0f

    mul-float v17, v17, v16

    move/from16 p2, v2

    move/from16 p3, v4

    move/from16 p4, v6

    move-object/from16 p1, v7

    move/from16 p5, v8

    move/from16 p8, v10

    move/from16 p6, v11

    move/from16 p9, v17

    invoke-static/range {p1 .. p9}, Lher/mod/HerShapes;->applyExpressiveIslandRow(Landroid/view/View;IIIIIIFF)Landroid/graphics/drawable/Drawable;

    move-object/from16 v6, p1

    move/from16 v2, p5

    move/from16 v10, p6

    move/from16 v4, p7

    move/from16 v7, p9

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x0

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v13, :cond_6

    const-string v13, "\u041e\u0440\u0438\u0433\u0438\u043d\u0430\u043b"

    :goto_3
    move/from16 p5, v2

    goto :goto_4

    :cond_6
    if-eqz v15, :cond_7

    const-string v13, "\u0410\u043a\u0442\u0443\u0430\u043b\u044c\u043d\u0430\u044f \u0432\u0435\u0440\u0441\u0438\u044f"

    goto :goto_3

    :cond_7
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 p5, v2

    const-string v2, "\u041f\u0440\u0430\u0432\u043a\u0430 #"

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    :goto_4
    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41380000    # 11.5f

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz v15, :cond_8

    iget v2, v5, Lher/mod/HerTheme;->primaryAccent:I

    goto :goto_5

    :cond_8
    iget v2, v5, Lher/mod/HerTheme;->textSecondary:I

    :goto_5
    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v2, "sans-serif-medium"

    const/4 v13, 0x1

    invoke-static {v2, v13}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    move/from16 p9, v7

    const/4 v7, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v2, v7, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v7, Ljava/util/Date;

    move/from16 p1, v14

    iget-wide v13, v12, Lher/mod/HerAyuPro$EditRevision;->timeMs:J

    invoke-direct {v7, v13, v14}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41300000    # 11.0f

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    iget v7, v5, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v7, v12, Lher/mod/HerAyuPro$EditRevision;->text:Ljava/lang/String;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v7, v5, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41680000    # 14.5f

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static/range {p9 .. p9}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/4 v11, 0x0

    invoke-virtual {v2, v11, v7, v11, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Lher/mod/HerAyuPro$5;

    invoke-direct {v2, v0, v12}, Lher/mod/HerAyuPro$5;-><init>(Landroid/app/Activity;Lher/mod/HerAyuPro$EditRevision;)V

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v2, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move/from16 v7, p1

    if-ge v10, v7, :cond_9

    const/high16 v7, 0x40200000    # 2.5f

    mul-float v7, v7, v16

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    :cond_9
    invoke-virtual {v1, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v10, 0x1

    move/from16 v8, p5

    move v11, v2

    move/from16 v6, v16

    const/4 v2, 0x1

    const/high16 v7, 0x3f800000    # 1.0f

    goto/16 :goto_0

    :cond_a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0412\u0435\u0440\u0441\u0438\u0439 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u043d\u0430 \u043a\u0430\u0440\u0442\u043e\u0447\u043a\u0443, \u0447\u0442\u043e\u0431\u044b \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v6, "\u0418\u0441\u0442\u043e\u0440\u0438\u044f \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u0439"

    const-string v7, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const/4 v8, 0x0

    move-object/from16 p1, v0

    move-object/from16 p5, v1

    move-object/from16 p4, v2

    move-object/from16 p8, v3

    move-object/from16 p9, v4

    move-object/from16 p2, v5

    move-object/from16 p3, v6

    move-object/from16 p6, v7

    move-object/from16 p7, v8

    invoke-static/range {p1 .. p9}, Lher/mod/HerSheet;->showBottomSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/app/Dialog;

    return-void

    :cond_b
    :goto_6
    return-void
.end method

.method private static showFullPhotoSheet(Landroid/app/Activity;Lher/mod/HerTheme;Ljava/io/File;)V
    .locals 12

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x5a0

    invoke-static {v2, v3, v3}, Lher/mod/HerAyuPro;->decodeSampledBitmap(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-string v5, "\u0423\u0434\u0430\u043b\u0451\u043d\u043d\u043e\u0435 \u0444\u043e\u0442\u043e"

    const-string v8, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const/4 v9, 0x0

    move-object v3, p0

    move-object v4, p1

    invoke-static/range {v3 .. v11}, Lher/mod/HerSheet;->showBottomSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/app/Dialog;

    return-void
.end method

.method public static stopActiveVoice()V
    .locals 2

    sget-object v0, Lher/mod/HerAyuPro;->activeVoicePlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    sput-object v1, Lher/mod/HerAyuPro;->activeVoicePlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :goto_0
    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :cond_0
    :goto_1
    return-void
.end method

.method private static stripModMarkers(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "\u2063\u200d"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    if-ltz v1, :cond_1

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    const-string v1, "\u2063\u200e"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_2

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_2
    const-string v1, "\u200b"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u200c"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u2060"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u2063"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static vaultDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "hermax_ayu_vault"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-object v0
.end method

.method private static vaultMetaFile(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "hermax_ayu_vault_v2.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static writeString(Ljava/io/File;Ljava/lang/String;)V
    .locals 1

    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    :goto_1
    return-void
.end method
