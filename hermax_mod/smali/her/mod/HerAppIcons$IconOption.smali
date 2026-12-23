.class public final Lher/mod/HerAppIcons$IconOption;
.super Ljava/lang/Object;
.source "HerAppIcons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerAppIcons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IconOption"
.end annotation


# instance fields
.field public final aliasName:Ljava/lang/String;

.field public final bg:I

.field public final fg:I

.field public final key:Ljava/lang/String;

.field public final label:Ljava/lang/String;

.field public final vipOnly:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/HerAppIcons$IconOption;->key:Ljava/lang/String;

    iput-object p2, p0, Lher/mod/HerAppIcons$IconOption;->label:Ljava/lang/String;

    iput-object p3, p0, Lher/mod/HerAppIcons$IconOption;->aliasName:Ljava/lang/String;

    iput p4, p0, Lher/mod/HerAppIcons$IconOption;->bg:I

    iput p5, p0, Lher/mod/HerAppIcons$IconOption;->fg:I

    iput-boolean p6, p0, Lher/mod/HerAppIcons$IconOption;->vipOnly:Z

    return-void
.end method
