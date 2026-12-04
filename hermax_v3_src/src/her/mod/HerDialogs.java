package her.mod;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.DialogInterface;
import android.graphics.Outline;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.WindowInsets;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Shared Material You 3 UI bridges replacing legacy white AlertDialogs, emoji banners,
 * and repairing bottom dock clipping across HerMax.
 */
public final class HerDialogs {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService POOL = Executors.newCachedThreadPool();

    private static final int TAG_BAR_STYLE_STATE = 0x7f610011;
    private static final int TAG_BAR_OUTLINE_SET = 0x7f610010;

    private HerDialogs() {}

    public static Activity findActivity(Context ctx) {
        int guard = 0;
        while (ctx instanceof ContextWrapper && guard++ < 16) {
            if (ctx instanceof Activity) return (Activity) ctx;
            ctx = ((ContextWrapper) ctx).getBaseContext();
        }
        return Cb.currentActivity();
    }

    /** Strips any leftover emoji/PUA symbols from stored status vibes so squares never render. */
    public static String cleanVibeText(String raw) {
        if (raw == null) return "";
        StringBuilder sb = new StringBuilder(raw.length());
        for (int i = 0; i < raw.length(); ) {
            int cp = raw.codePointAt(i);
            int count = Character.charCount(cp);
            boolean isEmojiOrPua = (cp >= 0xE000 && cp <= 0xF8FF)
                    || (cp >= 0xFE00 && cp <= 0xFE0F)
                    || (cp >= 0x2190 && cp <= 0x2BFF)
                    || cp >= 0x1F000;
            if (!isEmojiOrPua) sb.appendCodePoint(cp);
            i += count;
        }
        return sb.toString().trim();
    }

    /** HerStore Expressive promo banner displayed at the top of MAX Settings tab. */
    public static LinearLayout createModSettingsCard(final Context ctx, ModPrefs.Palette unused) {
        final HerTheme theme = HerTheme.resolve(ctx);
        float d = ctx.getResources().getDisplayMetrics().density;
        int hairline = Math.max(2, Math.round(1.0f * d));
        int endWash = HerTheme.blend(theme.surfaceCard, theme.primaryContainer, 0.58f);

        LinearLayout card = new LinearLayout(ctx);
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setElevation(0f);
        card.setBackground(HerShapes.storefrontHeroDrawable(
                theme.surfaceCard, endWash, theme.primaryAccent, theme.strokeSubtle, hairline, 24 * d));
        card.setPadding(Math.round(15 * d), Math.round(14 * d), Math.round(14 * d), Math.round(14 * d));
        HerMotion.touch(card);

        FrameLayout emblem = new FrameLayout(ctx);
        emblem.setBackground(new HerShapes.ScallopedDrawable(theme.primaryContainer, theme.primaryAccent, HerShapes.GlyphDrawable.ICON_COG, 12));
        int eSz = Math.round(44 * d);
        card.addView(emblem, new LinearLayout.LayoutParams(eSz, eSz));

        LinearLayout col = new LinearLayout(ctx);
        col.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        clp.leftMargin = Math.round(13 * d);
        clp.rightMargin = Math.round(10 * d);

        TextView title = new TextView(ctx);
        title.setText("HerMax 2.5");
        title.setTextColor(theme.textPrimary);
        title.setTextSize(17.5f);
        title.setSingleLine(true);
        title.setEllipsize(TextUtils.TruncateAt.END);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        col.addView(title);

        TextView sub = new TextView(ctx);
        sub.setText("Оформление чатов, приватность, значки и каталог");
        sub.setTextColor(theme.textSecondary);
        sub.setTextSize(12.2f);
        sub.setSingleLine(true);
        sub.setEllipsize(TextUtils.TruncateAt.END);
        sub.setPadding(0, Math.round(2 * d), 0, 0);
        col.addView(sub);

        card.addView(col, clp);

        TextView openPill = new TextView(ctx);
        openPill.setText("Открыть");
        openPill.setTextColor(theme.onPrimaryAccent);
        openPill.setTextSize(12f);
        openPill.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        openPill.setPadding(Math.round(12 * d), Math.round(7 * d), Math.round(12 * d), Math.round(7 * d));
        openPill.setBackground(HerShapes.rippleSquircle(theme.primaryAccent, theme.primaryContainer, 0, 0, 13 * d));
        card.addView(openPill);

        card.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                ModCore.openSettings(ctx);
            }
        });
        return card;
    }

    /** Repairs bottom dock vertical label clipping ("Цифровой ID") and styles Material You 3 capsule / glass dock. */
    public static void styleBottomBar(View bar) {
        if (bar == null) return;
        try {
            Context ctx = bar.getContext();
            float d = ctx.getResources().getDisplayMetrics().density;
            int barStyle = ModPrefs.getBarStyle(ctx);
            int cardAlpha = ModPrefs.getCardAlpha(ctx);
            String modeRaw = ModPrefs.getStr(ctx, "theme_mode", "violet");
            HerTheme theme = HerTheme.resolve(ctx);

            int navInset = 0;
            try {
                if (Build.VERSION.SDK_INT >= 30 && bar.getRootWindowInsets() != null) {
                    navInset = bar.getRootWindowInsets().getInsets(WindowInsets.Type.navigationBars()).bottom;
                } else if (bar.getRootWindowInsets() != null) {
                    navInset = bar.getRootWindowInsets().getSystemWindowInsetBottom();
                }
            } catch (Throwable ignored) {}

            // Prevent child labels like "Цифровой ID" from ever clipping at the bottom edge
            if (bar instanceof ViewGroup) {
                ViewGroup bg = (ViewGroup) bar;
                bg.setClipChildren(false);
                bg.setClipToPadding(false);
                fixDockLabelsRecursively(bg, d);
            }

            if (barStyle == 1 || barStyle == 2) {
                bar.setElevation(4f * d);
                int padTop = Math.round(2 * d);
                int padBot = Math.round(6 * d);
                int padH = Math.round(8 * d);
                if (bar.getPaddingLeft() != padH || bar.getPaddingTop() != padTop
                        || bar.getPaddingRight() != padH || bar.getPaddingBottom() != padBot) {
                    bar.setPadding(padH, padTop, padH, padBot);
                }

                int minH = Math.round(70 * d);
                if (bar.getMinimumHeight() < minH) {
                    bar.setMinimumHeight(minH);
                }

                ViewGroup.LayoutParams lp = bar.getLayoutParams();
                if (lp instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
                    int hm = Math.round(12 * d);
                    int bm = Math.max(Math.round(10 * d), navInset + Math.round(8 * d));
                    boolean changed = false;
                    if (mlp.leftMargin != hm) { mlp.leftMargin = hm; changed = true; }
                    if (mlp.rightMargin != hm) { mlp.rightMargin = hm; changed = true; }
                    if (mlp.bottomMargin != bm) { mlp.bottomMargin = bm; changed = true; }
                    if (mlp.height > 0 && mlp.height < Math.round(70 * d)) {
                        mlp.height = Math.round(70 * d);
                        changed = true;
                    }
                    if (changed) bar.setLayoutParams(mlp);
                }

                boolean glass = (barStyle == 2) || HerTheme.isTotalGlass(ctx);
                int baseBg = glass ? theme.glassTint : ModPrefs.applyAlpha(theme.dockBg, Math.max(195, cardAlpha));
                int stroke = glass ? theme.glassRimTop : theme.strokeSubtle;
                final float radPx = 28f * d;

                String key = barStyle + ":" + baseBg + ":" + stroke + ":" + theme.isDark;
                if (!key.equals(bar.getTag(TAG_BAR_STYLE_STATE))) {
                    bar.setTag(TAG_BAR_STYLE_STATE, key);
                    bar.setBackground(HerShapes.squircleCard(baseBg, stroke, radPx));
                }
                if (bar.getTag(TAG_BAR_OUTLINE_SET) == null) {
                    bar.setTag(TAG_BAR_OUTLINE_SET, Boolean.TRUE);
                    bar.setOutlineProvider(new ViewOutlineProvider() {
                        @Override
                        public void getOutline(View view, Outline outline) {
                            outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), radPx);
                        }
                    });
                    bar.setClipToOutline(true);
                }
            } else {
                bar.setTag(TAG_BAR_OUTLINE_SET, null);
                bar.setOutlineProvider(ViewOutlineProvider.BACKGROUND);
                bar.setClipToOutline(false);
                int padBot = bar.getPaddingBottom();
                if (padBot != navInset) {
                    bar.setPadding(bar.getPaddingLeft(), bar.getPaddingTop(), bar.getPaddingRight(), navInset);
                }
                ViewGroup.LayoutParams lp = bar.getLayoutParams();
                if (lp instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
                    if (mlp.leftMargin != 0 || mlp.rightMargin != 0 || mlp.bottomMargin != 0) {
                        mlp.leftMargin = 0;
                        mlp.rightMargin = 0;
                        mlp.bottomMargin = 0;
                        bar.setLayoutParams(mlp);
                    }
                }
                if (!"default".equalsIgnoreCase(modeRaw)) {
                    int fill = ModPrefs.applyAlpha(theme.surfaceCard, cardAlpha);
                    String key = "0:" + fill;
                    if (!key.equals(bar.getTag(TAG_BAR_STYLE_STATE))) {
                        bar.setTag(TAG_BAR_STYLE_STATE, key);
                        bar.setBackground(new ColorDrawable(fill));
                    }
                } else {
                    bar.setTag(TAG_BAR_STYLE_STATE, null);
                }
            }
        } catch (Throwable ignored) {}
    }

    private static void fixDockLabelsRecursively(ViewGroup vg, float d) {
        int n = vg.getChildCount();
        for (int i = 0; i < n; i++) {
            View child = vg.getChildAt(i);
            if (child instanceof ViewGroup) {
                ViewGroup cg = (ViewGroup) child;
                cg.setClipChildren(false);
                cg.setClipToPadding(false);
                int maxTop = Math.round(4 * d);
                int minBot = Math.round(4 * d);
                if (cg.getPaddingTop() > maxTop || cg.getPaddingBottom() < minBot) {
                    cg.setPadding(
                            cg.getPaddingLeft(),
                            Math.min(cg.getPaddingTop(), maxTop),
                            cg.getPaddingRight(),
                            Math.max(cg.getPaddingBottom(), minBot));
                }
                fixDockLabelsRecursively(cg, d);
            } else if (child instanceof TextView) {
                TextView tv = (TextView) child;
                tv.setIncludeFontPadding(false);
                tv.setSingleLine(true);
                tv.setMaxLines(1);
                tv.setHorizontallyScrolling(false);
                tv.setEllipsize(TextUtils.TruncateAt.END);
                CharSequence txt = tv.getText();
                if (txt != null && txt.length() >= 9) {
                    if (tv.getTextSize() > 9.6f * d) {
                        tv.setTextSize(9.3f);
                    }
                }
            }
        }
    }

    /** M3 Call confirmation BottomSheet replacing legacy AlertDialog. */
    public static void showCallConfirmDialog(Activity act, final Runnable onCall) {
        if (act == null || act.isFinishing()) {
            if (onCall != null) onCall.run();
            return;
        }
        HerTheme theme = HerTheme.resolve(act);
        float d = act.getResources().getDisplayMetrics().density;

        LinearLayout body = new LinearLayout(act);
        body.setOrientation(LinearLayout.HORIZONTAL);
        body.setGravity(Gravity.CENTER_VERTICAL);
        body.setPadding(Math.round(14 * d), Math.round(12 * d), Math.round(14 * d), Math.round(12 * d));
        body.setBackground(HerShapes.squircleCard(theme.surfaceElevated, 0, 18 * d));

        FrameLayout emblem = new FrameLayout(act);
        emblem.setBackground(new HerShapes.SoftEmblemDrawable(theme.primaryContainer, 0, true));
        ImageView iv = new ImageView(act);
        iv.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_PHONE, theme.primaryAccent));
        emblem.addView(iv, new FrameLayout.LayoutParams(Math.round(20 * d), Math.round(20 * d), Gravity.CENTER));
        body.addView(emblem, new LinearLayout.LayoutParams(Math.round(40 * d), Math.round(40 * d)));

        TextView msg = new TextView(act);
        msg.setText("Подтвердите исходящий вызов, чтобы избежать случайных нажатий.");
        msg.setTextColor(theme.textSecondary);
        msg.setTextSize(13.5f);
        msg.setLineSpacing(0f, 1.25f);
        LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        mlp.leftMargin = Math.round(12 * d);
        body.addView(msg, mlp);

        HerSheet.showBottomSheet(
                act, theme, "Начать звонок?", null, body,
                "Позвонить", new View.OnClickListener() {
                    @Override public void onClick(View v) { if (onCall != null) onCall.run(); }
                },
                "Отмена", null);
    }

    /** Bridge directly replacing ModCore.showStreakInfoDialog(Object, ViewGroup, long). */
    public static void showStreakInfoDialog(final Object chatHost, ViewGroup root, final long peerId) {
        Activity act = root != null ? findActivity(root.getContext()) : Cb.currentActivity();
        if (act == null || act.isFinishing()) act = Cb.currentActivity();
        if (act == null || act.isFinishing()) return;
        showStreakInfoSheet(act, peerId, "Огонёк 1-на-1", null);
    }

    /** M3 1-on-1 Streak info & freeze sheet replacing legacy AlertDialog & emojis. */
    public static void showStreakInfoSheet(final Activity act, final long peerId, String peerTitle, final Runnable onRefresh) {
        if (act == null || act.isFinishing()) return;
        final HerTheme theme = HerTheme.resolve(act);
        float d = act.getResources().getDisplayMetrics().density;

        ModStreaks.ensureLoaded(act);
        int active = ModStreaks.getActiveStreak(act, peerId, true);
        int raw = ModStreaks.getRawStreakDays(act, peerId, true);
        int freezes = ModStreaksV2.getFreezeCount(act);

        LinearLayout body = new LinearLayout(act);
        body.setOrientation(LinearLayout.VERTICAL);

        LinearLayout statusBox = new LinearLayout(act);
        statusBox.setOrientation(LinearLayout.HORIZONTAL);
        statusBox.setGravity(Gravity.CENTER_VERTICAL);
        statusBox.setPadding(Math.round(14 * d), Math.round(12 * d), Math.round(14 * d), Math.round(12 * d));
        statusBox.setBackground(HerShapes.squircleCard(theme.flameBg, 0, 18 * d));

        FrameLayout emblem = new FrameLayout(act);
        emblem.setBackground(new HerShapes.SoftEmblemDrawable(theme.flameInk, 0, true));
        ImageView iv = new ImageView(act);
        iv.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_FIRE, theme.flameBg));
        emblem.addView(iv, new FrameLayout.LayoutParams(Math.round(20 * d), Math.round(20 * d), Gravity.CENTER));
        statusBox.addView(emblem, new LinearLayout.LayoutParams(Math.round(42 * d), Math.round(42 * d)));

        LinearLayout col = new LinearLayout(act);
        col.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        clp.leftMargin = Math.round(12 * d);

        TextView sTitle = new TextView(act);
        if (active > 0) sTitle.setText("Активный огонёк: " + active + " дн.");
        else if (raw > 0) sTitle.setText("Разжигание серии: " + raw + " / 3 дн.");
        else sTitle.setText("Серия ещё не начата (0 / 3)");
        sTitle.setTextColor(theme.flameInk);
        sTitle.setTextSize(15.5f);
        sTitle.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        col.addView(sTitle);

        TextView sSub = new TextView(act);
        sSub.setText("Доступно заморозок на 24ч: " + freezes);
        sSub.setTextColor(theme.flameInk);
        sSub.setAlpha(0.84f);
        sSub.setTextSize(12.5f);
        col.addView(sSub);

        statusBox.addView(col, clp);
        LinearLayout.LayoutParams sblp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        sblp.bottomMargin = Math.round(10 * d);
        body.addView(statusBox, sblp);

        TextView rules = new TextView(act);
        rules.setText("• Работает только в личных чатах 1-на-1\n• Отправьте по одному сообщению друг другу каждый день\n• С 3-го дня появляется огонёк, заморозка защищает серию на 24 часа");
        rules.setTextColor(theme.textSecondary);
        rules.setTextSize(13f);
        rules.setLineSpacing(0f, 1.3f);
        body.addView(rules);

        String primaryLbl = (freezes > 0 && raw > 0) ? ("Заморозить 24ч (" + freezes + ")") : "Открыть все огоньки";
        HerSheet.showBottomSheet(
                act, theme,
                (peerTitle != null && !peerTitle.isEmpty()) ? peerTitle : "Огонёк 1-на-1",
                "Чат ID: " + peerId,
                body,
                primaryLbl, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        if (freezes > 0 && raw > 0) {
                            ModStreaksV2.useFreezeForChat(act, peerId);
                            if (onRefresh != null) onRefresh.run();
                        } else {
                            showStreaksHubDialog(act);
                        }
                    }
                },
                "Закрыть", null);
    }

    /** M3 Discovery banner at top of Chats tab replacing emoji banner. */
    public static LinearLayout buildChatsDiscoveryBanner(final Context ctx, final Runnable onDismiss) {
        final HerTheme theme = HerTheme.resolve(ctx);
        float d = ctx.getResources().getDisplayMetrics().density;

        final LinearLayout card = new LinearLayout(ctx);
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setGravity(Gravity.CENTER_VERTICAL);
        int hairline = Math.max(2, Math.round(1.0f * d));
        int endWash = HerTheme.blend(theme.surfaceCard, theme.primaryContainer, 0.46f);
        card.setPadding(Math.round(14 * d), Math.round(12 * d), Math.round(10 * d), Math.round(12 * d));
        card.setBackground(HerShapes.storefrontHeroDrawable(
                theme.surfaceCard, endWash, theme.primaryAccent, theme.strokeSubtle, hairline, 22 * d));

        FrameLayout emblem = new FrameLayout(ctx);
        emblem.setBackground(new HerShapes.SoftEmblemDrawable(theme.flameBg, 0, true));
        ImageView iv = new ImageView(ctx);
        iv.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_FIRE, theme.flameInk));
        emblem.addView(iv, new FrameLayout.LayoutParams(Math.round(18 * d), Math.round(18 * d), Gravity.CENTER));
        card.addView(emblem, new LinearLayout.LayoutParams(Math.round(36 * d), Math.round(36 * d)));

        LinearLayout col = new LinearLayout(ctx);
        col.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        clp.leftMargin = Math.round(11 * d);
        clp.rightMargin = Math.round(8 * d);

        int activeCnt = ModStreaks.countActiveStreaks(ctx);
        int freezes = ModStreaksV2.getFreezeCount(ctx);

        TextView t = new TextView(ctx);
        t.setText(activeCnt > 0 ? ("Огоньки 1-на-1: " + activeCnt) : "Огоньки 1-на-1 в HerMax");
        t.setTextColor(theme.textPrimary);
        t.setTextSize(13.5f);
        t.setSingleLine(true);
        t.setEllipsize(TextUtils.TruncateAt.END);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        col.addView(t);

        TextView s = new TextView(ctx);
        s.setText("Серия с 3-го дня • Заморозок: " + freezes);
        s.setTextColor(theme.textSecondary);
        s.setTextSize(11.8f);
        s.setSingleLine(true);
        s.setEllipsize(TextUtils.TruncateAt.END);
        col.addView(s);
        card.addView(col, clp);

        TextView openBtn = new TextView(ctx);
        openBtn.setText("Открыть");
        openBtn.setTextColor(theme.onPrimaryAccent);
        openBtn.setTextSize(12f);
        openBtn.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        openBtn.setPadding(Math.round(11 * d), Math.round(7 * d), Math.round(11 * d), Math.round(7 * d));
        openBtn.setBackground(HerShapes.rippleSquircle(theme.primaryAccent, theme.primaryContainer, 0, 14 * d));
        openBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                Activity act = findActivity(ctx);
                if (act != null) showStreaksHubDialog(act);
            }
        });
        card.addView(openBtn);

        FrameLayout closeBtn = new FrameLayout(ctx);
        closeBtn.setPadding(Math.round(6 * d), Math.round(6 * d), Math.round(6 * d), Math.round(6 * d));
        ImageView civ = new ImageView(ctx);
        civ.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_CLOSE, theme.textSecondary));
        closeBtn.addView(civ, new FrameLayout.LayoutParams(Math.round(16 * d), Math.round(16 * d), Gravity.CENTER));
        closeBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                ModPrefs.putBool(ctx, "streak_banner_dismissed_v2", true);
                if (onDismiss != null) onDismiss.run();
            }
        });
        LinearLayout.LayoutParams cblp = new LinearLayout.LayoutParams(Math.round(28 * d), Math.round(28 * d));
        cblp.leftMargin = Math.round(4 * d);
        card.addView(closeBtn, cblp);

        return card;
    }

    /** M3 Streaks Hub Sheet showing all 1-on-1 streaks + freezes (zero emojis, zero AlertDialog). */
    public static void showStreaksHubDialog(final Activity act) {
        if (act == null || act.isFinishing()) return;
        final HerTheme theme = HerTheme.resolve(act);
        float d = act.getResources().getDisplayMetrics().density;

        ModStreaks.ensureLoaded(act);
        long today = ModStreaks.todayEpochDay();
        int freezes = ModStreaksV2.getFreezeCount(act);

        List<Map.Entry<Long, ModStreaks.StreakState>> entries = new ArrayList<>();
        for (Map.Entry<Long, ModStreaks.StreakState> e : ModStreaks.STATE_CACHE.entrySet()) {
            if (e.getKey() != null && e.getKey() > 0L && e.getValue() != null && e.getValue().streak > 0) {
                entries.add(e);
            }
        }
        Collections.sort(entries, new Comparator<Map.Entry<Long, ModStreaks.StreakState>>() {
            @Override
            public int compare(Map.Entry<Long, ModStreaks.StreakState> a, Map.Entry<Long, ModStreaks.StreakState> b) {
                return Integer.compare(b.getValue().streak, a.getValue().streak);
            }
        });

        LinearLayout body = new LinearLayout(act);
        body.setOrientation(LinearLayout.VERTICAL);

        TextView rules = new TextView(act);
        rules.setText("Обменивайтесь сообщениями в личном чате 1-на-1 каждый день:\n• Дни 1–2: прогресс разжигания (1/3, 2/3)\n• С 3-го дня: активный огонёк в шапке и списке\n• Заморозка 24ч: доступно " + freezes);
        rules.setTextColor(theme.textSecondary);
        rules.setTextSize(13f);
        rules.setLineSpacing(0f, 1.28f);
        rules.setPadding(0, 0, 0, Math.round(10 * d));
        body.addView(rules);

        if (entries.isEmpty()) {
            LinearLayout empty = new LinearLayout(act);
            empty.setOrientation(LinearLayout.HORIZONTAL);
            empty.setGravity(Gravity.CENTER_VERTICAL);
            empty.setPadding(Math.round(14 * d), Math.round(14 * d), Math.round(14 * d), Math.round(14 * d));
            empty.setBackground(HerShapes.squircleCard(theme.surfaceElevated, 0, 18 * d));
            TextView et = new TextView(act);
            et.setText("Пока нет активных серий. Напишите другу в личный чат, чтобы начать огонёк.");
            et.setTextColor(theme.textSecondary);
            et.setTextSize(13f);
            empty.addView(et);
            body.addView(empty);
        } else {
            ScrollView sv = new ScrollView(act);
            sv.setVerticalScrollBarEnabled(false);
            LinearLayout list = new LinearLayout(act);
            list.setOrientation(LinearLayout.VERTICAL);
            for (final Map.Entry<Long, ModStreaks.StreakState> e : entries) {
                final long chatId = e.getKey();
                ModStreaks.StreakState st = e.getValue();
                boolean active3 = st.streak >= 3;
                boolean cooling = (today - st.lastMutual) >= 1L;

                LinearLayout row = new LinearLayout(act);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setGravity(Gravity.CENTER_VERTICAL);
                row.setPadding(Math.round(12 * d), Math.round(10 * d), Math.round(12 * d), Math.round(10 * d));
                row.setBackground(HerShapes.squircleCard(theme.surfaceElevated, 0, 16 * d));

                FrameLayout em = new FrameLayout(act);
                em.setBackground(new HerShapes.SoftEmblemDrawable(active3 ? theme.flameBg : theme.primaryContainer, 0, true));
                ImageView iv = new ImageView(act);
                iv.setImageDrawable(new HerShapes.GlyphDrawable(
                        HerShapes.GlyphDrawable.ICON_FIRE, active3 ? theme.flameInk : theme.primaryAccent));
                em.addView(iv, new FrameLayout.LayoutParams(Math.round(18 * d), Math.round(18 * d), Gravity.CENTER));
                row.addView(em, new LinearLayout.LayoutParams(Math.round(36 * d), Math.round(36 * d)));

                LinearLayout col = new LinearLayout(act);
                col.setOrientation(LinearLayout.VERTICAL);
                LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                clp.leftMargin = Math.round(10 * d);
                TextView ct = new TextView(act);
                ct.setText("Личный чат #" + chatId);
                ct.setTextColor(theme.textPrimary);
                ct.setTextSize(14f);
                ct.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
                col.addView(ct);

                TextView cs = new TextView(act);
                cs.setText((active3 ? ("Серия " + st.streak + " дн.") : ("Прогресс " + st.streak + " / 3"))
                        + (cooling ? " · Требует ответа" : " · Активно сегодня"));
                cs.setTextColor(theme.textSecondary);
                cs.setTextSize(12f);
                col.addView(cs);
                row.addView(col, clp);

                if (cooling && freezes > 0) {
                    TextView frBtn = new TextView(act);
                    frBtn.setText("Спасти");
                    frBtn.setTextColor(theme.onPrimaryAccent);
                    frBtn.setTextSize(12f);
                    frBtn.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
                    frBtn.setPadding(Math.round(10 * d), Math.round(6 * d), Math.round(10 * d), Math.round(6 * d));
                    frBtn.setBackground(HerShapes.rippleSquircle(theme.primaryAccent, theme.primaryContainer, 0, 12 * d));
                    frBtn.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            ModStreaksV2.useFreezeForChat(act, chatId);
                            showStreaksHubDialog(act);
                        }
                    });
                    row.addView(frBtn);
                }

                LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                rlp.bottomMargin = Math.round(7 * d);
                list.addView(row, rlp);
            }
            sv.addView(list);
            LinearLayout.LayoutParams svlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    entries.size() > 4 ? Math.round(act.getResources().getDisplayMetrics().heightPixels * 0.38f)
                            : ViewGroup.LayoutParams.WRAP_CONTENT);
            body.addView(sv, svlp);
        }

        HerSheet.showBottomSheet(act, theme, "Огоньки 1-на-1", null, body, "Понятно", null, null, null);
    }

    /** M3 Online Music Search sheet (30-sec iTunes preview) replacing white AlertDialog & emoji play glyphs. */
    public static void showMusicSearchDialog(final Activity act, final Runnable onApplied) {
        if (act == null || act.isFinishing()) return;
        final HerTheme theme = HerTheme.resolve(act);
        final float d = act.getResources().getDisplayMetrics().density;

        final Dialog dlg = HerSheet.createDialog(act, true);
        dlg.setOnDismissListener(new DialogInterface.OnDismissListener() {
            @Override public void onDismiss(DialogInterface dialog) { ModMusicV2.stopStream(); }
        });

        LinearLayout sheet = HerSheet.makeSheetSurface(act, theme, true);
        HerSheet.addHeader(sheet, theme, "Поиск музыки для профиля",
                "Превью 30 сек — друзья в HerMax смогут увидеть и послушать трек в вашем профиле");

        LinearLayout searchBar = new LinearLayout(act);
        searchBar.setOrientation(LinearLayout.HORIZONTAL);
        searchBar.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams sblp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        sblp.bottomMargin = Math.round(10 * d);

        final EditText queryEt = HerSheet.makeMaterialInput(act, theme, "Название трека или артист...", "");
        LinearLayout.LayoutParams qlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        qlp.rightMargin = Math.round(8 * d);
        searchBar.addView(queryEt, qlp);

        TextView goBtn = HerSheet.makePillBtn(act, theme, "Найти", 1, null);
        searchBar.addView(goBtn);
        sheet.addView(searchBar, sblp);

        final LinearLayout resultsBox = new LinearLayout(act);
        resultsBox.setOrientation(LinearLayout.VERTICAL);

        ScrollView sv = new ScrollView(act);
        sv.setVerticalScrollBarEnabled(false);
        sv.addView(resultsBox);
        LinearLayout.LayoutParams svlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.round(act.getResources().getDisplayMetrics().heightPixels * 0.42f));
        svlp.bottomMargin = Math.round(10 * d);
        sheet.addView(sv, svlp);

        TextView placeholder = new TextView(act);
        placeholder.setText("Введите запрос и нажмите «Найти», чтобы выбрать трек.");
        placeholder.setTextColor(theme.textSecondary);
        placeholder.setTextSize(13f);
        resultsBox.addView(placeholder);

        goBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                final String q = queryEt.getText() == null ? "" : queryEt.getText().toString().trim();
                if (q.isEmpty()) return;
                resultsBox.removeAllViews();
                TextView loading = new TextView(act);
                loading.setText("Ищем «" + q + "»...");
                loading.setTextColor(theme.textSecondary);
                loading.setTextSize(13f);
                resultsBox.addView(loading);

                POOL.execute(new Runnable() {
                    @Override
                    public void run() {
                        final List<String[]> found = searchItunesBlocking(q);
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                resultsBox.removeAllViews();
                                if (found.isEmpty()) {
                                    TextView nf = new TextView(act);
                                    nf.setText("Ничего не найдено. Попробуйте другой запрос.");
                                    nf.setTextColor(theme.textSecondary);
                                    nf.setTextSize(13f);
                                    resultsBox.addView(nf);
                                    return;
                                }
                                for (final String[] item : found) {
                                    final String trackTitle = item[0];
                                    final String artistName = item[1];
                                    final String previewUrl = item[2];

                                    LinearLayout row = new LinearLayout(act);
                                    row.setOrientation(LinearLayout.HORIZONTAL);
                                    row.setGravity(Gravity.CENTER_VERTICAL);
                                    row.setPadding(Math.round(12 * d), Math.round(10 * d), Math.round(12 * d), Math.round(10 * d));
                                    row.setBackground(HerShapes.squircleCard(theme.surfaceElevated, 0, 16 * d));

                                    final FrameLayout playBtn = new FrameLayout(act);
                                    playBtn.setBackground(new HerShapes.SoftEmblemDrawable(theme.primaryContainer, 0, true));
                                    final ImageView playIv = new ImageView(act);
                                    playIv.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_PLAY, theme.primaryAccent));
                                    playBtn.addView(playIv, new FrameLayout.LayoutParams(Math.round(18 * d), Math.round(18 * d), Gravity.CENTER));
                                    if (!previewUrl.isEmpty()) {
                                        playBtn.setOnClickListener(new View.OnClickListener() {
                                            @Override
                                            public void onClick(View pv) {
                                                HerMotion.hapticTick(pv);
                                                ModMusicV2.toggleStreamPreview(act, previewUrl, new Runnable() {
                                                    @Override
                                                    public void run() {
                                                        playIv.setImageDrawable(new HerShapes.GlyphDrawable(
                                                                ModMusicV2.isStreamingUrl(previewUrl)
                                                                        ? HerShapes.GlyphDrawable.ICON_PAUSE
                                                                        : HerShapes.GlyphDrawable.ICON_PLAY,
                                                                theme.primaryAccent));
                                                    }
                                                });
                                            }
                                        });
                                    }
                                    row.addView(playBtn, new LinearLayout.LayoutParams(Math.round(38 * d), Math.round(38 * d)));

                                    LinearLayout col = new LinearLayout(act);
                                    col.setOrientation(LinearLayout.VERTICAL);
                                    LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                                    clp.leftMargin = Math.round(10 * d);
                                    clp.rightMargin = Math.round(8 * d);

                                    TextView tt = new TextView(act);
                                    tt.setText(trackTitle);
                                    tt.setTextColor(theme.textPrimary);
                                    tt.setTextSize(14f);
                                    tt.setMaxLines(2);
                                    tt.setEllipsize(TextUtils.TruncateAt.END);
                                    tt.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
                                    col.addView(tt);

                                    TextView at = new TextView(act);
                                    at.setText(artistName);
                                    at.setTextColor(theme.textSecondary);
                                    at.setTextSize(12f);
                                    at.setSingleLine(true);
                                    at.setEllipsize(TextUtils.TruncateAt.END);
                                    col.addView(at);
                                    row.addView(col, clp);

                                    TextView pick = new TextView(act);
                                    pick.setText("Выбрать");
                                    pick.setTextColor(theme.onPrimaryAccent);
                                    pick.setTextSize(12f);
                                    pick.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
                                    pick.setPadding(Math.round(12 * d), Math.round(7 * d), Math.round(12 * d), Math.round(7 * d));
                                    pick.setBackground(HerShapes.rippleSquircle(theme.primaryAccent, theme.primaryContainer, 0, 14 * d));
                                    pick.setOnClickListener(new View.OnClickListener() {
                                        @Override
                                        public void onClick(View pv) {
                                            HerMotion.hapticTick(pv);
                                            ModMusicV2.applyTrackToProfile(act, trackTitle, artistName, previewUrl);
                                            dlg.dismiss();
                                            if (onApplied != null) onApplied.run();
                                        }
                                    });
                                    row.addView(pick);

                                    LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                                            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                                    rlp.bottomMargin = Math.round(7 * d);
                                    resultsBox.addView(row, rlp);
                                }
                            }
                        });
                    }
                });
            }
        });

        sheet.addView(HerSheet.makePillBtn(act, theme, "Закрыть", 0, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        }));

        HerMotion.rise(sheet);
        HerSheet.present(dlg, sheet, true);
    }

    private static List<String[]> searchItunesBlocking(String q) {
        List<String[]> out = new ArrayList<>();
        try {
            String url = "https://itunes.apple.com/search?media=music&entity=song&limit=12&term=" + URLEncoder.encode(q, "UTF-8");
            String body = HerBadgesV3.httpCall("GET", url, null);
            if (body == null || body.isEmpty()) return out;
            JSONObject obj = new JSONObject(body);
            JSONArray arr = obj.optJSONArray("results");
            if (arr == null) return out;
            for (int i = 0; i < arr.length(); i++) {
                JSONObject r = arr.optJSONObject(i);
                if (r == null) continue;
                String title = r.optString("trackName", "").trim();
                String artist = r.optString("artistName", "").trim();
                String preview = r.optString("previewUrl", "").trim();
                if (!title.isEmpty()) {
                    out.add(new String[]{title, artist.isEmpty() ? "Неизвестный исполнитель" : artist, preview});
                }
            }
        } catch (Throwable ignored) {}
        return out;
    }

    /** M3 Peer Music Preview sheet replacing legacy white AlertDialog & emoji glyphs. */
    public static void showPeerPreviewDialog(final Activity act, String title, String artist, final String url) {
        if (act == null || act.isFinishing()) return;
        final HerTheme theme = HerTheme.resolve(act);
        float d = act.getResources().getDisplayMetrics().density;

        final Dialog dlg = HerSheet.createDialog(act, true);
        dlg.setOnDismissListener(new DialogInterface.OnDismissListener() {
            @Override public void onDismiss(DialogInterface dialog) { ModMusicV2.stopStream(); }
        });

        LinearLayout sheet = HerSheet.makeSheetSurface(act, theme, true);

        LinearLayout headerRow = new LinearLayout(act);
        headerRow.setOrientation(LinearLayout.HORIZONTAL);
        headerRow.setGravity(Gravity.CENTER_VERTICAL);
        headerRow.setPadding(Math.round(14 * d), Math.round(14 * d), Math.round(14 * d), Math.round(14 * d));
        headerRow.setBackground(HerShapes.squircleCard(theme.surfaceElevated, 0, 20 * d));

        FrameLayout emblem = new FrameLayout(act);
        emblem.setBackground(new HerShapes.ScallopedDrawable(theme.primaryContainer, theme.primaryAccent, HerShapes.GlyphDrawable.ICON_MUSIC, 10));
        headerRow.addView(emblem, new LinearLayout.LayoutParams(Math.round(48 * d), Math.round(48 * d)));

        LinearLayout col = new LinearLayout(act);
        col.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        clp.leftMargin = Math.round(12 * d);

        TextView tTv = new TextView(act);
        tTv.setText((title == null || title.isEmpty()) ? "Трек профиля" : title);
        tTv.setTextColor(theme.textPrimary);
        tTv.setTextSize(16f);
        tTv.setMaxLines(2);
        tTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        col.addView(tTv);

        TextView aTv = new TextView(act);
        aTv.setText((artist == null || artist.isEmpty()) ? "Музыка в HerMax" : artist);
        aTv.setTextColor(theme.textSecondary);
        aTv.setTextSize(13f);
        aTv.setPadding(0, Math.round(2 * d), 0, 0);
        col.addView(aTv);
        headerRow.addView(col, clp);

        LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        hlp.bottomMargin = Math.round(14 * d);
        sheet.addView(headerRow, hlp);

        LinearLayout actions = new LinearLayout(act);
        actions.setOrientation(LinearLayout.HORIZONTAL);

        TextView closeBtn = HerSheet.makePillBtn(act, theme, "Закрыть", 0, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        LinearLayout.LayoutParams b1 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        actions.addView(closeBtn, b1);

        if (url != null && !url.isEmpty()) {
            b1.rightMargin = Math.round(8 * d);
            final TextView playBtn = HerSheet.makePillBtn(act, theme, "Слушать превью (30 сек)", 1, null);
            playBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    ModMusicV2.toggleStreamPreview(act, url, new Runnable() {
                        @Override
                        public void run() {
                            playBtn.setText(ModMusicV2.isStreamingUrl(url) ? "Пауза превью" : "Слушать превью (30 сек)");
                        }
                    });
                }
            });
            actions.addView(playBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.4f));
        }

        sheet.addView(actions);
        HerMotion.rise(sheet);
        HerSheet.present(dlg, sheet, true);
    }

    /** M3 Cat Mascot Easter Egg Card replacing legacy AlertDialog. */
    public static void showCatEasterEgg(final Activity act) {
        if (act == null || act.isFinishing()) return;
        HerTheme theme = HerTheme.resolve(act);
        float d = act.getResources().getDisplayMetrics().density;

        LinearLayout box = new LinearLayout(act);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setGravity(Gravity.CENTER_HORIZONTAL);

        ImageView cat = ModCat.createCatView(act, 96);
        if (cat != null) {
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(Math.round(96 * d), Math.round(96 * d));
            clp.bottomMargin = Math.round(10 * d);
            box.addView(cat, clp);
        }

        final TextView cnt = new TextView(act);
        cnt.setText("Погладь котика на удачу!");
        cnt.setTextColor(theme.textSecondary);
        cnt.setTextSize(13.5f);
        cnt.setGravity(Gravity.CENTER);
        cnt.setPadding(0, 0, 0, Math.round(12 * d));
        box.addView(cnt);

        TextView pet = HerSheet.makePillBtn(act, theme, "Погладить", 1, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                int n = ModCat.nextPetCount();
                cnt.setText("Поглажено: " + n);
            }
        });
        box.addView(pet, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        HerSheet.showCenterCard(
                act, theme, "Секретный котик HerMax", box,
                "Telegram @HerDlz10", new View.OnClickListener() {
                    @Override public void onClick(View v) { ModUpdater.openUrl(act, "https://t.me/HerDlz10"); }
                },
                "Закрыть", null);
    }

    /** M3 OTA Update Sheet replacing white AlertDialog inside ModUpdater. */
    public static void showUpdateSheet(final Activity act, final ModUpdater.UpdateInfo info, final Runnable onInstallClick) {
        if (act == null || act.isFinishing() || info == null) return;
        HerTheme theme = HerTheme.resolve(act);
        float d = act.getResources().getDisplayMetrics().density;

        LinearLayout body = new LinearLayout(act);
        body.setOrientation(LinearLayout.VERTICAL);

        if (info.subtitle != null && !info.subtitle.isEmpty()) {
            TextView sub = new TextView(act);
            sub.setText(info.subtitle);
            sub.setTextColor(theme.textSecondary);
            sub.setTextSize(13f);
            sub.setPadding(0, 0, 0, Math.round(8 * d));
            body.addView(sub);
        }

        if (info.changelog != null && !info.changelog.isEmpty()) {
            StringBuilder sb = new StringBuilder();
            for (String line : info.changelog) {
                String clean = cleanVibeText(line);
                if (!clean.isEmpty()) sb.append("• ").append(clean).append("\n");
            }
            TextView log = new TextView(act);
            log.setText(sb.toString().trim());
            log.setTextColor(theme.textPrimary);
            log.setTextSize(13f);
            log.setLineSpacing(0f, 1.3f);
            log.setPadding(Math.round(12 * d), Math.round(10 * d), Math.round(12 * d), Math.round(10 * d));
            log.setBackground(HerShapes.squircleCard(theme.surfaceElevated, theme.strokeSubtle, Math.max(2, Math.round(1f * d)), 16 * d));
            body.addView(log);
        }

        String title = (info.title != null && !info.title.isEmpty()) ? info.title : ("Доступен HerMax " + info.modVersionName);
        HerSheet.showBottomSheet(
                act, theme, title, "Размер: " + (info.sizeMb != null ? info.sizeMb : "APK"), body,
                "Обновить сейчас", new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        if (onInstallClick != null) onInstallClick.run();
                        else ModUpdater.openUrl(act, info.apkUrl != null && !info.apkUrl.isEmpty() ? info.apkUrl : "https://herstore.pages.dev/#app=hermax");
                    }
                },
                "Открыть HerStore", new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        ModUpdater.openUrl(act, "https://herstore.pages.dev/#app=hermax");
                    }
                });
    }
}
