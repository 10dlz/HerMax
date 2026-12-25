.class Lher/mod/HerSceneFX$17;
.super Ljava/lang/Object;
.source "HerSceneFX.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerSceneFX;->showGlowSheet(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$miniGlow:Lher/mod/HerSceneFX$ChatGlowView;

.field final synthetic val$theme:Lher/mod/HerTheme;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lher/mod/HerTheme;Lher/mod/HerSceneFX$ChatGlowView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerSceneFX$17;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lher/mod/HerSceneFX$17;->val$theme:Lher/mod/HerTheme;

    iput-object p3, p0, Lher/mod/HerSceneFX$17;->val$miniGlow:Lher/mod/HerSceneFX$ChatGlowView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 10

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v0, p0, Lher/mod/HerSceneFX$17;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lher/mod/HerSceneFX;->getGlowColor(Landroid/content/Context;)I

    move-result v0

    const v1, 0xffffff

    and-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "#%06X"

    invoke-static {p1, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    iget-object v2, p0, Lher/mod/HerSceneFX$17;->val$act:Landroid/app/Activity;

    iget-object v3, p0, Lher/mod/HerSceneFX$17;->val$theme:Lher/mod/HerTheme;

    new-instance v9, Lher/mod/HerSceneFX$17$1;

    invoke-direct {v9, p0}, Lher/mod/HerSceneFX$17$1;-><init>(Lher/mod/HerSceneFX$17;)V

    const-string v4, "\u0421\u0432\u043e\u0439 \u0446\u0432\u0435\u0442 (HEX)"

    const-string v5, "\u041d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 #FF5A7A \u0438\u043b\u0438 #4CE89D"

    const-string v6, "#FFB74D"

    const-string v8, "\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c"

    invoke-static/range {v2 .. v9}, Lher/mod/HerSheet;->showInputSheet(Landroid/content/Context;Lher/mod/HerTheme;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lher/mod/HerSheet$OnTextSubmitListener;)Landroid/app/Dialog;

    return-void
.end method
