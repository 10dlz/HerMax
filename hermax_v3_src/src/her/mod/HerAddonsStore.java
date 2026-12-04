package her.mod;

import android.app.Activity;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * HerMax 2.5 Built-in HerStore Add-ons Mini-Catalog:
 * Lets users browse & install curated Theme Bundles, Font Packs (.ttf), and Frame/Bubble presets
 * right inside SettingsActivity without opening an external browser.
 */
public final class HerAddonsStore {
    public static final String ADDONS_URL = "https://herstore.pages.dev/addons.json";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService POOL = Executors.newFixedThreadPool(2);
    private static volatile List<AddonEntry> cachedRemote = null;

    public static final class AddonEntry {
        public final String id;
        public final String kind; // "theme" | "font" | "frame"
        public final String title;
        public final String subtitle;
        public final String tag;
        public final int accentColor;
        public final String payload; // theme JSON, font .ttf URL, or frame config

        public AddonEntry(String id, String kind, String title, String subtitle,
                          String tag, int accentColor, String payload) {
            this.id = id;
            this.kind = kind;
            this.title = title;
            this.subtitle = subtitle;
            this.tag = tag;
            this.accentColor = accentColor;
            this.payload = payload;
        }
    }

    private HerAddonsStore() {}

    public static List<AddonEntry> getCuratedCatalog() {
        if (cachedRemote != null && !cachedRemote.isEmpty()) return cachedRemote;
        List<AddonEntry> list = new ArrayList<>();
        // 1. Curated Expressive Theme Bundles
        list.add(new AddonEntry(
                "theme_obsidian_iris", "theme",
                "Obsidian Iris · Liquid Glass",
                "Глубокий AMOLED с ирисовым акцентом, стеклянными пузырями и парящим доком",
                "Тема", 0xFFD0BCFF,
                "{\"tm\":\"violet\",\"dk\":true,\"am\":true,\"hx\":\"#B69DF8\",\"bs\":2,\"fs\":3,\"br\":22,\"by\":3,\"bt\":false,\"li\":true}"));
        list.add(new AddonEntry(
                "theme_nordic_glacier", "theme",
                "Nordic Glacier · Aurora",
                "Холодный океанический тон, переливающиеся Aurora-пузыри без хвостиков",
                "Тема", 0xFF8CCBFF,
                "{\"tm\":\"ocean\",\"dk\":true,\"am\":false,\"hx\":\"#6BB8FF\",\"bs\":2,\"fs\":5,\"br\":20,\"by\":2,\"bt\":false,\"li\":true}"));
        list.add(new AddonEntry(
                "theme_matcha_paper", "theme",
                "Matcha Paper · Светлая",
                "Мягкая бумажная светлая палитра Sage с тональными скруглёнными сообщениями",
                "Тема", 0xFF2E6B4E,
                "{\"tm\":\"emerald\",\"dk\":false,\"am\":false,\"hx\":\"#2E6B4E\",\"bs\":2,\"fs\":2,\"br\":21,\"by\":1,\"bt\":true,\"li\":true}"));
        list.add(new AddonEntry(
                "theme_rose_quartz", "theme",
                "Rose Quartz · Expressive",
                "Тёплый кварцевый градиент для чатов, волнистая рамка профиля и мягкое стекло",
                "Тема", 0xFFFFB1C8,
                "{\"tm\":\"blossom\",\"dk\":true,\"am\":false,\"hx\":\"#FF8EB2\",\"bs\":2,\"fs\":4,\"br\":23,\"by\":2,\"bt\":true,\"li\":true}"));

        // 2. Downloadable Open-Source .TTF Font Packs (Google Fonts GitHub raw CDN)
        list.add(new AddonEntry(
                "font_manrope", "font",
                "Manrope Medium",
                "Современный геометрический гротеск с высокой читаемостью в переписке",
                "Шрифт .TTF", 0xFF9CB9FF,
                "https://raw.githubusercontent.com/google/fonts/main/ofl/manrope/Manrope%5Bwght%5D.ttf"));
        list.add(new AddonEntry(
                "font_jetbrains_mono", "font",
                "JetBrains Mono",
                "Фирменный инженерный моноширинный шрифт с чёткими цифрами и кириллицей",
                "Шрифт .TTF", 0xFFB8E872,
                "https://raw.githubusercontent.com/google/fonts/main/ofl/jetbrainsmono/JetBrainsMono%5Bwght%5D.ttf"));
        list.add(new AddonEntry(
                "font_rubik", "font",
                "Rubik Rounded",
                "Дружелюбный шрифт со слегка скруглёнными углами штрихов под M3 Expressive",
                "Шрифт .TTF", 0xFFFFD580,
                "https://raw.githubusercontent.com/google/fonts/main/ofl/rubik/Rubik%5Bwght%5D.ttf"));
        list.add(new AddonEntry(
                "font_comfortaa", "font",
                "Comfortaa Geometric",
                "Мягкий округлый акцентный шрифт для нестандартного вида чатов и заголовков",
                "Шрифт .TTF", 0xFFE5B8FF,
                "https://raw.githubusercontent.com/google/fonts/main/ofl/comfortaa/Comfortaa%5Bwght%5D.ttf"));

        // 3. Frame & Bubble Combos
        list.add(new AddonEntry(
                "pack_scallop_halo", "frame",
                "Scallop Halo · 12 лепестков",
                "Фигурный контур аватара в стиле Android 16 + скругление пузырей 24dp",
                "Рамка + Чат", 0xFFD0BCFF,
                "3:24:3"));
        return list;
    }

    public static void populateStoreSection(final Activity act, final LinearLayout host, final Runnable onApplied) {
        if (act == null || host == null) return;
        final HerTheme theme = HerTheme.resolve(act);
        final float d = act.getResources().getDisplayMetrics().density;
        int hairline = Math.max(2, Math.round(d));

        // Intro banner
        int endWash = HerTheme.blend(theme.surfaceCard, theme.primaryContainer, 0.52f);
        LinearLayout banner = new LinearLayout(act);
        banner.setOrientation(LinearLayout.VERTICAL);
        banner.setPadding(Math.round(18 * d), Math.round(16 * d), Math.round(18 * d), Math.round(16 * d));
        banner.setBackground(HerShapes.storefrontHeroDrawable(
                theme.surfaceCard, endWash, theme.primaryAccent, theme.strokeSubtle, hairline, 24f * d));

        TextView bt = new TextView(act);
        bt.setText("Каталог дополнений HerStore");
        bt.setTextColor(theme.textPrimary);
        bt.setTextSize(17.5f);
        bt.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        banner.addView(bt);

        TextView bs = new TextView(act);
        bs.setText("Готовые сборки стилей, кириллические .TTF шрифты и наборы оформления с установкой в один тап прямо внутри клиента.");
        bs.setTextColor(theme.textSecondary);
        bs.setTextSize(13f);
        bs.setPadding(0, Math.round(4 * d), 0, Math.round(12 * d));
        banner.addView(bs);

        LinearLayout shareRow = new LinearLayout(act);
        shareRow.setOrientation(LinearLayout.HORIZONTAL);
        TextView shareBtn = HerSheet.makePillBtn(act, theme, "Поделиться своим стилем", 1, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerThemeShare.showShareSheet(act);
            }
        });
        shareRow.addView(shareBtn, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        banner.addView(shareRow);

        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        blp.bottomMargin = Math.round(14 * d);
        host.addView(banner, blp);

        final LinearLayout itemsContainer = new LinearLayout(act);
        itemsContainer.setOrientation(LinearLayout.VERTICAL);
        host.addView(itemsContainer, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        renderAddonItems(act, itemsContainer, getCuratedCatalog(), onApplied);

        // Refresh from HerStore addons.json in background if available
        if (cachedRemote == null) {
            POOL.execute(new Runnable() {
                @Override
                public void run() {
                    final List<AddonEntry> fetched = fetchRemoteAddons();
                    if (fetched != null && !fetched.isEmpty()) {
                        cachedRemote = fetched;
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                if (!act.isFinishing() && itemsContainer.isAttachedToWindow()) {
                                    renderAddonItems(act, itemsContainer, fetched, onApplied);
                                }
                            }
                        });
                    }
                }
            });
        }
    }

    private static void renderAddonItems(final Activity act, LinearLayout container,
                                         List<AddonEntry> items, final Runnable onApplied) {
        container.removeAllViews();
        final HerTheme theme = HerTheme.resolve(act);
        final float d = act.getResources().getDisplayMetrics().density;
        int hairline = Math.max(2, Math.round(d));

        int n = items.size();
        for (int i = 0; i < n; i++) {
            final AddonEntry item = items.get(i);
            LinearLayout row = new LinearLayout(act);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(Math.round(15 * d), Math.round(13 * d), Math.round(14 * d), Math.round(13 * d));
            row.setClickable(true);
            HerShapes.applyExpressiveIslandRow(row, theme.surfaceCard, theme.primaryContainer,
                    theme.strokeSubtle, hairline, i, n, 24f * d, 6f * d);

            int iconGlyph = "font".equals(item.kind) ? HerShapes.GlyphDrawable.ICON_EDIT
                    : ("frame".equals(item.kind) ? HerShapes.GlyphDrawable.ICON_SPARK : HerShapes.GlyphDrawable.ICON_PALETTE);
            FrameLayout emb = new FrameLayout(act);
            int softBg = HerTheme.blend(theme.surfaceElevated, item.accentColor, theme.isDark ? 0.25f : 0.18f);
            emb.setBackground(new HerShapes.SoftEmblemDrawable(softBg, 0, false));
            ImageView iv = new ImageView(act);
            iv.setImageDrawable(new HerShapes.GlyphDrawable(iconGlyph, item.accentColor));
            emb.addView(iv, new FrameLayout.LayoutParams(Math.round(20 * d), Math.round(20 * d), Gravity.CENTER));
            row.addView(emb, new LinearLayout.LayoutParams(Math.round(42 * d), Math.round(42 * d)));

            LinearLayout col = new LinearLayout(act);
            col.setOrientation(LinearLayout.VERTICAL);
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            clp.leftMargin = Math.round(12 * d);
            clp.rightMargin = Math.round(10 * d);

            TextView t = new TextView(act);
            t.setText(item.title);
            t.setTextColor(theme.textPrimary);
            t.setTextSize(15f);
            t.setSingleLine(true);
            t.setEllipsize(TextUtils.TruncateAt.END);
            t.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            col.addView(t);

            TextView s = new TextView(act);
            s.setText(item.subtitle);
            s.setTextColor(theme.textSecondary);
            s.setTextSize(12.2f);
            s.setMaxLines(2);
            s.setEllipsize(TextUtils.TruncateAt.END);
            s.setPadding(0, Math.round(2 * d), 0, 0);
            col.addView(s);
            row.addView(col, clp);

            final TextView btn = new TextView(act);
            btn.setText("font".equals(item.kind) ? "Скачать" : "Применить");
            btn.setTextSize(12f);
            btn.setTextColor(theme.onPrimaryAccent);
            btn.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            btn.setPadding(Math.round(12 * d), Math.round(7 * d), Math.round(12 * d), Math.round(7 * d));
            btn.setBackground(HerShapes.squircleCard(theme.primaryAccent, 0, 0, 999f * d));
            row.addView(btn);

            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HerMotion.hapticTick(v);
                    installAddon(act, item, btn, onApplied);
                }
            });

            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rlp.bottomMargin = Math.round(2.5f * d);
            container.addView(row, rlp);
        }
    }

    private static void installAddon(final Activity act, final AddonEntry item,
                                     final TextView statusBtn, final Runnable onApplied) {
        if ("theme".equals(item.kind)) {
            try {
                HerThemeShare.applyDecodedStyle(act, new JSONObject(item.payload));
                Toast.makeText(act, "Применено: " + item.title, Toast.LENGTH_SHORT).show();
                if (onApplied != null) onApplied.run();
            } catch (Throwable ignored) {}
            return;
        }
        if ("frame".equals(item.kind)) {
            try {
                String[] p = item.payload.split(":");
                ModPrefs.putBool(act, "frames_enabled", true);
                ModPrefs.putInt(act, "frame_style", Integer.parseInt(p[0]));
                ModPrefs.putInt(act, "bubble_radius_dp", Integer.parseInt(p[1]));
                ModPrefs.putInt(act, "bubble_style", Integer.parseInt(p[2]));
                ModFrames.invalidateCache();
                ModPrefs.bumpConfigVersion();
                ModCore.markNeedsRecreate();
                Toast.makeText(act, "Набор применён!", Toast.LENGTH_SHORT).show();
                if (onApplied != null) onApplied.run();
            } catch (Throwable ignored) {}
            return;
        }
        if ("font".equals(item.kind)) {
            statusBtn.setText("Загрузка…");
            statusBtn.setEnabled(false);
            POOL.execute(new Runnable() {
                @Override
                public void run() {
                    final byte[] bytes = downloadBytes(item.payload);
                    boolean ok = false;
                    if (bytes != null && bytes.length > 1024) {
                        ok = ModFonts.importFontFromStream(act, new ByteArrayInputStream(bytes), false);
                        if (ok) {
                            ModFonts.invalidateCache();
                            ModCore.markNeedsRecreate();
                        }
                    }
                    final boolean success = ok;
                    MAIN.post(new Runnable() {
                        @Override
                        public void run() {
                            statusBtn.setEnabled(true);
                            statusBtn.setText(success ? "Установлен ✓" : "Повторить");
                            Toast.makeText(act,
                                    success ? ("Шрифт " + item.title + " установлен!")
                                            : "Не удалось скачать шрифт — проверьте сеть",
                                    Toast.LENGTH_SHORT).show();
                            if (success && onApplied != null) onApplied.run();
                        }
                    });
                }
            });
        }
    }

    private static List<AddonEntry> fetchRemoteAddons() {
        HttpURLConnection conn = null;
        try {
            conn = (HttpURLConnection) new URL(ADDONS_URL).openConnection();
            conn.setConnectTimeout(5000);
            conn.setReadTimeout(6500);
            if (conn.getResponseCode() != 200) return null;
            byte[] raw;
            try (InputStream is = conn.getInputStream();
                 ByteArrayOutputStream bos = new ByteArrayOutputStream()) {
                byte[] buf = new byte[4096];
                int n;
                while ((n = is.read(buf)) > 0) bos.write(buf, 0, n);
                raw = bos.toByteArray();
            }
            JSONObject root = new JSONObject(new String(raw, StandardCharsets.UTF_8));
            JSONArray arr = root.optJSONArray("addons");
            if (arr == null || arr.length() == 0) return null;
            List<AddonEntry> out = new ArrayList<>();
            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.optJSONObject(i);
                if (o == null) continue;
                int c = 0xFFD0BCFF;
                try { c = Color.parseColor(o.optString("color", "#D0BCFF")); } catch (Throwable ignored) {}
                out.add(new AddonEntry(
                        o.optString("id"), o.optString("kind"),
                        o.optString("title"), o.optString("subtitle"),
                        o.optString("tag", "Дополнение"), c, o.optString("payload")));
            }
            return out;
        } catch (Throwable t) {
            return null;
        } finally {
            if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
        }
    }

    private static byte[] downloadBytes(String urlStr) {
        HttpURLConnection conn = null;
        try {
            conn = (HttpURLConnection) new URL(urlStr).openConnection();
            conn.setConnectTimeout(8000);
            conn.setReadTimeout(15000);
            conn.setInstanceFollowRedirects(true);
            if (conn.getResponseCode() < 200 || conn.getResponseCode() >= 300) return null;
            try (InputStream is = conn.getInputStream();
                 ByteArrayOutputStream bos = new ByteArrayOutputStream()) {
                byte[] buf = new byte[16384];
                int n;
                while ((n = is.read(buf)) > 0) bos.write(buf, 0, n);
                return bos.toByteArray();
            }
        } catch (Throwable t) {
            return null;
        } finally {
            if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
        }
    }
}
