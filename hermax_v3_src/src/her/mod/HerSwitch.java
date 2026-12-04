package her.mod;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.view.MotionEvent;
import android.view.View;

/**
 * Android 16 Material 3 Expressive Switch (52x32dp):
 * - Choreographer spring thumb travel + stadium squish on finger press
 * - Morphing vector glyph inside thumb (cross when OFF -> checkmark when ON)
 * - Zero object allocations inside onDraw()
 */
public final class HerSwitch extends View {
    public interface OnCheckedChangeListener {
        void onCheckedChanged(HerSwitch sw, boolean checked);
    }

    private final Paint trackPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint borderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint thumbPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint iconPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF trackRect = new RectF();
    private final RectF thumbRect = new RectF();
    private final Path iconPath = new Path();
    private final float density;

    private final HerMotion.Spring progressSpring;
    private final HerMotion.Spring squishSpring;

    private HerTheme theme;
    private boolean checked;
    private float progress;    // 0f = off, 1f = on
    private float squish = 0f; // 0f = rest, 1f = pressed
    private OnCheckedChangeListener listener;

    public HerSwitch(Context ctx, HerTheme theme, boolean initial) {
        super(ctx);
        this.theme = theme;
        this.checked = initial;
        this.progress = initial ? 1f : 0f;
        this.density = ctx.getResources().getDisplayMetrics().density;

        iconPaint.setStyle(Paint.Style.STROKE);
        iconPaint.setStrokeCap(Paint.Cap.ROUND);
        iconPaint.setStrokeJoin(Paint.Join.ROUND);

        HerMotion.SpringUpdateListener redraw = new HerMotion.SpringUpdateListener() {
            @Override
            public void onSpringUpdate(float value, float velocity) {
                progress = progressSpring.getValue();
                squish = squishSpring.getValue();
                invalidate();
            }
        };
        progressSpring = new HerMotion.Spring(progress).configure(480f, 0.64f).setPrecision(0.002f);
        squishSpring = new HerMotion.Spring(0f).configure(640f, 0.78f).setPrecision(0.003f);
        progressSpring.setListener(redraw);
        squishSpring.setListener(redraw);

        setClickable(true);
        setFocusable(true);
        setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                setChecked(!checked, true);
                if (listener != null) listener.onCheckedChanged(HerSwitch.this, checked);
            }
        });
    }

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        if (isEnabled() && HerMotion.enabled(getContext())) {
            int a = event.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN) {
                squishSpring.configure(720f, 0.82f).animateTo(1f);
            } else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
                squishSpring.configure(460f, 0.64f).animateTo(0f);
            }
        }
        return super.onTouchEvent(event);
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        progressSpring.cancel();
        squishSpring.cancel();
    }

    public void setTheme(HerTheme theme) {
        this.theme = theme;
        invalidate();
    }

    public void setOnCheckedChangeListener(OnCheckedChangeListener l) {
        this.listener = l;
    }

    public boolean isChecked() {
        return checked;
    }

    public void setChecked(boolean value, boolean animate) {
        this.checked = value;
        float target = value ? 1f : 0f;
        if (!animate || !HerMotion.enabled(getContext())) {
            progressSpring.snapTo(target);
            progress = target;
            invalidate();
            return;
        }
        progressSpring.configure(470f, 0.62f).animateTo(target);
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int w = Math.round(52f * density);
        int h = Math.round(32f * density);
        setMeasuredDimension(resolveSize(w, widthMeasureSpec), resolveSize(h, heightMeasureSpec));
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float w = getWidth();
        float h = getHeight();
        if (w <= 0 || h <= 0 || theme == null) return;
        float pad = 1.5f * density;
        trackRect.set(pad, pad, w - pad, h - pad);
        float corner = (h - pad * 2f) * 0.5f;

        float pClamped = Math.max(0f, Math.min(1f, progress));
        int trackColor = lerpColor(theme.surfaceElevated, theme.primaryAccent, pClamped);
        trackPaint.setStyle(Paint.Style.FILL);
        trackPaint.setColor(trackColor);
        canvas.drawRoundRect(trackRect, corner, corner, trackPaint);

        if (pClamped < 0.99f) {
            borderPaint.setStyle(Paint.Style.STROKE);
            borderPaint.setStrokeWidth(Math.max(1.5f, 1.65f * density));
            int bAlpha = Math.round((1f - pClamped) * (theme.isDark ? 128 : 156));
            borderPaint.setColor((theme.textSecondary & 0x00FFFFFF) | (bAlpha << 24));
            canvas.drawRoundRect(trackRect, corner, corner, borderPaint);
        }

        float sq = Math.max(0f, Math.min(1.2f, squish));
        float baseR = (8.8f + (12.0f - 8.8f) * pClamped) * density;
        float halfW = baseR + (3.2f * density) * sq;
        float halfH = Math.max(6.5f * density, baseR - (0.7f * density) * sq);

        float minCx = h * 0.5f;
        float maxCx = w - h * 0.5f;
        float cx = minCx + (maxCx - minCx) * progress;
        cx = Math.max(pad + halfW + 1.5f * density, Math.min(w - pad - halfW - 1.5f * density, cx));
        float cy = h * 0.5f;

        thumbPaint.setStyle(Paint.Style.FILL);
        thumbPaint.setColor(lerpColor(theme.textSecondary, theme.onPrimaryAccent, pClamped));
        thumbRect.set(cx - halfW, cy - halfH, cx + halfW, cy + halfH);
        canvas.drawRoundRect(thumbRect, halfH, halfH, thumbPaint);

        iconPaint.setStrokeWidth(Math.max(1.7f, 1.85f * density));
        if (pClamped > 0.40f) {
            float k = Math.min(1f, (pClamped - 0.40f) / 0.60f);
            iconPaint.setColor(withAlpha(theme.primaryAccent, Math.round(k * 255f)));
            float u = 4.6f * density * (0.72f + 0.28f * k);
            iconPath.reset();
            iconPath.moveTo(cx - u * 0.88f, cy + u * 0.06f);
            iconPath.lineTo(cx - u * 0.20f, cy + u * 0.72f);
            iconPath.lineTo(cx + u * 0.96f, cy - u * 0.64f);
            canvas.drawPath(iconPath, iconPaint);
        } else if (pClamped < 0.34f) {
            float k = Math.min(1f, (0.34f - pClamped) / 0.34f);
            int crossBase = theme.isDark ? theme.bgCanvas : 0xFFFFFFFF;
            iconPaint.setColor(withAlpha(crossBase, Math.round(k * 225f)));
            float u = 2.7f * density * (0.75f + 0.25f * k);
            canvas.drawLine(cx - u, cy - u, cx + u, cy + u, iconPaint);
            canvas.drawLine(cx + u, cy - u, cx - u, cy + u, iconPaint);
        }
    }

    private static int withAlpha(int c, int a) {
        int clamped = Math.max(0, Math.min(255, a));
        return (c & 0x00FFFFFF) | (clamped << 24);
    }

    private static int lerpColor(int a, int b, float t) {
        float k = Math.max(0f, Math.min(1f, t));
        int aa = (a >>> 24) & 0xFF, ra = (a >> 16) & 0xFF, ga = (a >> 8) & 0xFF, ba = a & 0xFF;
        int ab = (b >>> 24) & 0xFF, rb = (b >> 16) & 0xFF, gb = (b >> 8) & 0xFF, bb = b & 0xFF;
        return Color.argb(
                Math.round(aa + (ab - aa) * k),
                Math.round(ra + (rb - ra) * k),
                Math.round(ga + (gb - ga) * k),
                Math.round(ba + (bb - ba) * k));
    }
}
