.class public final synthetic Lher/mod/ModMusic$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:Lher/mod/ModPrefs$Palette;

.field public final synthetic f$3:Lher/mod/ModMusic$EqualizerBarsView;

.field public final synthetic f$4:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/view/View;Lher/mod/ModPrefs$Palette;Lher/mod/ModMusic$EqualizerBarsView;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda2;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda2;->f$1:Landroid/view/View;

    iput-object p3, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda2;->f$2:Lher/mod/ModPrefs$Palette;

    iput-object p4, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda2;->f$3:Lher/mod/ModMusic$EqualizerBarsView;

    iput-object p5, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda2;->f$4:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda2;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda2;->f$1:Landroid/view/View;

    iget-object v2, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda2;->f$2:Lher/mod/ModPrefs$Palette;

    iget-object v3, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda2;->f$3:Lher/mod/ModMusic$EqualizerBarsView;

    iget-object v4, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda2;->f$4:Ljava/lang/Runnable;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lher/mod/ModMusic;->lambda$createMusicCard$2(Landroid/content/Context;Landroid/view/View;Lher/mod/ModPrefs$Palette;Lher/mod/ModMusic$EqualizerBarsView;Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method
