.class Lher/mod/ModFrames$1;
.super Ljava/lang/ThreadLocal;
.source "ModFrames.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModFrames;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ThreadLocal<",
        "Landroid/graphics/Paint;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method protected initialValue()Landroid/graphics/Paint;
    .locals 2

    .line 69
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    return-object v0
.end method

.method protected bridge synthetic initialValue()Ljava/lang/Object;
    .locals 1

    .line 66
    invoke-virtual {p0}, Lher/mod/ModFrames$1;->initialValue()Landroid/graphics/Paint;

    move-result-object v0

    return-object v0
.end method
