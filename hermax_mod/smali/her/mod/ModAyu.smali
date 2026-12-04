.class public final Lher/mod/ModAyu;
.super Ljava/lang/Object;
.source "ModAyu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/ModAyu$ArchiveEntry;
    }
.end annotation


# static fields
.field private static final ARCHIVE:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lher/mod/ModAyu$ArchiveEntry;",
            ">;"
        }
    .end annotation
.end field

.field private static final DELETED_BY_LOCAL:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final DELETED_BY_SERVER:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final EDIT_PREV_BY_LOCAL:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final EDIT_PREV_BY_SERVER:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final KEY_ANTI_DELETE:Ljava/lang/String; = "anti_delete"

.field public static final KEY_ANTI_EDIT:Ljava/lang/String; = "anti_edit"

.field public static final KEY_CONFIRM_SEND:Ljava/lang/String; = "confirm_send"

.field public static final KEY_NO_LISTEN:Ljava/lang/String; = "nolisten"

.field public static final KEY_ORIG_MEDIA:Ljava/lang/String; = "orig_media"

.field private static final MAX_ARCHIVE:I = 0x258

.field private static volatile kChatId:Ljava/lang/reflect/Field;

.field private static volatile kLocalId:Ljava/lang/reflect/Field;

.field private static volatile kSender:Ljava/lang/reflect/Field;

.field private static volatile kServerId:Ljava/lang/reflect/Field;

.field private static volatile kText:Ljava/lang/reflect/Field;

.field private static volatile kTime:Ljava/lang/reflect/Field;

.field private static volatile loaded:Z

.field private static volatile zSender:Ljava/lang/reflect/Field;

.field private static volatile zServerId:Ljava/lang/reflect/Field;

.field private static volatile zText:Ljava/lang/reflect/Field;

.field private static volatile zTime:Ljava/lang/reflect/Field;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 49
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModAyu;->DELETED_BY_LOCAL:Ljava/util/concurrent/ConcurrentHashMap;

    .line 50
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModAyu;->DELETED_BY_SERVER:Ljava/util/concurrent/ConcurrentHashMap;

    .line 51
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModAyu;->EDIT_PREV_BY_LOCAL:Ljava/util/concurrent/ConcurrentHashMap;

    .line 52
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModAyu;->EDIT_PREV_BY_SERVER:Ljava/util/concurrent/ConcurrentHashMap;

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lher/mod/ModAyu;->ARCHIVE:Ljava/util/ArrayList;

    .line 54
    const/4 v0, 0x0

    sput-boolean v0, Lher/mod/ModAyu;->loaded:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static archiveFile(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 122
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "hermax_ayu_archive_v1.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static cleanRawText(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 343
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 345
    :cond_0
    const-string v1, "\u200b\u2060\u200c"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 346
    if-ltz v1, :cond_1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 347
    :cond_1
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

.method public static clearArchive(Landroid/content/Context;)V
    .locals 2

    .line 164
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 165
    const-class v0, Lher/mod/ModAyu;

    monitor-enter v0

    .line 166
    :try_start_0
    sget-object v1, Lher/mod/ModAyu;->ARCHIVE:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 167
    sget-object v1, Lher/mod/ModAyu;->DELETED_BY_LOCAL:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 168
    sget-object v1, Lher/mod/ModAyu;->DELETED_BY_SERVER:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 169
    sget-object v1, Lher/mod/ModAyu;->EDIT_PREV_BY_LOCAL:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 170
    sget-object v1, Lher/mod/ModAyu;->EDIT_PREV_BY_SERVER:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 171
    if-eqz p0, :cond_0

    .line 172
    :try_start_1
    invoke-static {p0}, Lher/mod/ModAyu;->archiveFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 174
    :cond_0
    :goto_0
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 175
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 176
    return-void

    .line 174
    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method public static decorateRenderedText(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 310
    if-nez p0, :cond_0

    return-object p1

    .line 312
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    .line 313
    invoke-static {v1}, Lher/mod/ModAyu;->ensureLoaded(Landroid/content/Context;)V

    .line 314
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2}, Lher/mod/ModAyu;->initK5bFields(Ljava/lang/Class;)V

    .line 315
    sget-object v2, Lher/mod/ModAyu;->kLocalId:Ljava/lang/reflect/Field;

    invoke-static {v2, p0}, Lher/mod/ModAyu;->getLongField(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v2

    .line 316
    sget-object v4, Lher/mod/ModAyu;->kServerId:Ljava/lang/reflect/Field;

    invoke-static {v4, p0}, Lher/mod/ModAyu;->getLongField(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v4

    .line 318
    if-eqz p1, :cond_1

    move-object p0, p1

    goto :goto_0

    :cond_1
    const-string p0, ""

    .line 319
    :goto_0
    invoke-static {v1}, Lher/mod/ModAyu;->isAntiDelete(Landroid/content/Context;)Z

    move-result v6

    const-wide/16 v7, 0x0

    if-eqz v6, :cond_5

    .line 320
    cmp-long v6, v2, v7

    if-lez v6, :cond_2

    sget-object v6, Lher/mod/ModAyu;->DELETED_BY_LOCAL:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    goto :goto_1

    :cond_2
    move-object v6, v0

    .line 321
    :goto_1
    if-nez v6, :cond_3

    cmp-long v9, v4, v7

    if-lez v9, :cond_3

    sget-object v6, Lher/mod/ModAyu;->DELETED_BY_SERVER:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 322
    :cond_3
    if-eqz v6, :cond_5

    .line 323
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_4

    move-object p0, v6

    .line 324
    :cond_4
    const-string v6, "[\u0423\u0434\u0430\u043b\u0435\u043d\u043e]"

    invoke-virtual {p0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_5

    .line 325
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "[\u0423\u0434\u0430\u043b\u0435\u043d\u043e] "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 329
    :cond_5
    invoke-static {v1}, Lher/mod/ModAyu;->isAntiEdit(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 330
    cmp-long v1, v2, v7

    if-lez v1, :cond_6

    sget-object v0, Lher/mod/ModAyu;->EDIT_PREV_BY_LOCAL:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 331
    :cond_6
    if-nez v0, :cond_7

    cmp-long v1, v4, v7

    if-lez v1, :cond_7

    sget-object v0, Lher/mod/ModAyu;->EDIT_PREV_BY_SERVER:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 332
    :cond_7
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "\u0411\u044b\u043b\u043e: "

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 333
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\n\u0411\u044b\u043b\u043e: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 336
    :cond_8
    return-object p0

    .line 337
    :catchall_0
    move-exception p0

    .line 338
    return-object p1
.end method

.method public static ensureLoaded(Landroid/content/Context;)V
    .locals 21

    .line 85
    sget-boolean v0, Lher/mod/ModAyu;->loaded:Z

    if-eqz v0, :cond_0

    return-void

    .line 86
    :cond_0
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 87
    if-nez v0, :cond_1

    return-void

    .line 88
    :cond_1
    const-class v1, Lher/mod/ModAyu;

    monitor-enter v1

    .line 89
    :try_start_0
    sget-boolean v2, Lher/mod/ModAyu;->loaded:Z

    if-eqz v2, :cond_2

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    return-void

    .line 91
    :cond_2
    :try_start_1
    invoke-static {v0}, Lher/mod/ModAyu;->archiveFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 92
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 93
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 94
    :try_start_2
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x400000

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v0, v3

    new-array v3, v0, [B

    .line 95
    const/4 v4, 0x0

    move v5, v4

    .line 96
    :goto_0
    if-ge v5, v0, :cond_3

    sub-int v6, v0, v5

    invoke-virtual {v2, v3, v5, v6}, Ljava/io/FileInputStream;->read([BII)I

    move-result v6

    if-lez v6, :cond_3

    add-int/2addr v5, v6

    goto :goto_0

    .line 97
    :cond_3
    new-instance v0, Lorg/json/JSONArray;

    new-instance v6, Ljava/lang/String;

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v6, v3, v4, v5, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-direct {v0, v6}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 98
    nop

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v4, v3, :cond_5

    .line 99
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 100
    if-nez v3, :cond_4

    move-object/from16 p0, v0

    goto :goto_2

    .line 101
    :cond_4
    new-instance v15, Lher/mod/ModAyu$ArchiveEntry;

    const-string v5, "k"

    const-string v6, "del"

    .line 102
    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v5, "c"

    .line 103
    const-wide/16 v7, 0x0

    invoke-virtual {v3, v5, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    const-string v5, "l"

    .line 104
    invoke-virtual {v3, v5, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    const-string v5, "s"

    .line 105
    invoke-virtual {v3, v5, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    const-string v5, "u"

    .line 106
    invoke-virtual {v3, v5, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v16

    const-string v5, "t"

    .line 107
    invoke-virtual {v3, v5, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v18

    const-string v5, "x"

    const-string v7, ""

    .line 108
    invoke-virtual {v3, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    const-string v5, "nx"

    const-string v7, ""

    .line 109
    invoke-virtual {v3, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v5, v15

    move-wide v7, v9

    move-wide v9, v11

    move-wide v11, v13

    move-wide/from16 v13, v16

    move-object/from16 p0, v0

    move-object v0, v15

    move-wide/from16 v15, v18

    move-object/from16 v17, v20

    move-object/from16 v18, v3

    invoke-direct/range {v5 .. v18}, Lher/mod/ModAyu$ArchiveEntry;-><init>(Ljava/lang/String;JJJJJLjava/lang/String;Ljava/lang/String;)V

    .line 111
    sget-object v3, Lher/mod/ModAyu;->ARCHIVE:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    invoke-static {v0}, Lher/mod/ModAyu;->indexEntry(Lher/mod/ModAyu$ArchiveEntry;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 98
    :goto_2
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    goto :goto_1

    .line 114
    :cond_5
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_4

    .line 93
    :catchall_0
    move-exception v0

    move-object v3, v0

    :try_start_4
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_5
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 116
    :catchall_2
    move-exception v0

    :cond_6
    :goto_4
    nop

    .line 117
    const/4 v0, 0x1

    :try_start_6
    sput-boolean v0, Lher/mod/ModAyu;->loaded:Z

    .line 118
    monitor-exit v1

    .line 119
    return-void

    .line 118
    :catchall_3
    move-exception v0

    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    throw v0
.end method

.method public static filterJpegQuality(I)I
    .locals 1

    .line 79
    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0}, Lher/mod/ModAyu;->isOrigMedia(Landroid/content/Context;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    const/16 v0, 0x62

    if-ge p0, v0, :cond_0

    const/16 p0, 0x63

    return p0

    .line 80
    :catchall_0
    move-exception v0

    :cond_0
    nop

    .line 81
    return p0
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

    .line 201
    nop

    .line 202
    :goto_0
    if-eqz p0, :cond_0

    .line 204
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 205
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    .line 206
    return-object v0

    .line 207
    :catch_0
    move-exception v0

    .line 208
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 209
    goto :goto_0

    .line 211
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getArchiveSnapshot(Landroid/content/Context;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lher/mod/ModAyu$ArchiveEntry;",
            ">;"
        }
    .end annotation

    .line 157
    invoke-static {p0}, Lher/mod/ModAyu;->ensureLoaded(Landroid/content/Context;)V

    .line 158
    const-class p0, Lher/mod/ModAyu;

    monitor-enter p0

    .line 159
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lher/mod/ModAyu;->ARCHIVE:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit p0

    return-object v0

    .line 160
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private static getLongField(Ljava/lang/reflect/Field;Ljava/lang/Object;)J
    .locals 2

    .line 215
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 216
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide p0

    :catchall_0
    move-exception p0

    return-wide v0

    .line 215
    :cond_1
    :goto_0
    return-wide v0
.end method

.method private static getStrField(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 220
    const-string v0, ""

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 222
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 223
    if-eqz p0, :cond_1

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v0

    .line 224
    :catchall_0
    move-exception p0

    return-object v0

    .line 220
    :cond_2
    :goto_0
    return-object v0
.end method

.method private static indexEntry(Lher/mod/ModAyu$ArchiveEntry;)V
    .locals 5

    .line 126
    const-string v0, "del"

    iget-object v1, p0, Lher/mod/ModAyu$ArchiveEntry;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_1

    .line 127
    iget-wide v3, p0, Lher/mod/ModAyu$ArchiveEntry;->localId:J

    cmp-long v0, v3, v1

    if-lez v0, :cond_0

    sget-object v0, Lher/mod/ModAyu;->DELETED_BY_LOCAL:Ljava/util/concurrent/ConcurrentHashMap;

    iget-wide v3, p0, Lher/mod/ModAyu$ArchiveEntry;->localId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-object v4, p0, Lher/mod/ModAyu$ArchiveEntry;->text:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    :cond_0
    iget-wide v3, p0, Lher/mod/ModAyu$ArchiveEntry;->serverId:J

    cmp-long v0, v3, v1

    if-lez v0, :cond_3

    sget-object v0, Lher/mod/ModAyu;->DELETED_BY_SERVER:Ljava/util/concurrent/ConcurrentHashMap;

    iget-wide v1, p0, Lher/mod/ModAyu$ArchiveEntry;->serverId:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object p0, p0, Lher/mod/ModAyu$ArchiveEntry;->text:Ljava/lang/String;

    invoke-virtual {v0, v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 129
    :cond_1
    const-string v0, "edit"

    iget-object v3, p0, Lher/mod/ModAyu$ArchiveEntry;->kind:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 130
    iget-wide v3, p0, Lher/mod/ModAyu$ArchiveEntry;->localId:J

    cmp-long v0, v3, v1

    if-lez v0, :cond_2

    sget-object v0, Lher/mod/ModAyu;->EDIT_PREV_BY_LOCAL:Ljava/util/concurrent/ConcurrentHashMap;

    iget-wide v3, p0, Lher/mod/ModAyu$ArchiveEntry;->localId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-object v4, p0, Lher/mod/ModAyu$ArchiveEntry;->text:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    :cond_2
    iget-wide v3, p0, Lher/mod/ModAyu$ArchiveEntry;->serverId:J

    cmp-long v0, v3, v1

    if-lez v0, :cond_3

    sget-object v0, Lher/mod/ModAyu;->EDIT_PREV_BY_SERVER:Ljava/util/concurrent/ConcurrentHashMap;

    iget-wide v1, p0, Lher/mod/ModAyu$ArchiveEntry;->serverId:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object p0, p0, Lher/mod/ModAyu$ArchiveEntry;->text:Ljava/lang/String;

    invoke-virtual {v0, v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    :cond_3
    :goto_0
    return-void
.end method

.method private static initK5bFields(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 179
    sget-object v0, Lher/mod/ModAyu;->kText:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_0

    return-void

    .line 181
    :cond_0
    :try_start_0
    const-string v0, "a"

    invoke-static {p0, v0}, Lher/mod/ModAyu;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lher/mod/ModAyu;->kLocalId:Ljava/lang/reflect/Field;

    .line 182
    const-string v0, "b"

    invoke-static {p0, v0}, Lher/mod/ModAyu;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lher/mod/ModAyu;->kServerId:Ljava/lang/reflect/Field;

    .line 183
    const-string v0, "h"

    invoke-static {p0, v0}, Lher/mod/ModAyu;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lher/mod/ModAyu;->kChatId:Ljava/lang/reflect/Field;

    .line 184
    const-string v0, "e"

    invoke-static {p0, v0}, Lher/mod/ModAyu;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lher/mod/ModAyu;->kSender:Ljava/lang/reflect/Field;

    .line 185
    const-string v0, "c"

    invoke-static {p0, v0}, Lher/mod/ModAyu;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lher/mod/ModAyu;->kTime:Ljava/lang/reflect/Field;

    .line 186
    const-string v0, "g"

    invoke-static {p0, v0}, Lher/mod/ModAyu;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    sput-object p0, Lher/mod/ModAyu;->kText:Ljava/lang/reflect/Field;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 187
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 188
    return-void
.end method

.method private static initZ2bFields(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 191
    sget-object v0, Lher/mod/ModAyu;->zText:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_0

    return-void

    .line 193
    :cond_0
    :try_start_0
    const-string v0, "a"

    invoke-static {p0, v0}, Lher/mod/ModAyu;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lher/mod/ModAyu;->zServerId:Ljava/lang/reflect/Field;

    .line 194
    const-string v0, "f"

    invoke-static {p0, v0}, Lher/mod/ModAyu;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lher/mod/ModAyu;->zSender:Ljava/lang/reflect/Field;

    .line 195
    const-string v0, "c"

    invoke-static {p0, v0}, Lher/mod/ModAyu;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lher/mod/ModAyu;->zTime:Ljava/lang/reflect/Field;

    .line 196
    const-string v0, "g"

    invoke-static {p0, v0}, Lher/mod/ModAyu;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    sput-object p0, Lher/mod/ModAyu;->zText:Ljava/lang/reflect/Field;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 197
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 198
    return-void
.end method

.method public static interceptDeleteList(JLjava/util/List;)Z
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "*>;)Z"
        }
    .end annotation

    .line 233
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {v0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 234
    invoke-static {v0}, Lher/mod/ModAyu;->isAntiDelete(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    return v1

    .line 235
    :cond_0
    invoke-static {v0}, Lher/mod/ModAyu;->ensureLoaded(Landroid/content/Context;)V

    .line 236
    const/4 v2, 0x1

    if-eqz p2, :cond_b

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b

    invoke-static/range {p0 .. p2}, Lher/mod/HerAyuPro;->onBeforeMessagesDeleted(JLjava/util/List;)V

    .line 237
    const-class v3, Lher/mod/ModAyu;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 238
    :try_start_1
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 239
    if-nez v5, :cond_2

    goto :goto_0

    .line 240
    :cond_2
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-static {v6}, Lher/mod/ModAyu;->initK5bFields(Ljava/lang/Class;)V

    .line 241
    sget-object v6, Lher/mod/ModAyu;->kLocalId:Ljava/lang/reflect/Field;

    invoke-static {v6, v5}, Lher/mod/ModAyu;->getLongField(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v11

    .line 242
    sget-object v6, Lher/mod/ModAyu;->kServerId:Ljava/lang/reflect/Field;

    invoke-static {v6, v5}, Lher/mod/ModAyu;->getLongField(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v13

    .line 243
    sget-object v6, Lher/mod/ModAyu;->kChatId:Ljava/lang/reflect/Field;

    invoke-static {v6, v5}, Lher/mod/ModAyu;->getLongField(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v6

    .line 244
    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-gtz v10, :cond_3

    move-wide/from16 v15, p0

    goto :goto_1

    :cond_3
    move-wide v15, v6

    .line 245
    :goto_1
    sget-object v6, Lher/mod/ModAyu;->kSender:Ljava/lang/reflect/Field;

    invoke-static {v6, v5}, Lher/mod/ModAyu;->getLongField(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v17

    .line 246
    sget-object v6, Lher/mod/ModAyu;->kTime:Ljava/lang/reflect/Field;

    invoke-static {v6, v5}, Lher/mod/ModAyu;->getLongField(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v6

    .line 247
    cmp-long v10, v6, v8

    if-gtz v10, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    :cond_4
    move-wide/from16 v19, v6

    .line 248
    sget-object v6, Lher/mod/ModAyu;->kText:Ljava/lang/reflect/Field;

    invoke-static {v6, v5}, Lher/mod/ModAyu;->getStrField(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lher/mod/ModAyu;->cleanRawText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 249
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_5

    const-string v5, "[\u041c\u0435\u0434\u0438\u0430 / \u0412\u043b\u043e\u0436\u0435\u043d\u0438\u0435]"

    .line 250
    :cond_5
    cmp-long v6, v11, v8

    if-lez v6, :cond_6

    sget-object v6, Lher/mod/ModAyu;->DELETED_BY_LOCAL:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    :cond_6
    cmp-long v6, v13, v8

    if-lez v6, :cond_7

    sget-object v6, Lher/mod/ModAyu;->DELETED_BY_SERVER:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 251
    goto :goto_0

    .line 253
    :cond_7
    new-instance v6, Lher/mod/ModAyu$ArchiveEntry;

    const-string v8, "del"

    const-string v21, ""

    move-object v7, v6

    move-wide v9, v15

    move-wide/from16 v15, v17

    move-wide/from16 v17, v19

    move-object/from16 v19, v5

    move-object/from16 v20, v21

    invoke-direct/range {v7 .. v20}, Lher/mod/ModAyu$ArchiveEntry;-><init>(Ljava/lang/String;JJJJJLjava/lang/String;Ljava/lang/String;)V

    .line 254
    sget-object v5, Lher/mod/ModAyu;->ARCHIVE:Ljava/util/ArrayList;

    invoke-virtual {v5, v1, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 255
    invoke-static {v6}, Lher/mod/ModAyu;->indexEntry(Lher/mod/ModAyu$ArchiveEntry;)V

    .line 256
    goto/16 :goto_0

    .line 257
    :cond_8
    :goto_2
    sget-object v4, Lher/mod/ModAyu;->ARCHIVE:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/16 v5, 0x258

    if-le v4, v5, :cond_9

    sget-object v4, Lher/mod/ModAyu;->ARCHIVE:Ljava/util/ArrayList;

    sget-object v5, Lher/mod/ModAyu;->ARCHIVE:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    sub-int/2addr v5, v2

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_2

    .line 258
    :cond_9
    if-eqz v0, :cond_a

    invoke-static {v0}, Lher/mod/ModAyu;->saveArchiveLocked(Landroid/content/Context;)V

    .line 259
    :cond_a
    monitor-exit v3

    goto :goto_3

    :catchall_0
    move-exception v0

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 261
    :cond_b
    :goto_3
    return v2

    .line 262
    :catchall_1
    move-exception v0

    .line 263
    return v1
.end method

.method public static isAntiDelete(Landroid/content/Context;)Z
    .locals 2

    .line 62
    const-string v0, "anti_delete"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isAntiEdit(Landroid/content/Context;)Z
    .locals 2

    .line 66
    const-string v0, "anti_edit"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isNoListen(Landroid/content/Context;)Z
    .locals 2

    .line 70
    const-string v0, "nolisten"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isOrigMedia(Landroid/content/Context;)Z
    .locals 2

    .line 74
    const-string v0, "orig_media"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static onBeforeMsgUpdate(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 20

    .line 271
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v0, :cond_b

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 273
    :cond_0
    const/4 v2, 0x0

    :try_start_0
    invoke-static {v2}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v3

    .line 274
    invoke-static {v3}, Lher/mod/ModAyu;->isAntiEdit(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_1

    return-void

    .line 275
    :cond_1
    invoke-static {v3}, Lher/mod/ModAyu;->ensureLoaded(Landroid/content/Context;)V

    .line 277
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-static {v4}, Lher/mod/ModAyu;->initK5bFields(Ljava/lang/Class;)V

    .line 278
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-static {v4}, Lher/mod/ModAyu;->initZ2bFields(Ljava/lang/Class;)V

    .line 280
    sget-object v4, Lher/mod/ModAyu;->kText:Ljava/lang/reflect/Field;

    invoke-static {v4, v0}, Lher/mod/ModAyu;->getStrField(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lher/mod/ModAyu;->cleanRawText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 281
    sget-object v5, Lher/mod/ModAyu;->zText:Ljava/lang/reflect/Field;

    invoke-static {v5, v1}, Lher/mod/ModAyu;->getStrField(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lher/mod/ModAyu;->cleanRawText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 282
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_a

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto/16 :goto_3

    .line 284
    :cond_2
    sget-object v5, Lher/mod/ModAyu;->kLocalId:Ljava/lang/reflect/Field;

    invoke-static {v5, v0}, Lher/mod/ModAyu;->getLongField(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v9

    .line 285
    sget-object v5, Lher/mod/ModAyu;->kServerId:Ljava/lang/reflect/Field;

    invoke-static {v5, v0}, Lher/mod/ModAyu;->getLongField(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v5

    .line 286
    const-wide/16 v7, 0x0

    cmp-long v11, v5, v7

    if-gtz v11, :cond_3

    sget-object v5, Lher/mod/ModAyu;->zServerId:Ljava/lang/reflect/Field;

    invoke-static {v5, v1}, Lher/mod/ModAyu;->getLongField(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v5

    :cond_3
    move-wide v11, v5

    .line 287
    sget-object v5, Lher/mod/ModAyu;->kChatId:Ljava/lang/reflect/Field;

    invoke-static {v5, v0}, Lher/mod/ModAyu;->getLongField(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v13

    .line 288
    sget-object v5, Lher/mod/ModAyu;->kSender:Ljava/lang/reflect/Field;

    invoke-static {v5, v0}, Lher/mod/ModAyu;->getLongField(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v16

    .line 289
    sget-object v0, Lher/mod/ModAyu;->zTime:Ljava/lang/reflect/Field;

    invoke-static {v0, v1}, Lher/mod/ModAyu;->getLongField(Ljava/lang/reflect/Field;Ljava/lang/Object;)J

    move-result-wide v0

    .line 290
    cmp-long v5, v0, v7

    if-gtz v5, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 292
    :cond_4
    const-class v19, Lher/mod/ModAyu;

    monitor-enter v19
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 294
    cmp-long v5, v9, v7

    if-lez v5, :cond_5

    :try_start_1
    sget-object v2, Lher/mod/ModAyu;->EDIT_PREV_BY_LOCAL:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_0

    .line 302
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 295
    :cond_5
    :goto_0
    if-nez v2, :cond_6

    cmp-long v5, v11, v7

    if-lez v5, :cond_6

    sget-object v2, Lher/mod/ModAyu;->EDIT_PREV_BY_SERVER:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 296
    :cond_6
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    monitor-exit v19

    return-void

    .line 297
    :cond_7
    new-instance v2, Lher/mod/ModAyu$ArchiveEntry;

    const-string v6, "edit"

    move-object v5, v2

    move-wide v7, v13

    move-wide/from16 v13, v16

    move-object/from16 v18, v15

    move-wide v15, v0

    move-object/from16 v17, v4

    invoke-direct/range {v5 .. v18}, Lher/mod/ModAyu$ArchiveEntry;-><init>(Ljava/lang/String;JJJJJLjava/lang/String;Ljava/lang/String;)V

    .line 298
    sget-object v0, Lher/mod/ModAyu;->ARCHIVE:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 299
    invoke-static {v2}, Lher/mod/ModAyu;->indexEntry(Lher/mod/ModAyu$ArchiveEntry;)V

    invoke-static {v2}, Lher/mod/HerAyuPro;->recordEditFromEntry(Lher/mod/ModAyu$ArchiveEntry;)V

    .line 300
    :goto_1
    sget-object v0, Lher/mod/ModAyu;->ARCHIVE:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x258

    if-le v0, v1, :cond_8

    sget-object v0, Lher/mod/ModAyu;->ARCHIVE:Ljava/util/ArrayList;

    sget-object v1, Lher/mod/ModAyu;->ARCHIVE:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_1

    .line 301
    :cond_8
    if-eqz v3, :cond_9

    invoke-static {v3}, Lher/mod/ModAyu;->saveArchiveLocked(Landroid/content/Context;)V

    .line 302
    :cond_9
    monitor-exit v19

    goto :goto_4

    :goto_2
    monitor-exit v19
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 282
    :cond_a
    :goto_3
    return-void

    .line 303
    :catchall_1
    move-exception v0

    :goto_4
    nop

    .line 304
    return-void

    .line 271
    :cond_b
    :goto_5
    return-void
.end method

.method public static openArchiveScreen(Landroid/content/Context;)V
    .locals 2

    .line 351
    if-nez p0, :cond_0

    return-void

    .line 353
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lher/mod/DeletedArchiveActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 354
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_1

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 355
    :cond_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 356
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 357
    return-void
.end method

.method private static saveArchiveLocked(Landroid/content/Context;)V
    .locals 7

    .line 137
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 138
    sget-object v1, Lher/mod/ModAyu;->ARCHIVE:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lher/mod/ModAyu$ArchiveEntry;

    .line 139
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 140
    const-string v4, "k"

    iget-object v5, v2, Lher/mod/ModAyu$ArchiveEntry;->kind:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 141
    const-string v4, "c"

    iget-wide v5, v2, Lher/mod/ModAyu$ArchiveEntry;->chatId:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 142
    const-string v4, "l"

    iget-wide v5, v2, Lher/mod/ModAyu$ArchiveEntry;->localId:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 143
    const-string v4, "s"

    iget-wide v5, v2, Lher/mod/ModAyu$ArchiveEntry;->serverId:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 144
    const-string v4, "u"

    iget-wide v5, v2, Lher/mod/ModAyu$ArchiveEntry;->senderUid:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 145
    const-string v4, "t"

    iget-wide v5, v2, Lher/mod/ModAyu$ArchiveEntry;->timeMs:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 146
    const-string v4, "x"

    iget-object v5, v2, Lher/mod/ModAyu$ArchiveEntry;->text:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 147
    iget-object v4, v2, Lher/mod/ModAyu$ArchiveEntry;->newText:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "nx"

    iget-object v2, v2, Lher/mod/ModAyu$ArchiveEntry;->newText:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 148
    :cond_0
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 149
    goto :goto_0

    .line 150
    :cond_1
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-static {p0}, Lher/mod/ModAyu;->archiveFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 151
    :try_start_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 152
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 150
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 153
    :catchall_2
    move-exception p0

    :goto_2
    nop

    .line 154
    return-void
.end method
