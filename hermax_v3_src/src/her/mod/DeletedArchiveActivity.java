package her.mod;

import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/**
 * Material 3 Expressive AyuGram Pro Archive:
 * - Deleted messages, Multi-step Edit History timelines, and Cached Media Vault (photos, voice, round video)
 * - Connected M3 Expressive island cards & spring filter chips
 */
public final class DeletedArchiveActivity extends Activity {
    private HerTheme theme;
    private String filter = "all"; // all | del | edit | media
    private LinearLayout listHost;
    private LinearLayout filterRow;
    private TextView subtitleTv;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        try { requestWindowFeature(Window.FEATURE_NO_TITLE); } catch (Throwable ignored) {}
        try { setTheme(android.R.style.Theme_DeviceDefault_NoActionBar); } catch (Throwable ignored) {}
        super.onCreate(savedInstanceState);
        try { if (getActionBar() != null) getActionBar().hide(); } catch (Throwable ignored) {}

        ModAyu.ensureLoaded(this);
        HerAyuPro.ensureLoaded(this);
        buildUi();
    }

    @Override
    protected void onDestroy() {
        HerAyuPro.stopActiveVoice();
        super.onDestroy();
    }

    private void buildUi() {
        theme = HerTheme.resolve(this);
        applySystemBars();

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(theme.bgCanvas);

        LinearLayout topShell = new LinearLayout(this);
        topShell.setOrientation(LinearLayout.VERTICAL);
        topShell.setBackgroundColor(theme.isDark ? HerTheme.blend(theme.bgCanvas, theme.surfaceCard, 0.72f) : theme.surfaceCard);

        LinearLayout topBar = new LinearLayout(this);
        topBar.setOrientation(LinearLayout.HORIZONTAL);
        topBar.setGravity(Gravity.CENTER_VERTICAL);
        topBar.setPadding(dp(14), dp(12), dp(14), dp(10));

        FrameLayout backBtn = makeCircleIconBtn(HerShapes.GlyphDrawable.ICON_BACK, theme.textPrimary, theme.surfaceElevated,
                new View.OnClickListener() {
                    @Override public void onClick(View v) { finish(); }
                });
        topBar.addView(backBtn);

        LinearLayout titleCol = new LinearLayout(this);
        titleCol.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        tlp.leftMargin = dp(12);
        tlp.rightMargin = dp(8);

        TextView titleTv = new TextView(this);
        titleTv.setText("Архив и Сейф медиа");
        titleTv.setTextColor(theme.textPrimary);
        titleTv.setTextSize(18f);
        titleTv.setSingleLine(true);
        titleTv.setEllipsize(TextUtils.TruncateAt.END);
        titleTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        titleCol.addView(titleTv);

        subtitleTv = new TextView(this);
        subtitleTv.setTextColor(theme.textSecondary);
        subtitleTv.setTextSize(12f);
        subtitleTv.setSingleLine(true);
        subtitleTv.setEllipsize(TextUtils.TruncateAt.END);
        titleCol.addView(subtitleTv);
        topBar.addView(titleCol, tlp);

        int dangerInk = theme.isDark ? 0xFFFF897D : 0xFF93000A;
        int dangerBg = theme.isDark ? 0x33FF5449 : 0xFFFFDAD6;
        FrameLayout clearBtn = makeCircleIconBtn(HerShapes.GlyphDrawable.ICON_TRASH, dangerInk, dangerBg,
                new View.OnClickListener() {
                    @Override public void onClick(View v) { confirmClearArchive(); }
                });
        topBar.addView(clearBtn);
        topShell.addView(topBar);

        filterRow = new LinearLayout(this);
        filterRow.setOrientation(LinearLayout.HORIZONTAL);
        filterRow.setPadding(dp(4), dp(4), dp(4), dp(4));
        filterRow.setBackground(HerShapes.squircleCard(theme.surfaceElevated, theme.strokeSubtle, Math.max(2, dp(1)), dpf(18)));
        LinearLayout.LayoutParams frLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        frLp.leftMargin = dp(14);
        frLp.rightMargin = dp(14);
        frLp.bottomMargin = dp(10);
        topShell.addView(filterRow, frLp);

        View bottomLine = new View(this);
        bottomLine.setBackgroundColor(theme.strokeSubtle);
        topShell.addView(bottomLine, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, Math.max(2, dp(1))));
        root.addView(topShell);

        ScrollView sv = new ScrollView(this);
        sv.setFillViewport(true);
        sv.setOverScrollMode(View.OVER_SCROLL_ALWAYS);

        listHost = new LinearLayout(this);
        listHost.setOrientation(LinearLayout.VERTICAL);
        listHost.setPadding(dp(14), dp(12), dp(14), dp(28));
        sv.addView(listHost);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        setContentView(root);
        renderFilters();
        renderList();
    }

    private void renderFilters() {
        filterRow.removeAllViews();
        String[][] tabs = new String[][]{
                {"all", "Все"},
                {"del", "Удалённые"},
                {"edit", "Правки"},
                {"media", "Медиа"}
        };
        for (int i = 0; i < tabs.length; i++) {
            final String key = tabs[i][0];
            boolean sel = key.equals(filter);
            TextView chip = new TextView(this);
            chip.setText(tabs[i][1]);
            chip.setTextSize(12.5f);
            chip.setSingleLine(true);
            chip.setGravity(Gravity.CENTER);
            chip.setTypeface(Typeface.create("sans-serif-medium", sel ? Typeface.BOLD : Typeface.NORMAL));
            chip.setTextColor(sel ? theme.onPrimaryAccent : theme.textSecondary);
            chip.setPadding(dp(8), dp(8), dp(8), dp(8));
            chip.setBackground(HerShapes.rippleSquircle(
                    sel ? theme.primaryAccent : Color.TRANSPARENT, theme.primaryContainer, 0, 0, dpf(14)));
            HerMotion.touch(chip);
            chip.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (key.equals(filter)) return;
                    HerMotion.hapticTick(v);
                    HerAyuPro.stopActiveVoice();
                    filter = key;
                    renderFilters();
                    renderList();
                    HerMotion.staggerChildren(listHost);
                }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            filterRow.addView(chip, lp);
        }
    }

    private void renderList() {
        listHost.removeAllViews();
        List<ModAyu.ArchiveEntry> all = ModAyu.getArchiveSnapshot(this);
        long vaultBytes = HerAyuPro.measureVaultBytes(this);
        String vaultStr = String.format(Locale.US, "%.1f МБ", vaultBytes / (1024f * 1024f));

        List<ModAyu.ArchiveEntry> matched = new ArrayList<>();
        if (all != null) {
            for (ModAyu.ArchiveEntry e : all) {
                if (e == null) continue;
                HerAyuPro.MediaVaultItem media = HerAyuPro.findMediaForEntry(this, e.chatId, e.localId, e.serverId);
                if ("del".equals(filter) && !"del".equals(e.kind)) continue;
                if ("edit".equals(filter) && !"edit".equals(e.kind)) continue;
                if ("media".equals(filter) && media == null) continue;
                matched.add(e);
            }
        }

        subtitleTv.setText("Записей: " + (all == null ? 0 : all.size()) + " · Сейф медиа: " + vaultStr);

        int hairline = Math.max(2, dp(1));
        if (matched.isEmpty()) {
            LinearLayout empty = new LinearLayout(this);
            empty.setOrientation(LinearLayout.VERTICAL);
            empty.setGravity(Gravity.CENTER);
            empty.setPadding(dp(24), dp(36), dp(24), dp(36));
            empty.setBackground(HerShapes.squircleCard(theme.surfaceCard, theme.strokeSubtle, hairline, dpf(24)));

            FrameLayout emb = new FrameLayout(this);
            emb.setBackground(new HerShapes.ScallopedDrawable(theme.primaryContainer, theme.primaryAccent, HerShapes.GlyphDrawable.ICON_HISTORY, 12));
            empty.addView(emb, new LinearLayout.LayoutParams(dp(56), dp(56)));

            TextView t = new TextView(this);
            t.setText("Пока пусто");
            t.setTextColor(theme.textPrimary);
            t.setTextSize(16.5f);
            t.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            t.setPadding(0, dp(12), 0, dp(4));
            empty.addView(t);

            TextView s = new TextView(this);
            s.setText("Удалённые собеседниками сообщения, цепочки правок, фото, ГС и видеокружки появятся здесь автоматически.");
            s.setTextColor(theme.textSecondary);
            s.setTextSize(13f);
            s.setGravity(Gravity.CENTER);
            empty.addView(s);
            listHost.addView(empty);
            return;
        }

        SimpleDateFormat sdf = new SimpleDateFormat("dd.MM HH:mm", Locale.getDefault());
        int count = matched.size();
        for (int i = 0; i < count; i++) {
            final ModAyu.ArchiveEntry entry = matched.get(i);
            final boolean isDel = "del".equals(entry.kind);
            final HerAyuPro.MediaVaultItem media = HerAyuPro.findMediaForEntry(this, entry.chatId, entry.localId, entry.serverId);
            final List<HerAyuPro.EditRevision> edits = !isDel
                    ? HerAyuPro.getEditHistory(this, entry.chatId, entry.localId, entry.serverId)
                    : null;

            LinearLayout card = new LinearLayout(this);
            card.setOrientation(LinearLayout.VERTICAL);
            card.setPadding(dp(15), dp(13), dp(15), dp(13));
            card.setClickable(true);
            HerShapes.applyExpressiveIslandRow(card, theme.surfaceCard, theme.primaryContainer,
                    theme.strokeSubtle, hairline, i, count, dpf(24), dpf(7));

            LinearLayout head = new LinearLayout(this);
            head.setOrientation(LinearLayout.HORIZONTAL);
            head.setGravity(Gravity.CENTER_VERTICAL);

            TextView pill = new TextView(this);
            String kindTitle = isDel
                    ? (media != null ? ("Удалено · " + media.mediaLabelRu()) : "Удалено")
                    : (edits != null && edits.size() > 2 ? ("Правок: " + (edits.size() - 1)) : "Изменено");
            int delInk = theme.isDark ? 0xFFFF897D : 0xFF93000A;
            int delBg = theme.isDark ? 0x33FF5449 : 0xFFFFDAD6;
            pill.setText(kindTitle);
            pill.setTextSize(11f);
            pill.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            pill.setTextColor(isDel ? delInk : theme.primaryAccent);
            pill.setPadding(dp(9), dp(3), dp(9), dp(3));
            pill.setBackground(HerShapes.squircleCard(isDel ? delBg : theme.primaryContainer, 0, 0, dpf(999)));
            head.addView(pill);

            TextView meta = new TextView(this);
            meta.setText("  ID " + entry.senderUid + " · Чат " + entry.chatId);
            meta.setTextColor(theme.textSecondary);
            meta.setTextSize(11.5f);
            meta.setSingleLine(true);
            meta.setEllipsize(TextUtils.TruncateAt.END);
            head.addView(meta, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            TextView timeTv = new TextView(this);
            timeTv.setText(sdf.format(new Date(entry.timeMs)));
            timeTv.setTextColor(theme.textSecondary);
            timeTv.setTextSize(11f);
            head.addView(timeTv);
            card.addView(head);

            if (!entry.text.isEmpty() && !"[Медиа / Вложение]".equals(entry.text)) {
                TextView bodyTv = new TextView(this);
                bodyTv.setText(isDel ? entry.text : ("Было: " + entry.text));
                bodyTv.setTextColor(isDel ? theme.textPrimary : theme.textSecondary);
                bodyTv.setTextSize(14.5f);
                bodyTv.setPadding(0, dp(8), 0, 0);
                card.addView(bodyTv);
            }

            if (!isDel && !entry.newText.isEmpty()) {
                TextView newTv = new TextView(this);
                newTv.setText("Стало: " + entry.newText);
                newTv.setTextColor(theme.textPrimary);
                newTv.setTextSize(14.5f);
                newTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
                newTv.setPadding(0, dp(4), 0, 0);
                card.addView(newTv);
            }

            if (media != null) {
                View mediaView = HerAyuPro.buildMediaVaultPreview(this, theme, media);
                if (mediaView != null) {
                    LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                    mlp.topMargin = dp(10);
                    card.addView(mediaView, mlp);
                }
            }

            card.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HerMotion.hapticTick(v);
                    if (!isDel) {
                        HerAyuPro.showEditHistorySheet(DeletedArchiveActivity.this,
                                entry.chatId, entry.localId, entry.serverId,
                                entry.text, entry.newText, entry.timeMs);
                    } else {
                        copyText(entry.text);
                    }
                }
            });

            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            clp.bottomMargin = dp(3);
            listHost.addView(card, clp);
        }
    }

    private void copyText(String text) {
        try {
            ClipboardManager cm = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
            if (cm != null) {
                cm.setPrimaryClip(ClipData.newPlainText("HerMax Archive", text));
                Toast.makeText(this, "Текст скопирован", Toast.LENGTH_SHORT).show();
            }
        } catch (Throwable ignored) {}
    }

    private void confirmClearArchive() {
        HerSheet.showConfirm(this, theme, "Очистить архив и сейф?",
                "Все сохранённые удалённые сообщения, цепочки правок и локальные медиафайлы будут удалены.",
                "Очистить всё", new Runnable() {
                    @Override
                    public void run() {
                        ModAyu.clearArchive(DeletedArchiveActivity.this);
                        HerAyuPro.clearMediaVault(DeletedArchiveActivity.this);
                        renderList();
                    }
                }, "Отмена", null);
    }

    private FrameLayout makeCircleIconBtn(int glyph, int fg, int bg, final View.OnClickListener click) {
        FrameLayout b = new FrameLayout(this);
        b.setBackground(HerShapes.rippleOval(bg, theme.primaryContainer));
        ImageView iv = new ImageView(this);
        iv.setImageDrawable(new HerShapes.GlyphDrawable(glyph, fg));
        b.addView(iv, new FrameLayout.LayoutParams(dp(20), dp(20), Gravity.CENTER));
        b.setLayoutParams(new LinearLayout.LayoutParams(dp(40), dp(40)));
        HerMotion.touch(b);
        b.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                if (click != null) click.onClick(v);
            }
        });
        return b;
    }

    private void applySystemBars() {
        try {
            Window w = getWindow();
            if (w == null) return;
            w.setStatusBarColor(theme.isDark ? HerTheme.blend(theme.bgCanvas, theme.surfaceCard, 0.72f) : theme.surfaceCard);
            w.setNavigationBarColor(theme.bgCanvas);
            if (Build.VERSION.SDK_INT >= 23) {
                int flags = w.getDecorView().getSystemUiVisibility();
                if (!theme.isDark) flags |= View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
                else flags &= ~View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
                w.getDecorView().setSystemUiVisibility(flags);
            }
        } catch (Throwable ignored) {}
    }

    private int dp(float v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }

    private float dpf(float v) {
        return v * getResources().getDisplayMetrics().density;
    }
}
