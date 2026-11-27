.class public final synthetic Lher/mod/ModTheme$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/ConcurrentHashMap;

.field public final synthetic f$1:Ljava/lang/Object;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/Object;

.field public final synthetic f$4:Z

.field public final synthetic f$5:Ljava/util/IdentityHashMap;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/ConcurrentHashMap;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;ZLjava/util/IdentityHashMap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lher/mod/ModTheme$$ExternalSyntheticLambda0;->f$0:Ljava/util/concurrent/ConcurrentHashMap;

    iput-object p2, p0, Lher/mod/ModTheme$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    iput-object p3, p0, Lher/mod/ModTheme$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lher/mod/ModTheme$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    iput-boolean p5, p0, Lher/mod/ModTheme$$ExternalSyntheticLambda0;->f$4:Z

    iput-object p6, p0, Lher/mod/ModTheme$$ExternalSyntheticLambda0;->f$5:Ljava/util/IdentityHashMap;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 0
    iget-object v0, p0, Lher/mod/ModTheme$$ExternalSyntheticLambda0;->f$0:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p0, Lher/mod/ModTheme$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    iget-object v2, p0, Lher/mod/ModTheme$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lher/mod/ModTheme$$ExternalSyntheticLambda0;->f$3:Ljava/lang/Object;

    iget-boolean v4, p0, Lher/mod/ModTheme$$ExternalSyntheticLambda0;->f$4:Z

    iget-object v5, p0, Lher/mod/ModTheme$$ExternalSyntheticLambda0;->f$5:Ljava/util/IdentityHashMap;

    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    invoke-static/range {v0 .. v8}, Lher/mod/ModTheme;->lambda$transformTheme$0(Ljava/util/concurrent/ConcurrentHashMap;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;ZLjava/util/IdentityHashMap;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
