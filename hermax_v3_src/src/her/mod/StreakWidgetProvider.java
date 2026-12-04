package her.mod;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.Build;
import android.widget.RemoteViews;

import java.util.Calendar;

/**
 * HerMax 2.5 Native Android Home Screen Widget ("HerMax Огоньки"):
 * Renders a high-DPI anti-aliased Material 3 Expressive card Bitmap into RemoteViews
 * so custom typography, scalloped emblems, and palette gradients work on every launcher.
 */
public class StreakWidgetProvider extends AppWidgetProvider {

    private static volatile long lastWidgetPushMs = 0L;

    @Override
    public void onUpdate(Context context, AppWidgetManager appWidgetManager, int[] appWidgetIds) {
        if (context == null || appWidgetManager == null || appWidgetIds == null) return;
        for (int id : appWidgetIds) {
            updateSingleWidget(context, appWidgetManager, id);
        }
    }

    public static void requestUpdate(Context ctx) {
        if (ctx == null) return;
        long now = System.currentTimeMillis();
        if ((now - lastWidgetPushMs) < 12_000L) return;
        lastWidgetPushMs = now;
        try {
            Context appCtx = ctx.getApplicationContext();
            AppWidgetManager mgr = AppWidgetManager.getInstance(appCtx);
            ComponentName cn = new ComponentName(appCtx, StreakWidgetProvider.class);
            int[] ids = mgr.getAppWidgetIds(cn);
            if (ids != null && ids.length > 0) {
                for (int id : ids) {
                    updateSingleWidget(appCtx, mgr, id);
                }
            }
        } catch (Throwable ignored) {}
    }

    private static void updateSingleWidget(Context ctx, AppWidgetManager mgr, int appWidgetId) {
        try {
            int layoutId = ctx.getResources().getIdentifier("her_streak_widget", "layout", ctx.getPackageName());
            if (layoutId == 0) return;

            RemoteViews rv = new RemoteViews(ctx.getPackageName(), layoutId);
            Bitmap cardBmp = renderWidgetCard(ctx);
            rv.setImageViewBitmap(android.R.id.icon, cardBmp);

            Intent launch = ctx.getPackageManager().getLaunchIntentForPackage(ctx.getPackageName());
            if (launch != null) {
                launch.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
                int flags = PendingIntent.FLAG_UPDATE_CURRENT;
                if (Build.VERSION.SDK_INT >= 23) flags |= PendingIntent.FLAG_IMMUTABLE;
                PendingIntent pi = PendingIntent.getActivity(ctx, 2501, launch, flags);
                rv.setOnClickPendingIntent(android.R.id.icon, pi);
            }

            mgr.updateAppWidget(appWidgetId, rv);
        } catch (Throwable ignored) {}
    }

    private static Bitmap renderWidgetCard(Context ctx) {
        float d = Math.max(2f, ctx.getResources().getDisplayMetrics().density);
        int w = Math.round(316f * d);
        int h = Math.round(138f * d);
        Bitmap bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bmp);

        HerTheme theme = HerTheme.resolve(ctx);
        int activeStreaks = 0;
        int freezes = 0;
        try {
            ModStreaks.ensureLoaded(ctx);
            activeStreaks = ModStreaks.countActiveStreaks(ctx);
            freezes = ModStreaksV2.getFreezeCount(ctx);
        } catch (Throwable ignored) {}

        Calendar cal = Calendar.getInstance();
        int hoursLeft = Math.max(1, 23 - cal.get(Calendar.HOUR_OF_DAY));
        int minsLeft = Math.max(0, 59 - cal.get(Calendar.MINUTE));

        float r = 26f * d;
        float inset = 1.5f * d;
        RectF box = new RectF(inset, inset, w - inset, h - inset);

        Paint bgP = new Paint(Paint.ANTI_ALIAS_FLAG);
        int endTone = HerTheme.blend(theme.surfaceCard, theme.primaryContainer, 0.56f);
        bgP.setShader(new LinearGradient(0f, 0f, w, h, theme.surfaceCard, endTone, Shader.TileMode.CLAMP));
        c.drawRoundRect(box, r, r, bgP);

        int sv = c.save();
        Path clip = new Path();
        clip.addRoundRect(box, r, r, Path.Direction.CW);
        c.clipPath(clip);

        Paint glowP = new Paint(Paint.ANTI_ALIAS_FLAG);
        float gx = w * 0.84f, gy = h * 0.24f, gr = w * 0.45f;
        glowP.setShader(new RadialGradient(gx, gy, gr,
                (theme.flameInk & 0x00FFFFFF) | 0x2E000000, 0x00000000, Shader.TileMode.CLAMP));
        c.drawCircle(gx, gy, gr, glowP);

        Paint ringP = new Paint(Paint.ANTI_ALIAS_FLAG);
        ringP.setStyle(Paint.Style.STROKE);
        ringP.setStrokeWidth(1.2f * d);
        ringP.setColor((theme.primaryAccent & 0x00FFFFFF) | 0x1D000000);
        c.drawCircle(w * 0.88f, h * 0.82f, h * 0.36f, ringP);
        c.drawCircle(w * 0.88f, h * 0.82f, h * 0.58f, ringP);
        c.restoreToCount(sv);

        Paint rimP = new Paint(Paint.ANTI_ALIAS_FLAG);
        rimP.setStyle(Paint.Style.STROKE);
        rimP.setStrokeWidth(Math.max(2f, 1.1f * d));
        rimP.setColor(theme.strokeSubtle);
        c.drawRoundRect(box, r, r, rimP);

        // Scalloped flame emblem on left
        int embSz = Math.round(52f * d);
        int embLeft = Math.round(18f * d);
        int embTop = Math.round(20f * d);
        HerShapes.ScallopedDrawable emb = new HerShapes.ScallopedDrawable(
                theme.flameBg, theme.flameInk, HerShapes.GlyphDrawable.ICON_FIRE, 12);
        emb.setBounds(embLeft, embTop, embLeft + embSz, embTop + embSz);
        emb.draw(c);

        Paint titleP = new Paint(Paint.ANTI_ALIAS_FLAG);
        titleP.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        titleP.setColor(theme.textPrimary);
        titleP.setTextSize(19.5f * d);
        String headline = activeStreaks > 0
                ? ("Активных серий: " + activeStreaks)
                : "Огоньки 1-на-1";
        c.drawText(headline, embLeft + embSz + 14f * d, embTop + 25f * d, titleP);

        Paint subP = new Paint(Paint.ANTI_ALIAS_FLAG);
        subP.setTypeface(Typeface.create("sans-serif", Typeface.NORMAL));
        subP.setColor(theme.textSecondary);
        subP.setTextSize(12.5f * d);
        String subline = activeStreaks > 0
                ? ("До обновления дня: " + hoursLeft + " ч " + minsLeft + " м")
                : "Общайтесь 3 дня подряд для старта огонька";
        c.drawText(subline, embLeft + embSz + 14f * d, embTop + 44f * d, subP);

        // Bottom pills strip
        float pillTop = h - 42f * d;
        float pillH = 26f * d;
        drawMiniPill(c, embLeft, pillTop, pillH, d,
                "Заморозок: " + freezes, theme.primaryContainer, theme.primaryAccent);
        drawMiniPill(c, embLeft + 118f * d, pillTop, pillH, d,
                "HerMax 2.5", theme.surfaceElevated, theme.textSecondary);

        return bmp;
    }

    private static void drawMiniPill(Canvas c, float left, float top, float h, float d,
                                     String text, int bg, int fg) {
        Paint tp = new Paint(Paint.ANTI_ALIAS_FLAG);
        tp.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        tp.setTextSize(11.2f * d);
        tp.setColor(fg);
        float tw = tp.measureText(text);
        float padH = 11f * d;
        RectF r = new RectF(left, top, left + tw + padH * 2f, top + h);
        Paint bp = new Paint(Paint.ANTI_ALIAS_FLAG);
        bp.setStyle(Paint.Style.FILL);
        bp.setColor(bg);
        c.drawRoundRect(r, h * 0.5f, h * 0.5f, bp);
        Paint.FontMetrics fm = tp.getFontMetrics();
        float ty = r.centerY() - (fm.ascent + fm.descent) * 0.5f;
        c.drawText(text, left + padH, ty, tp);
    }
}
