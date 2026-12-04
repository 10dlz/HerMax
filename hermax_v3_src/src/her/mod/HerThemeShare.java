package her.mod;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.net.Uri;
import android.util.Base64;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONObject;

import java.nio.charset.StandardCharsets;

/**
 * HerMax 2.5 1-Tap Style & Theme Sharing ("hermax://theme?d=<base64url>"):
 * Packs palette, dark/AMOLED mode, custom seed, dock style, avatar frame, Bubble Studio settings,
 * and font preset into a compact shareable link with an interactive live preview sheet on open.
 */
public final class HerThemeShare {

    private HerThemeShare() {}

    public static String exportCurrentStyleLink(Context ctx) {
        ctx = ModPrefs.ctx(ctx);
        try {
            JSONObject o = new JSONObject();
            o.put("tm", HerTheme.getThemePreset(ctx));
            o.put("dk", HerTheme.resolveIsDark(ctx));
            o.put("am", HerTheme.isAmoled(ctx));
            int seed = HerTheme.getCustomSeed(ctx);
            o.put("hx", String.format("#%06X", seed & 0xFFFFFF));
            o.put("bs", ModPrefs.getBarStyle(ctx));
            o.put("fs", ModPrefs.getFrameStyle(ctx));
            o.put("br", ModPrefs.getInt(ctx, "bubble_radius_dp", 18));
            o.put("by", ModPrefs.getInt(ctx, "bubble_style", 0));
            o.put("bt", ModPrefs.getBool(ctx, "bubble_tails", true));
            o.put("fp", ModPrefs.getFontPreset(ctx));
            o.put("li", ModPrefs.getBool(ctx, "chat_liquid_input", true));
            byte[] bytes = o.toString().getBytes(StandardCharsets.UTF_8);
            String b64 = Base64.encodeToString(bytes, Base64.URL_SAFE | Base64.NO_WRAP | Base64.NO_PADDING);
            return "hermax://theme?d=" + b64;
        } catch (Throwable t) {
            return "hermax://theme?d=";
        }
    }

    public static JSONObject decodeThemeToken(String rawInput) {
        if (rawInput == null || rawInput.trim().isEmpty()) return null;
        try {
            String s = rawInput.trim();
            if (s.startsWith("hermax://") || s.startsWith("http://") || s.startsWith("https://")) {
                Uri u = Uri.parse(s);
                String q = u.getQueryParameter("d");
                if (q != null && !q.isEmpty()) s = q;
            } else if (s.contains("theme?d=")) {
                int idx = s.indexOf("theme?d=") + "theme?d=".length();
                s = s.substring(idx);
                int sp = s.indexOf(' ');
                if (sp > 0) s = s.substring(0, sp);
            }
            byte[] bytes = Base64.decode(s, Base64.URL_SAFE | Base64.NO_WRAP | Base64.NO_PADDING);
            return new JSONObject(new String(bytes, StandardCharsets.UTF_8));
        } catch (Throwable t) {
            return null;
        }
    }

    public static void applyDecodedStyle(Context ctx, JSONObject o) {
        if (ctx == null || o == null) return;
        ctx = ModPrefs.ctx(ctx);
        String tm = HerTheme.normalizePresetId(o.optString("tm", "violet"));
        boolean dk = o.optBoolean("dk", true);
        boolean am = o.optBoolean("am", false);
        String hx = o.optString("hx", "#6750A4");
        try {
            int parsed = Color.parseColor(hx);
            ModPrefs.putInt(ctx, "custom_accent_color", parsed);
            ModPrefs.putInt(ctx, "monet_seed", parsed);
        } catch (Throwable ignored) {}

        ModPrefs.putStr(ctx, "theme_polarity", am ? "amoled" : (dk ? "dark" : "light"));
        ModPrefs.putStr(ctx, "theme_mode", tm);
        if (o.has("bs")) ModPrefs.putInt(ctx, "bar_style", o.optInt("bs", 2));
        if (o.has("fs")) {
            int fs = o.optInt("fs", 0);
            ModPrefs.putInt(ctx, "frame_style", fs);
            if (fs > 0) ModPrefs.putBool(ctx, "frames_enabled", true);
            ModFrames.invalidateCache();
        }
        if (o.has("br")) ModPrefs.putInt(ctx, "bubble_radius_dp", o.optInt("br", 18));
        if (o.has("by")) ModPrefs.putInt(ctx, "bubble_style", o.optInt("by", 0));
        if (o.has("bt")) ModPrefs.putBool(ctx, "bubble_tails", o.optBoolean("bt", true));
        if (o.has("fp")) {
            ModPrefs.putInt(ctx, "font_preset", o.optInt("fp", 0));
            ModFonts.invalidateCache();
        }
        if (o.has("li")) ModPrefs.putBool(ctx, "chat_liquid_input", o.optBoolean("li", true));

        ModPrefs.bumpConfigVersion();
        ModTheme.invalidateThemeCache();
        ModTheme.notifyAppThemeRefresh(ctx);
        ModCore.markNeedsRecreate();
    }

    public static void showShareSheet(final Activity act) {
        if (act == null || act.isFinishing()) return;
        final HerTheme theme = HerTheme.resolve(act);
        final float d = act.getResources().getDisplayMetrics().density;
        final String link = exportCurrentStyleLink(act);

        LinearLayout body = new LinearLayout(act);
        body.setOrientation(LinearLayout.VERTICAL);

        TextView codeBox = new TextView(act);
        codeBox.setText(link);
        codeBox.setTextColor(theme.primaryAccent);
        codeBox.setTextSize(12.5f);
        codeBox.setTypeface(Typeface.MONOSPACE);
        codeBox.setMaxLines(3);
        codeBox.setPadding(Math.round(14 * d), Math.round(12 * d), Math.round(14 * d), Math.round(12 * d));
        codeBox.setBackground(HerShapes.squircleCard(theme.surfaceElevated, theme.strokeSubtle, Math.max(2, Math.round(d)), 16f * d));
        body.addView(codeBox);

        HerSheet.showBottomSheet(act, theme, "Поделиться своим стилем",
                "Ссылка содержит палитру, режим Liquid Glass, настройки пузырей, рамку и шрифт. Собеседник в HerMax сможет применить их в один тап.",
                body,
                "Отправить", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        try {
                            Intent send = new Intent(Intent.ACTION_SEND);
                            send.setType("text/plain");
                            send.putExtra(Intent.EXTRA_TEXT, "Мой стиль HerMax 2.5:\n" + link);
                            act.startActivity(Intent.createChooser(send, "Поделиться темой HerMax"));
                        } catch (Throwable ignored) {}
                    }
                },
                "Скопировать", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        ModCore.copyToClipboard(act, "HerMax Theme", link, "Ссылка на тему скопирована");
                    }
                });
    }

    public static void showImportThemeSheet(final Activity act, String rawLinkOrToken, final Runnable onDismiss) {
        if (act == null || act.isFinishing()) return;
        final JSONObject data = decodeThemeToken(rawLinkOrToken);
        if (data == null) {
            Toast.makeText(act, "Не удалось распознать ссылку темы", Toast.LENGTH_SHORT).show();
            if (onDismiss != null) onDismiss.run();
            return;
        }

        final HerTheme uiTheme = HerTheme.resolve(act);
        String tm = data.optString("tm", "violet");
        boolean dk = data.optBoolean("dk", true);
        boolean am = data.optBoolean("am", false);
        String hx = data.optString("hx", "#6750A4");
        int seedColor = 0xFF6750A4;
        try { seedColor = Color.parseColor(hx); } catch (Throwable ignored) {}
        final HerTheme previewTheme = HerTheme.bySpec(tm, dk, am, seedColor);

        final float d = act.getResources().getDisplayMetrics().density;
        int hairline = Math.max(2, Math.round(d));

        final android.app.Dialog dlg = HerSheet.createDialog(act, true);
        if (onDismiss != null) {
            dlg.setOnDismissListener(new android.content.DialogInterface.OnDismissListener() {
                @Override
                public void onDismiss(android.content.DialogInterface dialog) {
                    onDismiss.run();
                }
            });
        }

        LinearLayout sheet = HerSheet.makeSheetSurface(act, uiTheme, true);
        HerSheet.addHeader(sheet, uiTheme, "Превью стиля HerMax",
                previewTheme.name + (dk ? (am ? "" : " · Тёмная") : " · Светлая")
                        + " · Пузыри: " + ModGlass.bubbleStyleName(data.optInt("by", 0)));

        LinearLayout stage = new LinearLayout(act);
        stage.setOrientation(LinearLayout.VERTICAL);
        stage.setPadding(Math.round(16 * d), Math.round(14 * d), Math.round(16 * d), Math.round(14 * d));
        stage.setBackground(HerShapes.squircleCard(previewTheme.bgCanvas, previewTheme.strokeSubtle, hairline, 22f * d));

        float radPx = Math.max(8, Math.min(26, data.optInt("br", 18))) * d;

        TextView inBubble = new TextView(act);
        inBubble.setText("Смотри, какую тему собрал в HerMax");
        inBubble.setTextColor(previewTheme.textPrimary);
        inBubble.setTextSize(13.5f);
        inBubble.setPadding(Math.round(13 * d), Math.round(9 * d), Math.round(13 * d), Math.round(9 * d));
        inBubble.setBackground(HerShapes.squircleCard(previewTheme.surfaceCard, previewTheme.strokeSubtle, hairline, radPx));
        LinearLayout.LayoutParams inLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        inLp.gravity = Gravity.START;
        inLp.bottomMargin = Math.round(8 * d);
        stage.addView(inBubble, inLp);

        TextView outBubble = new TextView(act);
        outBubble.setText("Выглядит чисто — применяю в 1 тап");
        outBubble.setTextColor(previewTheme.onPrimaryAccent);
        outBubble.setTextSize(13.5f);
        outBubble.setPadding(Math.round(13 * d), Math.round(9 * d), Math.round(13 * d), Math.round(9 * d));
        outBubble.setBackground(HerShapes.gradientCard(
                previewTheme.primaryAccent,
                HerTheme.blend(previewTheme.primaryAccent, previewTheme.primaryContainer, 0.28f),
                0, 0, radPx));
        LinearLayout.LayoutParams outLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        outLp.gravity = Gravity.END;
        stage.addView(outBubble, outLp);

        LinearLayout.LayoutParams stLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        stLp.bottomMargin = Math.round(16 * d);
        sheet.addView(stage, stLp);

        LinearLayout btns = new LinearLayout(act);
        btns.setOrientation(LinearLayout.HORIZONTAL);
        TextView cancel = HerSheet.makePillBtn(act, uiTheme, "Отмена", 0, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        TextView apply = HerSheet.makePillBtn(act, uiTheme, "Применить стиль", 1, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                applyDecodedStyle(act, data);
                Toast.makeText(act, "Стиль применён!", Toast.LENGTH_SHORT).show();
                dlg.dismiss();
                if (act instanceof SettingsActivity) {
                    act.recreate();
                }
            }
        });
        LinearLayout.LayoutParams b1 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        b1.rightMargin = Math.round(8 * d);
        btns.addView(cancel, b1);
        btns.addView(apply, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        sheet.addView(btns);

        HerMotion.rise(sheet);
        HerSheet.present(dlg, sheet, true);
    }
}
