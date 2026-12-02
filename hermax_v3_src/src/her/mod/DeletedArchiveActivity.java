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
import java.util.Date;
import java.util.List;
import java.util.Locale;

/**
 * Material You 3 AyuGram Deleted & Edited Messages Archive Activity.
 * Zero emojis, zero double ActionBar, zero AlertDialogs.
 */
public final class DeletedArchiveActivity extends Activity {
    private HerTheme theme;
    private String filter = "all"; // all | del | edit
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
        buildUi();
    }

    private void buildUi() {
        theme = HerTheme.resolve(this);
        applySystemBars();

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(theme.bgCanvas);

        // Single Top App Bar
        LinearLayout topBar = new LinearLayout(this);
        topBar.setOrientation(LinearLayout.HORIZONTAL);
        topBar.setGravity(Gravity.CENTER_VERTICAL);
        topBar.setPadding(dp(16), dp(14), dp(16), dp(8));

        FrameLayout backBtn = makeCircleIconBtn(HerShapes.GlyphDrawable.ICON_BACK, theme.textPrimary, theme.surfaceCard,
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
        titleTv.setText("Архив сообщений");
        titleTv.setTextColor(theme.textPrimary);
        titleTv.setTextSize(19f);
        titleTv.setSingleLine(true);
        titleTv.setEllipsize(TextUtils.TruncateAt.END);
        titleTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        titleCol.addView(titleTv);

        subtitleTv = new TextView(this);
        subtitleTv.setTextColor(theme.textSecondary);
        subtitleTv.setTextSize(12f);
        subtitleTv.setSingleLine(true);
        titleCol.addView(subtitleTv);
        topBar.addView(titleCol, tlp);

        FrameLayout clearBtn = makeCircleIconBtn(HerShapes.GlyphDrawable.ICON_TRASH,
                theme.isDark ? 0xFFFF8A80 : 0xFFC62828, theme.surfaceCard,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        HerSheet.showConfirm(
                                DeletedArchiveActivity.this,
                                theme,
                                "Очистить архив?",
                                "Все сохранённые удалённые и изменённые сообщения будут удалены с устройства.",
                                "Очистить",
                                new Runnable() {
                                    @Override
                                    public void run() {
                                        ModAyu.clearArchive(DeletedArchiveActivity.this);
                                        renderList();
                                        Toast.makeText(DeletedArchiveActivity.this, "Архив очищен", Toast.LENGTH_SHORT).show();
                                    }
                                },
                                "Отмена", null);
                    }
                });
        topBar.addView(clearBtn);
        root.addView(topBar);

        // Filter Pills
        filterRow = new LinearLayout(this);
        filterRow.setOrientation(LinearLayout.HORIZONTAL);
        filterRow.setPadding(dp(16), dp(4), dp(16), dp(10));
        root.addView(filterRow);

        ScrollView sv = new ScrollView(this);
        sv.setVerticalScrollBarEnabled(false);
        listHost = new LinearLayout(this);
        listHost.setOrientation(LinearLayout.VERTICAL);
        listHost.setPadding(dp(16), dp(2), dp(16), dp(24));
        sv.addView(listHost);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        setContentView(root);
        renderFilterChips();
        renderList();
    }

    private void renderFilterChips() {
        filterRow.removeAllViews();
        String[][] items = new String[][]{{"all", "Все"}, {"del", "Удалённые"}, {"edit", "Правки"}};
        for (int i = 0; i < items.length; i++) {
            final String key = items[i][0];
            boolean sel = key.equals(filter);
            TextView pill = new TextView(this);
            pill.setText(items[i][1]);
            pill.setTextSize(13f);
            pill.setSingleLine(true);
            pill.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            pill.setTextColor(sel ? theme.onPrimaryAccent : theme.textSecondary);
            pill.setPadding(dp(15), dp(8), dp(15), dp(8));
            pill.setBackground(HerShapes.rippleSquircle(
                    sel ? theme.primaryAccent : theme.surfaceCard, theme.primaryContainer, 0, dp(18)));
            HerMotion.touch(pill);
            pill.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HerMotion.hapticTick(v);
                    filter = key;
                    renderFilterChips();
                    renderList();
                }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.rightMargin = dp(8);
            filterRow.addView(pill, lp);
        }
    }

    private void renderList() {
        listHost.removeAllViews();
        List<ModAyu.ArchiveEntry> all = ModAyu.getArchiveSnapshot(this);
        SimpleDateFormat fmt = new SimpleDateFormat("dd.MM HH:mm", Locale.getDefault());

        int shown = 0;
        if (all != null) {
            for (final ModAyu.ArchiveEntry e : all) {
                if (e == null) continue;
                boolean isEdit = "edit".equals(e.kind);
                if ("del".equals(filter) && isEdit) continue;
                if ("edit".equals(filter) && !isEdit) continue;
                shown++;

                LinearLayout card = new LinearLayout(this);
                card.setOrientation(LinearLayout.VERTICAL);
                card.setPadding(dp(15), dp(13), dp(15), dp(13));
                card.setBackground(HerShapes.rippleSquircle(theme.surfaceCard, theme.primaryContainer,
                        HerTheme.isTotalGlass(this) ? theme.strokeSubtle : 0, dp(22)));

                LinearLayout top = new LinearLayout(this);
                top.setOrientation(LinearLayout.HORIZONTAL);
                top.setGravity(Gravity.CENTER_VERTICAL);

                LinearLayout kindPill = new LinearLayout(this);
                kindPill.setOrientation(LinearLayout.HORIZONTAL);
                kindPill.setGravity(Gravity.CENTER_VERTICAL);
                kindPill.setPadding(dp(9), dp(4), dp(10), dp(4));
                int pillBg = isEdit ? theme.primaryContainer : 0x26FF5252;
                int pillFg = isEdit ? theme.primaryAccent : (theme.isDark ? 0xFFFF8A80 : 0xFFC62828);
                kindPill.setBackground(HerShapes.squircleCard(pillBg, 0, dp(11)));

                ImageView kIv = new ImageView(this);
                kIv.setImageDrawable(new HerShapes.GlyphDrawable(
                        isEdit ? HerShapes.GlyphDrawable.ICON_EDIT : HerShapes.GlyphDrawable.ICON_TRASH, pillFg));
                kindPill.addView(kIv, new LinearLayout.LayoutParams(dp(13), dp(13)));

                TextView kTv = new TextView(this);
                kTv.setText(isEdit ? "Изменено" : "Удалено");
                kTv.setTextColor(pillFg);
                kTv.setTextSize(11.5f);
                kTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
                kTv.setPadding(dp(5), 0, 0, 0);
                kindPill.addView(kTv);
                top.addView(kindPill);

                View sp = new View(this);
                top.addView(sp, new LinearLayout.LayoutParams(0, 1, 1f));

                TextView metaTv = new TextView(this);
                String timeStr = e.timeMs > 0L ? fmt.format(new Date(e.timeMs)) : "";
                metaTv.setText(timeStr + " · Чат " + e.chatId);
                metaTv.setTextColor(theme.textSecondary);
                metaTv.setTextSize(11.5f);
                top.addView(metaTv);
                card.addView(top);

                final String copyBody;
                if (isEdit && e.newText != null && !e.newText.isEmpty()) {
                    copyBody = "Было: " + e.text + "\nСтало: " + e.newText;
                } else {
                    copyBody = e.text == null ? "" : e.text;
                }

                TextView bodyTv = new TextView(this);
                bodyTv.setText(copyBody);
                bodyTv.setTextColor(theme.textPrimary);
                bodyTv.setTextSize(14f);
                bodyTv.setLineSpacing(0f, 1.28f);
                bodyTv.setPadding(0, dp(9), 0, 0);
                card.addView(bodyTv);

                HerMotion.touch(card);
                card.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        HerMotion.hapticTick(v);
                        copyText(copyBody);
                    }
                });

                LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                clp.bottomMargin = dp(10);
                listHost.addView(card, clp);
            }
        }

        if (subtitleTv != null) {
            subtitleTv.setText("Показано: " + shown);
        }

        if (shown == 0) {
            LinearLayout empty = new LinearLayout(this);
            empty.setOrientation(LinearLayout.VERTICAL);
            empty.setGravity(Gravity.CENTER_HORIZONTAL);
            empty.setPadding(dp(20), dp(30), dp(20), dp(26));
            empty.setBackground(HerShapes.squircleCard(theme.surfaceCard, 0, dp(24)));

            ImageView cat = ModCat.buildArchiveCatView(this);
            if (cat != null) empty.addView(cat);

            TextView et = new TextView(this);
            et.setText("Пока здесь пусто");
            et.setTextColor(theme.textPrimary);
            et.setTextSize(16.5f);
            et.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            et.setGravity(Gravity.CENTER);
            empty.addView(et);

            TextView es = new TextView(this);
            es.setText("Удалённые или изменённые собеседником сообщения сразу появятся в этом архиве.");
            es.setTextColor(theme.textSecondary);
            es.setTextSize(13f);
            es.setLineSpacing(0f, 1.3f);
            es.setGravity(Gravity.CENTER);
            es.setPadding(0, dp(6), 0, 0);
            empty.addView(es);
            listHost.addView(empty);
        }
        HerMotion.staggerChildren(listHost);
    }

    private void copyText(String s) {
        try {
            ClipboardManager cm = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
            if (cm != null) cm.setPrimaryClip(ClipData.newPlainText("HerMax", s));
            Toast.makeText(this, "Текст скопирован", Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {}
    }

    private FrameLayout makeCircleIconBtn(int glyph, int fg, int bg, View.OnClickListener click) {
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
        btn.setLayoutParams(new LinearLayout.LayoutParams(dp(40), dp(40)));
        return btn;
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
