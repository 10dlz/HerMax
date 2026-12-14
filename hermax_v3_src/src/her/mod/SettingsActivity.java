package her.mod;

import android.app.Activity;
import android.app.AlarmManager;
import android.app.Dialog;
import android.app.PendingIntent;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONObject;

import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * Fully redesigned Material You 3 + Google Pixel Dark Settings Activity for HerMax Studio.
 * Zero emojis, single unified Top App Bar, neutral matte surfaces, vibrant Hero Card,
 * 40dp pastel category badges, M3 animated switches, live search, and modal BottomSheets.
 */
public final class SettingsActivity extends Activity {
    private static final int REQ_FONT_PICK = 0x1005;
    private static final int REQ_TRACK_PICK = 0x1006;

    private static final String SEC_PROFILE = "profile";
    private static final String SEC_THEME = "theme";
    private static final String SEC_FONTS = "fonts";
    private static final String SEC_STREAKS = "streaks";
    private static final String SEC_AYU = "ayu";
    private static final String SEC_STORE = "store";
    private static final String SEC_SYSTEM = "system";

    private HerTheme theme;
    private FrameLayout rootShell;
    private ScrollView mainScroll;
    private LinearLayout tabsHost;
    private LinearLayout stageHost;
    private LinearLayout restartBar;
    private TextView headerTitle;
    private TextView headerSub;
    private EditText searchInput;

    private String currentSection = null;
    private String searchQuery = "";
    private int savedScrollY = 0;
    private int initialConfigVer = 0;
    private boolean needsRestart = false;
    private boolean fontImportForNickOnly = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        try { requestWindowFeature(Window.FEATURE_NO_TITLE); } catch (Throwable ignored) {}
        try { setTheme(android.R.style.Theme_DeviceDefault_NoActionBar); } catch (Throwable ignored) {}
        super.onCreate(savedInstanceState);
        try { if (getActionBar() != null) getActionBar().hide(); } catch (Throwable ignored) {}

        initialConfigVer = ModPrefs.getConfigVersion();
        ModAyu.ensureLoaded(this);
        HerAyuPro.ensureLoaded(this);
        HerPrivacy.ensureLoaded(this);
        ModStreaks.ensureLoaded(this);
        ModBadges.ensureLoaded(this);
        HerBadgesV3.ensureLoaded(this);
        ModCloud.ensureLoaded(this);

        HerBadgesV3.syncAllAsync(this, false, new Runnable() {
            @Override
            public void run() {
                if (!isFinishing() && currentSection == null && searchQuery.isEmpty()) {
                    renderStageImmediate(false);
                }
            }
        });
        ModCloud.fetchKnownPeersAsync(this);

        buildShell();
    }

    private void buildShell() {
        int prevY = savedScrollY;
        theme = HerTheme.resolve(this);
        applySystemBars();

        rootShell = new FrameLayout(this);
        rootShell.setBackgroundColor(theme.bgCanvas);

        LinearLayout outer = new LinearLayout(this);
        outer.setOrientation(LinearLayout.VERTICAL);

        // Website-style Sticky Frosted Top Bar + Inline Seed Picker & Light/Dark Toggle
        LinearLayout topShell = new LinearLayout(this);
        topShell.setOrientation(LinearLayout.VERTICAL);
        topShell.setBackgroundColor(theme.isDark ? HerTheme.blend(theme.bgCanvas, theme.surfaceCard, 0.72f) : theme.surfaceCard);

        LinearLayout topBar = new LinearLayout(this);
        topBar.setOrientation(LinearLayout.HORIZONTAL);
        topBar.setGravity(Gravity.CENTER_VERTICAL);
        topBar.setPadding(dp(14), dp(12), dp(14), dp(10));

        FrameLayout backBtn = makeCircleIconBtn(HerShapes.GlyphDrawable.ICON_BACK, theme.textPrimary, theme.surfaceElevated,
                new View.OnClickListener() {
                    @Override public void onClick(View v) { onBackPressed(); }
                });
        topBar.addView(backBtn);

        LinearLayout titleCol = new LinearLayout(this);
        titleCol.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        tlp.setMargins(dp(10), 0, dp(6), 0);

        headerTitle = new TextView(this);
        headerTitle.setTextColor(theme.textPrimary);
        headerTitle.setTextSize(17.5f);
        headerTitle.setSingleLine(true);
        headerTitle.setEllipsize(TextUtils.TruncateAt.END);
        headerTitle.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));

        headerSub = new TextView(this);
        headerSub.setTextColor(theme.textSecondary);
        headerSub.setTextSize(10.5f);
        headerSub.setTypeface(Typeface.MONOSPACE);
        headerSub.setSingleLine(true);
        headerSub.setEllipsize(TextUtils.TruncateAt.END);

        titleCol.addView(headerTitle);
        titleCol.addView(headerSub);
        topBar.addView(titleCol, tlp);

        LinearLayout seedPill = buildHeaderSeedPicker();
        LinearLayout.LayoutParams splp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        splp.rightMargin = dp(6);
        topBar.addView(seedPill, splp);

        FrameLayout modeBtn = makeCircleIconBtn(
                theme.isDark ? HerShapes.GlyphDrawable.ICON_BRIGHTNESS : HerShapes.GlyphDrawable.ICON_MOON,
                theme.textPrimary, theme.surfaceElevated,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        ModPrefs.putStr(SettingsActivity.this, "theme_polarity", theme.isDark ? "light" : "dark");
                        ModTheme.invalidateThemeCache();
                        ModTheme.notifyAppThemeRefresh(SettingsActivity.this);
                        markNeedsRestart();
                        restyleKeepingScroll();
                    }
                });
        topBar.addView(modeBtn);
        topShell.addView(topBar);

        View topDiv = new View(this);
        topDiv.setBackgroundColor(theme.strokeSubtle);
        topShell.addView(topDiv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, hairlinePx()));
        outer.addView(topShell);

        // Website Pill Search Bar + Guide Button Row
        LinearLayout searchRow = new LinearLayout(this);
        searchRow.setOrientation(LinearLayout.HORIZONTAL);
        searchRow.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams srlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        srlp.setMargins(dp(14), dp(11), dp(14), dp(9));

        LinearLayout searchWrap = new LinearLayout(this);
        searchWrap.setOrientation(LinearLayout.HORIZONTAL);
        searchWrap.setGravity(Gravity.CENTER_VERTICAL);
        searchWrap.setPadding(dp(13), dp(5), dp(8), dp(5));
        searchWrap.setBackground(HerShapes.squircleCard(theme.surfaceCard, theme.strokeSubtle, hairlinePx(), dp(18)));

        ImageView searchIco = new ImageView(this);
        searchIco.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_SEARCH, theme.textSecondary));
        searchWrap.addView(searchIco, new LinearLayout.LayoutParams(dp(17), dp(17)));

        searchInput = new EditText(this);
        searchInput.setHint("Поиск по функциям и настройкам...");
        searchInput.setHintTextColor(theme.textSecondary);
        searchInput.setTextColor(theme.textPrimary);
        searchInput.setTextSize(13.8f);
        searchInput.setBackground(null);
        searchInput.setSingleLine(true);
        searchInput.setPadding(dp(10), dp(6), dp(8), dp(6));
        searchInput.setText(searchQuery);
        if (!searchQuery.isEmpty()) searchInput.setSelection(searchQuery.length());

        final TextView kbdHint = new TextView(this);
        kbdHint.setText("/");
        kbdHint.setTextColor(theme.textSecondary);
        kbdHint.setTextSize(11f);
        kbdHint.setTypeface(Typeface.MONOSPACE, Typeface.BOLD);
        kbdHint.setPadding(dp(7), dp(2), dp(7), dp(2));
        kbdHint.setBackground(HerShapes.squircleCard(theme.surfaceElevated, theme.strokeSubtle, hairlinePx(), dp(7)));
        kbdHint.setVisibility(searchQuery.isEmpty() ? View.VISIBLE : View.GONE);

        final FrameLayout clearBtn = new FrameLayout(this);
        clearBtn.setVisibility(searchQuery.isEmpty() ? View.GONE : View.VISIBLE);
        ImageView clearIco = new ImageView(this);
        clearIco.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_CLOSE, theme.textSecondary));
        clearBtn.addView(clearIco, new FrameLayout.LayoutParams(dp(15), dp(15), Gravity.CENTER));
        clearBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                searchInput.setText("");
            }
        });

        searchInput.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {}
            @Override
            public void afterTextChanged(Editable s) {
                boolean hasText = s != null && s.length() > 0;
                clearBtn.setVisibility(hasText ? View.VISIBLE : View.GONE);
                kbdHint.setVisibility(hasText ? View.GONE : View.VISIBLE);
                String next = s == null ? "" : s.toString().trim();
                if (!next.equals(searchQuery)) {
                    searchQuery = next;
                    renderStageImmediate(true);
                }
            }
        });
        searchWrap.addView(searchInput, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        searchWrap.addView(kbdHint);
        searchWrap.addView(clearBtn, new LinearLayout.LayoutParams(dp(30), dp(30)));

        LinearLayout.LayoutParams swlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        swlp.rightMargin = dp(8);
        searchRow.addView(searchWrap, swlp);

        FrameLayout guideBtn = makeCircleIconBtn(HerShapes.GlyphDrawable.ICON_BOOK, theme.primaryAccent, theme.surfaceCard,
                new View.OnClickListener() {
                    @Override public void onClick(View v) { openTutorialSheet(0); }
                });
        guideBtn.setLayoutParams(new LinearLayout.LayoutParams(dp(40), dp(40)));
        searchRow.addView(guideBtn);
        outer.addView(searchRow, srlp);

        tabsHost = new LinearLayout(this);
        tabsHost.setOrientation(LinearLayout.VERTICAL);
        outer.addView(tabsHost, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        // Scrollable Content Stage
        mainScroll = new ScrollView(this);
        mainScroll.setVerticalScrollBarEnabled(false);
        stageHost = new LinearLayout(this);
        stageHost.setOrientation(LinearLayout.VERTICAL);
        stageHost.setPadding(dp(14), dp(2), dp(14), dp(96));
        mainScroll.addView(stageHost);

        outer.addView(mainScroll, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        rootShell.addView(outer, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        restartBar = buildFloatingRestartBar();
        FrameLayout.LayoutParams rlp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.BOTTOM);
        rlp.setMargins(dp(16), dp(8), dp(16), dp(16));
        rootShell.addView(restartBar, rlp);

        setContentView(rootShell);
        renderStageImmediate(false);
        refreshRestartBar();
        if (prevY > 0) {
            final int y = prevY;
            mainScroll.post(new Runnable() {
                @Override public void run() { mainScroll.scrollTo(0, y); }
            });
        }
    }

    private void restyleKeepingScroll() {
        savedScrollY = mainScroll != null ? mainScroll.getScrollY() : 0;
        buildShell();
    }

    private void navigateToSection(final String sec) {
        if (sec == null) {
            navigateBackToHub();
            return;
        }
        HerMotion.hapticTick(rootShell);
        if (!searchQuery.isEmpty()) {
            searchQuery = "";
            searchInput.setText("");
        }
        currentSection = sec;
        savedScrollY = 0;
        HerMotion.navigate(stageHost, 1f, new Runnable() {
            @Override
            public void run() {
                renderStageImmediate(false);
                if (mainScroll != null) mainScroll.scrollTo(0, 0);
            }
        });
    }

    private void navigateBackToHub() {
        HerMotion.hapticTick(rootShell);
        currentSection = null;
        HerMotion.navigate(stageHost, -1f, new Runnable() {
            @Override
            public void run() {
                renderStageImmediate(false);
                if (mainScroll != null) mainScroll.scrollTo(0, 0);
            }
        });
    }

    private LinearLayout buildHeaderSeedPicker() {
        LinearLayout pill = new LinearLayout(this);
        pill.setOrientation(LinearLayout.HORIZONTAL);
        pill.setGravity(Gravity.CENTER_VERTICAL);
        pill.setPadding(dp(5), dp(5), dp(5), dp(5));
        pill.setBackground(HerShapes.squircleCard(theme.surfaceElevated, theme.strokeSubtle, hairlinePx(), dp(18)));

        String cur = HerTheme.getThemePreset(this);
        final String[] keys = new String[]{"violet", "ocean", "emerald", "mono"};
        final int[] lightColors = new int[]{0xFF6750A4, 0xFF1B5D8C, 0xFF34693F, 0xFF3A3A42};
        final int[] darkColors = new int[]{0xFFD0BCFF, 0xFF8FD0FF, 0xFF9CD4A3, 0xFFE4E4EC};

        for (int i = 0; i < keys.length; i++) {
            final String key = keys[i];
            boolean sel = key.equals(cur);
            View dot = new View(this);
            int dotCol = theme.isDark ? darkColors[i] : lightColors[i];
            if (sel) {
                dot.setBackground(HerShapes.squircleCard(dotCol, theme.textPrimary, dp(1.8f), dp(6.5f)));
            } else {
                dot.setBackground(HerShapes.oval(dotCol, 0, 0));
            }
            HerMotion.touch(dot);
            dot.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HerMotion.hapticTick(v);
                    applyThemePreset(key);
                }
            });
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(dp(19), dp(19));
            if (i > 0) dlp.leftMargin = dp(4);
            pill.addView(dot, dlp);
        }
        return pill;
    }

    private void renderTabsStrip() {
        if (tabsHost == null) return;
        tabsHost.removeAllViews();
        if (!searchQuery.isEmpty()) {
            tabsHost.setVisibility(View.GONE);
            return;
        }
        tabsHost.setVisibility(View.VISIBLE);

        HorizontalScrollView hsv = new HorizontalScrollView(this);
        hsv.setHorizontalScrollBarEnabled(false);
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.HORIZONTAL);
        box.setPadding(dp(4), dp(4), dp(4), dp(4));
        box.setBackground(HerShapes.squircleCard(theme.surfaceCard, theme.strokeSubtle, hairlinePx(), dp(17)));

        final String[] ids = new String[]{null, SEC_STORE, SEC_PROFILE, SEC_THEME, SEC_FONTS, SEC_STREAKS, SEC_AYU, SEC_SYSTEM};
        final String[] names = new String[]{"Обзор", "Каталог", "Профиль", "Дизайн", "Шрифты", "Огоньки", "Приватность", "Система"};

        for (int i = 0; i < ids.length; i++) {
            final String id = ids[i];
            boolean sel = (id == null && currentSection == null) || (id != null && id.equals(currentSection));
            TextView tab = new TextView(this);
            tab.setText(names[i]);
            tab.setSingleLine(true);
            tab.setTextSize(12.5f);
            tab.setTypeface(Typeface.create("sans-serif-medium", sel ? Typeface.BOLD : Typeface.NORMAL));
            tab.setTextColor(sel ? theme.onPrimaryAccent : theme.textSecondary);
            tab.setPadding(dp(12), dp(7), dp(12), dp(7));
            tab.setBackground(HerShapes.rippleSquircle(
                    sel ? theme.primaryAccent : Color.TRANSPARENT,
                    theme.primaryContainer, 0, 0, dp(12.5f)));
            HerMotion.touch(tab);
            tab.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (id == null && currentSection == null) return;
                    if (id != null && id.equals(currentSection)) return;
                    navigateToSection(id);
                }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            if (i > 0) lp.leftMargin = dp(4);
            box.addView(tab, lp);
        }

        hsv.addView(box);
        LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        hlp.setMargins(dp(14), 0, dp(14), dp(10));
        tabsHost.addView(hsv, hlp);
    }

    private void renderStageImmediate(boolean animateSearch) {
        if (stageHost == null) return;
        stageHost.removeAllViews();
        renderTabsStrip();

        if (!searchQuery.isEmpty()) {
            headerTitle.setText("Поиск");
            headerSub.setText("Запрос: " + searchQuery);
            renderSearchResults(searchQuery);
            if (animateSearch) HerMotion.change(stageHost);
            return;
        }

        if (currentSection == null) {
            headerTitle.setText("HerMax");
            headerSub.setText("Версия 2.6.0 · " + theme.name);
            renderHomeHub();
            HerMotion.staggerChildren(stageHost);
        } else {
            headerTitle.setText(sectionTitle(currentSection));
            headerSub.setText("HerMax 2.6 · " + theme.name);
            renderSectionDetail(currentSection);
            HerMotion.staggerChildren(stageHost);
        }
    }

    // ---- Level 1: Material 3 Expressive Hub & Hero ----

    private void renderHomeHub() {
        stageHost.addView(buildHeroCard());
        stageHost.addView(buildLiveShowcaseCard());

        addSectionHeaderLabel(null, "Оформление и профиль");
        LinearLayout g1 = makeHubGroupContainer();

        addHubRow(g1, 0, SEC_STORE, HerShapes.GlyphDrawable.ICON_STORE,
                "Каталог дополнений HerStore",
                "Готовые стили, кириллические .TTF шрифты и наборы в 1 тап");

        long selfId = ModBadges.getSelfUserId(this);
        List<String> owned = HerBadgesV3.getOrderedBadgeIds(this, selfId, true, 0);
        int bCnt = owned != null ? owned.size() : 0;
        addHubRow(g1, 1, SEC_PROFILE, HerShapes.GlyphDrawable.ICON_BADGE,
                "Профиль, значки и музыка",
                (bCnt > 0 ? ("Значков: " + bCnt + " · ") : "") + "Аватар как в TG, Now Playing и рамки");

        addHubRow(g1, 2, SEC_THEME, HerShapes.GlyphDrawable.ICON_BUBBLE,
                "Темы, Liquid Glass и пузыри",
                theme.name + " · " + ModGlass.bubbleStyleName(ModPrefs.getInt(this, "bubble_style", 0))
                        + " · " + ModZoom.getZoomPercent(this) + "%");

        addHubRow(g1, 3, SEC_FONTS, HerShapes.GlyphDrawable.ICON_EDIT,
                "Шрифты и типографика",
                ModFonts.presetName(ModPrefs.getFontPreset(this)) + " · " + ModPrefs.getFontScale(this) + "%");
        stageHost.addView(g1);

        addSectionHeaderLabel(null, "Чаты, приватность и система");
        LinearLayout g2 = makeHubGroupContainer();

        int streaks = ModStreaks.countActiveStreaks(this);
        int freezes = ModStreaksV2.getFreezeCount(this);
        addHubRow(g2, 3, SEC_STREAKS, HerShapes.GlyphDrawable.ICON_FIRE,
                "Огоньки 1-на-1, фильтры и виджет",
                "Активных: " + streaks + " · Заморозок: " + freezes + " · Чипы папок");

        int hiddenCnt = HerPrivacy.getHiddenCount(this);
        addHubRow(g2, 4, SEC_AYU, HerShapes.GlyphDrawable.ICON_SHIELD,
                "Приватность+ и Анти-удаление Pro",
                "Полупрозрачные удалённые, сейф медиа" + (hiddenCnt > 0 ? (" · Скрыто: " + hiddenCnt) : " и биометрия"));

        addHubRow(g2, 5, SEC_SYSTEM, HerShapes.GlyphDrawable.ICON_TUNE,
                "Панель, звонки и система",
                "Liquid Glass док, звонки, обновления и бэкап");
        stageHost.addView(g2);
    }

    private LinearLayout buildHeroCard() {
        int endWash = HerTheme.blend(theme.surfaceCard, theme.primaryContainer, 0.60f);
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(16), dp(15), dp(16), dp(15));
        card.setBackground(HerShapes.storefrontHeroDrawable(
                theme.surfaceCard, endWash, theme.primaryAccent, theme.strokeSubtle, hairlinePx(), dp(26)));
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.bottomMargin = dp(13);
        card.setLayoutParams(clp);

        LinearLayout eyeRow = new LinearLayout(this);
        eyeRow.setOrientation(LinearLayout.HORIZONTAL);
        eyeRow.setGravity(Gravity.CENTER_VERTICAL);

        TextView eye = new TextView(this);
        eye.setText("MAX 26.34.1 · Material 3 Expressive");
        eye.setTextColor(theme.primaryAccent);
        eye.setTextSize(10.5f);
        eye.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        eye.setPadding(dp(10), dp(4), dp(10), dp(4));
        eye.setBackground(HerShapes.squircleCard(
                (theme.surfaceCard & 0x00FFFFFF) | 0xDE000000, theme.strokeSubtle, hairlinePx(), dp(99)));
        eyeRow.addView(eye);

        View spEye = new View(this);
        eyeRow.addView(spEye, new LinearLayout.LayoutParams(0, 1, 1f));

        TextView verPill = new TextView(this);
        verPill.setText("2.6.0");
        verPill.setTextColor(theme.textSecondary);
        verPill.setTextSize(10.5f);
        verPill.setTypeface(Typeface.MONOSPACE, Typeface.BOLD);
        verPill.setPadding(dp(8), dp(4), dp(8), dp(4));
        verPill.setBackground(HerShapes.squircleCard(theme.surfaceElevated, theme.strokeSubtle, hairlinePx(), dp(8)));
        eyeRow.addView(verPill);
        card.addView(eyeRow);

        final long selfId = ModBadges.getSelfUserId(this);
        List<String> owned = HerBadgesV3.getOrderedBadgeIds(this, selfId, true, 0);
        int bCnt = owned != null ? owned.size() : 0;
        String vibe = HerDialogs.cleanVibeText(ModPrefs.getStr(this, "self_vibe", ""));
        ModMusic.TrackItem track = ModMusic.currentTrack(this);

        LinearLayout top = new LinearLayout(this);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);
        top.setPadding(0, dp(13), 0, 0);

        FrameLayout avatarHost = new FrameLayout(this);
        FrameLayout frameView = null;
        try {
            frameView = ModFrames.makeFramePreviewView(this, ModPrefs.getFrameStyle(this), 56);
        } catch (Throwable ignored) {}
        if (frameView != null) {
            FrameLayout innerLogo = new FrameLayout(this);
            innerLogo.setBackground(new HerShapes.ScallopedDrawable(theme.primaryContainer, theme.primaryAccent,
                    HerShapes.GlyphDrawable.ICON_SPARK, 12));
            frameView.addView(innerLogo, new FrameLayout.LayoutParams(dp(40), dp(40), Gravity.CENTER));
            avatarHost.addView(frameView, new FrameLayout.LayoutParams(dp(56), dp(56), Gravity.CENTER));
        } else {
            avatarHost.setBackground(new HerShapes.ScallopedDrawable(theme.primaryContainer, theme.primaryAccent,
                    HerShapes.GlyphDrawable.ICON_SPARK, 12));
        }
        top.addView(avatarHost, new LinearLayout.LayoutParams(dp(56), dp(56)));

        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        ilp.leftMargin = dp(13);

        TextView titleTv = new TextView(this);
        titleTv.setText(selfId > 0L ? ("Профиль " + selfId) : "Мой профиль HerMax");
        titleTv.setTextColor(theme.heroTextPrimary);
        titleTv.setTextSize(18.5f);
        titleTv.setSingleLine(true);
        titleTv.setEllipsize(TextUtils.TruncateAt.END);
        titleTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        col.addView(titleTv);

        TextView subTv = new TextView(this);
        String subLine;
        if (!vibe.isEmpty()) subLine = vibe;
        else if (ModPrefs.getBool(this, "music_enabled", true) && track != null && track.title != null && !track.title.isEmpty()) {
            subLine = track.title + (track.artist != null && !track.artist.isEmpty() ? (" — " + track.artist) : "");
        } else if (selfId > 0L) {
            subLine = "Нажмите для копирования MAX ID";
        } else {
            subLine = "Откройте профиль MAX для облачной привязки";
        }
        subTv.setText(subLine);
        subTv.setTextColor(theme.heroTextSecondary);
        subTv.setTextSize(12.2f);
        subTv.setSingleLine(true);
        subTv.setEllipsize(TextUtils.TruncateAt.END);
        col.addView(subTv);
        if (selfId > 0L) {
            subTv.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { ModCore.copyToClipboard(SettingsActivity.this, "MAX ID", String.valueOf(selfId), "MAX ID скопирован"); }
            });
        }

        if (owned != null && !owned.isEmpty()) {
            LinearLayout strip = new LinearLayout(this);
            strip.setOrientation(LinearLayout.HORIZONTAL);
            strip.setPadding(0, dp(7), 0, 0);
            int max = Math.min(owned.size(), 8);
            for (int i = 0; i < max; i++) {
                final String bid = owned.get(i);
                ImageView biv = new ImageView(this);
                int bSz = dp(20);
                biv.setImageDrawable(HerBadgesV3.createBadgeDrawable(bid, bSz));
                LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(bSz, bSz);
                blp.rightMargin = dp(5);
                biv.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) { HerBadgesUI.showHolderSheet(SettingsActivity.this, selfId, "Ваш профиль", bid); }
                });
                strip.addView(biv, blp);
            }
            col.addView(strip);
        }
        top.addView(col, ilp);
        card.addView(top);

        // .detail-stats Bento Strip
        View statDiv = new View(this);
        statDiv.setBackgroundColor(theme.strokeSubtle);
        LinearLayout.LayoutParams sdl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, hairlinePx());
        sdl.setMargins(0, dp(13), 0, dp(11));
        card.addView(statDiv, sdl);

        int streaks = ModStreaks.countActiveStreaks(this);
        int freezes = ModStreaksV2.getFreezeCount(this);
        LinearLayout statsRow = new LinearLayout(this);
        statsRow.setOrientation(LinearLayout.HORIZONTAL);
        statsRow.addView(makeStatTile(HerShapes.GlyphDrawable.ICON_BADGE, "Значки", bCnt > 0 ? (bCnt + "/34") : "34", true));
        statsRow.addView(makeStatTile(HerShapes.GlyphDrawable.ICON_FIRE, "Серии", String.valueOf(streaks), true));
        statsRow.addView(makeStatTile(HerShapes.GlyphDrawable.ICON_SHIELD, "Щиты", freezes + "x24ч", false));
        card.addView(statsRow);

        // Clean Action Pills row (.detail-actions)
        LinearLayout actions = new LinearLayout(this);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.CENTER_VERTICAL);
        actions.setPadding(0, dp(12), 0, 0);

        TextView syncCloud = makeHeroPill("Сохранить в облако", true, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                ModCloud.uploadSelfStateAsync(SettingsActivity.this, true);
                HerBadgesV3.syncAllAsync(SettingsActivity.this, true, new Runnable() {
                    @Override public void run() { renderStageImmediate(false); }
                });
            }
        });
        LinearLayout.LayoutParams ap1 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.15f);
        ap1.rightMargin = dp(8);
        actions.addView(syncCloud, ap1);

        TextView codeBtn = makeHeroPill("Ввести код", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerBadgesUI.showRedeemModal(SettingsActivity.this, "", 0L, new Runnable() {
                    @Override public void run() { renderStageImmediate(false); }
                });
            }
        });
        LinearLayout.LayoutParams ap2 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 0.85f);
        ap2.rightMargin = dp(8);
        actions.addView(codeBtn, ap2);

        FrameLayout refreshBtn = new FrameLayout(this);
        int rSz = dp(40);
        refreshBtn.setBackground(HerShapes.rippleSquircle(
                (theme.surfaceCard & 0x00FFFFFF) | 0xD8000000, theme.primaryContainer, theme.strokeSubtle, hairlinePx(), dp(13)));
        ImageView rIco = new ImageView(this);
        rIco.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_REFRESH, theme.primaryAccent));
        refreshBtn.addView(rIco, new FrameLayout.LayoutParams(dp(18), dp(18), Gravity.CENTER));
        HerMotion.touch(refreshBtn);
        refreshBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                Toast.makeText(SettingsActivity.this, "Обновляем профили и облако...", Toast.LENGTH_SHORT).show();
                ModCloud.fetchKnownPeersAsync(SettingsActivity.this);
                HerBadgesV3.syncAllAsync(SettingsActivity.this, true, new Runnable() {
                    @Override public void run() { renderStageImmediate(false); }
                });
            }
        });
        actions.addView(refreshBtn, new LinearLayout.LayoutParams(rSz, rSz));

        card.addView(actions);
        return card;
    }

    private LinearLayout makeStatTile(int glyph, String label, String val, boolean marginRight) {
        LinearLayout tile = new LinearLayout(this);
        tile.setOrientation(LinearLayout.HORIZONTAL);
        tile.setGravity(Gravity.CENTER_VERTICAL);
        tile.setPadding(dp(9), dp(8), dp(8), dp(8));
        int bgCol = (theme.surfaceCard & 0x00FFFFFF) | 0xB8000000;
        tile.setBackground(HerShapes.squircleCard(bgCol, theme.strokeSubtle, hairlinePx(), dp(14)));

        FrameLayout ico = new FrameLayout(this);
        ico.setBackground(HerShapes.squircleCard(theme.surfaceElevated, 0, 0, dp(9)));
        ImageView iv = new ImageView(this);
        iv.setImageDrawable(new HerShapes.GlyphDrawable(glyph, theme.primaryAccent));
        ico.addView(iv, new FrameLayout.LayoutParams(dp(14), dp(14), Gravity.CENTER));
        tile.addView(ico, new LinearLayout.LayoutParams(dp(26), dp(26)));

        LinearLayout c = new LinearLayout(this);
        c.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        clp.leftMargin = dp(7);

        TextView lt = new TextView(this);
        lt.setText(label);
        lt.setTextColor(theme.textSecondary);
        lt.setTextSize(9.5f);
        lt.setSingleLine(true);
        c.addView(lt);

        TextView vt = new TextView(this);
        vt.setText(val);
        vt.setTextColor(theme.textPrimary);
        vt.setTextSize(12.5f);
        vt.setTypeface(Typeface.MONOSPACE, Typeface.BOLD);
        vt.setSingleLine(true);
        c.addView(vt);

        tile.addView(c, clp);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        if (marginRight) tlp.rightMargin = dp(7);
        tile.setLayoutParams(tlp);
        return tile;
    }

    private LinearLayout buildLiveShowcaseCard() {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(HerShapes.squircleCard(theme.surfaceCard, theme.strokeSubtle, hairlinePx(), dp(24)));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = dp(14);
        card.setLayoutParams(lp);

        int topWash = HerTheme.blend(theme.surfaceCard, theme.primaryContainer, 0.45f);
        LinearLayout cover = new LinearLayout(this);
        cover.setOrientation(LinearLayout.HORIZONTAL);
        cover.setGravity(Gravity.CENTER_VERTICAL);
        cover.setPadding(dp(15), dp(12), dp(14), dp(12));
        GradientDrawable cg = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{theme.surfaceCard, topWash});
        float r = dp(24);
        cg.setCornerRadii(new float[]{r, r, r, r, 0f, 0f, 0f, 0f});
        cover.setBackground(cg);

        LinearLayout info = new LinearLayout(this);
        info.setOrientation(LinearLayout.VERTICAL);
        TextView ey = new TextView(this);
        ey.setText("Быстрый доступ");
        ey.setTextColor(theme.primaryAccent);
        ey.setTextSize(11f);
        ey.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        info.addView(ey);

        int barStyle = ModPrefs.getBarStyle(this);
        String barName = barStyle == 2 ? "Liquid Glass" : (barStyle == 1 ? "Капсула M3" : "Стандарт");
        String frameName = ModFrames.styleName(ModPrefs.getFrameStyle(this));
        TextView meta = new TextView(this);
        meta.setText("Док: " + barName + " · Рамка: " + frameName);
        meta.setTextColor(theme.textPrimary);
        meta.setTextSize(13.5f);
        meta.setSingleLine(true);
        meta.setEllipsize(TextUtils.TruncateAt.END);
        meta.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        meta.setPadding(0, dp(2), 0, 0);
        info.addView(meta);
        cover.addView(info, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView designPill = new TextView(this);
        designPill.setText("Поделиться темой");
        designPill.setTextColor(theme.primaryAccent);
        designPill.setTextSize(11.5f);
        designPill.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        designPill.setPadding(dp(11), dp(6), dp(11), dp(6));
        designPill.setBackground(HerShapes.rippleSquircle(theme.surfaceCard, theme.primaryContainer, theme.strokeSubtle, hairlinePx(), dp(12)));
        HerMotion.touch(designPill);
        designPill.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { HerThemeShare.showShareSheet(SettingsActivity.this); }
        });
        cover.addView(designPill);
        card.addView(cover);

        View div = new View(this);
        div.setBackgroundColor(theme.strokeSubtle);
        card.addView(div, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, hairlinePx()));

        // Music mini widget (matches #studio on website)
        final ModMusic.TrackItem track = ModMusic.currentTrack(this);
        final boolean hasTrack = track != null && track.path != null && !track.path.isEmpty();
        LinearLayout mRow = new LinearLayout(this);
        mRow.setOrientation(LinearLayout.HORIZONTAL);
        mRow.setGravity(Gravity.CENTER_VERTICAL);
        mRow.setPadding(dp(14), dp(11), dp(14), dp(12));

        FrameLayout playBtn = new FrameLayout(this);
        playBtn.setBackground(HerShapes.rippleOval(theme.primaryContainer, theme.primaryAccent));
        ImageView pIv = new ImageView(this);
        pIv.setImageDrawable(new HerShapes.GlyphDrawable(
                ModMusic.isPlaying() ? HerShapes.GlyphDrawable.ICON_PAUSE : HerShapes.GlyphDrawable.ICON_PLAY,
                theme.primaryAccent));
        playBtn.addView(pIv, new FrameLayout.LayoutParams(dp(17), dp(17), Gravity.CENTER));
        HerMotion.touch(playBtn);
        playBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                if (hasTrack) {
                    ModMusic.togglePlay(SettingsActivity.this);
                    renderStageImmediate(false);
                } else {
                    HerDialogs.showMusicSearchDialog(SettingsActivity.this, new Runnable() {
                        @Override public void run() { renderStageImmediate(false); }
                    });
                }
            }
        });
        mRow.addView(playBtn, new LinearLayout.LayoutParams(dp(38), dp(38)));

        LinearLayout mCol = new LinearLayout(this);
        mCol.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        mlp.leftMargin = dp(11);
        mlp.rightMargin = dp(8);
        TextView mT = new TextView(this);
        mT.setText((track != null && track.title != null && !track.title.isEmpty()) ? track.title : "Музыка в профиле");
        mT.setTextColor(theme.textPrimary);
        mT.setTextSize(13.5f);
        mT.setSingleLine(true);
        mT.setEllipsize(TextUtils.TruncateAt.END);
        mT.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        mCol.addView(mT);

        TextView mA = new TextView(this);
        mA.setText((track != null && track.artist != null && !track.artist.isEmpty()) ? track.artist : "Найдите трек или загрузите MP3");
        mA.setTextColor(theme.textSecondary);
        mA.setTextSize(11.5f);
        mA.setSingleLine(true);
        mA.setEllipsize(TextUtils.TruncateAt.END);
        mCol.addView(mA);
        mRow.addView(mCol, mlp);

        TextView pickTrackBtn = new TextView(this);
        pickTrackBtn.setText("Треки");
        pickTrackBtn.setTextColor(theme.textPrimary);
        pickTrackBtn.setTextSize(11.5f);
        pickTrackBtn.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        pickTrackBtn.setPadding(dp(11), dp(7), dp(11), dp(7));
        pickTrackBtn.setBackground(HerShapes.rippleSquircle(theme.surfaceElevated, theme.primaryContainer, theme.strokeSubtle, hairlinePx(), dp(12)));
        HerMotion.touch(pickTrackBtn);
        pickTrackBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerDialogs.showMusicSearchDialog(SettingsActivity.this, new Runnable() {
                    @Override public void run() { markNeedsRestart(); renderStageImmediate(false); }
                });
            }
        });
        mRow.addView(pickTrackBtn);
        card.addView(mRow);
        return card;
    }

    private TextView makeHeroPill(String label, boolean filled, final View.OnClickListener click) {
        TextView tv = new TextView(this);
        tv.setText(label);
        tv.setGravity(Gravity.CENTER);
        tv.setTextSize(12.5f);
        tv.setSingleLine(true);
        tv.setMaxLines(1);
        tv.setEllipsize(TextUtils.TruncateAt.END);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        if (filled) {
            tv.setTextColor(theme.onPrimaryAccent);
            tv.setBackground(HerShapes.rippleSquircle(theme.primaryAccent, theme.primaryContainer, 0, 0, dp(15)));
        } else {
            tv.setTextColor(theme.textPrimary);
            tv.setBackground(HerShapes.rippleSquircle(
                    (theme.surfaceCard & 0x00FFFFFF) | 0xDE000000, theme.primaryContainer, theme.strokeSubtle, hairlinePx(), dp(15)));
        }
        tv.setPadding(dp(12), dp(10), dp(12), dp(10));
        HerMotion.touch(tv);
        tv.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                if (click != null) click.onClick(v);
            }
        });
        return tv;
    }

    // ---- Level 2: Section Detail Screens ----

    private void renderSectionDetail(String sec) {
        if (SEC_STORE.equals(sec)) {
            HerAddonsStore.populateStoreSection(this, stageHost, new Runnable() {
                @Override
                public void run() {
                    markNeedsRestart();
                    restyleKeepingScroll();
                }
            });
        } else if (SEC_PROFILE.equals(sec)) {
            stageHost.addView(buildHeroCard());
            renderProfileSection(null);
        } else if (SEC_THEME.equals(sec)) {
            stageHost.addView(buildThemeSwatchPreviewCard());
            renderThemeSection(null);
        } else if (SEC_FONTS.equals(sec)) {
            renderFontsSection(null);
        } else if (SEC_STREAKS.equals(sec)) {
            renderStreaksSection(null);
        } else if (SEC_AYU.equals(sec)) {
            renderAyuSection(null);
        } else if (SEC_SYSTEM.equals(sec)) {
            renderSystemSection(null);
        }
    }

    // ---- Section 1: Profile, Badges, Music & Avatar Frames ----

    private void renderProfileSection(String q) {
        final long selfId = ModBadges.getSelfUserId(this);

        if (matchesQuery(q, "значки бейджи код активация профиль max id вайб статус каталог облако")) {
            LinearLayout card = makeGroupCard("Облачные значки и ID", "Синхронизация профилей, групп и каналов");
            addActionRow(card, HerShapes.GlyphDrawable.ICON_COPY,
                    selfId > 0L ? ("Ваш MAX ID: " + selfId) : "MAX ID не определён",
                    selfId > 0L ? "Нажмите, чтобы скопировать ID" : "Откройте свой профиль в MAX",
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            if (selfId > 0L) ModCore.copyToClipboard(SettingsActivity.this, "MAX ID", String.valueOf(selfId), "MAX ID скопирован");
                            else Toast.makeText(SettingsActivity.this, "Сначала откройте свой профиль в MAX", Toast.LENGTH_SHORT).show();
                        }
                    });
            addGroupDivider(card);

            addActionRow(card, HerShapes.GlyphDrawable.ICON_TAG,
                    "Активировать код значка",
                    "Вставить код или ссылку из HerStore",
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            HerBadgesUI.showRedeemModal(SettingsActivity.this, "", 0L, new Runnable() {
                                @Override public void run() { renderStageImmediate(false); }
                            });
                        }
                    });
            addGroupDivider(card);

            addActionRow(card, HerShapes.GlyphDrawable.ICON_BADGE,
                    "Каталог 34 значков",
                    "Все векторные бейджи и их описания",
                    new View.OnClickListener() {
                        @Override public void onClick(View v) { HerBadgesUI.showCatalogSheet(SettingsActivity.this); }
                    });
            addGroupDivider(card);

            addActionRow(card, HerShapes.GlyphDrawable.ICON_REFRESH,
                    "Обновить профили",
                    "Подтянуть облачные значки и стили собеседников",
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            Toast.makeText(SettingsActivity.this, "Обновляем...", Toast.LENGTH_SHORT).show();
                            ModCloud.fetchKnownPeersAsync(SettingsActivity.this);
                            HerBadgesV3.syncAllAsync(SettingsActivity.this, true, new Runnable() {
                                @Override public void run() {
                                    Toast.makeText(SettingsActivity.this, "Профили обновлены", Toast.LENGTH_SHORT).show();
                                    renderStageImmediate(false);
                                }
                            });
                        }
                    });

            if (selfId == 130431202L) {
                addGroupDivider(card);
                addActionRow(card, HerShapes.GlyphDrawable.ICON_CODE,
                        "Панель создателя (ID 130431202)",
                        "Быстрая выдача статусов и синхронизация",
                        new View.OnClickListener() {
                            @Override
                            public void onClick(View v) {
                                HerBadgesUI.showCreatorGrantSheet(SettingsActivity.this, new Runnable() {
                                    @Override public void run() { renderStageImmediate(false); }
                                });
                            }
                        });
            }

            addGroupDivider(card);
            addSwitchRow(card, "Показывать облачные значки", "В списках чатов, шапках и профилях",
                    "badge_show_v3", HerBadgesV3.isShowBadgesEnabled(this), new OnToggleListener() {
                        @Override public void onToggle(boolean val) {
                            HerBadgesV3.setShowBadgesEnabled(SettingsActivity.this, val);
                            markNeedsRestart();
                        }
                    });
            addGroupDivider(card);
            addSwitchRow(card, "Фирменный значок HerMax", "Отображать бейдж клиента у вас в профиле",
                    "badge_show_hermax", ModPrefs.getBool(this, "badge_show_hermax", true), new OnToggleListener() {
                        @Override public void onToggle(boolean val) {
                            ModPrefs.putBool(SettingsActivity.this, "badge_show_hermax", val);
                            markNeedsRestart();
                        }
                    });
            addGroupDivider(card);
            addSwitchRow(card, "Определять других с HerMax", "Делиться невидимой меткой совместимости в чатах",
                    "badge_peer_tag", ModPrefs.getBool(this, "badge_peer_tag", true), null);

            stageHost.addView(card);
        }

        if (matchesQuery(q, "телеграм аватарка аватар свайп профиль крупное фото разворачивать")) {
            LinearLayout tgCard = makeGroupCard("Аватар профиля в стиле Telegram", "Жест разворачивания фото на всю ширину шапки без нажатия");
            addSwitchRow(tgCard, "Разворачивать аватар свайпом",
                    "Потяните шапку или аватарку в профиле, чтобы раскрыть полное фото",
                    "tg_expand_avatar", ModPrefs.getBool(this, "tg_expand_avatar", true), null);
            addSwitchRow(tgCard, "Открывать профиль сразу с крупным фото",
                    "Показывать развёрнутую аватарку по умолчанию при входе в профиль",
                    "tg_avatar_start_expanded", ModPrefs.getBool(this, "tg_avatar_start_expanded", false), null);
            stageHost.addView(tgCard);
        }

        if (matchesQuery(q, "вайб статус рядом мечтаю наушниках")) {
            LinearLayout card = makeGroupCard("Статус (вайб) рядом с именем", "Без эмодзи — чистый аккуратный тег");
            final String curVibe = HerDialogs.cleanVibeText(ModPrefs.getStr(this, "self_vibe", ""));
            String[] vibes = new String[]{"Без статуса", "Рядом", "Мечтаю", "На вайбе", "В наушниках", "Занят", "Ночной", "Про"};
            int activeV = 0;
            for (int i = 1; i < vibes.length; i++) {
                if (vibes[i].equalsIgnoreCase(curVibe)) { activeV = i; break; }
            }
            addChoiceChipsRow(card, vibes, vibes, activeV, new OnPickIntListener() {
                @Override
                public void onPick(int idx) {
                    String next = idx == 0 ? "" : vibes[idx];
                    ModPrefs.putStr(SettingsActivity.this, "self_vibe", next);
                    ModCore.invalidateTitleCache();
                    ModCloud.uploadSelfStateAsync(SettingsActivity.this, false);
                    renderStageImmediate(false);
                }
            });
            addActionRow(card, HerShapes.GlyphDrawable.ICON_EDIT,
                    "Свой текст вайба",
                    curVibe.isEmpty() ? "Задать до 18 символов" : ("Сейчас: " + curVibe),
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            HerSheet.showInputSheet(SettingsActivity.this, theme,
                                    "Статус (вайб)", "Будет виден рядом с вашим именем у друзей с HerMax",
                                    "Например: Кофе и код", curVibe, "Сохранить",
                                    new HerSheet.OnTextSubmitListener() {
                                        @Override
                                        public void onSubmit(Dialog dlg, String text) {
                                            String clean = HerDialogs.cleanVibeText(text);
                                            if (clean.length() > 18) clean = clean.substring(0, 18);
                                            ModPrefs.putStr(SettingsActivity.this, "self_vibe", clean);
                                            ModCore.invalidateTitleCache();
                                            ModCloud.uploadSelfStateAsync(SettingsActivity.this, false);
                                            dlg.dismiss();
                                            renderStageImmediate(false);
                                        }
                                    });
                        }
                    });
            stageHost.addView(card);
        }

        if (matchesQuery(q, "музыка трек плеер профиль превью mp3")) {
            LinearLayout card = makeGroupCard("Музыка в профиле", "Встроенный плеер с волнистой иконкой");
            addSwitchRow(card, "Показывать карточку трека", "Отображает выбранный трек в шапке профиля",
                    "music_enabled", ModPrefs.getBool(this, "music_enabled", true), new OnToggleListener() {
                        @Override public void onToggle(boolean val) { markNeedsRestart(); }
                    });
            addGroupDivider(card);

            final ModMusic.TrackItem track = ModMusic.currentTrack(this);
            String tTitle = (track != null && track.title != null && !track.title.isEmpty()) ? track.title : "Трек не выбран";
            String tSub = (track != null && track.artist != null && !track.artist.isEmpty()) ? track.artist : "Найдите онлайн или загрузите файл";
            addActionRow(card,
                    ModMusic.isPlaying() ? HerShapes.GlyphDrawable.ICON_PAUSE : HerShapes.GlyphDrawable.ICON_PLAY,
                    tTitle, tSub,
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            if (track == null || track.path == null || track.path.isEmpty()) {
                                HerDialogs.showMusicSearchDialog(SettingsActivity.this, new Runnable() {
                                    @Override public void run() { renderStageImmediate(false); }
                                });
                            } else {
                                ModMusic.togglePlay(SettingsActivity.this);
                                renderStageImmediate(false);
                            }
                        }
                    });
            addGroupDivider(card);

            addActionRow(card, HerShapes.GlyphDrawable.ICON_SEARCH,
                    "Поиск трека онлайн (превью 30 сек)",
                    "Каталог треков с синхронизацией в облако",
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            HerDialogs.showMusicSearchDialog(SettingsActivity.this, new Runnable() {
                                @Override public void run() {
                                    markNeedsRestart();
                                    renderStageImmediate(false);
                                }
                            });
                        }
                    });
            addGroupDivider(card);

            addActionRow(card, HerShapes.GlyphDrawable.ICON_MUSIC,
                    "Загрузить свой MP3 / M4A файл",
                    "Добавить локальный трек с устройства",
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            try {
                                Intent pick = new Intent(Intent.ACTION_GET_CONTENT);
                                pick.setType("audio/*");
                                startActivityForResult(Intent.createChooser(pick, "Выберите аудиофайл"), REQ_TRACK_PICK);
                            } catch (Throwable t) {
                                Toast.makeText(SettingsActivity.this, "Не удалось открыть выбор файла", Toast.LENGTH_SHORT).show();
                            }
                        }
                    });
            addGroupDivider(card);

            int mIco = ModPrefs.getMusicIcon(this);
            addChoiceChipsRow(card,
                    new String[]{"Нота", "Эквалайзер", "Винил", "Волна"},
                    new String[]{"Нота", "Эквалайзер", "Винил", "Волна"},
                    mIco,
                    new OnPickIntListener() {
                        @Override
                        public void onPick(int idx) {
                            ModPrefs.putInt(SettingsActivity.this, "music_icon", idx);
                            markNeedsRestart();
                            renderStageImmediate(false);
                        }
                    });

            stageHost.addView(card);
        }

        if (matchesQuery(q, "рамка аватара форма сквиркл волна соты неон цвет")) {
            LinearLayout card = makeGroupCard("Рамка и форма аватара", "Обрезка и стиль контура в профиле");
            addSwitchRow(card, "Включить рамку аватара", "Рисует выбранную форму в профилях",
                    "frames_enabled", ModPrefs.isFramesEnabled(this), new OnToggleListener() {
                        @Override public void onToggle(boolean val) {
                            ModFrames.invalidateCache();
                            markNeedsRestart();
                        }
                    });
            addGroupDivider(card);

            addSubLabel(card, "Форма рамки");
            String[] fTitles = new String[]{"Нет", "Кольцо", "Двойная", "Пунктир", "Мягкая", "Углы", "Неон", "Волна", "Сквиркл", "Соты"};
            int curFrame = ModPrefs.getFrameStyle(this);
            addChoiceChipsRow(card, fTitles, fTitles, curFrame, new OnPickIntListener() {
                @Override
                public void onPick(int idx) {
                    ModPrefs.putInt(SettingsActivity.this, "frame_style", idx);
                    ModFrames.invalidateCache();
                    ModCloud.uploadSelfStateAsync(SettingsActivity.this, false);
                    markNeedsRestart();
                    renderStageImmediate(false);
                }
            });

            addSubLabel(card, "Цвет рамки");
            String[] cTitles = new String[]{"Акцент", "Лайм", "Океан", "Блоссом", "Мята", "Золото", "Моно"};
            int curCol = ModPrefs.getInt(this, "frame_color", 0);
            addChoiceChipsRow(card, cTitles, cTitles, curCol, new OnPickIntListener() {
                @Override
                public void onPick(int idx) {
                    ModPrefs.putInt(SettingsActivity.this, "frame_color", idx);
                    ModFrames.invalidateCache();
                    ModCloud.uploadSelfStateAsync(SettingsActivity.this, false);
                    markNeedsRestart();
                    renderStageImmediate(false);
                }
            });
            stageHost.addView(card);
        }
    }

    // ---- Section 2: Themes, Monet RGB, Glass & Zoom ----

    private LinearLayout buildThemeSwatchPreviewCard() {
        LinearLayout card = makeGroupCard("Палитры HerStore и Pixel", "Первые 4 повторяют быстрый переключатель сайта, остальные — доп. темы");

        final String[] keys = new String[]{"violet", "ocean", "emerald", "mono", "lavender", "blossom", "amber", "pixel", "custom", "default"};
        final String[] labels = new String[]{"Violet", "Ocean", "Sage", "Mono", "Lavender", "Blossom", "Gold", "Lime", "Monet", "MAX"};
        final int[] swatches = new int[]{0xFFD0BCFF, 0xFF8FD0FF, 0xFF9CD4A3, 0xFFE4E4EC, 0xFFDDCFFE, 0xFFF2B8B5, 0xFFF4C56A, 0xFFC8E86B, HerTheme.getCustomSeed(this), 0xFF3E7BFA};
        String cur = ModPrefs.getStr(this, "theme_mode", "violet");

        HorizontalScrollView hsv = new HorizontalScrollView(this);
        hsv.setHorizontalScrollBarEnabled(false);
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setPadding(dp(2), dp(6), dp(2), dp(6));

        for (int i = 0; i < keys.length; i++) {
            final String k = keys[i];
            boolean sel = k.equalsIgnoreCase(cur);

            LinearLayout item = new LinearLayout(this);
            item.setOrientation(LinearLayout.VERTICAL);
            item.setGravity(Gravity.CENTER_HORIZONTAL);
            item.setPadding(dp(8), dp(8), dp(8), dp(8));
            item.setBackground(HerShapes.rippleSquircle(
                    sel ? theme.primaryContainer : theme.surfaceElevated,
                    theme.primaryContainer,
                    sel ? theme.primaryAccent : 0,
                    dp(18)));

            View circle = new View(this);
            circle.setBackground(HerShapes.oval(swatches[i], sel ? theme.textPrimary : 0x33FFFFFF, dp(2)));
            item.addView(circle, new LinearLayout.LayoutParams(dp(34), dp(34)));

            TextView lbl = new TextView(this);
            lbl.setText(labels[i]);
            lbl.setTextSize(11.5f);
            lbl.setSingleLine(true);
            lbl.setTextColor(sel ? theme.primaryAccent : theme.textSecondary);
            lbl.setTypeface(Typeface.create("sans-serif-medium", sel ? Typeface.BOLD : Typeface.NORMAL));
            lbl.setPadding(0, dp(5), 0, 0);
            item.addView(lbl);

            LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(dp(74), ViewGroup.LayoutParams.WRAP_CONTENT);
            ilp.rightMargin = dp(8);
            HerMotion.touch(item);
            item.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HerMotion.hapticTick(v);
                    if ("custom".equals(k)) {
                        showCustomMonetPickerSheet();
                        return;
                    }
                    applyThemePreset(k);
                }
            });
            row.addView(item, ilp);
        }
        hsv.addView(row);
        card.addView(hsv);
        return card;
    }

    private void applyThemePreset(String key) {
        ModPrefs.putStr(this, "theme_mode", key);
        ModTheme.invalidateThemeCache();
        ModTheme.notifyAppThemeRefresh(this);
        ModCore.invalidateTitleCache();
        markNeedsRestart();
        restyleKeepingScroll();
    }

    private void showCustomMonetPickerSheet() {
        int seed = HerTheme.getCustomSeed(this);
        String hex = String.format(Locale.US, "#%06X", (seed & 0x00FFFFFF));
        HerSheet.showInputSheet(this, theme,
                "Свой цвет Monet (RGB HEX)",
                "Укажите HEX-цвет, например #CBE96B (Lime), #F2B8B5 (Blossom) или #64B5F6",
                "#RRGGBB", hex, "Применить",
                new HerSheet.OnTextSubmitListener() {
                    @Override
                    public void onSubmit(Dialog dlg, String text) {
                        String raw = text.startsWith("#") ? text : ("#" + text);
                        try {
                            int parsed = Color.parseColor(raw);
                            ModPrefs.putInt(SettingsActivity.this, "custom_accent_color", parsed);
                            ModPrefs.putInt(SettingsActivity.this, "monet_seed", parsed);
                            dlg.dismiss();
                            applyThemePreset("custom");
                        } catch (Throwable t) {
                            Toast.makeText(SettingsActivity.this, "Введите корректный HEX, например #CBE96B", Toast.LENGTH_SHORT).show();
                        }
                    }
                });
    }

    private void renderThemeSection(String q) {
        if (matchesQuery(q, "режим тёмная светлая amoled тема полярность")) {
            LinearLayout card = makeGroupCard("Режим поверхности", "Светлый крем, Pixel Dark или чистый чёрный AMOLED");
            final String[] modes = new String[]{"auto", "dark", "light", "amoled"};
            final String[] labels = new String[]{"Авто", "Тёмная", "Светлая", "AMOLED"};
            String curPol = HerTheme.getPolarityMode(this);
            int active = 0;
            for (int i = 0; i < modes.length; i++) if (modes[i].equals(curPol)) active = i;
            addChoiceChipsRow(card, labels, labels, active, new OnPickIntListener() {
                @Override
                public void onPick(int idx) {
                    ModPrefs.putStr(SettingsActivity.this, "theme_polarity", modes[idx]);
                    ModTheme.invalidateThemeCache();
                    ModTheme.notifyAppThemeRefresh(SettingsActivity.this);
                    restyleKeepingScroll();
                }
            });
            addActionRow(card, HerShapes.GlyphDrawable.ICON_PALETTE,
                    "Задать свой Monet HEX цвет",
                    "Генерирует нейтральные поверхности и акцент из одного цвета",
                    new View.OnClickListener() {
                        @Override public void onClick(View v) { showCustomMonetPickerSheet(); }
                    });
            addActionRow(card, HerShapes.GlyphDrawable.ICON_SHARE,
                    "Поделиться своим стилем (hermax://theme)",
                    "Отправить готовую ссылку на вашу тему, пузыри и рамку другу",
                    new View.OnClickListener() {
                        @Override public void onClick(View v) { HerThemeShare.showShareSheet(SettingsActivity.this); }
                    });
            stageHost.addView(card);
        }

        if (matchesQuery(q, "пузыри bubble studio чат liquid glass поле ввода шапка хвостики градиент aurora")) {
            LinearLayout bCard = makeGroupCard("Bubble Studio и Liquid Glass в чате", "Живая настройка пузырей сообщений, капсулы ввода и шапки");

            // Interactive live preview of incoming & outgoing chat bubbles
            LinearLayout preview = new LinearLayout(this);
            preview.setOrientation(LinearLayout.VERTICAL);
            preview.setPadding(dp(14), dp(12), dp(14), dp(12));
            preview.setBackground(HerShapes.squircleCard(theme.bgCanvas, theme.strokeSubtle, hairlinePx(), dp(20)));

            int bRad = ModPrefs.getInt(this, "bubble_radius_dp", 18);
            int bStyle = ModPrefs.getInt(this, "bubble_style", 0);
            boolean tails = ModPrefs.getBool(this, "bubble_tails", true);
            float mainR = dp(bRad);
            float tailR = tails ? dp(5) : mainR;

            TextView inB = new TextView(this);
            inB.setText("Привет! Оцени новые стеклянные пузыри");
            inB.setTextColor(theme.textPrimary);
            inB.setTextSize(13.5f);
            inB.setPadding(dp(13), dp(9), dp(13), dp(9));
            GradientDrawable inGd = new GradientDrawable();
            inGd.setColor(theme.surfaceElevated);
            inGd.setCornerRadii(new float[]{mainR, mainR, mainR, mainR, mainR, mainR, tailR, tailR});
            inGd.setStroke(hairlinePx(), theme.strokeSubtle);
            inB.setBackground(inGd);
            HerMotion.touch(inB);
            inB.setClickable(true);
            LinearLayout.LayoutParams inLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            inLp.gravity = Gravity.START;
            inLp.bottomMargin = dp(8);
            preview.addView(inB, inLp);

            TextView outB = new TextView(this);
            outB.setText("Стиль: " + ModGlass.bubbleStyleName(bStyle) + " · " + bRad + "dp");
            outB.setTextColor(theme.onPrimaryAccent);
            outB.setTextSize(13.5f);
            outB.setPadding(dp(13), dp(9), dp(13), dp(9));
            int outEnd = bStyle == 2
                    ? HerTheme.blend(theme.primaryAccent, 0xFF4FC3F7, 0.38f)
                    : HerTheme.blend(theme.primaryAccent, theme.primaryContainer, bStyle == 0 ? 0f : 0.30f);
            GradientDrawable outGd = new GradientDrawable(GradientDrawable.Orientation.TL_BR,
                    new int[]{theme.primaryAccent, outEnd});
            outGd.setCornerRadii(new float[]{mainR, mainR, mainR, mainR, tailR, tailR, mainR, mainR});
            if (bStyle == 3) outGd.setStroke(hairlinePx(), 0x66FFFFFF);
            outB.setBackground(outGd);
            HerMotion.touch(outB);
            outB.setClickable(true);
            LinearLayout.LayoutParams outLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            outLp.gravity = Gravity.END;
            preview.addView(outB, outLp);

            LinearLayout.LayoutParams pvLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            pvLp.bottomMargin = dp(8);
            bCard.addView(preview, pvLp);

            addSubLabel(bCard, "Шейдер исходящих пузырей");
            String[] styleLabels = new String[]{"Классика", "Tonal", "Aurora", "Liquid Glass"};
            addChoiceChipsRow(bCard, styleLabels, styleLabels, bStyle, new OnPickIntListener() {
                @Override
                public void onPick(int idx) {
                    ModPrefs.putInt(SettingsActivity.this, "bubble_style", idx);
                    ModPrefs.bumpConfigVersion();
                    markNeedsRestart();
                    renderStageImmediate(false);
                }
            });

            addSwitchRow(bCard, "Хвостики у пузырей сообщений",
                    "Острый уголок со стороны автора сообщения",
                    "bubble_tails", tails, new OnToggleListener() {
                        @Override
                        public void onToggle(boolean val) {
                            ModPrefs.bumpConfigVersion();
                            markNeedsRestart();
                            renderStageImmediate(false);
                        }
                    });
            addSwitchRow(bCard, "Парящая капсула ввода Liquid Glass",
                    "Отделённое стеклянное поле набора текста с подсветкой фокуса",
                    "chat_liquid_input", ModPrefs.getBool(this, "chat_liquid_input", true), new OnToggleListener() {
                        @Override public void onToggle(boolean val) { markNeedsRestart(); }
                    });
            addSwitchRow(bCard, "Матовая шапка диалога",
                    "Полупрозрачная верхняя панель внутри открытого чата",
                    "chat_liquid_header", ModPrefs.getBool(this, "chat_liquid_header", true), new OnToggleListener() {
                        @Override public void onToggle(boolean val) { markNeedsRestart(); }
                    });
            stageHost.addView(bCard);
        }

        if (matchesQuery(q, "стекло total glass прозрачность скругление пузыри масштаб ui zoom")) {
            LinearLayout card = makeGroupCard("Стекло, геометрия и масштаб", "Настройка карточек, пузырей сообщений и UI Zoom");
            addSwitchRow(card, "Режим Total Glass", "Полупрозрачные обводки в стиле Liquid Glass",
                    "total_glass", HerTheme.isTotalGlass(this), new OnToggleListener() {
                        @Override public void onToggle(boolean val) { restyleKeepingScroll(); }
                    });
            addGroupDivider(card);

            addSubLabel(card, "Прозрачность панелей");
            final int[] alphas = new int[]{155, 195, 225, 255};
            String[] aLabels = new String[]{"60%", "76%", "88%", "100%"};
            int curA = ModPrefs.getCardAlpha(this);
            addChoiceChipsRow(card, aLabels, aLabels, closestIdx(alphas, curA), new OnPickIntListener() {
                @Override
                public void onPick(int idx) {
                    ModPrefs.putInt(SettingsActivity.this, "card_alpha", alphas[idx]);
                    markNeedsRestart();
                    renderStageImmediate(false);
                }
            });

            addSubLabel(card, "Скругление пузырей чата");
            final int[] bubbles = new int[]{10, 16, 20, 26};
            String[] bLabels = new String[]{"10dp", "16dp", "20dp", "26dp"};
            int curB = ModPrefs.getBubbleRadiusDp(this);
            addChoiceChipsRow(card, bLabels, bLabels, closestIdx(bubbles, curB), new OnPickIntListener() {
                @Override
                public void onPick(int idx) {
                    ModPrefs.putInt(SettingsActivity.this, "bubble_radius_dp", bubbles[idx]);
                    markNeedsRestart();
                    renderStageImmediate(false);
                }
            });

            addSubLabel(card, "Масштаб интерфейса (UI Zoom)");
            final int[] zooms = new int[]{85, 92, 100, 108, 115, 125};
            String[] zLabels = new String[]{"85%", "92%", "100%", "108%", "115%", "125%"};
            int curZ = ModZoom.getZoomPercent(this);
            addChoiceChipsRow(card, zLabels, zLabels, closestIdx(zooms, curZ), new OnPickIntListener() {
                @Override
                public void onPick(int idx) {
                    ModZoom.setZoomPercent(SettingsActivity.this, zooms[idx]);
                    markNeedsRestart();
                    renderStageImmediate(false);
                }
            });

            addSubLabel(card, "Плотность отступов в интерфейсе");
            String[] pads = new String[]{"Обычные", "Уютные", "Компактные"};
            addChoiceChipsRow(card, pads, pads, ModPrefs.getPaddingMode(this), new OnPickIntListener() {
                @Override
                public void onPick(int idx) {
                    ModPrefs.putInt(SettingsActivity.this, "padding_mode", idx);
                    markNeedsRestart();
                    renderStageImmediate(false);
                }
            });
            stageHost.addView(card);
        }
    }

    // ---- Section 3: Fonts & Typography ----

    private void renderFontsSection(String q) {
        if (matchesQuery(q, "шрифт текст размер жирность ник soft serif mono ttf otf")) {
            LinearLayout card = makeGroupCard("Системный шрифт клиента", "Широкие чипы без обрезания подписей");
            String[] presetLabels = new String[]{"Стандартный", "Soft Rounded", "Classic Serif", "Monospace", "Свой .ttf"};
            int curPreset = ModPrefs.getFontPreset(this);
            addChoiceChipsRow(card, presetLabels, presetLabels, curPreset, new OnPickIntListener() {
                @Override
                public void onPick(int idx) {
                    ModPrefs.putInt(SettingsActivity.this, "font_preset", idx);
                    ModFonts.invalidateCache();
                    markNeedsRestart();
                    renderStageImmediate(false);
                }
            });

            addActionRow(card, HerShapes.GlyphDrawable.ICON_DOWNLOAD,
                    "Загрузить шрифт .ttf или .otf",
                    ModFonts.hasCustomFont(this) ? "Пользовательский файл установлен" : "Выбрать файл шрифта с устройства",
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            fontImportForNickOnly = false;
                            launchFontPicker();
                        }
                    });
            addGroupDivider(card);

            addSubLabel(card, "Размер текста");
            final int[] scales = new int[]{90, 100, 110, 120};
            String[] sLabels = new String[]{"90%", "100%", "110%", "120%"};
            int curS = ModPrefs.getFontScale(this);
            addChoiceChipsRow(card, sLabels, sLabels, closestIdx(scales, curS), new OnPickIntListener() {
                @Override
                public void onPick(int idx) {
                    ModPrefs.putInt(SettingsActivity.this, "font_scale", scales[idx]);
                    ModFonts.invalidateCache();
                    markNeedsRestart();
                    renderStageImmediate(false);
                }
            });

            addSubLabel(card, "Насыщенность шрифта");
            final int[] weights = new int[]{400, 500, 600, 700};
            String[] wLabels = new String[]{"Обычный", "Средний", "Полужирный", "Жирный"};
            int curW = ModPrefs.getFontWeight(this);
            addChoiceChipsRow(card, wLabels, wLabels, closestIdx(weights, curW), new OnPickIntListener() {
                @Override
                public void onPick(int idx) {
                    ModPrefs.putInt(SettingsActivity.this, "font_weight", weights[idx]);
                    ModFonts.invalidateCache();
                    markNeedsRestart();
                    renderStageImmediate(false);
                }
            });
            stageHost.addView(card);

            LinearLayout nickCard = makeGroupCard("Шрифт и выделение ника", "Персональный стиль вашего имени");
            addSwitchRow(nickCard, "Жирный акцент ника", "Выделяет имя в профиле и панелях",
                    "nick_bold", ModPrefs.getBool(this, "nick_bold", false), new OnToggleListener() {
                        @Override public void onToggle(boolean val) { markNeedsRestart(); }
                    });
            addGroupDivider(nickCard);

            String[] nStyles = new String[]{"Стандарт", "Курсив", "Растянутый", "Моно", "Свой файл"};
            addChoiceChipsRow(nickCard, nStyles, nStyles, ModPrefs.getNickStyle(this), new OnPickIntListener() {
                @Override
                public void onPick(int idx) {
                    ModPrefs.putInt(SettingsActivity.this, "nick_style", idx);
                    ModFonts.invalidateCache();
                    markNeedsRestart();
                    renderStageImmediate(false);
                }
            });
            addActionRow(nickCard, HerShapes.GlyphDrawable.ICON_EDIT,
                    "Загрузить .ttf только для ника",
                    "Применить отдельный шрифт на заголовок профиля",
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            fontImportForNickOnly = true;
                            launchFontPicker();
                        }
                    });
            stageHost.addView(nickCard);
        }
    }

    private void launchFontPicker() {
        try {
            Intent pick = new Intent(Intent.ACTION_GET_CONTENT);
            pick.setType("*/*");
            startActivityForResult(Intent.createChooser(pick, "Выберите .ttf или .otf"), REQ_FONT_PICK);
        } catch (Throwable t) {
            Toast.makeText(this, "Не удалось открыть проводник", Toast.LENGTH_SHORT).show();
        }
    }

    // ---- Section 4: 1-on-1 Streaks ----

    private void renderStreaksSection(String q) {
        if (matchesQuery(q, "огоньки серии 1 на 1 заморозка чаты плашка фильтры папки виджет")) {
            LinearLayout card = makeGroupCard("Огоньки 1-на-1 и фильтры чатов", "Взаимные серии, быстрые чипы папок и виджет на рабочий стол");
            addSwitchRow(card, "Полоса чипов-фильтров над чатами",
                    "Все, Непрочитанные, Личные, Группы и Огоньки с пружинным индикатором",
                    "chat_filter_chips", ModPrefs.getBool(this, "chat_filter_chips", true), new OnToggleListener() {
                        @Override public void onToggle(boolean val) { markNeedsRestart(); }
                    });

            addSwitchRow(card, "Включить огоньки в личных чатах",
                    "Показывает серию после 3 дней взаимной переписки",
                    "streaks_enabled", ModPrefs.getBool(this, "streaks_enabled", true), new OnToggleListener() {
                        @Override public void onToggle(boolean val) {
                            ModCore.invalidateTitleCache();
                            markNeedsRestart();
                        }
                    });

            addSwitchRow(card, "Плашка огоньков в списке чатов",
                    "Компактный баннер над списком диалогов",
                    "show_streak_banner", ModPrefs.getBool(this, "show_streak_banner", true), new OnToggleListener() {
                        @Override public void onToggle(boolean val) {
                            ModPrefs.putBool(SettingsActivity.this, "streak_banner_dismissed_v2", !val);
                            markNeedsRestart();
                        }
                    });

            int freezes = ModStreaksV2.getFreezeCount(this);
            addActionRow(card, HerShapes.GlyphDrawable.ICON_FIRE,
                    "Открыть хаб огоньков и заморозки",
                    "Доступно заморозок на 24 часа: " + freezes,
                    new View.OnClickListener() {
                        @Override public void onClick(View v) { HerDialogs.showStreaksHubDialog(SettingsActivity.this); }
                    });

            addActionRow(card, HerShapes.GlyphDrawable.ICON_WIDGET,
                    "Виджет «HerMax Огоньки» на главный экран",
                    "Зажмите рабочий стол лаунчера Android → Виджеты → MAX (HerMax Огоньки)",
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            StreakWidgetProvider.requestUpdate(SettingsActivity.this);
                            Toast.makeText(SettingsActivity.this, "Виджет обновлён! Добавьте его через меню виджетов лаунчера", Toast.LENGTH_LONG).show();
                        }
                    });
            stageHost.addView(card);
        }
    }

    // ---- Section 5: Privacy+ & Anti-Delete Pro ----

    private void renderAyuSection(String q) {
        if (matchesQuery(q, "ayugram анти удаление правки архив гс голосовые нечиталка оффлайн фото телефон набор сейф скрытые биометрия пин призрак")) {
            long vaultBytes = HerAyuPro.measureVaultBytes(this);
            String vaultMb = String.format(Locale.US, "%.1f МБ", vaultBytes / 1048576.0f);

            LinearLayout card = makeGroupCard("Анти-удаление Pro и Сейф медиа", "Полупрозрачные удалённые прямо в чате, таймлайн правок и кэш файлов");
            addActionRow(card, HerShapes.GlyphDrawable.ICON_HISTORY,
                    "Архив сообщений и Сейф медиа",
                    "Открыть журнал удалённых, правок, ГС и кружков · Занято: " + vaultMb,
                    new View.OnClickListener() {
                        @Override public void onClick(View v) { ModAyu.openArchiveScreen(SettingsActivity.this); }
                    });

            addSwitchRow(card, "Анти-Удаление сообщений",
                    "Оставляет удалённые собеседником сообщения в базе чата",
                    "anti_delete", ModPrefs.getBool(this, "anti_delete", true), null);

            addSwitchRow(card, "Полупрозрачные удалённые прямо в чате",
                    "Отображает удалённые пузыри с прозрачностью 54% и плашкой «удалено»",
                    "ayu_ghost_bubbles", ModPrefs.getBool(this, "ayu_ghost_bubbles", true), null);

            addSwitchRow(card, "Анти-Редактирование (полная история)",
                    "Записывает все прошлые редакции текста с точным временем",
                    "anti_edit", ModPrefs.getBool(this, "anti_edit", true), null);

            addSwitchRow(card, "Сохранять удалённые фото, ГС и кружки",
                    "Автоматически копирует вложения в локальный сейф перед удалением",
                    "ayu_save_media", ModPrefs.getBool(this, "ayu_save_media", true), null);

            addSubLabel(card, "Лимит хранилища удалённых медиа");
            final int[] quotas = new int[]{100, 250, 500, 0};
            String[] qLabels = new String[]{"100 МБ", "250 МБ", "500 МБ", "Без лимита"};
            int curQ = ModPrefs.getInt(this, "ayu_vault_quota_mb", 250);
            int qIdx = 1;
            for (int i = 0; i < quotas.length; i++) if (quotas[i] == curQ) qIdx = i;
            addChoiceChipsRow(card, qLabels, qLabels, qIdx, new OnPickIntListener() {
                @Override
                public void onPick(int idx) {
                    ModPrefs.putInt(SettingsActivity.this, "ayu_vault_quota_mb", quotas[idx]);
                    renderStageImmediate(false);
                }
            });
            addGroupDivider(card);

            addActionRow(card, HerShapes.GlyphDrawable.ICON_HISTORY,
                    "Очистить старые медиа (>14 дн.)",
                    "Удаляет вложения старше 14 дней, оставляя свежие · Занято: " + vaultMb,
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            long freed = HerAyuPro.cleanOldVaultMedia(SettingsActivity.this, 14);
                            Toast.makeText(SettingsActivity.this,
                                    freed > 0L
                                            ? String.format(Locale.US, "Удалено старых медиа: %.1f МБ", freed / 1048576.0f)
                                            : "Нет файлов старше 14 дней",
                                    Toast.LENGTH_SHORT).show();
                            renderStageImmediate(false);
                        }
                    });
            addGroupDivider(card);

            addActionRow(card, HerShapes.GlyphDrawable.ICON_TRASH,
                    "Очистить весь Сейф медиа",
                    vaultBytes > 0L ? ("Освободить " + vaultMb + " сохранённых фото, ГС и кружков") : "Хранилище удалённых медиа пусто",
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            HerSheet.showConfirm(SettingsActivity.this, theme,
                                    "Очистить Сейф медиа?",
                                    "Сохранённые удалённые фото, голосовые и видеосообщения будут удалены с устройства.",
                                    "Очистить",
                                    new Runnable() {
                                        @Override
                                        public void run() {
                                            long freed = HerAyuPro.clearAllVaultMedia(SettingsActivity.this);
                                            Toast.makeText(SettingsActivity.this,
                                                    String.format(Locale.US, "Сейф очищен: %.1f МБ", freed / 1048576.0f),
                                                    Toast.LENGTH_SHORT).show();
                                            renderStageImmediate(false);
                                        }
                                    },
                                    "Отмена", null);
                        }
                    });
            stageHost.addView(card);

            LinearLayout vaultCard = makeGroupCard("Сейф скрытых чатов", "Вход из чатов: долгое нажатие на чип фильтра «Все»");
            int hiddenCnt = HerPrivacy.getHiddenCount(this);
            addActionRow(vaultCard, HerShapes.GlyphDrawable.ICON_LOCK,
                    "Открыть Сейф скрытых чатов",
                    hiddenCnt > 0 ? ("Скрыто диалогов: " + hiddenCnt) : "Спрятать личные диалоги под отпечаток пальца и PIN",
                    new View.OnClickListener() {
                        @Override public void onClick(View v) { HerPrivacy.unlockAndOpenVault(SettingsActivity.this, null); }
                    });
            addSwitchRow(vaultCard, "Разблокировка по биометрии",
                    "Использовать отпечаток пальца или лицо перед запросом PIN",
                    "vault_use_biometric", ModPrefs.getBool(this, "vault_use_biometric", true), null);
            addActionRow(vaultCard, HerShapes.GlyphDrawable.ICON_FINGERPRINT,
                    HerPrivacy.hasVaultPin(this) ? "Изменить PIN-код Сейфа" : "Задать 4-значный PIN-код Сейфа",
                    "Защитный код на случай недоступности биометрии",
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            HerPrivacy.showPinSetupOrVerifySheet(SettingsActivity.this, true, new Runnable() {
                                @Override public void run() { renderStageImmediate(false); }
                            });
                        }
                    });
            stageHost.addView(vaultCard);

            LinearLayout priv = makeGroupCard("Режим Призрака и белый список", "Скрывайте активность глобально, оставляя исключения для близких");
            addSwitchRow(priv, "Нечиталка сообщений",
                    "Не отправляет отметку о прочтении (кроме белого списка)",
                    null, HerPrivacy.isGlobalNoRead(this), new OnToggleListener() {
                        @Override
                        public void onToggle(boolean val) {
                            HerPrivacy.setGlobalNoRead(SettingsActivity.this, val);
                        }
                    });

            addSwitchRow(priv, "Скрыть «печатает...»",
                    "Не отправляет статус набора текста (кроме белого списка)",
                    "hide_typing", ModPrefs.getBool(this, "hide_typing", false), null);

            int wlCnt = HerPrivacy.getWhitelistedIds(this).size();
            addActionRow(priv, HerShapes.GlyphDrawable.ICON_GHOST,
                    "Доверенные чаты (Ghost-исключения)",
                    wlCnt > 0 ? ("В белом списке: " + wlCnt + " · им видны прочтение и печать")
                            : "Выбрать друзей, для которых прочтение и печать работают обычно",
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            HerPrivacy.showChatPickerSheet(SettingsActivity.this, false, new Runnable() {
                                @Override public void run() { renderStageImmediate(false); }
                            });
                        }
                    });

            addSwitchRow(priv, "Не отмечать прослушивание ГС",
                    "Скрывает статус прослушки голосовых (AUDIO_PLAY)",
                    "nolisten", ModPrefs.getBool(this, "nolisten", false), null);

            addSwitchRow(priv, "Оффлайн-режим",
                    "Скрывает статус «В сети» и блокирует онлайн-пинг",
                    "offline", ModPrefs.getBool(this, "offline", false), new OnToggleListener() {
                        @Override public void onToggle(boolean val) { ModCore.onOfflineToggled(SettingsActivity.this, val); }
                    });

            addSwitchRow(priv, "Фото в максимальном качестве",
                    "Повышает качество JPEG при отправке до 98%",
                    "orig_media", ModPrefs.getBool(this, "orig_media", true), null);

            addSwitchRow(priv, "Скрыть номер телефона",
                    "Маскирует ваш номер на экране профиля",
                    "hide_phone", ModPrefs.getBool(this, "hide_phone", false), new OnToggleListener() {
                        @Override public void onToggle(boolean val) { markNeedsRestart(); }
                    });
            stageHost.addView(priv);
        }
    }

    // ---- Section 6: Dock, Calls, Network, Updates & System ----

    private void renderSystemSection(String q) {
        if (matchesQuery(q, "панель док вкладки звонки контакты подтверждение сеть прокси")) {
            LinearLayout dockCard = makeGroupCard("Нижняя панель и звонки", "Капсула M3, вкладки и защита от случайного вызова");
            addSubLabel(dockCard, "Стиль нижней панели (Dock)");
            String[] dockLabels = new String[]{"Стандарт", "Капсула M3", "Liquid Glass"};
            addChoiceChipsRow(dockCard, dockLabels, dockLabels, ModPrefs.getBarStyle(this), new OnPickIntListener() {
                @Override
                public void onPick(int idx) {
                    ModPrefs.putInt(SettingsActivity.this, "bar_style", idx);
                    markNeedsRestart();
                    renderStageImmediate(false);
                }
            });

            addSwitchRow(dockCard, "Скрыть вкладку «Звонки»",
                    "Убирает лишнюю вкладку из нижней панели",
                    "hide_calls_tab", ModPrefs.getBool(this, "hide_calls_tab", false), new OnToggleListener() {
                        @Override public void onToggle(boolean val) { markNeedsRestart(); }
                    });
            addGroupDivider(dockCard);

            addSwitchRow(dockCard, "Скрыть вкладку «Контакты»",
                    "Делает док компактнее",
                    "hide_contacts_tab", ModPrefs.getBool(this, "hide_contacts_tab", false), new OnToggleListener() {
                        @Override public void onToggle(boolean val) { markNeedsRestart(); }
                    });
            addGroupDivider(dockCard);

            addSwitchRow(dockCard, "Подтверждать исходящий звонок",
                    "Защита от случайного нажатия в чате и профиле",
                    "confirm_call", ModPrefs.getBool(this, "confirm_call", false), null);
            addGroupDivider(dockCard);

            addSwitchRow(dockCard, "Скрыть кнопки звонка",
                    "Убирает кнопки вызова внутри чатов и профилей",
                    "hide_calls", ModPrefs.getBool(this, "hide_calls", false), new OnToggleListener() {
                        @Override public void onToggle(boolean val) { markNeedsRestart(); }
                    });
            stageHost.addView(dockCard);
        }

        if (matchesQuery(q, "сеть прокси звонки звук обновления ota сайт herstore бэкап кэш сброс анимации")) {
            LinearLayout sysCard = makeGroupCard("Сеть, обновления и система", "Сетевой обход, OTA HerStore, бэкап и очистка кэша");
            addSwitchRow(sysCard, "Обход ограничений сети",
                    "Отключает системную блокировку сообщений и звонков при прокси-соединениях",
                    "bypass_vpn", ModPrefs.getBool(this, "bypass_vpn", true), new OnToggleListener() {
                        @Override public void onToggle(boolean val) { markNeedsRestart(); }
                    });
            addGroupDivider(sysCard);

            addSwitchRow(sysCard, "Эко-режим (слабый телефон)",
                    "Отключает лишние spring-анимации интерфейса",
                    "reduce_anim", ModPrefs.reduceAnim(this), null);
            addGroupDivider(sysCard);

            addSwitchRow(sysCard, "Автопроверка обновлений",
                    "Искать новые сборки HerMax через HerStore",
                    "auto_update", ModPrefs.getBool(this, "auto_update", true), null);
            addGroupDivider(sysCard);

            addActionRow(sysCard, HerShapes.GlyphDrawable.ICON_DOWNLOAD,
                    "Проверить обновления сейчас",
                    "Текущая сборка: HerMax v2.6.0 · " + ModUpdater.getDevicePrimaryAbi(),
                    new View.OnClickListener() {
                        @Override public void onClick(View v) { ModUpdater.checkManual(SettingsActivity.this); }
                    });
            addGroupDivider(sysCard);

            addActionRow(sysCard, HerShapes.GlyphDrawable.ICON_GLOBE,
                    "Открыть HerMax в HerStore",
                    "Каталог, значки и свежие релизы",
                    new View.OnClickListener() {
                        @Override public void onClick(View v) { ModUpdater.openUrl(SettingsActivity.this, "https://herstore.pages.dev/#app=hermax"); }
                    });
            addGroupDivider(sysCard);

            addActionRow(sysCard, HerShapes.GlyphDrawable.ICON_CLOUD,
                    "Экспорт и импорт конфигурации",
                    "Сохранить или восстановить настройки через буфер обмена",
                    new View.OnClickListener() {
                        @Override public void onClick(View v) { showBackupSheet(); }
                    });
            addGroupDivider(sysCard);

            long cacheBytes = ModCore.measureCacheBytes(this);
            final String cacheText = String.format(Locale.US, "Занято: %.1f МБ", cacheBytes / 1048576.0f);
            addActionRow(sysCard, HerShapes.GlyphDrawable.ICON_TRASH,
                    "Очистить кэш MAX",
                    cacheText,
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            long freed = ModCore.cleanAppCache(SettingsActivity.this);
                            Toast.makeText(SettingsActivity.this,
                                    String.format(Locale.US, "Освобождено %.1f МБ", freed / 1048576.0f),
                                    Toast.LENGTH_SHORT).show();
                            renderStageImmediate(false);
                        }
                    });
            addGroupDivider(sysCard);

            addActionRow(sysCard, HerShapes.GlyphDrawable.ICON_SPARK,
                    "Пасхалка HerMax",
                    "Погладить талисмана проекта",
                    new View.OnClickListener() {
                        @Override public void onClick(View v) { HerDialogs.showCatEasterEgg(SettingsActivity.this); }
                    });
            addGroupDivider(sysCard);

            addActionRow(sysCard, HerShapes.GlyphDrawable.ICON_REFRESH,
                    "Сбросить все настройки HerMax",
                    "Вернуть параметры мода в исходное состояние",
                    new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            HerSheet.showConfirm(SettingsActivity.this, theme,
                                    "Сбросить настройки HerMax?",
                                    "Все параметры тем, рамок, панелей и приватности вернутся к значениям по умолчанию.",
                                    "Сбросить",
                                    new Runnable() {
                                        @Override
                                        public void run() {
                                            ModPrefs.resetAllModSettings(SettingsActivity.this);
                                            ModTheme.notifyAppThemeRefresh(SettingsActivity.this);
                                            Toast.makeText(SettingsActivity.this, "Настройки сброшены", Toast.LENGTH_SHORT).show();
                                            restyleKeepingScroll();
                                        }
                                    },
                                    "Отмена", null);
                        }
                    });
            stageHost.addView(sysCard);
        }
    }

    // ---- Search Engine Across All Sections ----

    private void renderSearchResults(String query) {
        String q = query.trim().toLowerCase(Locale.ROOT);
        int before = stageHost.getChildCount();
        renderProfileSection(q);
        renderThemeSection(q);
        renderFontsSection(q);
        renderStreaksSection(q);
        renderAyuSection(q);
        renderSystemSection(q);
        if (stageHost.getChildCount() == before) {
            LinearLayout empty = makeGroupCard("Ничего не найдено", "Попробуйте запрос: тема, музыка, значки, док, анти-удаление или сеть");
            stageHost.addView(empty);
        }
    }

    private boolean matchesQuery(String query, String keywords) {
        if (query == null || query.isEmpty()) return true;
        return keywords.toLowerCase(Locale.ROOT).contains(query);
    }

    // ---- Interactive Walkthrough Guide (Zero Emojis) ----

    private void openTutorialSheet(final int step) {
        final String[][] steps = new String[][]{
                {"1 / 5 · Pixel & Material You", "Выбирайте чистые палитры Pixel Lime, Blossom, Ocean или любой цвет по HEX в разделе «Темы и палитра», не ломая контраст в чатах."},
                {"2 / 5 · 34 значка и коды", "Активируйте коды от @HerDlz или ссылки вида hermax://redeem?code=... прямо в приложении — значки работают у пользователей, групп и каналов."},
                {"3 / 5 · Музыка и рамки", "Находите треки с 30-секундным превью или загружайте MP3/M4A и выбирайте форму рамки: Волна, Сквиркл, Соты или Неон."},
                {"4 / 5 · Огоньки 1-на-1 и AyuGram", "Отслеживайте взаимные серии с 3-го дня в личных чатах и храните удалённые/отредактированные сообщения в архиве."},
                {"5 / 5 · Звонки, сеть и док", "Стеклянный док, защита от случайного вызова и чистая оптимизация звонков через сеть включены в разделе «Панель, звонки и система»."}
        };
        final int idx = Math.max(0, Math.min(steps.length - 1, step));
        TextView tv = new TextView(this);
        tv.setText(steps[idx][1]);
        tv.setTextColor(theme.textSecondary);
        tv.setTextSize(14f);
        tv.setLineSpacing(0f, 1.32f);

        String primaryLbl = idx < steps.length - 1 ? "Далее" : "Готово";
        String secLbl = idx > 0 ? "Назад" : "Закрыть";
        HerSheet.showBottomSheet(this, theme, steps[idx][0], "Короткий гид по HerMax v2.6", tv,
                primaryLbl, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        if (idx < steps.length - 1) openTutorialSheet(idx + 1);
                    }
                },
                secLbl, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        if (idx > 0) openTutorialSheet(idx - 1);
                    }
                });
    }

    // ---- Backup Export / Import JSON ----

    private void showBackupSheet() {
        final String exported = exportConfigJson();
        LinearLayout body = new LinearLayout(this);
        body.setOrientation(LinearLayout.VERTICAL);

        final EditText et = HerSheet.makeMaterialInput(this, theme, "JSON конфигурации", exported);
        et.setSingleLine(false);
        et.setMaxLines(6);
        body.addView(et);

        HerSheet.showBottomSheet(this, theme,
                "Бэкап настроек", "Скопируйте JSON или вставьте сохранённую конфигурацию ниже",
                body,
                "Импортировать JSON", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        importConfigJson(et.getText() == null ? "" : et.getText().toString());
                    }
                },
                "Копировать мой JSON", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        try {
                            ClipboardManager cm = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
                            if (cm != null) cm.setPrimaryClip(ClipData.newPlainText("HerMaxConfig", exported));
                            Toast.makeText(SettingsActivity.this, "Конфиг скопирован", Toast.LENGTH_SHORT).show();
                        } catch (Throwable ignored) {}
                    }
                });
    }

    private String exportConfigJson() {
        try {
            JSONObject obj = new JSONObject();
            obj.put("cfg_version", 260);
            obj.put("theme_mode", ModPrefs.getStr(this, "theme_mode", "violet"));
            obj.put("theme_polarity", HerTheme.getPolarityMode(this));
            obj.put("total_glass", HerTheme.isTotalGlass(this));
            obj.put("custom_accent_color", ModPrefs.getInt(this, "custom_accent_color", 0));
            obj.put("monet_seed", ModPrefs.getInt(this, "monet_seed", 0));
            obj.put("bar_style", ModPrefs.getBarStyle(this));
            obj.put("card_alpha", ModPrefs.getCardAlpha(this));
            obj.put("padding_mode", ModPrefs.getInt(this, "padding_mode", 0));
            obj.put("bubble_radius_dp", ModPrefs.getBubbleRadiusDp(this));
            obj.put("bubble_style", ModPrefs.getInt(this, "bubble_style", 0));
            obj.put("bubble_tails", ModPrefs.getBool(this, "bubble_tails", true));
            obj.put("chat_liquid_header", ModPrefs.getBool(this, "chat_liquid_header", true));
            obj.put("chat_liquid_input", ModPrefs.getBool(this, "chat_liquid_input", true));
            obj.put("chat_filter_chips", ModPrefs.getBool(this, "chat_filter_chips", true));
            obj.put("font_preset", ModPrefs.getFontPreset(this));
            obj.put("font_scale", ModPrefs.getFontScale(this));
            obj.put("font_weight", ModPrefs.getInt(this, "font_weight", 400));
            obj.put("nick_style", ModPrefs.getInt(this, "nick_style", 0));
            obj.put("nick_bold", ModPrefs.getBool(this, "nick_bold", false));
            obj.put("frame_style", ModPrefs.getFrameStyle(this));
            obj.put("frames_enabled", ModPrefs.isFramesEnabled(this));
            obj.put("frame_color", ModPrefs.getInt(this, "frame_color", 0));
            obj.put("streaks_enabled", ModPrefs.getBool(this, "streaks_enabled", true));
            obj.put("show_streak_banner", ModPrefs.getBool(this, "show_streak_banner", true));
            obj.put("music_enabled", ModPrefs.getBool(this, "music_enabled", true));
            obj.put("music_icon", ModPrefs.getInt(this, "music_icon", 0));
            obj.put("self_vibe", ModPrefs.getStr(this, "self_vibe", ""));
            obj.put("badge_show_hermax", ModPrefs.getBool(this, "badge_show_hermax", true));
            obj.put("badge_show_v3", ModPrefs.getBool(this, "badge_show_v3", true));
            obj.put("tg_expand_avatar", ModPrefs.getBool(this, "tg_expand_avatar", true));
            obj.put("tg_avatar_start_expanded", ModPrefs.getBool(this, "tg_avatar_start_expanded", false));
            obj.put("anti_delete", ModPrefs.getBool(this, "anti_delete", true));
            obj.put("ayu_ghost_bubbles", ModPrefs.getBool(this, "ayu_ghost_bubbles", true));
            obj.put("anti_edit", ModPrefs.getBool(this, "anti_edit", true));
            obj.put("ayu_save_media", ModPrefs.getBool(this, "ayu_save_media", true));
            obj.put("ayu_vault_quota_mb", ModPrefs.getInt(this, "ayu_vault_quota_mb", 250));
            obj.put("vault_use_biometric", ModPrefs.getBool(this, "vault_use_biometric", true));
            obj.put("hide_typing", ModPrefs.getBool(this, "hide_typing", false));
            obj.put("nolisten", ModPrefs.getBool(this, "nolisten", false));
            obj.put("orig_media", ModPrefs.getBool(this, "orig_media", true));
            obj.put("hide_phone", ModPrefs.getBool(this, "hide_phone", false));
            obj.put("hide_calls_tab", ModPrefs.getBool(this, "hide_calls_tab", false));
            obj.put("hide_contacts_tab", ModPrefs.getBool(this, "hide_contacts_tab", false));
            obj.put("confirm_call", ModPrefs.getBool(this, "confirm_call", false));
            obj.put("hide_calls", ModPrefs.getBool(this, "hide_calls", false));
            obj.put("bypass_vpn", ModPrefs.getBool(this, "bypass_vpn", true));
            obj.put("auto_update", ModPrefs.getBool(this, "auto_update", true));
            return obj.toString();
        } catch (Throwable t) {
            return "{}";
        }
    }

    private void importConfigJson(String raw) {
        try {
            JSONObject obj = new JSONObject(raw.trim());
            if (obj.has("theme_mode")) ModPrefs.putStr(this, "theme_mode", obj.optString("theme_mode", "violet"));
            if (obj.has("theme_polarity")) ModPrefs.putStr(this, "theme_polarity", obj.optString("theme_polarity", "auto"));
            if (obj.has("total_glass")) ModPrefs.putBool(this, "total_glass", obj.optBoolean("total_glass", false));
            if (obj.has("custom_accent_color")) ModPrefs.putInt(this, "custom_accent_color", obj.optInt("custom_accent_color", 0));
            if (obj.has("monet_seed")) ModPrefs.putInt(this, "monet_seed", obj.optInt("monet_seed", 0));
            if (obj.has("bar_style")) ModPrefs.putInt(this, "bar_style", obj.optInt("bar_style", 2));
            if (obj.has("card_alpha")) ModPrefs.putInt(this, "card_alpha", obj.optInt("card_alpha", 255));
            if (obj.has("padding_mode")) ModPrefs.putInt(this, "padding_mode", obj.optInt("padding_mode", 0));
            if (obj.has("bubble_radius_dp")) ModPrefs.putInt(this, "bubble_radius_dp", obj.optInt("bubble_radius_dp", 20));
            if (obj.has("bubble_style")) ModPrefs.putInt(this, "bubble_style", obj.optInt("bubble_style", 0));
            if (obj.has("bubble_tails")) ModPrefs.putBool(this, "bubble_tails", obj.optBoolean("bubble_tails", true));
            if (obj.has("chat_liquid_header")) ModPrefs.putBool(this, "chat_liquid_header", obj.optBoolean("chat_liquid_header", true));
            if (obj.has("chat_liquid_input")) ModPrefs.putBool(this, "chat_liquid_input", obj.optBoolean("chat_liquid_input", true));
            if (obj.has("chat_filter_chips")) ModPrefs.putBool(this, "chat_filter_chips", obj.optBoolean("chat_filter_chips", true));
            if (obj.has("font_preset")) ModPrefs.putInt(this, "font_preset", obj.optInt("font_preset", 0));
            if (obj.has("font_scale")) ModPrefs.putInt(this, "font_scale", obj.optInt("font_scale", 100));
            if (obj.has("font_weight")) ModPrefs.putInt(this, "font_weight", obj.optInt("font_weight", 400));
            if (obj.has("nick_style")) ModPrefs.putInt(this, "nick_style", obj.optInt("nick_style", 0));
            if (obj.has("nick_bold")) ModPrefs.putBool(this, "nick_bold", obj.optBoolean("nick_bold", false));
            if (obj.has("frame_style")) ModPrefs.putInt(this, "frame_style", obj.optInt("frame_style", 1));
            if (obj.has("frames_enabled")) ModPrefs.putBool(this, "frames_enabled", obj.optBoolean("frames_enabled", true));
            if (obj.has("frame_color")) ModPrefs.putInt(this, "frame_color", obj.optInt("frame_color", 0));
            if (obj.has("streaks_enabled")) ModPrefs.putBool(this, "streaks_enabled", obj.optBoolean("streaks_enabled", true));
            if (obj.has("show_streak_banner")) {
                boolean b = obj.optBoolean("show_streak_banner", true);
                ModPrefs.putBool(this, "show_streak_banner", b);
                ModPrefs.putBool(this, "streak_banner_dismissed_v2", !b);
            }
            if (obj.has("music_enabled")) ModPrefs.putBool(this, "music_enabled", obj.optBoolean("music_enabled", true));
            if (obj.has("music_icon")) ModPrefs.putInt(this, "music_icon", obj.optInt("music_icon", 0));
            if (obj.has("self_vibe")) ModPrefs.putStr(this, "self_vibe", obj.optString("self_vibe", ""));
            if (obj.has("badge_show_hermax")) ModPrefs.putBool(this, "badge_show_hermax", obj.optBoolean("badge_show_hermax", true));
            if (obj.has("badge_show_v3")) ModPrefs.putBool(this, "badge_show_v3", obj.optBoolean("badge_show_v3", true));
            if (obj.has("tg_expand_avatar")) ModPrefs.putBool(this, "tg_expand_avatar", obj.optBoolean("tg_expand_avatar", true));
            if (obj.has("tg_avatar_start_expanded")) ModPrefs.putBool(this, "tg_avatar_start_expanded", obj.optBoolean("tg_avatar_start_expanded", false));
            if (obj.has("anti_delete")) ModPrefs.putBool(this, "anti_delete", obj.optBoolean("anti_delete", true));
            if (obj.has("ayu_ghost_bubbles")) ModPrefs.putBool(this, "ayu_ghost_bubbles", obj.optBoolean("ayu_ghost_bubbles", true));
            if (obj.has("anti_edit")) ModPrefs.putBool(this, "anti_edit", obj.optBoolean("anti_edit", true));
            if (obj.has("ayu_save_media")) ModPrefs.putBool(this, "ayu_save_media", obj.optBoolean("ayu_save_media", true));
            if (obj.has("ayu_vault_quota_mb")) ModPrefs.putInt(this, "ayu_vault_quota_mb", obj.optInt("ayu_vault_quota_mb", 250));
            if (obj.has("vault_use_biometric")) ModPrefs.putBool(this, "vault_use_biometric", obj.optBoolean("vault_use_biometric", true));
            if (obj.has("hide_typing")) ModPrefs.putBool(this, "hide_typing", obj.optBoolean("hide_typing", false));
            if (obj.has("nolisten")) ModPrefs.putBool(this, "nolisten", obj.optBoolean("nolisten", false));
            if (obj.has("orig_media")) ModPrefs.putBool(this, "orig_media", obj.optBoolean("orig_media", true));
            if (obj.has("hide_phone")) ModPrefs.putBool(this, "hide_phone", obj.optBoolean("hide_phone", false));
            if (obj.has("hide_calls_tab")) ModPrefs.putBool(this, "hide_calls_tab", obj.optBoolean("hide_calls_tab", false));
            if (obj.has("hide_contacts_tab")) ModPrefs.putBool(this, "hide_contacts_tab", obj.optBoolean("hide_contacts_tab", false));
            if (obj.has("confirm_call")) ModPrefs.putBool(this, "confirm_call", obj.optBoolean("confirm_call", false));
            if (obj.has("hide_calls")) ModPrefs.putBool(this, "hide_calls", obj.optBoolean("hide_calls", false));
            if (obj.has("bypass_vpn")) ModPrefs.putBool(this, "bypass_vpn", obj.optBoolean("bypass_vpn", true));
            if (obj.has("auto_update")) ModPrefs.putBool(this, "auto_update", obj.optBoolean("auto_update", true));
            ModFonts.invalidateCache();
            ModCore.invalidateTitleCache();
            ModTheme.invalidateThemeCache();
            ModTheme.notifyAppThemeRefresh(this);
            markNeedsRestart();
            Toast.makeText(this, "Настройки восстановлены (" + obj.length() + " ключей)", Toast.LENGTH_SHORT).show();
            restyleKeepingScroll();
        } catch (Throwable t) {
            Toast.makeText(this, "Некорректный JSON конфигурации", Toast.LENGTH_SHORT).show();
        }
    }

    // ---- Shared Pixel Material You Card / Row Builders ----

    private interface OnToggleListener { void onToggle(boolean val); }
    private interface OnPickIntListener { void onPick(int idx); }

    private static final int TAG_ISLAND_ITEM = 0x7f610099;

    private void addSectionHeaderLabel(String eyebrow, String title) {
        LinearLayout head = new LinearLayout(this);
        head.setOrientation(LinearLayout.VERTICAL);
        head.setPadding(dp(6), dp(6), dp(6), dp(8));

        if (eyebrow != null && !eyebrow.isEmpty()) {
            TextView eb = new TextView(this);
            eb.setText(eyebrow);
            eb.setTextColor(theme.primaryAccent);
            eb.setTextSize(10.5f);
            eb.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            head.addView(eb);
        }

        TextView lbl = new TextView(this);
        lbl.setText(title);
        lbl.setTextColor(theme.textPrimary);
        lbl.setTextSize(17f);
        lbl.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        head.addView(lbl);

        stageHost.addView(head);
    }

    private void attachAutoIslandGrouping(final LinearLayout container) {
        container.setOnHierarchyChangeListener(new ViewGroup.OnHierarchyChangeListener() {
            @Override
            public void onChildViewAdded(View parent, View child) {
                restackIslandChildren(container);
            }

            @Override
            public void onChildViewRemoved(View parent, View child) {
                restackIslandChildren(container);
            }
        });
    }

    private void restackIslandChildren(LinearLayout container) {
        List<View> items = new ArrayList<>();
        for (int i = 0, n = container.getChildCount(); i < n; i++) {
            View c = container.getChildAt(i);
            if (c != null && Boolean.TRUE.equals(c.getTag(TAG_ISLAND_ITEM))) {
                items.add(c);
            }
        }
        int total = items.size();
        for (int i = 0; i < total; i++) {
            View row = items.get(i);
            HerShapes.applyExpressiveIslandRow(
                    row, theme.surfaceCard, theme.primaryContainer,
                    cardStroke(), hairlinePx(), i, total, dp(24), dp(6));
            ViewGroup.LayoutParams rlp = row.getLayoutParams();
            if (rlp instanceof LinearLayout.LayoutParams) {
                ((LinearLayout.LayoutParams) rlp).bottomMargin = (i < total - 1) ? dp(2.5f) : 0;
            }
        }
    }

    private LinearLayout makeHubGroupContainer() {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = dp(16);
        box.setLayoutParams(lp);
        attachAutoIslandGrouping(box);
        return box;
    }

    private LinearLayout makeGroupCard(String title, String sub) {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = dp(16);
        card.setLayoutParams(lp);

        LinearLayout headerWrap = new LinearLayout(this);
        headerWrap.setOrientation(LinearLayout.VERTICAL);
        headerWrap.setPadding(dp(6), dp(2), dp(6), dp(8));

        TextView tTv = new TextView(this);
        tTv.setText(title);
        tTv.setTextColor(theme.textPrimary);
        tTv.setTextSize(16f);
        tTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        headerWrap.addView(tTv);

        if (sub != null && !sub.isEmpty()) {
            TextView sTv = new TextView(this);
            sTv.setText(sub);
            sTv.setTextColor(theme.textSecondary);
            sTv.setTextSize(12.2f);
            sTv.setPadding(0, dp(2), 0, 0);
            headerWrap.addView(sTv);
        }
        card.addView(headerWrap);
        attachAutoIslandGrouping(card);
        return card;
    }

    private void addSubLabel(LinearLayout card, String text) {
        TextView tv = new TextView(this);
        tv.setText(text);
        tv.setTextColor(theme.primaryAccent);
        tv.setTextSize(12.5f);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        tv.setPadding(dp(8), dp(10), dp(8), dp(6));
        card.addView(tv);
    }

    private void addGroupDivider(LinearLayout box) {
        // M3 Expressive island groups use 2.5dp tonal surface gaps instead of hard divider lines
    }

    private void addHubRow(LinearLayout parent, int catIdx, final String secId, int iconType, String title, String sub) {
        LinearLayout row = new LinearLayout(this);
        row.setTag(TAG_ISLAND_ITEM, Boolean.TRUE);
        row.setClickable(true);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(15), dp(14), dp(14), dp(14));

        FrameLayout emblem = new FrameLayout(this);
        emblem.setBackground(new HerShapes.SoftEmblemDrawable(theme.catBg(catIdx), 0, false));
        ImageView iv = new ImageView(this);
        iv.setImageDrawable(new HerShapes.GlyphDrawable(iconType, theme.catFg(catIdx)));
        emblem.addView(iv, new FrameLayout.LayoutParams(dp(20), dp(20), Gravity.CENTER));
        row.addView(emblem, new LinearLayout.LayoutParams(dp(42), dp(42)));

        LinearLayout mid = new LinearLayout(this);
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        mlp.leftMargin = dp(14);
        mlp.rightMargin = dp(8);

        TextView tTv = new TextView(this);
        tTv.setText(title);
        tTv.setTextColor(theme.textPrimary);
        tTv.setTextSize(15f);
        tTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        mid.addView(tTv);

        TextView dTv = new TextView(this);
        dTv.setText(sub);
        dTv.setTextColor(theme.textSecondary);
        dTv.setTextSize(12.2f);
        dTv.setMaxLines(2);
        dTv.setEllipsize(TextUtils.TruncateAt.END);
        dTv.setPadding(0, dp(2), 0, 0);
        mid.addView(dTv);
        row.addView(mid, mlp);

        ImageView chev = new ImageView(this);
        chev.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_CHEVRON, theme.textSecondary));
        row.addView(chev, new LinearLayout.LayoutParams(dp(16), dp(16)));

        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                navigateToSection(secId);
            }
        });
        parent.addView(row, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
    }

    private void addSwitchRow(LinearLayout parent, String title, String sub, final String prefKey, boolean initial, final OnToggleListener listener) {
        LinearLayout row = new LinearLayout(this);
        row.setTag(TAG_ISLAND_ITEM, Boolean.TRUE);
        row.setClickable(true);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(16), dp(13), dp(14), dp(13));

        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        clp.rightMargin = dp(12);

        TextView tTv = new TextView(this);
        tTv.setText(title);
        tTv.setTextColor(theme.textPrimary);
        tTv.setTextSize(14.5f);
        tTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        col.addView(tTv);

        if (sub != null && !sub.isEmpty()) {
            TextView sTv = new TextView(this);
            sTv.setText(sub);
            sTv.setTextColor(theme.textSecondary);
            sTv.setTextSize(12f);
            sTv.setPadding(0, dp(2), 0, 0);
            col.addView(sTv);
        }
        row.addView(col, clp);

        final HerSwitch sw = new HerSwitch(this, theme, initial);
        sw.setOnCheckedChangeListener(new HerSwitch.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(HerSwitch s, boolean checked) {
                if (prefKey != null) ModPrefs.putBool(SettingsActivity.this, prefKey, checked);
                if (listener != null) listener.onToggle(checked);
            }
        });
        row.addView(sw);

        row.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { sw.performClick(); }
        });
        parent.addView(row, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
    }

    private void addActionRow(LinearLayout parent, int glyph, String title, String sub, final View.OnClickListener click) {
        LinearLayout row = new LinearLayout(this);
        row.setTag(TAG_ISLAND_ITEM, Boolean.TRUE);
        row.setClickable(true);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(14), dp(13), dp(14), dp(13));

        FrameLayout emblem = new FrameLayout(this);
        emblem.setBackground(new HerShapes.SoftEmblemDrawable(theme.surfaceElevated, 0, false));
        ImageView iv = new ImageView(this);
        iv.setImageDrawable(new HerShapes.GlyphDrawable(glyph, theme.primaryAccent));
        emblem.addView(iv, new FrameLayout.LayoutParams(dp(18), dp(18), Gravity.CENTER));
        row.addView(emblem, new LinearLayout.LayoutParams(dp(40), dp(40)));

        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        clp.leftMargin = dp(12);
        clp.rightMargin = dp(8);

        TextView tTv = new TextView(this);
        tTv.setText(title);
        tTv.setTextColor(theme.textPrimary);
        tTv.setTextSize(14.5f);
        tTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        col.addView(tTv);

        if (sub != null && !sub.isEmpty()) {
            TextView sTv = new TextView(this);
            sTv.setText(sub);
            sTv.setTextColor(theme.textSecondary);
            sTv.setTextSize(12f);
            sTv.setPadding(0, dp(2), 0, 0);
            col.addView(sTv);
        }
        row.addView(col, clp);

        ImageView chev = new ImageView(this);
        chev.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_CHEVRON, theme.textSecondary));
        row.addView(chev, new LinearLayout.LayoutParams(dp(16), dp(16)));

        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                if (click != null) click.onClick(v);
            }
        });
        parent.addView(row, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
    }

    private void addChoiceChipsRow(LinearLayout parent, String[] titles, String[] unused, int activeIdx, final OnPickIntListener onPick) {
        HorizontalScrollView hsv = new HorizontalScrollView(this);
        hsv.setHorizontalScrollBarEnabled(false);
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setPadding(dp(4), dp(4), dp(4), dp(4));
        row.setBackground(HerShapes.squircleCard(theme.surfaceElevated, theme.strokeSubtle, hairlinePx(), dp(16)));

        for (int i = 0; i < titles.length; i++) {
            final int idx = i;
            boolean sel = idx == activeIdx;
            TextView chip = new TextView(this);
            chip.setText(titles[i]);
            chip.setSingleLine(true);
            chip.setTextSize(12.5f);
            chip.setTypeface(Typeface.create("sans-serif-medium", sel ? Typeface.BOLD : Typeface.NORMAL));
            chip.setTextColor(sel ? theme.onPrimaryAccent : theme.textSecondary);
            chip.setPadding(dp(13), dp(7), dp(13), dp(7));
            chip.setBackground(HerShapes.rippleSquircle(
                    sel ? theme.primaryAccent : Color.TRANSPARENT,
                    theme.primaryContainer, 0, 0, dp(12)));
            HerMotion.touch(chip);
            chip.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HerMotion.hapticTick(v);
                    if (onPick != null) onPick.onPick(idx);
                }
            });
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            if (i > 0) clp.leftMargin = dp(4);
            row.addView(chip, clp);
        }
        hsv.addView(row);
        LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        hlp.topMargin = dp(4);
        hlp.bottomMargin = dp(8);
        parent.addView(hsv, hlp);
    }

    private LinearLayout buildFloatingRestartBar() {
        LinearLayout bar = new LinearLayout(this);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setPadding(dp(12), dp(10), dp(10), dp(10));
        bar.setElevation(dp(8));
        bar.setBackground(HerShapes.squircleCard(theme.surfaceCard, theme.strokeSubtle, hairlinePx(), dp(22)));
        bar.setVisibility(View.GONE);

        FrameLayout ico = new FrameLayout(this);
        ico.setBackground(HerShapes.squircleCard(theme.primaryContainer, 0, 0, dp(12)));
        ImageView iv = new ImageView(this);
        iv.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_REFRESH, theme.primaryAccent));
        ico.addView(iv, new FrameLayout.LayoutParams(dp(18), dp(18), Gravity.CENTER));
        bar.addView(ico, new LinearLayout.LayoutParams(dp(36), dp(36)));

        LinearLayout mCol = new LinearLayout(this);
        mCol.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        mlp.leftMargin = dp(10);
        mlp.rightMargin = dp(8);
        TextView msg = new TextView(this);
        msg.setText("Есть изменения");
        msg.setTextColor(theme.textPrimary);
        msg.setTextSize(13f);
        msg.setSingleLine(true);
        msg.setEllipsize(TextUtils.TruncateAt.END);
        msg.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        mCol.addView(msg);

        TextView sub = new TextView(this);
        sub.setText("Перезапустите MAX для применения");
        sub.setTextColor(theme.textSecondary);
        sub.setTextSize(11f);
        sub.setSingleLine(true);
        sub.setEllipsize(TextUtils.TruncateAt.END);
        mCol.addView(sub);
        bar.addView(mCol, mlp);

        TextView btn = new TextView(this);
        btn.setText("Перезапуск");
        btn.setTextColor(theme.onPrimaryAccent);
        btn.setTextSize(12.5f);
        btn.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        btn.setPadding(dp(14), dp(9), dp(14), dp(9));
        btn.setBackground(HerShapes.rippleSquircle(theme.primaryAccent, theme.primaryContainer, 0, 0, dp(14)));
        HerMotion.touch(btn);
        btn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { restartAppNow(); }
        });
        bar.addView(btn);
        return bar;
    }

    private void markNeedsRestart() {
        needsRestart = true;
        ModCore.markNeedsRecreate();
        refreshRestartBar();
    }

    private void refreshRestartBar() {
        if (restartBar == null) return;
        boolean dirty = needsRestart || (ModPrefs.getConfigVersion() != initialConfigVer);
        restartBar.setVisibility(dirty ? View.VISIBLE : View.GONE);
    }

    private void restartAppNow() {
        try {
            Intent launch = getPackageManager().getLaunchIntentForPackage(getPackageName());
            if (launch != null) {
                launch.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
                startActivity(launch);
            }
            finish();
            Runtime.getRuntime().exit(0);
        } catch (Throwable ignored) {
            finish();
        }
    }

    private FrameLayout makeCircleIconBtn(int glyph, int fg, int bg, final View.OnClickListener click) {
        FrameLayout btn = new FrameLayout(this);
        btn.setBackground(HerShapes.rippleOval(bg, theme.primaryContainer));
        ImageView iv = new ImageView(this);
        iv.setImageDrawable(new HerShapes.GlyphDrawable(glyph, fg));
        btn.addView(iv, new FrameLayout.LayoutParams(dp(18), dp(18), Gravity.CENTER));
        HerMotion.touch(btn);
        btn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                if (click != null) click.onClick(v);
            }
        });
        btn.setLayoutParams(new LinearLayout.LayoutParams(dp(36), dp(36)));
        return btn;
    }

    private int cardStroke() {
        return theme.strokeSubtle;
    }

    private int hairlinePx() {
        return Math.max(2, dp(1f));
    }

    private static int closestIdx(int[] values, int target) {
        int best = 0;
        int bestDiff = Integer.MAX_VALUE;
        for (int i = 0; i < values.length; i++) {
            int diff = Math.abs(values[i] - target);
            if (diff < bestDiff) {
                bestDiff = diff;
                best = i;
            }
        }
        return best;
    }

    private static String sectionTitle(String sec) {
        if (SEC_STORE.equals(sec)) return "Каталог HerStore";
        if (SEC_PROFILE.equals(sec)) return "Профиль и значки";
        if (SEC_THEME.equals(sec)) return "Темы и палитра";
        if (SEC_FONTS.equals(sec)) return "Шрифты";
        if (SEC_STREAKS.equals(sec)) return "Огоньки 1-на-1";
        if (SEC_AYU.equals(sec)) return "Приватность и Ayu";
        return "Панель и система";
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (resultCode != RESULT_OK || data == null || data.getData() == null) return;
        Uri uri = data.getData();
        if (requestCode == REQ_FONT_PICK) {
            try (InputStream is = getContentResolver().openInputStream(uri)) {
                boolean ok = ModFonts.importFontFromStream(this, is, !fontImportForNickOnly);
                if (ok) {
                    if (fontImportForNickOnly) {
                        ModPrefs.putInt(this, "nick_style", 4);
                    } else {
                        ModPrefs.putInt(this, "font_preset", 4);
                    }
                    ModFonts.invalidateCache();
                    markNeedsRestart();
                    Toast.makeText(this, "Шрифт загружен", Toast.LENGTH_SHORT).show();
                    restyleKeepingScroll();
                } else {
                    Toast.makeText(this, "Неверный .ttf / .otf файл", Toast.LENGTH_SHORT).show();
                }
            } catch (Throwable t) {
                Toast.makeText(this, "Ошибка чтения шрифта", Toast.LENGTH_SHORT).show();
            }
        } else if (requestCode == REQ_TRACK_PICK) {
            if (ModMusic.importTrack(this, uri)) {
                markNeedsRestart();
                Toast.makeText(this, "Трек добавлен в профиль", Toast.LENGTH_SHORT).show();
                restyleKeepingScroll();
            } else {
                Toast.makeText(this, "Не удалось импортировать аудио", Toast.LENGTH_SHORT).show();
            }
        }
    }

    @Override
    public void onBackPressed() {
        if (!searchQuery.isEmpty()) {
            searchInput.setText("");
            return;
        }
        if (currentSection != null) {
            navigateBackToHub();
            return;
        }
        finish();
    }

    @SuppressWarnings("deprecation")
    private void applySystemBars() {
        try {
            Window w = getWindow();
            if (w == null) return;
            w.setStatusBarColor(theme.bgCanvas);
            w.setNavigationBarColor(theme.bgCanvas);
            if (Build.VERSION.SDK_INT >= 26) {
                int flags = w.getDecorView().getSystemUiVisibility();
                if (theme.isDark) flags &= ~(View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR | View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR);
                else flags |= (View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR | View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR);
                w.getDecorView().setSystemUiVisibility(flags);
            }
        } catch (Throwable ignored) {}
    }

    private int dp(float v) {
        return HerShapes.dp(this, v);
    }
}
