.class final Lher/mod/ModGlass$BubbleShaderCache;
.super Ljava/lang/Object;
.source "ModGlass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModGlass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BubbleShaderCache"
.end annotation


# instance fields
.field cfgVer:I

.field fillShader:Landroid/graphics/Shader;

.field h:I

.field outgoing:Z

.field rimShader:Landroid/graphics/Shader;

.field style:I

.field w:I


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lher/mod/ModGlass-IA;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/ModGlass$BubbleShaderCache;-><init>()V

    return-void
.end method
