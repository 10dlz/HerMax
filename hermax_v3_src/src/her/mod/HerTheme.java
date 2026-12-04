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
        if (raw == null) return "violet";
        String k = raw.trim().toLowerCase(Locale.ROOT);
        if (k.isEmpty() || "default".equals(k)) return "violet";
        if ("gold".equals(k)) return "amber";
        if ("sage".equals(k)) return "emerald";
        return k;
    }

    public static String getThemePreset(Context ctx) {
        String raw = ModPrefs.getStr(ctx, "theme_mode", "violet");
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
        return bySpec(preset, dark, amoled, customSeed);
    }

    public static HerTheme bySpec(String rawPreset, boolean dark, boolean amoled, int customSeed) {
        String preset = normalizePresetId(rawPreset);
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
            base = fromAccentSeed(customSeed != 0 ? customSeed : 0xFF6750A4, dark, "Monet");
        } else {
            base = dark ? pixelDark() : pixelLight();
        }

        if (amoled && dark) {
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

        // Neutralize cold purple-tinted dark grays into the active website surface hue
        if (isDark && s >= 0.04f && s <= 0.24f && h >= 220f && h <= 295f && v <= 0.28f) {
            if ("violet".equals(cleanMode) || "lavender".equals(cleanMode)) {
                hsv[0] = 262f;
                hsv[1] = 0.16f;
            } else if ("ocean".equals(cleanMode)) {
                hsv[0] = 210f;
                hsv[1] = 0.18f;
            } else if ("emerald".equals(cleanMode)) {
                hsv[0] = 142f;
                hsv[1] = 0.14f;
            } else if ("mono".equals(cleanMode)) {
                hsv[0] = 240f;
                hsv[1] = 0.04f;
            } else {
                hsv[0] = 220f;
                hsv[1] = 0.14f;
            }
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
            int heroBg = blend(card, container, 0.56f);
            int heroTxt = 0xFFECEEF2;
            int heroSub = 0xFFA2A6AE;
            return new HerTheme(
                    "custom", name, bg, card, elev, container, accent, onAccent,
                    container, 0xFFECEEF2, 0xFFA2A6AE,
                    blend(accent, 0xFFFFFFFF, 0.40f), container,
                    (card & 0x00FFFFFF) | 0xDF000000, (accent & 0x00FFFFFF) | 0x42000000,
                    (elev & 0x00FFFFFF) | 0xB8000000, (bg & 0x00FFFFFF) | 0x76000000, (accent & 0x00FFFFFF) | 0x5E000000,
                    0x55FFFFFF, (accent & 0x00FFFFFF) | 0x2F000000, true, false,
                    heroBg, heroTxt, heroSub, accent, onAccent,
                    0x1AFFFFFF, 0xFF3E2918, 0xFFFFC178, defaultCatBg(true), defaultCatFg(true));
        } else {
            int bg = Color.HSVToColor(new float[]{hue, 0.04f, 0.985f});
            int card = 0xFFFFFFFF;
            int elev = Color.HSVToColor(new float[]{hue, 0.06f, 0.935f});
            int accent = Color.HSVToColor(new float[]{hue, Math.min(0.84f, sat * 0.85f + 0.18f), 0.62f});
            int container = Color.HSVToColor(new float[]{hue, Math.min(0.34f, sat * 0.45f), 0.96f});
            int heroBg = blend(card, container, 0.72f);
            int heroTxt = 0xFF1A1C1E;
            int heroSub = 0xFF5D6067;
            return new HerTheme(
                    "custom", name, bg, card, elev, container, accent, 0xFFFFFFFF,
                    container, 0xFF1A1C1E, 0xFF5D6067,
                    accent, container,
                    (card & 0x00FFFFFF) | 0xEA000000, (container & 0x00FFFFFF) | 0xEE000000,
                    (elev & 0x00FFFFFF) | 0xB8000000, (card & 0x00FFFFFF) | 0x8C000000,
                    (accent & 0x00FFFFFF) | 0x44000000, 0xCCFFFFFF, (accent & 0x00FFFFFF) | 0x33000000,
                    false, false,
                    heroBg, heroTxt, heroSub, accent, 0xFFFFFFFF,
                    0x15000000, 0xFFFFE4C2, 0xFFAD5600, defaultCatBg(false), defaultCatFg(false));
        }
    }

    public static int blend(int c1, int c2, float t) {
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
                0xE0181A1E, 0x44C8E86B, 0x60384028,
                0x74181A1E, 0x5EC8E86B, 0x58FFFFFF, 0x30C8E86B, true, false,
                0xFF2B3519, 0xFFECEEF2, 0xFFA2A6AE, 0xFFC8E86B, 0xFF1B2404,
                0x1AFFFFFF, 0xFF3A2D14, 0xFFFFC166, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme pixelLight() {
        return new HerTheme(
                "pixel", "Pixel Lime",
                0xFFFBF9F5, 0xFFFFFFFF, 0xFFF2F0EA,
                0xFFDFF39C, 0xFF4C6600, 0xFFFFFFFF, 0xFFE8EFE0,
                0xFF1A1C18, 0xFF5D6057,
                0xFF3B5100, 0xFFE5F6A8,
                0xEAFAF8F3, 0xFFD9EE90, 0xB8C6C8BA,
                0x8CF4F2EC, 0x444C6600, 0xCCFFFFFF, 0x334C6600, false, false,
                0xFFDFF39C, 0xFF1A1C18, 0xFF4B5240, 0xFF4C6600, 0xFFFFFFFF,
                0x15000000, 0xFFFFE5BD, 0xFFB05600, defaultCatBg(false), defaultCatFg(false));
    }

    public static HerTheme blossomDark() {
        return new HerTheme(
                "blossom", "Blossom",
                0xFF161213, 0xFF211B1C, 0xFF2D2526,
                0xFF5A3535, 0xFFF2B8B5, 0xFF3E1918, 0xFF462A2C,
                0xFFF5ECEC, 0xFFB8A9A9,
                0xFFFFDAD8, 0xFF583333,
                0xE01C1718, 0x44F2B8B5, 0xB84A383A,
                0x741C1718, 0x5EF2B8B5, 0x58FFFFFF, 0x30F2B8B5, true, false,
                0xFF442728, 0xFFF5ECEC, 0xFFB8A9A9, 0xFFF2B8B5, 0xFF3E1918,
                0x1AF5E5E5, 0xFF46271C, 0xFFFFBA92, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme blossomLight() {
        return new HerTheme(
                "blossom", "Blossom",
                0xFFFFF8F7, 0xFFFFFFFF, 0xFFF5EAE8,
                0xFFFFDAD8, 0xFF8C4A47, 0xFFFFFFFF, 0xFFF7DFDD,
                0xFF231919, 0xFF6B5958,
                0xFF733330, 0xFFFFDAD8,
                0xEAFBF1F0, 0xFFFCDAD8, 0xB8DAC6C4,
                0x8CFCF3F2, 0x448C4A47, 0xCCFFFFFF, 0x338C4A47, false, false,
                0xFFFFDAD8, 0xFF231919, 0xFF6B5958, 0xFF8C4A47, 0xFFFFFFFF,
                0x15000000, 0xFFFFDFD1, 0xFFB2491F, defaultCatBg(false), defaultCatFg(false));
    }

    public static HerTheme oceanDark() {
        return new HerTheme(
                "ocean", "Ocean",
                0xFF0F1419, 0xFF171E26, 0xFF212B36,
                0xFF004A75, 0xFF8FD0FF, 0xFF003353, 0xFF283645,
                0xFFE2E9F0, 0xFF93A3B3,
                0xFFCFE5FF, 0xFF004A75,
                0xE0131920, 0x448FD0FF, 0xB832404F,
                0x74131920, 0x5E8FD0FF, 0x58FFFFFF, 0x308FD0FF, true, false,
                0xFF16354E, 0xFFE2E9F0, 0xFF93A3B3, 0xFF8FD0FF, 0xFF003353,
                0x1AFFFFFF, 0xFF332618, 0xFFFFBF73, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme oceanLight() {
        return new HerTheme(
                "ocean", "Ocean",
                0xFFF4F8FC, 0xFFFFFFFF, 0xFFE1ECF6,
                0xFFD1E7FC, 0xFF1B5D8C, 0xFFFFFFFF, 0xFFD8E5F2,
                0xFF171C22, 0xFF51606E,
                0xFF001D35, 0xFFD1E7FC,
                0xEAEDF4FA, 0xFFD1E7FC, 0xB8C2CFD9,
                0x8CF4F8FC, 0x441B5D8C, 0xCCFFFFFF, 0x331B5D8C, false, false,
                0xFFD1E7FC, 0xFF171C22, 0xFF51606E, 0xFF1B5D8C, 0xFFFFFFFF,
                0x15000000, 0xFFFFE5C2, 0xFFB05800, defaultCatBg(false), defaultCatFg(false));
    }

    public static HerTheme sageDark() {
        return new HerTheme(
                "emerald", "Sage",
                0xFF101511, 0xFF181F19, 0xFF222B23,
                0xFF1B5129, 0xFF9CD4A3, 0xFF023915, 0xFF2B382D,
                0xFFE2E9E2, 0xFF95A496,
                0xFFB7F0BF, 0xFF1B5129,
                0xE0141A15, 0x449CD4A3, 0xB8354136,
                0x74141A15, 0x5E9CD4A3, 0x58FFFFFF, 0x309CD4A3, true, false,
                0xFF193822, 0xFFE2E9E2, 0xFF95A496, 0xFF9CD4A3, 0xFF023915,
                0x1AFFFFFF, 0xFF3B2C16, 0xFFFFC166, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme sageLight() {
        return new HerTheme(
                "emerald", "Sage",
                0xFFF4F8F3, 0xFFFFFFFF, 0xFFE0EBE0,
                0xFFB7F0BF, 0xFF34693F, 0xFFFFFFFF, 0xFFDAE8D9,
                0xFF171D18, 0xFF526155,
                0xFF002109, 0xFFB7F0BF,
                0xEAECF3EB, 0xFFB7F0BF, 0xB8C3CFC4,
                0x8CF4F8F3, 0x4434693F, 0xCCFFFFFF, 0x3334693F, false, false,
                0xFFB7F0BF, 0xFF171D18, 0xFF526155, 0xFF34693F, 0xFFFFFFFF,
                0x15000000, 0xFFFFE5BD, 0xFFAF5700, defaultCatBg(false), defaultCatFg(false));
    }

    public static HerTheme lavenderDark() {
        return new HerTheme(
                "lavender", "Lavender",
                0xFF15121E, 0xFF211C2E, 0xFF2F2841,
                0xFF3E335A, 0xFFDDCFFE, 0xFF27174A, 0xFF362E4E,
                0xFFF5F0FF, 0xFFB0A4CC,
                0xFFEDE4FF, 0xFF433661,
                0xE0191820, 0x44DDCFFE, 0xB8443961,
                0x74191820, 0x5EDDCFFE, 0x58FFFFFF, 0x30DDCFFE, true, false,
                0xFF31284B, 0xFFF5F0FF, 0xFFB0A4CC, 0xFFDDCFFE, 0xFF27174A,
                0x1AFFFFFF, 0xFF3F2B1A, 0xFFFFBF70, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme lavenderLight() {
        return new HerTheme(
                "lavender", "Lavender",
                0xFFF7F4FD, 0xFFFFFFFF, 0xFFEAE2F9,
                0xFFE0D5F9, 0xFF7156B5, 0xFFFFFFFF, 0xFFE7DDFB,
                0xFF241B3B, 0xFF6E628E,
                0xFF5D42A1, 0xFFE7DDFB,
                0xEAF4F1FA, 0xFFE0D5F9, 0xB8CFC4E8,
                0x8CF8F5FD, 0x447156B5, 0xCCFFFFFF, 0x337156B5, false, false,
                0xFFE0D5F9, 0xFF241B3B, 0xFF6E628E, 0xFF7156B5, 0xFFFFFFFF,
                0x15000000, 0xFFFFE5BD, 0xFFB05800, defaultCatBg(false), defaultCatFg(false));
    }

    public static HerTheme violetDark() {
        return new HerTheme(
                "violet", "Violet",
                0xFF131118, 0xFF1D1A24, 0xFF282332,
                0xFF4F378B, 0xFFD0BCFF, 0xFF381E72, 0xFF39324A,
                0xFFE9E4F0, 0xFFA8A0B5,
                0xFFEADDFF, 0xFF4F378B,
                0xE018151E, 0x44D0BCFF, 0xB83D374A,
                0x7418151E, 0x5ED0BCFF, 0x58FFFFFF, 0x30D0BCFF, true, false,
                0xFF362859, 0xFFE9E4F0, 0xFFA8A0B5, 0xFFD0BCFF, 0xFF381E72,
                0x1AFFFFFF, 0xFF3F2B1A, 0xFFFFBF70, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme violetLight() {
        return new HerTheme(
                "violet", "Violet",
                0xFFF8F5FC, 0xFFFFFFFF, 0xFFEBE4F5,
                0xFFE9DDFF, 0xFF6750A4, 0xFFFFFFFF, 0xFFE8DEF8,
                0xFF1D1B20, 0xFF5A5565,
                0xFF22005D, 0xFFE9DDFF,
                0xEAF3EFF9, 0xFFE9DDFF, 0xB8CBC4D4,
                0x8CF8F5FC, 0x446750A4, 0xCCFFFFFF, 0x336750A4, false, false,
                0xFFE9DDFF, 0xFF1D1B20, 0xFF5A5565, 0xFF6750A4, 0xFFFFFFFF,
                0x15000000, 0xFFFFE5C2, 0xFFB05800, defaultCatBg(false), defaultCatFg(false));
    }

    public static HerTheme amberDark() {
        return new HerTheme(
                "amber", "Gold",
                0xFF151310, 0xFF201C17, 0xFF2C2720,
                0xFF4D3B19, 0xFFF4C56A, 0xFF2F2004, 0xFF3D311E,
                0xFFF5F0E6, 0xFFB0A695,
                0xFFFFE7B8, 0xFF4B3917,
                0xE01B1813, 0x44F4C56A, 0xB8463C2B,
                0x741B1813, 0x5EF4C56A, 0x58FFFFFF, 0x30F4C56A, true, false,
                0xFF3B2E17, 0xFFF5F0E6, 0xFFB0A695, 0xFFF4C56A, 0xFF2F2004,
                0x1AFFFFFF, 0xFF442A12, 0xFFFFC166, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme amberLight() {
        return new HerTheme(
                "amber", "Gold",
                0xFFFDFBF6, 0xFFFFFFFF, 0xFFEBE4D4,
                0xFFFFE4AE, 0xFF8C5D00, 0xFFFFFFFF, 0xFFF6E8CB,
                0xFF211C13, 0xFF665D4E,
                0xFF704A00, 0xFFFFE8BB,
                0xEAF6F1E8, 0xFFFFE4AE, 0xB8D8CEBC,
                0x8CFAF6EE, 0x448C5D00, 0xCCFFFFFF, 0x338C5D00, false, false,
                0xFFFFE4AE, 0xFF211C13, 0xFF665D4E, 0xFF8C5D00, 0xFFFFFFFF,
                0x15000000, 0xFFFFE1B0, 0xFFA65200, defaultCatBg(false), defaultCatFg(false));
    }

    public static HerTheme monoDark() {
        return new HerTheme(
                "mono", "Mono",
                0xFF111114, 0xFF1B1B20, 0xFF26262D,
                0xFF35353F, 0xFFE4E4EC, 0xFF141418, 0xFF2E2E36,
                0xFFECECF1, 0xFF9999A6,
                0xFFF0F0F5, 0xFF35353F,
                0xE016161A, 0x44E4E4EC, 0xB83B3B45,
                0x7416161A, 0x55E4E4EC, 0x66FFFFFF, 0x30D8DAE0, true, false,
                0xFF282832, 0xFFECECF1, 0xFF9999A6, 0xFFE4E4EC, 0xFF141418,
                0x1AFFFFFF, 0xFF2D2E34, 0xFFE8EAEE, defaultCatBg(true), defaultCatFg(true));
    }

    public static HerTheme monoLight() {
        return new HerTheme(
                "mono", "Mono",
                0xFFF6F6F7, 0xFFFFFFFF, 0xFFE5E5EA,
                0xFFE0E0E6, 0xFF1F1F24, 0xFFFFFFFF, 0xFFE6E6EB,
                0xFF18181B, 0xFF60606B,
                0xFF141417, 0xFFE0E0E6,
                0xEAEFEFF2, 0xFFE0E0E6, 0xB8CCCCD4,
                0x8CF6F6F7, 0x441F1F24, 0xCCFFFFFF, 0x331F1F24, false, false,
                0xFFE0E0E6, 0xFF18181B, 0xFF60606B, 0xFF1F1F24, 0xFFFFFFFF,
                0x15000000, 0xFFE3E5EC, 0xFF24262B, defaultCatBg(false), defaultCatFg(false));
    }
}
