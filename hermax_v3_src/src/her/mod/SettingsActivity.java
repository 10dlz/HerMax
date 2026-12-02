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
    private static final String SEC_SYSTEM = "system";

    private HerTheme theme;
    private FrameLayout rootShell;
    private ScrollView mainScroll;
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

        // Single Pixel Top App Bar
        LinearLayout topBar = new LinearLayout(this);
        topBar.setOrientation(LinearLayout.HORIZONTAL);
        topBar.setGravity(Gravity.CENTER_VERTICAL);
        topBar.setPadding(dp(16), dp(14), dp(16), dp(8));

        FrameLayout backBtn = makeCircleIconBtn(HerShapes.GlyphDrawable.ICON_BACK, theme.textPrimary, theme.surfaceCard,
                new View.OnClickListener() {
                    @Override public void onClick(View v) { onBackPressed(); }
                });
        topBar.addView(backBtn);

        LinearLayout titleCol = new LinearLayout(this);
        titleCol.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        tlp.setMargins(dp(12), 0, dp(8), 0);

        headerTitle = new TextView(this);
        headerTitle.setTextColor(theme.textPrimary);
        headerTitle.setTextSize(19f);
        headerTitle.setSingleLine(true);
        headerTitle.setEllipsize(TextUtils.TruncateAt.END);
        headerTitle.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));

        headerSub = new TextView(this);
        headerSub.setTextColor(theme.textSecondary);
        headerSub.setTextSize(12f);
        headerSub.setSingleLine(true);
        headerSub.setEllipsize(TextUtils.TruncateAt.END);

        titleCol.addView(headerTitle);
        titleCol.addView(headerSub);
        topBar.addView(titleCol, tlp);

        FrameLayout codeBtn = makeCircleIconBtn(HerShapes.GlyphDrawable.ICON_TAG, theme.primaryAccent, theme.surfaceCard,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        HerBadgesUI.showRedeemModal(SettingsActivity.this, "", 0L, new Runnable() {
                            @Override public void run() { renderStageImmediate(false); }
                        });
                    }
                });
        LinearLayout.LayoutParams cblp = new LinearLayout.LayoutParams(dp(38), dp(38));
        cblp.rightMargin = dp(6);
        topBar.addView(codeBtn, cblp);

        FrameLayout guideBtn = makeCircleIconBtn(HerShapes.GlyphDrawable.ICON_BOOK, theme.textPrimary, theme.surfaceCard,
                new View.OnClickListener() {
                    @Override public void onClick(View v) { openTutorialSheet(0); }
                });
        topBar.addView(guideBtn, new LinearLayout.LayoutParams(dp(38), dp(38)));
        outer.addView(topBar);

        // Pixel Pill Search Bar
        LinearLayout searchWrap = new LinearLayout(this);
        searchWrap.setOrientation(LinearLayout.HORIZONTAL);
        searchWrap.setGravity(Gravity.CENTER_VERTICAL);
        searchWrap.setPadding(dp(15), dp(6), dp(10), dp(6));
        searchWrap.setBackground(HerShapes.squircleCard(theme.surfaceElevated, cardStroke(), dp(26)));
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.setMargins(dp(16), dp(4), dp(16), dp(12));

        ImageView searchIco = new ImageView(this);
        searchIco.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_SEARCH, theme.textSecondary));
        searchWrap.addView(searchIco, new LinearLayout.LayoutParams(dp(18), dp(18)));

        searchInput = new EditText(this);
        searchInput.setHint("Поиск по настройкам...");
        searchInput.setHintTextColor(theme.textSecondary);
        searchInput.setTextColor(theme.textPrimary);
        searchInput.setTextSize(14.5f);
        searchInput.setBackground(null);
        searchInput.setSingleLine(true);
        searchInput.setPadding(dp(12), dp(6), dp(8), dp(6));
        searchInput.setText(searchQuery);
        if (!searchQuery.isEmpty()) searchInput.setSelection(searchQuery.length());

        final FrameLayout clearBtn = new FrameLayout(this);
        clearBtn.setVisibility(searchQuery.isEmpty() ? View.GONE : View.VISIBLE);
        ImageView clearIco = new ImageView(this);
        clearIco.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_CLOSE, theme.textSecondary));
        clearBtn.addView(clearIco, new FrameLayout.LayoutParams(dp(16), dp(16), Gravity.CENTER));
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
                clearBtn.setVisibility(s != null && s.length() > 0 ? View.VISIBLE : View.GONE);
                String next = s == null ? "" : s.toString().trim();
                if (!next.equals(searchQuery)) {
                    searchQuery = next;
                    renderStageImmediate(true);
                }
            }
        });
        searchWrap.addView(searchInput, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        searchWrap.addView(clearBtn, new LinearLayout.LayoutParams(dp(32), dp(32)));
        outer.addView(searchWrap, slp);

        // Scrollable Content Stage
        mainScroll = new ScrollView(this);
        mainScroll.setVerticalScrollBarEnabled(false);
        stageHost = new LinearLayout(this);
        stageHost.setOrientation(LinearLayout.VERTICAL);
        stageHost.setPadding(dp(16), dp(2), dp(16), dp(96));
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

    private void renderStageImmediate(boolean animateSearch) {
        if (stageHost == null) return;
        stageHost.removeAllViews();

        if (!searchQuery.isEmpty()) {
            headerTitle.setText("Поиск");
            headerSub.setText("Запрос «" + searchQuery + "»");
            renderSearchResults(searchQuery);
            if (animateSearch) HerMotion.change(stageHost);
            return;
        }

        if (currentSection == null) {
            headerTitle.setText("HerMax Studio");
            headerSub.setText("HerMax v2.4 · " + (ModPrefs.reduceAnim(this) ? "Эко · " : "") + theme.name);
            renderHomeHub();
            HerMotion.staggerChildren(stageHost);
        } else {
            headerTitle.setText(sectionTitle(currentSection));
            headerSub.setText("HerMax Studio");
            renderSectionDetail(currentSection);
            HerMotion.staggerChildren(stageHost);
        }
    }

    // ---- Level 1: Pixel Settings Hub + Expressive Hero Card ----

    private void renderHomeHub() {
        stageHost.addView(buildHeroCard());

        addSectionHeaderLabel("Оформление и профиль");
        LinearLayout g1 = makeHubGroupContainer();

        long selfId = ModBadges.getSelfUserId(this);
        List<String> owned = HerBadgesV3.getOrderedBadgeIds(this, selfId, true, 0);
        int bCnt = owned != null ? owned.size() : 0;
        addHubRow(g1, 0, SEC_PROFILE, HerShapes.GlyphDrawable.ICON_BADGE,
                "Профиль, значки и музыка",
                (bCnt > 0 ? ("Значков: " + bCnt + " · ") : "34 значка · ") + "Музыка 30с и рамки аватара");
        addGroupDivider(g1);

        addHubRow(g1, 1, SEC_THEME, HerShapes.GlyphDrawable.ICON_PALETTE,
                "Темы, палитра и масштаб",
                theme.name + " · " + (HerTheme.isTotalGlass(this) ? "Стекло вкл" : "Чистые тона")
                        + " · " + ModZoom.getZoomPercent(this) + "%");
        addGroupDivider(g1);

        addHubRow(g1, 2, SEC_FONTS, HerShapes.GlyphDrawable.ICON_EDIT,
                "Шрифты и стиль текста",
                ModFonts.presetName(ModPrefs.getFontPreset(this)) + " · " + ModPrefs.getFontScale(this) + "%");
        stageHost.addView(g1);

        addSectionHeaderLabel("Чаты, приватность и система");
        LinearLayout g2 = makeHubGroupContainer();

        int streaks = ModStreaks.countActiveStreaks(this);
        int freezes = ModStreaksV2.getFreezeCount(this);
        addHubRow(g2, 3, SEC_STREAKS, HerShapes.GlyphDrawable.ICON_FIRE,
                "Огоньки 1-на-1 и заморозки",
                "Активных: " + streaks + " · Заморозок: " + freezes);
        addGroupDivider(g2);

        addHubRow(g2, 4, SEC_AYU, HerShapes.GlyphDrawable.ICON_SHIELD,
                "Приватность и AyuGram",
                "Анти-удаление, архив правок, ГС и нечиталка");
        addGroupDivider(g2);

        addHubRow(g2, 5, SEC_SYSTEM, HerShapes.GlyphDrawable.ICON_TUNE,
                "Панель, звонки и система",
                "Док, обход сети, обновления и бэкап");
        stageHost.addView(g2);
    }

    private LinearLayout buildHeroCard() {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(16), dp(16), dp(16), dp(15));
        card.setBackground(HerShapes.squircleCard(theme.heroBg, 0, dp(28)));
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.bottomMargin = dp(14);
        card.setLayoutParams(clp);

        final long selfId = ModBadges.getSelfUserId(this);
        List<String> owned = HerBadgesV3.getOrderedBadgeIds(this, selfId, true, 0);
        String vibe = HerDialogs.cleanVibeText(ModPrefs.getStr(this, "self_vibe", ""));
        ModMusic.TrackItem track = ModMusic.currentTrack(this);

        LinearLayout top = new LinearLayout(this);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);

        FrameLayout emblem = new FrameLayout(this);
        emblem.setBackground(new HerShapes.ScallopedDrawable(theme.heroButtonBg, theme.heroButtonText,
                HerShapes.GlyphDrawable.ICON_SPARK, 12));
        top.addView(emblem, new LinearLayout.LayoutParams(dp(52), dp(52)));

        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        ilp.leftMargin = dp(13);

        TextView titleTv = new TextView(this);
        titleTv.setText(selfId > 0L ? ("Профиль " + selfId) : "Мой профиль HerMax");
        titleTv.setTextColor(theme.heroTextPrimary);
        titleTv.setTextSize(17.5f);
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
            subLine = "Откройте любой профиль MAX для привязки ID";
        }
        subTv.setText(subLine);
        subTv.setTextColor(theme.heroTextSecondary);
        subTv.setTextSize(12.5f);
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

        // Clean Action Pills row
        LinearLayout actions = new LinearLayout(this);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.CENTER_VERTICAL);
        actions.setPadding(0, dp(13), 0, 0);

        TextView syncCloud = makeHeroPill("Сохранить", true, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                ModCloud.uploadSelfStateAsync(SettingsActivity.this, true);
                HerBadgesV3.syncAllAsync(SettingsActivity.this, true, new Runnable() {
                    @Override public void run() { renderStageImmediate(false); }
                });
            }
        });
        LinearLayout.LayoutParams ap1 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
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
        LinearLayout.LayoutParams ap2 = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ap2.rightMargin = dp(8);
        actions.addView(codeBtn, ap2);

        FrameLayout refreshBtn = new FrameLayout(this);
        int rSz = dp(38);
        refreshBtn.setBackground(HerShapes.rippleSquircle(
                (theme.heroButtonBg & 0x00FFFFFF) | 0x26000000, theme.heroButtonBg, 0, rSz / 2f));
        ImageView rIco = new ImageView(this);
        rIco.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_REFRESH, theme.heroTextPrimary));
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
            tv.setTextColor(theme.heroButtonText);
            tv.setBackground(HerShapes.rippleSquircle(theme.heroButtonBg, theme.primaryContainer, 0, dp(19)));
        } else {
            tv.setTextColor(theme.heroTextPrimary);
            tv.setBackground(HerShapes.rippleSquircle((theme.heroButtonBg & 0x00FFFFFF) | 0x24000000, theme.heroButtonBg, 0, dp(19)));
        }
        tv.setPadding(dp(12), dp(9), dp(12), dp(9));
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
        if (SEC_PROFILE.equals(sec)) {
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
        LinearLayout card = makeGroupCard("Палитра Material You 3", "Нажмите на круглый образец, чтобы сменить цвет всего интерфейса");

        final String[] keys = new String[]{"pixel", "blossom", "ocean", "emerald", "lavender", "violet", "amber", "mono", "custom", "default"};
        final String[] labels = new String[]{"Lime", "Blossom", "Ocean", "Sage", "Lavender", "Violet", "Gold", "Mono", "Monet", "MAX"};
        final int[] swatches = new int[]{0xFFC8E86B, 0xFFF2B8B5, 0xFF8CC4FF, 0xFF80DFBA, 0xFFD0BCFF, 0xFFB89DF8, 0xFFF4C56A, 0xFFE3E5EA, HerTheme.getCustomSeed(this), 0xFF3E7BFA};
        String cur = ModPrefs.getStr(this, "theme_mode", "pixel");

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
            stageHost.addView(card);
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
        if (matchesQuery(q, "огоньки серии 1 на 1 заморозка чаты плашка")) {
            LinearLayout card = makeGroupCard("Огоньки 1-на-1", "Только для личных диалогов (без групп и ботов)");
            addSwitchRow(card, "Включить огоньки в личных чатах",
                    "Показывает серию после 3 дней взаимной переписки",
                    "streaks_enabled", ModPrefs.getBool(this, "streaks_enabled", true), new OnToggleListener() {
                        @Override public void onToggle(boolean val) {
                            ModCore.invalidateTitleCache();
                            markNeedsRestart();
                        }
                    });
            addGroupDivider(card);

            addSwitchRow(card, "Плашка огоньков в списке чатов",
                    "Компактный баннер над списком диалогов",
                    "show_streak_banner", ModPrefs.getBool(this, "show_streak_banner", true), new OnToggleListener() {
                        @Override public void onToggle(boolean val) {
                            ModPrefs.putBool(SettingsActivity.this, "streak_banner_dismissed_v2", !val);
                            markNeedsRestart();
                        }
                    });
            addGroupDivider(card);

            int freezes = ModStreaksV2.getFreezeCount(this);
            addActionRow(card, HerShapes.GlyphDrawable.ICON_FIRE,
                    "Открыть хаб огоньков и заморозки",
                    "Доступно заморозок на 24 часа: " + freezes,
                    new View.OnClickListener() {
                        @Override public void onClick(View v) { HerDialogs.showStreaksHubDialog(SettingsActivity.this); }
                    });
            stageHost.addView(card);
        }
    }

    // ---- Section 5: Privacy & AyuGram ----

    private void renderAyuSection(String q) {
        if (matchesQuery(q, "ayugram анти удаление правки архив гс голосовые нечиталка оффлайн фото телефон набор")) {
            LinearLayout card = makeGroupCard("AyuGram и сохранение сообщений", "Локальный перехват удалений и истории правок");
            addActionRow(card, HerShapes.GlyphDrawable.ICON_HISTORY,
                    "Архив удалённых и правок",
                    "Открыть журнал перехваченных сообщений",
                    new View.OnClickListener() {
                        @Override public void onClick(View v) { ModAyu.openArchiveScreen(SettingsActivity.this); }
                    });
            addGroupDivider(card);

            addSwitchRow(card, "Анти-Удаление сообщений",
                    "Сохраняет удалённые собеседником сообщения",
                    "anti_delete", ModPrefs.getBool(this, "anti_delete", true), null);
            addGroupDivider(card);

            addSwitchRow(card, "Анти-Редактирование (история)",
                    "Оставляет прошлый текст рядом с правкой",
                    "anti_edit", ModPrefs.getBool(this, "anti_edit", true), null);
            stageHost.addView(card);

            LinearLayout priv = makeGroupCard("Невидимость и медиа", "Полный контроль статусов и качества");
            addSwitchRow(priv, "Не отмечать прослушивание ГС",
                    "Скрывает статус прослушки голосовых (AUDIO_PLAY)",
                    "nolisten", ModPrefs.getBool(this, "nolisten", false), null);
            addGroupDivider(priv);

            addSwitchRow(priv, "Нечиталка сообщений",
                    "Не отправляет отметку о прочтении",
                    "noread", ModPrefs.getBool(this, "noread", false), null);
            addGroupDivider(priv);

            addSwitchRow(priv, "Оффлайн-режим",
                    "Скрывает статус «В сети» и блокирует онлайн-пинг",
                    "offline", ModPrefs.getBool(this, "offline", false), new OnToggleListener() {
                        @Override public void onToggle(boolean val) { ModCore.onOfflineToggled(SettingsActivity.this, val); }
                    });
            addGroupDivider(priv);

            addSwitchRow(priv, "Скрыть «печатает...»",
                    "Не отправляет статус набора текста",
                    "hide_typing", ModPrefs.getBool(this, "hide_typing", false), null);
            addGroupDivider(priv);

            addSwitchRow(priv, "Фото в максимальном качестве",
                    "Повышает JPEG-сжатие при отправке до 98%",
                    "orig_media", ModPrefs.getBool(this, "orig_media", true), null);
            addGroupDivider(priv);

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
                    "Текущая сборка: HerMax v2.4.0",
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
        HerSheet.showBottomSheet(this, theme, steps[idx][0], "Короткий гид по HerMax v2.4", tv,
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
            obj.put("theme_mode", ModPrefs.getStr(this, "theme_mode", "pixel"));
            obj.put("theme_polarity", HerTheme.getPolarityMode(this));
            obj.put("total_glass", HerTheme.isTotalGlass(this));
            obj.put("bar_style", ModPrefs.getBarStyle(this));
            obj.put("card_alpha", ModPrefs.getCardAlpha(this));
            obj.put("bubble_radius_dp", ModPrefs.getBubbleRadiusDp(this));
            obj.put("font_preset", ModPrefs.getFontPreset(this));
            obj.put("font_scale", ModPrefs.getFontScale(this));
            obj.put("frame_style", ModPrefs.getFrameStyle(this));
            obj.put("frames_enabled", ModPrefs.isFramesEnabled(this));
            obj.put("streaks_enabled", ModPrefs.getBool(this, "streaks_enabled", true));
            obj.put("anti_delete", ModPrefs.getBool(this, "anti_delete", true));
            obj.put("anti_edit", ModPrefs.getBool(this, "anti_edit", true));
            obj.put("bypass_vpn", ModPrefs.getBool(this, "bypass_vpn", true));
            return obj.toString();
        } catch (Throwable t) {
            return "{}";
        }
    }

    private void importConfigJson(String raw) {
        try {
            JSONObject obj = new JSONObject(raw.trim());
            if (obj.has("theme_mode")) ModPrefs.putStr(this, "theme_mode", obj.optString("theme_mode", "pixel"));
            if (obj.has("theme_polarity")) ModPrefs.putStr(this, "theme_polarity", obj.optString("theme_polarity", "auto"));
            if (obj.has("total_glass")) ModPrefs.putBool(this, "total_glass", obj.optBoolean("total_glass", false));
            if (obj.has("bar_style")) ModPrefs.putInt(this, "bar_style", obj.optInt("bar_style", 1));
            if (obj.has("card_alpha")) ModPrefs.putInt(this, "card_alpha", obj.optInt("card_alpha", 255));
            if (obj.has("bubble_radius_dp")) ModPrefs.putInt(this, "bubble_radius_dp", obj.optInt("bubble_radius_dp", 20));
            if (obj.has("font_preset")) ModPrefs.putInt(this, "font_preset", obj.optInt("font_preset", 0));
            if (obj.has("font_scale")) ModPrefs.putInt(this, "font_scale", obj.optInt("font_scale", 100));
            if (obj.has("frame_style")) ModPrefs.putInt(this, "frame_style", obj.optInt("frame_style", 1));
            if (obj.has("frames_enabled")) ModPrefs.putBool(this, "frames_enabled", obj.optBoolean("frames_enabled", true));
            if (obj.has("streaks_enabled")) ModPrefs.putBool(this, "streaks_enabled", obj.optBoolean("streaks_enabled", true));
            if (obj.has("anti_delete")) ModPrefs.putBool(this, "anti_delete", obj.optBoolean("anti_delete", true));
            if (obj.has("anti_edit")) ModPrefs.putBool(this, "anti_edit", obj.optBoolean("anti_edit", true));
            if (obj.has("bypass_vpn")) ModPrefs.putBool(this, "bypass_vpn", obj.optBoolean("bypass_vpn", true));
            ModTheme.invalidateThemeCache();
            ModTheme.notifyAppThemeRefresh(this);
            markNeedsRestart();
            Toast.makeText(this, "Настройки восстановлены", Toast.LENGTH_SHORT).show();
            restyleKeepingScroll();
        } catch (Throwable t) {
            Toast.makeText(this, "Некорректный JSON конфигурации", Toast.LENGTH_SHORT).show();
        }
    }

    // ---- Shared Pixel Material You Card / Row Builders ----

    private interface OnToggleListener { void onToggle(boolean val); }
    private interface OnPickIntListener { void onPick(int idx); }

    private void addSectionHeaderLabel(String title) {
        TextView lbl = new TextView(this);
        lbl.setText(title);
        lbl.setTextColor(theme.primaryAccent);
        lbl.setTextSize(13f);
        lbl.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        lbl.setPadding(dp(8), dp(4), dp(8), dp(8));
        stageHost.addView(lbl);
    }

    private LinearLayout makeHubGroupContainer() {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(4), dp(6), dp(4), dp(6));
        box.setBackground(HerShapes.squircleCard(theme.surfaceCard, cardStroke(), dp(26)));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = dp(14);
        box.setLayoutParams(lp);
        return box;
    }

    private LinearLayout makeGroupCard(String title, String sub) {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(15), dp(14), dp(15), dp(14));
        card.setBackground(HerShapes.squircleCard(theme.surfaceCard, cardStroke(), dp(24)));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = dp(13);
        card.setLayoutParams(lp);

        TextView tTv = new TextView(this);
        tTv.setText(title);
        tTv.setTextColor(theme.textPrimary);
        tTv.setTextSize(15.5f);
        tTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        card.addView(tTv);

        if (sub != null && !sub.isEmpty()) {
            TextView sTv = new TextView(this);
            sTv.setText(sub);
            sTv.setTextColor(theme.textSecondary);
            sTv.setTextSize(12.2f);
            sTv.setPadding(0, dp(2), 0, dp(10));
            card.addView(sTv);
        }
        return card;
    }

    private void addSubLabel(LinearLayout card, String text) {
        TextView tv = new TextView(this);
        tv.setText(text);
        tv.setTextColor(theme.primaryAccent);
        tv.setTextSize(12.5f);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        tv.setPadding(0, dp(8), 0, dp(6));
        card.addView(tv);
    }

    private void addGroupDivider(LinearLayout box) {
        View line = new View(this);
        line.setBackgroundColor(theme.dividerColor);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(0.75f)));
        lp.leftMargin = dp(52);
        lp.rightMargin = dp(8);
        box.addView(line, lp);
    }

    private void addHubRow(LinearLayout parent, int catIdx, final String secId, int iconType, String title, String sub) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(12), dp(13), dp(12), dp(13));
        row.setBackground(HerShapes.rippleSquircle(Color.TRANSPARENT, theme.primaryContainer, 0, dp(22)));

        FrameLayout emblem = new FrameLayout(this);
        emblem.setBackground(new HerShapes.SoftEmblemDrawable(theme.catBg(catIdx), 0, true));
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

        HerMotion.touch(row);
        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                navigateToSection(secId);
            }
        });
        parent.addView(row);
    }

    private void addSwitchRow(LinearLayout parent, String title, String sub, final String prefKey, boolean initial, final OnToggleListener listener) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(0, dp(9), 0, dp(9));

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
        parent.addView(row);
    }

    private void addActionRow(LinearLayout parent, int glyph, String title, String sub, final View.OnClickListener click) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(6), dp(10), dp(4), dp(10));
        row.setBackground(HerShapes.rippleSquircle(Color.TRANSPARENT, theme.primaryContainer, 0, dp(16)));

        FrameLayout emblem = new FrameLayout(this);
        emblem.setBackground(new HerShapes.SoftEmblemDrawable(theme.surfaceElevated, 0, true));
        ImageView iv = new ImageView(this);
        iv.setImageDrawable(new HerShapes.GlyphDrawable(glyph, theme.primaryAccent));
        emblem.addView(iv, new FrameLayout.LayoutParams(dp(18), dp(18), Gravity.CENTER));
        row.addView(emblem, new LinearLayout.LayoutParams(dp(38), dp(38)));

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

        HerMotion.touch(row);
        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                if (click != null) click.onClick(v);
            }
        });
        parent.addView(row);
    }

    private void addChoiceChipsRow(LinearLayout parent, String[] titles, String[] unused, int activeIdx, final OnPickIntListener onPick) {
        HorizontalScrollView hsv = new HorizontalScrollView(this);
        hsv.setHorizontalScrollBarEnabled(false);
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setPadding(0, dp(4), 0, dp(8));

        for (int i = 0; i < titles.length; i++) {
            final int idx = i;
            boolean sel = idx == activeIdx;
            TextView chip = new TextView(this);
            chip.setText(titles[i]);
            chip.setSingleLine(true);
            chip.setTextSize(13f);
            chip.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            chip.setTextColor(sel ? theme.onPrimaryAccent : theme.textPrimary);
            chip.setPadding(dp(14), dp(8), dp(14), dp(8));
            chip.setBackground(HerShapes.rippleSquircle(
                    sel ? theme.primaryAccent : theme.surfaceElevated,
                    theme.primaryContainer, 0, dp(16)));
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
            clp.rightMargin = dp(8);
            row.addView(chip, clp);
        }
        hsv.addView(row);
        parent.addView(hsv);
    }

    private LinearLayout buildFloatingRestartBar() {
        LinearLayout bar = new LinearLayout(this);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setPadding(dp(16), dp(11), dp(12), dp(11));
        bar.setBackground(HerShapes.squircleCard(theme.primaryContainer, theme.primaryAccent, dp(24)));
        bar.setVisibility(View.GONE);

        TextView msg = new TextView(this);
        msg.setText("Есть изменения — перезапустить MAX?");
        msg.setTextColor(theme.textPrimary);
        msg.setTextSize(13f);
        msg.setSingleLine(true);
        msg.setEllipsize(TextUtils.TruncateAt.END);
        msg.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        bar.addView(msg, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView btn = new TextView(this);
        btn.setText("Перезапуск");
        btn.setTextColor(theme.onPrimaryAccent);
        btn.setTextSize(12.5f);
        btn.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        btn.setPadding(dp(14), dp(8), dp(14), dp(8));
        btn.setBackground(HerShapes.rippleSquircle(theme.primaryAccent, theme.heroButtonBg, 0, dp(16)));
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
        btn.setLayoutParams(new LinearLayout.LayoutParams(dp(38), dp(38)));
        return btn;
    }

    private int cardStroke() {
        return HerTheme.isTotalGlass(this) ? theme.strokeSubtle : 0;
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
