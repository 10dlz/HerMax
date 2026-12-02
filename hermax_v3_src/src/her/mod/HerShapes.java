package her.mod;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.shapes.OvalShape;

/**
 * Pure Material You 3 & Flat Geometric vector graphics toolkit for HerMax.
 * Eliminates all emojis and broken PUA glyphs across the entire client.
 */
public final class HerShapes {
    private HerShapes() {}

    public static int dp(Context ctx, float dp) {
        if (ctx == null) return Math.round(dp * 2.75f);
        return Math.round(dp * ctx.getResources().getDisplayMetrics().density);
    }

    public static float dpf(Context ctx, float dp) {
        if (ctx == null) return dp * 2.75f;
        return dp * ctx.getResources().getDisplayMetrics().density;
    }

    public static GradientDrawable squircleCard(int fillColor, int strokeColor, float radiusPx) {
        GradientDrawable d = new GradientDrawable();
        d.setShape(GradientDrawable.RECTANGLE);
        d.setColor(fillColor);
        d.setCornerRadius(radiusPx);
        if (strokeColor != 0) {
            d.setStroke(2, strokeColor);
        }
        return d;
    }

    public static GradientDrawable topRoundedSheet(int fillColor, float radiusPx) {
        GradientDrawable d = new GradientDrawable();
        d.setShape(GradientDrawable.RECTANGLE);
        d.setColor(fillColor);
        d.setCornerRadii(new float[]{radiusPx, radiusPx, radiusPx, radiusPx, 0f, 0f, 0f, 0f});
        return d;
    }

    public static GradientDrawable oval(int fillColor, int strokeColor, int strokePx) {
        GradientDrawable d = new GradientDrawable();
        d.setShape(GradientDrawable.OVAL);
        d.setColor(fillColor);
        if (strokeColor != 0 && strokePx > 0) {
            d.setStroke(strokePx, strokeColor);
        }
        return d;
    }

    public static Drawable rippleSquircle(int baseColor, int rippleHighlight, int strokeColor, float radiusPx) {
        GradientDrawable content = squircleCard(baseColor, strokeColor, radiusPx);
        GradientDrawable mask = squircleCard(0xFFFFFFFF, 0, radiusPx);
        int ripple = (rippleHighlight & 0x00FFFFFF) | 0x36000000;
        return new RippleDrawable(ColorStateList.valueOf(ripple), content, mask);
    }

    public static Drawable rippleOval(int baseColor, int rippleHighlight) {
        GradientDrawable content = oval(baseColor, 0, 0);
        ShapeDrawable mask = new ShapeDrawable(new OvalShape());
        int ripple = (rippleHighlight & 0x00FFFFFF) | 0x36000000;
        return new RippleDrawable(ColorStateList.valueOf(ripple), content, mask);
    }

    /** Soft pastel rounded-oval / squircle emblem container used in Pixel category rows. */
    public static final class SoftEmblemDrawable extends Drawable {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint ringPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF box = new RectF();
        private final boolean ovalShape;
        private final int strokeColor;

        public SoftEmblemDrawable(int fillColor, int strokeColor, boolean ovalShape) {
            this.ovalShape = ovalShape;
            this.strokeColor = strokeColor;
            paint.setColor(fillColor);
            paint.setStyle(Paint.Style.FILL);
            ringPaint.setColor(strokeColor);
            ringPaint.setStyle(Paint.Style.STROKE);
            ringPaint.setStrokeWidth(2f);
        }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            if (b.width() <= 0 || b.height() <= 0) return;
            box.set(b.left + 1.5f, b.top + 1.5f, b.right - 1.5f, b.bottom - 1.5f);
            if (ovalShape) {
                canvas.drawOval(box, paint);
                if (strokeColor != 0) canvas.drawOval(box, ringPaint);
            } else {
                float r = Math.min(box.width(), box.height()) * 0.34f;
                canvas.drawRoundRect(box, r, r, paint);
                if (strokeColor != 0) canvas.drawRoundRect(box, r, r, ringPaint);
            }
        }

        @Override public void setAlpha(int alpha) { paint.setAlpha(alpha); ringPaint.setAlpha(alpha); }
        @Override public void setColorFilter(ColorFilter cf) { paint.setColorFilter(cf); ringPaint.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    /** Scalloped Material You geometric cookie/flower backdrop (12 lobes) for Hero / Music pills. */
    public static final class ScallopedDrawable extends Drawable {
        private final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final int fgColor;
        private final int glyphType;
        private final int lobes;

        public ScallopedDrawable(int bgColor, int fgColor, int glyphType, int lobes) {
            fillPaint.setColor(bgColor);
            fillPaint.setStyle(Paint.Style.FILL);
            this.fgColor = fgColor;
            this.glyphType = glyphType;
            this.lobes = Math.max(6, lobes);
        }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            float s = Math.min(b.width(), b.height());
            if (s <= 0) return;
            float cx = b.exactCenterX();
            float cy = b.exactCenterY();
            float outerR = s * 0.48f;
            float amp = outerR * 0.085f;
            float baseR = outerR - amp;

            Path sc = new Path();
            int steps = lobes * 10;
            for (int i = 0; i <= steps; i++) {
                double th = (Math.PI * 2.0 * i) / steps;
                float r = baseR + amp * (float) Math.cos(th * lobes);
                float x = cx + r * (float) Math.cos(th);
                float y = cy + r * (float) Math.sin(th);
                if (i == 0) sc.moveTo(x, y);
                else sc.lineTo(x, y);
            }
            sc.close();
            canvas.drawPath(sc, fillPaint);

            if (glyphType >= 0) {
                GlyphDrawable g = new GlyphDrawable(glyphType, fgColor);
                int pad = Math.round(s * 0.24f);
                g.setBounds(b.left + pad, b.top + pad, b.right - pad, b.bottom - pad);
                g.draw(canvas);
            }
        }

        @Override public void setAlpha(int alpha) { fillPaint.setAlpha(alpha); }
        @Override public void setColorFilter(ColorFilter cf) { fillPaint.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    /** Crisp geometric stroke vector icons replacing all emojis/PUA symbols. */
    public static final class GlyphDrawable extends Drawable {
        public static final int ICON_BACK = 0;
        public static final int ICON_CHEVRON = 1;
        public static final int ICON_CLOSE = 2;
        public static final int ICON_CHECK = 3;
        public static final int ICON_PLUS = 4;
        public static final int ICON_COG = 5;
        public static final int ICON_DOWNLOAD = 6;
        public static final int ICON_SHIELD = 7;
        public static final int ICON_GLOBE = 8;
        public static final int ICON_SEARCH = 9;
        public static final int ICON_FIRE = 10;
        public static final int ICON_PALETTE = 11;
        public static final int ICON_EDIT = 12;
        public static final int ICON_HISTORY = 13;
        public static final int ICON_BOLT = 14;
        public static final int ICON_MUSIC = 15;
        public static final int ICON_PAUSE = 16;
        public static final int ICON_EYE = 17;
        public static final int ICON_BADGE = 18;
        public static final int ICON_TUNE = 19;
        public static final int ICON_PLAY = 20;
        public static final int ICON_DOCK = 21;
        public static final int ICON_CLOUD = 22;
        public static final int ICON_CODE = 23;
        public static final int ICON_BOOK = 24;
        public static final int ICON_INFO = 25;
        public static final int ICON_BRIGHTNESS = 26;
        public static final int ICON_VOLUME = 27;
        public static final int ICON_TAG = 28;
        public static final int ICON_LAYERS = 29;
        public static final int ICON_TRASH = 30;
        public static final int ICON_UP = 31;
        public static final int ICON_DOWN = 32;
        public static final int ICON_REFRESH = 33;
        public static final int ICON_SPARK = 34;
        public static final int ICON_HEART = 35;
        public static final int ICON_PHONE = 36;
        public static final int ICON_COPY = 37;

        private final int type;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private float angleDeg = 0f;

        public GlyphDrawable(int type, int color) {
            this.type = type;
            p.setColor(color);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeCap(Paint.Cap.ROUND);
            p.setStrokeJoin(Paint.Join.ROUND);
        }

        public void setColor(int color) {
            p.setColor(color);
            invalidateSelf();
        }

        public void setRotationDeg(float deg) {
            angleDeg = deg;
            invalidateSelf();
        }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            float s = Math.min(b.width(), b.height());
            if (s <= 0) return;
            float cx = b.exactCenterX();
            float cy = b.exactCenterY();
            p.setStrokeWidth(Math.max(2f, s * 0.09f));
            canvas.save();
            if (angleDeg != 0f) canvas.rotate(angleDeg, cx, cy);
            float u = s * 0.36f;

            switch (type) {
                case ICON_BACK: {
                    Path path = new Path();
                    path.moveTo(cx + u * 0.6f, cy);
                    path.lineTo(cx - u * 0.6f, cy);
                    path.moveTo(cx - u * 0.1f, cy - u * 0.52f);
                    path.lineTo(cx - u * 0.64f, cy);
                    path.lineTo(cx - u * 0.1f, cy + u * 0.52f);
                    canvas.drawPath(path, p);
                    break;
                }
                case ICON_CHEVRON: {
                    Path path = new Path();
                    path.moveTo(cx - u * 0.25f, cy - u * 0.52f);
                    path.lineTo(cx + u * 0.32f, cy);
                    path.lineTo(cx - u * 0.25f, cy + u * 0.52f);
                    canvas.drawPath(path, p);
                    break;
                }
                case ICON_CLOSE: {
                    canvas.drawLine(cx - u * 0.55f, cy - u * 0.55f, cx + u * 0.55f, cy + u * 0.55f, p);
                    canvas.drawLine(cx + u * 0.55f, cy - u * 0.55f, cx - u * 0.55f, cy + u * 0.55f, p);
                    break;
                }
                case ICON_CHECK: {
                    Path path = new Path();
                    path.moveTo(cx - u * 0.58f, cy + u * 0.04f);
                    path.lineTo(cx - u * 0.14f, cy + u * 0.48f);
                    path.lineTo(cx + u * 0.62f, cy - u * 0.42f);
                    canvas.drawPath(path, p);
                    break;
                }
                case ICON_UP: {
                    Path path = new Path();
                    path.moveTo(cx - u * 0.48f, cy + u * 0.22f);
                    path.lineTo(cx, cy - u * 0.32f);
                    path.lineTo(cx + u * 0.48f, cy + u * 0.22f);
                    canvas.drawPath(path, p);
                    break;
                }
                case ICON_DOWN: {
                    Path path = new Path();
                    path.moveTo(cx - u * 0.48f, cy - u * 0.22f);
                    path.lineTo(cx, cy + u * 0.32f);
                    path.lineTo(cx + u * 0.48f, cy - u * 0.22f);
                    canvas.drawPath(path, p);
                    break;
                }
                case ICON_PLUS: {
                    canvas.drawLine(cx - u * 0.65f, cy, cx + u * 0.65f, cy, p);
                    canvas.drawLine(cx, cy - u * 0.65f, cx, cy + u * 0.65f, p);
                    break;
                }
                case ICON_COG: {
                    canvas.drawCircle(cx, cy, u * 0.40f, p);
                    for (int i = 0; i < 6; i++) {
                        double a = i * Math.PI / 3.0;
                        canvas.drawLine(
                                (float) (cx + u * 0.60f * Math.cos(a)),
                                (float) (cy + u * 0.60f * Math.sin(a)),
                                (float) (cx + u * 0.90f * Math.cos(a)),
                                (float) (cy + u * 0.90f * Math.sin(a)), p);
                    }
                    break;
                }
                case ICON_DOWNLOAD: {
                    Path path = new Path();
                    path.moveTo(cx, cy - u * 0.7f);
                    path.lineTo(cx, cy + u * 0.35f);
                    path.moveTo(cx - u * 0.48f, cy - u * 0.1f);
                    path.lineTo(cx, cy + u * 0.42f);
                    path.lineTo(cx + u * 0.48f, cy - u * 0.1f);
                    path.moveTo(cx - u * 0.68f, cy + u * 0.72f);
                    path.lineTo(cx + u * 0.68f, cy + u * 0.72f);
                    canvas.drawPath(path, p);
                    break;
                }
                case ICON_SHIELD: {
                    Path path = new Path();
                    path.moveTo(cx, cy - u * 0.84f);
                    path.lineTo(cx + u * 0.70f, cy - u * 0.50f);
                    path.lineTo(cx + u * 0.66f, cy + u * 0.16f);
                    path.quadTo(cx + u * 0.48f, cy + u * 0.66f, cx, cy + u * 0.86f);
                    path.quadTo(cx - u * 0.48f, cy + u * 0.66f, cx - u * 0.66f, cy + u * 0.16f);
                    path.lineTo(cx - u * 0.70f, cy - u * 0.50f);
                    path.close();
                    canvas.drawPath(path, p);
                    break;
                }
                case ICON_GLOBE: {
                    canvas.drawCircle(cx, cy, u * 0.80f, p);
                    canvas.drawOval(new RectF(cx - u * 0.38f, cy - u * 0.80f, cx + u * 0.38f, cy + u * 0.80f), p);
                    canvas.drawLine(cx - u * 0.78f, cy, cx + u * 0.78f, cy, p);
                    break;
                }
                case ICON_SEARCH: {
                    canvas.drawCircle(cx - u * 0.15f, cy - u * 0.15f, u * 0.52f, p);
                    canvas.drawLine(cx + u * 0.24f, cy + u * 0.24f, cx + u * 0.76f, cy + u * 0.76f, p);
                    break;
                }
                case ICON_FIRE: {
                    Path fire = new Path();
                    fire.moveTo(cx, cy - u * 0.86f);
                    fire.cubicTo(cx + u * 0.68f, cy - u * 0.34f, cx + u * 0.82f, cy + u * 0.30f, cx + u * 0.44f, cy + u * 0.70f);
                    fire.quadTo(cx, cy + u * 0.94f, cx - u * 0.44f, cy + u * 0.70f);
                    fire.cubicTo(cx - u * 0.82f, cy + u * 0.30f, cx - u * 0.48f, cy - u * 0.20f, cx, cy - u * 0.86f);
                    canvas.drawPath(fire, p);
                    break;
                }
                case ICON_PALETTE: {
                    canvas.drawCircle(cx, cy, u * 0.80f, p);
                    canvas.drawCircle(cx - u * 0.32f, cy - u * 0.24f, u * 0.10f, p);
                    canvas.drawCircle(cx + u * 0.28f, cy - u * 0.28f, u * 0.10f, p);
                    canvas.drawCircle(cx - u * 0.20f, cy + u * 0.30f, u * 0.10f, p);
                    canvas.drawCircle(cx + u * 0.30f, cy + u * 0.24f, u * 0.10f, p);
                    break;
                }
                case ICON_EDIT: {
                    Path pen = new Path();
                    pen.moveTo(cx - u * 0.66f, cy + u * 0.66f);
                    pen.lineTo(cx - u * 0.54f, cy + u * 0.20f);
                    pen.lineTo(cx + u * 0.34f, cy - u * 0.70f);
                    pen.lineTo(cx + u * 0.70f, cy - u * 0.34f);
                    pen.lineTo(cx - u * 0.20f, cy + u * 0.54f);
                    pen.close();
                    canvas.drawPath(pen, p);
                    break;
                }
                case ICON_HISTORY: {
                    canvas.drawArc(new RectF(cx - u * 0.74f, cy - u * 0.74f, cx + u * 0.74f, cy + u * 0.74f), -60, 290, false, p);
                    canvas.drawLine(cx, cy, cx, cy - u * 0.42f, p);
                    canvas.drawLine(cx, cy, cx + u * 0.34f, cy + u * 0.16f, p);
                    break;
                }
                case ICON_BOLT: {
                    Path bolt = new Path();
                    bolt.moveTo(cx + u * 0.14f, cy - u * 0.82f);
                    bolt.lineTo(cx - u * 0.50f, cy + u * 0.08f);
                    bolt.lineTo(cx + u * 0.05f, cy + u * 0.08f);
                    bolt.lineTo(cx - u * 0.14f, cy + u * 0.82f);
                    bolt.lineTo(cx + u * 0.50f, cy - u * 0.08f);
                    bolt.lineTo(cx - u * 0.05f, cy - u * 0.08f);
                    bolt.close();
                    canvas.drawPath(bolt, p);
                    break;
                }
                case ICON_MUSIC: {
                    canvas.drawCircle(cx - u * 0.34f, cy + u * 0.44f, u * 0.25f, p);
                    Path m = new Path();
                    m.moveTo(cx - u * 0.09f, cy + u * 0.40f);
                    m.lineTo(cx - u * 0.09f, cy - u * 0.68f);
                    m.lineTo(cx + u * 0.56f, cy - u * 0.40f);
                    canvas.drawPath(m, p);
                    break;
                }
                case ICON_PAUSE: {
                    canvas.drawLine(cx - u * 0.32f, cy - u * 0.56f, cx - u * 0.32f, cy + u * 0.56f, p);
                    canvas.drawLine(cx + u * 0.32f, cy - u * 0.56f, cx + u * 0.32f, cy + u * 0.56f, p);
                    break;
                }
                case ICON_EYE: {
                    Path eye = new Path();
                    eye.moveTo(cx - u * 0.84f, cy);
                    eye.quadTo(cx, cy - u * 0.70f, cx + u * 0.84f, cy);
                    eye.quadTo(cx, cy + u * 0.70f, cx - u * 0.84f, cy);
                    canvas.drawPath(eye, p);
                    canvas.drawCircle(cx, cy, u * 0.24f, p);
                    break;
                }
                case ICON_BADGE: {
                    Path medal = new Path();
                    for (int i = 0; i < 6; i++) {
                        double a = -Math.PI / 2.0 + i * Math.PI / 3.0;
                        float px = (float) (cx + u * 0.82f * Math.cos(a));
                        float py = (float) (cy + u * 0.82f * Math.sin(a));
                        if (i == 0) medal.moveTo(px, py);
                        else medal.lineTo(px, py);
                    }
                    medal.close();
                    canvas.drawPath(medal, p);
                    canvas.drawCircle(cx, cy, u * 0.26f, p);
                    break;
                }
                case ICON_TUNE: {
                    float[] ys = new float[]{cy - u * 0.50f, cy, cy + u * 0.50f};
                    float[] ks = new float[]{cx - u * 0.28f, cx + u * 0.32f, cx - u * 0.10f};
                    for (int i = 0; i < 3; i++) {
                        canvas.drawLine(cx - u * 0.75f, ys[i], cx + u * 0.75f, ys[i], p);
                        canvas.drawCircle(ks[i], ys[i], u * 0.16f, p);
                    }
                    break;
                }
                case ICON_PLAY: {
                    Path tri = new Path();
                    tri.moveTo(cx - u * 0.42f, cy - u * 0.62f);
                    tri.lineTo(cx + u * 0.62f, cy);
                    tri.lineTo(cx - u * 0.42f, cy + u * 0.62f);
                    tri.close();
                    canvas.drawPath(tri, p);
                    break;
                }
                case ICON_DOCK: {
                    RectF frame = new RectF(cx - u * 0.78f, cy - u * 0.68f, cx + u * 0.78f, cy + u * 0.68f);
                    canvas.drawRoundRect(frame, u * 0.24f, u * 0.24f, p);
                    RectF pill = new RectF(cx - u * 0.48f, cy + u * 0.22f, cx + u * 0.48f, cy + u * 0.44f);
                    canvas.drawRoundRect(pill, u * 0.11f, u * 0.11f, p);
                    break;
                }
                case ICON_CLOUD: {
                    Path cl = new Path();
                    cl.moveTo(cx - u * 0.55f, cy + u * 0.38f);
                    cl.lineTo(cx + u * 0.52f, cy + u * 0.38f);
                    cl.cubicTo(cx + u * 0.84f, cy + u * 0.38f, cx + u * 0.86f, cy - u * 0.12f, cx + u * 0.46f, cy - u * 0.18f);
                    cl.cubicTo(cx + u * 0.38f, cy - u * 0.68f, cx - u * 0.28f, cy - u * 0.68f, cx - u * 0.38f, cy - u * 0.18f);
                    cl.cubicTo(cx - u * 0.84f, cy - u * 0.14f, cx - u * 0.86f, cy + u * 0.38f, cx - u * 0.55f, cy + u * 0.38f);
                    canvas.drawPath(cl, p);
                    break;
                }
                case ICON_CODE: {
                    Path left = new Path();
                    left.moveTo(cx - u * 0.32f, cy - u * 0.42f);
                    left.lineTo(cx - u * 0.74f, cy);
                    left.lineTo(cx - u * 0.32f, cy + u * 0.42f);
                    canvas.drawPath(left, p);
                    Path right = new Path();
                    right.moveTo(cx + u * 0.32f, cy - u * 0.42f);
                    right.lineTo(cx + u * 0.74f, cy);
                    right.lineTo(cx + u * 0.32f, cy + u * 0.42f);
                    canvas.drawPath(right, p);
                    canvas.drawLine(cx - u * 0.14f, cy + u * 0.52f, cx + u * 0.14f, cy - u * 0.52f, p);
                    break;
                }
                case ICON_BOOK: {
                    RectF pg = new RectF(cx - u * 0.66f, cy - u * 0.72f, cx + u * 0.66f, cy + u * 0.72f);
                    canvas.drawRoundRect(pg, u * 0.18f, u * 0.18f, p);
                    canvas.drawLine(cx - u * 0.32f, cy - u * 0.24f, cx + u * 0.32f, cy - u * 0.24f, p);
                    canvas.drawLine(cx - u * 0.32f, cy + u * 0.18f, cx + u * 0.18f, cy + u * 0.18f, p);
                    break;
                }
                case ICON_INFO: {
                    canvas.drawCircle(cx, cy, u * 0.78f, p);
                    canvas.drawLine(cx, cy - u * 0.10f, cx, cy + u * 0.38f, p);
                    canvas.drawPoint(cx, cy - u * 0.36f, p);
                    break;
                }
                case ICON_BRIGHTNESS: {
                    canvas.drawCircle(cx, cy, u * 0.38f, p);
                    for (int i = 0; i < 8; i++) {
                        double a = i * Math.PI / 4.0;
                        canvas.drawLine(
                                (float) (cx + u * 0.58f * Math.cos(a)),
                                (float) (cy + u * 0.58f * Math.sin(a)),
                                (float) (cx + u * 0.84f * Math.cos(a)),
                                (float) (cy + u * 0.84f * Math.sin(a)), p);
                    }
                    break;
                }
                case ICON_VOLUME: {
                    Path sp = new Path();
                    sp.moveTo(cx - u * 0.68f, cy - u * 0.26f);
                    sp.lineTo(cx - u * 0.32f, cy - u * 0.26f);
                    sp.lineTo(cx + u * 0.14f, cy - u * 0.64f);
                    sp.lineTo(cx + u * 0.14f, cy + u * 0.64f);
                    sp.lineTo(cx - u * 0.32f, cy + u * 0.26f);
                    sp.lineTo(cx - u * 0.68f, cy + u * 0.26f);
                    sp.close();
                    canvas.drawPath(sp, p);
                    canvas.drawArc(new RectF(cx + u * 0.22f, cy - u * 0.36f, cx + u * 0.64f, cy + u * 0.36f), -50, 100, false, p);
                    canvas.drawArc(new RectF(cx + u * 0.32f, cy - u * 0.58f, cx + u * 0.86f, cy + u * 0.58f), -55, 110, false, p);
                    break;
                }
                case ICON_TAG: {
                    Path tag = new Path();
                    tag.moveTo(cx - u * 0.72f, cy - u * 0.18f);
                    tag.lineTo(cx + u * 0.12f, cy - u * 0.74f);
                    tag.lineTo(cx + u * 0.72f, cy - u * 0.74f);
                    tag.lineTo(cx + u * 0.72f, cy - u * 0.14f);
                    tag.lineTo(cx - u * 0.12f, cy + u * 0.74f);
                    tag.close();
                    canvas.drawPath(tag, p);
                    canvas.drawCircle(cx + u * 0.36f, cy - u * 0.38f, u * 0.10f, p);
                    break;
                }
                case ICON_LAYERS: {
                    Path top = new Path();
                    top.moveTo(cx, cy - u * 0.68f);
                    top.lineTo(cx + u * 0.76f, cy - u * 0.22f);
                    top.lineTo(cx, cy + u * 0.24f);
                    top.lineTo(cx - u * 0.76f, cy - u * 0.22f);
                    top.close();
                    canvas.drawPath(top, p);
                    Path mid = new Path();
                    mid.moveTo(cx - u * 0.76f, cy + u * 0.18f);
                    mid.lineTo(cx, cy + u * 0.64f);
                    mid.lineTo(cx + u * 0.76f, cy + u * 0.18f);
                    canvas.drawPath(mid, p);
                    break;
                }
                case ICON_TRASH: {
                    canvas.drawLine(cx - u * 0.66f, cy - u * 0.44f, cx + u * 0.66f, cy - u * 0.44f, p);
                    canvas.drawLine(cx - u * 0.22f, cy - u * 0.68f, cx + u * 0.22f, cy - u * 0.68f, p);
                    RectF bin = new RectF(cx - u * 0.48f, cy - u * 0.36f, cx + u * 0.48f, cy + u * 0.68f);
                    canvas.drawRoundRect(bin, u * 0.14f, u * 0.14f, p);
                    break;
                }
                case ICON_REFRESH: {
                    canvas.drawArc(new RectF(cx - u * 0.68f, cy - u * 0.68f, cx + u * 0.68f, cy + u * 0.68f), -45, 270, false, p);
                    Path arr = new Path();
                    arr.moveTo(cx + u * 0.26f, cy - u * 0.76f);
                    arr.lineTo(cx + u * 0.62f, cy - u * 0.44f);
                    arr.lineTo(cx + u * 0.18f, cy - u * 0.32f);
                    canvas.drawPath(arr, p);
                    break;
                }
                case ICON_SPARK: {
                    Path path = new Path();
                    path.moveTo(cx, cy - u * 0.85f);
                    path.lineTo(cx + u * 0.25f, cy - u * 0.25f);
                    path.lineTo(cx + u * 0.85f, cy);
                    path.lineTo(cx + u * 0.25f, cy + u * 0.25f);
                    path.lineTo(cx, cy + u * 0.85f);
                    path.lineTo(cx - u * 0.25f, cy + u * 0.25f);
                    path.lineTo(cx - u * 0.85f, cy);
                    path.lineTo(cx - u * 0.25f, cy - u * 0.25f);
                    path.close();
                    canvas.drawPath(path, p);
                    break;
                }
                case ICON_HEART: {
                    Path path = new Path();
                    path.moveTo(cx, cy + u * 0.72f);
                    path.cubicTo(cx - u * 1.0f, cy + u * 0.1f, cx - u * 0.85f, cy - u * 0.85f, cx, cy - u * 0.28f);
                    path.cubicTo(cx + u * 0.85f, cy - u * 0.85f, cx + u * 1.0f, cy + u * 0.1f, cx, cy + u * 0.72f);
                    canvas.drawPath(path, p);
                    break;
                }
                case ICON_PHONE: {
                    Path ph = new Path();
                    ph.moveTo(cx - u * 0.62f, cy - u * 0.66f);
                    ph.lineTo(cx - u * 0.28f, cy - u * 0.74f);
                    ph.lineTo(cx - u * 0.14f, cy - u * 0.30f);
                    ph.lineTo(cx - u * 0.34f, cy - u * 0.12f);
                    ph.quadTo(cx - u * 0.16f, cy + u * 0.20f, cx + u * 0.12f, cy + u * 0.34f);
                    ph.lineTo(cx + u * 0.30f, cy + u * 0.14f);
                    ph.lineTo(cx + u * 0.74f, cy + u * 0.28f);
                    ph.lineTo(cx + u * 0.66f, cy + u * 0.64f);
                    ph.cubicTo(cx + u * 0.32f, cy + u * 0.90f, cx - u * 0.88f, cy - u * 0.30f, cx - u * 0.62f, cy - u * 0.66f);
                    canvas.drawPath(ph, p);
                    break;
                }
                case ICON_COPY:
                default: {
                    RectF back = new RectF(cx - u * 0.66f, cy - u * 0.72f, cx + u * 0.22f, cy + u * 0.32f);
                    RectF front = new RectF(cx - u * 0.22f, cy - u * 0.32f, cx + u * 0.66f, cy + u * 0.72f);
                    canvas.drawRoundRect(front, u * 0.16f, u * 0.16f, p);
                    canvas.drawRoundRect(back, u * 0.16f, u * 0.16f, p);
                    break;
                }
            }
            canvas.restore();
        }

        @Override public void setAlpha(int alpha) { p.setAlpha(alpha); }
        @Override public void setColorFilter(ColorFilter colorFilter) { p.setColorFilter(colorFilter); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }
}
