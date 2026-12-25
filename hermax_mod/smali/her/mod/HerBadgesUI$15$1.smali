.class Lher/mod/HerBadgesUI$15$1;
.super Ljava/lang/Object;
.source "HerBadgesUI.java"

# interfaces
.implements Lher/mod/HerBadgesV3$InspectCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerBadgesUI$15;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lher/mod/HerBadgesUI$15;


# direct methods
.method constructor <init>(Lher/mod/HerBadgesUI$15;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerBadgesUI$15$1;->this$0:Lher/mod/HerBadgesUI$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lher/mod/HerBadgesV3$CodeInfo;)V
    .locals 3

    iget-object v0, p0, Lher/mod/HerBadgesUI$15$1;->this$0:Lher/mod/HerBadgesUI$15;

    iget-object v0, v0, Lher/mod/HerBadgesUI$15;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lher/mod/HerBadgesUI$15$1;->this$0:Lher/mod/HerBadgesUI$15;

    iget-object v1, v1, Lher/mod/HerBadgesUI$15;->val$previewBox:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lher/mod/HerBadgesUI$15$1;->this$0:Lher/mod/HerBadgesUI$15;

    iget-object v2, v2, Lher/mod/HerBadgesUI$15;->val$theme:Lher/mod/HerTheme;

    invoke-static {v0, v1, v2, p1}, Lher/mod/HerBadgesUI;->-$$Nest$smrenderCodePreview(Landroid/content/Context;Landroid/widget/LinearLayout;Lher/mod/HerTheme;Lher/mod/HerBadgesV3$CodeInfo;)V

    return-void
.end method
