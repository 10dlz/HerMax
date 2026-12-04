.class public final Lher/mod/HerAddonsStore$AddonEntry;
.super Ljava/lang/Object;
.source "HerAddonsStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerAddonsStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AddonEntry"
.end annotation


# instance fields
.field public final accentColor:I

.field public final id:Ljava/lang/String;

.field public final kind:Ljava/lang/String;

.field public final payload:Ljava/lang/String;

.field public final subtitle:Ljava/lang/String;

.field public final tag:Ljava/lang/String;

.field public final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/HerAddonsStore$AddonEntry;->id:Ljava/lang/String;

    iput-object p2, p0, Lher/mod/HerAddonsStore$AddonEntry;->kind:Ljava/lang/String;

    iput-object p3, p0, Lher/mod/HerAddonsStore$AddonEntry;->title:Ljava/lang/String;

    iput-object p4, p0, Lher/mod/HerAddonsStore$AddonEntry;->subtitle:Ljava/lang/String;

    iput-object p5, p0, Lher/mod/HerAddonsStore$AddonEntry;->tag:Ljava/lang/String;

    iput p6, p0, Lher/mod/HerAddonsStore$AddonEntry;->accentColor:I

    iput-object p7, p0, Lher/mod/HerAddonsStore$AddonEntry;->payload:Ljava/lang/String;

    return-void
.end method
