.class public final Lher/mod/ModStreaks;
.super Ljava/lang/Object;
.source "ModStreaks.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/ModStreaks$StreakState;
    }
.end annotation


# static fields
.field private static final FLAME_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field public static final STATE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Lher/mod/ModStreaks$StreakState;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile cacheLoaded:Z

.field private static volatile cachedTzCheckedAt:J

.field private static volatile cachedTzOffsetMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModStreaks;->STATE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 37
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModStreaks;->FLAME_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static countActiveStreaks(Landroid/content/Context;)I
    .locals 7

    .line 225
    nop

    .line 227
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lher/mod/ModStreaks;->ensureLoaded(Landroid/content/Context;)V

    .line 228
    invoke-static {}, Lher/mod/ModStreaks;->todayEpochDay()J

    move-result-wide v1

    .line 229
    sget-object p0, Lher/mod/ModStreaks;->STATE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lher/mod/ModStreaks$StreakState;

    .line 230
    iget v4, v3, Lher/mod/ModStreaks$StreakState;->streak:I

    const/4 v5, 0x3

    if-lt v4, v5, :cond_0

    iget-wide v3, v3, Lher/mod/ModStreaks$StreakState;->lastMutual:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long v3, v1, v3

    const-wide/16 v5, 0x1

    cmp-long v3, v3, v5

    if-gtz v3, :cond_0

    .line 231
    add-int/lit8 v0, v0, 0x1

    .line 233
    :cond_0
    goto :goto_0

    .line 234
    :catchall_0
    move-exception p0

    :cond_1
    nop

    .line 235
    return v0
.end method

.method public static decorateTitle(Landroid/content/Context;Ljava/lang/CharSequence;JZI)Ljava/lang/CharSequence;
    .locals 7

    .line 311
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move v4, p4

    move v5, p5

    invoke-static/range {v0 .. v6}, Lher/mod/ModStreaks;->decorateTitle(Landroid/content/Context;Ljava/lang/CharSequence;JZIZ)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static decorateTitle(Landroid/content/Context;Ljava/lang/CharSequence;JZIZ)Ljava/lang/CharSequence;
    .locals 3

    .line 271
    if-eqz p1, :cond_d

    if-eqz p4, :cond_d

    const-wide/16 v0, 0x0

    cmp-long p4, p2, v0

    if-nez p4, :cond_0

    goto/16 :goto_9

    .line 273
    :cond_0
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 274
    if-eqz p0, :cond_c

    const-string p4, "streaks_enabled"

    const/4 v0, 0x1

    invoke-static {p0, p4, v0}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p4

    if-nez p4, :cond_1

    goto/16 :goto_8

    .line 276
    :cond_1
    invoke-static {p0, p2, p3, v0}, Lher/mod/ModStreaks;->getRawStreakDays(Landroid/content/Context;JZ)I

    move-result p2

    .line 277
    const/4 p3, 0x3

    if-ge p2, p3, :cond_2

    if-nez p6, :cond_2

    return-object p1

    .line 279
    :cond_2
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object p4

    .line 280
    instance-of p6, p1, Landroid/text/SpannableStringBuilder;

    if-eqz p6, :cond_3

    .line 281
    move-object p6, p1

    check-cast p6, Landroid/text/SpannableStringBuilder;

    goto :goto_0

    .line 282
    :cond_3
    new-instance p6, Landroid/text/SpannableStringBuilder;

    invoke-direct {p6, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 283
    :goto_0
    const-string v1, "  \u200b"

    invoke-virtual {p6, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 284
    invoke-virtual {p6}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    sub-int/2addr v1, v0

    .line 285
    if-lez p5, :cond_4

    goto :goto_1

    :cond_4
    const/high16 p5, 0x41800000    # 16.0f

    invoke-static {p0, p5}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p5

    .line 287
    :goto_1
    if-lt p2, p3, :cond_5

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    .line 288
    :goto_2
    if-eqz v0, :cond_6

    iget p3, p4, Lher/mod/ModPrefs$Palette;->flameBg:I

    goto :goto_3

    :cond_6
    iget p3, p4, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    .line 289
    :goto_3
    if-eqz v0, :cond_7

    iget v2, p4, Lher/mod/ModPrefs$Palette;->flameInk:I

    goto :goto_4

    :cond_7
    iget v2, p4, Lher/mod/ModPrefs$Palette;->inkMuted:I

    .line 290
    :goto_4
    invoke-static {p0, p3, v2, p5}, Lher/mod/ModStreaks;->getCachedFlameDrawable(Landroid/content/Context;III)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 291
    new-instance p3, Landroid/text/style/ImageSpan;

    const/4 p5, 0x2

    invoke-direct {p3, p0, p5}, Landroid/text/style/ImageSpan;-><init>(Landroid/graphics/drawable/Drawable;I)V

    invoke-virtual {p6}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p0

    const/16 p5, 0x21

    invoke-virtual {p6, p3, v1, p0, p5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 294
    const-string p0, " "

    if-eqz v0, :cond_8

    .line 295
    :try_start_1
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_5

    .line 296
    :cond_8
    if-lez p2, :cond_9

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "/3"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_5

    :cond_9
    const-string p0, " \u041d\u0430\u0447\u0430\u0442\u044c"

    .line 297
    :goto_5
    invoke-virtual {p6}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p2

    .line 298
    invoke-virtual {p6, p0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 299
    new-instance p0, Landroid/text/style/ForegroundColorSpan;

    if-eqz v0, :cond_a

    iget p3, p4, Lher/mod/ModPrefs$Palette;->accent:I

    goto :goto_6

    :cond_a
    iget p3, p4, Lher/mod/ModPrefs$Palette;->inkMuted:I

    :goto_6
    invoke-direct {p0, p3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {p6}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p3

    invoke-virtual {p6, p0, p2, p3, p5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 301
    new-instance p0, Landroid/text/style/RelativeSizeSpan;

    if-eqz v0, :cond_b

    const p3, 0x3f570a3d    # 0.84f

    goto :goto_7

    :cond_b
    const p3, 0x3f428f5c    # 0.76f

    :goto_7
    invoke-direct {p0, p3}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {p6}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p3

    invoke-virtual {p6, p0, p2, p3, p5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 303
    return-object p6

    .line 274
    :cond_c
    :goto_8
    return-object p1

    .line 304
    :catchall_0
    move-exception p0

    .line 305
    return-object p1

    .line 271
    :cond_d
    :goto_9
    return-object p1
.end method

.method public static ensureLoaded(Landroid/content/Context;)V
    .locals 6

    .line 70
    sget-boolean v0, Lher/mod/ModStreaks;->cacheLoaded:Z

    if-eqz v0, :cond_0

    return-void

    .line 71
    :cond_0
    const-class v0, Lher/mod/ModStreaks;

    monitor-enter v0

    .line 72
    :try_start_0
    sget-boolean v1, Lher/mod/ModStreaks;->cacheLoaded:Z

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    .line 73
    :cond_1
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 74
    if-nez p0, :cond_2

    monitor-exit v0

    return-void

    .line 75
    :cond_2
    invoke-static {p0}, Lher/mod/ModPrefs;->streakPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 76
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    .line 77
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 78
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 79
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 80
    if-eqz v3, :cond_3

    if-nez v1, :cond_4

    goto :goto_0

    .line 81
    :cond_4
    const/16 v4, 0x5f

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 82
    if-lez v4, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v2

    if-lt v4, v5, :cond_5

    goto :goto_0

    .line 83
    :cond_5
    const/4 v2, 0x0

    invoke-virtual {v3, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 85
    add-int/lit8 v4, v4, 0x1

    :try_start_1
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 86
    sget-object v5, Lher/mod/ModStreaks;->STATE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    new-instance v4, Lher/mod/ModStreaks$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lher/mod/ModStreaks$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v5, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lher/mod/ModStreaks$StreakState;

    .line 87
    const-string v4, "in"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    instance-of v4, v1, Ljava/lang/Number;

    if-eqz v4, :cond_6

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    iput-wide v1, v3, Lher/mod/ModStreaks$StreakState;->inDay:J

    goto :goto_1

    .line 88
    :cond_6
    const-string v4, "out"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    instance-of v4, v1, Ljava/lang/Number;

    if-eqz v4, :cond_7

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    iput-wide v1, v3, Lher/mod/ModStreaks$StreakState;->outDay:J

    goto :goto_1

    .line 89
    :cond_7
    const-string v4, "mut"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    instance-of v4, v1, Ljava/lang/Number;

    if-eqz v4, :cond_8

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    iput-wide v1, v3, Lher/mod/ModStreaks$StreakState;->lastMutual:J

    goto :goto_1

    .line 90
    :cond_8
    const-string v4, "cnt"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    instance-of v2, v1, Ljava/lang/Number;

    if-eqz v2, :cond_9

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iput v1, v3, Lher/mod/ModStreaks$StreakState;->streak:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 91
    :catchall_0
    move-exception v1

    :cond_9
    :goto_1
    nop

    .line 92
    goto/16 :goto_0

    .line 93
    :cond_a
    :try_start_2
    sput-boolean v2, Lher/mod/ModStreaks;->cacheLoaded:Z

    .line 94
    monitor-exit v0

    .line 95
    return-void

    .line 94
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public static epochDay(J)J
    .locals 2

    .line 61
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    const-wide/16 p0, -0x1

    return-wide p0

    .line 62
    :cond_0
    invoke-static {}, Lher/mod/ModStreaks;->tzOffsetMs()J

    move-result-wide v0

    add-long/2addr p0, v0

    const-wide/32 v0, 0x5265c00

    div-long/2addr p0, v0

    return-wide p0
.end method

.method public static declared-synchronized forceDeveloperStart(Landroid/content/Context;JZ)Z
    .locals 5

    const-class v0, Lher/mod/ModStreaks;

    monitor-enter v0

    .line 173
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 174
    if-eqz p0, :cond_3

    if-eqz p3, :cond_3

    const-wide/16 v1, 0x0

    cmp-long p3, p1, v1

    if-eqz p3, :cond_3

    invoke-static {p0}, Lher/mod/ModBadges;->isDeveloper(Landroid/content/Context;)Z

    move-result p3

    if-nez p3, :cond_0

    goto :goto_0

    .line 177
    :cond_0
    invoke-static {p0}, Lher/mod/ModStreaks;->ensureLoaded(Landroid/content/Context;)V

    .line 178
    invoke-static {}, Lher/mod/ModStreaks;->todayEpochDay()J

    move-result-wide v1

    .line 179
    sget-object p3, Lher/mod/ModStreaks;->STATE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lher/mod/ModStreaks$StreakState;

    .line 180
    if-nez p3, :cond_1

    .line 181
    new-instance p3, Lher/mod/ModStreaks$StreakState;

    const/4 v3, 0x0

    invoke-direct {p3, v3}, Lher/mod/ModStreaks$StreakState;-><init>(Lher/mod/ModStreaks$StreakState-IA;)V

    .line 182
    sget-object v3, Lher/mod/ModStreaks;->STATE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4, p3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    :cond_1
    iput-wide v1, p3, Lher/mod/ModStreaks$StreakState;->inDay:J

    .line 185
    iput-wide v1, p3, Lher/mod/ModStreaks$StreakState;->outDay:J

    .line 186
    iput-wide v1, p3, Lher/mod/ModStreaks$StreakState;->lastMutual:J

    .line 187
    iget v1, p3, Lher/mod/ModStreaks$StreakState;->streak:I

    const/4 v2, 0x3

    if-ge v1, v2, :cond_2

    iput v2, p3, Lher/mod/ModStreaks$StreakState;->streak:I

    .line 188
    :cond_2
    invoke-static {p0, p1, p2, p3}, Lher/mod/ModStreaks;->persistState(Landroid/content/Context;JLher/mod/ModStreaks$StreakState;)V

    .line 189
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 175
    :cond_3
    :goto_0
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 172
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static getActiveStreak(Landroid/content/Context;JZ)I
    .locals 0

    .line 220
    invoke-static {p0, p1, p2, p3}, Lher/mod/ModStreaks;->getRawStreakDays(Landroid/content/Context;JZ)I

    move-result p0

    .line 221
    const/4 p1, 0x3

    if-lt p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static getCachedFlameDrawable(Landroid/content/Context;III)Landroid/graphics/drawable/Drawable;
    .locals 6

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 240
    sget-object v1, Lher/mod/ModStreaks;->FLAME_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    .line 241
    if-eqz v1, :cond_0

    return-object v1

    .line 242
    :cond_0
    sget-object v1, Lher/mod/ModStreaks;->FLAME_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    const/16 v2, 0x18

    if-le v1, v2, :cond_1

    sget-object v1, Lher/mod/ModStreaks;->FLAME_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 244
    :cond_1
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p3, p3, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 245
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 246
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 247
    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 248
    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 249
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 250
    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 251
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 253
    int-to-float p2, p3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, p2

    .line 254
    nop

    .line 255
    const v5, 0x3ef5c28f    # 0.48f

    mul-float/2addr v5, p2

    invoke-virtual {v2, v4, v4, v5, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 256
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    .line 257
    const v5, 0x3e8f5c29    # 0.28f

    mul-float/2addr p2, v5

    invoke-static {v3, v4, v4, p2}, Lher/mod/DuotoneUI;->buildFlamePath(Landroid/graphics/Path;FFF)V

    .line 258
    invoke-virtual {v2, v3, p1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 260
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {p1, p0, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 261
    const/4 p0, 0x0

    invoke-virtual {p1, p0, p0, p3, p3}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(IIII)V

    .line 262
    sget-object p0, Lher/mod/ModStreaks;->FLAME_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    return-object p1
.end method

.method public static getRawStreakDays(Landroid/content/Context;JZ)I
    .locals 5

    .line 198
    const/4 v0, 0x0

    if-eqz p3, :cond_6

    const-wide/16 v1, 0x0

    cmp-long p3, p1, v1

    if-nez p3, :cond_0

    goto :goto_2

    .line 199
    :cond_0
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 200
    if-eqz p0, :cond_5

    const-string p3, "streaks_enabled"

    const/4 v3, 0x1

    invoke-static {p0, p3, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p3

    if-nez p3, :cond_1

    goto :goto_1

    .line 202
    :cond_1
    invoke-static {p0}, Lher/mod/ModStreaks;->ensureLoaded(Landroid/content/Context;)V

    .line 203
    sget-object p3, Lher/mod/ModStreaks;->STATE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lher/mod/ModStreaks$StreakState;

    .line 204
    if-eqz p3, :cond_4

    iget v3, p3, Lher/mod/ModStreaks$StreakState;->streak:I

    if-lez v3, :cond_4

    iget-wide v3, p3, Lher/mod/ModStreaks$StreakState;->lastMutual:J

    cmp-long v1, v3, v1

    if-gtz v1, :cond_2

    goto :goto_0

    .line 206
    :cond_2
    invoke-static {}, Lher/mod/ModStreaks;->todayEpochDay()J

    move-result-wide v1

    .line 207
    iget-wide v3, p3, Lher/mod/ModStreaks$StreakState;->lastMutual:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x1

    cmp-long v1, v1, v3

    if-lez v1, :cond_3

    .line 208
    iput v0, p3, Lher/mod/ModStreaks$StreakState;->streak:I

    .line 209
    invoke-static {p0}, Lher/mod/ModPrefs;->streakPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cnt_"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 210
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 211
    return v0

    .line 213
    :cond_3
    iget p0, p3, Lher/mod/ModStreaks$StreakState;->streak:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 204
    :cond_4
    :goto_0
    return v0

    .line 200
    :cond_5
    :goto_1
    return v0

    .line 214
    :catchall_0
    move-exception p0

    .line 215
    return v0

    .line 198
    :cond_6
    :goto_2
    return v0
.end method

.method public static invalidateCache()V
    .locals 1

    .line 45
    sget-object v0, Lher/mod/ModStreaks;->STATE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 46
    sget-object v0, Lher/mod/ModStreaks;->FLAME_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 47
    const/4 v0, 0x0

    sput-boolean v0, Lher/mod/ModStreaks;->cacheLoaded:Z

    .line 48
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 49
    return-void
.end method

.method static synthetic lambda$ensureLoaded$0(Ljava/lang/Long;)Lher/mod/ModStreaks$StreakState;
    .locals 1

    .line 86
    new-instance p0, Lher/mod/ModStreaks$StreakState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lher/mod/ModStreaks$StreakState;-><init>(Lher/mod/ModStreaks$StreakState-IA;)V

    return-object p0
.end method

.method public static observeChat(JZJJJ)V
    .locals 6

    .line 100
    if-eqz p2, :cond_6

    const-wide/16 v0, 0x0

    cmp-long p2, p0, v0

    if-eqz p2, :cond_6

    cmp-long p2, p3, v0

    if-eqz p2, :cond_6

    cmp-long p2, p7, v0

    if-gtz p2, :cond_0

    goto :goto_3

    .line 101
    :cond_0
    :try_start_0
    sget-object p2, Lher/mod/Boot;->app:Landroid/app/Application;

    .line 102
    if-eqz p2, :cond_5

    const-string v2, "streaks_enabled"

    const/4 v3, 0x1

    invoke-static {p2, v2, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 104
    :cond_1
    invoke-static {p7, p8}, Lher/mod/ModStreaks;->epochDay(J)J

    move-result-wide p7

    .line 105
    cmp-long v0, p7, v0

    if-gtz v0, :cond_2

    return-void

    .line 106
    :cond_2
    invoke-static {}, Lher/mod/ModStreaks;->todayEpochDay()J

    move-result-wide v0

    .line 107
    sub-long/2addr v0, p7

    const-wide/16 v4, 0x1

    cmp-long v0, v0, v4

    if-lez v0, :cond_3

    return-void

    .line 109
    :cond_3
    cmp-long p3, p5, p3

    if-nez p3, :cond_4

    move p6, v3

    goto :goto_0

    :cond_4
    const/4 p3, 0x0

    move p6, p3

    :goto_0
    move-object p3, p2

    move-wide p4, p0

    invoke-static/range {p3 .. p8}, Lher/mod/ModStreaks;->recordSideForDay(Landroid/content/Context;JZJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 102
    :cond_5
    :goto_1
    return-void

    .line 110
    :catchall_0
    move-exception p0

    :goto_2
    nop

    .line 111
    return-void

    .line 100
    :cond_6
    :goto_3
    return-void
.end method

.method public static persistState(Landroid/content/Context;JLher/mod/ModStreaks$StreakState;)V
    .locals 3

    .line 161
    invoke-static {p0}, Lher/mod/ModPrefs;->streakPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "in_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-wide v1, p3, Lher/mod/ModStreaks$StreakState;->inDay:J

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "out_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-wide v1, p3, Lher/mod/ModStreaks$StreakState;->outDay:J

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mut_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-wide v1, p3, Lher/mod/ModStreaks$StreakState;->lastMutual:J

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cnt_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget p2, p3, Lher/mod/ModStreaks$StreakState;->streak:I

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 166
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 167
    return-void
.end method

.method public static recordOutgoing(JZ)V
    .locals 6

    .line 115
    if-eqz p2, :cond_3

    const-wide/16 v0, 0x0

    cmp-long p2, p0, v0

    if-nez p2, :cond_0

    goto :goto_2

    .line 116
    :cond_0
    :try_start_0
    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    .line 117
    if-eqz v0, :cond_2

    const-string p2, "streaks_enabled"

    const/4 v1, 0x1

    invoke-static {v0, p2, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    .line 118
    :cond_1
    invoke-static {}, Lher/mod/ModStreaks;->todayEpochDay()J

    move-result-wide v4

    const/4 v3, 0x1

    move-wide v1, p0

    invoke-static/range {v0 .. v5}, Lher/mod/ModStreaks;->recordSideForDay(Landroid/content/Context;JZJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 117
    :cond_2
    :goto_0
    return-void

    .line 119
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 120
    return-void

    .line 115
    :cond_3
    :goto_2
    return-void
.end method

.method private static declared-synchronized recordSideForDay(Landroid/content/Context;JZJ)V
    .locals 9

    const-class v0, Lher/mod/ModStreaks;

    monitor-enter v0

    .line 123
    :try_start_0
    invoke-static {p0}, Lher/mod/ModStreaks;->ensureLoaded(Landroid/content/Context;)V

    .line 124
    sget-object v1, Lher/mod/ModStreaks;->STATE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lher/mod/ModStreaks$StreakState;

    .line 125
    if-nez v1, :cond_0

    .line 126
    new-instance v1, Lher/mod/ModStreaks$StreakState;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lher/mod/ModStreaks$StreakState;-><init>(Lher/mod/ModStreaks$StreakState-IA;)V

    .line 127
    sget-object v2, Lher/mod/ModStreaks;->STATE_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    :cond_0
    nop

    .line 131
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p3, :cond_1

    .line 132
    iget-wide v4, v1, Lher/mod/ModStreaks$StreakState;->outDay:J

    cmp-long p3, p4, v4

    if-lez p3, :cond_2

    .line 133
    iput-wide p4, v1, Lher/mod/ModStreaks$StreakState;->outDay:J

    .line 134
    move p3, v3

    goto :goto_0

    .line 137
    :cond_1
    iget-wide v4, v1, Lher/mod/ModStreaks$StreakState;->inDay:J

    cmp-long p3, p4, v4

    if-lez p3, :cond_2

    .line 138
    iput-wide p4, v1, Lher/mod/ModStreaks$StreakState;->inDay:J

    .line 139
    move p3, v3

    goto :goto_0

    .line 143
    :cond_2
    move p3, v2

    :goto_0
    iget-wide v4, v1, Lher/mod/ModStreaks$StreakState;->lastMutual:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    const-wide/16 v5, 0x1

    if-lez v4, :cond_3

    iget-wide v7, v1, Lher/mod/ModStreaks$StreakState;->lastMutual:J

    sub-long v7, p4, v7

    cmp-long v4, v7, v5

    if-lez v4, :cond_3

    iget v4, v1, Lher/mod/ModStreaks$StreakState;->streak:I

    if-eqz v4, :cond_3

    .line 144
    iput v2, v1, Lher/mod/ModStreaks$StreakState;->streak:I

    .line 145
    move p3, v3

    .line 148
    :cond_3
    iget-wide v7, v1, Lher/mod/ModStreaks$StreakState;->inDay:J

    cmp-long v2, v7, p4

    if-nez v2, :cond_5

    iget-wide v7, v1, Lher/mod/ModStreaks$StreakState;->outDay:J

    cmp-long v2, v7, p4

    if-nez v2, :cond_5

    iget-wide v7, v1, Lher/mod/ModStreaks$StreakState;->lastMutual:J

    cmp-long v2, v7, p4

    if-gez v2, :cond_5

    .line 149
    iget-wide v7, v1, Lher/mod/ModStreaks$StreakState;->lastMutual:J

    sub-long v4, p4, v5

    cmp-long p3, v7, v4

    if-nez p3, :cond_4

    iget p3, v1, Lher/mod/ModStreaks$StreakState;->streak:I

    add-int/2addr p3, v3

    goto :goto_1

    :cond_4
    move p3, v3

    :goto_1
    iput p3, v1, Lher/mod/ModStreaks$StreakState;->streak:I

    .line 150
    iput-wide p4, v1, Lher/mod/ModStreaks$StreakState;->lastMutual:J

    .line 151
    goto :goto_2

    .line 154
    :cond_5
    move v3, p3

    :goto_2
    if-eqz v3, :cond_6

    .line 155
    invoke-static {p0, p1, p2, v1}, Lher/mod/ModStreaks;->persistState(Landroid/content/Context;JLher/mod/ModStreaks$StreakState;)V

    .line 156
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 158
    :cond_6
    monitor-exit v0

    return-void

    .line 122
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static todayEpochDay()J
    .locals 2

    .line 66
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lher/mod/ModStreaks;->epochDay(J)J

    move-result-wide v0

    return-wide v0
.end method

.method private static tzOffsetMs()J
    .locals 6

    .line 52
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 53
    sget-wide v2, Lher/mod/ModStreaks;->cachedTzCheckedAt:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-gtz v2, :cond_0

    sget-wide v2, Lher/mod/ModStreaks;->cachedTzCheckedAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    .line 54
    :cond_0
    sput-wide v0, Lher/mod/ModStreaks;->cachedTzCheckedAt:J

    .line 55
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v0

    int-to-long v0, v0

    sput-wide v0, Lher/mod/ModStreaks;->cachedTzOffsetMs:J

    .line 57
    :cond_1
    sget-wide v0, Lher/mod/ModStreaks;->cachedTzOffsetMs:J

    return-wide v0
.end method
