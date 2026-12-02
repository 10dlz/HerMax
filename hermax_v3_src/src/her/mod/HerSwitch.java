package her.mod;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.View;
import android.view.animation.PathInterpolator;

/**
 * Authentic Material Design 3 pill Switch (52x32dp):
 * - Outlined track when OFF with compact neutral thumb
 * - Primary Accent filled track when ON with expanding thumb & vector checkmark
 */
public final class HerSwitch extends View {
    public interface OnCheckedChangeListener {
        void onCheckedChanged(HerSwitch sw, boolean checked);
    }

    private final Paint trackPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint borderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint thumbPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF trackRect = new RectF();
    private final float density;

    private HerTheme theme;
    private boolean checked;
    private float progress; // 0f = off, 1f = on
    private ValueAnimator animator;
    private OnCheckedChangeListener listener;

    public HerSwitch(Context ctx, HerTheme theme, boolean initial) {
        super(ctx);
        this.theme = theme;
        this.checked = initial;
        this.progress = initial ? 1f : 0f;
        this.density = ctx.getResources().getDisplayMetrics().density;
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
        if (animator != null) animator.cancel();
        if (!animate || !HerMotion.enabled(getContext())) {
            progress = target;
            invalidate();
            return;
        }
        animator = ValueAnimator.ofFloat(progress, target);
        animator.setDuration(210L);
        animator.setInterpolator(new PathInterpolator(0.22f, 1.16f, 0.36f, 1f));
        animator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator a) {
                progress = (Float) a.getAnimatedValue();
                invalidate();
            }
        });
        animator.start();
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
        if (w <= 0 || h <= 0) return;
        float pad = 1.5f * density;
        trackRect.set(pad, pad, w - pad, h - pad);
        float corner = (h - pad * 2f) * 0.5f;

        int trackOff = theme.surfaceElevated;
        int trackOn = theme.primaryAccent;
        int trackColor = lerpColor(trackOff, trackOn, progress);
        trackPaint.setStyle(Paint.Style.FILL);
        trackPaint.setColor(trackColor);
        canvas.drawRoundRect(trackRect, corner, corner, trackPaint);

        if (progress < 0.99f) {
            borderPaint.setStyle(Paint.Style.STROKE);
            borderPaint.setStrokeWidth(Math.max(1.5f, 1.8f * density));
            int bAlpha = Math.round((1f - progress) * (theme.isDark ? 120 : 150));
            borderPaint.setColor((theme.textSecondary & 0x00FFFFFF) | (bAlpha << 24));
            canvas.drawRoundRect(trackRect, corner, corner, borderPaint);
        }

        float offR = 8f * density;
        float onR = 12f * density;
        float r = offR + (onR - offR) * progress;
        float minCx = h * 0.5f;
        float maxCx = w - h * 0.5f;
        float cx = minCx + (maxCx - minCx) * progress;
        float cy = h * 0.5f;

        int thumbOff = theme.textSecondary;
        int thumbOn = theme.onPrimaryAccent;
        thumbPaint.setStyle(Paint.Style.FILL);
        thumbPaint.setColor(lerpColor(thumbOff, thumbOn, progress));
        canvas.drawCircle(cx, cy, r, thumbPaint);

        if (progress > 0.38f) {
            float k = Math.min(1f, (progress - 0.38f) / 0.62f);
            HerShapes.GlyphDrawable chk = new HerShapes.GlyphDrawable(
                    HerShapes.GlyphDrawable.ICON_CHECK, theme.primaryAccent);
            chk.setAlpha(Math.round(k * 255f));
            int cs = Math.round(r * 1.18f);
            chk.setBounds(Math.round(cx - cs * 0.5f), Math.round(cy - cs * 0.5f),
                    Math.round(cx + cs * 0.5f), Math.round(cy + cs * 0.5f));
            chk.draw(canvas);
        }
    }

    private static int lerpColor(int a, int b, float t) {
        float k = Math.max(0f, Math.min(1f, t));
        int aa = (a >>> 24) & 0xFF, ra = (a >> 16) & 0xFF, ga = (a >> 8) & 0xFF, ba = a & 0xFF;
        int ab = (b >>> 24) & 0xFF, rb = (b >> 16) & 0xFF, gb = (b >> 8) & 0xFF, bb = b & 0xFF;
        return android.graphics.Color.argb(
                Math.round(aa + (ab - aa) * k),
                Math.round(ra + (rb - ra) * k),
                Math.round(ga + (gb - ga) * k),
                Math.round(ba + (bb - ba) * k));
    }
}
