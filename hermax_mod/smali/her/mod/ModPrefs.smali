.class public final Lher/mod/ModPrefs;
.super Ljava/lang/Object;
.source "ModPrefs.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/ModPrefs$Palette;
    }
.end annotation


# static fields
.field private static final CONFIG_VER:Ljava/util/concurrent/atomic/AtomicInteger;

.field public static final KEY_AUTO_UPDATE:Ljava/lang/String; = "auto_update"

.field public static final KEY_BADGE_PEERS_HERMAX:Ljava/lang/String; = "badge_peers_hermax"

.field public static final KEY_BADGE_PEER_TAG:Ljava/lang/String; = "badge_peer_tag"

.field public static final KEY_BADGE_REMOTE_JSON:Ljava/lang/String; = "badge_remote_json"

.field public static final KEY_BADGE_REMOTE_TS:Ljava/lang/String; = "badge_remote_ts"

.field public static final KEY_BADGE_SHOW_HERMAX:Ljava/lang/String; = "badge_show_hermax"

.field public static final KEY_BADGE_TOKENS:Ljava/lang/String; = "badge_tokens"

.field public static final KEY_BAR_STYLE:Ljava/lang/String; = "bar_style"

.field public static final KEY_BUBBLE_RADIUS:Ljava/lang/String; = "bubble_radius_dp"

.field public static final KEY_BYPASS_VPN:Ljava/lang/String; = "bypass_vpn"

.field public static final KEY_CARD_ALPHA:Ljava/lang/String; = "card_alpha"

.field public static final KEY_CARD_RADIUS:Ljava/lang/String; = "card_radius_dp"

.field public static final KEY_CONFIRM_CALL:Ljava/lang/String; = "confirm_call"

.field public static final KEY_FONT_PATH:Ljava/lang/String; = "font_path"

.field public static final KEY_FONT_PRESET:Ljava/lang/String; = "font_preset"

.field public static final KEY_FONT_SCALE:Ljava/lang/String; = "font_scale"

.field public static final KEY_FONT_WEIGHT:Ljava/lang/String; = "font_weight"

.field public static final KEY_FRAMES_ENABLED:Ljava/lang/String; = "frames_enabled"

.field public static final KEY_FRAME_STYLE:Ljava/lang/String; = "frame_style"

.field public static final KEY_HIDE_CALLS:Ljava/lang/String; = "hide_calls"

.field public static final KEY_HIDE_PHONE:Ljava/lang/String; = "hide_phone"

.field public static final KEY_HIDE_TYPING:Ljava/lang/String; = "hide_typing"

.field public static final KEY_MODS_NOREAD:Ljava/lang/String; = "noread"

.field public static final KEY_MODS_OFFLINE:Ljava/lang/String; = "offline"

.field public static final KEY_MUSIC_ARTIST:Ljava/lang/String; = "music_artist"

.field public static final KEY_MUSIC_ENABLED:Ljava/lang/String; = "music_enabled"

.field public static final KEY_MUSIC_ICON:Ljava/lang/String; = "music_icon"

.field public static final KEY_MUSIC_INDEX:Ljava/lang/String; = "music_index"

.field public static final KEY_MUSIC_PATH:Ljava/lang/String; = "music_path"

.field public static final KEY_MUSIC_PLAYLIST:Ljava/lang/String; = "music_playlist"

.field public static final KEY_MUSIC_TITLE:Ljava/lang/String; = "music_title"

.field public static final KEY_MY_USER_ID:Ljava/lang/String; = "my_user_id"

.field public static final KEY_NICK_BOLD:Ljava/lang/String; = "nick_bold"

.field public static final KEY_NICK_STYLE:Ljava/lang/String; = "nick_style"

.field public static final KEY_PADDING_MODE:Ljava/lang/String; = "padding_mode"

.field public static final KEY_PEER_META:Ljava/lang/String; = "peer_meta_v2"

.field public static final KEY_REDUCE_ANIM:Ljava/lang/String; = "reduce_anim"

.field public static final KEY_STREAKS_ENABLED:Ljava/lang/String; = "streaks_enabled"

.field public static final KEY_THEME_MODE:Ljava/lang/String; = "theme_mode"

.field public static final KEY_UPDATE_DISMISSED_CODE:Ljava/lang/String; = "update_dismissed_code"

.field public static final KEY_UPDATE_DISMISSED_TS:Ljava/lang/String; = "update_dismissed_ts"

.field public static final KEY_UPDATE_DOWNLOADED_CODE:Ljava/lang/String; = "update_downloaded_code"

.field public static final KEY_UPDATE_LAST_CHECK_TS:Ljava/lang/String; = "update_last_check_ts"

.field public static final KEY_UPDATE_URL:Ljava/lang/String; = "update_url"

.field public static final KEY_WELCOME_PENDING:Ljava/lang/String; = "welcome_pending"

.field public static final KEY_WELCOME_SHOWN:Ljava/lang/String; = "welcome_shown"

.field public static final PREF_HERMAX:Ljava/lang/String; = "hermax"

.field public static final PREF_MODS:Ljava/lang/String; = "mods"

.field public static final PREF_STREAKS:Ljava/lang/String; = "hermax_streaks"

.field private static volatile cAutoUpdate:Z

.field private static volatile cBarStyle:I

.field private static volatile cBubbleRadius:I

.field private static volatile cBypassVpn:Z

.field private static volatile cCardAlpha:I

.field private static volatile cCardRadius:I

.field private static volatile cConfirmCall:Z

.field private static volatile cFontPreset:I

.field private static volatile cFontScale:I

.field private static volatile cFontWeight:I

.field private static volatile cFrameStyle:I

.field private static volatile cFramesEnabled:Z

.field private static volatile cHideCalls:Z

.field private static volatile cHidePhone:Z

.field private static volatile cHideTyping:Z

.field private static volatile cMusicEnabled:Z

.field private static volatile cMusicIcon:I

.field private static volatile cNickBold:Z

.field private static volatile cNickStyle:I

.field private static volatile cPaddingMode:I

.field private static volatile cPeerTag:Z

.field private static volatile cReduceAnim:Z

.field private static volatile cShowHermaxBadge:Z

.field private static volatile cStreaksEnabled:Z

.field private static volatile cThemeMode:Ljava/lang/String;

.field private static volatile cachedDarkPalette:Lher/mod/ModPrefs$Palette;

.field private static volatile cachedLightPalette:Lher/mod/ModPrefs$Palette;

.field private static volatile cachedPaletteMode:Ljava/lang/String;

.field private static volatile hotLoaded:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 74
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lher/mod/ModPrefs;->CONFIG_VER:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 77
    const-string v0, "violet"

    sput-object v0, Lher/mod/ModPrefs;->cThemeMode:Ljava/lang/String;

    .line 78
    const/16 v0, 0x14

    sput v0, Lher/mod/ModPrefs;->cBubbleRadius:I

    .line 79
    const/16 v0, 0x18

    sput v0, Lher/mod/ModPrefs;->cCardRadius:I

    .line 80
    const/16 v0, 0xff

    sput v0, Lher/mod/ModPrefs;->cCardAlpha:I

    .line 81
    sput v1, Lher/mod/ModPrefs;->cPaddingMode:I

    .line 82
    sput v1, Lher/mod/ModPrefs;->cBarStyle:I

    .line 83
    const/4 v0, 0x0

    sput v0, Lher/mod/ModPrefs;->cFontPreset:I

    .line 84
    const/16 v2, 0x64

    sput v2, Lher/mod/ModPrefs;->cFontScale:I

    .line 85
    sput v0, Lher/mod/ModPrefs;->cFontWeight:I

    .line 86
    sput v0, Lher/mod/ModPrefs;->cNickStyle:I

    .line 87
    sput v0, Lher/mod/ModPrefs;->cMusicIcon:I

    .line 88
    sput v1, Lher/mod/ModPrefs;->cFrameStyle:I

    .line 89
    sput-boolean v0, Lher/mod/ModPrefs;->cNickBold:Z

    .line 90
    sput-boolean v0, Lher/mod/ModPrefs;->cHideCalls:Z

    .line 91
    sput-boolean v0, Lher/mod/ModPrefs;->cHideTyping:Z

    .line 92
    sput-boolean v0, Lher/mod/ModPrefs;->cHidePhone:Z

    .line 93
    sput-boolean v0, Lher/mod/ModPrefs;->cConfirmCall:Z

    .line 94
    sput-boolean v1, Lher/mod/ModPrefs;->cBypassVpn:Z

    .line 95
    sput-boolean v0, Lher/mod/ModPrefs;->cReduceAnim:Z

    .line 96
    sput-boolean v1, Lher/mod/ModPrefs;->cStreaksEnabled:Z

    .line 97
    sput-boolean v1, Lher/mod/ModPrefs;->cMusicEnabled:Z

    .line 98
    sput-boolean v1, Lher/mod/ModPrefs;->cShowHermaxBadge:Z

    .line 99
    sput-boolean v1, Lher/mod/ModPrefs;->cPeerTag:Z

    .line 100
    sput-boolean v1, Lher/mod/ModPrefs;->cFramesEnabled:Z

    .line 101
    sput-boolean v1, Lher/mod/ModPrefs;->cAutoUpdate:Z

    .line 105
    const-string v0, ""

    sput-object v0, Lher/mod/ModPrefs;->cachedPaletteMode:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyAlpha(II)I
    .locals 2

    .line 483
    const/16 v0, 0xff

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 484
    ushr-int/lit8 v1, p0, 0x18

    and-int/2addr v1, v0

    .line 485
    mul-int/2addr v1, p1

    div-int/2addr v1, v0

    .line 486
    shl-int/lit8 p1, v1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static bumpConfigVersion()V
    .locals 1

    .line 143
    sget-object v0, Lher/mod/ModPrefs;->CONFIG_VER:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 144
    return-void
.end method

.method public static ctx(Landroid/content/Context;)Landroid/content/Context;
    .locals 1

    .line 147
    if-eqz p0, :cond_1

    .line 148
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 149
    if-eqz v0, :cond_0

    return-object v0

    .line 150
    :cond_0
    return-object p0

    .line 152
    :cond_1
    sget-object p0, Lher/mod/Boot;->app:Landroid/app/Application;

    return-object p0
.end method

.method private static deleteRecursive(Ljava/io/File;)V
    .locals 4

    .line 541
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 542
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 543
    if-eqz v0, :cond_1

    .line 544
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lher/mod/ModPrefs;->deleteRecursive(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 546
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 547
    return-void

    .line 541
    :cond_2
    :goto_1
    return-void
.end method

.method private static ensureHotLoaded(Landroid/content/Context;)V
    .locals 5

    .line 168
    sget-boolean v0, Lher/mod/ModPrefs;->hotLoaded:Z

    if-eqz v0, :cond_0

    return-void

    .line 169
    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 170
    if-nez p0, :cond_1

    return-void

    .line 171
    :cond_1
    const-class v0, Lher/mod/ModPrefs;

    monitor-enter v0

    .line 172
    :try_start_0
    sget-boolean v1, Lher/mod/ModPrefs;->hotLoaded:Z

    if-eqz v1, :cond_2

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-void

    .line 174
    :cond_2
    :try_start_1
    const-string v1, "hermax"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 175
    const-string v1, "theme_mode"

    const-string v3, "violet"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lher/mod/ModPrefs;->cThemeMode:Ljava/lang/String;

    .line 176
    const-string v1, "bubble_radius_dp"

    const/16 v3, 0x14

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lher/mod/ModPrefs;->cBubbleRadius:I

    .line 177
    const-string v1, "card_radius_dp"

    const/16 v3, 0x18

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lher/mod/ModPrefs;->cCardRadius:I

    .line 178
    const-string v1, "card_alpha"

    const/16 v3, 0xff

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lher/mod/ModPrefs;->cCardAlpha:I

    .line 179
    const-string v1, "padding_mode"

    const/4 v3, 0x1

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lher/mod/ModPrefs;->cPaddingMode:I

    .line 180
    const-string v1, "bar_style"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lher/mod/ModPrefs;->cBarStyle:I

    .line 181
    const-string v1, "font_preset"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lher/mod/ModPrefs;->cFontPreset:I

    .line 182
    const-string v1, "font_scale"

    const/16 v4, 0x64

    invoke-interface {p0, v1, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lher/mod/ModPrefs;->cFontScale:I

    .line 183
    const-string v1, "font_weight"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lher/mod/ModPrefs;->cFontWeight:I

    .line 184
    const-string v1, "nick_style"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lher/mod/ModPrefs;->cNickStyle:I

    .line 185
    const-string v1, "music_icon"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lher/mod/ModPrefs;->cMusicIcon:I

    .line 186
    const-string v1, "frame_style"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lher/mod/ModPrefs;->cFrameStyle:I

    .line 187
    const-string v1, "nick_bold"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lher/mod/ModPrefs;->cNickBold:Z

    .line 188
    const-string v1, "hide_calls"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lher/mod/ModPrefs;->cHideCalls:Z

    .line 189
    const-string v1, "hide_typing"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lher/mod/ModPrefs;->cHideTyping:Z

    .line 190
    const-string v1, "hide_phone"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lher/mod/ModPrefs;->cHidePhone:Z

    .line 191
    const-string v1, "confirm_call"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lher/mod/ModPrefs;->cConfirmCall:Z

    .line 192
    const-string v1, "bypass_vpn"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lher/mod/ModPrefs;->cBypassVpn:Z

    .line 193
    const-string v1, "reduce_anim"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lher/mod/ModPrefs;->cReduceAnim:Z

    .line 194
    const-string v1, "streaks_enabled"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lher/mod/ModPrefs;->cStreaksEnabled:Z

    .line 195
    const-string v1, "music_enabled"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lher/mod/ModPrefs;->cMusicEnabled:Z

    .line 196
    const-string v1, "badge_show_hermax"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lher/mod/ModPrefs;->cShowHermaxBadge:Z

    .line 197
    const-string v1, "badge_peer_tag"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lher/mod/ModPrefs;->cPeerTag:Z

    .line 198
    const-string v1, "frames_enabled"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lher/mod/ModPrefs;->cFramesEnabled:Z

    .line 199
    const-string v1, "auto_update"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lher/mod/ModPrefs;->cAutoUpdate:Z

    .line 200
    sput-boolean v3, Lher/mod/ModPrefs;->hotLoaded:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 201
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 202
    :try_start_2
    monitor-exit v0

    .line 203
    return-void

    .line 202
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public static getBarStyle(Landroid/content/Context;)I
    .locals 1

    .line 367
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 368
    const/4 p0, 0x1

    sget v0, Lher/mod/ModPrefs;->cBarStyle:I

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getBool(Landroid/content/Context;Ljava/lang/String;Z)Z
    .locals 1

    .line 206
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 207
    const-string v0, "bypass_vpn"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-boolean p0, Lher/mod/ModPrefs;->cBypassVpn:Z

    return p0

    .line 208
    :cond_0
    const-string v0, "hide_calls"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean p0, Lher/mod/ModPrefs;->cHideCalls:Z

    return p0

    .line 209
    :cond_1
    const-string v0, "hide_typing"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean p0, Lher/mod/ModPrefs;->cHideTyping:Z

    return p0

    .line 210
    :cond_2
    const-string v0, "hide_phone"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-boolean p0, Lher/mod/ModPrefs;->cHidePhone:Z

    return p0

    .line 211
    :cond_3
    const-string v0, "confirm_call"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-boolean p0, Lher/mod/ModPrefs;->cConfirmCall:Z

    return p0

    .line 212
    :cond_4
    const-string v0, "reduce_anim"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-boolean p0, Lher/mod/ModPrefs;->cReduceAnim:Z

    return p0

    .line 213
    :cond_5
    const-string v0, "nick_bold"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    sget-boolean p0, Lher/mod/ModPrefs;->cNickBold:Z

    return p0

    .line 214
    :cond_6
    const-string v0, "streaks_enabled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    sget-boolean p0, Lher/mod/ModPrefs;->cStreaksEnabled:Z

    return p0

    .line 215
    :cond_7
    const-string v0, "music_enabled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    sget-boolean p0, Lher/mod/ModPrefs;->cMusicEnabled:Z

    return p0

    .line 216
    :cond_8
    const-string v0, "badge_show_hermax"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    sget-boolean p0, Lher/mod/ModPrefs;->cShowHermaxBadge:Z

    return p0

    .line 217
    :cond_9
    const-string v0, "badge_peer_tag"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    sget-boolean p0, Lher/mod/ModPrefs;->cPeerTag:Z

    return p0

    .line 218
    :cond_a
    const-string v0, "frames_enabled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-boolean p0, Lher/mod/ModPrefs;->cFramesEnabled:Z

    return p0

    .line 219
    :cond_b
    const-string v0, "auto_update"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    sget-boolean p0, Lher/mod/ModPrefs;->cAutoUpdate:Z

    return p0

    .line 221
    :cond_c
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 222
    :catchall_0
    move-exception p0

    .line 223
    return p2
.end method

.method public static getBubbleRadiusDp(Landroid/content/Context;)I
    .locals 1

    .line 347
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 348
    const/16 p0, 0x1c

    sget v0, Lher/mod/ModPrefs;->cBubbleRadius:I

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x4

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getCardAlpha(Landroid/content/Context;)I
    .locals 1

    .line 357
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 358
    const/16 p0, 0xff

    sget v0, Lher/mod/ModPrefs;->cCardAlpha:I

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0xb4

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getCardRadiusDp(Landroid/content/Context;)I
    .locals 1

    .line 352
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 353
    const/16 p0, 0x1e

    sget v0, Lher/mod/ModPrefs;->cCardRadius:I

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0x8

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getConfigVersion()I
    .locals 1

    .line 139
    sget-object v0, Lher/mod/ModPrefs;->CONFIG_VER:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method public static getFontPreset(Landroid/content/Context;)I
    .locals 0

    .line 372
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 373
    sget p0, Lher/mod/ModPrefs;->cFontPreset:I

    return p0
.end method

.method public static getFontScale(Landroid/content/Context;)I
    .locals 1

    .line 377
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 378
    const/16 p0, 0x82

    sget v0, Lher/mod/ModPrefs;->cFontScale:I

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0x50

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getFontWeight(Landroid/content/Context;)I
    .locals 0

    .line 382
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 383
    sget p0, Lher/mod/ModPrefs;->cFontWeight:I

    return p0
.end method

.method public static getFrameStyle(Landroid/content/Context;)I
    .locals 1

    .line 397
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 398
    const/4 p0, 0x5

    sget v0, Lher/mod/ModPrefs;->cFrameStyle:I

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getInt(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 1

    .line 253
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 254
    const-string v0, "bubble_radius_dp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget p0, Lher/mod/ModPrefs;->cBubbleRadius:I

    return p0

    .line 255
    :cond_0
    const-string v0, "card_radius_dp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget p0, Lher/mod/ModPrefs;->cCardRadius:I

    return p0

    .line 256
    :cond_1
    const-string v0, "card_alpha"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget p0, Lher/mod/ModPrefs;->cCardAlpha:I

    return p0

    .line 257
    :cond_2
    const-string v0, "padding_mode"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget p0, Lher/mod/ModPrefs;->cPaddingMode:I

    return p0

    .line 258
    :cond_3
    const-string v0, "bar_style"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget p0, Lher/mod/ModPrefs;->cBarStyle:I

    return p0

    .line 259
    :cond_4
    const-string v0, "font_preset"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    sget p0, Lher/mod/ModPrefs;->cFontPreset:I

    return p0

    .line 260
    :cond_5
    const-string v0, "font_scale"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    sget p0, Lher/mod/ModPrefs;->cFontScale:I

    return p0

    .line 261
    :cond_6
    const-string v0, "font_weight"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    sget p0, Lher/mod/ModPrefs;->cFontWeight:I

    return p0

    .line 262
    :cond_7
    const-string v0, "nick_style"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    sget p0, Lher/mod/ModPrefs;->cNickStyle:I

    return p0

    .line 263
    :cond_8
    const-string v0, "music_icon"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    sget p0, Lher/mod/ModPrefs;->cMusicIcon:I

    return p0

    .line 264
    :cond_9
    const-string v0, "frame_style"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    sget p0, Lher/mod/ModPrefs;->cFrameStyle:I

    return p0

    .line 266
    :cond_a
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 267
    :catchall_0
    move-exception p0

    .line 268
    return p2
.end method

.method public static getLong(Landroid/content/Context;Ljava/lang/String;J)J
    .locals 0

    .line 292
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide p0

    .line 293
    :catchall_0
    move-exception p0

    .line 294
    return-wide p2
.end method

.method public static getModFlag(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .line 329
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->modsPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 330
    :catchall_0
    move-exception p0

    .line 331
    return v0
.end method

.method public static getMusicIcon(Landroid/content/Context;)I
    .locals 1

    .line 392
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 393
    const/4 p0, 0x4

    sget v0, Lher/mod/ModPrefs;->cMusicIcon:I

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getNickStyle(Landroid/content/Context;)I
    .locals 0

    .line 387
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 388
    sget p0, Lher/mod/ModPrefs;->cNickStyle:I

    return p0
.end method

.method public static getPaddingMode(Landroid/content/Context;)I
    .locals 1

    .line 362
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 363
    const/4 p0, 0x2

    sget v0, Lher/mod/ModPrefs;->cPaddingMode:I

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 306
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 307
    const-string v0, "theme_mode"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lher/mod/ModPrefs;->cThemeMode:Ljava/lang/String;

    return-object p0

    .line 309
    :cond_0
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 310
    :catchall_0
    move-exception p0

    .line 311
    return-object p2
.end method

.method public static getThemeMode(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 342
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 343
    sget-object p0, Lher/mod/ModPrefs;->cThemeMode:Ljava/lang/String;

    return-object p0
.end method

.method public static isBypassVpnFast()Z
    .locals 1

    .line 248
    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    invoke-static {v0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 249
    sget-boolean v0, Lher/mod/ModPrefs;->cBypassVpn:Z

    return v0
.end method

.method public static isDarkMode(Landroid/content/Context;)Z
    .locals 4

    .line 413
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 414
    if-eqz p0, :cond_5

    .line 415
    const-string v1, "app_prefs"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 416
    const-string v2, "nightmode"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 417
    const/4 v2, 0x1

    if-eqz v1, :cond_3

    .line 418
    const-string v3, "DARK"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "ENABLED"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 419
    :cond_0
    const-string v3, "LIGHT"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "DISABLED"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_1
    return v0

    .line 418
    :cond_2
    :goto_0
    return v2

    .line 421
    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit8 p0, p0, 0x30

    .line 422
    const/16 v1, 0x20

    if-ne p0, v1, :cond_4

    move v0, v2

    :cond_4
    return v0

    .line 424
    :catchall_0
    move-exception p0

    :cond_5
    nop

    .line 425
    return v0
.end method

.method public static isFramesEnabled(Landroid/content/Context;)Z
    .locals 0

    .line 402
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 403
    sget-boolean p0, Lher/mod/ModPrefs;->cFramesEnabled:Z

    return p0
.end method

.method public static modsPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 160
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "mods"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;
    .locals 27

    .line 429
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->isDarkMode(Landroid/content/Context;)Z

    move-result v0

    .line 430
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->getThemeMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 431
    sget-object v2, Lher/mod/ModPrefs;->cachedPaletteMode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 432
    sput-object v1, Lher/mod/ModPrefs;->cachedPaletteMode:Ljava/lang/String;

    .line 433
    const/4 v2, 0x0

    sput-object v2, Lher/mod/ModPrefs;->cachedLightPalette:Lher/mod/ModPrefs$Palette;

    .line 434
    sput-object v2, Lher/mod/ModPrefs;->cachedDarkPalette:Lher/mod/ModPrefs$Palette;

    .line 436
    :cond_0
    if-eqz v0, :cond_1

    sget-object v2, Lher/mod/ModPrefs;->cachedDarkPalette:Lher/mod/ModPrefs$Palette;

    goto :goto_0

    :cond_1
    sget-object v2, Lher/mod/ModPrefs;->cachedLightPalette:Lher/mod/ModPrefs$Palette;

    .line 437
    :goto_0
    if-eqz v2, :cond_2

    return-object v2

    .line 440
    :cond_2
    const-string v2, "mono"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 441
    if-eqz v0, :cond_3

    new-instance v1, Lher/mod/ModPrefs$Palette;

    const v13, -0xccccc4

    const v14, -0xa0a09

    const/4 v4, 0x1

    const v5, -0xf1f1ef

    const v6, -0xe5e5e1

    const v7, -0xd8d8d2

    const v8, -0x13130f

    const v9, -0xd0d0c8

    const v10, -0xededeb

    const v11, -0x80806

    const v12, -0x616158

    move-object v3, v1

    invoke-direct/range {v3 .. v14}, Lher/mod/ModPrefs$Palette;-><init>(ZIIIIIIIIII)V

    goto :goto_1

    .line 445
    :cond_3
    new-instance v1, Lher/mod/ModPrefs$Palette;

    const v25, -0x1c1c16

    const v26, -0xe0e0db

    const/16 v16, 0x0

    const v17, -0xa0a09

    const/16 v18, -0x1

    const v19, -0x191914

    const v20, -0xe2e2de

    const v21, -0x25251d

    const/16 v22, -0x1

    const v23, -0xe9e9e5

    const v24, -0x94948a

    move-object v15, v1

    invoke-direct/range {v15 .. v26}, Lher/mod/ModPrefs$Palette;-><init>(ZIIIIIIIIII)V

    :goto_1
    goto/16 :goto_5

    .line 449
    :cond_4
    const-string v2, "ocean"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 450
    if-eqz v0, :cond_5

    new-instance v1, Lher/mod/ModPrefs$Palette;

    const v13, -0xd7bca4

    const v14, -0x591c01

    const/4 v4, 0x1

    const v5, -0xf1ebe5

    const v6, -0xe8ded4

    const v7, -0xddcfc0

    const v8, -0x802b01

    const v9, -0xddc1aa

    const v10, -0xf6d7c5

    const v11, -0x150901

    const v12, -0x70553e

    move-object v3, v1

    invoke-direct/range {v3 .. v14}, Lher/mod/ModPrefs$Palette;-><init>(ZIIIIIIIIII)V

    goto :goto_2

    .line 454
    :cond_5
    new-instance v1, Lher/mod/ModPrefs$Palette;

    const v25, -0x261306

    const v26, -0xe5a77b

    const/16 v16, 0x0

    const v17, -0xf0905

    const/16 v18, -0x1

    const v19, -0x1f130a

    const v20, -0xe19b6b

    const v21, -0x331b09

    const/16 v22, -0x1

    const v23, -0xefdbca

    const v24, -0xa58c77

    move-object v15, v1

    invoke-direct/range {v15 .. v26}, Lher/mod/ModPrefs$Palette;-><init>(ZIIIIIIIIII)V

    :goto_2
    goto/16 :goto_5

    .line 458
    :cond_6
    const-string v2, "lavender"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 459
    if-eqz v0, :cond_7

    new-instance v1, Lher/mod/ModPrefs$Palette;

    const v12, -0xbcc99f

    const v13, -0x121b01

    const/4 v3, 0x1

    const v4, -0xeaede2

    const v5, -0xdee3d2

    const v6, -0xd0d7bf

    const v7, -0x223002

    const v8, -0xc1cca6

    const v9, -0xd8e8b6

    const v10, -0xa0f01

    const v11, -0x4f5b34

    move-object v2, v1

    invoke-direct/range {v2 .. v13}, Lher/mod/ModPrefs$Palette;-><init>(ZIIIIIIIIII)V

    goto :goto_3

    .line 463
    :cond_7
    new-instance v1, Lher/mod/ModPrefs$Palette;

    const v24, -0x182205

    const v25, -0xa2bd5f

    const/4 v15, 0x0

    const v16, -0x80b03

    const/16 v17, -0x1

    const v18, -0x151d07

    const v19, -0x8ea94b

    const v20, -0x1f2a07

    const/16 v21, -0x1

    const v22, -0xdbe4c5

    const v23, -0x919d72

    move-object v14, v1

    invoke-direct/range {v14 .. v25}, Lher/mod/ModPrefs$Palette;-><init>(ZIIIIIIIIII)V

    :goto_3
    goto :goto_5

    .line 468
    :cond_8
    if-eqz v0, :cond_9

    new-instance v1, Lher/mod/ModPrefs$Palette;

    const v12, -0xbacc92

    const v13, -0x162201

    const/4 v3, 0x1

    const v4, -0xeef1e7

    const v5, -0xe3e8d5

    const v6, -0xd6dec3

    const v7, -0x2f4301

    const v8, -0xc1d198

    const v9, -0xd5eba7

    const v10, -0x90d01

    const v11, -0x566439

    move-object v2, v1

    invoke-direct/range {v2 .. v13}, Lher/mod/ModPrefs$Palette;-><init>(ZIIIIIIIIII)V

    goto :goto_4

    .line 472
    :cond_9
    new-instance v1, Lher/mod/ModPrefs$Palette;

    const v24, -0x192504

    const v25, -0xa7cb64

    const/4 v15, 0x0

    const v16, -0xa0f04

    const/16 v17, -0x1

    const v18, -0x151e06

    const v19, -0x9cc058

    const v20, -0x1e2a06

    const/16 v21, -0x1

    const v22, -0xe0edc8

    const v23, -0x97a579

    move-object v14, v1

    invoke-direct/range {v14 .. v25}, Lher/mod/ModPrefs$Palette;-><init>(ZIIIIIIIIII)V

    :goto_4
    nop

    .line 477
    :goto_5
    move-object/from16 v2, p0

    invoke-static {v2, v1}, Lher/mod/ModStudioExt;->applyCustomAccent(Landroid/content/Context;Lher/mod/ModPrefs$Palette;)Lher/mod/ModPrefs$Palette;

    move-result-object v1

    if-eqz v0, :cond_a

    sput-object v1, Lher/mod/ModPrefs;->cachedDarkPalette:Lher/mod/ModPrefs$Palette;

    goto :goto_6

    .line 478
    :cond_a
    sput-object v1, Lher/mod/ModPrefs;->cachedLightPalette:Lher/mod/ModPrefs$Palette;

    .line 479
    :goto_6
    return-object v1
.end method

.method public static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 156
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "hermax"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static putBool(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 1

    .line 228
    const-string v0, "bypass_vpn"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sput-boolean p2, Lher/mod/ModPrefs;->cBypassVpn:Z

    goto/16 :goto_0

    .line 229
    :cond_0
    const-string v0, "hide_calls"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sput-boolean p2, Lher/mod/ModPrefs;->cHideCalls:Z

    goto/16 :goto_0

    .line 230
    :cond_1
    const-string v0, "hide_typing"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sput-boolean p2, Lher/mod/ModPrefs;->cHideTyping:Z

    goto/16 :goto_0

    .line 231
    :cond_2
    const-string v0, "hide_phone"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    sput-boolean p2, Lher/mod/ModPrefs;->cHidePhone:Z

    goto :goto_0

    .line 232
    :cond_3
    const-string v0, "confirm_call"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sput-boolean p2, Lher/mod/ModPrefs;->cConfirmCall:Z

    goto :goto_0

    .line 233
    :cond_4
    const-string v0, "reduce_anim"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    sput-boolean p2, Lher/mod/ModPrefs;->cReduceAnim:Z

    goto :goto_0

    .line 234
    :cond_5
    const-string v0, "nick_bold"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    sput-boolean p2, Lher/mod/ModPrefs;->cNickBold:Z

    goto :goto_0

    .line 235
    :cond_6
    const-string v0, "streaks_enabled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    sput-boolean p2, Lher/mod/ModPrefs;->cStreaksEnabled:Z

    goto :goto_0

    .line 236
    :cond_7
    const-string v0, "music_enabled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    sput-boolean p2, Lher/mod/ModPrefs;->cMusicEnabled:Z

    goto :goto_0

    .line 237
    :cond_8
    const-string v0, "badge_show_hermax"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    sput-boolean p2, Lher/mod/ModPrefs;->cShowHermaxBadge:Z

    goto :goto_0

    .line 238
    :cond_9
    const-string v0, "badge_peer_tag"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    sput-boolean p2, Lher/mod/ModPrefs;->cPeerTag:Z

    goto :goto_0

    .line 239
    :cond_a
    const-string v0, "frames_enabled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    sput-boolean p2, Lher/mod/ModPrefs;->cFramesEnabled:Z

    goto :goto_0

    .line 240
    :cond_b
    const-string v0, "auto_update"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    sput-boolean p2, Lher/mod/ModPrefs;->cAutoUpdate:Z

    .line 241
    :cond_c
    :goto_0
    invoke-static {}, Lher/mod/ModPrefs;->bumpConfigVersion()V

    .line 243
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 244
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 245
    return-void
.end method

.method public static putInt(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 1

    .line 273
    const-string v0, "bubble_radius_dp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sput p2, Lher/mod/ModPrefs;->cBubbleRadius:I

    goto/16 :goto_0

    .line 274
    :cond_0
    const-string v0, "card_radius_dp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sput p2, Lher/mod/ModPrefs;->cCardRadius:I

    goto :goto_0

    .line 275
    :cond_1
    const-string v0, "card_alpha"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sput p2, Lher/mod/ModPrefs;->cCardAlpha:I

    goto :goto_0

    .line 276
    :cond_2
    const-string v0, "padding_mode"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    sput p2, Lher/mod/ModPrefs;->cPaddingMode:I

    goto :goto_0

    .line 277
    :cond_3
    const-string v0, "bar_style"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sput p2, Lher/mod/ModPrefs;->cBarStyle:I

    goto :goto_0

    .line 278
    :cond_4
    const-string v0, "font_preset"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    sput p2, Lher/mod/ModPrefs;->cFontPreset:I

    goto :goto_0

    .line 279
    :cond_5
    const-string v0, "font_scale"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    sput p2, Lher/mod/ModPrefs;->cFontScale:I

    goto :goto_0

    .line 280
    :cond_6
    const-string v0, "font_weight"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    sput p2, Lher/mod/ModPrefs;->cFontWeight:I

    goto :goto_0

    .line 281
    :cond_7
    const-string v0, "nick_style"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    sput p2, Lher/mod/ModPrefs;->cNickStyle:I

    goto :goto_0

    .line 282
    :cond_8
    const-string v0, "music_icon"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    sput p2, Lher/mod/ModPrefs;->cMusicIcon:I

    goto :goto_0

    .line 283
    :cond_9
    const-string v0, "frame_style"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    sput p2, Lher/mod/ModPrefs;->cFrameStyle:I

    .line 284
    :cond_a
    :goto_0
    invoke-static {}, Lher/mod/ModPrefs;->bumpConfigVersion()V

    .line 286
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 287
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 288
    return-void
.end method

.method public static putLong(Landroid/content/Context;Ljava/lang/String;J)V
    .locals 0

    .line 299
    invoke-static {}, Lher/mod/ModPrefs;->bumpConfigVersion()V

    .line 301
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 302
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 303
    return-void
.end method

.method public static putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 316
    const-string v0, "theme_mode"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 317
    if-eqz p2, :cond_0

    move-object v0, p2

    goto :goto_0

    :cond_0
    const-string v0, "violet"

    :goto_0
    sput-object v0, Lher/mod/ModPrefs;->cThemeMode:Ljava/lang/String;

    .line 318
    const/4 v0, 0x0

    sput-object v0, Lher/mod/ModPrefs;->cachedLightPalette:Lher/mod/ModPrefs$Palette;

    .line 319
    sput-object v0, Lher/mod/ModPrefs;->cachedDarkPalette:Lher/mod/ModPrefs$Palette;

    .line 321
    :cond_1
    invoke-static {}, Lher/mod/ModPrefs;->bumpConfigVersion()V

    .line 323
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 324
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 325
    return-void
.end method

.method public static reduceAnim(Landroid/content/Context;)Z
    .locals 0

    .line 407
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 408
    sget-boolean p0, Lher/mod/ModPrefs;->cReduceAnim:Z

    return p0
.end method

.method public static resetAllModSettings(Landroid/content/Context;)V
    .locals 8

    .line 491
    const-string v0, "my_user_id"

    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 492
    if-nez p0, :cond_0

    return-void

    .line 493
    :cond_0
    const-wide/16 v1, 0x0

    invoke-static {p0, v0, v1, v2}, Lher/mod/ModPrefs;->getLong(Landroid/content/Context;Ljava/lang/String;J)J

    move-result-wide v3

    .line 495
    invoke-static {}, Lher/mod/ModMusic;->stop()V

    .line 496
    invoke-static {p0}, Lher/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 497
    cmp-long v1, v3, v1

    const-string v2, "auto_update"

    const-string v5, "bypass_vpn"

    const-string v6, "welcome_shown"

    const/4 v7, 0x1

    if-eqz v1, :cond_1

    .line 498
    :try_start_1
    invoke-static {p0}, Lher/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 499
    invoke-interface {v1, v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 500
    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 501
    invoke-interface {v0, v5, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 502
    invoke-interface {v0, v2, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 503
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 505
    :cond_1
    invoke-static {p0}, Lher/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 506
    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 507
    invoke-interface {v0, v5, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 508
    invoke-interface {v0, v2, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 509
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 511
    :goto_0
    invoke-static {p0}, Lher/mod/ModPrefs;->modsPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "noread"

    .line 512
    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "offline"

    .line 513
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 514
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 515
    invoke-static {p0}, Lher/mod/ModPrefs;->streakPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 517
    invoke-static {p0}, Lher/mod/ModFonts;->customFontFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 518
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 519
    :cond_2
    invoke-static {p0}, Lher/mod/ModMusic;->customTrackFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 520
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 521
    :cond_3
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v3, "hermax_tracks"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 522
    invoke-static {v0}, Lher/mod/ModPrefs;->deleteRecursive(Ljava/io/File;)V

    .line 523
    invoke-static {p0}, Lher/mod/ModUpdater;->cleanUpdatesDir(Landroid/content/Context;)V

    .line 525
    sput-boolean v2, Lher/mod/ModPrefs;->hotLoaded:Z

    .line 526
    const/4 v0, 0x0

    sput-object v0, Lher/mod/ModPrefs;->cachedLightPalette:Lher/mod/ModPrefs$Palette;

    .line 527
    sput-object v0, Lher/mod/ModPrefs;->cachedDarkPalette:Lher/mod/ModPrefs$Palette;

    .line 528
    invoke-static {p0}, Lher/mod/ModPrefs;->ensureHotLoaded(Landroid/content/Context;)V

    .line 529
    invoke-static {}, Lher/mod/ModFonts;->invalidateCache()V

    .line 530
    invoke-static {}, Lher/mod/ModTheme;->invalidateThemeCache()V

    .line 531
    invoke-static {}, Lher/mod/ModStreaks;->invalidateCache()V

    .line 532
    invoke-static {}, Lher/mod/ModBadges;->invalidateCache()V

    .line 533
    invoke-static {}, Lher/mod/ModFrames;->invalidateCache()V

    .line 534
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 535
    invoke-static {}, Lher/mod/DuotoneUI;->clearDrawableCaches()V

    .line 536
    invoke-static {}, Lher/mod/ModCore;->markNeedsRecreate()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 537
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 538
    return-void
.end method

.method public static setModFlag(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 0

    .line 337
    :try_start_0
    invoke-static {p0}, Lher/mod/ModPrefs;->modsPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 338
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 339
    return-void
.end method

.method public static streakPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 164
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "hermax_streaks"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
