.class public final Lher/mod/HerThemeShare;
.super Ljava/lang/Object;
.source "HerThemeShare.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyDecodedStyle(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 7

    if-eqz p0, :cond_b

    if-nez p1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "tm"

    const-string v1, "violet"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lher/mod/HerTheme;->normalizePresetId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "dk"

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v3, "am"

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v5, "hx"

    const-string v6, "#6750A4"

    invoke-virtual {p1, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :try_start_0
    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    const-string v6, "custom_accent_color"

    invoke-static {p0, v6, v5}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    const-string v6, "monet_seed"

    invoke-static {p0, v6, v5}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v5

    :goto_0
    nop

    if-eqz v3, :cond_1

    const-string v1, "amoled"

    goto :goto_1

    :cond_1
    if-eqz v1, :cond_2

    const-string v1, "dark"

    goto :goto_1

    :cond_2
    const-string v1, "light"

    :goto_1
    const-string v3, "theme_polarity"

    invoke-static {p0, v3, v1}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "theme_mode"

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "bs"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x2

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "bar_style"

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_3
    const-string v0, "fs"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "frame_style"

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    if-lez v0, :cond_4

    const-string v0, "frames_enabled"

    invoke-static {p0, v0, v2}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_4
    invoke-static {}, Lher/mod/ModFrames;->invalidateCache()V

    :cond_5
    const-string v0, "br"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/16 v1, 0x12

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "bubble_radius_dp"

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_6
    const-string v0, "by"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, "bubble_style"

    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_7
    const-string v0, "bt"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, "bubble_tails"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_8
    const-string v0, "fp"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string v1, "font_preset"

    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {p0, v1, v0}, Lher/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {}, Lher/mod/ModFonts;->invalidateCache()V

    :cond_9
    const-string v0, "li"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v1, "chat_liquid_input"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p0, v1, p1}, Lher/mod/ModPrefs;->putBool(Landroid/content/Context;Ljava/lang/String;Z)V

    :cond_a
    invoke-static {}, Lher/mod/ModPrefs;->bumpConfigVersion()V

    invoke-static {}, Lher/mod/ModTheme;->invalidateThemeCache()V

    invoke-static {p0}, Lher/mod/ModTheme;->notifyAppThemeRefresh(Landroid/content/Context;)V

    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V

    return-void

    :cond_b
    :goto_2
    return-void
.end method

.method public static decodeThemeToken(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 4

    const-string v0, "theme?d="

    const/4 v1, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v2, "hermax://"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "http://"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "https://"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v2, v0

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_4

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    :goto_0
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v2, "d"

    invoke-virtual {v0, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    move-object p0, v0

    :cond_3
    nop

    :cond_4
    :goto_1
    const/16 v0, 0xb

    invoke-static {p0, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    new-instance v0, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    return-object v1

    :cond_5
    :goto_2
    return-object v1
.end method

.method public static exportCurrentStyleLink(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    const-string v0, "hermax://theme?d="

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "tm"

    invoke-static {p0}, Lher/mod/HerTheme;->getThemePreset(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "dk"

    invoke-static {p0}, Lher/mod/HerTheme;->resolveIsDark(Landroid/content/Context;)Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "am"

    invoke-static {p0}, Lher/mod/HerTheme;->isAmoled(Landroid/content/Context;)Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-static {p0}, Lher/mod/HerTheme;->getCustomSeed(Landroid/content/Context;)I

    move-result v2

    const-string v3, "hx"

    const-string v4, "#%06X"

    const v5, 0xffffff

    and-int/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "bs"

    invoke-static {p0}, Lher/mod/ModPrefs;->getBarStyle(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "fs"

    invoke-static {p0}, Lher/mod/ModPrefs;->getFrameStyle(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "br"

    const-string v3, "bubble_radius_dp"

    const/16 v4, 0x12

    invoke-static {p0, v3, v4}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "by"

    const-string v3, "bubble_style"

    const/4 v4, 0x0

    invoke-static {p0, v3, v4}, Lher/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "bt"

    const-string v3, "bubble_tails"

    const/4 v4, 0x1

    invoke-static {p0, v3, v4}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "fp"

    invoke-static {p0}, Lher/mod/ModPrefs;->getFontPreset(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "li"

    const-string v3, "chat_liquid_input"

    invoke-static {p0, v3, v4}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const/16 v1, 0xb

    invoke-static {p0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    return-object v0
.end method

.method public static showImportThemeSheet(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    if-eqz v1, :cond_6

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static/range {p1 .. p1}, Lher/mod/HerThemeShare;->decodeThemeToken(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_2

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0440\u0430\u0441\u043f\u043e\u0437\u043d\u0430\u0442\u044c \u0441\u0441\u044b\u043b\u043a\u0443 \u0442\u0435\u043c\u044b"

    invoke-static {v1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    if-eqz v2, :cond_1

    invoke-interface/range {p2 .. p2}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void

    :cond_2
    invoke-static/range {p0 .. p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v5

    const-string v0, "tm"

    const-string v6, "violet"

    invoke-virtual {v3, v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v0, "dk"

    const/4 v7, 0x1

    invoke-virtual {v3, v0, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    const-string v0, "am"

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    const-string v0, "hx"

    const-string v10, "#6750A4"

    invoke-virtual {v3, v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    nop

    :try_start_0
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const v0, -0x98af5c

    :goto_0
    invoke-static {v6, v8, v9, v0}, Lher/mod/HerTheme;->bySpec(Ljava/lang/String;ZZI)Lher/mod/HerTheme;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    const/4 v10, 0x2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-static {v1, v7}, Lher/mod/HerSheet;->createDialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v11

    if-eqz v2, :cond_3

    new-instance v12, Lher/mod/HerThemeShare$3;

    invoke-direct {v12, v2}, Lher/mod/HerThemeShare$3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v11, v12}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    :cond_3
    invoke-static {v1, v5, v7}, Lher/mod/HerSheet;->makeSheetSurface(Landroid/content/Context;Lher/mod/HerTheme;Z)Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v0, Lher/mod/HerTheme;->name:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    if-eqz v8, :cond_5

    if-eqz v9, :cond_4

    const-string v8, ""

    goto :goto_1

    :cond_4
    const-string v8, " \u00b7 \u0422\u0451\u043c\u043d\u0430\u044f"

    goto :goto_1

    :cond_5
    const-string v8, " \u00b7 \u0421\u0432\u0435\u0442\u043b\u0430\u044f"

    :goto_1
    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u00b7 \u041f\u0443\u0437\u044b\u0440\u0438: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "by"

    invoke-virtual {v3, v9, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    invoke-static {v9}, Lher/mod/ModGlass;->bubbleStyleName(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "\u041f\u0440\u0435\u0432\u044c\u044e \u0441\u0442\u0438\u043b\u044f HerMax"

    invoke-static {v2, v5, v9, v8}, Lher/mod/HerSheet;->addHeader(Landroid/widget/LinearLayout;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v9, 0x41800000    # 16.0f

    mul-float/2addr v9, v6

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v12

    const/high16 v13, 0x41600000    # 14.0f

    mul-float/2addr v13, v6

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-virtual {v8, v12, v14, v15, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v12, v0, Lher/mod/HerTheme;->bgCanvas:I

    iget v13, v0, Lher/mod/HerTheme;->strokeSubtle:I

    const/high16 v14, 0x41b00000    # 22.0f

    mul-float/2addr v14, v6

    invoke-static {v12, v13, v10, v14}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v12, "br"

    const/16 v13, 0x12

    invoke-virtual {v3, v12, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    const/16 v13, 0x1a

    invoke-static {v13, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    const/16 v13, 0x8

    invoke-static {v13, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v12, v6

    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v14, "\u0421\u043c\u043e\u0442\u0440\u0438, \u043a\u0430\u043a\u0443\u044e \u0442\u0435\u043c\u0443 \u0441\u043e\u0431\u0440\u0430\u043b \u0432 HerMax"

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v14, v0, Lher/mod/HerTheme;->textPrimary:I

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x41580000    # 13.5f

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v15, 0x41500000    # 13.0f

    mul-float/2addr v15, v6

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/high16 v16, 0x41100000    # 9.0f

    mul-float v16, v16, v6

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v14

    move-object/from16 v17, v3

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v13, v7, v4, v14, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v3, v0, Lher/mod/HerTheme;->surfaceCard:I

    iget v4, v0, Lher/mod/HerTheme;->strokeSubtle:I

    invoke-static {v3, v4, v10, v12}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const v7, 0x800003

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/high16 v7, 0x41000000    # 8.0f

    mul-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v8, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "\u0412\u044b\u0433\u043b\u044f\u0434\u0438\u0442 \u0447\u0438\u0441\u0442\u043e \u2014 \u043f\u0440\u0438\u043c\u0435\u043d\u044f\u044e \u0432 1 \u0442\u0430\u043f"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v7, v0, Lher/mod/HerTheme;->onPrimaryAccent:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41580000    # 13.5f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-virtual {v3, v7, v10, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v7, v0, Lher/mod/HerTheme;->primaryAccent:I

    iget v10, v0, Lher/mod/HerTheme;->primaryAccent:I

    iget v0, v0, Lher/mod/HerTheme;->primaryContainer:I

    const v13, 0x3e8f5c29    # 0.28f

    invoke-static {v10, v0, v13}, Lher/mod/HerTheme;->blend(IIF)I

    move-result v0

    const/4 v10, 0x0

    invoke-static {v7, v0, v10, v10, v12}, Lher/mod/HerShapes;->gradientCard(IIIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const v7, 0x800005

    iput v7, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v8, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v2, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v7, Lher/mod/HerThemeShare$4;

    invoke-direct {v7, v11}, Lher/mod/HerThemeShare$4;-><init>(Landroid/app/Dialog;)V

    const-string v8, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-static {v1, v5, v8, v3, v7}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    new-instance v8, Lher/mod/HerThemeShare$5;

    move-object/from16 v9, v17

    invoke-direct {v8, v1, v9, v11}, Lher/mod/HerThemeShare$5;-><init>(Landroid/app/Activity;Lorg/json/JSONObject;Landroid/app/Dialog;)V

    const-string v9, "\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c \u0441\u0442\u0438\u043b\u044c"

    const/4 v10, 0x1

    invoke-static {v1, v5, v9, v10, v8}, Lher/mod/HerSheet;->makePillBtn(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v3, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {v2}, Lher/mod/HerMotion;->rise(Landroid/view/View;)V

    const/4 v1, 0x1

    invoke-static {v11, v2, v1}, Lher/mod/HerSheet;->present(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void

    :cond_6
    :goto_2
    return-void
.end method

.method public static showShareSheet(Landroid/app/Activity;)V
    .locals 10

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static {p0}, Lher/mod/HerTheme;->resolve(Landroid/content/Context;)Lher/mod/HerTheme;

    move-result-object v2

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p0}, Lher/mod/HerThemeShare;->exportCurrentStyleLink(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v4, v2, Lher/mod/HerTheme;->primaryAccent:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41480000    # 12.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    const/high16 v4, 0x41600000    # 14.0f

    mul-float/2addr v4, v0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/high16 v7, 0x41400000    # 12.0f

    mul-float/2addr v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v3, v6, v8, v4, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v4, v2, Lher/mod/HerTheme;->surfaceElevated:I

    iget v6, v2, Lher/mod/HerTheme;->strokeSubtle:I

    const/4 v7, 0x2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/high16 v8, 0x41800000    # 16.0f

    mul-float/2addr v0, v8

    invoke-static {v4, v6, v7, v0}, Lher/mod/HerShapes;->squircleCard(IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Lher/mod/HerThemeShare$1;

    invoke-direct {v7, v1, p0}, Lher/mod/HerThemeShare$1;-><init>(Ljava/lang/String;Landroid/app/Activity;)V

    new-instance v9, Lher/mod/HerThemeShare$2;

    invoke-direct {v9, p0, v1}, Lher/mod/HerThemeShare$2;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    const-string v3, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f \u0441\u0432\u043e\u0438\u043c \u0441\u0442\u0438\u043b\u0435\u043c"

    const-string v4, "\u0421\u0441\u044b\u043b\u043a\u0430 \u0441\u043e\u0434\u0435\u0440\u0436\u0438\u0442 \u043f\u0430\u043b\u0438\u0442\u0440\u0443, \u0440\u0435\u0436\u0438\u043c Liquid Glass, \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043f\u0443\u0437\u044b\u0440\u0435\u0439, \u0440\u0430\u043c\u043a\u0443 \u0438 \u0448\u0440\u0438\u0444\u0442. \u0421\u043e\u0431\u0435\u0441\u0435\u0434\u043d\u0438\u043a \u0432 HerMax \u0441\u043c\u043e\u0436\u0435\u0442 \u043f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c \u0438\u0445 \u0432 \u043e\u0434\u0438\u043d \u0442\u0430\u043f."

    const-string v6, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c"

    const-string v8, "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    move-object v1, p0

    invoke-static/range {v1 .. v9}, Lher/mod/HerSheet;->showBottomSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/app/Dialog;

    return-void

    :cond_1
    :goto_0
    return-void
.end method
