.class public final Lher/mod/HerBadgesCatalog$BadgeDef;
.super Ljava/lang/Object;
.source "HerBadgesCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerBadgesCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BadgeDef"
.end annotation


# instance fields
.field public final bg:I

.field public final bgEnd:I

.field public final category:Ljava/lang/String;

.field public final descRu:Ljava/lang/String;

.field public final fg:I

.field public final fgSpec:Ljava/lang/String;

.field public final id:Ljava/lang/String;

.field public final nameRu:Ljava/lang/String;

.field public final rimColor:I

.field public final scale512:F

.field public final tier:I

.field public final trans512:F


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V
    .locals 11

    invoke-static {p1, p3}, Lher/mod/HerBadgesCatalog;->-$$Nest$smresolveTier(Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    invoke-direct/range {v0 .. v10}, Lher/mod/HerBadgesCatalog$BadgeDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FFI)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FFI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->id:Ljava/lang/String;

    iput-object p2, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->nameRu:Ljava/lang/String;

    iput-object p3, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->category:Ljava/lang/String;

    iput-object p4, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->descRu:Ljava/lang/String;

    iput p5, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->bg:I

    iput p6, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->fg:I

    iput-object p7, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->fgSpec:Ljava/lang/String;

    iput p8, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->trans512:F

    iput p9, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->scale512:F

    iput p10, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->tier:I

    const p1, -0x419eb852    # -0.22f

    invoke-static {p5, p1}, Lher/mod/HerBadgesCatalog;->-$$Nest$smshiftDepth(IF)I

    move-result p1

    iput p1, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->bgEnd:I

    const p1, 0x3e3851ec    # 0.18f

    invoke-static {p6, p1}, Lher/mod/HerBadgesCatalog;->-$$Nest$smshiftDepth(IF)I

    move-result p1

    iput p1, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->rimColor:I

    return-void
.end method


# virtual methods
.method public tierLabelRu()Ljava/lang/String;
    .locals 1

    iget v0, p0, Lher/mod/HerBadgesCatalog$BadgeDef;->tier:I

    packed-switch v0, :pswitch_data_0

    const-string v0, "\u041a\u043e\u043b\u043b\u0435\u043a\u0446\u0438\u043e\u043d\u043d\u044b\u0439"

    return-object v0

    :pswitch_0
    const-string v0, "\u041c\u0438\u0444\u0438\u0447\u0435\u0441\u043a\u0438\u0439"

    return-object v0

    :pswitch_1
    const-string v0, "\u041e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0439"

    return-object v0

    :pswitch_2
    const-string v0, "\u0420\u0435\u0434\u043a\u0438\u0439"

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
