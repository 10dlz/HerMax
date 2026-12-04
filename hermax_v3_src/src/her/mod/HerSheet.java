package her.mod;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/**
 * Unified Material You 3 Modal BottomSheet & Dialog host replacing ALL white system AlertDialogs.
 * Always calls Window.setLayout(MATCH_PARENT, WRAP_CONTENT) AFTER setContentView() so sheets never collapse.
 */
public final class HerSheet {
    public interface OnPickListener {
        void onPick(int index);
    }

    public interface OnTextSubmitListener {
        void onSubmit(Dialog dlg, String text);
    }

    private HerSheet() {}

    public static Dialog createDialog(Context ctx, boolean bottomSheet) {
        Dialog dlg = new Dialog(ctx, android.R.style.Theme_DeviceDefault_NoActionBar);
        dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dlg.setCanceledOnTouchOutside(true);
        try {
            if (!(ctx instanceof Activity)) {
                Window w = dlg.getWindow();
                if (w != null) w.setType(WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY);
            }
        } catch (Throwable ignored) {}
        Window w = dlg.getWindow();
        if (w != null) {
            w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            w.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
            w.setDimAmount(0.62f);
            w.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
            if (bottomSheet) w.setGravity(Gravity.BOTTOM);
            else w.setGravity(Gravity.CENTER);
        }
        return dlg;
    }

    public static void present(Dialog dlg, View content, boolean bottomSheet) {
        dlg.setContentView(content);
        Window w = dlg.getWindow();
        if (w != null) {
            // Must be called AFTER setContentView so MATCH_PARENT width does not collapse
            w.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            w.setGravity(bottomSheet ? Gravity.BOTTOM : Gravity.CENTER);
        }
        dlg.show();
    }

    public static LinearLayout makeSheetSurface(Context ctx, HerTheme theme, boolean bottomSheet) {
        float d = ctx.getResources().getDisplayMetrics().density;
        LinearLayout sheet = new LinearLayout(ctx);
        sheet.setOrientation(LinearLayout.VERTICAL);
        if (bottomSheet) {
            sheet.setBackground(HerShapes.topRoundedSheet(theme.surfaceCard, 28 * d));
            sheet.setPadding(Math.round(20 * d), Math.round(12 * d), Math.round(20 * d), Math.round(22 * d));
            View handle = new View(ctx);
            handle.setBackground(HerShapes.squircleCard((theme.textSecondary & 0x00FFFFFF) | 0x55000000, 0, 0, 3 * d));
            LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(Math.round(38 * d), Math.round(4 * d));
            hlp.gravity = Gravity.CENTER_HORIZONTAL;
            hlp.bottomMargin = Math.round(16 * d);
            sheet.addView(handle, hlp);
        } else {
            sheet.setBackground(HerShapes.squircleCard(theme.surfaceCard, theme.strokeSubtle, Math.max(2, Math.round(1f * d)), 28 * d));
            sheet.setPadding(Math.round(20 * d), Math.round(20 * d), Math.round(20 * d), Math.round(20 * d));
        }
        return sheet;
    }

    public static void addHeader(LinearLayout sheet, HerTheme theme, String title, String subtitle) {
        Context ctx = sheet.getContext();
        float d = ctx.getResources().getDisplayMetrics().density;
        if (title != null && !title.isEmpty()) {
            TextView tv = new TextView(ctx);
            tv.setText(title);
            tv.setTextColor(theme.textPrimary);
            tv.setTextSize(19.5f);
            tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            sheet.addView(tv);
        }
        if (subtitle != null && !subtitle.isEmpty()) {
            TextView st = new TextView(ctx);
            st.setText(subtitle);
            st.setTextColor(theme.textSecondary);
            st.setTextSize(13f);
            st.setLineSpacing(0f, 1.25f);
            st.setPadding(0, Math.round(4 * d), 0, Math.round(14 * d));
            sheet.addView(st);
        } else {
            View gap = new View(ctx);
            sheet.addView(gap, new LinearLayout.LayoutParams(1, Math.round(10 * d)));
        }
    }

    /** style: 0=tonal secondary, 1=filled primary accent, 2=danger red. */
    public static TextView makePillBtn(Context ctx, HerTheme theme, String label, int style, View.OnClickListener click) {
        float d = ctx.getResources().getDisplayMetrics().density;
        TextView btn = new TextView(ctx);
        btn.setText(label);
        btn.setGravity(Gravity.CENTER);
        btn.setTextSize(14f);
        btn.setSingleLine(true);
        btn.setEllipsize(TextUtils.TruncateAt.END);
        btn.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        btn.setPadding(Math.round(18 * d), Math.round(13 * d), Math.round(18 * d), Math.round(13 * d));

        int bgColor;
        int fgColor;
        int strokeColor = 0;
        if (style == 1) {
            bgColor = theme.primaryAccent;
            fgColor = theme.onPrimaryAccent;
        } else if (style == 2) {
            bgColor = 0x33FF5252;
            fgColor = theme.isDark ? 0xFFFF8A80 : 0xFFC62828;
        } else {
            bgColor = theme.surfaceElevated;
            fgColor = theme.textPrimary;
            strokeColor = theme.strokeSubtle;
        }
        btn.setTextColor(fgColor);
        btn.setBackground(HerShapes.rippleSquircle(bgColor, theme.primaryContainer, strokeColor, Math.max(2, Math.round(1f * d)), 16 * d));
        HerMotion.touch(btn);
        btn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                if (click != null) click.onClick(v);
            }
        });
        return btn;
    }

    public static EditText makeMaterialInput(Context ctx, HerTheme theme, String hint, String initial) {
        float d = ctx.getResources().getDisplayMetrics().density;
        EditText et = new EditText(ctx);
        et.setHint(hint);
        et.setText(initial == null ? "" : initial);
        et.setTextColor(theme.textPrimary);
        et.setHintTextColor(theme.textSecondary);
        et.setTextSize(14.5f);
        et.setSingleLine(true);
        et.setPadding(Math.round(14 * d), Math.round(12 * d), Math.round(14 * d), Math.round(12 * d));
        int hairline = Math.max(2, Math.round(1.0f * d));
        et.setBackground(HerShapes.squircleCard(theme.surfaceElevated, theme.strokeSubtle, hairline, 16 * d));
        if (et.getText().length() > 0) et.setSelection(et.getText().length());
        return et;
    }

    public static LinearLayout wrapCenterCard(Context ctx, LinearLayout card) {
        float d = ctx.getResources().getDisplayMetrics().density;
        FrameLayout wrap = new FrameLayout(ctx);
        wrap.setPadding(Math.round(18 * d), 0, Math.round(18 * d), 0);
        wrap.addView(card, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        LinearLayout host = new LinearLayout(ctx);
        host.setOrientation(LinearLayout.VERTICAL);
        host.addView(wrap);
        return host;
    }

    public static Dialog showCenterCard(
            Context ctx,
            HerTheme theme,
            String title,
            View body,
            String primaryLabel,
            final View.OnClickListener onPrimary,
            String secondaryLabel,
            final View.OnClickListener onSecondary) {
        float d = ctx.getResources().getDisplayMetrics().density;
        final Dialog dlg = createDialog(ctx, false);
        LinearLayout card = makeSheetSurface(ctx, theme, false);
        addHeader(card, theme, title, null);
        if (body != null) {
            LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            blp.bottomMargin = Math.round(14 * d);
            card.addView(body, blp);
        }

        if (primaryLabel != null || secondaryLabel != null) {
            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            if (secondaryLabel != null) {
                TextView sec = makePillBtn(ctx, theme, secondaryLabel, 0, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        dlg.dismiss();
                        if (onSecondary != null) onSecondary.onClick(v);
                    }
                });
                LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                if (primaryLabel != null) slp.rightMargin = Math.round(8 * d);
                row.addView(sec, slp);
            }
            if (primaryLabel != null) {
                TextView pri = makePillBtn(ctx, theme, primaryLabel, 1, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        dlg.dismiss();
                        if (onPrimary != null) onPrimary.onClick(v);
                    }
                });
                row.addView(pri, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            }
            card.addView(row);
        }

        LinearLayout wrapped = wrapCenterCard(ctx, card);
        HerMotion.pop(card);
        present(dlg, wrapped, false);
        return dlg;
    }

    public static Dialog showBottomSheet(
            Context ctx,
            HerTheme theme,
            String title,
            String subtitle,
            View customBody,
            String primaryLabel,
            final View.OnClickListener onPrimary,
            String secondaryLabel,
            final View.OnClickListener onSecondary) {
        float d = ctx.getResources().getDisplayMetrics().density;
        final Dialog dlg = createDialog(ctx, true);
        LinearLayout sheet = makeSheetSurface(ctx, theme, true);
        addHeader(sheet, theme, title, subtitle);

        if (customBody != null) {
            LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            blp.bottomMargin = Math.round(14 * d);
            sheet.addView(customBody, blp);
        }

        if (primaryLabel != null || secondaryLabel != null) {
            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            if (secondaryLabel != null) {
                TextView sec = makePillBtn(ctx, theme, secondaryLabel, 0, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        dlg.dismiss();
                        if (onSecondary != null) onSecondary.onClick(v);
                    }
                });
                LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                if (primaryLabel != null) slp.rightMargin = Math.round(8 * d);
                row.addView(sec, slp);
            }
            if (primaryLabel != null) {
                TextView pri = makePillBtn(ctx, theme, primaryLabel, 1, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        dlg.dismiss();
                        if (onPrimary != null) onPrimary.onClick(v);
                    }
                });
                row.addView(pri, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            }
            sheet.addView(row);
        }

        HerMotion.rise(sheet);
        present(dlg, sheet, true);
        return dlg;
    }

    public static Dialog showConfirm(
            Context ctx,
            HerTheme theme,
            String title,
            String message,
            String primaryLabel,
            final Runnable onPrimary,
            String secondaryLabel,
            final Runnable onSecondary) {
        TextView tv = new TextView(ctx);
        tv.setText(message);
        tv.setTextSize(14f);
        tv.setLineSpacing(0f, 1.3f);
        tv.setTextColor(theme.textSecondary);
        return showBottomSheet(
                ctx, theme, title, null, tv,
                primaryLabel, onPrimary == null ? null : new View.OnClickListener() {
                    @Override public void onClick(View v) { onPrimary.run(); }
                },
                secondaryLabel, onSecondary == null ? null : new View.OnClickListener() {
                    @Override public void onClick(View v) { onSecondary.run(); }
                });
    }

    public static Dialog showInputSheet(
            Context ctx,
            HerTheme theme,
            String title,
            String subtitle,
            String hint,
            String initialValue,
            String confirmLabel,
            final OnTextSubmitListener onSubmit) {
        float d = ctx.getResources().getDisplayMetrics().density;
        final Dialog dlg = createDialog(ctx, true);
        LinearLayout sheet = makeSheetSurface(ctx, theme, true);
        addHeader(sheet, theme, title, subtitle);

        final EditText input = makeMaterialInput(ctx, theme, hint, initialValue);
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ilp.bottomMargin = Math.round(14 * d);
        sheet.addView(input, ilp);

        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        TextView cancelBtn = makePillBtn(ctx, theme, "Отмена", 0, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        clp.rightMargin = Math.round(8 * d);
        row.addView(cancelBtn, clp);

        TextView saveBtn = makePillBtn(ctx, theme, confirmLabel, 1, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (onSubmit != null) {
                    onSubmit.onSubmit(dlg, input.getText() == null ? "" : input.getText().toString().trim());
                } else {
                    dlg.dismiss();
                }
            }
        });
        row.addView(saveBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        sheet.addView(row);

        HerMotion.rise(sheet);
        present(dlg, sheet, true);
        return dlg;
    }

    public static Dialog showBottomListSheet(
            Context ctx,
            HerTheme theme,
            String title,
            String subtitle,
            View customTop,
            String[] itemTitles,
            String[] itemSubs,
            int activeIdx,
            final OnPickListener onPick) {
        float d = ctx.getResources().getDisplayMetrics().density;
        final Dialog dlg = createDialog(ctx, true);
        LinearLayout sheet = makeSheetSurface(ctx, theme, true);
        addHeader(sheet, theme, title, subtitle);

        if (customTop != null) {
            LinearLayout.LayoutParams ctlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ctlp.bottomMargin = Math.round(10 * d);
            sheet.addView(customTop, ctlp);
        }

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout list = new LinearLayout(ctx);
        list.setOrientation(LinearLayout.VERTICAL);

        for (int i = 0; i < itemTitles.length; i++) {
            final int idx = i;
            boolean sel = (i == activeIdx);
            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(Math.round(14 * d), Math.round(12 * d), Math.round(14 * d), Math.round(12 * d));
            row.setBackground(HerShapes.rippleSquircle(
                    sel ? theme.primaryContainer : theme.surfaceElevated,
                    theme.primaryContainer,
                    sel ? theme.primaryAccent : theme.strokeSubtle,
                    Math.max(2, Math.round(1f * d)), 18 * d));

            LinearLayout col = new LinearLayout(ctx);
            col.setOrientation(LinearLayout.VERTICAL);
            TextView tTv = new TextView(ctx);
            tTv.setText(itemTitles[i]);
            tTv.setTextSize(14.5f);
            tTv.setTypeface(Typeface.create("sans-serif-medium", sel ? Typeface.BOLD : Typeface.NORMAL));
            tTv.setTextColor(sel ? theme.primaryAccent : theme.textPrimary);
            col.addView(tTv);
            if (itemSubs != null && i < itemSubs.length && itemSubs[i] != null && !itemSubs[i].isEmpty()) {
                TextView sTv = new TextView(ctx);
                sTv.setText(itemSubs[i]);
                sTv.setTextSize(12f);
                sTv.setTextColor(theme.textSecondary);
                col.addView(sTv);
            }
            row.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            if (sel) {
                ImageView chk = new ImageView(ctx);
                chk.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_CHECK, theme.primaryAccent));
                row.addView(chk, new LinearLayout.LayoutParams(Math.round(18 * d), Math.round(18 * d)));
            }
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rlp.bottomMargin = Math.round(7 * d);
            HerMotion.touch(row);
            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HerMotion.hapticTick(v);
                    dlg.dismiss();
                    if (onPick != null) onPick.onPick(idx);
                }
            });
            list.addView(row, rlp);
        }
        sv.addView(list);
        int maxH = Math.round(ctx.getResources().getDisplayMetrics().heightPixels * 0.56f);
        LinearLayout.LayoutParams svLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        svLp.bottomMargin = Math.round(10 * d);
        if (itemTitles.length > 6) svLp.height = maxH;
        sheet.addView(sv, svLp);

        TextView closeBtn = makePillBtn(ctx, theme, "Закрыть", 0, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        sheet.addView(closeBtn, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        HerMotion.rise(sheet);
        present(dlg, sheet, true);
        return dlg;
    }
}
