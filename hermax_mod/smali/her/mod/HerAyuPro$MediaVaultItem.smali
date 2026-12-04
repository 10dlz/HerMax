.class public final Lher/mod/HerAyuPro$MediaVaultItem;
.super Ljava/lang/Object;
.source "HerAyuPro.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerAyuPro;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "MediaVaultItem"
.end annotation


# instance fields
.field public final chatId:J

.field public final durationMs:J

.field public final key:Ljava/lang/String;

.field public localFilePath:Ljava/lang/String;

.field public final localId:J

.field public final mediaType:I

.field public final serverId:J

.field public final sourceUrl:Ljava/lang/String;

.field public final timeMs:J


# direct methods
.method public constructor <init>(Ljava/lang/String;JJJJILjava/lang/String;Ljava/lang/String;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/HerAyuPro$MediaVaultItem;->key:Ljava/lang/String;

    iput-wide p2, p0, Lher/mod/HerAyuPro$MediaVaultItem;->chatId:J

    iput-wide p4, p0, Lher/mod/HerAyuPro$MediaVaultItem;->localId:J

    iput-wide p6, p0, Lher/mod/HerAyuPro$MediaVaultItem;->serverId:J

    iput-wide p8, p0, Lher/mod/HerAyuPro$MediaVaultItem;->timeMs:J

    iput p10, p0, Lher/mod/HerAyuPro$MediaVaultItem;->mediaType:I

    const-string p1, ""

    if-nez p11, :cond_0

    move-object p11, p1

    :cond_0
    iput-object p11, p0, Lher/mod/HerAyuPro$MediaVaultItem;->localFilePath:Ljava/lang/String;

    if-nez p12, :cond_1

    move-object p12, p1

    :cond_1
    iput-object p12, p0, Lher/mod/HerAyuPro$MediaVaultItem;->sourceUrl:Ljava/lang/String;

    iput-wide p13, p0, Lher/mod/HerAyuPro$MediaVaultItem;->durationMs:J

    return-void
.end method


# virtual methods
.method public mediaLabelRu()Ljava/lang/String;
    .locals 1

    iget v0, p0, Lher/mod/HerAyuPro$MediaVaultItem;->mediaType:I

    packed-switch v0, :pswitch_data_0

    const-string v0, "\u0412\u043b\u043e\u0436\u0435\u043d\u0438\u0435"

    return-object v0

    :pswitch_0
    const-string v0, "\u0412\u0438\u0434\u0435\u043e\u043a\u0440\u0443\u0436\u043e\u043a"

    return-object v0

    :pswitch_1
    const-string v0, "\u0412\u0438\u0434\u0435\u043e\u0437\u0430\u043f\u0438\u0441\u044c"

    return-object v0

    :pswitch_2
    const-string v0, "\u0413\u043e\u043b\u043e\u0441\u043e\u0432\u043e\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435"

    return-object v0

    :pswitch_3
    const-string v0, "\u0424\u043e\u0442\u043e\u0433\u0440\u0430\u0444\u0438\u044f"

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
