.class final Lher/mod/ModGlass$Api33LiquidGlass;
.super Ljava/lang/Object;
.source "ModGlass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/ModGlass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Api33LiquidGlass"
.end annotation


# static fields
.field private static final DOCK_BLUR_AGSL:Ljava/lang/String; = "uniform shader content;\nuniform float2 resolution;\nuniform float4 dockRect;\nuniform float dockRadius;\nuniform float blurRadius;\nfloat sdRoundBox(float2 p, float2 b, float r) {\n    float2 q = abs(p) - b + float2(r);\n    return min(max(q.x, q.y), 0.0) + length(max(q, 0.0)) - r;\n}\nfloat4 tap(float2 c) {\n    return float4(content.eval(clamp(c, float2(0.5), resolution - float2(0.5))));\n}\nhalf4 main(float2 fragCoord) {\n    if (fragCoord.y < dockRect.y - 2.0 || fragCoord.y > dockRect.w + 2.0\n            || fragCoord.x < dockRect.x - 2.0 || fragCoord.x > dockRect.z + 2.0) {\n        return content.eval(fragCoord);\n    }\n    float2 center = (dockRect.xy + dockRect.zw) * 0.5;\n    float2 hs = (dockRect.zw - dockRect.xy) * 0.5;\n    float d = sdRoundBox(fragCoord - center, hs, dockRadius);\n    if (d > 1.0) {\n        return content.eval(fragCoord);\n    }\n    float r1 = blurRadius * 0.46;\n    float r2 = blurRadius;\n    float d1 = r1 * 0.7071;\n    float d2 = r2 * 0.7071;\n    float4 sum = tap(fragCoord) * 0.14;\n    sum += tap(fragCoord + float2( r1, 0.0)) * 0.065;\n    sum += tap(fragCoord + float2(-r1, 0.0)) * 0.065;\n    sum += tap(fragCoord + float2(0.0,  r1)) * 0.065;\n    sum += tap(fragCoord + float2(0.0, -r1)) * 0.065;\n    sum += tap(fragCoord + float2( d1,  d1)) * 0.06;\n    sum += tap(fragCoord + float2(-d1,  d1)) * 0.06;\n    sum += tap(fragCoord + float2( d1, -d1)) * 0.06;\n    sum += tap(fragCoord + float2(-d1, -d1)) * 0.06;\n    sum += tap(fragCoord + float2( r2, 0.0)) * 0.045;\n    sum += tap(fragCoord + float2(-r2, 0.0)) * 0.045;\n    sum += tap(fragCoord + float2(0.0,  r2)) * 0.045;\n    sum += tap(fragCoord + float2(0.0, -r2)) * 0.045;\n    sum += tap(fragCoord + float2( d2,  d2)) * 0.045;\n    sum += tap(fragCoord + float2(-d2,  d2)) * 0.045;\n    sum += tap(fragCoord + float2( d2, -d2)) * 0.045;\n    sum += tap(fragCoord + float2(-d2, -d2)) * 0.045;\n    return half4(sum);\n}\n"

.field private static final LIQUID_DROPLET_AGSL:Ljava/lang/String; = "uniform shader content;\nuniform float2 resolution;\nuniform float2 lensCenter;\nuniform float2 lensHalfSize;\nuniform float lensRadius;\nuniform float lift;\nuniform float density;\nuniform float isDark;\nfloat sdRoundBox(float2 p, float2 b, float r) {\n    float2 q = abs(p) - b + float2(r);\n    return min(max(q.x, q.y), 0.0) + length(max(q, 0.0)) - r;\n}\nfloat2 sdRoundBoxNormal(float2 p, float2 b, float r) {\n    float2 core = max(b - float2(r), float2(0.0));\n    float2 clamped = clamp(p, -core, core);\n    float2 diff = p - clamped;\n    float lenD = length(diff);\n    if (lenD > 0.0001) return diff / lenD;\n    return float2(0.0, p.y >= 0.0 ? 1.0 : -1.0);\n}\nhalf4 sampleClamped(float2 coord) {\n    return content.eval(clamp(coord, float2(0.5), resolution - float2(0.5)));\n}\nhalf4 main(float2 fragCoord) {\n    if (lift <= 0.01) return content.eval(fragCoord);\n    float2 rel = fragCoord - lensCenter;\n    float shadowMargin = 14.0 * density;\n    if (abs(rel.x) > lensHalfSize.x + shadowMargin || abs(rel.y) > lensHalfSize.y + shadowMargin) {\n        return content.eval(fragCoord);\n    }\n    float d = sdRoundBox(rel, lensHalfSize, lensRadius);\n    half4 orig = content.eval(fragCoord);\n    if (d > 1.0) {\n        float2 sRel = rel - float2(0.0, 2.4 * density * lift);\n        float sd = sdRoundBox(sRel, lensHalfSize, lensRadius);\n        float sh = exp(-max(sd, 0.0) / (5.2 * density)) * (isDark > 0.5 ? 0.36 : 0.16) * lift;\n        return half4(orig.rgb * half(1.0 - sh), orig.a);\n    }\n    float mask = 1.0 - smoothstep(-1.0, 0.85, d);\n    float edgeDist = max(-d, 0.0);\n    float2 n = sdRoundBoxNormal(rel, lensHalfSize, lensRadius);\n    float bezelW = min(lensRadius * 0.44, 11.5 * density);\n    float tBezel = clamp(1.0 - edgeDist / max(bezelW, 1.0), 0.0, 1.0);\n    float interiorMag = 1.0 + 0.15 * lift * (1.0 - tBezel * 0.85);\n    float2 magCoord = lensCenter + rel / interiorMag;\n    float refractCurve = pow(tBezel, 2.7);\n    float refractPx = 10.6 * density * lift * refractCurve;\n    float disp = (4.4 * pow(tBezel, 1.45) + 0.85 * refractCurve) * density * lift;\n    float2 p0 = magCoord - n * (refractPx - disp * 1.15);\n    float2 p1 = magCoord - n * (refractPx - disp * 0.55);\n    float2 p2 = magCoord - n * (refractPx);\n    float2 p3 = magCoord - n * (refractPx + disp * 0.55);\n    float2 p4 = magCoord - n * (refractPx + disp * 1.15);\n    float3 c0 = float3(sampleClamped(p0).rgb);\n    float3 c1 = float3(sampleClamped(p1).rgb);\n    float3 c2 = float3(sampleClamped(p2).rgb);\n    float3 c3 = float3(sampleClamped(p3).rgb);\n    float3 c4 = float3(sampleClamped(p4).rgb);\n    float r = c0.r * 0.68 + c1.r * 0.32;\n    float g = c1.g * 0.22 + c2.g * 0.56 + c3.g * 0.22;\n    float b = c3.b * 0.32 + c4.b * 0.68;\n    float3 refracted = float3(r, g, b);\n    float luma = dot(refracted, float3(0.299, 0.587, 0.114));\n    float chromaDelta = max(max(refracted.r, refracted.g), refracted.b) - min(min(refracted.r, refracted.g), refracted.b);\n    float causticBoost = 1.0 + smoothstep(0.015, 0.16, chromaDelta) * 1.05 * tBezel * lift;\n    refracted = clamp(mix(float3(luma), refracted, causticBoost), 0.0, 1.0);\n    float glassLift = (isDark > 0.5 ? 0.042 : 0.058) * lift;\n    float topSoft = smoothstep(0.18, -0.95, rel.y / max(lensHalfSize.y, 1.0));\n    float softSheen = pow(topSoft, 2.5) * (isDark > 0.5 ? 0.062 : 0.13) * lift;\n    float innerDepth = smoothstep(0.32, 0.72, tBezel) * (1.0 - smoothstep(0.72, 0.96, tBezel))\n                     * (isDark > 0.5 ? 0.11 : 0.04) * lift;\n    float rimLine = 1.0 - smoothstep(0.0, 1.38 * density, edgeDist);\n    float dirLight = 0.52 + 0.32 * max(0.0, dot(n, normalize(float2(-0.30, -0.95))))\n                          + 0.24 * max(0.0, dot(n, normalize(float2( 0.26,  0.96))));\n    float rimIntensity = rimLine * dirLight * (isDark > 0.5 ? 0.68 : 0.88) * lift;\n    float outerLip = smoothstep(0.84, 1.0, tBezel) * (isDark > 0.5 ? 0.18 : 0.28) * lift;\n    float3 finalRgb = clamp(refracted * (1.0 - innerDepth) + float3(glassLift + softSheen + outerLip + rimIntensity), 0.0, 1.0);\n    return half4(half3(mix(float3(orig.rgb), finalRgb, mask)), max(orig.a, half(mask)));\n}\n"


# instance fields
.field private blurApplied:Z

.field private blurShader:Landroid/graphics/RuntimeShader;

.field private blurTargetRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private initFailed:Z

.field private lastBB:F

.field private lastBH:F

.field private lastBL:F

.field private lastBR:F

.field private lastBRad:F

.field private lastBT:F

.field private lastBW:F

.field private lensApplied:Z

.field private lensShader:Landroid/graphics/RuntimeShader;

.field private lensTargetRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lastBL:F

    return-void
.end method

.method synthetic constructor <init>(Lher/mod/ModGlass$1;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/ModGlass$Api33LiquidGlass;-><init>()V

    return-void
.end method

.method private ensureShaders()Z
    .locals 4

    iget-boolean v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->initFailed:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    :try_start_0
    iget-object v2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->blurShader:Landroid/graphics/RuntimeShader;

    if-nez v2, :cond_1

    new-instance v2, Landroid/graphics/RuntimeShader;

    const-string v3, "uniform shader content;\nuniform float2 resolution;\nuniform float4 dockRect;\nuniform float dockRadius;\nuniform float blurRadius;\nfloat sdRoundBox(float2 p, float2 b, float r) {\n    float2 q = abs(p) - b + float2(r);\n    return min(max(q.x, q.y), 0.0) + length(max(q, 0.0)) - r;\n}\nfloat4 tap(float2 c) {\n    return float4(content.eval(clamp(c, float2(0.5), resolution - float2(0.5))));\n}\nhalf4 main(float2 fragCoord) {\n    if (fragCoord.y < dockRect.y - 2.0 || fragCoord.y > dockRect.w + 2.0\n            || fragCoord.x < dockRect.x - 2.0 || fragCoord.x > dockRect.z + 2.0) {\n        return content.eval(fragCoord);\n    }\n    float2 center = (dockRect.xy + dockRect.zw) * 0.5;\n    float2 hs = (dockRect.zw - dockRect.xy) * 0.5;\n    float d = sdRoundBox(fragCoord - center, hs, dockRadius);\n    if (d > 1.0) {\n        return content.eval(fragCoord);\n    }\n    float r1 = blurRadius * 0.46;\n    float r2 = blurRadius;\n    float d1 = r1 * 0.7071;\n    float d2 = r2 * 0.7071;\n    float4 sum = tap(fragCoord) * 0.14;\n    sum += tap(fragCoord + float2( r1, 0.0)) * 0.065;\n    sum += tap(fragCoord + float2(-r1, 0.0)) * 0.065;\n    sum += tap(fragCoord + float2(0.0,  r1)) * 0.065;\n    sum += tap(fragCoord + float2(0.0, -r1)) * 0.065;\n    sum += tap(fragCoord + float2( d1,  d1)) * 0.06;\n    sum += tap(fragCoord + float2(-d1,  d1)) * 0.06;\n    sum += tap(fragCoord + float2( d1, -d1)) * 0.06;\n    sum += tap(fragCoord + float2(-d1, -d1)) * 0.06;\n    sum += tap(fragCoord + float2( r2, 0.0)) * 0.045;\n    sum += tap(fragCoord + float2(-r2, 0.0)) * 0.045;\n    sum += tap(fragCoord + float2(0.0,  r2)) * 0.045;\n    sum += tap(fragCoord + float2(0.0, -r2)) * 0.045;\n    sum += tap(fragCoord + float2( d2,  d2)) * 0.045;\n    sum += tap(fragCoord + float2(-d2,  d2)) * 0.045;\n    sum += tap(fragCoord + float2( d2, -d2)) * 0.045;\n    sum += tap(fragCoord + float2(-d2, -d2)) * 0.045;\n    return half4(sum);\n}\n"

    invoke-direct {v2, v3}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->blurShader:Landroid/graphics/RuntimeShader;

    :cond_1
    iget-object v2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    if-nez v2, :cond_2

    new-instance v2, Landroid/graphics/RuntimeShader;

    const-string v3, "uniform shader content;\nuniform float2 resolution;\nuniform float2 lensCenter;\nuniform float2 lensHalfSize;\nuniform float lensRadius;\nuniform float lift;\nuniform float density;\nuniform float isDark;\nfloat sdRoundBox(float2 p, float2 b, float r) {\n    float2 q = abs(p) - b + float2(r);\n    return min(max(q.x, q.y), 0.0) + length(max(q, 0.0)) - r;\n}\nfloat2 sdRoundBoxNormal(float2 p, float2 b, float r) {\n    float2 core = max(b - float2(r), float2(0.0));\n    float2 clamped = clamp(p, -core, core);\n    float2 diff = p - clamped;\n    float lenD = length(diff);\n    if (lenD > 0.0001) return diff / lenD;\n    return float2(0.0, p.y >= 0.0 ? 1.0 : -1.0);\n}\nhalf4 sampleClamped(float2 coord) {\n    return content.eval(clamp(coord, float2(0.5), resolution - float2(0.5)));\n}\nhalf4 main(float2 fragCoord) {\n    if (lift <= 0.01) return content.eval(fragCoord);\n    float2 rel = fragCoord - lensCenter;\n    float shadowMargin = 14.0 * density;\n    if (abs(rel.x) > lensHalfSize.x + shadowMargin || abs(rel.y) > lensHalfSize.y + shadowMargin) {\n        return content.eval(fragCoord);\n    }\n    float d = sdRoundBox(rel, lensHalfSize, lensRadius);\n    half4 orig = content.eval(fragCoord);\n    if (d > 1.0) {\n        float2 sRel = rel - float2(0.0, 2.4 * density * lift);\n        float sd = sdRoundBox(sRel, lensHalfSize, lensRadius);\n        float sh = exp(-max(sd, 0.0) / (5.2 * density)) * (isDark > 0.5 ? 0.36 : 0.16) * lift;\n        return half4(orig.rgb * half(1.0 - sh), orig.a);\n    }\n    float mask = 1.0 - smoothstep(-1.0, 0.85, d);\n    float edgeDist = max(-d, 0.0);\n    float2 n = sdRoundBoxNormal(rel, lensHalfSize, lensRadius);\n    float bezelW = min(lensRadius * 0.44, 11.5 * density);\n    float tBezel = clamp(1.0 - edgeDist / max(bezelW, 1.0), 0.0, 1.0);\n    float interiorMag = 1.0 + 0.15 * lift * (1.0 - tBezel * 0.85);\n    float2 magCoord = lensCenter + rel / interiorMag;\n    float refractCurve = pow(tBezel, 2.7);\n    float refractPx = 10.6 * density * lift * refractCurve;\n    float disp = (4.4 * pow(tBezel, 1.45) + 0.85 * refractCurve) * density * lift;\n    float2 p0 = magCoord - n * (refractPx - disp * 1.15);\n    float2 p1 = magCoord - n * (refractPx - disp * 0.55);\n    float2 p2 = magCoord - n * (refractPx);\n    float2 p3 = magCoord - n * (refractPx + disp * 0.55);\n    float2 p4 = magCoord - n * (refractPx + disp * 1.15);\n    float3 c0 = float3(sampleClamped(p0).rgb);\n    float3 c1 = float3(sampleClamped(p1).rgb);\n    float3 c2 = float3(sampleClamped(p2).rgb);\n    float3 c3 = float3(sampleClamped(p3).rgb);\n    float3 c4 = float3(sampleClamped(p4).rgb);\n    float r = c0.r * 0.68 + c1.r * 0.32;\n    float g = c1.g * 0.22 + c2.g * 0.56 + c3.g * 0.22;\n    float b = c3.b * 0.32 + c4.b * 0.68;\n    float3 refracted = float3(r, g, b);\n    float luma = dot(refracted, float3(0.299, 0.587, 0.114));\n    float chromaDelta = max(max(refracted.r, refracted.g), refracted.b) - min(min(refracted.r, refracted.g), refracted.b);\n    float causticBoost = 1.0 + smoothstep(0.015, 0.16, chromaDelta) * 1.05 * tBezel * lift;\n    refracted = clamp(mix(float3(luma), refracted, causticBoost), 0.0, 1.0);\n    float glassLift = (isDark > 0.5 ? 0.042 : 0.058) * lift;\n    float topSoft = smoothstep(0.18, -0.95, rel.y / max(lensHalfSize.y, 1.0));\n    float softSheen = pow(topSoft, 2.5) * (isDark > 0.5 ? 0.062 : 0.13) * lift;\n    float innerDepth = smoothstep(0.32, 0.72, tBezel) * (1.0 - smoothstep(0.72, 0.96, tBezel))\n                     * (isDark > 0.5 ? 0.11 : 0.04) * lift;\n    float rimLine = 1.0 - smoothstep(0.0, 1.38 * density, edgeDist);\n    float dirLight = 0.52 + 0.32 * max(0.0, dot(n, normalize(float2(-0.30, -0.95))))\n                          + 0.24 * max(0.0, dot(n, normalize(float2( 0.26,  0.96))));\n    float rimIntensity = rimLine * dirLight * (isDark > 0.5 ? 0.68 : 0.88) * lift;\n    float outerLip = smoothstep(0.84, 1.0, tBezel) * (isDark > 0.5 ? 0.18 : 0.28) * lift;\n    float3 finalRgb = clamp(refracted * (1.0 - innerDepth) + float3(glassLift + softSheen + outerLip + rimIntensity), 0.0, 1.0);\n    return half4(half3(mix(float3(orig.rgb), finalRgb, mask)), max(orig.a, half(mask)));\n}\n"

    invoke-direct {v2, v3}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    return v0

    :catchall_0
    move-exception v2

    iput-boolean v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->initFailed:Z

    return v1
.end method


# virtual methods
.method clearAll()V
    .locals 3

    iget-object v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->blurTargetRef:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->blurTargetRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    iget-boolean v2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->blurApplied:Z

    if-eqz v2, :cond_1

    :try_start_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :cond_1
    :goto_1
    iget-object v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensTargetRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensTargetRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_2

    :cond_2
    move-object v0, v1

    :goto_2
    if-eqz v0, :cond_3

    iget-boolean v2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z

    if-eqz v2, :cond_3

    :try_start_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    :cond_3
    :goto_3
    const/4 v0, 0x0

    iput-boolean v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->blurApplied:Z

    iput-boolean v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z

    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lastBL:F

    return-void
.end method

.method isAvailable()Z
    .locals 1

    invoke-direct {p0}, Lher/mod/ModGlass$Api33LiquidGlass;->ensureShaders()Z

    move-result v0

    return v0
.end method

.method updateBackdropBlur(Landroid/view/View;Landroid/graphics/RectF;FZ)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v3, v0, Landroid/view/ViewGroup;

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-lez v3, :cond_0

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v5

    :goto_0
    move-object/from16 v3, p1

    if-ne v0, v3, :cond_1

    move-object v6, v5

    goto :goto_1

    :cond_1
    move-object v6, v0

    :goto_1
    iget-object v0, v1, Lher/mod/ModGlass$Api33LiquidGlass;->blurTargetRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_2

    iget-object v0, v1, Lher/mod/ModGlass$Api33LiquidGlass;->blurTargetRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_2

    :cond_2
    move-object v0, v5

    :goto_2
    const/high16 v7, 0x7fc00000    # Float.NaN

    if-eqz v0, :cond_3

    if-eq v0, v6, :cond_3

    iget-boolean v8, v1, Lher/mod/ModGlass$Api33LiquidGlass;->blurApplied:Z

    if-eqz v8, :cond_3

    :try_start_0
    invoke-virtual {v0, v5}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    :goto_3
    iput-boolean v4, v1, Lher/mod/ModGlass$Api33LiquidGlass;->blurApplied:Z

    iput v7, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBL:F

    :cond_3
    if-eqz p4, :cond_6

    if-eqz v6, :cond_6

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v0

    const/4 v8, 0x1

    if-le v0, v8, :cond_6

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v0

    if-le v0, v8, :cond_6

    invoke-direct/range {p0 .. p0}, Lher/mod/ModGlass$Api33LiquidGlass;->ensureShaders()Z

    move-result v0

    if-nez v0, :cond_4

    goto/16 :goto_5

    :cond_4
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getX()F

    move-result v0

    invoke-virtual {v6}, Landroid/view/View;->getX()F

    move-result v4

    sub-float/2addr v0, v4

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getY()F

    move-result v3

    invoke-virtual {v6}, Landroid/view/View;->getY()F

    move-result v4

    sub-float/2addr v3, v4

    iget v4, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v0

    iget v5, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v3

    iget v7, v2, Landroid/graphics/RectF;->right:F

    add-float/2addr v0, v7

    iget v7, v2, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v3, v7

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v2, v7

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v9

    int-to-float v15, v9

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v9

    int-to-float v14, v9

    iget-boolean v9, v1, Lher/mod/ModGlass$Api33LiquidGlass;->blurApplied:Z

    if-eqz v9, :cond_5

    iget v9, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBL:F

    sub-float v9, v4, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpg-float v9, v9, v7

    if-gez v9, :cond_5

    iget v9, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBT:F

    sub-float v9, v5, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpg-float v9, v9, v7

    if-gez v9, :cond_5

    iget v9, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBR:F

    sub-float v9, v0, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpg-float v9, v9, v7

    if-gez v9, :cond_5

    iget v9, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBB:F

    sub-float v9, v3, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpg-float v9, v9, v7

    if-gez v9, :cond_5

    iget v9, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBRad:F

    sub-float v9, v2, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpg-float v9, v9, v7

    if-gez v9, :cond_5

    iget v9, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBW:F

    sub-float v9, v15, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpg-float v9, v9, v7

    if-gez v9, :cond_5

    iget v9, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBH:F

    sub-float v9, v14, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpg-float v7, v9, v7

    if-gez v7, :cond_5

    return-void

    :cond_5
    :try_start_1
    iget-object v7, v1, Lher/mod/ModGlass$Api33LiquidGlass;->blurShader:Landroid/graphics/RuntimeShader;

    const-string v9, "resolution"

    invoke-virtual {v7, v9, v15, v14}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v9, v1, Lher/mod/ModGlass$Api33LiquidGlass;->blurShader:Landroid/graphics/RuntimeShader;

    const-string v10, "dockRect"

    move v11, v4

    move v12, v5

    move v13, v0

    move v7, v14

    move v14, v3

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    iget-object v9, v1, Lher/mod/ModGlass$Api33LiquidGlass;->blurShader:Landroid/graphics/RuntimeShader;

    const-string v10, "dockRadius"

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v2}, Ljava/lang/Math;->max(FF)F

    move-result v11

    invoke-virtual {v9, v10, v11}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v9, v1, Lher/mod/ModGlass$Api33LiquidGlass;->blurShader:Landroid/graphics/RuntimeShader;

    const-string v10, "blurRadius"

    const/high16 v11, 0x41680000    # 14.5f

    mul-float v11, v11, p3

    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v12, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    invoke-virtual {v9, v10, v11}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v9, v1, Lher/mod/ModGlass$Api33LiquidGlass;->blurShader:Landroid/graphics/RuntimeShader;

    const-string v10, "content"

    invoke-static {v9, v10}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V

    new-instance v9, Ljava/lang/ref/WeakReference;

    invoke-direct {v9, v6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v9, v1, Lher/mod/ModGlass$Api33LiquidGlass;->blurTargetRef:Ljava/lang/ref/WeakReference;

    iput-boolean v8, v1, Lher/mod/ModGlass$Api33LiquidGlass;->blurApplied:Z

    iput v4, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBL:F

    iput v5, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBT:F

    iput v0, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBR:F

    iput v3, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBB:F

    iput v2, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBRad:F

    iput v15, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBW:F

    iput v7, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBH:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    :goto_4
    nop

    return-void

    :cond_6
    :goto_5
    if-eqz v6, :cond_7

    iget-boolean v0, v1, Lher/mod/ModGlass$Api33LiquidGlass;->blurApplied:Z

    if-eqz v0, :cond_7

    :try_start_2
    invoke-virtual {v6, v5}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception v0

    :cond_7
    :goto_6
    iput-boolean v4, v1, Lher/mod/ModGlass$Api33LiquidGlass;->blurApplied:Z

    iput v7, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastBL:F

    return-void
.end method

.method updateDropletLens(Landroid/view/View;Landroid/graphics/RectF;FFFZ)Z
    .locals 9

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/View;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    iget-object v1, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensTargetRef:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensTargetRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    const/4 v3, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v0, :cond_2

    iget-boolean v4, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z

    if-eqz v4, :cond_2

    :try_start_0
    invoke-virtual {v1, v2}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    :goto_2
    iput-boolean v3, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z

    :cond_2
    if-eqz v0, :cond_5

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v1, p4, v1

    if-lez v1, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    const/4 v4, 0x1

    if-le v1, v4, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-le v1, v4, :cond_5

    invoke-direct {p0}, Lher/mod/ModGlass$Api33LiquidGlass;->ensureShaders()Z

    move-result v1

    if-nez v1, :cond_3

    goto/16 :goto_4

    :cond_3
    :try_start_1
    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    add-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result p1

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    add-float/2addr p1, v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v2, v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    mul-float/2addr p2, v5

    invoke-static {v6, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iget-object v5, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v6, "resolution"

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v5, v6, v7, v8}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v5, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v6, "lensCenter"

    invoke-virtual {v5, v6, v1, p1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object p1, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v1, "lensHalfSize"

    invoke-virtual {p1, v1, v2, p2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object p1, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v1, "lensRadius"

    invoke-static {v2, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 p3, 0x40000000    # 2.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, v1, p2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object p1, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string p2, "lift"

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p3, p4}, Ljava/lang/Math;->min(FF)F

    move-result p4

    const/4 v1, 0x0

    invoke-static {v1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    invoke-virtual {p1, p2, p4}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object p1, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string p2, "density"

    invoke-virtual {p1, p2, p5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object p1, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string p2, "isDark"

    if-eqz p6, :cond_4

    goto :goto_3

    :cond_4
    move p3, v1

    :goto_3
    invoke-virtual {p1, p2, p3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object p1, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string p2, "content"

    invoke-static {p1, p2}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensTargetRef:Ljava/lang/ref/WeakReference;

    iput-boolean v4, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return v4

    :catchall_1
    move-exception p1

    return v3

    :cond_5
    :goto_4
    if-eqz v0, :cond_6

    iget-boolean p1, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z

    if-eqz p1, :cond_6

    :try_start_2
    invoke-virtual {v0, v2}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception p1

    :cond_6
    :goto_5
    iput-boolean v3, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z

    return v3
.end method
