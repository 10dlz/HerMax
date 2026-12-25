.class public final Lher/mod/HerChatsHeader;
.super Ljava/lang/Object;
.source "HerChatsHeader.java"


# static fields
.field public static final FILTER_ALL:Ljava/lang/String; = "all"

.field public static final FILTER_DM:Ljava/lang/String; = "dm"

.field public static final FILTER_GROUPS:Ljava/lang/String; = "groups"

.field public static final FILTER_STREAKS:Ljava/lang/String; = "streaks"

.field public static final FILTER_UNREAD:Ljava/lang/String; = "unread"

.field private static final ID_FILTER_BAR_HOST:I = 0x7f610098

.field private static final MAIN:Landroid/os/Handler;

.field private static volatile activeFilter:Ljava/lang/String;

.field private static volatile activeMainWidgetRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile lastMainRawList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile lastStreakChatsCount:I

.field private static volatile lastUnreadChatsCount:I

.field private static volatile streakChipRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile unreadChipRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetactiveFilter()Ljava/lang/String;
    .locals 1

    sget-object v0, Lher/mod/HerChatsHeader;->activeFilter:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetactiveMainWidgetRef()Ljava/lang/ref/WeakReference;
    .locals 1

    sget-object v0, Lher/mod/HerChatsHeader;->activeMainWidgetRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetlastMainRawList()Ljava/util/List;
    .locals 1

    sget-object v0, Lher/mod/HerChatsHeader;->lastMainRawList:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetstreakChipRef()Ljava/lang/ref/WeakReference;
    .locals 1

    sget-object v0, Lher/mod/HerChatsHeader;->streakChipRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetunreadChipRef()Ljava/lang/ref/WeakReference;
    .locals 1

    sget-object v0, Lher/mod/HerChatsHeader;->unreadChipRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputactiveFilter(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lher/mod/HerChatsHeader;->activeFilter:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$smfindRecyclerView(Landroid/view/ViewGroup;I)Landroid/view/View;
    .locals 0

    invoke-static {p0, p1}, Lher/mod/HerChatsHeader;->findRecyclerView(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smmountFilterStrip(Ljava/lang/Object;Landroid/view/ViewGroup;)V
    .locals 0

    invoke-static {p0, p1}, Lher/mod/HerChatsHeader;->mountFilterStrip(Ljava/lang/Object;Landroid/view/ViewGroup;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smshowUnreadPeekSheet(Landroid/app/Activity;Ljava/lang/Object;[Landroid/widget/TextView;[[Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lher/mod/HerChatsHeader;->showUnreadPeekSheet(Landroid/app/Activity;Ljava/lang/Object;[Landroid/widget/TextView;[[Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lher/mod/HerChatsHeader;->MAIN:Landroid/os/Handler;

    const-string v0, "all"

    sput-object v0, Lher/mod/HerChatsHeader;->activeFilter:Ljava/lang/String;

    const/4 v0, 0x0

    sput-object v0, Lher/mod/HerChatsHeader;->activeMainWidgetRef:Ljava/lang/ref/WeakReference;

    sput-object v0, Lher/mod/HerChatsHeader;->lastMainRawList:Ljava/util/List;

    sput-object v0, Lher/mod/HerChatsHeader;->unreadChipRef:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    sput v1, Lher/mod/HerChatsHeader;->lastUnreadChatsCount:I

    sput-object v0, Lher/mod/HerChatsHeader;->streakChipRef:Ljava/lang/ref/WeakReference;

    sput v1, Lher/mod/HerChatsHeader;->lastStreakChatsCount:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachToChatsWidget(Ljava/lang/Object;Landroid/view/View;)V
    .locals 4

    if-eqz p0, :cond_7

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    goto :goto_4

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-static {v0}, Lher/mod/HerPrivacy;->ensureLoaded(Landroid/content/Context;)V

    invoke-static {v0}, Lher/mod/StreakWidgetProvider;->requestUpdate(Landroid/content/Context;)V

    invoke-static {p0}, Lher/mod/HerChatsHeader;->getWidgetFolderId(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "all.chat.folder"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    move v1, v2

    :goto_1
    if-eqz v1, :cond_4

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v3, Lher/mod/HerChatsHeader;->activeMainWidgetRef:Ljava/lang/ref/WeakReference;

    new-instance v3, Lher/mod/HerChatsHeader$1;

    invoke-direct {v3, p1}, Lher/mod/HerChatsHeader$1;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_4
    if-eqz v1, :cond_6

    const-string v1, "chat_filter_chips"

    invoke-static {v0, v1, v2}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_2

    :cond_5
    new-instance v0, Lher/mod/HerChatsHeader$2;

    invoke-direct {v0, p0, p1}, Lher/mod/HerChatsHeader$2;-><init>(Ljava/lang/Object;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :cond_6
    :goto_2
    return-void

    :catchall_0
    move-exception p0

    :goto_3
    nop

    return-void

    :cond_7
    :goto_4
    return-void
.end method

.method public static filterChatList(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "*>;)",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    move-object/from16 v1, p1

    const/4 v0, 0x0

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    invoke-static {v0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    invoke-static {v0}, Lher/mod/HerPrivacy;->ensureLoaded(Landroid/content/Context;)V

    invoke-static/range {p0 .. p0}, Lher/mod/HerChatsHeader;->getWidgetFolderId(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "all.chat.folder"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    move v2, v3

    goto :goto_1

    :cond_3
    :goto_0
    move v2, v4

    :goto_1
    if-eqz v2, :cond_4

    new-instance v5, Ljava/lang/ref/WeakReference;

    move-object/from16 v6, p0

    invoke-direct {v5, v6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v5, Lher/mod/HerChatsHeader;->activeMainWidgetRef:Ljava/lang/ref/WeakReference;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v5, Lher/mod/HerChatsHeader;->lastMainRawList:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    const-string v5, "all"

    if-eqz v2, :cond_5

    :try_start_1
    const-string v6, "chat_filter_chips"

    invoke-static {v0, v6, v4}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_5

    sget-object v6, Lher/mod/HerChatsHeader;->activeFilter:Ljava/lang/String;

    goto :goto_2

    :cond_5
    move-object v6, v5

    :goto_2
    nop

    nop

    new-instance v7, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    move v9, v3

    move v10, v9

    move v11, v10

    :goto_3
    if-ge v9, v8, :cond_10

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_6

    goto/16 :goto_6

    :cond_6
    invoke-static {v0, v12}, Lher/mod/HerPrivacy;->updateChatSummaryFromQh3(Landroid/content/Context;Ljava/lang/Object;)V

    invoke-static {v12}, Lher/mod/HerCoreV3;->getQh3ChatId(Ljava/lang/Object;)J

    move-result-wide v13

    invoke-static {v0, v13, v14}, Lher/mod/HerPrivacy;->isChatHidden(Landroid/content/Context;J)Z

    move-result v15

    if-eqz v15, :cond_7

    goto :goto_6

    :cond_7
    invoke-static {v12}, Lher/mod/HerCoreV3;->getQh3Unread(Ljava/lang/Object;)I

    move-result v15

    if-lez v15, :cond_8

    add-int/lit8 v10, v10, 0x1

    :cond_8
    invoke-static {v12}, Lher/mod/HerCoreV3;->getQh3PeerId(Ljava/lang/Object;)J

    move-result-wide v16

    const-wide/16 v18, 0x0

    cmp-long v16, v16, v18

    if-lez v16, :cond_9

    move/from16 v16, v4

    goto :goto_4

    :cond_9
    move/from16 v16, v3

    :goto_4
    if-eqz v16, :cond_a

    invoke-static {v0, v13, v14, v4}, Lher/mod/ModStreaks;->getActiveStreak(Landroid/content/Context;JZ)I

    move-result v13

    if-lez v13, :cond_a

    move v13, v4

    goto :goto_5

    :cond_a
    move v13, v3

    :goto_5
    if-eqz v13, :cond_b

    add-int/lit8 v11, v11, 0x1

    :cond_b
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_f

    const-string v14, "unread"

    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_c

    if-gtz v15, :cond_c

    goto :goto_6

    :cond_c
    const-string v14, "dm"

    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_d

    if-nez v16, :cond_d

    goto :goto_6

    :cond_d
    const-string v14, "groups"

    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_e

    if-eqz v16, :cond_e

    goto :goto_6

    :cond_e
    const-string v14, "streaks"

    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_f

    if-nez v13, :cond_f

    goto :goto_6

    :cond_f
    invoke-interface {v7, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :cond_10
    if-eqz v2, :cond_12

    sget v0, Lher/mod/HerChatsHeader;->lastUnreadChatsCount:I

    if-ne v10, v0, :cond_11

    sget v0, Lher/mod/HerChatsHeader;->lastStreakChatsCount:I

    if-eq v11, v0, :cond_12

    :cond_11
    sput v10, Lher/mod/HerChatsHeader;->lastUnreadChatsCount:I

    sput v11, Lher/mod/HerChatsHeader;->lastStreakChatsCount:I

    nop

    nop

    sget-object v0, Lher/mod/HerChatsHeader;->MAIN:Landroid/os/Handler;

    new-instance v2, Lher/mod/HerChatsHeader$9;

    invoke-direct {v2, v10, v11}, Lher/mod/HerChatsHeader$9;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_12
    return-object v7

    :catchall_0
    move-exception v0

    return-object v1
.end method

.method private static findRecyclerView(Landroid/view/ViewGroup;I)Landroid/view/View;
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    const/4 v1, 0x5

    if-le p1, v1, :cond_0

    goto :goto_3

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    :goto_1
    if-eqz v4, :cond_3

    const-class v5, Ljava/lang/Object;

    if-eq v4, v5, :cond_3

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "Recycler"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    return-object v3

    :cond_2
    invoke-virtual {v4}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v4

    goto :goto_1

    :cond_3
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_4

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v4

    const v5, 0x7f610098

    if-eq v4, v5, :cond_4

    check-cast v3, Landroid/view/ViewGroup;

    add-int/lit8 v4, p1, 0x1

    invoke-static {v3, v4}, Lher/mod/HerChatsHeader;->findRecyclerView(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_4

    return-object v3

    :cond_4
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return-object v0

    :cond_6
    :goto_3
    return-object v0
.end method

.method private static getWidgetFolderId(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "e"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_1

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :cond_1
    return-object v0

    :catchall_0
    move-exception p0

    return-object v0
.end method

.method private static mountFilterStrip(Ljava/lang/Object;Landroid/view/ViewGroup;)V
    .locals 27

    move-object/from16 v2, p1

    const-string v0, "streaks"

    const-string v1, "all"

    const-string v3, "unread"

    :try_start_0
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v5

    if-nez v5, :cond_0

    return-void

    :cond_0
    const v4, 0x7f610098

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_1

    invoke-virtual {v2, v6}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1
    invoke-static {v5}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v10

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v12, v6, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/4 v7, 0x2

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->setId(I)V

    const/4 v14, 0x1

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41400000    # 12.0f

    mul-float/2addr v4, v12

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/high16 v8, 0x40e00000    # 7.0f

    mul-float/2addr v8, v12

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v13, v7, v9, v4, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v4, 0x41c00000    # 24.0f

    mul-float/2addr v4, v12

    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->setElevation(F)V

    iget v4, v10, Lher/mod/HerTheme;->bgCanvas:I

    const/16 v7, 0xf6

    invoke-static {v4, v7}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v4

    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setClickable(Z)V

    new-instance v15, Landroid/widget/HorizontalScrollView;

    invoke-direct {v15, v5}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v15, v4}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    invoke-virtual {v15, v4}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    new-instance v7, Landroid/widget/FrameLayout;

    invoke-direct {v7, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v8, 0x40600000    # 3.5f

    mul-float/2addr v8, v12

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v7, v8, v8, v8, v8}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    iget v8, v10, Lher/mod/HerTheme;->surfaceElevated:I

    iget-boolean v9, v10, Lher/mod/HerTheme;->isDark:Z

    if-eqz v9, :cond_2

    const/16 v9, 0xe4

    goto :goto_0

    :cond_2
    const/16 v9, 0xf2

    :goto_0
    invoke-static {v8, v9}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v8

    iget v9, v10, Lher/mod/HerTheme;->strokeSubtle:I

    const v11, 0x4479c000    # 999.0f

    mul-float/2addr v11, v12

    invoke-static {v8, v9, v6, v11}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget v6, v10, Lher/mod/HerTheme;->primaryAccent:I

    invoke-static {v6, v4, v4, v11}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v9, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x42680000    # 58.0f

    mul-float/2addr v8, v12

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/high16 v11, 0x41f00000    # 30.0f

    mul-float v16, v12, v11

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-direct {v6, v8, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v8, "\u0412\u0441\u0435"

    filled-new-array {v1, v8}, [Ljava/lang/String;

    move-result-object v8

    sget v11, Lher/mod/HerChatsHeader;->lastUnreadChatsCount:I

    if-lez v11, :cond_3

    sget v11, Lher/mod/HerChatsHeader;->lastUnreadChatsCount:I

    move/from16 v17, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v18, v14

    const-string v14, "\u041d\u0435\u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043d\u043d\u044b\u0435 \u00b7 "

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_3
    move/from16 v17, v4

    move/from16 v18, v14

    const-string v4, "\u041d\u0435\u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043d\u043d\u044b\u0435"

    :goto_1
    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v4

    const-string v11, "dm"

    const-string v14, "\u041b\u0438\u0447\u043d\u044b\u0435"

    filled-new-array {v11, v14}, [Ljava/lang/String;

    move-result-object v11

    const-string v14, "groups"

    move-object/from16 v19, v6

    const-string v6, "\u0413\u0440\u0443\u043f\u043f\u044b"

    filled-new-array {v14, v6}, [Ljava/lang/String;

    move-result-object v6

    sget v14, Lher/mod/HerChatsHeader;->lastStreakChatsCount:I

    if-lez v14, :cond_4

    sget v14, Lher/mod/HerChatsHeader;->lastStreakChatsCount:I

    move-object/from16 v20, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v21, v9

    const-string v9, "\u041e\u0433\u043e\u043d\u044c\u043a\u0438 \u00b7 "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_2

    :cond_4
    move-object/from16 v20, v7

    move-object/from16 v21, v9

    const-string v7, "\u041e\u0433\u043e\u043d\u044c\u043a\u0438"

    :goto_2
    filled-new-array {v0, v7}, [Ljava/lang/String;

    move-result-object v7

    filled-new-array {v8, v4, v11, v6, v7}, [[Ljava/lang/String;

    move-result-object v8

    const/4 v14, 0x5

    new-array v4, v14, [Landroid/widget/TextView;

    move/from16 v6, v17

    :goto_3
    if-ge v6, v14, :cond_b

    nop

    aget-object v11, v8, v6

    aget-object v11, v11, v17

    const/high16 v22, 0x40c00000    # 6.0f

    sget-object v7, Lher/mod/HerChatsHeader;->activeFilter:Ljava/lang/String;

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v23, v8, v6

    aget-object v9, v23, v18

    invoke-virtual {v14, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v9, 0x41480000    # 12.5f

    invoke-virtual {v14, v9}, Landroid/widget/TextView;->setTextSize(F)V

    move/from16 v9, v18

    invoke-virtual {v14, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v9, 0x11

    invoke-virtual {v14, v9}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v9, 0x41500000    # 13.0f

    mul-float/2addr v9, v12

    move-object/from16 v23, v4

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v4

    mul-float v22, v22, v12

    move/from16 v25, v6

    invoke-static/range {v22 .. v22}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    move/from16 v26, v7

    invoke-static/range {v22 .. v22}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v14, v4, v6, v9, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    const-string v4, "sans-serif-medium"

    if-eqz v26, :cond_5

    const/4 v6, 0x1

    goto :goto_4

    :cond_5
    move/from16 v6, v17

    :goto_4
    invoke-static {v4, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz v26, :cond_6

    iget v4, v10, Lher/mod/HerTheme;->onPrimaryAccent:I

    goto :goto_5

    :cond_6
    iget v4, v10, Lher/mod/HerTheme;->textSecondary:I

    :goto_5
    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setTextColor(I)V

    aput-object v14, v23, v25

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v14}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v4, Lher/mod/HerChatsHeader;->unreadChipRef:Ljava/lang/ref/WeakReference;

    goto :goto_6

    :cond_7
    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v14}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v4, Lher/mod/HerChatsHeader;->streakChipRef:Ljava/lang/ref/WeakReference;

    :cond_8
    :goto_6
    new-instance v6, Lher/mod/HerChatsHeader$3;

    move-object v9, v8

    move-object v7, v11

    move-object/from16 v11, v21

    move-object/from16 v8, v23

    const/16 v24, -0x2

    invoke-direct/range {v6 .. v11}, Lher/mod/HerChatsHeader$3;-><init>(Ljava/lang/String;[Landroid/widget/TextView;[[Ljava/lang/String;Lher/mod/HerTheme;Landroid/view/View;)V

    move-object v4, v8

    move-object v8, v9

    invoke-virtual {v14, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    new-instance v6, Lher/mod/HerChatsHeader$4;

    move-object/from16 v9, p0

    invoke-direct {v6, v5, v9}, Lher/mod/HerChatsHeader$4;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    invoke-virtual {v14, v6}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    move-object/from16 v11, v20

    move/from16 v20, v17

    move-object/from16 v17, v0

    move-object/from16 v0, v19

    move-object/from16 v19, v1

    move/from16 v1, v24

    goto :goto_7

    :cond_9
    move-object/from16 v9, p0

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    move-object v7, v4

    new-instance v4, Lher/mod/HerChatsHeader$5;

    move-object v6, v9

    move-object/from16 v11, v20

    move-object/from16 v9, v21

    move/from16 v20, v17

    move-object/from16 v17, v0

    move-object/from16 v0, v19

    move-object/from16 v19, v1

    move/from16 v1, v24

    invoke-direct/range {v4 .. v9}, Lher/mod/HerChatsHeader$5;-><init>(Landroid/content/Context;Ljava/lang/Object;[Landroid/widget/TextView;[[Ljava/lang/String;Landroid/view/View;)V

    move-object v6, v4

    move-object v4, v7

    invoke-virtual {v14, v6}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_7

    :cond_a
    move-object/from16 v11, v20

    move/from16 v20, v17

    move-object/from16 v17, v0

    move-object/from16 v0, v19

    move-object/from16 v19, v1

    move/from16 v1, v24

    :goto_7
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-direct {v6, v1, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v14, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v6, v25, 0x1

    move-object/from16 v1, v19

    const/4 v14, 0x5

    const/16 v18, 0x1

    move-object/from16 v19, v0

    move-object/from16 v0, v17

    move/from16 v17, v20

    move-object/from16 v20, v11

    goto/16 :goto_3

    :cond_b
    move-object/from16 v0, v19

    move-object/from16 v11, v20

    const/4 v1, -0x2

    const/high16 v22, 0x40c00000    # 6.0f

    move/from16 v20, v17

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v15, v11}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget v3, v10, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f400000    # 0.75f

    mul-float/2addr v5, v12

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/4 v9, 0x1

    invoke-static {v9, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    mul-float v7, v12, v22

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v13, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x30

    invoke-direct {v0, v6, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v13, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v13}, Landroid/widget/LinearLayout;->bringToFront()V

    const/4 v9, 0x1

    new-array v7, v9, [Z

    aput-boolean v20, v7, v20

    new-instance v0, Lher/mod/HerChatsHeader$6;

    move-object v3, v8

    move v6, v12

    move-object v1, v13

    move-object/from16 v5, v21

    invoke-direct/range {v0 .. v7}, Lher/mod/HerChatsHeader$6;-><init>(Landroid/widget/LinearLayout;Landroid/view/ViewGroup;[[Ljava/lang/String;[Landroid/widget/TextView;Landroid/view/View;F[Z)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    const-wide/16 v3, 0xb4

    invoke-virtual {v1, v0, v3, v4}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    const-wide/16 v3, 0x226

    invoke-virtual {v1, v0, v3, v4}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    const-wide/16 v3, 0x44c

    invoke-virtual {v1, v0, v3, v4}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    new-instance v3, Lher/mod/HerChatsHeader$7;

    invoke-direct {v3, v1, v0}, Lher/mod/HerChatsHeader$7;-><init>(Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    new-instance v3, Lher/mod/HerChatsHeader$8;

    invoke-direct {v3, v2, v7, v1, v0}, Lher/mod/HerChatsHeader$8;-><init>(Landroid/view/ViewGroup;[ZLandroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_8

    :catchall_0
    move-exception v0

    :goto_8
    nop

    return-void
.end method

.method public static openChatById(Landroid/app/Activity;Ljava/lang/Object;J)V
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long p0, p2, v0

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    :try_start_0
    sget-object p0, Lher/mod/HerChatsHeader;->activeMainWidgetRef:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_2

    sget-object p0, Lher/mod/HerChatsHeader;->activeMainWidgetRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string v0, "x1"

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :cond_3
    :goto_1
    nop

    return-void
.end method

.method public static requestRefreshActiveList()V
    .locals 2

    sget-object v0, Lher/mod/HerChatsHeader;->MAIN:Landroid/os/Handler;

    new-instance v1, Lher/mod/HerChatsHeader$10;

    invoke-direct {v1}, Lher/mod/HerChatsHeader$10;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static showUnreadPeekSheet(Landroid/app/Activity;Ljava/lang/Object;[Landroid/widget/TextView;[[Ljava/lang/String;Landroid/view/View;)V
    .locals 30

    move-object/from16 v0, p0

    sget-object v1, Lher/mod/HerChatsHeader;->lastMainRawList:Ljava/util/List;

    const/4 v9, 0x0

    if-eqz v1, :cond_c

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    move v4, v9

    goto/16 :goto_7

    :cond_0
    invoke-static {v0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v6

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v7, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v8, 0x3f800000    # 1.0f

    mul-float v2, v7, v8

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v10, 0x2

    invoke-static {v10, v2}, Ljava/lang/Math;->max(II)I

    move-result v11

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    nop

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    move v3, v9

    move v13, v3

    :goto_0
    if-ge v3, v2, :cond_4

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v4}, Lher/mod/HerCoreV3;->getQh3ChatId(Ljava/lang/Object;)J

    move-result-wide v14

    invoke-static {v0, v14, v15}, Lher/mod/HerPrivacy;->isChatHidden(Landroid/content/Context;J)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {v4}, Lher/mod/HerCoreV3;->getQh3Unread(Ljava/lang/Object;)I

    move-result v5

    if-lez v5, :cond_3

    invoke-interface {v12, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/2addr v13, v5

    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "\u0412\u0441\u0435 \u043e\u0442\u043a\u0440\u044b\u0442\u044b\u0435 \u0447\u0430\u0442\u044b \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043d\u044b"

    invoke-static {v0, v1, v9}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_5
    const/4 v14, 0x1

    new-array v1, v14, [Landroid/app/Dialog;

    new-instance v15, Landroid/widget/ScrollView;

    invoke-direct {v15, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v15, v9}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v2, v2

    const v3, 0x3f051eb8    # 0.52f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x43d20000    # 420.0f

    mul-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v3}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v3

    move v5, v9

    :goto_2
    if-ge v5, v3, :cond_b

    invoke-interface {v12, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move/from16 v18, v4

    move/from16 v17, v5

    invoke-static/range {v16 .. v16}, Lher/mod/HerCoreV3;->getQh3ChatId(Ljava/lang/Object;)J

    move-result-wide v4

    invoke-static/range {v16 .. v16}, Lher/mod/HerCoreV3;->getQh3Unread(Ljava/lang/Object;)I

    move-result v19

    invoke-static/range {v16 .. v16}, Lher/mod/HerCoreV3;->getQh3Title(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v20

    if-eqz v20, :cond_7

    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->isEmpty()Z

    move-result v21

    if-eqz v21, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v20

    move-object/from16 v8, v20

    goto :goto_4

    :cond_7
    :goto_3
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0427\u0430\u0442 #"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_4
    invoke-static/range {v16 .. v16}, Lher/mod/HerCoreV3;->getQh3Subtitle(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_9

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_8

    goto :goto_5

    :cond_8
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    goto :goto_6

    :cond_9
    :goto_5
    const-string v10, "\u041d\u043e\u0432\u043e\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435"

    :goto_6
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v22, 0x41500000    # 13.0f

    mul-float v22, v22, v7

    invoke-static/range {v22 .. v22}, Ljava/lang/Math;->round(F)I

    move-result v14

    move-object/from16 v24, v1

    const/high16 v1, 0x41300000    # 11.0f

    mul-float v25, v7, v1

    invoke-static/range {v25 .. v25}, Ljava/lang/Math;->round(F)I

    move-result v1

    move-object/from16 v26, v2

    invoke-static/range {v22 .. v22}, Ljava/lang/Math;->round(F)I

    move-result v2

    move/from16 v22, v3

    invoke-static/range {v25 .. v25}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v9, v14, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v1, v6, Lher/mod/HerTheme;->surfaceElevated:I

    iget v2, v6, Lher/mod/HerTheme;->primaryContainer:I

    iget v3, v6, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v14, 0x41900000    # 18.0f

    mul-float/2addr v14, v7

    invoke-static {v1, v2, v3, v11, v14}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v3, v6, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v14, 0x1

    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setSingleLine(Z)V

    move/from16 v25, v3

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const-string v3, "sans-serif-medium"

    move-wide/from16 v27, v4

    invoke-static {v3, v14}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    move/from16 v21, v7

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    invoke-direct {v4, v7, v14, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static/range {v19 .. v19}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v4, v6, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41300000    # 11.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v7, 0x1

    invoke-static {v3, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v3, 0x40e00000    # 7.0f

    mul-float v19, v21, v3

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v4, v4, v21

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v2, v3, v5, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v3, v6, Lher/mod/HerTheme;->primaryAccent:I

    const v4, 0x4479c000    # 999.0f

    mul-float v7, v21, v4

    const/4 v4, 0x0

    invoke-static {v3, v4, v4, v7}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41000000    # 8.0f

    mul-float v7, v21, v4

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v3, 0x41e00000    # 28.0f

    mul-float v7, v21, v3

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget v4, v6, Lher/mod/HerTheme;->surfaceCard:I

    iget v5, v6, Lher/mod/HerTheme;->primaryContainer:I

    iget v7, v6, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v29, 0x41100000    # 9.0f

    mul-float v14, v21, v29

    invoke-static {v4, v5, v7, v11, v14}, Lher/mod/HerShapes;->rippleSquircle(IIIIF)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v5, Lher/mod/HerShapes$GlyphDrawable;

    const/16 v7, 0x25

    iget v14, v6, Lher/mod/HerTheme;->primaryAccent:I

    invoke-direct {v5, v7, v14}, Lher/mod/HerShapes$GlyphDrawable;-><init>(II)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    mul-float v7, v21, v25

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    move/from16 v25, v11

    const/16 v11, 0x11

    invoke-direct {v5, v14, v7, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v2}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v4, Lher/mod/HerChatsHeader$11;

    invoke-direct {v4, v0, v8, v10}, Lher/mod/HerChatsHeader$11;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float v7, v21, v3

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, v6, Lher/mod/HerTheme;->textSecondary:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v7, 0x2

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v2, 0x40800000    # 4.0f

    mul-float v2, v2, v21

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v9}, Lher/mod/HerMotion;->touch(Landroid/view/View;)V

    new-instance v0, Lher/mod/HerChatsHeader$12;

    const/high16 v23, 0x3f800000    # 1.0f

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v10, v17

    move/from16 v11, v18

    move-object/from16 v1, v24

    move-object/from16 v8, v26

    move-wide/from16 v4, v27

    invoke-direct/range {v0 .. v5}, Lher/mod/HerChatsHeader$12;-><init>([Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/Object;J)V

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v11, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    add-int/lit8 v3, v22, -0x1

    if-ge v10, v3, :cond_a

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    :cond_a
    invoke-virtual {v8, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v10, 0x1

    move-object/from16 v0, p0

    move v10, v7

    move-object v2, v8

    move v4, v11

    move/from16 v7, v21

    move/from16 v3, v22

    move/from16 v8, v23

    move-object/from16 v1, v24

    move/from16 v11, v25

    const/4 v9, 0x0

    const/4 v14, 0x1

    goto/16 :goto_2

    :cond_b
    move-object/from16 v24, v1

    move-object v8, v2

    invoke-virtual {v15, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    nop

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0447\u0430\u0442\u043e\u0432 \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u0441\u043e\u043e\u0431\u0449. (\u0431\u0435\u0437 \u0433\u0430\u043b\u043e\u0447\u0435\u043a \u043f\u0440\u043e\u0447\u0442\u0435\u043d\u0438\u044f)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v0, Lher/mod/HerChatsHeader$13;

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v4, p4

    invoke-direct {v0, v1, v2, v6, v4}, Lher/mod/HerChatsHeader$13;-><init>([Landroid/widget/TextView;[[Ljava/lang/String;Lher/mod/HerTheme;Landroid/view/View;)V

    const-string v2, "\u041e\u0431\u0437\u043e\u0440 \u043d\u0435\u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043d\u043d\u044b\u0445"

    const-string v5, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u0444\u0438\u043b\u044c\u0442\u0440"

    const-string v7, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const/4 v8, 0x0

    move-object v1, v6

    move-object v4, v15

    move-object v6, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v8}, Lher/mod/HerSheet;->showBottomSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    const/4 v4, 0x0

    aput-object v0, v24, v4

    return-void

    :cond_c
    move v4, v9

    :goto_7
    const-string v1, "\u0421\u043f\u0438\u0441\u043e\u043a \u0447\u0430\u0442\u043e\u0432 \u0435\u0449\u0451 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442\u0441\u044f"

    invoke-static {v0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
