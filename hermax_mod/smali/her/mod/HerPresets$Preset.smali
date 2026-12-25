.class final Lher/mod/HerPresets$Preset;
.super Ljava/lang/Object;
.source "HerPresets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerPresets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Preset"
.end annotation


# instance fields
.field final catAcc:I

.field final catSkin:Ljava/lang/String;

.field final catsOn:Z

.field final desc:Ljava/lang/String;

.field final embersOn:Z

.field final frostOn:Z

.field final garlandAlpha:I

.field final garlandOn:Z

.field final garlandScale:I

.field final garlandStyle:I

.field final glowColor:I

.field final glowHeight:I

.field final glowOn:Z

.field final glowPower:I

.field final name:Ljava/lang/String;

.field final previewAccent:I

.field final previewBg:I

.field final snowOn:Z

.field final wpMode:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIIIIZZZZZIZLjava/lang/String;III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/HerPresets$Preset;->name:Ljava/lang/String;

    iput-object p2, p0, Lher/mod/HerPresets$Preset;->desc:Ljava/lang/String;

    iput p3, p0, Lher/mod/HerPresets$Preset;->previewBg:I

    iput p4, p0, Lher/mod/HerPresets$Preset;->previewAccent:I

    iput p5, p0, Lher/mod/HerPresets$Preset;->garlandStyle:I

    iput p6, p0, Lher/mod/HerPresets$Preset;->glowColor:I

    iput p7, p0, Lher/mod/HerPresets$Preset;->glowPower:I

    iput p8, p0, Lher/mod/HerPresets$Preset;->glowHeight:I

    iput-boolean p9, p0, Lher/mod/HerPresets$Preset;->glowOn:Z

    iput-boolean p10, p0, Lher/mod/HerPresets$Preset;->garlandOn:Z

    iput-boolean p11, p0, Lher/mod/HerPresets$Preset;->snowOn:Z

    iput-boolean p12, p0, Lher/mod/HerPresets$Preset;->embersOn:Z

    iput-boolean p13, p0, Lher/mod/HerPresets$Preset;->frostOn:Z

    iput p14, p0, Lher/mod/HerPresets$Preset;->wpMode:I

    iput-boolean p15, p0, Lher/mod/HerPresets$Preset;->catsOn:Z

    move-object/from16 p1, p16

    iput-object p1, p0, Lher/mod/HerPresets$Preset;->catSkin:Ljava/lang/String;

    move/from16 p1, p17

    iput p1, p0, Lher/mod/HerPresets$Preset;->catAcc:I

    move/from16 p1, p18

    iput p1, p0, Lher/mod/HerPresets$Preset;->garlandScale:I

    move/from16 p1, p19

    iput p1, p0, Lher/mod/HerPresets$Preset;->garlandAlpha:I

    return-void
.end method
