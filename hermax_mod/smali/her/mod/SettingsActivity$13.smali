.class Lher/mod/SettingsActivity$13;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/SettingsActivity;->buildHeroCard()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/SettingsActivity;

.field final synthetic val$bid:Ljava/lang/String;

.field final synthetic val$selfId:J


# direct methods
.method constructor <init>(Lher/mod/SettingsActivity;JLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/SettingsActivity$13;->this$0:Lher/mod/SettingsActivity;

    iput-wide p2, p0, Lher/mod/SettingsActivity$13;->val$selfId:J

    iput-object p4, p0, Lher/mod/SettingsActivity$13;->val$bid:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, Lher/mod/SettingsActivity$13;->this$0:Lher/mod/SettingsActivity;

    iget-wide v0, p0, Lher/mod/SettingsActivity$13;->val$selfId:J

    const-string v2, "\u0412\u0430\u0448 \u043f\u0440\u043e\u0444\u0438\u043b\u044c"

    iget-object v3, p0, Lher/mod/SettingsActivity$13;->val$bid:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2, v3}, Lher/mod/HerBadgesUI;->showHolderSheet(Landroid/app/Activity;JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
