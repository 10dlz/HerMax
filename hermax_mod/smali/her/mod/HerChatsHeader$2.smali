.class Lher/mod/HerChatsHeader$2;
.super Ljava/lang/Object;
.source "HerChatsHeader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lher/mod/HerChatsHeader;->attachToChatsWidget(Ljava/lang/Object;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$chatsWidget:Ljava/lang/Object;

.field final synthetic val$rootView:Landroid/view/View;


# direct methods
.method constructor <init>(Ljava/lang/Object;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lher/mod/HerChatsHeader$2;->val$chatsWidget:Ljava/lang/Object;

    iput-object p2, p0, Lher/mod/HerChatsHeader$2;->val$rootView:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lher/mod/HerChatsHeader$2;->val$chatsWidget:Ljava/lang/Object;

    iget-object v1, p0, Lher/mod/HerChatsHeader$2;->val$rootView:Landroid/view/View;

    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v0, v1}, Lher/mod/HerChatsHeader;->-$$Nest$smmountFilterStrip(Ljava/lang/Object;Landroid/view/ViewGroup;)V

    return-void
.end method
