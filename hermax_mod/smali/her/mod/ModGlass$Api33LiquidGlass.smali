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
.field private static final LIQUID_DROPLET_AGSL:Ljava/lang/String; = "uniform shader content;\nuniform float2 resolution;\nuniform float4 dockBounds;\nuniform float2 lensCenter;\nuniform float2 lensHalfSize;\nuniform float lensRadius;\nuniform float lift;\nuniform float density;\nuniform float isDark;\nfloat sdRoundBox(float2 p, float2 b, float r) {\n    float2 q = abs(p) - b + float2(r);\n    return min(max(q.x, q.y), 0.0) + length(max(q, 0.0)) - r;\n}\nfloat smin(float a, float b, float k) {\n    float h = clamp(0.5 + 0.5 * (b - a) / max(k, 0.001), 0.0, 1.0);\n    return mix(b, a, h) - k * h * (1.0 - h);\n}\nfloat2 sdRoundBoxNormal(float2 p, float2 b, float r) {\n    float2 core = max(b - float2(r), float2(0.0));\n    float2 clamped = clamp(p, -core, core);\n    float2 diff = p - clamped;\n    float lenD = length(diff);\n    if (lenD > 0.0001) return diff / lenD;\n    return float2(0.0, p.y >= 0.0 ? 1.0 : -1.0);\n}\nfloat4 sampleClamp(float2 coord) {\n    return float4(content.eval(clamp(coord, float2(0.5), resolution - float2(0.5))));\n}\nfloat3 smoothRainbow(float phase) {\n    float3 c = 0.5 + 0.5 * cos(6.28318 * (phase + float3(0.00, 0.33, 0.67)));\n    return mix(float3(1.0), c, 0.78);\n}\nhalf4 main(float2 fragCoord) {\n    float2 rel = fragCoord - lensCenter;\n    float margin = (14.0 + 6.0 * lift) * density;\n    if (abs(rel.x) > lensHalfSize.x + margin || abs(rel.y) > lensHalfSize.y + margin) {\n        return content.eval(fragCoord);\n    }\n    float4 orig = float4(content.eval(fragCoord));\n    float2 dockCenter = (dockBounds.xy + dockBounds.zw) * 0.5;\n    float2 dockHalf = max((dockBounds.zw - dockBounds.xy) * 0.5, float2(4.0));\n    float dockR = min(dockHalf.x, dockHalf.y);\n    float dDock = sdRoundBox(fragCoord - dockCenter, dockHalf, dockR);\n    float dLens = sdRoundBox(rel, lensHalfSize, lensRadius);\n    // True liquid metaball union (\u0421\u043b\u0438\u044f\u043d\u0438\u0435 \u043a\u0430\u043f\u0435\u043b\u044c) smoothly fusing protruding droplet & dock!\n    float metaK = (5.0 + 10.0 * lift) * density;\n    float dMeta = smin(dLens, dDock, metaK);\n    // Liquid metaball meniscus bridge strictly where droplet merges out of dock\n    float inBridge = (1.0 - smoothstep(-1.0, 1.0, dMeta)) * smoothstep(-1.0, 2.5, dLens) * smoothstep(-1.0, 2.5, dDock);\n    if (dLens > 1.2) {\n        float3 outRgb = orig.rgb;\n        float outA = orig.a;\n        // Soft floating droplet shadow\n        float2 sRel = rel - float2(0.0, (1.8 + 1.4 * lift) * density);\n        float sd = sdRoundBox(sRel, lensHalfSize, lensRadius);\n        float sh = exp(-max(sd, 0.0) / (4.8 * density)) * (isDark > 0.5 ? 0.34 : 0.16) * (0.35 + 0.65 * lift);\n        outRgb *= (1.0 - sh);\n        outA = clamp(outA + sh * (1.0 - outA), 0.0, 1.0);\n        // Glossy liquid bridge neck connecting droplet into dock capsule\n        if (inBridge > 0.01 && lift > 0.05) {\n            float bEdge = 1.0 - smoothstep(0.0, 2.2 * density, abs(dMeta));\n            float3 bTint = isDark > 0.5 ? float3(0.42, 0.48, 0.58) : float3(0.95, 0.98, 1.0);\n            float bAlpha = clamp((0.26 + 0.42 * bEdge) * inBridge * lift, 0.0, 0.82);\n            float3 bCol = (bTint + float3(0.45 * bEdge)) * bAlpha;\n            outRgb = outRgb * (1.0 - bAlpha) + bCol;\n            outA = clamp(outA + bAlpha * (1.0 - outA), 0.0, 1.0);\n        }\n        return half4(half3(outRgb), half(outA));\n    }\n    float mask = 1.0 - smoothstep(-1.0, 0.9, dLens);\n    float edgeDist = max(-dLens, 0.0);\n    float2 n = sdRoundBoxNormal(rel, lensHalfSize, lensRadius);\n    float act = 0.48 + 0.52 * lift;\n    // Thick 30px-class curved crystal glass wall (~10.5dp)\n    float bezelW = min(lensRadius * 0.46, (8.5 + 3.5 * lift) * density);\n    float tBezel = clamp(1.0 - edgeDist / max(bezelW, 1.0), 0.0, 1.0);\n    // 100% optical water-drop magnification (~1.08x at rest -> ~1.22x when gliding!)\n    float interiorMag = 1.0 + (0.08 + 0.14 * lift) * (1.0 - tBezel * 0.65);\n    float2 magCoord = lensCenter + rel / interiorMag;\n    float refractCurve = pow(tBezel, 2.2);\n    float refractPx = (4.5 + 6.5 * lift) * density * refractCurve;\n    float disp = (1.6 + 2.2 * lift) * density * pow(tBezel, 1.35);\n    // 3-channel optical refraction sampling directly from yqc\n    float4 sR = sampleClamp(magCoord - n * (refractPx - disp));\n    float4 sG = sampleClamp(magCoord - n * (refractPx));\n    float4 sB = sampleClamp(magCoord - n * (refractPx + disp));\n    float sampleA = clamp(sG.a, 0.0, 1.0);\n    // Unpremultiply safely so clear translucent water glass NEVER turns murky black!\n    float3 colR = sR.a > 0.02 ? (sR.rgb / sR.a) : (isDark > 0.5 ? float3(0.14, 0.17, 0.22) : float3(0.92, 0.96, 1.0));\n    float3 colG = sG.a > 0.02 ? (sG.rgb / sG.a) : (isDark > 0.5 ? float3(0.14, 0.17, 0.22) : float3(0.92, 0.96, 1.0));\n    float3 colB = sB.a > 0.02 ? (sB.rgb / sB.a) : (isDark > 0.5 ? float3(0.14, 0.17, 0.22) : float3(0.92, 0.96, 1.0));\n    // Smooth amber-to-cyan blended chromatic refraction (no harsh raw RGB lines)\n    float3 refracted = float3(\n        colR.r * 0.72 + colG.r * 0.28,\n        colR.g * 0.18 + colG.g * 0.64 + colB.g * 0.18,\n        colG.b * 0.28 + colB.b * 0.72\n    );\n    // Water-droplet crystal lighting: hollow clear center, luminous glass meniscus rim!\n    float domeLift = (isDark > 0.5 ? 0.11 : 0.16) * (0.65 + 0.35 * (1.0 - tBezel)) * act;\n    float diag = clamp(-0.52 * (rel.x / max(lensHalfSize.x, 1.0)) - 0.85 * (rel.y / max(lensHalfSize.y, 1.0)), -1.0, 1.0);\n    float topSheen = pow(smoothstep(-0.20, 1.0, diag), 2.0) * (isDark > 0.5 ? 0.18 : 0.30) * act;\n    float botBounce = pow(smoothstep(-0.20, 1.0, -diag), 2.6) * (isDark > 0.5 ? 0.09 : 0.18) * act;\n    // 30% Iridescent Rainbow Glass Edge (\u0420\u0430\u0434\u0443\u0436\u043d\u044b\u0435 \u043a\u0440\u0430\u044f: 30% \u2014 smooth prismatic water rim!)\n    float anglePhase = atan(n.y, n.x) * 0.15915 + 0.5 + 0.14 * lift;\n    float3 prismCol = smoothRainbow(anglePhase);\n    float prismBand = smoothstep(0.38, 0.95, tBezel) * (1.0 - smoothstep(0.94, 1.0, tBezel));\n    float prismWeight = prismBand * (0.20 + 0.22 * lift) * (isDark > 0.5 ? 0.95 : 0.75);\n    // Razor-sharp Apple crystal specular Fresnel rim (bright top-left & bottom-right arcs!)\n    float sharpRim = 1.0 - smoothstep(0.0, 1.25 * density, edgeDist);\n    float innerGlow = (1.0 - smoothstep(0.0, 4.2 * density, edgeDist)) * 0.32;\n    float dirLight = 0.46 + 0.44 * max(0.0, dot(n, normalize(float2(-0.48, -0.88))))\n                          + 0.32 * max(0.0, dot(n, normalize(float2( 0.45,  0.89))));\n    float specRim = (sharpRim * 0.88 + innerGlow) * dirLight * (isDark > 0.5 ? 0.86 : 1.0);\n    // Clear translucent glass opacity (\u0417\u0430\u0442\u0435\u043c\u043d\u0435\u043d\u0438\u0435 14% \u2014 crystal see-through droplet!)\n    float edgeAlpha = clamp(0.46 + 0.22 * lift + specRim * 0.45 + prismWeight * 0.55, 0.0, 0.96);\n    float glassAlpha = clamp(max(sampleA, edgeAlpha), 0.0, 1.0);\n    float3 finalRgb = clamp(refracted + float3(domeLift + topSheen + botBounce + specRim) + prismCol * prismWeight, 0.0, 1.0);\n    float3 pmFinal = finalRgb * glassAlpha;\n    return half4(half3(mix(orig.rgb, pmFinal, mask)), half(mix(orig.a, glassAlpha, mask)));\n}\n"


# instance fields
.field private initFailed:Z

.field private lastCx:F

.field private lastCy:F

.field private lastDark:Z

.field private lastH:F

.field private lastHh:F

.field private lastHw:F

.field private lastLift:F

.field private lastW:F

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
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lastW:F

    iput v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lastH:F

    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lastCx:F

    return-void
.end method

.method synthetic constructor <init>(Lher/mod/ModGlass-IA;)V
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

    const-string v3, "uniform shader content;\nuniform float2 resolution;\nuniform float4 dockBounds;\nuniform float2 lensCenter;\nuniform float2 lensHalfSize;\nuniform float lensRadius;\nuniform float lift;\nuniform float density;\nuniform float isDark;\nfloat sdRoundBox(float2 p, float2 b, float r) {\n    float2 q = abs(p) - b + float2(r);\n    return min(max(q.x, q.y), 0.0) + length(max(q, 0.0)) - r;\n}\nfloat smin(float a, float b, float k) {\n    float h = clamp(0.5 + 0.5 * (b - a) / max(k, 0.001), 0.0, 1.0);\n    return mix(b, a, h) - k * h * (1.0 - h);\n}\nfloat2 sdRoundBoxNormal(float2 p, float2 b, float r) {\n    float2 core = max(b - float2(r), float2(0.0));\n    float2 clamped = clamp(p, -core, core);\n    float2 diff = p - clamped;\n    float lenD = length(diff);\n    if (lenD > 0.0001) return diff / lenD;\n    return float2(0.0, p.y >= 0.0 ? 1.0 : -1.0);\n}\nfloat4 sampleClamp(float2 coord) {\n    return float4(content.eval(clamp(coord, float2(0.5), resolution - float2(0.5))));\n}\nfloat3 smoothRainbow(float phase) {\n    float3 c = 0.5 + 0.5 * cos(6.28318 * (phase + float3(0.00, 0.33, 0.67)));\n    return mix(float3(1.0), c, 0.78);\n}\nhalf4 main(float2 fragCoord) {\n    float2 rel = fragCoord - lensCenter;\n    float margin = (14.0 + 6.0 * lift) * density;\n    if (abs(rel.x) > lensHalfSize.x + margin || abs(rel.y) > lensHalfSize.y + margin) {\n        return content.eval(fragCoord);\n    }\n    float4 orig = float4(content.eval(fragCoord));\n    float2 dockCenter = (dockBounds.xy + dockBounds.zw) * 0.5;\n    float2 dockHalf = max((dockBounds.zw - dockBounds.xy) * 0.5, float2(4.0));\n    float dockR = min(dockHalf.x, dockHalf.y);\n    float dDock = sdRoundBox(fragCoord - dockCenter, dockHalf, dockR);\n    float dLens = sdRoundBox(rel, lensHalfSize, lensRadius);\n    // True liquid metaball union (\u0421\u043b\u0438\u044f\u043d\u0438\u0435 \u043a\u0430\u043f\u0435\u043b\u044c) smoothly fusing protruding droplet & dock!\n    float metaK = (5.0 + 10.0 * lift) * density;\n    float dMeta = smin(dLens, dDock, metaK);\n    // Liquid metaball meniscus bridge strictly where droplet merges out of dock\n    float inBridge = (1.0 - smoothstep(-1.0, 1.0, dMeta)) * smoothstep(-1.0, 2.5, dLens) * smoothstep(-1.0, 2.5, dDock);\n    if (dLens > 1.2) {\n        float3 outRgb = orig.rgb;\n        float outA = orig.a;\n        // Soft floating droplet shadow\n        float2 sRel = rel - float2(0.0, (1.8 + 1.4 * lift) * density);\n        float sd = sdRoundBox(sRel, lensHalfSize, lensRadius);\n        float sh = exp(-max(sd, 0.0) / (4.8 * density)) * (isDark > 0.5 ? 0.34 : 0.16) * (0.35 + 0.65 * lift);\n        outRgb *= (1.0 - sh);\n        outA = clamp(outA + sh * (1.0 - outA), 0.0, 1.0);\n        // Glossy liquid bridge neck connecting droplet into dock capsule\n        if (inBridge > 0.01 && lift > 0.05) {\n            float bEdge = 1.0 - smoothstep(0.0, 2.2 * density, abs(dMeta));\n            float3 bTint = isDark > 0.5 ? float3(0.42, 0.48, 0.58) : float3(0.95, 0.98, 1.0);\n            float bAlpha = clamp((0.26 + 0.42 * bEdge) * inBridge * lift, 0.0, 0.82);\n            float3 bCol = (bTint + float3(0.45 * bEdge)) * bAlpha;\n            outRgb = outRgb * (1.0 - bAlpha) + bCol;\n            outA = clamp(outA + bAlpha * (1.0 - outA), 0.0, 1.0);\n        }\n        return half4(half3(outRgb), half(outA));\n    }\n    float mask = 1.0 - smoothstep(-1.0, 0.9, dLens);\n    float edgeDist = max(-dLens, 0.0);\n    float2 n = sdRoundBoxNormal(rel, lensHalfSize, lensRadius);\n    float act = 0.48 + 0.52 * lift;\n    // Thick 30px-class curved crystal glass wall (~10.5dp)\n    float bezelW = min(lensRadius * 0.46, (8.5 + 3.5 * lift) * density);\n    float tBezel = clamp(1.0 - edgeDist / max(bezelW, 1.0), 0.0, 1.0);\n    // 100% optical water-drop magnification (~1.08x at rest -> ~1.22x when gliding!)\n    float interiorMag = 1.0 + (0.08 + 0.14 * lift) * (1.0 - tBezel * 0.65);\n    float2 magCoord = lensCenter + rel / interiorMag;\n    float refractCurve = pow(tBezel, 2.2);\n    float refractPx = (4.5 + 6.5 * lift) * density * refractCurve;\n    float disp = (1.6 + 2.2 * lift) * density * pow(tBezel, 1.35);\n    // 3-channel optical refraction sampling directly from yqc\n    float4 sR = sampleClamp(magCoord - n * (refractPx - disp));\n    float4 sG = sampleClamp(magCoord - n * (refractPx));\n    float4 sB = sampleClamp(magCoord - n * (refractPx + disp));\n    float sampleA = clamp(sG.a, 0.0, 1.0);\n    // Unpremultiply safely so clear translucent water glass NEVER turns murky black!\n    float3 colR = sR.a > 0.02 ? (sR.rgb / sR.a) : (isDark > 0.5 ? float3(0.14, 0.17, 0.22) : float3(0.92, 0.96, 1.0));\n    float3 colG = sG.a > 0.02 ? (sG.rgb / sG.a) : (isDark > 0.5 ? float3(0.14, 0.17, 0.22) : float3(0.92, 0.96, 1.0));\n    float3 colB = sB.a > 0.02 ? (sB.rgb / sB.a) : (isDark > 0.5 ? float3(0.14, 0.17, 0.22) : float3(0.92, 0.96, 1.0));\n    // Smooth amber-to-cyan blended chromatic refraction (no harsh raw RGB lines)\n    float3 refracted = float3(\n        colR.r * 0.72 + colG.r * 0.28,\n        colR.g * 0.18 + colG.g * 0.64 + colB.g * 0.18,\n        colG.b * 0.28 + colB.b * 0.72\n    );\n    // Water-droplet crystal lighting: hollow clear center, luminous glass meniscus rim!\n    float domeLift = (isDark > 0.5 ? 0.11 : 0.16) * (0.65 + 0.35 * (1.0 - tBezel)) * act;\n    float diag = clamp(-0.52 * (rel.x / max(lensHalfSize.x, 1.0)) - 0.85 * (rel.y / max(lensHalfSize.y, 1.0)), -1.0, 1.0);\n    float topSheen = pow(smoothstep(-0.20, 1.0, diag), 2.0) * (isDark > 0.5 ? 0.18 : 0.30) * act;\n    float botBounce = pow(smoothstep(-0.20, 1.0, -diag), 2.6) * (isDark > 0.5 ? 0.09 : 0.18) * act;\n    // 30% Iridescent Rainbow Glass Edge (\u0420\u0430\u0434\u0443\u0436\u043d\u044b\u0435 \u043a\u0440\u0430\u044f: 30% \u2014 smooth prismatic water rim!)\n    float anglePhase = atan(n.y, n.x) * 0.15915 + 0.5 + 0.14 * lift;\n    float3 prismCol = smoothRainbow(anglePhase);\n    float prismBand = smoothstep(0.38, 0.95, tBezel) * (1.0 - smoothstep(0.94, 1.0, tBezel));\n    float prismWeight = prismBand * (0.20 + 0.22 * lift) * (isDark > 0.5 ? 0.95 : 0.75);\n    // Razor-sharp Apple crystal specular Fresnel rim (bright top-left & bottom-right arcs!)\n    float sharpRim = 1.0 - smoothstep(0.0, 1.25 * density, edgeDist);\n    float innerGlow = (1.0 - smoothstep(0.0, 4.2 * density, edgeDist)) * 0.32;\n    float dirLight = 0.46 + 0.44 * max(0.0, dot(n, normalize(float2(-0.48, -0.88))))\n                          + 0.32 * max(0.0, dot(n, normalize(float2( 0.45,  0.89))));\n    float specRim = (sharpRim * 0.88 + innerGlow) * dirLight * (isDark > 0.5 ? 0.86 : 1.0);\n    // Clear translucent glass opacity (\u0417\u0430\u0442\u0435\u043c\u043d\u0435\u043d\u0438\u0435 14% \u2014 crystal see-through droplet!)\n    float edgeAlpha = clamp(0.46 + 0.22 * lift + specRim * 0.45 + prismWeight * 0.55, 0.0, 0.96);\n    float glassAlpha = clamp(max(sampleA, edgeAlpha), 0.0, 1.0);\n    float3 finalRgb = clamp(refracted + float3(domeLift + topSheen + botBounce + specRim) + prismCol * prismWeight, 0.0, 1.0);\n    float3 pmFinal = finalRgb * glassAlpha;\n    return half4(half3(mix(orig.rgb, pmFinal, mask)), half(mix(orig.a, glassAlpha, mask)));\n}\n"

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

    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, p0, Lher/mod/ModGlass$Api33LiquidGlass;->lastCx:F

    return-void
.end method

.method isAvailable()Z
    .locals 1

    invoke-direct {p0}, Lher/mod/ModGlass$Api33LiquidGlass;->ensureShader()Z

    move-result v0

    return v0
.end method

.method updateDropletLens(Landroid/view/View;Landroid/graphics/RectF;Landroid/graphics/RectF;FFFZZ)Z
    .locals 23

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move/from16 v3, p7

    if-eqz v0, :cond_3

    if-eqz p8, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v5

    if-le v5, v6, :cond_3

    invoke-direct {v1}, Lher/mod/ModGlass$Api33LiquidGlass;->ensureShader()Z

    move-result v5

    if-nez v5, :cond_0

    const/16 v22, 0x0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerX()F

    move-result v8

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v10

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float/2addr v10, v11

    const/high16 v12, 0x40800000    # 4.0f

    invoke-static {v12, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->height()F

    move-result v13

    mul-float/2addr v13, v11

    invoke-static {v12, v13}, Ljava/lang/Math;->max(FF)F

    move-result v12

    const/high16 v13, 0x3f800000    # 1.0f

    move/from16 v14, p5

    invoke-static {v13, v14}, Ljava/lang/Math;->min(FF)F

    move-result v14

    const/4 v15, 0x0

    invoke-static {v15, v14}, Ljava/lang/Math;->max(FF)F

    move-result v14

    move/from16 p8, v11

    iget-boolean v11, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z

    if-eqz v11, :cond_1

    iget-boolean v11, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastDark:Z

    if-ne v11, v3, :cond_1

    iget v11, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastW:F

    sub-float v11, v5, v11

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    cmpg-float v11, v11, p8

    if-gez v11, :cond_1

    iget v11, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastH:F

    sub-float v11, v7, v11

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    cmpg-float v11, v11, p8

    if-gez v11, :cond_1

    iget v11, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastCx:F

    sub-float v11, v8, v11

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const/high16 v16, 0x3e800000    # 0.25f

    cmpg-float v11, v11, v16

    if-gez v11, :cond_1

    iget v11, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastCy:F

    sub-float v11, v9, v11

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    cmpg-float v11, v11, v16

    if-gez v11, :cond_1

    iget v11, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastHw:F

    sub-float v11, v10, v11

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    cmpg-float v11, v11, v16

    if-gez v11, :cond_1

    iget v11, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastHh:F

    sub-float v11, v12, v11

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    cmpg-float v11, v11, v16

    if-gez v11, :cond_1

    iget v11, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastLift:F

    sub-float v11, v14, v11

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const v16, 0x3ba3d70a    # 0.005f

    cmpg-float v11, v11, v16

    if-gez v11, :cond_1

    return v6

    :cond_1
    :try_start_0
    iget-object v11, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v13, "resolution"

    invoke-virtual {v11, v13, v5, v7}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v11, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v17, "dockBounds"

    iget v13, v2, Landroid/graphics/RectF;->left:F

    iget v15, v2, Landroid/graphics/RectF;->top:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v22, 0x0

    :try_start_1
    iget v4, v2, Landroid/graphics/RectF;->right:F

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    move/from16 v21, v2

    move/from16 v20, v4

    move-object/from16 v16, v11

    move/from16 v18, v13

    move/from16 v19, v15

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    iget-object v2, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v4, "lensCenter"

    invoke-virtual {v2, v4, v8, v9}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v2, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v4, "lensHalfSize"

    invoke-virtual {v2, v4, v10, v12}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v2, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v4, "lensRadius"

    invoke-static {v10, v12}, Ljava/lang/Math;->min(FF)F

    move-result v11

    move/from16 v13, p4

    invoke-static {v13, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    const/high16 v13, 0x40000000    # 2.0f

    invoke-static {v13, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    invoke-virtual {v2, v4, v11}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v2, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v4, "lift"

    invoke-virtual {v2, v4, v14}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v2, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v4, "density"

    move/from16 v11, p6

    invoke-virtual {v2, v4, v11}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v2, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v4, "isDark"

    if-eqz v3, :cond_2

    const/high16 v13, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_2
    const/4 v13, 0x0

    :goto_0
    invoke-virtual {v2, v4, v13}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v2, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lensShader:Landroid/graphics/RuntimeShader;

    const-string v4, "content"

    invoke-static {v2, v4}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, v1, Lher/mod/ModGlass$Api33LiquidGlass;->targetRef:Ljava/lang/ref/WeakReference;

    iput-boolean v6, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z

    iput v5, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastW:F

    iput v7, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastH:F

    iput v8, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastCx:F

    iput v9, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastCy:F

    iput v10, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastHw:F

    iput v12, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastHh:F

    iput v14, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastLift:F

    iput-boolean v3, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastDark:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return v6

    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception v0

    const/16 v22, 0x0

    :goto_1
    return v22

    :cond_3
    const/16 v22, 0x0

    :goto_2
    if-eqz v0, :cond_4

    iget-boolean v2, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z

    if-eqz v2, :cond_4

    const/4 v2, 0x0

    :try_start_2
    invoke-virtual {v0, v2}, Landroid/view/View;->setRenderEffect(Landroid/graphics/RenderEffect;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    :cond_4
    :goto_3
    move/from16 v2, v22

    iput-boolean v2, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lensApplied:Z

    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, v1, Lher/mod/ModGlass$Api33LiquidGlass;->lastCx:F

    return v2
.end method
