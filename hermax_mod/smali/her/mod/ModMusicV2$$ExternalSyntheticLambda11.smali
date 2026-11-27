.class public final synthetic Lher/mod/ModMusicV2$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Landroid/widget/LinearLayout;

.field public final synthetic f$3:Lher/mod/ModPrefs$Palette;

.field public final synthetic f$4:Landroid/app/AlertDialog;

.field public final synthetic f$5:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/LinearLayout;Lher/mod/ModPrefs$Palette;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda11;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda11;->f$2:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda11;->f$3:Lher/mod/ModPrefs$Palette;

    iput-object p5, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda11;->f$4:Landroid/app/AlertDialog;

    iput-object p6, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda11;->f$5:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda11;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda11;->f$2:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda11;->f$3:Lher/mod/ModPrefs$Palette;

    iget-object v4, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda11;->f$4:Landroid/app/AlertDialog;

    iget-object v5, p0, Lher/mod/ModMusicV2$$ExternalSyntheticLambda11;->f$5:Ljava/lang/Runnable;

    invoke-static/range {v0 .. v5}, Lher/mod/ModMusicV2;->lambda$showOnlineSearchDialog$11(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/LinearLayout;Lher/mod/ModPrefs$Palette;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V

    return-void
.end method
