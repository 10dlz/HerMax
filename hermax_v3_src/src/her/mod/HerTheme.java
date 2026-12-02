package her.mod;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Color;
import java.util.Locale;

/**
 * Material You 3 + Google Pixel Dark/Light/AMOLED theme token system for HerMax.
 * Eliminates harsh purple outlines, uses neutral matte surfaces (#121316 / #1C1E22 / #282A30),
 * expressive tonal Hero containers (Pixel Lime default + Blossom Android 12 + 6 curated presets + Custom RGB/Monet),
 * and harmonious 40dp pastel icon category badges.
 */
public final class HerTheme {
    public final String id;
    public final String name;
    public final int bgCanvas;
    public final int surfaceCard;
    public final int surfaceElevated;
    public final int primaryContainer;
    public final int primaryAccent;
    public final int onPrimaryAccent;
    public final int secondarySoft;
    public final int textPrimary;
    public final int textSecondary;
    public final int badgeTint;
    public final int badgeBg;
    public final int dockBg;
    public final int dockPillBg;
    public final int strokeSubtle;
    public final int glassTint;
    public final int glassActivePill;
    public final int glassRimTop;
    public final int glassRimBottom;
    public final boolean isDark;
    public final boolean isAmoled;

    // Expressive Material You 3 Hero & Category tokens
    public final int heroBg;
    public final int heroTextPrimary;
    public final int heroTextSecondary;
    public final int heroButtonBg;
    public final int heroButtonText;
    public final int dividerColor;
    public final int flameBg;
    public final int flameInk;
    public final int[] categoryBg;
    public final int[] categoryFg;

    private static volatile int cachedCustomSeed = 0xFFCBE96B;

    private HerTheme(
            String id,
            String name,
            int bgCanvas,
            int surfaceCard,
            int surfaceElevated,
            int primaryContainer,
            int primaryAccent,
            int onPrimaryAccent,
            int secondarySoft,
            int textPrimary,
            int textSecondary,
            int badgeTint,
            int badgeBg,
            int dockBg,
            int dockPillBg,
            int strokeSubtle,
            int glassTint,
            int glassActivePill,
            int glassRimTop,
            int glassRimBottom,
            boolean isDark,
            boolean isAmoled,
            int heroBg,
            int heroTextPrimary,
            int heroTextSecondary,
            int heroButtonBg,
            int heroButtonText,
            int dividerColor,
            int flameBg,
            int flameInk,
            int[] categoryBg,
            int[] categoryFg) {
        this.id = id;
        this.name = name;
        this.bgCanvas = bgCanvas;
        this.surfaceCard = surfaceCard;
        this.surfaceElevated = surfaceElevated;
        this.primaryContainer = primaryContainer;
        this.primaryAccent = primaryAccent;
        this.onPrimaryAccent = onPrimaryAccent;
        this.secondarySoft = secondarySoft;
        this.textPrimary = textPrimary;
        this.textSecondary = textSecondary;
        this.badgeTint = badgeTint;
        this.badgeBg = badgeBg;
        this.dockBg = dockBg;
        this.dockPillBg = dockPillBg;
        this.strokeSubtle = strokeSubtle;
        this.glassTint = glassTint;
        this.glassActivePill = glassActivePill;
        this.glassRimTop = glassRimTop;
        this.glassRimBottom = glassRimBottom;
        this.isDark = isDark;
        this.isAmoled = isAmoled;
        this.heroBg = heroBg;
        this.heroTextPrimary = heroTextPrimary;
        this.heroTextSecondary = heroTextSecondary;
        this.heroButtonBg = heroButtonBg;
        this.heroButtonText = heroButtonText;
        this.dividerColor = dividerColor;
        this.flameBg = flameBg;
        this.flameInk = flameInk;
        this.categoryBg = categoryBg;
        this.categoryFg = categoryFg;
    }

    public int catBg(int index) {
        if (categoryBg == null || categoryBg.length == 0) return primaryContainer;
        return categoryBg[Math.abs(index) % categoryBg.length];
    }

    public int catFg(int index) {
        if (categoryFg == null || categoryFg.length == 0) return primaryAccent;
        return categoryFg[Math.abs(index) % categoryFg.length];
    }

    public static String normalizePresetId(String raw) {
        if (raw == null) return "pixel";
        String k = raw.trim().toLowerCase(Locale.ROOT);
        if (k.isEmpty() || "default".equals(k)) return "pixel";
        if ("gold".equals(k)) return "amber";
        if ("sage".equals(k)) return "emerald";
        return k;
    }

    public static String getThemePreset(Context ctx) {
        String raw = ModPrefs.getStr(ctx, "theme_mode", "pixel");
        return normalizePresetId(raw);
    }

    public static String getPolarityMode(Context ctx) {
        String p = ModPrefs.getStr(ctx, "theme_polarity", "auto");
        return (p == null || p.trim().isEmpty()) ? "auto" : p.trim().toLowerCase(Locale.ROOT);
    }

    public static boolean resolveIsDark(Context ctx) {
        String pol = getPolarityMode(ctx);
        if ("dark".equals(pol) || "amoled".equals(pol)) return true;
        if ("light".equals(pol)) return false;
        if (ctx != null) {
            try {
                int night = ctx.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK;
                if (night == Configuration.UI_MODE_NIGHT_YES) return true;
                if (night == Configuration.UI_MODE_NIGHT_NO) return false;
            } catch (Throwable ignored) {}
            try {
                return ModPrefs.isDarkMode(ctx);
            } catch (Throwable ignored) {}
        }
        return true;
    }

    public static boolean isAmoled(Context ctx) {
        return "amoled".equals(getPolarityMode(ctx));
    }

    public static boolean isTotalGlass(Context ctx) {
        return ModPrefs.getBool(ctx, "total_glass", false);
    }

    public static int getCustomSeed(Context ctx) {
        int val = ModPrefs.getInt(ctx, "custom_accent_color", 0);
        if (val != 0) {
            cachedCustomSeed = val | 0xFF000000;
            return cachedCustomSeed;
        }
        int seed = ModPrefs.getInt(ctx, "monet_seed", 0);
        if (seed != 0) {
            cachedCustomSeed = seed | 0xFF000000;
            return cachedCustomSeed;
        }
        return cachedCustomSeed;
    }

    public static HerTheme resolve(Context ctx) {
        String preset = getThemePreset(ctx);
        boolean dark = resolveIsDark(ctx);
        boolean amoled = isAmoled(ctx) && dark;
        int customSeed = getCustomSeed(ctx);

        HerTheme base;
        if ("blossom".equals(preset)) {
            base = dark ? blossomDark() : blossomLight();
        } else if ("ocean".equals(preset)) {
            base = dark ? oceanDark() : oceanLight();
        } else if ("emerald".equals(preset)) {
            base = dark ? sageDark() : sageLight();
        } else if ("lavender".equals(preset)) {
            base = dark ? lavenderDark() : lavenderLight();
        } else if ("violet".equals(preset)) {
            base = dark ? violetDark() : violetLight();
        } else if ("amber".equals(preset)) {
            base = dark ? amberDark() : amberLight();
        } else if ("mono".equals(preset)) {
            base = dark ? monoDark() : monoLight();
        } else if ("custom".equals(preset)) {
            base = fromAccentSeed(customSeed, dark, "Monet");
        } else {
            base = dark ? pixelDark() : pixelLight();
        }

        if (amoled) {
            base = base.asAmoled();
        }
        return base;
    }

    private HerTheme asAmoled() {
        return new HerTheme(
                id, name + " AMOLED",
                0xFF000000, 0xFF101114, 0xFF1A1C20,
                primaryContainer, primaryAccent, onPrimaryAccent, secondarySoft,
                textPrimary, textSecondary, badgeTint, badgeBg,
                0xE60B0C0E, dockPillBg, 0x22FFFFFF,
                0x740C0D10, glassActivePill, glassRimTop, glassRimBottom,
                true, true,
                heroBg, heroTextPrimary, heroTextSecondary, heroButtonBg, heroButtonText,
                0x1FFFFFFF, flameBg, flameInk, categoryBg, categoryFg);
    }

    public ModPrefs.Palette toLegacyPalette(Context ctx) {
        return new ModPrefs.Palette(
                isDark,
                bgCanvas,
                surfaceCard,
                surfaceElevated,
                primaryAccent,
                primaryContainer,
                onPrimaryAccent,
                textPrimary,
                textSecondary,
                flameBg,
                flameInk);
    }

    public static int recolorArgb(int argb, String mode, boolean isDark) {
        int a = (argb >>> 24) & 0xFF;
        if (argb == 0 || a < 5) return argb;
        String cleanMode = normalizePresetId(mode);
        if ("default".equalsIgnoreCase(mode)) return argb;

        float[] hsv = new float[3];
        Color.colorToHSV(argb, hsv);
        float h = hsv[0];
        float s = hsv[1];
        float v = hsv[2];

        // Neutralize cold purple-tinted dark grays into Pixel matte neutral slate
        if (isDark && s >= 0.04f && s <= 0.22f && h >= 225f && h <= 295f && v <= 0.26f) {
            hsv[0] = 220f;
            hsv[1] = 0.14f;
            return Color.HSVToColor(a, hsv);
        }

        if (s <= 0.14f) return argb;

        // Only shift app primary blues / indigos / purples; keep green/red semantic statuses intact
        boolean isBrandHue = (h >= 180f && h <= 295f);
        if (!isBrandHue) return argb;

        if ("mono".equals(cleanMode)) {
            hsv[0] = 220f;
            hsv[1] = Math.min(s, 0.05f);
            if (isDark && s > 0.45f) hsv[2] = Math.min(0.90f, Math.max(0.76f, v));
            if (!isDark && s > 0.45f) hsv[2] = Math.min(0.28f, Math.max(0.14f, v * 0.45f));
            return Color.HSVToColor(a, hsv);
        }

        float targetHue;
        float satMult;
        if ("pixel".equals(cleanMode)) {
            targetHue = 76f;
            satMult = 0.65f;
        } else if ("blossom".equals(cleanMode)) {
            targetHue = 4f;
            satMult = 0.42f;
        } else if ("ocean".equals(cleanMode)) {
            targetHue = 210f;
            satMult = 0.65f;
        } else if ("emerald".equals(cleanMode)) {
            targetHue = 156f;
            satMult = 0.58f;
        } else if ("lavender".equals(cleanMode)) {
            targetHue = 256f;
            satMult = 0.52f;
        } else if ("violet".equals(cleanMode)) {
            targetHue = 264f;
            satMult = 0.62f;
        } else if ("amber".equals(cleanMode)) {
            targetHue = 38f;
            satMult = 0.68f;
        } else if ("custom".equals(cleanMode)) {
            float[] sh = new float[3];
            Color.colorToHSV(cachedCustomSeed, sh);
            targetHue = sh[0];
            satMult = Math.max(0.30f, Math.min(0.85f, sh[1]));
        } else {
            return argb;
        }

        hsv[0] = targetHue;
        hsv[1] = Math.min(0.82f, Math.max(0.18f, s * satMult + 0.16f));
        return Color.HSVToColor(a, hsv);
    }

    public static int[] defaultCatBg(boolean dark) {
        return dark
                ? new int[]{0xFF334218, 0xFF1F3852, 0xFF472F31, 0xFF42341A, 0xFF1D3E32, 0xFF342B4F, 0xFF282C34}
                : new int[]{0xFFE3F5AA, 0xFFD2E8FF, 0xFFFFDAD8, 0xFFFFEAC0, 0xFFCCF2E0, 0xFFE9DDFF, 0xFFE6E9F0};
    }

    public static int[] defaultCatFg(boolean dark) {
        return dark
                ? new int[]{0xFFCBE96B, 0xFF8CC4FF, 0xFFF2B8B5, 0xFFF4C56A, 0xFF80DFBA, 0xFFD0BCFF, 0xFFC8CDD8}
                : new int[]{0xFF3C5300, 0xFF145896, 0xFF8D3E3B, 0xFF845500, 0xFF146446, 0xFF5D42A6, 0xFF3E4452};
    }

    public static HerTheme fromAccentSeed(int seedColor, boolean dark, String customTitle) {
        float[] hsv = new float[3];
        Color.colorToHSV(seedColor | 0xFF000000, hsv);
        float hue = hsv[0];
        float sat = Math.max(0.18f, Math.min(0.88f, hsv[1]));
        String name = (customTitle == null || customTitle.trim().isEmpty()) ? "Monet" : customTitle;

        if (dark) {
            int bg = Color.HSVToColor(new float[]{hue, 0.08f, 0.085f});
            int card = Color.HSVToColor(new float[]{hue, 0.09f, 0.125f});
            int elev = Color.HSVToColor(new float[]{hue, 0.10f, 0.175f});
            int accent = Color.HSVToColor(new float[]{hue, Math.min(0.68f, sat * 0.72f + 0.18f), 0.94f});
            int container = Color.HSVToColor(new float[]{hue, Math.min(0.60f, sat * 0.72f), 0.30f});
            boolean brightAccent = luminance(accent) > 0.56f;
            int onAccent = brightAccent
                    ? Color.HSVToColor(new float[]{hue, 0.75f, 0.15f})
                    : 0xFFFFFFFF;
            int heroBg = blend(accent, 0xFFFFFFFF, 0.10f);
            boolean heroLight = luminance(heroBg) > 0.52f;
            int heroTxt = heroLight ? Color.HSVToColor(new float[]{hue, 0.68f, 0.14f}) : 0xFFFFFFFF;
            int heroSub = heroLight ? Color.HSVToColor(new float[]{hue, 0.45f, 0.30f}) : 0xFFEAECEF;
            int heroBtnBg = heroLight ? Color.HSVToColor(new float[]{hue, 0.62f, 0.18f}) : 0xFFFFFFFF;
            int heroBtnTxt = heroLight ? blend(accent, 0xFFFFFFFF, 0.55f) : Color.HSVToColor(new float[]{hue, 0.65f, 0.16f});
            return new HerTheme(
                    "custom", name, bg, card, elev, container, accent, onAccent,
                    blend(accent, 0xFFFFFFFF, 0.45f), 0xFFECEEF2, 0xFFA2A6AE,
                    blend(accent, 0xFFFFFFFF, 0.40f), container,
                    (card & 0x00FFFFFF) | 0xDF000000, (accent & 0x00FFFFFF) | 0x42000000,
                    0x26FFFFFF, (bg & 0x00FFFFFF) | 0x76000000, (accent & 0x00FFFFFF) | 0x5E000000,
                    0x55FFFFFF, (accent & 0x00FFFFFF) | 0x2F000000, true, false,
                    heroBg, heroTxt, heroSub, heroBtnBg, heroBtnTxt,
                    0x1AFFFFFF, 0xFF3E2918, 0xFFFFC178, defaultCatBg(true), defaultCatFg(true));
        } else {
            int bg = Color.HSVToColor(new float[]{hue, 0.04f, 0.985f});
            int card = Color.HSVToColor(new float[]{hue, 0.06f, 0.955f});
            int elev = Color.HSVToColor(new float[]{hue, 0.08f, 0.915f});
            int accent = Color.HSVToColor(new float[]{hue, Math.min(0.84f, sat * 0.85f + 0.18f), 0.62f});
            int container = Color.HSVToColor(new float[]{hue, Math.min(0.34f, sat * 0.45f), 0.96f});
            int heroBg = Color.HSVToColor(new float[]{hue, Math.min(0.32f, sat * 0.44f), 0.96f});
            int heroTxt = Color.HSVToColor(new float[]{hue, 0.68f, 0.16f});
            int heroSub = Color.HSVToColor(new float[]{hue, 0.42f, 0.34f});
            return new HerTheme(
                    "custom", name, bg, card, elev, container, accent, 0xFFFFFFFF,
                    Color.HSVToColor(new float[]{hue, 0.65f, 0.40f}), 0xFF1A1C1E, 0xFF5D6067,
                    accent, container,
                    (card & 0x00FFFFFF) | 0xEA000000, (container & 0x00FFFFFF) | 0xEE000000,
                    (accent & 0x00FFFFFF) | 0x22000000, (card & 0x00FFFFFF) | 0x8C000000,
                    (accent & 0x00FFFFFF) | 0x44000000, 0xCCFFFFFF, (accent & 0x00FFFFFF) | 0x33000000,
                    false, false,
                    heroBg, heroTxt, heroSub, accent, 0xFFFFFFFF,
                    0x15000000, 0xFFFFE4C2, 0xFFAD5600, defaultCatBg(false), defaultCatFg(false));
        }
    }

    private static int blend(int c1, int c2, float t) {
        float k = Math.max(0f, Math.min(1f, t));
        int r = Math.round(Color.red(c1) + (Color.red(c2) - Color.red(c1)) * k);
        int g = Math.round(Color.green(c1) + (Color.green(c2) - Color.green(c1)) * k);
        int b = Math.round(Color.blue(c1) + (Color.blue(c2) - Color.blue(c1)) * k);
        return Color.rgb(r, g, b);
    }

    private static float luminance(int c) {
        return (0.299f * Color.red(c) + 0.587f * Color.green(c) + 0.114f * Color.blue(c)) / 255f;
    }

    public static HerTheme pixelDark() {
        return new HerTheme(
                "pixel", "Pixel Lime",
                0xFF121316, 0xFF1C1E22, 0xFF282A30,
                0xFF374719, 0xFFC8E86B, 0xFF1B2404, 0xFFE3F5AA,
                0xFFECEEF2, 0xFFA2A6AE,
                0xFFDFF49B, 0xFF324016,
                0xE0181A1E, 0x44C8E86B, 0x28FFFFFF,
                0x74181A1E, 0x5EC8E86B, 0x58FFFFFF, 0x30C8E86B, true, false,
                0xFFCBE96B, 0xFF1A2203, 0xFF3D4B16, 0xFF1B2304, 0xFFE8FA9C,
                0x1AFFFFFF, 0xFF3A2D14, 0xFFFFC166, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme pixelLight() {
        return new HerTheme(
                "pixel", "Pixel Lime",
                0xFFFBF9F5, 0xFFF2F0EA, 0xFFE7E4DC,
                0xFFDFF39C, 0xFF4C6600, 0xFFFFFFFF, 0xFF374A00,
                0xFF1A1C18, 0xFF5D6057,
                0xFF3B5100, 0xFFE5F6A8,
                0xEAFAF8F3, 0xFFD9EE90, 0x20000000,
                0x8CF4F2EC, 0x444C6600, 0xCCFFFFFF, 0x334C6600, false, false,
                0xFFDDF68A, 0xFF192202, 0xFF425317, 0xFF2B3B00, 0xFFF0FFBA,
                0x15000000, 0xFFFFE5BD, 0xFFB05600, defaultCatBg(false), defaultCatFg(false));
    }

    public static HerTheme blossomDark() {
        return new HerTheme(
                "blossom", "Blossom",
                0xFF161213, 0xFF211B1C, 0xFF2D2526,
                0xFF5A3535, 0xFFF2B8B5, 0xFF3E1918, 0xFFF6D9B2,
                0xFFF5ECEC, 0xFFB8A9A9,
                0xFFFFDAD8, 0xFF583333,
                0xE01C1718, 0x44F2B8B5, 0x28F2B8B5,
                0x741C1718, 0x5EF2B8B5, 0x58FFFFFF, 0x30F2B8B5, true, false,
                0xFFF2B8B5, 0xFF331413, 0xFF57302E, 0xFF331413, 0xFFFFE5E3,
                0x1AF5E5E5, 0xFF46271C, 0xFFFFBA92, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme blossomLight() {
        return new HerTheme(
                "blossom", "Blossom",
                0xFFFFF8F7, 0xFFF9EEEC, 0xFFF1E2E0,
                0xFFFFDAD8, 0xFF8C4A47, 0xFFFFFFFF, 0xFF705829,
                0xFF231919, 0xFF6B5958,
                0xFF733330, 0xFFFFDAD8,
                0xEAFBF1F0, 0xFFFCDAD8, 0x208C4A47,
                0x8CFCF3F2, 0x448C4A47, 0xCCFFFFFF, 0x338C4A47, false, false,
                0xFFFAD8D5, 0xFF3A1816, 0xFF643B39, 0xFF7A3835, 0xFFFFF3F2,
                0x15000000, 0xFFFFDFD1, 0xFFB2491F, defaultCatBg(false), defaultCatFg(false));
    }

    public static HerTheme oceanDark() {
        return new HerTheme(
                "ocean", "Ocean",
                0xFF10141A, 0xFF192028, 0xFF242D38,
                0xFF1E3D5E, 0xFF8CC4FF, 0xFF0A213B, 0xFFB8DEFF,
                0xFFEAF1FA, 0xFF98A8BC,
                0xFFCBE5FF, 0xFF234263,
                0xE0151C24, 0x448CC4FF, 0x288CC4FF,
                0x74151C24, 0x5E8CC4FF, 0x58FFFFFF, 0x308CC4FF, true, false,
                0xFFA4D1FF, 0xFF07213B, 0xFF204366, 0xFF0B2745, 0xFFD9EDFF,
                0x1AFFFFFF, 0xFF332618, 0xFFFFBF73, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme oceanLight() {
        return new HerTheme(
                "ocean", "Ocean",
                0xFFF6F9FD, 0xFFECF2F9, 0xFFE1E9F4,
                0xFFCBE4FF, 0xFF1B64A6, 0xFFFFFFFF, 0xFF24527A,
                0xFF121A24, 0xFF536377,
                0xFF14528A, 0xFFD5E9FF,
                0xEAEEF4FB, 0xFFCBE4FF, 0x201B64A6,
                0x8CF2F6FB, 0x441B64A6, 0xCCFFFFFF, 0x331B64A6, false, false,
                0xFFCFE6FF, 0xFF0B2947, 0xFF284F78, 0xFF155794, 0xFFFFFFFF,
                0x15000000, 0xFFFFE5C2, 0xFFB05800, defaultCatBg(false), defaultCatFg(false));
    }

    public static HerTheme sageDark() {
        return new HerTheme(
                "emerald", "Sage",
                0xFF101513, 0xFF19211D, 0xFF232E29,
                0xFF1F4738, 0xFF80DFBA, 0xFF07281C, 0xFFBDEFD9,
                0xFFEBF5F0, 0xFF96ADA3,
                0xFFC3F4DF, 0xFF1F4536,
                0xE0151D19, 0x4480DFBA, 0x2880DFBA,
                0x74151D19, 0x5E80DFBA, 0x58FFFFFF, 0x3080DFBA, true, false,
                0xFF93E7C5, 0xFF07291C, 0xFF1E4C39, 0xFF0B3022, 0xFFD9FFF0,
                0x1AFFFFFF, 0xFF3B2C16, 0xFFFFC166, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme sageLight() {
        return new HerTheme(
                "emerald", "Sage",
                0xFFF6FAF7, 0xFFEBF3EE, 0xFFE0EBE4,
                0xFFC2EED9, 0xFF1B6C4E, 0xFFFFFFFF, 0xFF235643,
                0xFF131D18, 0xFF50645B,
                0xFF14583F, 0xFFCCF2DF,
                0xEAEDF5F0, 0xFFC2EED9, 0x201B6C4E,
                0x8CF2F8F4, 0x441B6C4E, 0xCCFFFFFF, 0x331B6C4E, false, false,
                0xFFC7F2DC, 0xFF0A2E20, 0xFF255441, 0xFF166146, 0xFFFFFFFF,
                0x15000000, 0xFFFFE5BD, 0xFFAF5700, defaultCatBg(false), defaultCatFg(false));
    }

    public static HerTheme lavenderDark() {
        return new HerTheme(
                "lavender", "Lavender",
                0xFF131317, 0xFF1D1D23, 0xFF282831,
                0xFF3D315C, 0xFFD0BCFF, 0xFF26174B, 0xFFEADDFF,
                0xFFEFEBF7, 0xFFA49EB3,
                0xFFEADDFF, 0xFF3E325D,
                0xE0191820, 0x44D0BCFF, 0x28D0BCFF,
                0x74191820, 0x5ED0BCFF, 0x58FFFFFF, 0x30D0BCFF, true, false,
                0xFFD4C4FF, 0xFF241645, 0xFF473770, 0xFF2B1C52, 0xFFF1EBFF,
                0x1AFFFFFF, 0xFF3F2B1A, 0xFFFFBF70, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme lavenderLight() {
        return new HerTheme(
                "lavender", "Lavender",
                0xFFFBF9FE, 0xFFF2EEF9, 0xFFE8E2F3,
                0xFFE5DAFB, 0xFF6247AA, 0xFFFFFFFF, 0xFF4E398A,
                0xFF1B1922, 0xFF5E5A6C,
                0xFF4E3494, 0xFFEADDFF,
                0xEAF4F1FA, 0xFFE3D7FA, 0x206247AA,
                0x8CF8F5FD, 0x446247AA, 0xCCFFFFFF, 0x336247AA, false, false,
                0xFFE7DDFF, 0xFF241546, 0xFF4D3C7A, 0xFF573EA0, 0xFFFFFFFF,
                0x15000000, 0xFFFFE5BD, 0xFFB05800, defaultCatBg(false), defaultCatFg(false));
    }

    public static HerTheme violetDark() {
        return new HerTheme(
                "violet", "Violet",
                0xFF131317, 0xFF1D1D23, 0xFF272730,
                0xFF3F2E6B, 0xFFB89DF8, 0xFF211245, 0xFFDFD1FF,
                0xFFEFEBF9, 0xFFA49EB4,
                0xFFE5DBFF, 0xFF3B2B63,
                0xE018181F, 0x44B89DF8, 0x28B89DF8,
                0x7418181F, 0x5EB89DF8, 0x58FFFFFF, 0x30B89DF8, true, false,
                0xFFCBB8FC, 0xFF211342, 0xFF42316B, 0xFF25154B, 0xFFF2ECFF,
                0x1AFFFFFF, 0xFF3F2B1A, 0xFFFFBF70, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme violetLight() {
        return lavenderLight();
    }

    public static HerTheme amberDark() {
        return new HerTheme(
                "amber", "Gold",
                0xFF151310, 0xFF201C17, 0xFF2C2720,
                0xFF4D3B19, 0xFFF4C56A, 0xFF2F2004, 0xFFFBE1AC,
                0xFFF5F0E6, 0xFFB0A695,
                0xFFFFE7B8, 0xFF4B3917,
                0xE01B1813, 0x44F4C56A, 0x28F4C56A,
                0x741B1813, 0x5EF4C56A, 0x58FFFFFF, 0x30F4C56A, true, false,
                0xFFF5CA76, 0xFF2B1C03, 0xFF533C13, 0xFF332204, 0xFFFFEFC7,
                0x1AFFFFFF, 0xFF442A12, 0xFFFFC166, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme amberLight() {
        return new HerTheme(
                "amber", "Gold",
                0xFFFDFBF6, 0xFFF5F0E5, 0xFFEBE4D4,
                0xFFFFE4AE, 0xFF8C5D00, 0xFFFFFFFF, 0xFF6B4800,
                0xFF211C13, 0xFF665D4E,
                0xFF704A00, 0xFFFFE8BB,
                0xEAF6F1E8, 0xFFFFE4AE, 0x208C5D00,
                0x8CFAF6EE, 0x448C5D00, 0xCCFFFFFF, 0x338C5D00, false, false,
                0xFFFFE5B2, 0xFF2D1E00, 0xFF5D4210, 0xFF7E5400, 0xFFFFFFFF,
                0x15000000, 0xFFFFE1B0, 0xFFA65200, defaultCatBg(false), defaultCatFg(false));
    }

    public static HerTheme monoDark() {
        return new HerTheme(
                "mono", "Mono",
                0xFF101113, 0xFF1A1B1E, 0xFF26272B,
                0xFF32343A, 0xFFE3E5EA, 0xFF141518, 0xFFC8CAD1,
                0xFFF4F5F7, 0xFF9EA1AA,
                0xFFFFFFFF, 0xFF303238,
                0xE016171A, 0x44FFFFFF, 0x26D8DAE0,
                0x74141518, 0x55FFFFFF, 0x66FFFFFF, 0x30D8DAE0, true, false,
                0xFFE1E3E8, 0xFF151618, 0xFF3E4046, 0xFF17181B, 0xFFF4F5F7,
                0x1AFFFFFF, 0xFF2D2E34, 0xFFE8EAEE, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme monoLight() {
        return new HerTheme(
                "mono", "Mono",
                0xFFFAFAFB, 0xFFF0F1F4, 0xFFE4E6EB,
                0xFFD8DBE2, 0xFF222429, 0xFFFFFFFF, 0xFF454850,
                0xFF141518, 0xFF5D6068,
                0xFF222429, 0xFFDFE2E8,
                0xEAF1F2F5, 0xFFD9DCE3, 0x20222429,
                0x8CF5F6F8, 0x44222429, 0xCCFFFFFF, 0x33222429, false, false,
                0xFFE3E5EC, 0xFF16171A, 0xFF464950, 0xFF24262B, 0xFFFFFFFF,
                0x15000000, 0xFFE3E5EC, 0xFF24262B, defaultCatBg(false), defaultCatFg(false));
    }
}
