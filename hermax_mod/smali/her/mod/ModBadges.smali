.class public final Lher/mod/ModBadges;
.super Ljava/lang/Object;
.source "ModBadges.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/ModBadges$PeerMeta;
    }
.end annotation


# static fields
.field public static final BADGE_FRIEND:I = 0x4

.field public static final BADGE_HERMAX:I = 0x1

.field public static final BADGE_VERIFIED:I = 0x2

.field private static final DEV_HMAC_SECRET:Ljava/lang/String; = "<REDACTED_IN_PUBLIC_REPO>"

.field private static final ICON_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAGIC_V2:Ljava/lang/String; = "\u200b\u2060\u200c\u2063\u2060"

.field public static final OFFICIAL_BADGES:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final OFFICIAL_REGISTRY_URL:Ljava/lang/String; = "https://hermax-dihz.vercel.app/badges.json"

.field public static final OWNER_UID:J = 0x7c638e2L

.field public static final PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Lher/mod/ModBadges$PeerMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static final PEER_TAG:Ljava/lang/String; = "\u200b\u2060\u200c"

.field private static final ZW_ALPHABET:[C

.field private static volatile cachedSelfTokenMask:I

.field private static volatile cachedSelfUserId:J

.field private static volatile peersLoaded:Z

.field private static volatile remoteLoaded:Z

.field private static volatile syncStarted:Z

.field private static volatile tokensLoaded:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 52
    const/4 v0, 0x4

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lher/mod/ModBadges;->ZW_ALPHABET:[C

    .line 73
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModBadges;->OFFICIAL_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    .line 74
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 75
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModBadges;->ICON_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 78
    sget-object v0, Lher/mod/ModBadges;->OFFICIAL_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    const-wide/32 v1, 0x7c638e2

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    return-void

    nop

    :array_0
    .array-data 2
        0x200bs
        0x200cs
        0x2060s
        0x2063s
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendBadgeSpan(Landroid/text/SpannableStringBuilder;Landroid/graphics/drawable/Drawable;)V
    .locals 3

    .line 868
    const-string v0, " \u200b"

    invoke-virtual {p0, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 869
    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 870
    new-instance v1, Landroid/text/style/ImageSpan;

    const/4 v2, 0x2

    invoke-direct {v1, p1, v2}, Landroid/text/style/ImageSpan;-><init>(Landroid/graphics/drawable/Drawable;I)V

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p1

    const/16 v2, 0x21

    invoke-virtual {p0, v1, v0, p1, v2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 871
    return-void
.end method

.method public static appendPeerTagIfEnabled(Landroid/content/Context;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 2

    .line 591
    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 592
    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 593
    if-nez p0, :cond_1

    return-object p1

    .line 594
    :cond_1
    const-string v0, "badge_peer_tag"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_2

    return-object p1

    .line 596
    :cond_2
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 597
    const-string v1, "\u200b\u2060\u200c"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    return-object p1

    .line 599
    :cond_3
    invoke-static {p0}, Lher/mod/ModBadges;->buildOutgoingPeerTag(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 600
    instance-of v1, p1, Landroid/text/SpannableStringBuilder;

    if-eqz v1, :cond_4

    .line 601
    move-object v0, p1

    check-cast v0, Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0, p0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 602
    return-object p1

    .line 604
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 591
    :cond_5
    :goto_0
    return-object p1
.end method

.method private static appendZwByte(Ljava/lang/StringBuilder;I)V
    .locals 2

    .line 723
    sget-object v0, Lher/mod/ModBadges;->ZW_ALPHABET:[C

    ushr-int/lit8 v1, p1, 0x6

    and-int/lit8 v1, v1, 0x3

    aget-char v0, v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 724
    sget-object v0, Lher/mod/ModBadges;->ZW_ALPHABET:[C

    ushr-int/lit8 v1, p1, 0x4

    and-int/lit8 v1, v1, 0x3

    aget-char v0, v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 725
    sget-object v0, Lher/mod/ModBadges;->ZW_ALPHABET:[C

    ushr-int/lit8 v1, p1, 0x2

    and-int/lit8 v1, v1, 0x3

    aget-char v0, v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 726
    sget-object v0, Lher/mod/ModBadges;->ZW_ALPHABET:[C

    and-int/lit8 p1, p1, 0x3

    aget-char p1, v0, p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 727
    return-void
.end method

.method private static applyDecodedPeer(Landroid/content/Context;JJIIILjava/lang/String;Ljava/lang/String;)V
    .locals 15

    .line 385
    move-wide/from16 v6, p3

    move/from16 v2, p6

    move/from16 v3, p7

    move-object/from16 v4, p8

    move-object/from16 v5, p9

    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v8

    .line 386
    if-eqz v8, :cond_10

    const-wide/16 v0, 0x0

    cmp-long v9, p1, v0

    if-gtz v9, :cond_0

    goto/16 :goto_3

    .line 387
    :cond_0
    invoke-static {v8}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v9

    .line 388
    cmp-long v11, v9, v0

    if-lez v11, :cond_1

    cmp-long v9, p1, v9

    if-nez v9, :cond_1

    return-void

    .line 390
    :cond_1
    invoke-static {v8}, Lher/mod/ModBadges;->ensureLoaded(Landroid/content/Context;)V

    .line 391
    and-int/lit8 v9, p5, 0x6

    const/4 v10, 0x1

    or-int/2addr v9, v10

    .line 392
    sget-object v11, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lher/mod/ModBadges$PeerMeta;

    .line 394
    if-nez v11, :cond_2

    .line 395
    sget-object v10, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    new-instance v12, Lher/mod/ModBadges$PeerMeta;

    move-object v0, v12

    move v1, v9

    move/from16 v2, p6

    move/from16 v3, p7

    move-object/from16 v4, p8

    move-object/from16 v5, p9

    move-wide/from16 v6, p3

    invoke-direct/range {v0 .. v7}, Lher/mod/ModBadges$PeerMeta;-><init>(IIILjava/lang/String;Ljava/lang/String;J)V

    invoke-virtual {v10, v11, v12}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 396
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 397
    invoke-static {v8}, Lher/mod/ModBadges;->persistPeers(Landroid/content/Context;)V

    .line 398
    return-void

    .line 402
    :cond_2
    cmp-long v9, v6, v0

    const/4 v12, 0x0

    if-lez v9, :cond_5

    .line 403
    iget-wide v13, v11, Lher/mod/ModBadges$PeerMeta;->updatedAtMs:J

    cmp-long v0, v13, v0

    if-lez v0, :cond_4

    iget-wide v0, v11, Lher/mod/ModBadges$PeerMeta;->updatedAtMs:J

    cmp-long v0, v6, v0

    if-ltz v0, :cond_3

    goto :goto_0

    :cond_3
    move v0, v12

    goto :goto_1

    :cond_4
    :goto_0
    move v0, v10

    goto :goto_1

    .line 405
    :cond_5
    iget-wide v13, v11, Lher/mod/ModBadges$PeerMeta;->updatedAtMs:J

    cmp-long v0, v13, v0

    if-gtz v0, :cond_6

    iget-object v0, v11, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    move v0, v10

    goto :goto_1

    :cond_6
    move v0, v12

    .line 408
    :goto_1
    nop

    .line 409
    iget v1, v11, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    or-int/2addr v1, v10

    .line 410
    if-eqz v0, :cond_7

    .line 411
    or-int v1, v1, p5

    .line 413
    :cond_7
    iget v9, v11, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    if-eq v1, v9, :cond_8

    .line 414
    iput v1, v11, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    .line 415
    move v12, v10

    .line 417
    :cond_8
    if-eqz v0, :cond_e

    .line 418
    iget v0, v11, Lher/mod/ModBadges$PeerMeta;->frameStyle:I

    if-eq v0, v2, :cond_9

    .line 419
    iput v2, v11, Lher/mod/ModBadges$PeerMeta;->frameStyle:I

    .line 420
    move v12, v10

    .line 422
    :cond_9
    iget v0, v11, Lher/mod/ModBadges$PeerMeta;->musicIcon:I

    if-eq v0, v3, :cond_a

    .line 423
    iput v3, v11, Lher/mod/ModBadges$PeerMeta;->musicIcon:I

    .line 424
    move v12, v10

    .line 426
    :cond_a
    iget-object v0, v11, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 427
    iput-object v4, v11, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    .line 428
    move v12, v10

    .line 430
    :cond_b
    iget-object v0, v11, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 431
    iput-object v5, v11, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    .line 432
    goto :goto_2

    .line 430
    :cond_c
    move v10, v12

    .line 434
    :goto_2
    iget-wide v0, v11, Lher/mod/ModBadges$PeerMeta;->updatedAtMs:J

    cmp-long v0, v6, v0

    if-lez v0, :cond_d

    .line 435
    iput-wide v6, v11, Lher/mod/ModBadges$PeerMeta;->updatedAtMs:J

    .line 439
    :cond_d
    move v12, v10

    :cond_e
    if-eqz v12, :cond_f

    .line 440
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 441
    invoke-static {v8}, Lher/mod/ModBadges;->persistPeers(Landroid/content/Context;)V

    .line 443
    :cond_f
    return-void

    .line 386
    :cond_10
    :goto_3
    return-void
.end method

.method private static applyNickStyling(Landroid/content/Context;Landroid/text/SpannableStringBuilder;IIIZLher/mod/ModPrefs$Palette;)V
    .locals 1

    .line 875
    if-gt p3, p2, :cond_0

    return-void

    .line 876
    :cond_0
    const/16 v0, 0x21

    packed-switch p4, :pswitch_data_0

    goto :goto_0

    .line 893
    :pswitch_0
    new-instance p0, Landroid/text/style/BackgroundColorSpan;

    iget p4, p6, Lher/mod/ModPrefs$Palette;->accentSoft:I

    invoke-direct {p0, p4}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    invoke-virtual {p1, p0, p2, p3, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 894
    new-instance p0, Landroid/text/style/ForegroundColorSpan;

    iget p4, p6, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-direct {p0, p4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {p1, p0, p2, p3, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 895
    goto :goto_0

    .line 887
    :pswitch_1
    invoke-static {p0}, Lher/mod/ModFonts;->getCustomNickTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p0

    .line 888
    if-eqz p0, :cond_1

    .line 889
    new-instance p4, Landroid/text/style/TypefaceSpan;

    invoke-direct {p4, p0}, Landroid/text/style/TypefaceSpan;-><init>(Landroid/graphics/Typeface;)V

    invoke-virtual {p1, p4, p2, p3, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_0

    .line 884
    :pswitch_2
    new-instance p0, Landroid/text/style/TypefaceSpan;

    const-string p4, "casual"

    invoke-direct {p0, p4}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0, p2, p3, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 885
    goto :goto_0

    .line 881
    :pswitch_3
    new-instance p0, Landroid/text/style/TypefaceSpan;

    const-string p4, "serif"

    invoke-direct {p0, p4}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0, p2, p3, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 882
    goto :goto_0

    .line 878
    :pswitch_4
    new-instance p0, Landroid/text/style/TypefaceSpan;

    const-string p4, "monospace"

    invoke-direct {p0, p4}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0, p2, p3, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 879
    nop

    .line 899
    :cond_1
    :goto_0
    if-eqz p5, :cond_2

    .line 900
    new-instance p0, Landroid/text/style/StyleSpan;

    const/4 p4, 0x1

    invoke-direct {p0, p4}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p1, p0, p2, p3, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 902
    :cond_2
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static buildOutgoingPeerTag(Landroid/content/Context;)Ljava/lang/String;
    .locals 14

    .line 609
    const-string v0, "\u200b\u2060\u200c\u2063\u2060"

    :try_start_0
    invoke-static {p0}, Lher/mod/ModBadges;->ensureLoaded(Landroid/content/Context;)V

    .line 610
    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v1

    .line 611
    sget v3, Lher/mod/ModBadges;->cachedSelfTokenMask:I

    .line 612
    const-wide/16 v4, 0x0

    cmp-long v4, v1, v4

    const/4 v5, 0x0

    if-lez v4, :cond_0

    sget-object v6, Lher/mod/ModBadges;->OFFICIAL_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    goto :goto_0

    :cond_0
    move-object v6, v5

    .line 613
    :goto_0
    const/4 v7, 0x0

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_1

    :cond_1
    move v6, v7

    :goto_1
    or-int/2addr v3, v6

    and-int/lit8 v3, v3, 0x6

    .line 615
    nop

    .line 616
    nop

    .line 617
    if-lez v4, :cond_2

    if-eqz v3, :cond_2

    .line 619
    invoke-static {p0, v1, v2, v3}, Lher/mod/ModBadges;->resolveVerifiableSelfMask(Landroid/content/Context;JI)I

    move-result v3

    .line 620
    if-eqz v3, :cond_3

    .line 621
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HMX1-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lher/mod/ModBadges;->computeHmac8(Ljava/lang/String;)[B

    move-result-object v5

    goto :goto_2

    .line 625
    :cond_2
    move v3, v7

    :cond_3
    :goto_2
    invoke-static {p0}, Lher/mod/ModPrefs;->getFrameStyle(Landroid/content/Context;)I

    move-result v1

    .line 626
    nop

    .line 627
    nop

    .line 628
    nop

    .line 629
    const-string v2, "music_enabled"

    const/4 v4, 0x1

    invoke-static {p0, v2, v4}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v6, 0x4

    const/16 v8, 0xf

    const-string v9, ""

    if-eqz v2, :cond_6

    .line 630
    :try_start_1
    invoke-static {p0}, Lher/mod/ModMusic;->currentTrack(Landroid/content/Context;)Lher/mod/ModMusic$TrackItem;

    move-result-object p0

    .line 631
    if-eqz p0, :cond_6

    .line 632
    iget v2, p0, Lher/mod/ModMusic$TrackItem;->iconIdx:I

    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 633
    iget-object v10, p0, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    if-eqz v10, :cond_4

    iget-object v10, p0, Lher/mod/ModMusic$TrackItem;->title:Ljava/lang/String;

    goto :goto_3

    :cond_4
    move-object v10, v9

    .line 634
    :goto_3
    iget-object v11, p0, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    if-eqz v11, :cond_5

    iget-object p0, p0, Lher/mod/ModMusic$TrackItem;->artist:Ljava/lang/String;

    move-object v9, p0

    :cond_5
    move-object p0, v9

    move-object v9, v10

    goto :goto_4

    .line 638
    :cond_6
    move v2, v8

    move-object p0, v9

    :goto_4
    const/16 v10, 0x20

    invoke-static {v9, v10}, Lher/mod/ModBadges;->clampUtf8(Ljava/lang/String;I)[B

    move-result-object v9

    .line 639
    const/16 v11, 0x18

    invoke-static {p0, v11}, Lher/mod/ModBadges;->clampUtf8(Ljava/lang/String;I)[B

    move-result-object p0

    .line 641
    new-instance v11, Ljava/io/ByteArrayOutputStream;

    const/16 v12, 0x48

    invoke-direct {v11, v12}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 642
    if-eqz v5, :cond_7

    if-eqz v3, :cond_7

    move v12, v4

    goto :goto_5

    :cond_7
    move v12, v7

    .line 643
    :goto_5
    if-eqz v12, :cond_8

    move v13, v4

    goto :goto_6

    :cond_8
    move v13, v7

    :goto_6
    or-int/2addr v10, v13

    invoke-virtual {v11, v10}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 644
    and-int/2addr v1, v8

    and-int/2addr v2, v8

    shl-int/2addr v2, v6

    or-int/2addr v1, v2

    invoke-virtual {v11, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 645
    if-eqz v12, :cond_9

    .line 646
    and-int/lit16 v1, v3, 0xff

    invoke-virtual {v11, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 647
    const/16 v1, 0x8

    invoke-virtual {v11, v5, v7, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 649
    :cond_9
    array-length v1, v9

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v11, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 650
    array-length v1, v9

    if-lez v1, :cond_a

    array-length v1, v9

    invoke-virtual {v11, v9, v7, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 651
    :cond_a
    array-length v1, p0

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v11, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 652
    array-length v1, p0

    if-lez v1, :cond_b

    array-length v1, p0

    invoke-virtual {v11, p0, v7, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 654
    :cond_b
    invoke-virtual {v11}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 655
    nop

    .line 656
    array-length v1, p0

    move v2, v7

    move v3, v2

    :goto_7
    if-ge v2, v1, :cond_c

    aget-byte v5, p0, v2

    and-int/lit16 v5, v5, 0xff

    invoke-static {v3, v5}, Lher/mod/ModBadges;->crc8Step(II)I

    move-result v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 658
    :cond_c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    array-length v5, p0

    add-int/2addr v5, v4

    mul-int/2addr v5, v6

    add-int/2addr v2, v5

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 659
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 660
    array-length v0, p0

    :goto_8
    if-ge v7, v0, :cond_d

    aget-byte v2, p0, v7

    and-int/lit16 v2, v2, 0xff

    invoke-static {v1, v2}, Lher/mod/ModBadges;->appendZwByte(Ljava/lang/StringBuilder;I)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_8

    .line 661
    :cond_d
    and-int/lit16 p0, v3, 0xff

    invoke-static {v1, p0}, Lher/mod/ModBadges;->appendZwByte(Ljava/lang/StringBuilder;I)V

    .line 662
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    .line 663
    :catchall_0
    move-exception p0

    .line 664
    const-string p0, "\u200b\u2060\u200c"

    return-object p0
.end method

.method private static clampUtf8(Ljava/lang/String;I)[B
    .locals 4

    .line 693
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 694
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 695
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 696
    array-length v2, v1

    if-gt v2, p1, :cond_1

    return-object v1

    .line 697
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 698
    :goto_0
    if-lez v1, :cond_3

    .line 699
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    .line 700
    array-length v3, v2

    if-gt v3, p1, :cond_2

    return-object v2

    .line 701
    :cond_2
    add-int/lit8 v1, v1, -0x1

    .line 702
    goto :goto_0

    .line 703
    :cond_3
    new-array p0, v0, [B

    return-object p0

    .line 693
    :cond_4
    :goto_1
    new-array p0, v0, [B

    return-object p0
.end method

.method private static computeHmac8(Ljava/lang/String;)[B
    .locals 5

    .line 279
    const-string v0, "HmacSHA256"

    :try_start_0
    invoke-static {v0}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v1

    .line 280
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    const-string v3, "<REDACTED_IN_PUBLIC_REPO>"

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-direct {v2, v3, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 281
    invoke-virtual {v1, v2}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    .line 282
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object p0

    .line 283
    const/16 v0, 0x8

    new-array v1, v0, [B

    .line 284
    const/4 v2, 0x0

    invoke-static {p0, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 285
    return-object v1

    .line 286
    :catchall_0
    move-exception p0

    .line 287
    const/4 p0, 0x0

    return-object p0
.end method

.method private static crc8Step(II)I
    .locals 1

    .line 707
    and-int/lit16 p1, p1, 0xff

    xor-int/2addr p0, p1

    .line 708
    const/4 p1, 0x0

    :goto_0
    const/16 v0, 0x8

    if-ge p1, v0, :cond_1

    .line 709
    and-int/lit16 v0, p0, 0x80

    shl-int/lit8 p0, p0, 0x1

    if-eqz v0, :cond_0

    xor-int/lit8 p0, p0, 0x7

    .line 710
    :cond_0
    and-int/lit16 p0, p0, 0xff

    .line 708
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 712
    :cond_1
    return p0
.end method

.method private static ctEquals([B[B)Z
    .locals 5

    .line 716
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    array-length v1, p0

    array-length v2, p1

    if-eq v1, v2, :cond_0

    goto :goto_1

    .line 717
    :cond_0
    nop

    .line 718
    move v1, v0

    move v2, v1

    :goto_0
    array-length v3, p0

    if-ge v1, v3, :cond_1

    aget-byte v3, p0, v1

    aget-byte v4, p1, v1

    xor-int/2addr v3, v4

    or-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 719
    :cond_1
    if-nez v2, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    .line 716
    :cond_3
    :goto_1
    return v0
.end method

.method private static decodeB64Utf8(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 754
    const-string v0, ""

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 756
    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x3

    invoke-static {p0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    .line 757
    :catchall_0
    move-exception p0

    .line 758
    return-object v0

    .line 754
    :cond_1
    :goto_0
    return-object v0
.end method

.method public static decorateName(Landroid/content/Context;Ljava/lang/CharSequence;JZI)Ljava/lang/CharSequence;
    .locals 9

    .line 832
    if-eqz p1, :cond_b

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 833
    :cond_0
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 834
    if-nez p0, :cond_1

    return-object p1

    .line 836
    :cond_1
    invoke-static {p0, p2, p3, p4}, Lher/mod/ModBadges;->getBadgesForUser(Landroid/content/Context;JZ)I

    move-result p2

    .line 837
    const/4 p3, 0x0

    if-eqz p4, :cond_2

    invoke-static {p0}, Lher/mod/ModPrefs;->getNickStyle(Landroid/content/Context;)I

    move-result v0

    move v5, v0

    goto :goto_0

    :cond_2
    move v5, p3

    .line 838
    :goto_0
    const/4 v0, 0x1

    if-eqz p4, :cond_3

    const-string v1, "nick_bold"

    invoke-static {p0, v1, p3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3

    move v6, v0

    goto :goto_1

    :cond_3
    move v6, p3

    .line 840
    :goto_1
    if-nez p2, :cond_4

    if-nez v5, :cond_4

    if-nez v6, :cond_4

    .line 841
    return-object p1

    .line 844
    :cond_4
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v8

    .line 845
    instance-of v1, p1, Landroid/text/SpannableStringBuilder;

    if-eqz v1, :cond_5

    .line 846
    check-cast p1, Landroid/text/SpannableStringBuilder;

    goto :goto_2

    .line 847
    :cond_5
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    move-object p1, v1

    .line 848
    :goto_2
    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    .line 850
    if-eqz p4, :cond_6

    .line 851
    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v7, v8

    invoke-static/range {v1 .. v7}, Lher/mod/ModBadges;->applyNickStyling(Landroid/content/Context;Landroid/text/SpannableStringBuilder;IIIZLher/mod/ModPrefs$Palette;)V

    .line 854
    :cond_6
    if-lez p5, :cond_7

    goto :goto_3

    :cond_7
    const/high16 p4, 0x41700000    # 15.0f

    invoke-static {p0, p4}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p5

    .line 855
    :goto_3
    and-int/lit8 p4, p2, 0x2

    if-eqz p4, :cond_8

    .line 856
    iget p4, v8, Lher/mod/ModPrefs$Palette;->accent:I

    iget v1, v8, Lher/mod/ModPrefs$Palette;->onAccent:I

    const/16 v2, 0xd

    invoke-static {p0, v2, p4, v1, p5}, Lher/mod/ModBadges;->getCachedBadgeDrawable(Landroid/content/Context;IIII)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    invoke-static {p1, p4}, Lher/mod/ModBadges;->appendBadgeSpan(Landroid/text/SpannableStringBuilder;Landroid/graphics/drawable/Drawable;)V

    .line 858
    :cond_8
    and-int/lit8 p4, p2, 0x4

    if-eqz p4, :cond_9

    .line 859
    iget p4, v8, Lher/mod/ModPrefs$Palette;->flameBg:I

    iget v1, v8, Lher/mod/ModPrefs$Palette;->flameInk:I

    const/16 v2, 0xe

    invoke-static {p0, v2, p4, v1, p5}, Lher/mod/ModBadges;->getCachedBadgeDrawable(Landroid/content/Context;IIII)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    invoke-static {p1, p4}, Lher/mod/ModBadges;->appendBadgeSpan(Landroid/text/SpannableStringBuilder;Landroid/graphics/drawable/Drawable;)V

    .line 861
    :cond_9
    and-int/2addr p2, v0

    if-eqz p2, :cond_a

    .line 862
    iget p2, v8, Lher/mod/ModPrefs$Palette;->accentSoft:I

    iget p4, v8, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-static {p0, p3, p2, p4, p5}, Lher/mod/ModBadges;->getCachedBadgeDrawable(Landroid/content/Context;IIII)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-static {p1, p0}, Lher/mod/ModBadges;->appendBadgeSpan(Landroid/text/SpannableStringBuilder;Landroid/graphics/drawable/Drawable;)V

    .line 864
    :cond_a
    return-object p1

    .line 832
    :cond_b
    :goto_4
    return-object p1
.end method

.method public static detectAndStripPeerTag(Landroid/content/Context;JJLjava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 8

    .line 450
    if-eqz p5, :cond_6

    invoke-interface {p5}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 451
    :cond_0
    invoke-interface {p5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    .line 452
    const/16 v0, 0x200b

    invoke-virtual {v7, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1

    return-object p5

    .line 454
    :cond_1
    const-string v0, "\u200b\u2060\u200c\u2063\u2060"

    invoke-virtual {v7, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 455
    const-string v1, "\u200b\u2060\u200c"

    invoke-virtual {v7, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    .line 456
    if-nez v0, :cond_2

    if-nez v2, :cond_2

    return-object p5

    .line 458
    :cond_2
    nop

    .line 459
    if-eqz v0, :cond_3

    .line 460
    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-static/range {v2 .. v7}, Lher/mod/ModBadges;->parseAndStripAllV2Packets(Landroid/content/Context;JJLjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 462
    :cond_3
    invoke-virtual {v7, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_5

    .line 463
    const-wide/16 p3, 0x0

    cmp-long p3, p1, p3

    if-lez p3, :cond_4

    if-nez v0, :cond_4

    .line 464
    invoke-static {p0, p1, p2}, Lher/mod/ModBadges;->markPeerHasHerMax(Landroid/content/Context;J)V

    .line 466
    :cond_4
    const-string p0, ""

    invoke-virtual {v7, v1, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    .line 468
    :cond_5
    return-object v7

    .line 450
    :cond_6
    :goto_0
    return-object p5
.end method

.method public static detectAndStripPeerTag(Landroid/content/Context;JLjava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 6

    .line 446
    const-wide/16 v3, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lher/mod/ModBadges;->detectAndStripPeerTag(Landroid/content/Context;JJLjava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method private static encodeB64Utf8(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 749
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 750
    :cond_0
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const/4 v0, 0x3

    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 749
    :cond_1
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method public static ensureLoaded(Landroid/content/Context;)V
    .locals 4

    .line 118
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 119
    if-nez p0, :cond_0

    return-void

    .line 120
    :cond_0
    sget-boolean v0, Lher/mod/ModBadges;->tokensLoaded:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 121
    sput-boolean v1, Lher/mod/ModBadges;->tokensLoaded:Z

    .line 122
    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v2

    invoke-static {p0, v2, v3}, Lher/mod/ModBadges;->evaluateStoredTokens(Landroid/content/Context;J)I

    move-result v0

    sput v0, Lher/mod/ModBadges;->cachedSelfTokenMask:I

    .line 124
    :cond_1
    sget-boolean v0, Lher/mod/ModBadges;->remoteLoaded:Z

    if-nez v0, :cond_2

    .line 125
    sput-boolean v1, Lher/mod/ModBadges;->remoteLoaded:Z

    .line 126
    const-string v0, "https://hermax-dihz.vercel.app/badges.json"

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 127
    const-string v0, "badge_remote_json"

    const-string v2, ""

    invoke-static {p0, v0, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lher/mod/ModBadges;->parseRemoteJsonIntoMap(Ljava/lang/String;)Z

    .line 128
    invoke-static {p0}, Lher/mod/ModBadges;->maybeSyncOfficialAsync(Landroid/content/Context;)V

    .line 131
    :cond_2
    sget-boolean v0, Lher/mod/ModBadges;->peersLoaded:Z

    if-nez v0, :cond_4

    .line 132
    sget-object v0, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    monitor-enter v0

    .line 133
    :try_start_0
    sget-boolean v2, Lher/mod/ModBadges;->peersLoaded:Z

    if-nez v2, :cond_3

    .line 134
    sput-boolean v1, Lher/mod/ModBadges;->peersLoaded:Z

    .line 135
    invoke-static {p0}, Lher/mod/ModBadges;->loadPeersLocked(Landroid/content/Context;)V

    .line 137
    :cond_3
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 139
    :cond_4
    :goto_0
    return-void
.end method

.method private static evaluateStoredTokens(Landroid/content/Context;J)I
    .locals 13

    .line 346
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    const/4 v3, 0x0

    if-gtz v2, :cond_0

    return v3

    .line 347
    :cond_0
    const-string v2, "badge_tokens"

    const-string v4, ""

    invoke-static {p0, v2, v4}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 348
    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 349
    :cond_1
    nop

    .line 350
    const-string v2, "[\\r\\n,;]+"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v4, v2, :cond_6

    aget-object v6, p0, v4

    .line 351
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v6

    .line 352
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_2

    .line 353
    :cond_2
    const-string v7, "-"

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 354
    array-length v8, v6

    const/4 v9, 0x4

    if-ne v8, v9, :cond_5

    const-string v8, "HMX1"

    aget-object v9, v6, v3

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    goto :goto_2

    .line 356
    :cond_3
    const/4 v8, 0x1

    :try_start_0
    aget-object v8, v6, v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    .line 357
    const/4 v10, 0x2

    aget-object v10, v6, v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    and-int/lit8 v10, v10, 0x7

    .line 358
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "HMX1-"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lher/mod/ModBadges;->signPayloadHmac16(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 359
    cmp-long v11, v8, v0

    if-lez v11, :cond_4

    cmp-long v8, v8, p1

    if-nez v8, :cond_4

    const/4 v8, 0x3

    aget-object v6, v6, v8

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v6, :cond_4

    .line 360
    or-int/2addr v5, v10

    .line 362
    :cond_4
    :goto_1
    goto :goto_2

    :catchall_0
    move-exception v6

    goto :goto_1

    .line 350
    :cond_5
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 364
    :cond_6
    return v5

    .line 348
    :cond_7
    :goto_3
    return v3
.end method

.method public static generateTokenAsOwner(Landroid/content/Context;JI)Ljava/lang/String;
    .locals 3

    .line 304
    invoke-static {p0}, Lher/mod/ModBadges;->isDeveloper(Landroid/content/Context;)Z

    move-result p0

    const-string v0, ""

    if-eqz p0, :cond_2

    const-wide/16 v1, 0x0

    cmp-long p0, p1, v1

    if-gtz p0, :cond_0

    goto :goto_0

    .line 305
    :cond_0
    and-int/lit8 p0, p3, 0x7

    .line 306
    if-nez p0, :cond_1

    return-object v0

    .line 307
    :cond_1
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "HMX1-"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "-"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 308
    invoke-static {p0}, Lher/mod/ModBadges;->signPayloadHmac16(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 304
    :cond_2
    :goto_0
    return-object v0
.end method

.method public static getBadgesForUser(Landroid/content/Context;JZ)I
    .locals 7

    .line 252
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 253
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 254
    :cond_0
    invoke-static {p0}, Lher/mod/ModBadges;->ensureLoaded(Landroid/content/Context;)V

    .line 256
    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v1

    .line 257
    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    if-nez p3, :cond_2

    cmp-long p3, v1, v4

    if-lez p3, :cond_1

    cmp-long p3, p1, v1

    if-nez p3, :cond_1

    goto :goto_0

    :cond_1
    move p3, v0

    goto :goto_1

    :cond_2
    :goto_0
    move p3, v3

    .line 258
    :goto_1
    nop

    .line 260
    cmp-long v6, p1, v4

    if-lez v6, :cond_3

    goto :goto_2

    :cond_3
    if-eqz p3, :cond_4

    move-wide p1, v1

    goto :goto_2

    :cond_4
    move-wide p1, v4

    .line 261
    :goto_2
    cmp-long v1, p1, v4

    if-lez v1, :cond_6

    .line 262
    sget-object v1, Lher/mod/ModBadges;->OFFICIAL_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 263
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    or-int/2addr v0, v1

    .line 264
    :cond_5
    sget-object v1, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lher/mod/ModBadges$PeerMeta;

    .line 265
    if-eqz p1, :cond_6

    iget p1, p1, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    or-int/2addr v0, p1

    .line 268
    :cond_6
    if-eqz p3, :cond_8

    .line 269
    const-string p1, "badge_show_hermax"

    invoke-static {p0, p1, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 270
    or-int/lit8 v0, v0, 0x1

    .line 272
    :cond_7
    sget p0, Lher/mod/ModBadges;->cachedSelfTokenMask:I

    or-int/2addr v0, p0

    .line 274
    :cond_8
    return v0
.end method

.method public static getCachedBadgeDrawable(Landroid/content/Context;IIII)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 815
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 816
    sget-object v1, Lher/mod/ModBadges;->ICON_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    .line 817
    if-eqz v1, :cond_0

    return-object v1

    .line 818
    :cond_0
    sget-object v1, Lher/mod/ModBadges;->ICON_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    const/16 v2, 0x28

    if-le v1, v2, :cond_1

    sget-object v1, Lher/mod/ModBadges;->ICON_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 820
    :cond_1
    new-instance v1, Lher/mod/DuotoneUI$ScallopedDrawable;

    invoke-direct {v1, p2, p3, p1}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    .line 821
    const/4 p1, 0x0

    invoke-virtual {v1, p1, p1, p4, p4}, Lher/mod/DuotoneUI$ScallopedDrawable;->setBounds(IIII)V

    .line 822
    sget-object p2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p4, p4, p2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 823
    new-instance p3, Landroid/graphics/Canvas;

    invoke-direct {p3, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 824
    invoke-virtual {v1, p3}, Lher/mod/DuotoneUI$ScallopedDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 825
    new-instance p3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {p3, p0, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 826
    invoke-virtual {p3, p1, p1, p4, p4}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(IIII)V

    .line 827
    sget-object p0, Lher/mod/ModBadges;->ICON_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, v0, p3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 828
    return-object p3
.end method

.method public static getKnownPeerCount(Landroid/content/Context;)I
    .locals 8

    .line 207
    invoke-static {p0}, Lher/mod/ModBadges;->ensureLoaded(Landroid/content/Context;)V

    .line 208
    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v0

    .line 209
    nop

    .line 210
    sget-object p0, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    .line 211
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_0

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v3, v3, v0

    if-eqz v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    .line 212
    :cond_0
    goto :goto_0

    .line 213
    :cond_1
    return v2
.end method

.method public static getPeerFrameStyle(Landroid/content/Context;JZ)I
    .locals 6

    .line 233
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 234
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 235
    :cond_0
    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v1

    .line 236
    const/4 v3, 0x1

    if-nez p3, :cond_2

    const-wide/16 v4, 0x0

    cmp-long p3, v1, v4

    if-lez p3, :cond_1

    cmp-long p3, p1, v1

    if-nez p3, :cond_1

    goto :goto_0

    :cond_1
    move p3, v0

    goto :goto_1

    :cond_2
    :goto_0
    move p3, v3

    .line 237
    :goto_1
    if-eqz p3, :cond_3

    .line 238
    invoke-static {p0}, Lher/mod/ModPrefs;->getFrameStyle(Landroid/content/Context;)I

    move-result p0

    return p0

    .line 240
    :cond_3
    invoke-static {p0}, Lher/mod/ModBadges;->ensureLoaded(Landroid/content/Context;)V

    .line 241
    sget-object p0, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p0, p3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lher/mod/ModBadges$PeerMeta;

    .line 242
    if-eqz p0, :cond_4

    .line 243
    const/4 p1, 0x5

    iget p0, p0, Lher/mod/ModBadges$PeerMeta;->frameStyle:I

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    .line 245
    :cond_4
    sget-object p0, Lher/mod/ModBadges;->OFFICIAL_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 246
    return v3

    .line 248
    :cond_5
    return v0
.end method

.method public static getPeerMeta(Landroid/content/Context;J)Lher/mod/ModBadges$PeerMeta;
    .locals 2

    .line 227
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 228
    :cond_0
    invoke-static {p0}, Lher/mod/ModBadges;->ensureLoaded(Landroid/content/Context;)V

    .line 229
    sget-object p0, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lher/mod/ModBadges$PeerMeta;

    return-object p0
.end method

.method public static getSelfUserId(Landroid/content/Context;)J
    .locals 4

    .line 112
    sget-wide v0, Lher/mod/ModBadges;->cachedSelfUserId:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    sget-wide v0, Lher/mod/ModBadges;->cachedSelfUserId:J

    return-wide v0

    .line 113
    :cond_0
    const-string v0, "my_user_id"

    invoke-static {p0, v0, v2, v3}, Lher/mod/ModPrefs;->getLong(Landroid/content/Context;Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Lher/mod/ModBadges;->cachedSelfUserId:J

    .line 114
    sget-wide v0, Lher/mod/ModBadges;->cachedSelfUserId:J

    return-wide v0
.end method

.method public static hasPeerHerMax(Landroid/content/Context;J)Z
    .locals 7

    .line 217
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    const/4 v3, 0x0

    if-gtz v2, :cond_0

    return v3

    .line 218
    :cond_0
    invoke-static {p0}, Lher/mod/ModBadges;->ensureLoaded(Landroid/content/Context;)V

    .line 219
    sget-object v2, Lher/mod/ModBadges;->OFFICIAL_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x1

    if-nez v2, :cond_3

    sget-object v2, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 222
    :cond_1
    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v5

    .line 223
    cmp-long p0, v5, v0

    if-lez p0, :cond_2

    cmp-long p0, p1, v5

    if-nez p0, :cond_2

    move v3, v4

    :cond_2
    return v3

    .line 220
    :cond_3
    :goto_0
    return v4
.end method

.method public static invalidateCache()V
    .locals 1

    .line 95
    sget-object v0, Lher/mod/ModBadges;->ICON_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 96
    const/4 v0, 0x0

    sput-boolean v0, Lher/mod/ModBadges;->peersLoaded:Z

    .line 97
    sput-boolean v0, Lher/mod/ModBadges;->tokensLoaded:Z

    .line 98
    sput v0, Lher/mod/ModBadges;->cachedSelfTokenMask:I

    .line 99
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 100
    return-void
.end method

.method public static isDeveloper(Landroid/content/Context;)Z
    .locals 4

    .line 91
    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v0

    const-wide/32 v2, 0x7c638e2

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$maybeSyncOfficialAsync$0(Landroid/content/Context;)V
    .locals 6

    .line 768
    nop

    .line 770
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    const-string v2, "https://hermax-dihz.vercel.app/badges.json"

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 771
    const/16 v0, 0x1194

    :try_start_1
    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 772
    invoke-virtual {v1, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 773
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v2, 0xc8

    if-ne v0, v2, :cond_1

    .line 774
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 775
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 777
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const/high16 v5, 0x10000

    if-ge v4, v5, :cond_0

    .line 778
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 780
    :cond_0
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 781
    invoke-static {v0}, Lher/mod/ModBadges;->parseRemoteJsonIntoMap(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 782
    const-string v2, "badge_remote_json"

    invoke-static {p0, v2, v0}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 783
    const-string v0, "badge_remote_ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {p0, v0, v2, v3}, Lher/mod/ModPrefs;->putLong(Landroid/content/Context;Ljava/lang/String;J)V

    .line 784
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 789
    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_2

    .line 787
    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 789
    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 791
    :cond_2
    :goto_2
    return-void
.end method

.method private static loadPeersLocked(Landroid/content/Context;)V
    .locals 20

    .line 142
    move-object/from16 v1, p0

    const-string v0, "badge_peers_hermax"

    const-string v2, ""

    invoke-static {v1, v0, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 143
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    if-nez v3, :cond_1

    .line 144
    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v7, v3

    move v8, v6

    :goto_0
    if-ge v8, v7, :cond_1

    aget-object v0, v3, v8

    .line 146
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    .line 147
    cmp-long v0, v9, v4

    if-lez v0, :cond_0

    .line 148
    sget-object v0, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    new-instance v15, Lher/mod/ModBadges$PeerMeta;

    const-string v14, ""

    const-string v16, ""

    const-wide/16 v17, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x1

    const/16 v13, 0xf

    move-object v10, v15

    move-object v4, v15

    move-object/from16 v15, v16

    move-wide/from16 v16, v17

    invoke-direct/range {v10 .. v17}, Lher/mod/ModBadges$PeerMeta;-><init>(IIILjava/lang/String;Ljava/lang/String;J)V

    invoke-virtual {v0, v9, v4}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 150
    :catchall_0
    move-exception v0

    :cond_0
    :goto_1
    nop

    .line 144
    add-int/lit8 v8, v8, 0x1

    const-wide/16 v4, 0x0

    goto :goto_0

    .line 153
    :cond_1
    const-string v0, "peer_meta_v2"

    invoke-static {v1, v0, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 155
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v3, v6

    :goto_2
    if-ge v3, v2, :cond_5

    aget-object v0, v1, v3

    .line 156
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    const-wide/16 v18, 0x0

    goto :goto_4

    .line 157
    :cond_2
    const-string v4, "\\|"

    const/4 v5, -0x1

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 158
    array-length v4, v0

    const/4 v5, 0x7

    if-ge v4, v5, :cond_3

    const-wide/16 v18, 0x0

    goto :goto_4

    .line 160
    :cond_3
    :try_start_1
    aget-object v4, v0, v6

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    .line 161
    const/4 v4, 0x1

    aget-object v9, v0, v4

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    and-int/2addr v5, v9

    .line 162
    const/4 v9, 0x2

    aget-object v9, v0, v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    .line 163
    const/4 v9, 0x3

    aget-object v9, v0, v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    .line 164
    const/4 v9, 0x4

    aget-object v9, v0, v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v16

    .line 165
    const/4 v9, 0x5

    aget-object v9, v0, v9

    invoke-static {v9}, Lher/mod/ModBadges;->decodeB64Utf8(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 166
    const/4 v9, 0x6

    aget-object v0, v0, v9

    invoke-static {v0}, Lher/mod/ModBadges;->decodeB64Utf8(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 167
    const-wide/16 v18, 0x0

    cmp-long v0, v7, v18

    if-lez v0, :cond_4

    .line 168
    :try_start_2
    sget-object v0, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    new-instance v8, Lher/mod/ModBadges$PeerMeta;

    or-int/lit8 v11, v5, 0x1

    move-object v10, v8

    invoke-direct/range {v10 .. v17}, Lher/mod/ModBadges$PeerMeta;-><init>(IIILjava/lang/String;Ljava/lang/String;J)V

    invoke-virtual {v0, v7, v8}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    .line 170
    :catchall_1
    move-exception v0

    goto :goto_3

    :catchall_2
    move-exception v0

    const-wide/16 v18, 0x0

    :cond_4
    :goto_3
    nop

    .line 155
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2

    .line 173
    :cond_5
    return-void
.end method

.method public static markPeerHasHerMax(Landroid/content/Context;J)V
    .locals 9

    .line 368
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    return-void

    .line 369
    :cond_0
    invoke-static {p0}, Lher/mod/ModBadges;->ensureLoaded(Landroid/content/Context;)V

    .line 370
    sget-object v0, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lher/mod/ModBadges$PeerMeta;

    .line 371
    if-nez v0, :cond_1

    .line 372
    sget-object v0, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    new-instance p2, Lher/mod/ModBadges$PeerMeta;

    const-string v6, ""

    const-wide/16 v7, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/16 v4, 0xf

    const-string v5, ""

    move-object v1, p2

    invoke-direct/range {v1 .. v8}, Lher/mod/ModBadges$PeerMeta;-><init>(IIILjava/lang/String;Ljava/lang/String;J)V

    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 373
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 374
    invoke-static {p0}, Lher/mod/ModBadges;->persistPeers(Landroid/content/Context;)V

    goto :goto_0

    .line 375
    :cond_1
    iget p1, v0, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    and-int/lit8 p1, p1, 0x1

    if-nez p1, :cond_2

    .line 376
    iget p1, v0, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    or-int/lit8 p1, p1, 0x1

    iput p1, v0, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    .line 377
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 378
    invoke-static {p0}, Lher/mod/ModBadges;->persistPeers(Landroid/content/Context;)V

    .line 380
    :cond_2
    :goto_0
    return-void
.end method

.method private static maybeSyncOfficialAsync(Landroid/content/Context;)V
    .locals 4

    .line 763
    sget-boolean v0, Lher/mod/ModBadges;->syncStarted:Z

    if-nez v0, :cond_2

    if-eqz p0, :cond_2

    const-string v0, "https://hermax-dihz.vercel.app/badges.json"

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 764
    :cond_0
    const-string v0, "badge_remote_ts"

    const-wide/16 v1, 0x0

    invoke-static {p0, v0, v1, v2}, Lher/mod/ModPrefs;->getLong(Landroid/content/Context;Ljava/lang/String;J)J

    move-result-wide v0

    .line 765
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/32 v0, 0x1499700

    cmp-long v0, v2, v0

    if-gez v0, :cond_1

    return-void

    .line 766
    :cond_1
    const/4 v0, 0x1

    sput-boolean v0, Lher/mod/ModBadges;->syncStarted:Z

    .line 767
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lher/mod/ModBadges$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lher/mod/ModBadges$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    const-string p0, "HerMaxOfficialBadges"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 792
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 793
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 794
    return-void

    .line 763
    :cond_2
    :goto_0
    return-void
.end method

.method private static parseAndStripAllV2Packets(Landroid/content/Context;JJLjava/lang/String;)Ljava/lang/String;
    .locals 12

    .line 472
    move-object/from16 v7, p5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v0

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 473
    nop

    .line 474
    const-string v9, "\u200b\u2060\u200c\u2063\u2060"

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    const/4 v0, 0x0

    .line 475
    :goto_0
    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 476
    invoke-virtual {v7, v9, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    .line 477
    if-gez v1, :cond_0

    .line 478
    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v8, v7, v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 479
    goto :goto_3

    .line 481
    :cond_0
    invoke-virtual {v8, v7, v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 482
    add-int v11, v1, v10

    .line 483
    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-object/from16 v5, p5

    move v6, v11

    invoke-static/range {v0 .. v6}, Lher/mod/ModBadges;->tryDecodeV2At(Landroid/content/Context;JJLjava/lang/String;I)I

    move-result v0

    .line 484
    if-lez v0, :cond_1

    .line 485
    add-int/2addr v11, v0

    move v0, v11

    goto :goto_2

    .line 488
    :cond_1
    nop

    .line 489
    :goto_1
    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v11, v0, :cond_2

    invoke-virtual {v7, v11}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lher/mod/ModBadges;->zwVal(C)I

    move-result v0

    if-ltz v0, :cond_2

    .line 490
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 492
    :cond_2
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_3

    invoke-static {p0, p1, p2}, Lher/mod/ModBadges;->markPeerHasHerMax(Landroid/content/Context;J)V

    .line 493
    :cond_3
    move v0, v11

    .line 495
    :goto_2
    goto :goto_0

    .line 496
    :cond_4
    :goto_3
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static parseRemoteJsonIntoMap(Ljava/lang/String;)Z
    .locals 8

    .line 797
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 798
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 799
    const-string v2, "\"(\\d+)\"\\s*:\\s*(\\d+)"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 800
    invoke-virtual {v2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 801
    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    const/4 v3, 0x7

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    .line 803
    :try_start_0
    invoke-virtual {p0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 804
    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    and-int/2addr v2, v3

    .line 805
    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-lez v3, :cond_1

    if-eqz v2, :cond_1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 806
    :catchall_0
    move-exception v2

    :cond_1
    :goto_1
    goto :goto_0

    .line 808
    :cond_2
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3

    return v0

    .line 809
    :cond_3
    sget-object p0, Lher/mod/ModBadges;->OFFICIAL_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->putAll(Ljava/util/Map;)V

    .line 810
    sget-object p0, Lher/mod/ModBadges;->OFFICIAL_BADGES:Ljava/util/concurrent/ConcurrentHashMap;

    const-wide/32 v0, 0x7c638e2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 811
    return v4

    .line 797
    :cond_4
    :goto_2
    return v0
.end method

.method public static persistPeers(Landroid/content/Context;)V
    .locals 11

    .line 176
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 177
    if-nez p0, :cond_0

    return-void

    .line 179
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 180
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 181
    nop

    .line 182
    sget-object v2, Lher/mod/ModBadges;->PEER_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 183
    add-int/lit8 v6, v4, 0x1

    const/16 v7, 0xf0

    if-lt v4, v7, :cond_1

    goto/16 :goto_2

    .line 184
    :cond_1
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    .line 185
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lher/mod/ModBadges$PeerMeta;

    .line 186
    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-lez v7, :cond_5

    if-nez v5, :cond_2

    goto :goto_1

    .line 187
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_3

    const/16 v7, 0x2c

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 188
    :cond_3
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 190
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_4

    const/16 v7, 0xa

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 191
    :cond_4
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v7, 0x7c

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v8, v5, Lher/mod/ModBadges$PeerMeta;->badgeMask:I

    and-int/lit8 v8, v8, 0x7

    .line 192
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v8, v5, Lher/mod/ModBadges$PeerMeta;->frameStyle:I

    .line 193
    const/4 v9, 0x5

    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v8, v5, Lher/mod/ModBadges$PeerMeta;->musicIcon:I

    .line 194
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v8, v5, Lher/mod/ModBadges$PeerMeta;->updatedAtMs:J

    .line 195
    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v8, v5, Lher/mod/ModBadges$PeerMeta;->musicTitle:Ljava/lang/String;

    .line 196
    invoke-static {v8}, Lher/mod/ModBadges;->encodeB64Utf8(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v5, Lher/mod/ModBadges$PeerMeta;->musicArtist:Ljava/lang/String;

    .line 197
    invoke-static {v5}, Lher/mod/ModBadges;->encodeB64Utf8(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    nop

    .line 182
    :cond_5
    :goto_1
    move v4, v6

    goto/16 :goto_0

    .line 199
    :cond_6
    :goto_2
    invoke-static {p0}, Lher/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v2, "peer_meta_v2"

    .line 200
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "badge_peers_hermax"

    .line 201
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 202
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    .line 203
    :catchall_0
    move-exception p0

    :goto_3
    nop

    .line 204
    return-void
.end method

.method private static readZwByte(Ljava/lang/String;I)I
    .locals 3

    .line 730
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lher/mod/ModBadges;->zwVal(C)I

    move-result v0

    .line 731
    add-int/lit8 v1, p1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lher/mod/ModBadges;->zwVal(C)I

    move-result v1

    .line 732
    add-int/lit8 v2, p1, 0x2

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lher/mod/ModBadges;->zwVal(C)I

    move-result v2

    .line 733
    add-int/lit8 p1, p1, 0x3

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Lher/mod/ModBadges;->zwVal(C)I

    move-result p0

    .line 734
    or-int p1, v0, v1

    or-int/2addr p1, v2

    or-int/2addr p1, p0

    if-gez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 735
    :cond_0
    shl-int/lit8 p1, v0, 0x6

    shl-int/lit8 v0, v1, 0x4

    or-int/2addr p1, v0

    shl-int/lit8 v0, v2, 0x2

    or-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static redeemToken(Landroid/content/Context;Ljava/lang/String;)I
    .locals 11

    .line 312
    const-string v0, "badge_tokens"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return v1

    .line 313
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    .line 314
    const-string v2, "-"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 315
    array-length v4, v3

    const/4 v5, 0x4

    if-ne v4, v5, :cond_9

    const-string v4, "HMX1"

    aget-object v5, v3, v1

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto/16 :goto_4

    .line 317
    :cond_1
    const/4 v4, 0x1

    :try_start_0
    aget-object v4, v3, v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 318
    const/4 v6, 0x2

    aget-object v6, v3, v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    and-int/lit8 v6, v6, 0x7

    .line 319
    const/4 v7, 0x3

    aget-object v3, v3, v7

    .line 320
    const-wide/16 v7, 0x0

    cmp-long v9, v4, v7

    if-lez v9, :cond_8

    if-eqz v6, :cond_8

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0x10

    if-eq v9, v10, :cond_2

    goto :goto_3

    .line 322
    :cond_2
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "HMX1-"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lher/mod/ModBadges;->signPayloadHmac16(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 323
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    return v1

    .line 325
    :cond_3
    invoke-static {p0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v2

    .line 326
    cmp-long v7, v2, v7

    if-lez v7, :cond_7

    cmp-long v2, v4, v2

    if-eqz v2, :cond_4

    goto :goto_2

    .line 330
    :cond_4
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 331
    const-string v2, ""

    invoke-static {p0, v0, v2}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 332
    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 333
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    :goto_0
    goto :goto_1

    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 334
    :goto_1
    invoke-static {p0, v0, p1}, Lher/mod/ModPrefs;->putStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    :cond_6
    sput-boolean v1, Lher/mod/ModBadges;->tokensLoaded:Z

    .line 337
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 338
    invoke-static {p0}, Lher/mod/ModBadges;->ensureLoaded(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 339
    return v6

    .line 327
    :cond_7
    :goto_2
    const/4 p0, -0x1

    return p0

    .line 320
    :cond_8
    :goto_3
    return v1

    .line 340
    :catchall_0
    move-exception p0

    .line 341
    return v1

    .line 315
    :cond_9
    :goto_4
    return v1
.end method

.method private static resolveVerifiableSelfMask(Landroid/content/Context;JI)I
    .locals 11

    .line 669
    const-wide/32 v0, 0x7c638e2

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    return p3

    .line 670
    :cond_0
    const-string v0, "badge_tokens"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lher/mod/ModPrefs;->getStr(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 671
    const/4 v0, 0x0

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_3

    .line 672
    :cond_1
    nop

    .line 673
    const-string v1, "[\\r\\n,;]+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    move v2, v0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_6

    aget-object v4, p0, v2

    .line 674
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    .line 675
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_2

    .line 676
    :cond_2
    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 677
    array-length v6, v4

    const/4 v7, 0x4

    if-ne v6, v7, :cond_5

    const-string v6, "HMX1"

    aget-object v7, v4, v0

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    goto :goto_2

    .line 679
    :cond_3
    const/4 v6, 0x1

    :try_start_0
    aget-object v6, v4, v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    .line 680
    const/4 v8, 0x2

    aget-object v8, v4, v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    and-int/lit8 v8, v8, 0x7

    .line 681
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "HMX1-"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lher/mod/ModBadges;->signPayloadHmac16(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 682
    cmp-long v6, v6, p1

    if-nez v6, :cond_4

    const/4 v6, 0x3

    aget-object v4, v4, v6

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 683
    and-int v4, v8, p3

    invoke-static {v4}, Ljava/lang/Integer;->bitCount(I)I

    move-result v4

    and-int v5, v3, p3

    invoke-static {v5}, Ljava/lang/Integer;->bitCount(I)I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lt v4, v5, :cond_4

    .line 684
    move v3, v8

    .line 687
    :cond_4
    :goto_1
    goto :goto_2

    :catchall_0
    move-exception v4

    goto :goto_1

    .line 673
    :cond_5
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 689
    :cond_6
    return v3

    .line 671
    :cond_7
    :goto_3
    return v0
.end method

.method public static setSelfUserId(J)V
    .locals 2

    .line 103
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_0

    sget-wide v0, Lher/mod/ModBadges;->cachedSelfUserId:J

    cmp-long v0, p0, v0

    if-eqz v0, :cond_0

    .line 104
    sput-wide p0, Lher/mod/ModBadges;->cachedSelfUserId:J

    .line 105
    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    const-string v1, "my_user_id"

    invoke-static {v0, v1, p0, p1}, Lher/mod/ModPrefs;->putLong(Landroid/content/Context;Ljava/lang/String;J)V

    .line 106
    const/4 p0, 0x0

    sput-boolean p0, Lher/mod/ModBadges;->tokensLoaded:Z

    .line 107
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 109
    :cond_0
    return-void
.end method

.method public static signPayloadHmac16(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 292
    invoke-static {p0}, Lher/mod/ModBadges;->computeHmac8(Ljava/lang/String;)[B

    move-result-object p0

    .line 293
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 294
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 295
    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x8

    if-ge v2, v3, :cond_2

    .line 296
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    .line 297
    if-ge v3, v1, :cond_1

    const/16 v4, 0x30

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 298
    :cond_1
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 300
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static tryDecodeV2At(Landroid/content/Context;JJLjava/lang/String;I)I
    .locals 21

    .line 500
    move-wide/from16 v1, p1

    move-object/from16 v0, p5

    add-int/lit8 v3, p6, 0x8

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, -0x1

    if-le v3, v4, :cond_0

    return v5

    .line 501
    :cond_0
    invoke-static/range {p5 .. p6}, Lher/mod/ModBadges;->readZwByte(Ljava/lang/String;I)I

    move-result v4

    .line 502
    add-int/lit8 v6, p6, 0x4

    invoke-static {v0, v6}, Lher/mod/ModBadges;->readZwByte(Ljava/lang/String;I)I

    move-result v6

    .line 503
    if-ltz v4, :cond_1e

    if-gez v6, :cond_1

    move v0, v5

    goto/16 :goto_b

    .line 504
    :cond_1
    and-int/lit16 v7, v4, 0xf0

    const/16 v8, 0x20

    if-eq v7, v8, :cond_2

    return v5

    .line 506
    :cond_2
    const/4 v7, 0x1

    and-int/2addr v4, v7

    if-eqz v4, :cond_3

    move v4, v7

    goto :goto_0

    :cond_3
    const/4 v4, 0x0

    .line 507
    :goto_0
    and-int/lit8 v10, v6, 0xf

    .line 508
    const/4 v11, 0x5

    if-le v10, v11, :cond_4

    move v10, v7

    .line 509
    :cond_4
    ushr-int/lit8 v6, v6, 0x4

    and-int/lit8 v7, v6, 0xf

    .line 511
    nop

    .line 512
    nop

    .line 513
    nop

    .line 514
    if-eqz v4, :cond_9

    .line 515
    add-int/lit8 v6, v3, 0x24

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v11

    if-le v6, v11, :cond_5

    return v5

    .line 516
    :cond_5
    invoke-static {v0, v3}, Lher/mod/ModBadges;->readZwByte(Ljava/lang/String;I)I

    move-result v6

    .line 517
    if-gez v6, :cond_6

    return v5

    .line 518
    :cond_6
    add-int/lit8 v3, v3, 0x4

    .line 519
    const/16 v11, 0x8

    new-array v12, v11, [B

    .line 520
    const/4 v13, 0x0

    :goto_1
    if-ge v13, v11, :cond_8

    .line 521
    mul-int/lit8 v14, v13, 0x4

    add-int/2addr v14, v3

    invoke-static {v0, v14}, Lher/mod/ModBadges;->readZwByte(Ljava/lang/String;I)I

    move-result v14

    .line 522
    if-gez v14, :cond_7

    return v5

    .line 523
    :cond_7
    int-to-byte v14, v14

    aput-byte v14, v12, v13

    .line 520
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 525
    :cond_8
    add-int/2addr v3, v8

    goto :goto_2

    .line 514
    :cond_9
    const/4 v12, 0x0

    const/4 v6, 0x0

    .line 528
    :goto_2
    add-int/lit8 v8, v3, 0x4

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v11

    if-le v8, v11, :cond_a

    return v5

    .line 529
    :cond_a
    invoke-static {v0, v3}, Lher/mod/ModBadges;->readZwByte(Ljava/lang/String;I)I

    move-result v3

    .line 530
    if-ltz v3, :cond_1d

    const/16 v11, 0x30

    if-le v3, v11, :cond_b

    move v0, v5

    goto/16 :goto_a

    .line 531
    :cond_b
    nop

    .line 532
    mul-int/lit8 v11, v3, 0x4

    add-int/2addr v11, v8

    add-int/lit8 v13, v11, 0x4

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v14

    if-le v13, v14, :cond_c

    return v5

    .line 533
    :cond_c
    new-array v14, v3, [B

    .line 534
    const/4 v15, 0x0

    :goto_3
    if-ge v15, v3, :cond_e

    .line 535
    mul-int/lit8 v16, v15, 0x4

    add-int v9, v8, v16

    invoke-static {v0, v9}, Lher/mod/ModBadges;->readZwByte(Ljava/lang/String;I)I

    move-result v9

    .line 536
    if-gez v9, :cond_d

    return v5

    .line 537
    :cond_d
    int-to-byte v9, v9

    aput-byte v9, v14, v15

    .line 534
    add-int/lit8 v15, v15, 0x1

    goto :goto_3

    .line 539
    :cond_e
    nop

    .line 541
    invoke-static {v0, v11}, Lher/mod/ModBadges;->readZwByte(Ljava/lang/String;I)I

    move-result v8

    .line 542
    if-ltz v8, :cond_1c

    const/16 v9, 0x28

    if-le v8, v9, :cond_f

    goto/16 :goto_9

    .line 543
    :cond_f
    nop

    .line 544
    mul-int/lit8 v9, v8, 0x4

    add-int/2addr v9, v13

    add-int/lit8 v11, v9, 0x4

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v15

    if-le v11, v15, :cond_10

    return v5

    .line 545
    :cond_10
    new-array v15, v8, [B

    .line 546
    const/4 v5, 0x0

    :goto_4
    if-ge v5, v8, :cond_12

    .line 547
    mul-int/lit8 v17, v5, 0x4

    move/from16 v18, v11

    add-int v11, v13, v17

    invoke-static {v0, v11}, Lher/mod/ModBadges;->readZwByte(Ljava/lang/String;I)I

    move-result v11

    .line 548
    if-gez v11, :cond_11

    const/4 v0, -0x1

    return v0

    .line 549
    :cond_11
    int-to-byte v11, v11

    aput-byte v11, v15, v5

    .line 546
    add-int/lit8 v5, v5, 0x1

    move/from16 v11, v18

    goto :goto_4

    .line 551
    :cond_12
    move/from16 v18, v11

    .line 553
    invoke-static {v0, v9}, Lher/mod/ModBadges;->readZwByte(Ljava/lang/String;I)I

    move-result v5

    .line 554
    if-gez v5, :cond_13

    const/4 v0, -0x1

    return v0

    .line 555
    :cond_13
    sub-int v9, v9, p6

    div-int/lit8 v9, v9, 0x4

    .line 556
    nop

    .line 557
    const/4 v11, 0x0

    const/4 v13, 0x0

    :goto_5
    if-ge v11, v9, :cond_14

    .line 558
    mul-int/lit8 v17, v11, 0x4

    move/from16 v19, v9

    add-int v9, p6, v17

    invoke-static {v0, v9}, Lher/mod/ModBadges;->readZwByte(Ljava/lang/String;I)I

    move-result v9

    invoke-static {v13, v9}, Lher/mod/ModBadges;->crc8Step(II)I

    move-result v13

    .line 557
    add-int/lit8 v11, v11, 0x1

    move/from16 v9, v19

    goto :goto_5

    .line 560
    :cond_14
    and-int/lit16 v0, v13, 0xff

    if-eq v0, v5, :cond_15

    const/4 v0, -0x1

    return v0

    .line 562
    :cond_15
    nop

    .line 564
    const-wide/16 v19, 0x0

    cmp-long v0, v1, v19

    if-lez v0, :cond_1b

    .line 565
    nop

    .line 566
    if-eqz v4, :cond_18

    if-eqz v12, :cond_18

    if-eqz v6, :cond_18

    .line 567
    and-int/lit8 v0, v6, 0x6

    .line 568
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HMX1-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, "-"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lher/mod/ModBadges;->computeHmac8(Ljava/lang/String;)[B

    move-result-object v4

    .line 569
    if-nez v4, :cond_16

    if-eq v0, v6, :cond_16

    .line 570
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lher/mod/ModBadges;->computeHmac8(Ljava/lang/String;)[B

    move-result-object v4

    .line 572
    :cond_16
    if-eqz v4, :cond_17

    invoke-static {v4, v12}, Lher/mod/ModBadges;->ctEquals([B[B)Z

    move-result v4

    if-eqz v4, :cond_17

    .line 573
    goto :goto_6

    .line 576
    :cond_17
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lher/mod/ModBadges;->computeHmac8(Ljava/lang/String;)[B

    move-result-object v4

    .line 577
    if-eqz v4, :cond_18

    invoke-static {v4, v12}, Lher/mod/ModBadges;->ctEquals([B[B)Z

    move-result v4

    if-eqz v4, :cond_18

    .line 578
    nop

    .line 582
    :goto_6
    move v5, v0

    goto :goto_7

    :cond_18
    const/4 v5, 0x0

    :goto_7
    const-string v0, ""

    if-lez v3, :cond_19

    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v14, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v9, v3

    goto :goto_8

    :cond_19
    move-object v9, v0

    .line 583
    :goto_8
    if-lez v8, :cond_1a

    new-instance v0, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v15, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    :cond_1a
    move-object v11, v0

    .line 584
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move v6, v10

    move-object v8, v9

    move-object v9, v11

    invoke-static/range {v0 .. v9}, Lher/mod/ModBadges;->applyDecodedPeer(Landroid/content/Context;JJIIILjava/lang/String;Ljava/lang/String;)V

    .line 587
    :cond_1b
    sub-int v11, v18, p6

    return v11

    .line 542
    :cond_1c
    :goto_9
    const/4 v0, -0x1

    return v0

    .line 530
    :cond_1d
    move v0, v5

    :goto_a
    return v0

    .line 503
    :cond_1e
    move v0, v5

    :goto_b
    return v0
.end method

.method private static zwVal(C)I
    .locals 0

    .line 739
    sparse-switch p0, :sswitch_data_0

    .line 744
    const/4 p0, -0x1

    return p0

    .line 743
    :sswitch_0
    const/4 p0, 0x3

    return p0

    .line 742
    :sswitch_1
    const/4 p0, 0x2

    return p0

    .line 741
    :sswitch_2
    const/4 p0, 0x1

    return p0

    .line 740
    :sswitch_3
    const/4 p0, 0x0

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x200b -> :sswitch_3
        0x200c -> :sswitch_2
        0x2060 -> :sswitch_1
        0x2063 -> :sswitch_0
    .end sparse-switch
.end method
