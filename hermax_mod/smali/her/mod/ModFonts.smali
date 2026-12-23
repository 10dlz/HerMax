.class public final Lher/mod/ModFonts;
.super Ljava/lang/Object;
.source "ModFonts.java"


# static fields
.field private static final CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile cachedCustomBase:Landroid/graphics/Typeface;

.field private static volatile customLoadedAttempted:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModFonts;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static customFontFile(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 23
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 24
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "hermax_custom_font.ttf"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static getCustomNickTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
    .locals 5

    .line 44
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 45
    if-nez p0, :cond_0

    return-object v0

    .line 46
    :cond_0
    sget-boolean v1, Lher/mod/ModFonts;->customLoadedAttempted:Z

    if-nez v1, :cond_1

    .line 47
    const/4 v1, 0x1

    sput-boolean v1, Lher/mod/ModFonts;->customLoadedAttempted:Z

    .line 48
    invoke-static {p0}, Lher/mod/ModFonts;->customFontFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 49
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x200

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    .line 50
    invoke-static {p0}, Landroid/graphics/Typeface;->createFromFile(Ljava/io/File;)Landroid/graphics/Typeface;

    move-result-object p0

    sput-object p0, Lher/mod/ModFonts;->cachedCustomBase:Landroid/graphics/Typeface;

    .line 53
    :cond_1
    sget-object p0, Lher/mod/ModFonts;->cachedCustomBase:Landroid/graphics/Typeface;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 54
    :catchall_0
    move-exception p0

    .line 55
    return-object v0
.end method

.method public static hasCustomFont(Landroid/content/Context;)Z
    .locals 5

    .line 35
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lher/mod/ModFonts;->customFontFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 36
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v3, 0x200

    cmp-long p0, v1, v3

    if-lez p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 37
    :catchall_0
    move-exception p0

    .line 38
    return v0
.end method

.method public static importFontFromStream(Landroid/content/Context;Ljava/io/InputStream;Z)Z
    .locals 6

    .line 60
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 61
    :cond_0
    invoke-static {p0}, Lher/mod/ModFonts;->customFontFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 62
    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    const-string v4, "hermax_custom_font.tmp"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 63
    :try_start_0
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 64
    const/16 v4, 0x2000

    :try_start_1
    new-array v4, v4, [B

    .line 66
    :goto_0
    invoke-virtual {p1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_1

    .line 67
    invoke-virtual {v3, v4, v0, v5}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 69
    :cond_1
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V

    .line 70
    invoke-static {v2}, Landroid/graphics/Typeface;->createFromFile(Ljava/io/File;)Landroid/graphics/Typeface;

    move-result-object p1

    .line 71
    if-nez p1, :cond_2

    .line 72
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 73
    nop

    .line 84
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 73
    return v0

    .line 75
    :cond_2
    :try_start_3
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 76
    :cond_3
    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    .line 77
    if-eqz p1, :cond_5

    .line 78
    if-eqz p2, :cond_4

    .line 79
    const-string p2, "font_preset"

    const/4 v1, 0x5

    invoke-static {p0, p2, v1}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    .line 81
    :cond_4
    invoke-static {}, Lher/mod/ModFonts;->invalidateCache()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 83
    :cond_5
    nop

    .line 84
    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 83
    return p1

    .line 63
    :catchall_0
    move-exception p0

    :try_start_5
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 84
    :catchall_2
    move-exception p0

    .line 85
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 86
    return v0
.end method

.method public static invalidateCache()V
    .locals 1

    .line 28
    const/4 v0, 0x0

    sput-object v0, Lher/mod/ModFonts;->cachedCustomBase:Landroid/graphics/Typeface;

    .line 29
    const/4 v0, 0x0

    sput-boolean v0, Lher/mod/ModFonts;->customLoadedAttempted:Z

    .line 30
    sget-object v0, Lher/mod/ModFonts;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 31
    return-void
.end method

.method public static nickStyleName(I)Ljava/lang/String;
    .locals 0

    .line 171
    packed-switch p0, :pswitch_data_0

    .line 177
    const-string p0, "\u041e\u0431\u044b\u0447\u043d\u044b\u0439"

    return-object p0

    .line 176
    :pswitch_0
    const-string p0, "\u041f\u043b\u0430\u0448\u043a\u0430"

    return-object p0

    .line 175
    :pswitch_1
    const-string p0, "\u0421\u0432\u043e\u0439 .ttf"

    return-object p0

    .line 174
    :pswitch_2
    const-string p0, "Soft"

    return-object p0

    .line 173
    :pswitch_3
    const-string p0, "Serif"

    return-object p0

    .line 172
    :pswitch_4
    const-string p0, "Mono"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static presetName(I)Ljava/lang/String;
    .locals 0

    .line 160
    packed-switch p0, :pswitch_data_0

    .line 166
    const-string p0, "\u0421\u0442\u0430\u043d\u0434\u0430\u0440\u0442"

    return-object p0

    .line 165
    :pswitch_0
    const-string p0, "\u0421\u0432\u043e\u0439 .ttf"

    return-object p0

    .line 164
    :pswitch_1
    const-string p0, "\u041c\u043e\u043d\u043e\u0448\u0438\u0440\u0438\u043d."

    return-object p0

    .line 163
    :pswitch_2
    const-string p0, "\u0410\u043d\u0442\u0438\u043a\u0432\u0430"

    return-object p0

    .line 162
    :pswitch_3
    const-string p0, "\u041c\u044f\u0433\u043a\u0438\u0439"

    return-object p0

    .line 161
    :pswitch_4
    const-string p0, "\u0413\u0435\u043e\u043c\u0435\u0442\u0440\u0438\u044f"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;
    .locals 6

    .line 92
    const-string v0, ":"

    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 93
    if-nez p0, :cond_0

    return-object p1

    .line 94
    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->getFontPreset(Landroid/content/Context;)I

    move-result v1

    .line 95
    invoke-static {p0}, Lher/mod/ModPrefs;->getFontWeight(Landroid/content/Context;)I

    move-result v2

    .line 96
    if-lez v2, :cond_1

    move p2, v2

    goto :goto_0

    :cond_1
    const/16 v3, 0x384

    invoke-static {v3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/16 v3, 0x64

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 97
    :goto_0
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/graphics/Typeface;->isItalic()Z

    move-result v5

    if-eqz v5, :cond_2

    move v5, v3

    goto :goto_1

    :cond_2
    move v5, v4

    .line 99
    :goto_1
    if-nez v1, :cond_3

    if-nez v2, :cond_3

    .line 100
    return-object p1

    .line 103
    :cond_3
    if-eqz v5, :cond_4

    goto :goto_2

    :cond_4
    move v3, v4

    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 104
    sget-object v2, Lher/mod/ModFonts;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Typeface;

    .line 105
    if-eqz v2, :cond_5

    return-object v2

    .line 107
    :cond_5
    if-eqz p1, :cond_6

    move-object v2, p1

    goto :goto_3

    :cond_6
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 108
    :goto_3
    packed-switch v1, :pswitch_data_0

    goto :goto_4

    .line 122
    :pswitch_0
    invoke-static {p0}, Lher/mod/ModFonts;->getCustomNickTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p0

    .line 123
    if-eqz p0, :cond_7

    move-object v2, p0

    goto :goto_4

    .line 119
    :pswitch_1
    const-string p0, "monospace"

    invoke-static {p0, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    .line 120
    goto :goto_4

    .line 116
    :pswitch_2
    const-string p0, "serif"

    invoke-static {p0, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    .line 117
    goto :goto_4

    .line 113
    :pswitch_3
    const-string p0, "casual"

    invoke-static {p0, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    .line 114
    goto :goto_4

    .line 110
    :pswitch_4
    const-string p0, "sans-serif"

    invoke-static {p0, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    .line 111
    nop

    .line 130
    :cond_7
    :goto_4
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1c

    if-lt v3, v4, :cond_legacy_tf

    invoke-static {v2, p2, v5}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p0

    goto :goto_tf_done

    :cond_legacy_tf
    const/16 v3, 0x258

    if-lt p2, v3, :cond_legacy_no_bold

    if-eqz v5, :cond_legacy_bold_only

    const/4 v3, 0x3

    goto :goto_legacy_style

    :cond_legacy_bold_only
    const/4 v3, 0x1

    goto :goto_legacy_style

    :cond_legacy_no_bold
    if-eqz v5, :cond_legacy_normal

    const/4 v3, 0x2

    goto :goto_legacy_style

    :cond_legacy_normal
    const/4 v3, 0x0

    :goto_legacy_style
    const/4 v4, 0x1

    if-gt v1, v4, :cond_legacy_apply

    const/16 v4, 0xfa

    if-gt p2, v4, :cond_legacy_check_light

    const-string p0, "sans-serif-thin"

    invoke-static {p0, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    goto :goto_tf_done

    :cond_legacy_check_light
    const/16 v4, 0x15e

    if-gt p2, v4, :cond_legacy_apply

    const-string p0, "sans-serif-light"

    invoke-static {p0, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    goto :goto_tf_done

    :cond_legacy_apply
    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p0

    :goto_tf_done

    .line 131
    if-eqz p0, :cond_8

    .line 132
    sget-object p2, Lher/mod/ModFonts;->CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2, v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 133
    return-object p0

    .line 135
    :cond_8
    return-object v2

    .line 136
    :catchall_0
    move-exception p0

    .line 137
    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static scalePackedDimen(J)J
    .locals 7

    .line 143
    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0}, Lher/mod/ModPrefs;->getFontScale(Landroid/content/Context;)I

    move-result v0

    .line 144
    const/16 v1, 0x64

    if-ne v0, v1, :cond_0

    return-wide p0

    .line 145
    :cond_0
    const/16 v1, 0x20

    ushr-long v2, p0, v1

    long-to-int v2, v2

    .line 146
    const/4 v3, 0x2

    if-eq v2, v3, :cond_1

    const/4 v3, 0x1

    if-eq v2, v3, :cond_1

    .line 147
    return-wide p0

    .line 149
    :cond_1
    const-wide v3, 0xffffffffL

    and-long v5, p0, v3

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 150
    const/4 v6, 0x0

    cmpg-float v6, v5, v6

    if-lez v6, :cond_3

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v6

    if-nez v6, :cond_3

    invoke-static {v5}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_0

    .line 151
    :cond_2
    int-to-float v0, v0

    const/high16 v6, 0x42c80000    # 100.0f

    div-float/2addr v0, v6

    mul-float/2addr v5, v0

    .line 152
    invoke-static {v5}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 153
    int-to-long v5, v2

    shl-long v0, v5, v1

    int-to-long p0, p0

    and-long/2addr p0, v3

    or-long/2addr p0, v0

    return-wide p0

    .line 150
    :cond_3
    :goto_0
    return-wide p0

    .line 154
    :catchall_0
    move-exception v0

    .line 155
    return-wide p0
.end method
