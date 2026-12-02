package her.mod;

import android.content.Context;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.PathInterpolator;

/**
 * Material You 3 Expressive motion helpers for HerMax.
 * Respects ModPrefs.reduceAnim() on low-end devices.
 */
public final class HerMotion {
    private static final PathInterpolator MD3_EMPHASIZED = new PathInterpolator(0.2f, 0f, 0f, 1f);
    private static final PathInterpolator MD3_SPRING = new PathInterpolator(0.22f, 1.18f, 0.36f, 1f);
    private static final PathInterpolator MD3_EXIT = new PathInterpolator(0.4f, 0f, 1f, 1f);

    private HerMotion() {}

    public static boolean enabled(Context ctx) {
        if (ModPrefs.reduceAnim(ctx)) return false;
        return true;
    }

    public static void touch(final View view) {
        if (view == null) return;
        view.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View target, MotionEvent event) {
                if (ModPrefs.reduceAnim(target.getContext())) return false;
                int action = event.getActionMasked();
                if (action == MotionEvent.ACTION_DOWN
                        || action == MotionEvent.ACTION_UP
                        || action == MotionEvent.ACTION_CANCEL) {
                    boolean down = action == MotionEvent.ACTION_DOWN
                            && target.isEnabled()
                            && target.isClickable();
                    float scale = down ? 0.976f : 1f;
                    target.animate().cancel();
                    target.animate()
                            .scaleX(scale)
                            .scaleY(scale)
                            .setDuration(down ? 90L : 200L)
                            .setInterpolator(down ? MD3_EMPHASIZED : MD3_SPRING)
                            .start();
                }
                return false;
            }
        });
    }

    public static void hapticTick(View v) {
        if (v != null) {
            try {
                v.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK);
            } catch (Throwable ignored) {}
        }
    }

    public static void change(View view) {
        if (view == null || !enabled(view.getContext())) return;
        view.animate().cancel();
        view.setAlpha(0.72f);
        view.animate()
                .alpha(1f)
                .setDuration(180L)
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
                .translationX(-direction * 22f * d)
                .setDuration(110L)
                .setInterpolator(MD3_EXIT)
                .withEndAction(new Runnable() {
                    @Override
                    public void run() {
                        if (replace != null) replace.run();
                        view.setTranslationX(direction * 26f * d);
                        view.setAlpha(0f);
                        view.animate()
                                .alpha(1f)
                                .translationX(0f)
                                .setDuration(220L)
                                .setInterpolator(MD3_EMPHASIZED)
                                .start();
                    }
                })
                .start();
    }

    public static void staggerChildren(ViewGroup container) {
        if (container == null || !enabled(container.getContext())) return;
        int n = Math.min(container.getChildCount(), 8);
        float d = container.getResources().getDisplayMetrics().density;
        for (int i = 0; i < n; i++) {
            View c = container.getChildAt(i);
            if (c == null || c.getVisibility() != View.VISIBLE) continue;
            c.animate().cancel();
            c.setAlpha(0f);
            c.setTranslationY(10f * d);
            c.animate()
                    .alpha(1f)
                    .translationY(0f)
                    .setStartDelay(i * 18L)
                    .setDuration(210L)
                    .setInterpolator(MD3_EMPHASIZED)
                    .start();
        }
    }

    public static void rise(View sheet) {
        if (sheet == null || !enabled(sheet.getContext())) return;
        float d = sheet.getResources().getDisplayMetrics().density;
        sheet.setAlpha(0f);
        sheet.setTranslationY(36f * d);
        sheet.animate()
                .alpha(1f)
                .translationY(0f)
                .setDuration(260L)
                .setInterpolator(MD3_EMPHASIZED)
                .start();
    }

    public static void pop(View card) {
        if (card == null || !enabled(card.getContext())) return;
        card.setAlpha(0f);
        card.setScaleX(0.92f);
        card.setScaleY(0.92f);
        card.animate()
                .alpha(1f)
                .scaleX(1f)
                .scaleY(1f)
                .setDuration(220L)
                .setInterpolator(MD3_SPRING)
                .start();
    }
}
