.class public final Lher/mod/ModMusicV2;
.super Ljava/lang/Object;
.source "ModMusicV2.java"


# static fields
.field private static final EXEC:Ljava/util/concurrent/ExecutorService;

.field private static final UI:Landroid/os/Handler;

.field private static volatile activeStreamUrl:Ljava/lang/String;

.field private static volatile streamPlayer:Landroid/media/MediaPlayer;

.field private static volatile streamPlaying:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 34
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lher/mod/ModMusicV2;->UI:Landroid/os/Handler;

    .line 35
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lher/mod/ModMusicV2;->EXEC:Ljava/util/concurrent/ExecutorService;

    .line 37
    const-string v0, ""

    sput-object v0, Lher/mod/ModMusicV2;->activeStreamUrl:Ljava/lang/String;

    .line 38
    const/4 v0, 0x0

    sput-boolean v0, Lher/mod/ModMusicV2;->streamPlaying:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyTrackToProfile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 294
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 295
    if-nez p0, :cond_0

    return-void

    .line 296
    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->getMusicIcon(Landroid/content/Context;)I

    move-result v0

    .line 297
    invoke-static {p0, p1, p2, v0}, Lher/mod/ModMusic;->updateCurrentMeta(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 298
    if-eqz p3, :cond_1

    goto :goto_0

    :cond_1
    const-string p3, ""

    :goto_0
    const-string p2, "music_preview_url"

    invoke-static {p0, p2, p3}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    const/4 p2, 0x1

    invoke-static {p0, p2}, Lher/mod/ModCloud;->uploadSelfStateAsync(Landroid/content/Context;Z)V

    .line 300
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u0422\u0440\u0435\u043a \u00ab"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u00bb \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d \u0438 \u0441\u0438\u043d\u0445\u0440\u043e\u043d\u0438\u0437\u0438\u0440\u043e\u0432\u0430\u043d"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 301
    return-void
.end method

.method public static isStreamingUrl(Ljava/lang/String;)Z
    .locals 1

    .line 43
    sget-boolean v0, Lher/mod/ModMusicV2;->streamPlaying:Z

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    sget-object v0, Lher/mod/ModMusicV2;->activeStreamUrl:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$showOnlineSearchDialog$10(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;Lher/mod/ModPrefs$Palette;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V
    .locals 16

    .line 212
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p3

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 213
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 214
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 215
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 216
    const-string v1, "\u041d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u043e. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u043e\u0435 \u043d\u0430\u0437\u0432\u0430\u043d\u0438\u0435."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 217
    iget v1, v9, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 218
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 219
    return-void

    .line 221
    :cond_1
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 222
    const/4 v1, 0x0

    aget-object v2, v0, v1

    .line 223
    const/4 v3, 0x1

    aget-object v4, v0, v3

    .line 224
    const/4 v5, 0x2

    aget-object v5, v0, v5

    .line 226
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 227
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 228
    const/16 v0, 0x10

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 229
    iget v0, v9, Lher/mod/ModPrefs$Palette;->surface:I

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v7, v0, v6}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 230
    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {v7, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v12

    .line 231
    invoke-virtual {v11, v12, v12, v12, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 233
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 234
    invoke-static {v5}, Lher/mod/ModMusicV2;->isStreamingUrl(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_2

    const-string v13, "\u23f8"

    goto :goto_1

    :cond_2
    const-string v13, "\u25b6"

    :goto_1
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 235
    iget v13, v9, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 236
    const/high16 v13, 0x41700000    # 15.0f

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 237
    const/16 v13, 0x11

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 238
    iget v13, v9, Lher/mod/ModPrefs$Palette;->accentSoft:I

    invoke-static {v7, v13}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 239
    const/high16 v13, 0x42100000    # 36.0f

    invoke-static {v7, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    .line 240
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    new-instance v13, Lher/mod/ModMusicV2$$ExternalSyntheticLambda1;

    invoke-direct {v13, v7, v5, v12}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 244
    const/16 v12, 0xa

    invoke-static {v7, v12, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 246
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 247
    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 248
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 249
    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 250
    iget v14, v9, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 251
    invoke-virtual {v13, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 252
    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 253
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v14, 0x258

    invoke-static {v7, v6, v14}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v13, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 254
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 256
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 257
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 258
    iget v13, v9, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 259
    const/high16 v13, 0x41400000    # 12.0f

    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 260
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 261
    invoke-virtual {v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 262
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    const/4 v0, -0x2

    invoke-direct {v6, v1, v0, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 263
    const/16 v1, 0x8

    invoke-static {v7, v1, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 265
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 266
    const-string v1, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c"

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 267
    iget v1, v9, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 268
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 269
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-static {v7, v1, v14}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 270
    iget v1, v9, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {v7, v1}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 271
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v7, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v7, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v7, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v7, v6}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v12, v3, v13, v1, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 272
    invoke-static {v12}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 273
    new-instance v13, Lher/mod/ModMusicV2$$ExternalSyntheticLambda2;

    move v14, v0

    move-object v0, v13

    move-object/from16 v1, p0

    move-object v3, v4

    move-object v4, v5

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 279
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 281
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 282
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v7, v1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 283
    invoke-virtual {v8, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 284
    goto/16 :goto_0

    .line 285
    :cond_3
    return-void
.end method

.method static synthetic lambda$showOnlineSearchDialog$11(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/LinearLayout;Lher/mod/ModPrefs$Palette;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V
    .locals 8

    .line 189
    const-string v0, ""

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 191
    :try_start_0
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 192
    const-string v1, "GET"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://itunes.apple.com/search?term="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "&media=music&entity=song&limit=10"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    invoke-static {v1, p0, v2}, Lher/mod/ModCloud;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 193
    if-eqz p0, :cond_2

    .line 194
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 195
    const-string p0, "results"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 196
    if-eqz p0, :cond_2

    .line 197
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 198
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 199
    if-nez v2, :cond_0

    goto :goto_1

    .line 200
    :cond_0
    const-string v3, "trackName"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 201
    const-string v5, "artistName"

    invoke-virtual {v2, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 202
    const-string v6, "previewUrl"

    invoke-virtual {v2, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 203
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    .line 204
    filled-new-array {v3, v5, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 197
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 209
    :catchall_0
    move-exception p0

    :cond_2
    nop

    .line 211
    sget-object p0, Lher/mod/ModMusicV2;->UI:Landroid/os/Handler;

    new-instance v0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda5;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;Lher/mod/ModPrefs$Palette;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 286
    return-void
.end method

.method static synthetic lambda$showOnlineSearchDialog$12(Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/app/Activity;Lher/mod/ModPrefs$Palette;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V
    .locals 8

    .line 179
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 180
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    .line 181
    :cond_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 182
    new-instance p0, Landroid/widget/TextView;

    invoke-direct {p0, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0418\u0449\u0435\u043c \u00ab"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u00bb..."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 184
    iget v0, p3, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 185
    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {p2, v0}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 186
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 188
    sget-object p0, Lher/mod/ModMusicV2;->EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lher/mod/ModMusicV2$$ExternalSyntheticLambda11;

    move-object v0, v7

    move-object v2, p2

    move-object v3, p1

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda11;-><init>(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/LinearLayout;Lher/mod/ModPrefs$Palette;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V

    invoke-interface {p0, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 287
    return-void
.end method

.method static synthetic lambda$showOnlineSearchDialog$13(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 289
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$showOnlineSearchDialog$6(Landroid/content/DialogInterface;)V
    .locals 0

    .line 176
    invoke-static {}, Lher/mod/ModMusicV2;->stopStream()V

    return-void
.end method

.method static synthetic lambda$showOnlineSearchDialog$7(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 242
    invoke-static {p1}, Lher/mod/ModMusicV2;->isStreamingUrl(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u23f8"

    goto :goto_0

    :cond_0
    const-string p1, "\u25b6"

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 243
    return-void
.end method

.method static synthetic lambda$showOnlineSearchDialog$8(Landroid/app/Activity;Ljava/lang/String;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 241
    new-instance p3, Lher/mod/ModMusicV2$$ExternalSyntheticLambda0;

    invoke-direct {p3, p2, p1}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-static {p0, p1, p3}, Lher/mod/ModMusicV2;->toggleStreamPreview(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$showOnlineSearchDialog$9(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/AlertDialog;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 274
    invoke-static {p0, p1, p2, p3}, Lher/mod/ModMusicV2;->applyTrackToProfile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    invoke-static {}, Lher/mod/ModMusicV2;->stopStream()V

    .line 276
    invoke-virtual {p4}, Landroid/app/AlertDialog;->dismiss()V

    .line 277
    if-eqz p5, :cond_0

    invoke-interface {p5}, Ljava/lang/Runnable;->run()V

    .line 278
    :cond_0
    return-void
.end method

.method static synthetic lambda$showPeerPreviewDialog$14(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 348
    invoke-static {p1}, Lher/mod/ModMusicV2;->isStreamingUrl(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u23f8 \u041f\u0430\u0443\u0437\u0430 \u043f\u0440\u0435\u0432\u044c\u044e"

    goto :goto_0

    :cond_0
    const-string p1, "\u25b6 \u0421\u043b\u0443\u0448\u0430\u0442\u044c \u043f\u0440\u0435\u0432\u044c\u044e (30 \u0441\u0435\u043a)"

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showPeerPreviewDialog$15(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 349
    invoke-static {p0, p1, p2}, Lher/mod/ModMusicV2;->toggleStreamPreview(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$showPeerPreviewDialog$16(Landroid/content/DialogInterface;)V
    .locals 0

    .line 354
    invoke-static {}, Lher/mod/ModMusicV2;->stopStream()V

    return-void
.end method

.method static synthetic lambda$toggleStreamPreview$0(Ljava/lang/String;Ljava/lang/Runnable;Landroid/media/MediaPlayer;)V
    .locals 1

    .line 78
    sget-object v0, Lher/mod/ModMusicV2;->activeStreamUrl:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 79
    :try_start_0
    invoke-virtual {p2}, Landroid/media/MediaPlayer;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 80
    :goto_0
    return-void

    .line 82
    :cond_0
    :try_start_1
    invoke-virtual {p2}, Landroid/media/MediaPlayer;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 83
    :goto_1
    if-eqz p1, :cond_1

    sget-object p0, Lher/mod/ModMusicV2;->UI:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 84
    :cond_1
    return-void
.end method

.method static synthetic lambda$toggleStreamPreview$1(Ljava/lang/Runnable;Landroid/media/MediaPlayer;)V
    .locals 0

    .line 86
    invoke-static {}, Lher/mod/ModMusicV2;->stopStream()V

    .line 87
    if-eqz p0, :cond_0

    sget-object p1, Lher/mod/ModMusicV2;->UI:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 88
    :cond_0
    return-void
.end method

.method static synthetic lambda$toggleStreamPreview$2(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 2

    .line 92
    if-eqz p0, :cond_0

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u043f\u0440\u0435\u0432\u044c\u044e"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 93
    :cond_0
    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 94
    :cond_1
    return-void
.end method

.method static synthetic lambda$toggleStreamPreview$3(Landroid/content/Context;Ljava/lang/Runnable;Landroid/media/MediaPlayer;II)Z
    .locals 0

    .line 90
    invoke-static {}, Lher/mod/ModMusicV2;->stopStream()V

    .line 91
    sget-object p2, Lher/mod/ModMusicV2;->UI:Landroid/os/Handler;

    new-instance p3, Lher/mod/ModMusicV2$$ExternalSyntheticLambda4;

    invoke-direct {p3, p0, p1}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda4;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 95
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$toggleStreamPreview$4(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 2

    .line 108
    if-eqz p0, :cond_0

    const-string v0, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0432\u043e\u0441\u043f\u0440\u043e\u0438\u0437\u0432\u0435\u0434\u0435\u043d\u0438\u044f \u043f\u0440\u0435\u0432\u044c\u044e"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 109
    :cond_0
    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 110
    :cond_1
    return-void
.end method

.method static synthetic lambda$toggleStreamPreview$5(Ljava/lang/String;Ljava/lang/Runnable;Landroid/content/Context;)V
    .locals 3

    .line 71
    :try_start_0
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 72
    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 73
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    .line 74
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    .line 75
    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    .line 72
    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 76
    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 77
    new-instance v1, Lher/mod/ModMusicV2$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, p1}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda16;-><init>(Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 85
    new-instance v1, Lher/mod/ModMusicV2$$ExternalSyntheticLambda17;

    invoke-direct {v1, p1}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda17;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 89
    new-instance v1, Lher/mod/ModMusicV2$$ExternalSyntheticLambda18;

    invoke-direct {v1, p2, p1}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda18;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 97
    const-class v1, Lher/mod/ModMusicV2;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 98
    :try_start_1
    sget-object v2, Lher/mod/ModMusicV2;->activeStreamUrl:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 99
    sput-object v0, Lher/mod/ModMusicV2;->streamPlayer:Landroid/media/MediaPlayer;

    .line 100
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V

    goto :goto_0

    .line 102
    :cond_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 104
    :goto_0
    monitor-exit v1

    .line 111
    goto :goto_1

    .line 104
    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 105
    :catchall_1
    move-exception p0

    .line 106
    invoke-static {}, Lher/mod/ModMusicV2;->stopStream()V

    .line 107
    sget-object p0, Lher/mod/ModMusicV2;->UI:Landroid/os/Handler;

    new-instance v0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda19;

    invoke-direct {v0, p2, p1}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda19;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 112
    :goto_1
    return-void
.end method

.method static synthetic lambda$wirePeerCard$17(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 391
    invoke-static {p0, p1, p2, p3}, Lher/mod/ModMusicV2;->showPeerPreviewDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$wirePeerCard$18(Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V
    .locals 5

    .line 379
    const-string v0, ""

    .line 381
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-static {v1, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 382
    const-string v2, "GET"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "https://itunes.apple.com/search?media=music&entity=song&limit=1&term="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v2, v1, v3}, Lher/mod/ModCloud;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 383
    if-eqz v1, :cond_0

    .line 384
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "results"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 385
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 386
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "previewUrl"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 389
    :catchall_0
    move-exception v1

    :cond_0
    :goto_0
    nop

    .line 390
    nop

    .line 391
    new-instance v1, Lher/mod/ModMusicV2$$ExternalSyntheticLambda3;

    invoke-direct {v1, p2, p0, p1, v0}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 392
    return-void
.end method

.method static synthetic lambda$wirePeerCard$19(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 370
    invoke-static {}, Lher/mod/Cb;->currentActivity()Landroid/app/Activity;

    move-result-object p5

    .line 371
    if-eqz p5, :cond_3

    invoke-virtual {p5}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 372
    :cond_0
    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move-object p0, p5

    :goto_0
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lher/mod/ModCloud;->getPeerPreviewUrl(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object p0

    .line 373
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 374
    invoke-static {p5, p3, p4, p0}, Lher/mod/ModMusicV2;->showPeerPreviewDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 375
    return-void

    .line 377
    :cond_2
    const-string p0, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u043c \u043f\u0440\u0435\u0432\u044c\u044e \u0442\u0440\u0435\u043a\u0430\u2026"

    invoke-static {p5, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 378
    new-instance p0, Ljava/lang/Thread;

    new-instance p1, Lher/mod/ModMusicV2$$ExternalSyntheticLambda12;

    invoke-direct {p1, p3, p4, p5}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda12;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V

    const-string p2, "HerMaxPeerPreview"

    invoke-direct {p0, p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 392
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 393
    return-void

    .line 371
    :cond_3
    :goto_1
    return-void
.end method

.method private static overrideChildClicks(Landroid/view/ViewGroup;Landroid/view/View$OnClickListener;)V
    .locals 3

    .line 402
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 403
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 404
    invoke-virtual {v1}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 405
    :cond_0
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1, p1}, Lher/mod/ModMusicV2;->overrideChildClicks(Landroid/view/ViewGroup;Landroid/view/View$OnClickListener;)V

    .line 402
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 407
    :cond_2
    return-void
.end method

.method public static showOnlineSearchDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 12

    .line 116
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 117
    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v5

    .line 119
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 120
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 121
    iget v2, v5, Lher/mod/ModPrefs$Palette;->bg:I

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {p0, v2, v3}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 122
    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 123
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 125
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 126
    const-string v3, "\u041f\u043e\u0438\u0441\u043a \u043c\u0443\u0437\u044b\u043a\u0438 \u0434\u043b\u044f \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    iget v3, v5, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 128
    const/high16 v3, 0x418c0000    # 17.5f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 129
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v4, 0x2bc

    invoke-static {p0, v3, v4}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 130
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 133
    const-string v3, "\u041f\u0440\u0435\u0432\u044c\u044e 30 \u0441\u0435\u043a. \u0414\u0440\u0443\u0437\u044c\u044f \u0432 HerMax \u0443\u0432\u0438\u0434\u044f\u0442 \u0438 \u0441\u043c\u043e\u0433\u0443\u0442 \u043f\u043e\u0441\u043b\u0443\u0448\u0430\u0442\u044c \u0442\u0440\u0435\u043a \u0432 \u0432\u0430\u0448\u0435\u043c \u043f\u0440\u043e\u0444\u0438\u043b\u0435"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 134
    iget v3, v5, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 135
    const/high16 v3, 0x41480000    # 12.5f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 136
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 137
    const/16 v2, 0xc

    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 140
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 141
    const/16 v6, 0x10

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 143
    new-instance v6, Landroid/widget/EditText;

    invoke-direct {v6, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 144
    const-string v7, "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u0442\u0440\u0435\u043a\u0430 \u0438\u043b\u0438 \u0430\u0440\u0442\u0438\u0441\u0442..."

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 145
    iget v7, v5, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 146
    iget v7, v5, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setTextColor(I)V

    .line 147
    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 148
    invoke-virtual {v6, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 149
    iget v8, v5, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static {p0, v8, v7}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 150
    const/high16 v8, 0x41300000    # 11.0f

    invoke-static {p0, v8}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v8

    .line 151
    invoke-virtual {v6, v8, v8, v8, v8}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 152
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v9, v4, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    const/16 v4, 0x8

    invoke-static {p0, v4, v1}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 156
    const-string v4, "\u041d\u0430\u0439\u0442\u0438"

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    iget v4, v5, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 158
    const/high16 v4, 0x41580000    # 13.5f

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 159
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v10, 0x258

    invoke-static {p0, v4, v10}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 160
    iget v4, v5, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {p0, v4}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 161
    invoke-static {p0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v7}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v9, v4, v8, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 162
    invoke-static {v9}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 163
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 164
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 165
    invoke-static {p0, v1, v2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 168
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 169
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 170
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 171
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x43910000    # 290.0f

    invoke-static {p0, v4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v7, -0x1

    invoke-direct {v1, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 172
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 175
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v2, 0x106000d

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 176
    :cond_1
    new-instance v1, Lher/mod/ModMusicV2$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda8;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 178
    new-instance v8, Lher/mod/ModMusicV2$$ExternalSyntheticLambda9;

    move-object v1, v8

    move-object v2, v6

    move-object v4, p0

    move-object v6, v0

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda9;-><init>(Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/app/Activity;Lher/mod/ModPrefs$Palette;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V

    .line 289
    new-instance p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda10;

    invoke-direct {p0, v8}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda10;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v9, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 290
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 291
    return-void

    .line 116
    :cond_2
    :goto_0
    return-void
.end method

.method public static showPeerPreviewDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 304
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 305
    :cond_0
    if-eqz p3, :cond_3

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_0

    .line 309
    :cond_1
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v0

    .line 310
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 311
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 312
    iget v3, v0, Lher/mod/ModPrefs$Palette;->bg:I

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {p0, v3, v4}, Lher/mod/DuotoneUI;->flatRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 313
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v3}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 314
    invoke-virtual {v1, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 316
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 317
    const-string v4, "\ud83c\udfb5 \u041c\u0443\u0437\u044b\u043a\u0430 \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 318
    iget v4, v0, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 319
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 320
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v5, 0x2bc

    invoke-static {p0, v4, v5}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 321
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 322
    const/4 v3, 0x6

    invoke-static {p0, v2, v3}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 324
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 325
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 326
    iget p1, v0, Lher/mod/ModPrefs$Palette;->ink:I

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 327
    const/high16 p1, 0x41900000    # 18.0f

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 328
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-static {p0, v4, v5}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 329
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 331
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 332
    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 333
    iget p2, v0, Lher/mod/ModPrefs$Palette;->inkMuted:I

    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 334
    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 335
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 336
    const/16 p2, 0x10

    invoke-static {p0, v2, p2}, Lher/mod/DuotoneUI;->spacer(Landroid/content/Context;II)Landroid/view/View;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 338
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 339
    const-string v2, "\u25b6 \u0421\u043b\u0443\u0448\u0430\u0442\u044c \u043f\u0440\u0435\u0432\u044c\u044e (30 \u0441\u0435\u043a)"

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 340
    const/16 v2, 0x11

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 341
    iget v2, v0, Lher/mod/ModPrefs$Palette;->onAccent:I

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 342
    const/high16 v2, 0x41680000    # 14.5f

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 343
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    const/16 v3, 0x258

    invoke-static {p0, v2, v3}, Lher/mod/ModFonts;->resolveTypeface(Landroid/content/Context;Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 344
    iget v0, v0, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {p0, v0}, Lher/mod/DuotoneUI;->pill(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 345
    invoke-static {p0, p1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, p1}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p2, v0, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 346
    invoke-static {p2}, Lher/mod/DuotoneUI;->attachPressSpring(Landroid/view/View;)V

    .line 348
    new-instance p1, Lher/mod/ModMusicV2$$ExternalSyntheticLambda13;

    invoke-direct {p1, p2, p3}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda13;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 349
    new-instance v0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, p3, p1}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda14;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 350
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 352
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p2

    .line 353
    invoke-virtual {p2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 354
    :cond_2
    new-instance v0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda15;-><init>()V

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 355
    invoke-virtual {p2}, Landroid/app/AlertDialog;->show()V

    .line 356
    invoke-static {p0, p3, p1}, Lher/mod/ModMusicV2;->toggleStreamPreview(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 357
    return-void

    .line 306
    :cond_3
    :goto_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " \u2014 "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " (\u0431\u0435\u0437 \u043e\u043d\u043b\u0430\u0439\u043d-\u043f\u0440\u0435\u0432\u044c\u044e)"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 307
    return-void

    .line 304
    :cond_4
    :goto_1
    return-void
.end method

.method public static declared-synchronized stopStream()V
    .locals 2

    const-class v0, Lher/mod/ModMusicV2;

    monitor-enter v0

    .line 47
    const/4 v1, 0x0

    :try_start_0
    sput-boolean v1, Lher/mod/ModMusicV2;->streamPlaying:Z

    .line 48
    const-string v1, ""

    sput-object v1, Lher/mod/ModMusicV2;->activeStreamUrl:Ljava/lang/String;

    .line 49
    sget-object v1, Lher/mod/ModMusicV2;->streamPlayer:Landroid/media/MediaPlayer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_0

    .line 50
    :try_start_1
    sget-object v1, Lher/mod/ModMusicV2;->streamPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->stop()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 51
    :goto_0
    :try_start_2
    sget-object v1, Lher/mod/ModMusicV2;->streamPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->release()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    .line 52
    :goto_1
    const/4 v1, 0x0

    :try_start_3
    sput-object v1, Lher/mod/ModMusicV2;->streamPlayer:Landroid/media/MediaPlayer;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 54
    :cond_0
    monitor-exit v0

    return-void

    .line 46
    :catchall_2
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized toggleStreamPreview(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 3

    const-class v0, Lher/mod/ModMusicV2;

    monitor-enter v0

    .line 57
    if-eqz p1, :cond_4

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    invoke-static {p1}, Lher/mod/ModMusicV2;->isStreamingUrl(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 59
    invoke-static {}, Lher/mod/ModMusicV2;->stopStream()V

    .line 60
    if-eqz p2, :cond_1

    sget-object p0, Lher/mod/ModMusicV2;->UI:Landroid/os/Handler;

    invoke-virtual {p0, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 61
    :cond_1
    monitor-exit v0

    return-void

    .line 63
    :cond_2
    :try_start_1
    invoke-static {}, Lher/mod/ModMusic;->stop()V

    .line 64
    invoke-static {}, Lher/mod/ModMusicV2;->stopStream()V

    .line 65
    sput-object p1, Lher/mod/ModMusicV2;->activeStreamUrl:Ljava/lang/String;

    .line 66
    const/4 v1, 0x1

    sput-boolean v1, Lher/mod/ModMusicV2;->streamPlaying:Z

    .line 67
    if-eqz p2, :cond_3

    sget-object v1, Lher/mod/ModMusicV2;->UI:Landroid/os/Handler;

    invoke-virtual {v1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 69
    :cond_3
    sget-object v1, Lher/mod/ModMusicV2;->EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lher/mod/ModMusicV2$$ExternalSyntheticLambda6;

    invoke-direct {v2, p1, p2, p0}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda6;-><init>(Ljava/lang/String;Ljava/lang/Runnable;Landroid/content/Context;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 113
    monitor-exit v0

    return-void

    .line 56
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 57
    :cond_4
    :goto_0
    monitor-exit v0

    return-void
.end method

.method public static wirePeerCard(Landroid/content/Context;Landroid/view/View;JLher/mod/ModBadges$PeerMeta;)V
    .locals 8

    .line 364
    if-eqz p1, :cond_5

    if-nez p4, :cond_0

    goto :goto_1

    .line 365
    :cond_0
    iget-object v0, p4, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    const-string v1, ""

    if-eqz v0, :cond_1

    iget-object v0, p4, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    move-object v6, v0

    goto :goto_0

    :cond_1
    move-object v6, v1

    .line 366
    :goto_0
    iget-object v0, p4, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v1, p4, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    :cond_2
    move-object v7, v1

    .line 367
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_3

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_3

    return-void

    .line 369
    :cond_3
    new-instance p4, Lher/mod/ModMusicV2$$ExternalSyntheticLambda7;

    move-object v2, p4

    move-object v3, p0

    move-wide v4, p2

    invoke-direct/range {v2 .. v7}, Lher/mod/ModMusicV2$$ExternalSyntheticLambda7;-><init>(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;)V

    .line 395
    invoke-virtual {p1, p4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 396
    instance-of p0, p1, Landroid/view/ViewGroup;

    if-eqz p0, :cond_4

    .line 397
    check-cast p1, Landroid/view/ViewGroup;

    invoke-static {p1, p4}, Lher/mod/ModMusicV2;->overrideChildClicks(Landroid/view/ViewGroup;Landroid/view/View$OnClickListener;)V

    .line 399
    :cond_4
    return-void

    .line 364
    :cond_5
    :goto_1
    return-void
.end method
