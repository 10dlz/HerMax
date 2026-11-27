.class public final Lher/mod/ModPrefs$Palette;
.super Ljava/lang/Object;
.source "ModPrefs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModPrefs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Palette"
.end annotation


# instance fields
.field public final accent:I

.field public final accentSoft:I

.field public final bg:I

.field public final dark:Z

.field public final flameBg:I

.field public final flameInk:I

.field public final ink:I

.field public final inkMuted:I

.field public final onAccent:I

.field public final surface:I

.field public final surfaceAlt:I


# direct methods
.method public constructor <init>(ZIIIIIIIIII)V
    .locals 0

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    iput-boolean p1, p0, Lher/mod/ModPrefs$Palette;->dark:Z

    .line 123
    iput p2, p0, Lher/mod/ModPrefs$Palette;->bg:I

    .line 124
    iput p3, p0, Lher/mod/ModPrefs$Palette;->surface:I

    .line 125
    iput p4, p0, Lher/mod/ModPrefs$Palette;->surfaceAlt:I

    .line 126
    iput p5, p0, Lher/mod/ModPrefs$Palette;->accent:I

    .line 127
    iput p6, p0, Lher/mod/ModPrefs$Palette;->accentSoft:I

    .line 128
    iput p7, p0, Lher/mod/ModPrefs$Palette;->onAccent:I

    .line 129
    iput p8, p0, Lher/mod/ModPrefs$Palette;->ink:I

    .line 130
    iput p9, p0, Lher/mod/ModPrefs$Palette;->inkMuted:I

    .line 131
    iput p10, p0, Lher/mod/ModPrefs$Palette;->flameBg:I

    .line 132
    iput p11, p0, Lher/mod/ModPrefs$Palette;->flameInk:I

    .line 133
    return-void
.end method
