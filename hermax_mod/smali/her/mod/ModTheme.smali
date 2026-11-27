.class public final Lher/mod/ModTheme;
.super Ljava/lang/Object;
.source "ModTheme.java"


# static fields
.field private static final HSV_TMP:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[F>;"
        }
    .end annotation
.end field

.field private static final THEME_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile allocateInstanceMethod:Ljava/lang/reflect/Method;

.field private static volatile unsafeInitDone:Z

.field private static volatile unsafeInstance:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModTheme;->THEME_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 19
    new-instance v0, Lher/mod/ModTheme$1;

    invoke-direct {v0}, Lher/mod/ModTheme$1;-><init>()V

    sput-object v0, Lher/mod/ModTheme;->HSV_TMP:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static deepRecolor(Ljava/lang/Object;Ljava/lang/String;ZLjava/util/IdentityHashMap;I)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/IdentityHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;I)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 123
    if-eqz p0, :cond_d

    const/4 v0, 0x4

    if-le p4, v0, :cond_0

    goto/16 :goto_4

    .line 124
    :cond_0
    instance-of v0, p0, [I

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 125
    check-cast p0, [I

    .line 126
    array-length p3, p0

    new-array p3, p3, [I

    .line 127
    nop

    :goto_0
    array-length p4, p0

    if-ge v1, p4, :cond_1

    .line 128
    aget p4, p0, v1

    invoke-static {p4, p1, p2}, Lher/mod/ModTheme;->recolorArgb(ILjava/lang/String;Z)I

    move-result p4

    aput p4, p3, v1

    .line 127
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 130
    :cond_1
    return-object p3

    .line 132
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 133
    invoke-static {v0}, Lher/mod/ModTheme;->isThemeStructClass(Ljava/lang/Class;)Z

    move-result v2

    if-nez v2, :cond_3

    return-object p0

    .line 135
    :cond_3
    invoke-virtual {p3, p0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 136
    if-eqz v2, :cond_4

    return-object v2

    .line 139
    :cond_4
    :try_start_0
    invoke-static {v0}, Lher/mod/ModTheme;->unsafeAllocate(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    .line 140
    if-nez v2, :cond_5

    return-object p0

    .line 141
    :cond_5
    invoke-virtual {p3, p0, v2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v3, v0

    :goto_1
    if-ge v1, v3, :cond_c

    aget-object v4, v0, v1

    .line 144
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v5

    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_3

    .line 145
    :cond_6
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 146
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    .line 147
    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_7

    .line 148
    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    invoke-static {v5, p1, p2}, Lher/mod/ModTheme;->recolorArgb(ILjava/lang/String;Z)I

    move-result v5

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    goto :goto_3

    .line 149
    :cond_7
    invoke-virtual {v6}, Ljava/lang/Class;->isPrimitive()Z

    move-result v6

    if-eqz v6, :cond_8

    .line 150
    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    .line 152
    :cond_8
    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 153
    if-nez v6, :cond_9

    .line 154
    const/4 v5, 0x0

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    .line 155
    :cond_9
    instance-of v7, v6, [I

    if-nez v7, :cond_b

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-static {v7}, Lher/mod/ModTheme;->isThemeStructClass(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_a

    goto :goto_2

    .line 158
    :cond_a
    invoke-virtual {v4, v2, v6}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    .line 156
    :cond_b
    :goto_2
    add-int/2addr v5, p4

    invoke-static {v6, p1, p2, p3, v5}, Lher/mod/ModTheme;->deepRecolor(Ljava/lang/Object;Ljava/lang/String;ZLjava/util/IdentityHashMap;I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 143
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 162
    :cond_c
    return-object v2

    .line 163
    :catchall_0
    move-exception p1

    .line 164
    return-object p0

    .line 123
    :cond_d
    :goto_4
    return-object p0
.end method

.method private static findLm4dInterface(Ljava/lang/Class;)Ljava/lang/Class;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 87
    invoke-virtual {p0}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 88
    const-string v3, "m4d"

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v3, v3

    const/16 v4, 0x19

    if-lt v3, v4, :cond_0

    goto :goto_1

    .line 87
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 89
    :cond_1
    :goto_1
    return-object v2

    .line 92
    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getBubbleAlpha(I)I
    .locals 2

    .line 281
    :try_start_0
    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    .line 282
    if-nez v0, :cond_0

    return p0

    .line 283
    :cond_0
    invoke-static {v0}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v0

    .line 284
    const/16 v1, 0xff

    if-lt v0, v1, :cond_1

    return p0

    .line 285
    :cond_1
    mul-int/2addr v0, p0

    div-int/2addr v0, v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v1, 0x78

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 286
    :catchall_0
    move-exception v0

    .line 287
    return p0
.end method

.method public static getBubbleMainRadiusPx(F)F
    .locals 2

    .line 260
    :try_start_0
    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    .line 261
    if-nez v0, :cond_0

    return p0

    .line 262
    :cond_0
    invoke-static {v0}, Lher/mod/ModPrefs;->getBubbleRadiusDp(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 263
    :catchall_0
    move-exception v0

    .line 264
    return p0
.end method

.method public static getBubbleSmallRadiusPx(F)F
    .locals 3

    .line 270
    :try_start_0
    sget-object v0, Lher/mod/Boot;->app:Landroid/app/Application;

    .line 271
    if-nez v0, :cond_0

    return p0

    .line 272
    :cond_0
    invoke-static {v0}, Lher/mod/ModPrefs;->getBubbleRadiusDp(Landroid/content/Context;)I

    move-result v1

    .line 273
    int-to-float v1, v1

    const v2, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, v2

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v0, v1}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 274
    :catchall_0
    move-exception v0

    .line 275
    return p0
.end method

.method public static invalidateThemeCache()V
    .locals 1

    .line 32
    sget-object v0, Lher/mod/ModTheme;->THEME_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 33
    return-void
.end method

.method private static isThemeStructClass(Ljava/lang/Class;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .line 113
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {p0}, Ljava/lang/Class;->isEnum()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {p0}, Ljava/lang/Class;->isInterface()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 114
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 115
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object p0

    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p0, v2

    .line 116
    const-string v4, "b1e"

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v0

    .line 115
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 118
    :cond_3
    const/4 p0, 0x1

    return p0

    .line 113
    :cond_4
    :goto_1
    return v0
.end method

.method static synthetic lambda$transformTheme$0(Ljava/util/concurrent/ConcurrentHashMap;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;ZLjava/util/IdentityHashMap;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 58
    const/4 p6, 0x0

    if-eqz p8, :cond_1

    array-length v0, p8

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, p6

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 59
    :goto_1
    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 60
    invoke-virtual {p0, p7}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 61
    if-eqz v2, :cond_3

    if-ne v2, p1, :cond_2

    goto :goto_2

    :cond_2
    move-object v1, v2

    :goto_2
    return-object v1

    .line 62
    :cond_3
    const-string v2, "getName"

    invoke-virtual {p7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 63
    invoke-virtual {p7, p3, p8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "HerMax_"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "_"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 64
    invoke-virtual {p0, p7, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    return-object p1

    .line 68
    :cond_4
    invoke-virtual {p7, p3, p8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    .line 69
    if-nez p3, :cond_6

    .line 70
    if-eqz v0, :cond_5

    invoke-virtual {p0, p7, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    :cond_5
    return-object v1

    .line 73
    :cond_6
    invoke-static {p3, p2, p4, p5, p6}, Lher/mod/ModTheme;->deepRecolor(Ljava/lang/Object;Ljava/lang/String;ZLjava/util/IdentityHashMap;I)Ljava/lang/Object;

    move-result-object p1

    .line 74
    if-eqz v0, :cond_7

    if-eqz p1, :cond_7

    .line 75
    invoke-virtual {p0, p7, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    :cond_7
    return-object p1
.end method

.method public static notifyAppThemeRefresh(Landroid/content/Context;)V
    .locals 5

    .line 238
    :try_start_0
    invoke-static {}, Lher/mod/ModTheme;->invalidateThemeCache()V

    .line 239
    invoke-static {}, Lher/mod/ModCore;->invalidateTitleCache()V

    .line 240
    invoke-static {p0}, Lher/mod/ModPrefs;->ctx(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 241
    const-string v0, "w04"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 242
    const-string v1, "j"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 243
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 244
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "l"

    const-class v4, Landroid/content/Context;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 245
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 246
    const-string v1, "c"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 247
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 249
    const-string v2, "f"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 250
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 251
    if-eqz p0, :cond_0

    if-eqz v1, :cond_0

    .line 252
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "setValue"

    const-class v3, Ljava/lang/Object;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 253
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 255
    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    .line 256
    return-void
.end method

.method public static recolorArgb(ILjava/lang/String;Z)I
    .locals 18

    .line 169
    move/from16 v0, p0

    move-object/from16 v1, p1

    ushr-int/lit8 v2, v0, 0x18

    and-int/lit16 v2, v2, 0xff

    .line 170
    const/4 v3, 0x5

    if-ge v2, v3, :cond_0

    if-eqz v0, :cond_0

    return v0

    .line 171
    :cond_0
    const/4 v3, 0x0

    if-nez v0, :cond_1

    return v3

    .line 173
    :cond_1
    sget-object v4, Lher/mod/ModTheme;->HSV_TMP:Ljava/lang/ThreadLocal;

    invoke-virtual {v4}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    .line 174
    invoke-static {v0, v4}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 175
    aget v5, v4, v3

    .line 176
    const/4 v6, 0x1

    aget v7, v4, v6

    .line 177
    const/4 v8, 0x2

    aget v9, v4, v8

    .line 179
    const-string v10, "mono"

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const v11, 0x3e75c28f    # 0.24f

    if-eqz v10, :cond_5

    .line 180
    const/high16 v0, 0x3e800000    # 0.25f

    cmpl-float v0, v7, v0

    if-lez v0, :cond_2

    const v12, 0x3d23d70a    # 0.04f

    goto :goto_0

    :cond_2
    const v0, 0x3ca3d70a    # 0.02f

    invoke-static {v7, v0}, Ljava/lang/Math;->min(FF)F

    move-result v12

    .line 181
    :goto_0
    nop

    .line 182
    const v0, 0x3ee66666    # 0.45f

    if-eqz p2, :cond_3

    cmpl-float v1, v7, v0

    if-lez v1, :cond_3

    .line 183
    const v0, 0x3f6b851f    # 0.92f

    invoke-static {v0, v9}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3f428f5c    # 0.76f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v9

    goto :goto_1

    .line 184
    :cond_3
    if-nez p2, :cond_4

    cmpl-float v1, v7, v0

    if-lez v1, :cond_4

    .line 185
    const v1, 0x3e0f5c29    # 0.14f

    mul-float/2addr v9, v0

    invoke-static {v1, v9}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v11, v0}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 187
    :cond_4
    :goto_1
    const/high16 v0, 0x43750000    # 245.0f

    aput v0, v4, v3

    .line 188
    aput v12, v4, v6

    .line 189
    aput v9, v4, v8

    .line 190
    invoke-static {v2, v4}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v0

    return v0

    .line 193
    :cond_5
    const-string v10, "ocean"

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const-string v14, "lavender"

    if-eqz v13, :cond_6

    const/high16 v13, 0x434a0000    # 202.0f

    goto :goto_2

    :cond_6
    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_7

    const/high16 v13, 0x43800000    # 256.0f

    goto :goto_2

    :cond_7
    const/high16 v13, 0x43840000    # 264.0f

    .line 194
    :goto_2
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    const v16, 0x3f266666    # 0.65f

    if-eqz v15, :cond_8

    move/from16 v15, v16

    goto :goto_3

    :cond_8
    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_9

    const v15, 0x3ee147ae    # 0.44f

    goto :goto_3

    :cond_9
    const v15, 0x3f1eb852    # 0.62f

    .line 196
    :goto_3
    const v17, 0x3e6147ae    # 0.22f

    cmpl-float v17, v7, v17

    if-ltz v17, :cond_c

    const/high16 v17, 0x41400000    # 12.0f

    cmpg-float v17, v5, v17

    if-ltz v17, :cond_a

    const/high16 v17, 0x43ae0000    # 348.0f

    cmpl-float v17, v5, v17

    if-lez v17, :cond_c

    .line 197
    :cond_a
    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const v0, 0x3ec28f5c    # 0.38f

    goto :goto_4

    :cond_b
    const v0, 0x3f051eb8    # 0.52f

    .line 198
    :goto_4
    aput v5, v4, v3

    .line 199
    invoke-static {v7, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    aput v0, v4, v6

    .line 200
    aput v9, v4, v8

    .line 201
    invoke-static {v2, v4}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v0

    return v0

    .line 204
    :cond_c
    const v5, 0x3e3851ec    # 0.18f

    cmpl-float v5, v7, v5

    const v11, 0x3f75c28f    # 0.96f

    const v12, 0x3ea3d70a    # 0.32f

    if-ltz v5, :cond_e

    .line 205
    aput v13, v4, v3

    .line 206
    const v0, 0x3f47ae14    # 0.78f

    mul-float/2addr v7, v0

    invoke-static {v12, v7}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v15, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    aput v0, v4, v6

    .line 207
    if-eqz p2, :cond_d

    cmpl-float v0, v9, v16

    if-lez v0, :cond_d

    const v0, 0x3d4ccccd    # 0.05f

    add-float/2addr v9, v0

    invoke-static {v11, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    :cond_d
    aput v9, v4, v8

    .line 208
    invoke-static {v2, v4}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v0

    return v0

    .line 211
    :cond_e
    if-eqz p2, :cond_15

    .line 212
    const v0, 0x3da3d70a    # 0.08f

    cmpg-float v0, v9, v0

    if-gez v0, :cond_10

    .line 213
    shl-int/lit8 v0, v2, 0x18

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const v1, 0xe141b

    goto :goto_5

    :cond_f
    const v1, 0x110e19

    :goto_5
    or-int/2addr v0, v1

    return v0

    .line 215
    :cond_10
    const v0, 0x3e8f5c29    # 0.28f

    cmpg-float v0, v9, v0

    if-gez v0, :cond_13

    .line 216
    aput v13, v4, v3

    .line 217
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    move v11, v12

    goto :goto_6

    :cond_11
    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const v11, 0x3e75c28f    # 0.24f

    goto :goto_6

    :cond_12
    const v11, 0x3e99999a    # 0.3f

    :goto_6
    aput v11, v4, v6

    .line 218
    aput v9, v4, v8

    .line 219
    invoke-static {v2, v4}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v0

    return v0

    .line 221
    :cond_13
    aput v13, v4, v3

    .line 222
    const v0, 0x3f666666    # 0.9f

    cmpl-float v0, v9, v0

    if-lez v0, :cond_14

    const v12, 0x3d23d70a    # 0.04f

    goto :goto_7

    :cond_14
    const v12, 0x3dcccccd    # 0.1f

    :goto_7
    aput v12, v4, v6

    .line 223
    aput v9, v4, v8

    .line 224
    invoke-static {v2, v4}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v0

    return v0

    .line 226
    :cond_15
    cmpl-float v1, v9, v11

    if-lez v1, :cond_16

    const v1, 0x3cf5c28f    # 0.03f

    cmpg-float v1, v7, v1

    if-gez v1, :cond_16

    .line 227
    return v0

    .line 229
    :cond_16
    aput v13, v4, v3

    .line 230
    const v0, 0x3f59999a    # 0.85f

    cmpl-float v0, v9, v0

    if-lez v0, :cond_17

    const v0, 0x3d8f5c29    # 0.07f

    goto :goto_8

    :cond_17
    const v0, 0x3df5c28f    # 0.12f

    :goto_8
    aput v0, v4, v6

    .line 231
    aput v9, v4, v8

    .line 232
    invoke-static {v2, v4}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v0

    return v0
.end method

.method public static transformTheme(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    .line 36
    const-string v0, ":"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return-object v1

    .line 38
    :cond_0
    :try_start_0
    invoke-static {v1}, Lher/mod/ModPrefs;->getThemeMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 39
    const-string v2, "default"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 40
    return-object p0

    .line 42
    :cond_1
    invoke-static {v1}, Lher/mod/ModPrefs;->isDarkMode(Landroid/content/Context;)Z

    move-result v7

    .line 43
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    if-eqz v7, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 44
    sget-object v1, Lher/mod/ModTheme;->THEME_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 45
    if-eqz v1, :cond_3

    return-object v1

    .line 47
    :cond_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Lher/mod/ModTheme;->findLm4dInterface(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v1

    .line 48
    if-nez v1, :cond_4

    return-object p0

    .line 50
    :cond_4
    new-instance v8, Ljava/util/IdentityHashMap;

    invoke-direct {v8}, Ljava/util/IdentityHashMap;-><init>()V

    .line 51
    new-instance v3, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 52
    new-instance v4, Ljava/lang/Object;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 54
    nop

    .line 55
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v9

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    new-instance v10, Lher/mod/ModTheme$$ExternalSyntheticLambda0;

    move-object v2, v10

    move-object v6, p0

    invoke-direct/range {v2 .. v8}, Lher/mod/ModTheme$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/ConcurrentHashMap;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;ZLjava/util/IdentityHashMap;)V

    .line 54
    invoke-static {v9, v1, v10}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v1

    .line 79
    sget-object v2, Lher/mod/ModTheme;->THEME_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    return-object v1

    .line 81
    :catchall_0
    move-exception v0

    .line 82
    return-object p0
.end method

.method private static unsafeAllocate(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 96
    sget-boolean v0, Lher/mod/ModTheme;->unsafeInitDone:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 97
    const/4 v0, 0x1

    sput-boolean v0, Lher/mod/ModTheme;->unsafeInitDone:Z

    .line 99
    :try_start_0
    const-string v2, "sun.misc.Unsafe"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 100
    const-string v3, "theUnsafe"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 101
    invoke-virtual {v3, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 102
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lher/mod/ModTheme;->unsafeInstance:Ljava/lang/Object;

    .line 103
    const-string v0, "allocateInstance"

    const-class v3, Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lher/mod/ModTheme;->allocateInstanceMethod:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 104
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 106
    :cond_0
    sget-object v0, Lher/mod/ModTheme;->unsafeInstance:Ljava/lang/Object;

    if-eqz v0, :cond_1

    sget-object v0, Lher/mod/ModTheme;->allocateInstanceMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1

    .line 107
    sget-object v0, Lher/mod/ModTheme;->allocateInstanceMethod:Ljava/lang/reflect/Method;

    sget-object v1, Lher/mod/ModTheme;->unsafeInstance:Ljava/lang/Object;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 109
    :cond_1
    return-object v1
.end method
