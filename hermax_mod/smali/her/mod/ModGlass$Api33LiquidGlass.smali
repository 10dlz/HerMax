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
.field private static final LIQUID_DROPLET_AGSL:Ljava/lang/String; = "uniform shader content;\nuniform float2 resolution;\nuniform float2 lensCenter;\nuniform float2 lensHalfSize;\nuniform float lensRadius;\nuniform float lift;\nuniform float density;\nuniform float isDark;\nfloat sdRoundBox(float2 p, float2 b, float r) {\n    float2 q = abs(p) - b + float2(r);\n    return min(max(q.x, q.y), 0.0) + length(max(q, 0.0)) - r;\n}\nfloat2 sdRoundBoxNormal(float2 p, float2 b, float r) {\n    float2 core = max(b - float2(r), float2(0.0));\n    float2 clamped = clamp(p, -core, core);\n    float2 diff = p - clamped;\n    float lenD = length(diff);\n    if (lenD > 0.0001) return diff / lenD;\n    return float2(0.0, p.y >= 0.0 ? 1.0 : -1.0);\n}\nfloat4 sampleEnv(float2 coord, float3 envCol) {\n    float4 s = float4(content.eval(clamp(coord, float2(0.5), resolution - float2(0.5))));\n    float a = clamp(s.a, 0.0, 1.0);\n    return float4(s.rgb + envCol * (1.0 - a), a);\n}\nhalf4 main(float2 fragCoord) {\n    if (lift <= 0.01) return content.eval(fragCoord);\n    float2 rel = fragCoord - lensCenter;\n    float shadowMargin = 10.0 * density;\n    if (abs(rel.x) > lensHalfSize.x + shadowMargin || abs(rel.y) > lensHalfSize.y + shadowMargin) {\n        return content.eval(fragCoord);\n    }\n    float d = sdRoundBox(rel, lensHalfSize, lensRadius);\n    float4 orig = float4(content.eval(fragCoord));\n    if (d > 1.0) {\n        float2 sRel = rel - float2(0.0, 2.4 * density * lift);\n        float sd = sdRoundBox(sRel, lensHalfSize, lensRadius);\n        float sh = exp(-max(sd, 0.0) / (4.4 * density)) * (isDark > 0.5 ? 0.42 : 0.20) * lift;\n        float outA = clamp(orig.a + sh * (1.0 - orig.a), 0.0, 1.0);\n        return half4(half3(orig.rgb * (1.0 - sh)), half(outA));\n    }\n    float mask = 1.0 - smoothstep(-1.0, 0.85, d);\n    float edgeDist = max(-d, 0.0);\n    float2 n = sdRoundBoxNormal(rel, lensHalfSize, lensRadius);\n    float bezelW = min(lensRadius * 0.42, 11.5 * density);\n    float tBezel = clamp(1.0 - edgeDist / max(bezelW, 1.0), 0.0, 1.0);\n    float interiorMag = 1.0 + 0.145 * lift * (1.0 - tBezel * 0.72);\n    float2 magCoord = lensCenter + rel / interiorMag;\n    float refractCurve = pow(tBezel, 2.45);\n    float refractPx = 7.4 * density * lift * refractCurve;\n    float disp = (2.65 * pow(tBezel, 1.32) + 1.05 * refractCurve) * density * lift;\n    float3 envCol = isDark > 0.5 ? float3(0.006, 0.007, 0.010) : float3(0.91, 0.93, 0.97);\n    float4 s0 = sampleEnv(magCoord - n * (refractPx - disp * 1.35), envCol);\n    float4 s1 = sampleEnv(magCoord - n * (refractPx - disp * 0.68), envCol);\n    float4 s2 = sampleEnv(magCoord - n * (refractPx),               envCol);\n    float4 s3 = sampleEnv(magCoord - n * (refractPx + disp * 0.68), envCol);\n    float4 s4 = sampleEnv(magCoord - n * (refractPx + disp * 1.35), envCol);\n    float r = s0.r * 0.48 + s1.r * 0.34 + s2.r * 0.16 + s3.r * 0.02;\n    float g = s0.g * 0.24 + s1.g * 0.30 + s2.g * 0.24 + s3.g * 0.16 + s4.g * 0.06;\n    float b = s1.b * 0.08 + s2.b * 0.24 + s3.b * 0.32 + s4.b * 0.36;\n    float3 refracted = float3(r, g, b);\n    float edgeContrast = abs(s4.a - s0.a);\n    float luma = dot(refracted, float3(0.299, 0.587, 0.114));\n    float cdelta = max(max(r, g), b) - min(min(r, g), b);\n    float boost = 1.0 + smoothstep(0.010, 0.11, cdelta) * (1.35 + 1.45 * edgeContrast) * tBezel * lift;\n    refracted = clamp(mix(float3(luma), refracted, boost), 0.0, 1.0);\n    float causticPop = smoothstep(0.08, 0.72, edgeContrast) * smoothstep(0.012, 0.10, cdelta) * tBezel * lift;\n    refracted = clamp(refracted + (refracted - float3(luma * 0.35)) * causticPop * 0.85, 0.0, 1.0);\n    float domeInterior = 1.0 - smoothstep(0.45, 0.90, tBezel);\n    float glassLift = (isDark > 0.5 ? 0.085 : 0.090) * domeInterior * lift;\n    float diag = clamp(-0.55 * (rel.x / max(lensHalfSize.x, 1.0)) - 0.85 * (rel.y / max(lensHalfSize.y, 1.0)), -1.0, 1.0);\n    float softSheen = smoothstep(-0.35, 0.95, diag) * (isDark > 0.5 ? 0.048 : 0.11) * domeInterior * lift;\n    float sharpRim = 1.0 - smoothstep(0.0, 1.12 * density, edgeDist);\n    float softRim = (1.0 - smoothstep(0.0, 3.5 * density, edgeDist)) * 0.25;\n    float dirLight = 0.58 + 0.30 * max(0.0, dot(n, normalize(float2(-0.42, -0.91))))\n                          + 0.22 * max(0.0, dot(n, normalize(float2( 0.42,  0.91))));\n    float rimGlow = (sharpRim * 0.72 + softRim) * dirLight * (isDark > 0.5 ? 0.80 : 0.95) * lift;\n    float sampleAlpha = (s0.a + s1.a + s2.a + s3.a + s4.a) * 0.2;\n    float glassAlpha = clamp(max(sampleAlpha, 0.88 * lift + rimGlow * 0.32), 0.0, 1.0);\n    float3 finalRgb = clamp(refracted + float3(glassLift + softSheen + rimGlow), 0.0, 1.0);\n    float3 pmFinal = finalRgb * glassAlpha;\n    float3 outRgb = mix(orig.rgb, pmFinal, mask);\n    float outA = mix(orig.a, glassAlpha, mask);\n    return half4(half3(outRgb), half(outA));\n}\n"


# instance fields
.field private initFailed:Z

.field private lensApplied:Z

.field private lensShader:Landroid/graphics/RuntimeShader;

.field private targetRef:Ljava/lang/ref/WeakReference;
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
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lher/mod/ModGlass$1;)V
    .locals 0

    invoke-direct {p0}, Lher/mod/ModGlass$Api33LiquidGlass;-><init>()V

    return-void
.end method

.method private ensureShader()Z
    .locals 4

    iget-boolean v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->initFailed:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    :try_start_0
    iget-object v2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    if-nez v2, :cond_1

    new-instance v2, Landroid/graphics/RuntimeShader;

    const-string v3, "uniform shader content;\nuniform float2 resolution;\nuniform float2 lensCenter;\nuniform float2 lensHalfSize;\nuniform float lensRadius;\nuniform float lift;\nuniform float density;\nuniform float isDark;\nfloat sdRoundBox(float2 p, float2 b, float r) {\n    float2 q = abs(p) - b + float2(r);\n    return min(max(q.x, q.y), 0.0) + length(max(q, 0.0)) - r;\n}\nfloat2 sdRoundBoxNormal(float2 p, float2 b, float r) {\n    float2 core = max(b - float2(r), float2(0.0));\n    float2 clamped = clamp(p, -core, core);\n    float2 diff = p - clamped;\n    float lenD = length(diff);\n    if (lenD > 0.0001) return diff / lenD;\n    return float2(0.0, p.y >= 0.0 ? 1.0 : -1.0);\n}\nfloat4 sampleEnv(float2 coord, float3 envCol) {\n    float4 s = float4(content.eval(clamp(coord, float2(0.5), resolution - float2(0.5))));\n    float a = clamp(s.a, 0.0, 1.0);\n    return float4(s.rgb + envCol * (1.0 - a), a);\n}\nhalf4 main(float2 fragCoord) {\n    if (lift <= 0.01) return content.eval(fragCoord);\n    float2 rel = fragCoord - lensCenter;\n    float shadowMargin = 10.0 * density;\n    if (abs(rel.x) > lensHalfSize.x + shadowMargin || abs(rel.y) > lensHalfSize.y + shadowMargin) {\n        return content.eval(fragCoord);\n    }\n    float d = sdRoundBox(rel, lensHalfSize, lensRadius);\n    float4 orig = float4(content.eval(fragCoord));\n    if (d > 1.0) {\n        float2 sRel = rel - float2(0.0, 2.4 * density * lift);\n        float sd = sdRoundBox(sRel, lensHalfSize, lensRadius);\n        float sh = exp(-max(sd, 0.0) / (4.4 * density)) * (isDark > 0.5 ? 0.42 : 0.20) * lift;\n        float outA = clamp(orig.a + sh * (1.0 - orig.a), 0.0, 1.0);\n        return half4(half3(orig.rgb * (1.0 - sh)), half(outA));\n    }\n    float mask = 1.0 - smoothstep(-1.0, 0.85, d);\n    float edgeDist = max(-d, 0.0);\n    float2 n = sdRoundBoxNormal(rel, lensHalfSize, lensRadius);\n    float bezelW = min(lensRadius * 0.42, 11.5 * density);\n    float tBezel = clamp(1.0 - edgeDist / max(bezelW, 1.0), 0.0, 1.0);\n    float interiorMag = 1.0 + 0.145 * lift * (1.0 - tBezel * 0.72);\n    float2 magCoord = lensCenter + rel / interiorMag;\n    float refractCurve = pow(tBezel, 2.45);\n    float refractPx = 7.4 * density * lift * refractCurve;\n    float disp = (2.65 * pow(tBezel, 1.32) + 1.05 * refractCurve) * density * lift;\n    float3 envCol = isDark > 0.5 ? float3(0.006, 0.007, 0.010) : float3(0.91, 0.93, 0.97);\n    float4 s0 = sampleEnv(magCoord - n * (refractPx - disp * 1.35), envCol);\n    float4 s1 = sampleEnv(magCoord - n * (refractPx - disp * 0.68), envCol);\n    float4 s2 = sampleEnv(magCoord - n * (refractPx),               envCol);\n    float4 s3 = sampleEnv(magCoord - n * (refractPx + disp * 0.68), envCol);\n    float4 s4 = sampleEnv(magCoord - n * (refractPx + disp * 1.35), envCol);\n    float r = s0.r * 0.48 + s1.r * 0.34 + s2.r * 0.16 + s3.r * 0.02;\n    float g = s0.g * 0.24 + s1.g * 0.30 + s2.g * 0.24 + s3.g * 0.16 + s4.g * 0.06;\n    float b = s1.b * 0.08 + s2.b * 0.24 + s3.b * 0.32 + s4.b * 0.36;\n    float3 refracted = float3(r, g, b);\n    float edgeContrast = abs(s4.a - s0.a);\n    float luma = dot(refracted, float3(0.299, 0.587, 0.114));\n    float cdelta = max(max(r, g), b) - min(min(r, g), b);\n    float boost = 1.0 + smoothstep(0.010, 0.11, cdelta) * (1.35 + 1.45 * edgeContrast) * tBezel * lift;\n    refracted = clamp(mix(float3(luma), refracted, boost), 0.0, 1.0);\n    float causticPop = smoothstep(0.08, 0.72, edgeContrast) * smoothstep(0.012, 0.10, cdelta) * tBezel * lift;\n    refracted = clamp(refracted + (refracted - float3(luma * 0.35)) * causticPop * 0.85, 0.0, 1.0);\n    float domeInterior = 1.0 - smoothstep(0.45, 0.90, tBezel);\n    float glassLift = (isDark > 0.5 ? 0.085 : 0.090) * domeInterior * lift;\n    float diag = clamp(-0.55 * (rel.x / max(lensHalfSize.x, 1.0)) - 0.85 * (rel.y / max(lensHalfSize.y, 1.0)), -1.0, 1.0);\n    float softSheen = smoothstep(-0.35, 0.95, diag) * (isDark > 0.5 ? 0.048 : 0.11) * domeInterior * lift;\n    float sharpRim = 1.0 - smoothstep(0.0, 1.12 * density, edgeDist);\n    float softRim = (1.0 - smoothstep(0.0, 3.5 * density, edgeDist)) * 0.25;\n    float dirLight = 0.58 + 0.30 * max(0.0, dot(n, normalize(float2(-0.42, -0.91))))\n                          + 0.22 * max(0.0, dot(n, normalize(float2( 0.42,  0.91))));\n    float rimGlow = (sharpRim * 0.72 + softRim) * dirLight * (isDark > 0.5 ? 0.80 : 0.95) * lift;\n    float sampleAlpha = (s0.a + s1.a + s2.a + s3.a + s4.a) * 0.2;\n    float glassAlpha = clamp(max(sampleAlpha, 0.88 * lift + rimGlow * 0.32), 0.0, 1.0);\n    float3 finalRgb = clamp(refracted + float3(glassLift + softSheen + rimGlow), 0.0, 1.0);\n    float3 pmFinal = finalRgb * glassAlpha;\n    float3 outRgb = mix(orig.rgb, pmFinal, mask);\n    float outA = mix(orig.a, glassAlpha, mask);\n    return half4(half3(outRgb), half(outA));\n}\n"

    invoke-direct {v2, v3}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return v0

    :catchall_0
    move-exception v2

    iput-boolean v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->initFailed:Z

    return v1
.end method


# virtual methods
.method clearAll()V
    .locals 3

    iget-object v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->targetRef:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->targetRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    iget-boolean v2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z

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
    const/4 v0, 0x0

    iput-boolean v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z

    return-void
.end method

.method isAvailable()Z
    .locals 1

    invoke-direct {p0}, Lher/mod/ModGlass$Api33LiquidGlass;->ensureShader()Z

    move-result v0

    return v0
.end method

.method updateDropletLens(Landroid/view/View;Landroid/graphics/RectF;FFFZ)Z
    .locals 9

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v1, p4, v1

    if-lez v1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    if-le v1, v2, :cond_2

    invoke-direct {p0}, Lher/mod/ModGlass$Api33LiquidGlass;->ensureShader()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    :cond_0
    :try_start_0
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    mul-float/2addr p2, v5

    invoke-static {v6, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iget-object v5, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v6, "resolution"

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v5, v6, v7, v8}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v5, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v6, "lensCenter"

    invoke-virtual {v5, v6, v1, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v1, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v3, "lensHalfSize"

    invoke-virtual {v1, v3, v4, p2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v1, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v3, "lensRadius"

    invoke-static {v4, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 p3, 0x40000000    # 2.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {v1, v3, p2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object p2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string p3, "lift"

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p4}, Ljava/lang/Math;->min(FF)F

    move-result p4

    const/4 v3, 0x0

    invoke-static {v3, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    invoke-virtual {p2, p3, p4}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object p2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string p3, "density"

    invoke-virtual {p2, p3, p5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object p2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string p3, "isDark"

    if-eqz p6, :cond_1

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    invoke-virtual {p2, p3, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object p2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string p3, "content"

    invoke-static {p2, p3}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V

    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->targetRef:Ljava/lang/ref/WeakReference;

    iput-boolean v2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v2

    :catchall_0
    move-exception p1

    return v0

    :cond_2
    :goto_1
    if-eqz p1, :cond_3

    iget-boolean p2, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z

    if-eqz p2, :cond_3

    const/4 p2, 0x0

    :try_start_1
    invoke-virtual {p1, p2}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :cond_3
    :goto_2
    iput-boolean v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z

    return v0
.end method
