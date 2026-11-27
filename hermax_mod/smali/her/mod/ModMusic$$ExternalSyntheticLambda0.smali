.class public final synthetic Lher/mod/ModMusic$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Landroid/view/View;

.field public final synthetic f$4:Lher/mod/ModPrefs$Palette;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Lher/mod/ModPrefs$Palette;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda0;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda0;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda0;->f$3:Landroid/view/View;

    iput-object p5, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda0;->f$4:Lher/mod/ModPrefs$Palette;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda0;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda0;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda0;->f$3:Landroid/view/View;

    iget-object v4, p0, Lher/mod/ModMusic$$ExternalSyntheticLambda0;->f$4:Lher/mod/ModPrefs$Palette;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lher/mod/ModMusic;->lambda$createMusicCard$0(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Lher/mod/ModPrefs$Palette;Landroid/view/View;)V

    return-void
.end method
