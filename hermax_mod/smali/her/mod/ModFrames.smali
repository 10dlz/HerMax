.class public final Lher/mod/ModFrames;
.super Ljava/lang/Object;
.source "ModFrames.java"


# static fields
.field public static final DRAWABLE_UIDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final SCALLOP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Path;",
            ">;"
        }
    .end annotation
.end field

.field public static final STYLE_DASHED:I = 0x4

.field public static final STYLE_DOUBLE:I = 0x3

.field public static final STYLE_NONE:I = 0x0

.field public static final STYLE_PULSE:I = 0x5

.field public static final STYLE_RING:I = 0x1

.field public static final STYLE_SCALLOP:I = 0x2

.field private static final TAG_BN0_UID:I = 0x7f610021

.field private static final TAG_OVERRIDE_UID:I = 0x7f610022

.field private static final TAG_SQUIRCLE:I = 0x7f610023

.field private static final TL_DASH_EFFECT:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/graphics/DashPathEffect;",
            ">;"
        }
    .end annotation
.end field

.field private static final TL_DASH_LEN:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static final TL_PAINT:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/graphics/Paint;",
            ">;"
        }
    .end annotation
.end field

.field private static final TL_RECT:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private static final WAVE_COS:[F

.field private static final WAVE_RAD:[F

.field private static final WAVE_SIN:[F

.field private static final WAVE_STEPS:I = 0x48

.field private static volatile cachedLy43AvatarField:Ljava/lang/reflect/Field;

.field private static volatile ly43LookupDone:Z


# direct methods
.method static bridge synthetic -$$Nest$smdrawFrameInternal(Landroid/content/Context;Landroid/graphics/Canvas;FFFFIZZ)V
    .locals 0

    invoke-static/range {p0 .. p8}, Lher/mod/ModFrames;->drawFrameInternal(Landroid/content/Context;Landroid/graphics/Canvas;FFFFIZZ)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 9

    .line 47
    const/16 v0, 0x49

    new-array v1, v0, [F

    sput-object v1, Lher/mod/ModFrames;->WAVE_COS:[F

    .line 48
    new-array v1, v0, [F

    sput-object v1, Lher/mod/ModFrames;->WAVE_SIN:[F

    .line 49
    new-array v0, v0, [F

    sput-object v0, Lher/mod/ModFrames;->WAVE_RAD:[F

    .line 52
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x48

    if-gt v0, v1, :cond_0

    .line 53
    const-wide v1, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v3, v0

    mul-double/2addr v3, v1

    const-wide/high16 v1, 0x4052000000000000L    # 72.0

    div-double/2addr v3, v1

    .line 54
    sget-object v1, Lher/mod/ModFrames;->WAVE_RAD:[F

    const-wide/high16 v5, 0x4024000000000000L    # 10.0

    mul-double/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    const-wide v7, 0x3fac28f5c28f5c29L    # 0.055

    mul-double/2addr v5, v7

    const-wide v7, 0x3fedc28f5c28f5c3L    # 0.93

    add-double/2addr v5, v7

    double-to-float v2, v5

    aput v2, v1, v0

    .line 55
    sget-object v1, Lher/mod/ModFrames;->WAVE_COS:[F

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v2, v5

    aput v2, v1, v0

    .line 56
    sget-object v1, Lher/mod/ModFrames;->WAVE_SIN:[F

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    aput v2, v1, v0

    .line 52
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 60
    :cond_0
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 61
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lher/mod/ModFrames;->DRAWABLE_UIDS:Ljava/util/Map;

    .line 62
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lher/mod/ModFrames;->SCALLOP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    .line 66
    new-instance v0, Lher/mod/ModFrames$1;

    invoke-direct {v0}, Lher/mod/ModFrames$1;-><init>()V

    sput-object v0, Lher/mod/ModFrames;->TL_PAINT:Ljava/lang/ThreadLocal;

    .line 72
    new-instance v0, Lher/mod/ModFrames$2;

    invoke-direct {v0}, Lher/mod/ModFrames$2;-><init>()V

    sput-object v0, Lher/mod/ModFrames;->TL_RECT:Ljava/lang/ThreadLocal;

    .line 78
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lher/mod/ModFrames;->TL_DASH_EFFECT:Ljava/lang/ThreadLocal;

    .line 79
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lher/mod/ModFrames;->TL_DASH_LEN:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bindAvatarDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Object;)V
    .locals 5

    .line 154
    if-nez p0, :cond_0

    return-void

    .line 155
    :cond_0
    instance-of v0, p1, Ljava/lang/Long;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    goto :goto_0

    :cond_1
    move-wide v3, v1

    .line 156
    :goto_0
    cmp-long p1, v3, v1

    if-lez p1, :cond_2

    .line 157
    sget-object p1, Lher/mod/ModFrames;->DRAWABLE_UIDS:Ljava/util/Map;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 159
    :cond_2
    sget-object p1, Lher/mod/ModFrames;->DRAWABLE_UIDS:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    :goto_1
    return-void
.end method

.method public static bindAvatarView(Landroid/view/View;Ljava/lang/Object;)V
    .locals 2

    .line 99
    if-nez p0, :cond_0

    return-void

    .line 100
    :cond_0
    nop

    .line 101
    if-eqz p1, :cond_1

    .line 103
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "a"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 104
    goto :goto_0

    :catchall_0
    move-exception p1

    .line 106
    :cond_1
    const-wide/16 v0, 0x0

    :goto_0
    const p1, 0x7f610021

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 107
    invoke-static {p0}, Lher/mod/ModFrames;->detectShapeTag(Landroid/view/View;)V

    .line 108
    return-void
.end method

.method public static bindAvatarViewUid(Landroid/view/View;J)V
    .locals 1

    .line 111
    if-nez p0, :cond_0

    return-void

    .line 112
    :cond_0
    const v0, 0x7f610021

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 113
    invoke-static {p0}, Lher/mod/ModFrames;->detectShapeTag(Landroid/view/View;)V

    .line 114
    return-void
.end method

.method private static detectShapeTag(Landroid/view/View;)V
    .locals 2

    .line 118
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "c"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 119
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 120
    if-eqz v0, :cond_0

    const-string v1, "Squircle"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 121
    :goto_0
    if-eqz v0, :cond_1

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_1
    const v1, 0x7f610023

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 122
    :catchall_0
    move-exception p0

    :goto_2
    nop

    .line 123
    return-void
.end method

.method public static drawAvatarFrame(Landroid/view/View;Landroid/graphics/Canvas;)V
    .locals 10

    .line 178
    if-eqz p0, :cond_a

    if-nez p1, :cond_0

    goto/16 :goto_5

    .line 180
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 181
    if-eqz v0, :cond_8

    invoke-static {v0}, Lher/mod/ModPrefs;->isFramesEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_3

    .line 183
    :cond_1
    invoke-static {p0}, Lher/mod/ModFrames;->resolveViewUid(Landroid/view/View;)J

    move-result-wide v1

    .line 184
    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_2

    return-void

    .line 186
    :cond_2
    invoke-static {v0}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v5

    .line 187
    cmp-long v3, v5, v3

    const/4 v4, 0x1

    const/4 v7, 0x0

    if-lez v3, :cond_3

    cmp-long v3, v1, v5

    if-nez v3, :cond_3

    move v3, v4

    goto :goto_0

    :cond_3
    move v3, v7

    .line 188
    :goto_0
    invoke-static {v0, v1, v2, v3}, Lher/mod/ModBadges;->getPeerFrameStyle(Landroid/content/Context;JZ)I

    move-result v6

    .line 189
    if-gtz v6, :cond_4

    return-void

    .line 191
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 192
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    .line 193
    if-lez v1, :cond_7

    if-gtz v2, :cond_5

    goto :goto_2

    .line 195
    :cond_5
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v5, 0x7f610023

    invoke-virtual {p0, v5}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 196
    const/4 v3, 0x5

    if-ne v6, v3, :cond_6

    invoke-static {v0}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_6

    move v9, v4

    goto :goto_1

    :cond_6
    move v9, v7

    .line 198
    :goto_1
    int-to-float v4, v1

    int-to-float v5, v2

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    move v7, v8

    move v8, v9

    invoke-static/range {v0 .. v8}, Lher/mod/ModFrames;->drawFrameInternal(Landroid/content/Context;Landroid/graphics/Canvas;FFFFIZZ)V

    .line 200
    if-eqz v9, :cond_9

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 201
    const-wide/16 v0, 0x24

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->postInvalidateDelayed(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    .line 193
    :cond_7
    :goto_2
    return-void

    .line 181
    :cond_8
    :goto_3
    return-void

    .line 203
    :catchall_0
    move-exception p0

    :cond_9
    :goto_4
    nop

    .line 204
    return-void

    .line 178
    :cond_a
    :goto_5
    return-void
.end method

.method public static drawDrawableFrame(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V
    .locals 14

    .line 207
    if-eqz p0, :cond_9

    if-nez p1, :cond_0

    goto/16 :goto_5

    .line 209
    :cond_0
    :try_start_0
    sget-object v0, Lher/mod/ModFrames;->DRAWABLE_UIDS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 210
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-gtz v1, :cond_1

    goto :goto_3

    .line 211
    :cond_1
    sget-object v5, Lher/mod/Boot;->app:Landroid/app/Application;

    .line 212
    if-eqz v5, :cond_7

    invoke-static {v5}, Lher/mod/ModPrefs;->isFramesEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_2

    .line 214
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 215
    invoke-static {v5}, Lher/mod/ModBadges;->getSelfUserId(Landroid/content/Context;)J

    move-result-wide v6

    .line 216
    cmp-long v2, v6, v3

    if-lez v2, :cond_3

    cmp-long v2, v0, v6

    if-nez v2, :cond_3

    const/4 v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    .line 217
    :goto_0
    invoke-static {v5, v0, v1, v2}, Lher/mod/ModBadges;->getPeerFrameStyle(Landroid/content/Context;JZ)I

    move-result v11

    .line 218
    if-gtz v11, :cond_4

    return-void

    .line 220
    :cond_4
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    .line 221
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-lez v0, :cond_6

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-gtz v0, :cond_5

    goto :goto_1

    .line 223
    :cond_5
    iget v0, p0, Landroid/graphics/Rect;->left:I

    int-to-float v7, v0

    iget v0, p0, Landroid/graphics/Rect;->top:I

    int-to-float v8, v0

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v9, v0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    int-to-float v10, p0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v6, p1

    invoke-static/range {v5 .. v13}, Lher/mod/ModFrames;->drawFrameInternal(Landroid/content/Context;Landroid/graphics/Canvas;FFFFIZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    .line 221
    :cond_6
    :goto_1
    return-void

    .line 212
    :cond_7
    :goto_2
    return-void

    .line 210
    :cond_8
    :goto_3
    return-void

    .line 224
    :catchall_0
    move-exception p0

    :goto_4
    nop

    .line 225
    return-void

    .line 207
    :cond_9
    :goto_5
    return-void
.end method

.method private static drawFrameInternal(Landroid/content/Context;Landroid/graphics/Canvas;FFFFIZZ)V
    .locals 18

    .line 229
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p6

    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 230
    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v5, p4, v4

    add-float v5, p2, v5

    .line 231
    mul-float v6, p5, v4

    add-float v6, p3, v6

    .line 232
    const v7, 0x3fe66666    # 1.8f

    invoke-static {v0, v7}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v7

    const v8, 0x40866666    # 4.2f

    invoke-static {v0, v8}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v8

    const v9, 0x3d7df3b6    # 0.062f

    mul-float/2addr v9, v3

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 234
    invoke-static/range {p0 .. p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v0

    .line 235
    sget-object v8, Lher/mod/ModFrames;->TL_PAINT:Ljava/lang/ThreadLocal;

    invoke-virtual {v8}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Paint;

    .line 236
    invoke-virtual {v8}, Landroid/graphics/Paint;->reset()V

    .line 237
    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 238
    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 240
    const v9, 0x3f266666    # 0.65f

    const v10, 0x3f933333    # 1.15f

    const v11, 0x3f0ccccd    # 0.55f

    const/high16 v12, 0x40000000    # 2.0f

    if-eqz p7, :cond_2

    .line 241
    sget-object v13, Lher/mod/ModFrames;->TL_RECT:Ljava/lang/ThreadLocal;

    invoke-virtual {v13}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/graphics/RectF;

    .line 242
    mul-float/2addr v11, v7

    .line 243
    mul-float/2addr v4, v3

    sub-float/2addr v5, v4

    add-float/2addr v5, v11

    .line 244
    sub-float/2addr v6, v4

    add-float/2addr v6, v11

    .line 245
    mul-float/2addr v11, v12

    sub-float/2addr v3, v11

    .line 246
    const v4, 0x3eae147b    # 0.34f

    mul-float/2addr v4, v3

    .line 247
    add-float v11, v5, v3

    add-float/2addr v3, v6

    invoke-virtual {v13, v5, v6, v11, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 249
    const/4 v3, 0x3

    if-ne v2, v3, :cond_0

    .line 250
    iget v2, v0, Lher/mod/ModPrefs$Palette;->accentSoft:I

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 251
    mul-float/2addr v10, v7

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 252
    invoke-virtual {v1, v13, v4, v4, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 253
    mul-float/2addr v7, v9

    .line 254
    invoke-virtual {v13, v7, v7}, Landroid/graphics/RectF;->inset(FF)V

    .line 255
    iget v0, v0, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 256
    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 257
    sub-float/2addr v4, v7

    invoke-static {v12, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v12, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v13, v0, v2, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 258
    goto :goto_1

    .line 259
    :cond_0
    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    iget v0, v0, Lher/mod/ModPrefs$Palette;->flameInk:I

    goto :goto_0

    :cond_1
    iget v0, v0, Lher/mod/ModPrefs$Palette;->accent:I

    :goto_0
    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 260
    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 261
    invoke-virtual {v1, v13, v4, v4, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 263
    :goto_1
    return-void

    .line 266
    :cond_2
    mul-float v13, v3, v4

    mul-float v14, v7, v11

    sub-float/2addr v13, v14

    .line 267
    const/high16 v14, 0x3f800000    # 1.0f

    cmpg-float v14, v13, v14

    if-gtz v14, :cond_3

    return-void

    .line 269
    :cond_3
    const v14, 0x40c90fdb

    const v15, 0x3f59999a    # 0.85f

    const/high16 v16, 0x3fa00000    # 1.25f

    const v17, 0x3ee66666    # 0.45f

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_3

    .line 324
    :pswitch_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 325
    if-eqz p8, :cond_4

    const-wide/16 v16, 0xe10

    rem-long v11, v2, v16

    long-to-float v10, v11

    const v11, 0x3dcccccd    # 0.1f

    mul-float/2addr v10, v11

    goto :goto_2

    :cond_4
    const/4 v10, 0x0

    .line 326
    :goto_2
    if-eqz p8, :cond_5

    const-wide/16 v11, 0x708

    rem-long/2addr v2, v11

    long-to-double v2, v2

    const-wide v11, 0x3f6c987103b761f5L    # 0.003490658503988659

    mul-double/2addr v2, v11

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v4

    add-float/2addr v4, v2

    .line 328
    :cond_5
    iget v2, v0, Lher/mod/ModPrefs$Palette;->accentSoft:I

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 329
    const v2, 0x3eb33333    # 0.35f

    mul-float/2addr v4, v2

    add-float/2addr v4, v15

    mul-float/2addr v4, v7

    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 330
    invoke-virtual {v1, v5, v6, v13, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 332
    const v2, 0x3fb33333    # 1.4f

    mul-float/2addr v2, v7

    mul-float/2addr v14, v13

    const/high16 v3, 0x41800000    # 16.0f

    div-float/2addr v14, v3

    invoke-static {v2, v14}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 333
    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 334
    iget v0, v0, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 335
    const v0, 0x3f51eb85    # 0.82f

    mul-float/2addr v0, v7

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 336
    mul-float/2addr v9, v2

    const v0, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v0

    invoke-static {v9, v2}, Lher/mod/ModFrames;->getDashEffect(FF)Landroid/graphics/DashPathEffect;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 337
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 338
    invoke-virtual {v1, v10, v5, v6}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 339
    const v0, 0x3e19999a    # 0.15f

    mul-float/2addr v7, v0

    sub-float/2addr v13, v7

    invoke-virtual {v1, v5, v6, v13, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 340
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 341
    goto/16 :goto_3

    .line 311
    :pswitch_1
    const v2, 0x3fa66666    # 1.3f

    mul-float/2addr v2, v7

    mul-float/2addr v14, v13

    const/high16 v3, 0x41c00000    # 24.0f

    div-float/2addr v14, v3

    invoke-static {v2, v14}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 312
    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 313
    iget v3, v0, Lher/mod/ModPrefs$Palette;->bg:I

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 314
    mul-float v3, v7, v16

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 315
    invoke-virtual {v1, v5, v6, v13, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 317
    iget v0, v0, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 318
    const v0, 0x3f733333    # 0.95f

    mul-float/2addr v7, v0

    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 319
    const v0, 0x3f666666    # 0.9f

    mul-float/2addr v0, v2

    invoke-static {v2, v0}, Lher/mod/ModFrames;->getDashEffect(FF)Landroid/graphics/DashPathEffect;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 320
    invoke-virtual {v1, v5, v6, v13, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 321
    goto/16 :goto_3

    .line 295
    :pswitch_2
    iget v2, v0, Lher/mod/ModPrefs$Palette;->accentSoft:I

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 296
    mul-float/2addr v15, v7

    invoke-virtual {v8, v15}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 297
    invoke-virtual {v1, v5, v6, v13, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 299
    iget v2, v0, Lher/mod/ModPrefs$Palette;->bg:I

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 300
    mul-float v2, v7, v17

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 301
    const v2, 0x3f2e147b    # 0.68f

    mul-float/2addr v2, v7

    sub-float v3, v13, v2

    .line 302
    cmpl-float v4, v3, v12

    if-lez v4, :cond_6

    invoke-virtual {v1, v5, v6, v3, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 304
    :cond_6
    iget v0, v0, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 305
    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 306
    mul-float/2addr v7, v10

    sub-float/2addr v13, v7

    .line 307
    cmpl-float v0, v13, v12

    if-lez v0, :cond_7

    invoke-virtual {v1, v5, v6, v13, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_3

    .line 281
    :pswitch_3
    const v2, 0x3efd70a4    # 0.495f

    mul-float/2addr v2, v3

    mul-float v17, v17, v7

    sub-float v2, v2, v17

    .line 282
    const/high16 v4, 0x41200000    # 10.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v3, v2}, Lher/mod/ModFrames;->getScallopStrokePath(IF)Landroid/graphics/Path;

    move-result-object v2

    .line 283
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 284
    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 285
    iget v3, v0, Lher/mod/ModPrefs$Palette;->bg:I

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 286
    mul-float v3, v7, v16

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 287
    invoke-virtual {v1, v2, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 288
    iget v0, v0, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 289
    const v0, 0x3f6b851f    # 0.92f

    mul-float/2addr v7, v0

    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 290
    invoke-virtual {v1, v2, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 291
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 292
    goto :goto_3

    .line 272
    :pswitch_4
    iget v2, v0, Lher/mod/ModPrefs$Palette;->bg:I

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 273
    const v2, 0x3faccccd    # 1.35f

    mul-float/2addr v2, v7

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 274
    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v2, v7

    sub-float v2, v13, v2

    invoke-virtual {v1, v5, v6, v2, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 275
    iget v0, v0, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 276
    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 277
    invoke-virtual {v1, v5, v6, v13, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 278
    nop

    .line 346
    :cond_7
    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getDashEffect(FF)Landroid/graphics/DashPathEffect;
    .locals 3

    .line 349
    sget-object v0, Lher/mod/ModFrames;->TL_DASH_EFFECT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/DashPathEffect;

    .line 350
    sget-object v1, Lher/mod/ModFrames;->TL_DASH_LEN:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    .line 351
    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    sub-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3e800000    # 0.25f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    .line 352
    return-object v0

    .line 354
    :cond_0
    new-instance v0, Landroid/graphics/DashPathEffect;

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput p0, v1, v2

    const/4 v2, 0x1

    aput p1, v1, v2

    const/4 p1, 0x0

    invoke-direct {v0, v1, p1}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    .line 355
    sget-object p1, Lher/mod/ModFrames;->TL_DASH_EFFECT:Ljava/lang/ThreadLocal;

    invoke-virtual {p1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 356
    sget-object p1, Lher/mod/ModFrames;->TL_DASH_LEN:Ljava/lang/ThreadLocal;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 357
    return-object v0
.end method

.method private static getScallopStrokePath(IF)Landroid/graphics/Path;
    .locals 5

    .line 361
    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 362
    sget-object v0, Lher/mod/ModFrames;->SCALLOP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Path;

    .line 363
    if-eqz v0, :cond_0

    return-object v0

    .line 364
    :cond_0
    sget-object v0, Lher/mod/ModFrames;->SCALLOP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v0

    const/16 v1, 0x40

    if-le v0, v1, :cond_1

    sget-object v0, Lher/mod/ModFrames;->SCALLOP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 366
    :cond_1
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 367
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x48

    if-gt v1, v2, :cond_3

    .line 368
    sget-object v2, Lher/mod/ModFrames;->WAVE_RAD:[F

    aget v2, v2, v1

    mul-float/2addr v2, p1

    .line 369
    sget-object v3, Lher/mod/ModFrames;->WAVE_COS:[F

    aget v3, v3, v1

    mul-float/2addr v3, v2

    .line 370
    sget-object v4, Lher/mod/ModFrames;->WAVE_SIN:[F

    aget v4, v4, v1

    mul-float/2addr v2, v4

    .line 371
    if-nez v1, :cond_2

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    .line 372
    :cond_2
    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 367
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 374
    :cond_3
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 375
    sget-object p1, Lher/mod/ModFrames;->SCALLOP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 376
    return-object v0
.end method

.method public static invalidateCache()V
    .locals 1

    .line 84
    sget-object v0, Lher/mod/ModFrames;->SCALLOP_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 85
    return-void
.end method

.method public static makeFramePreviewView(Landroid/content/Context;II)Landroid/widget/FrameLayout;
    .locals 6

    .line 383
    invoke-static {p0}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v0

    .line 384
    int-to-float p2, p2

    invoke-static {p0, p2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result p2

    .line 385
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 386
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, p2, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 388
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 389
    int-to-float v3, p2

    const v4, 0x3f5c28f6    # 0.86f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 390
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x11

    invoke-direct {v4, v3, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 391
    invoke-virtual {v2, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 392
    new-instance v3, Lher/mod/DuotoneUI$ScallopedDrawable;

    iget v4, v0, Lher/mod/ModPrefs$Palette;->accentSoft:I

    iget v0, v0, Lher/mod/ModPrefs$Palette;->accent:I

    const/4 v5, 0x0

    invoke-direct {v3, v4, v0, v5}, Lher/mod/DuotoneUI$ScallopedDrawable;-><init>(III)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 393
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 395
    new-instance v0, Lher/mod/ModFrames$3;

    invoke-direct {v0, p0, p1, p0}, Lher/mod/ModFrames$3;-><init>(Landroid/content/Context;ILandroid/content/Context;)V

    .line 407
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 408
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 409
    return-object v1
.end method

.method public static resolveViewUid(Landroid/view/View;)J
    .locals 4

    .line 164
    const v0, 0x7f610022

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    .line 165
    instance-of v1, v0, Ljava/lang/Long;

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_1

    .line 166
    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 167
    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    move-wide v2, v0

    :cond_0
    return-wide v2

    .line 169
    :cond_1
    const v0, 0x7f610021

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    .line 170
    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_3

    .line 171
    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 172
    cmp-long p0, v0, v2

    if-lez p0, :cond_2

    move-wide v2, v0

    :cond_2
    return-wide v2

    .line 174
    :cond_3
    return-wide v2
.end method

.method public static setListAvatarOverride(Landroid/view/View;J)V
    .locals 3

    .line 130
    if-nez p0, :cond_0

    return-void

    .line 132
    :cond_0
    :try_start_0
    sget-boolean v0, Lher/mod/ModFrames;->ly43LookupDone:Z

    if-nez v0, :cond_1

    .line 133
    const/4 v0, 0x1

    sput-boolean v0, Lher/mod/ModFrames;->ly43LookupDone:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 135
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "a"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lher/mod/ModFrames;->cachedLy43AvatarField:Ljava/lang/reflect/Field;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 136
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 138
    :cond_1
    nop

    .line 139
    :try_start_2
    sget-object v0, Lher/mod/ModFrames;->cachedLy43AvatarField:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_2

    sget-object v0, Lher/mod/ModFrames;->cachedLy43AvatarField:Ljava/lang/reflect/Field;

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 140
    sget-object v0, Lher/mod/ModFrames;->cachedLy43AvatarField:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 141
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_2

    check-cast v0, Landroid/view/View;

    goto :goto_1

    .line 143
    :cond_2
    const/4 v0, 0x0

    :goto_1
    if-nez v0, :cond_3

    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 144
    check-cast p0, Landroid/view/ViewGroup;

    .line 145
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-lez v1, :cond_3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 147
    :cond_3
    if-eqz v0, :cond_5

    .line 148
    const-wide/16 v1, 0x0

    cmp-long p0, p1, v1

    if-lez p0, :cond_4

    goto :goto_2

    :cond_4
    const-wide/16 p1, -0x1

    :goto_2
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const p1, 0x7f610022

    invoke-virtual {v0, p1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    .line 150
    :catchall_1
    move-exception p0

    :cond_5
    :goto_3
    nop

    .line 151
    return-void
.end method

.method public static styleName(I)Ljava/lang/String;
    .locals 0

    .line 88
    packed-switch p0, :pswitch_data_0

    .line 94
    const-string p0, "\u041d\u0435\u0442"

    return-object p0

    .line 93
    :pswitch_0
    const-string p0, "\u041f\u0443\u043b\u044c\u0441"

    return-object p0

    .line 92
    :pswitch_1
    const-string p0, "\u041a\u0443\u0431\u0438\u043a\u0438"

    return-object p0

    .line 91
    :pswitch_2
    const-string p0, "\u0414\u0432\u043e\u0439\u043d\u0430\u044f"

    return-object p0

    .line 90
    :pswitch_3
    const-string p0, "\u0412\u043e\u043b\u043d\u0430"

    return-object p0

    .line 89
    :pswitch_4
    const-string p0, "\u041a\u043e\u043b\u044c\u0446\u043e"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
