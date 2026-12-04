package her.mod;

import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.view.Choreographer;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.PathInterpolator;

/**
 * Material 3 Expressive & Spatial Spring physics engine for HerMax 2.5.
 * Uses Choreographer-driven damped harmonic oscillators with velocity preservation
 * and zero per-frame allocations.
 */
public final class HerMotion {
    public static final PathInterpolator MD3_EMPHASIZED = new PathInterpolator(0.2f, 0f, 0f, 1f);
    public static final PathInterpolator MD3_SPRING = new PathInterpolator(0.22f, 1.22f, 0.34f, 1f);
    public static final PathInterpolator MD3_EXIT = new PathInterpolator(0.4f, 0f, 1f, 1f);

    private static final int TAG_SCALE_SPRING = 0x7f610071;
    private static final int TAG_PILL_LEFT_SPRING = 0x7f610072;
    private static final int TAG_PILL_RIGHT_SPRING = 0x7f610073;
    private static final int TAG_CORNER_SPRING = 0x7f610074;

    public interface SpringUpdateListener {
        void onSpringUpdate(float value, float velocity);
    }

    public interface TiltListener {
        void onTilt(float normX, float normY, boolean active);
    }

    /** Lightweight Choreographer-backed damped harmonic spring with zero frame allocations. */
    public static final class Spring implements Choreographer.FrameCallback {
        private float value;
        private float velocity;
        private float target;
        private float stiffness = 480f;
        private float dampingRatio = 0.70f;
        private float precision = 0.0015f;
        private boolean running = false;
        private long lastFrameNs = 0L;
        private SpringUpdateListener listener;
        private Runnable endAction;

        public Spring(float initial) {
            this.value = initial;
            this.target = initial;
        }

        public Spring configure(float stiffness, float dampingRatio) {
            this.stiffness = Math.max(20f, stiffness);
            this.dampingRatio = Math.max(0.18f, Math.min(2.0f, dampingRatio));
            return this;
        }

        public Spring setPrecision(float eps) {
            this.precision = Math.max(0.0001f, eps);
            return this;
        }

        public Spring setListener(SpringUpdateListener l) {
            this.listener = l;
            return this;
        }

        public Spring setEndAction(Runnable r) {
            this.endAction = r;
            return this;
        }

        public float getValue() {
            return value;
        }

        public float getTarget() {
            return target;
        }

        public void snapTo(float v) {
            cancel();
            this.value = v;
            this.target = v;
            this.velocity = 0f;
            if (listener != null) listener.onSpringUpdate(value, 0f);
        }

        public void animateTo(float newTarget) {
            this.target = newTarget;
            if (Math.abs(target - value) <= precision && Math.abs(velocity) <= precision * 10f) {
                snapTo(newTarget);
                if (endAction != null) {
                    Runnable r = endAction;
                    endAction = null;
                    r.run();
                }
                return;
            }
            if (!running) {
                running = true;
                lastFrameNs = 0L;
                Choreographer.getInstance().postFrameCallback(this);
            }
        }

        public void cancel() {
            if (running) {
                running = false;
                try {
                    Choreographer.getInstance().removeFrameCallback(this);
                } catch (Throwable ignored) {}
            }
            lastFrameNs = 0L;
        }

        @Override
        public void doFrame(long frameTimeNanos) {
            if (!running) return;
            float dt;
            if (lastFrameNs == 0L) {
                dt = 1f / 60f;
            } else {
                dt = (frameTimeNanos - lastFrameNs) * 1e-9f;
                if (dt <= 0f) dt = 1f / 120f;
                else if (dt > 0.032f) dt = 0.032f;
            }
            lastFrameNs = frameTimeNanos;

            // Sub-step twice for high-stiffness stability at 60Hz
            int steps = dt > 0.014f ? 2 : 1;
            float subDt = dt / steps;
            float c = 2f * dampingRatio * (float) Math.sqrt(stiffness);
            for (int i = 0; i < steps; i++) {
                float disp = value - target;
                float accel = -stiffness * disp - c * velocity;
                velocity += accel * subDt;
                value += velocity * subDt;
            }

            if (Math.abs(target - value) <= precision && Math.abs(velocity) <= precision * 12f) {
                value = target;
                velocity = 0f;
                running = false;
                if (listener != null) listener.onSpringUpdate(value, 0f);
                if (endAction != null) {
                    Runnable r = endAction;
                    endAction = null;
                    r.run();
                }
                return;
            }

            if (listener != null) listener.onSpringUpdate(value, velocity);
            if (running) {
                Choreographer.getInstance().postFrameCallback(this);
            }
        }
    }

    private HerMotion() {}

    public static boolean enabled(Context ctx) {
        return !ModPrefs.reduceAnim(ctx);
    }

    public static void hapticTick(View v) {
        if (v != null) {
            try {
                v.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK);
            } catch (Throwable ignored) {}
        }
    }

    public static void hapticConfirm(View v) {
        if (v != null) {
            try {
                v.performHapticFeedback(HapticFeedbackConstants.KEYBOARD_TAP);
            } catch (Throwable ignored) {}
        }
    }

    private static Spring getOrCreateScaleSpring(final View view) {
        Object tag = view.getTag(TAG_SCALE_SPRING);
        if (tag instanceof Spring) return (Spring) tag;
        Spring sp = new Spring(1f).setPrecision(0.001f).setListener(new SpringUpdateListener() {
            @Override
            public void onSpringUpdate(float value, float velocity) {
                view.setScaleX(value);
                view.setScaleY(value);
            }
        });
        view.setTag(TAG_SCALE_SPRING, sp);
        return sp;
    }

    public static void touch(final View view) {
        touch(view, 0.966f);
    }

    public static void touch(final View view, final float downScale) {
        if (view == null) return;
        view.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View target, MotionEvent event) {
                if (ModPrefs.reduceAnim(target.getContext())) return false;
                int action = event.getActionMasked();
                if (action == MotionEvent.ACTION_DOWN) {
                    if (target.isEnabled() && target.isClickable()) {
                        Spring sp = getOrCreateScaleSpring(target);
                        sp.configure(720f, 0.84f).animateTo(downScale);
                    }
                } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                    Spring sp = getOrCreateScaleSpring(target);
                    sp.configure(460f, 0.58f).animateTo(1f);
                }
                return false;
            }
        });
    }

    /** Expressive island item press: morphs inner 6dp corners toward 18dp while springing scale. */
    public static void bindExpressiveIslandTouch(final View row, final GradientDrawable content,
                                                 final GradientDrawable mask, final float[] restRadii,
                                                 final float activeRadiusPx) {
        if (row == null || content == null || restRadii == null || restRadii.length < 8) return;
        final float[] live = new float[8];
        final Spring cornerSp = new Spring(0f).configure(560f, 0.76f).setPrecision(0.004f)
                .setListener(new SpringUpdateListener() {
                    @Override
                    public void onSpringUpdate(float t, float v) {
                        float k = Math.max(0f, Math.min(1.15f, t));
                        for (int i = 0; i < 8; i++) {
                            live[i] = restRadii[i] + (activeRadiusPx - restRadii[i]) * k;
                        }
                        content.setCornerRadii(live);
                        if (mask != null) mask.setCornerRadii(live);
                    }
                });
        row.setTag(TAG_CORNER_SPRING, cornerSp);
        row.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View target, MotionEvent event) {
                if (ModPrefs.reduceAnim(target.getContext())) return false;
                int action = event.getActionMasked();
                if (action == MotionEvent.ACTION_DOWN && target.isEnabled() && target.isClickable()) {
                    getOrCreateScaleSpring(target).configure(720f, 0.85f).animateTo(0.982f);
                    cornerSp.configure(620f, 0.80f).animateTo(1f);
                } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                    getOrCreateScaleSpring(target).configure(460f, 0.62f).animateTo(1f);
                    cornerSp.configure(420f, 0.70f).animateTo(0f);
                }
                return false;
            }
        });
    }

    /** Dual-spring stretching capsule indicator for tabs and chat filter chips. */
    public static void animateIndicatorPill(final View pill, final float targetLeft, final int targetWidth, boolean animate) {
        if (pill == null || targetWidth <= 0) return;
        final float targetRight = targetLeft + targetWidth;
        if (!animate || !enabled(pill.getContext())) {
            pill.setTranslationX(targetLeft);
            ViewGroup.LayoutParams lp = pill.getLayoutParams();
            if (lp != null && lp.width != targetWidth) {
                lp.width = targetWidth;
                pill.setLayoutParams(lp);
            }
            return;
        }
        Spring leftSp = (Spring) pill.getTag(TAG_PILL_LEFT_SPRING);
        Spring rightSp = (Spring) pill.getTag(TAG_PILL_RIGHT_SPRING);
        float curLeft = pill.getTranslationX();
        int curW = pill.getWidth() > 0 ? pill.getWidth() : targetWidth;
        float curRight = curLeft + curW;
        if (leftSp == null || rightSp == null) {
            final Spring lSp = new Spring(curLeft).setPrecision(0.25f);
            final Spring rSp = new Spring(curRight).setPrecision(0.25f);
            SpringUpdateListener updater = new SpringUpdateListener() {
                @Override
                public void onSpringUpdate(float value, float velocity) {
                    float l = lSp.getValue();
                    float r = Math.max(l + 16f, rSp.getValue());
                    pill.setTranslationX(l);
                    int w = Math.round(r - l);
                    ViewGroup.LayoutParams lp = pill.getLayoutParams();
                    if (lp != null && lp.width != w) {
                        lp.width = w;
                        pill.setLayoutParams(lp);
                    }
                }
            };
            lSp.setListener(updater);
            rSp.setListener(updater);
            pill.setTag(TAG_PILL_LEFT_SPRING, lSp);
            pill.setTag(TAG_PILL_RIGHT_SPRING, rSp);
            leftSp = lSp;
            rightSp = rSp;
        }
        boolean movingRight = targetLeft >= curLeft;
        leftSp.configure(movingRight ? 360f : 560f, 0.74f).animateTo(targetLeft);
        rightSp.configure(movingRight ? 560f : 360f, 0.74f).animateTo(targetRight);
    }

    /** Interactive 3D touch-tilt card for holographic badge inspection and hero showcases. */
    public static void attach3DTilt(final View card, final TiltListener tiltListener) {
        if (card == null) return;
        float d = card.getResources().getDisplayMetrics().density;
        card.setCameraDistance(9000f * d);
        final Spring rxSp = new Spring(0f).configure(420f, 0.65f).setPrecision(0.02f);
        final Spring rySp = new Spring(0f).configure(420f, 0.65f).setPrecision(0.02f);
        final Spring scSp = new Spring(1f).configure(480f, 0.68f).setPrecision(0.001f);
        SpringUpdateListener upd = new SpringUpdateListener() {
            @Override
            public void onSpringUpdate(float value, float velocity) {
                card.setRotationX(rxSp.getValue());
                card.setRotationY(rySp.getValue());
                float s = scSp.getValue();
                card.setScaleX(s);
                card.setScaleY(s);
                if (tiltListener != null) {
                    tiltListener.onTilt(rySp.getValue() / 13f, -rxSp.getValue() / 11f, Math.abs(s - 1f) > 0.003f);
                }
            }
        };
        rxSp.setListener(upd);
        rySp.setListener(upd);
        scSp.setListener(upd);

        card.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View v, MotionEvent ev) {
                if (!enabled(v.getContext())) return false;
                int act = ev.getActionMasked();
                if (act == MotionEvent.ACTION_DOWN || act == MotionEvent.ACTION_MOVE) {
                    if (act == MotionEvent.ACTION_DOWN && v.getParent() != null) {
                        v.getParent().requestDisallowInterceptTouchEvent(true);
                        hapticTick(v);
                    }
                    float w = Math.max(1f, v.getWidth());
                    float h = Math.max(1f, v.getHeight());
                    float nx = Math.max(-1f, Math.min(1f, (ev.getX() / w - 0.5f) * 2f));
                    float ny = Math.max(-1f, Math.min(1f, (ev.getY() / h - 0.5f) * 2f));
                    rxSp.configure(680f, 0.85f).animateTo(-ny * 11f);
                    rySp.configure(680f, 0.85f).animateTo(nx * 13f);
                    scSp.configure(620f, 0.82f).animateTo(1.024f);
                    return true;
                } else if (act == MotionEvent.ACTION_UP || act == MotionEvent.ACTION_CANCEL) {
                    if (v.getParent() != null) {
                        v.getParent().requestDisallowInterceptTouchEvent(false);
                    }
                    rxSp.configure(340f, 0.56f).animateTo(0f);
                    rySp.configure(340f, 0.56f).animateTo(0f);
                    scSp.configure(380f, 0.62f).animateTo(1f);
                    if (act == MotionEvent.ACTION_UP) v.performClick();
                    return true;
                }
                return false;
            }
        });
    }

    public static void change(View view) {
        if (view == null || !enabled(view.getContext())) return;
        view.animate().cancel();
        view.setAlpha(0.76f);
        view.animate()
                .alpha(1f)
                .setDuration(170L)
                .setInterpolator(MD3_EMPHASIZED)
                .start();
    }

    public static void navigate(final View view, final float direction, final Runnable replace) {
        if (view == null) {
            if (replace != null) replace.run();
            return;
        }
        if (!enabled(view.getContext())) {
            if (replace != null) replace.run();
            return;
        }
        final float d = view.getResources().getDisplayMetrics().density;
        view.animate().cancel();
        view.animate()
                .alpha(0f)
                .translationX(-direction * 18f * d)
                .setDuration(95L)
                .setInterpolator(MD3_EXIT)
                .withEndAction(new Runnable() {
                    @Override
                    public void run() {
                        if (replace != null) replace.run();
                        view.setTranslationX(direction * 22f * d);
                        view.setAlpha(0f);
                        view.animate()
                                .alpha(1f)
                                .translationX(0f)
                                .setDuration(240L)
                                .setInterpolator(MD3_SPRING)
                                .start();
                    }
                })
                .start();
    }

    public static void staggerChildren(ViewGroup container) {
        if (container == null || !enabled(container.getContext())) return;
        int n = Math.min(container.getChildCount(), 9);
        float d = container.getResources().getDisplayMetrics().density;
        for (int i = 0; i < n; i++) {
            View c = container.getChildAt(i);
            if (c == null || c.getVisibility() != View.VISIBLE) continue;
            c.animate().cancel();
            c.setAlpha(0f);
            c.setTranslationY(12f * d);
            c.setScaleX(0.985f);
            c.setScaleY(0.985f);
            c.animate()
                    .alpha(1f)
                    .translationY(0f)
                    .scaleX(1f)
                    .scaleY(1f)
                    .setStartDelay(i * 16L)
                    .setDuration(235L)
                    .setInterpolator(MD3_SPRING)
                    .start();
        }
    }

    public static void rise(View sheet) {
        if (sheet == null || !enabled(sheet.getContext())) return;
        float d = sheet.getResources().getDisplayMetrics().density;
        sheet.setAlpha(0f);
        sheet.setTranslationY(38f * d);
        sheet.animate()
                .alpha(1f)
                .translationY(0f)
                .setDuration(280L)
                .setInterpolator(MD3_SPRING)
                .start();
    }

    public static void pop(View card) {
        if (card == null || !enabled(card.getContext())) return;
        card.setAlpha(0f);
        card.setScaleX(0.91f);
        card.setScaleY(0.91f);
        card.animate()
                .alpha(1f)
                .scaleX(1f)
                .scaleY(1f)
                .setDuration(240L)
                .setInterpolator(MD3_SPRING)
                .start();
    }
}
