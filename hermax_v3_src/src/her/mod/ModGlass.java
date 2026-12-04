package her.mod;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.ViewParent;
import android.view.WindowInsets;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * Floating capsule & iOS 26 Liquid Glass morphing pill dock for HerMax bottom navigation bar (yqc).
 */
public final class ModGlass {
    public static final String KEY_HIDE_CALLS_TAB = "hide_calls_tab";
    public static final String KEY_HIDE_CONTACTS_TAB = "hide_contacts_tab";

    private static final int TAG_OUTLINE = 0x7f610010;
    private static final int TAG_LAST_STYLE = 0x7f610011;
    private static final int TAG_LAST_SEL = 0x7f610031;
    private static final int TAG_DOCK_CTRL = 0x7f610032;

    private ModGlass() {}

    public static void styleBottomBar(View bar) {
        if (bar == null) return;
        try {
            Context ctx = bar.getContext();
            if (ctx == null) return;
            ModZoom.applyToContext(ctx);

            int barStyle = ModPrefs.getBarStyle(ctx);
            int cardAlpha = ModPrefs.getCardAlpha(ctx);
            String modeRaw = ModPrefs.getStr(ctx, "theme_mode", "violet");
            ModPrefs.Palette pal = ModPrefs.palette(ctx);
            float d = ctx.getResources().getDisplayMetrics().density;
            int navBottom = resolveNavBottom(bar);

            applyTabsVisibility(bar);
            if (bar instanceof ViewGroup) {
                fixDockLabelsRecursively((ViewGroup) bar, d);
            }

            if (barStyle == 1 || barStyle == 2) {
                disableParentClipping(bar);

                int padH = DuotoneUI.dp(ctx, 6f);
                int padV = DuotoneUI.dp(ctx, 5f);
                if (bar.getPaddingLeft() != padH || bar.getPaddingTop() != padV
                        || bar.getPaddingRight() != padH || bar.getPaddingBottom() != padV) {
                    bar.setPadding(padH, padV, padH, padV);
                }

                int minH = DuotoneUI.dp(ctx, 72f);
                if (bar.getMinimumHeight() < minH) {
                    bar.setMinimumHeight(minH);
                }

                ViewGroup.LayoutParams lp = bar.getLayoutParams();
                if (lp instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
                    int hm = DuotoneUI.dp(ctx, 10f);
                    int bm = Math.max(DuotoneUI.dp(ctx, 10f), navBottom + DuotoneUI.dp(ctx, 8f));
                    boolean changed = false;
                    if (mlp.leftMargin != hm) { mlp.leftMargin = hm; changed = true; }
                    if (mlp.rightMargin != hm) { mlp.rightMargin = hm; changed = true; }
                    if (mlp.bottomMargin != bm) { mlp.bottomMargin = bm; changed = true; }
                    if (mlp.height > 0 && mlp.height < minH) { mlp.height = minH; changed = true; }
                    if (changed) bar.setLayoutParams(mlp);
                }

                bar.setElevation(DuotoneUI.dpf(ctx, barStyle == 2 ? 12f : 6f));
                if (bar.getTag(TAG_OUTLINE) == null) {
                    bar.setTag(TAG_OUTLINE, Boolean.TRUE);
                    bar.setOutlineProvider(new CapsuleOutlineProvider(ctx));
                }
                // Keep outline for capsule elevation shadow while letting Liquid Glass lens swell past capsule edges cleanly.
                bar.setClipToOutline(false);

                DockController ctrl = getOrCreateController(bar);
                ctrl.configure(barStyle, pal, cardAlpha);

                String sig = barStyle + ":" + pal.dark + ":" + pal.surface + ":" + pal.accent + ":" + cardAlpha;
                if (!sig.equals(bar.getTag(TAG_LAST_STYLE)) || !(bar.getBackground() instanceof GlassBarDrawable)) {
                    bar.setTag(TAG_LAST_STYLE, sig);
                    if (!(bar.getBackground() instanceof GlassBarDrawable)) {
                        bar.setBackground(ctrl.bgDrawable);
                    }
                    if (Build.VERSION.SDK_INT >= 23 && !(bar.getForeground() instanceof GlassForegroundDrawable)) {
                        bar.setForeground(ctrl.fgDrawable);
                    }
                    ctrl.invalidateDrawables();
                }

                ctrl.syncSelectionFromBar(false);
            } else {
                Object existingCtrl = bar.getTag(TAG_DOCK_CTRL);
                if (existingCtrl instanceof DockController) {
                    ((DockController) existingCtrl).deactivate();
                }
                bar.setTag(TAG_OUTLINE, null);
                bar.setElevation(0f);
                bar.setOutlineProvider(ViewOutlineProvider.BACKGROUND);
                bar.setClipToOutline(false);
                if (Build.VERSION.SDK_INT >= 23 && bar.getForeground() instanceof GlassForegroundDrawable) {
                    bar.setForeground(null);
                }

                if (bar.getPaddingBottom() != navBottom) {
                    bar.setPadding(bar.getPaddingLeft(), bar.getPaddingTop(), bar.getPaddingRight(), navBottom);
                }
                ViewGroup.LayoutParams lp = bar.getLayoutParams();
                if (lp instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
                    if (mlp.leftMargin != 0 || mlp.rightMargin != 0 || mlp.bottomMargin != 0) {
                        mlp.leftMargin = 0;
                        mlp.rightMargin = 0;
                        mlp.bottomMargin = 0;
                        bar.setLayoutParams(mlp);
                    }
                }

                if (!"default".equalsIgnoreCase(modeRaw)) {
                    int fill = ModPrefs.applyAlpha(pal.surface, cardAlpha);
                    String sig = "0:" + fill;
                    if (!sig.equals(bar.getTag(TAG_LAST_STYLE))) {
                        bar.setTag(TAG_LAST_STYLE, sig);
                        bar.setBackground(new ColorDrawable(fill));
                    }
                } else {
                    bar.setTag(TAG_LAST_STYLE, null);
                }
            }
        } catch (Throwable ignored) {}
    }

    /** Called when MAX updates tab selection state (yqc.g). */
    public static void onSelectionChanged(View bar) {
        if (bar == null) return;
        try {
            Object tag = bar.getTag(TAG_DOCK_CTRL);
            if (tag instanceof DockController) {
                DockController ctrl = (DockController) tag;
                if (ctrl.isActive()) {
                    ctrl.syncSelectionFromBar(true);
                }
            }
        } catch (Throwable ignored) {}
    }

    /** Called early in yqc.dispatchTouchEvent so touch press swells even when a child handles click/longClick. */
    public static void onBarDispatchTouch(View bar, MotionEvent ev) {
        if (bar == null || ev == null) return;
        try {
            Object tag = bar.getTag(TAG_DOCK_CTRL);
            if (tag instanceof DockController) {
                DockController ctrl = (DockController) tag;
                if (ctrl.isActive()) {
                    ctrl.handleDispatchTouch(ev);
                }
            }
        } catch (Throwable ignored) {}
    }

    /** Called in yqc.onInterceptTouchEvent to capture horizontal scrub drags cleanly without breaking clicks. */
    public static boolean onBarInterceptTouch(View bar, MotionEvent ev) {
        if (bar == null || ev == null) return false;
        try {
            Object tag = bar.getTag(TAG_DOCK_CTRL);
            if (tag instanceof DockController) {
                DockController ctrl = (DockController) tag;
                if (ctrl.isActive()) {
                    return ctrl.handleInterceptTouch(ev);
                }
            }
        } catch (Throwable ignored) {}
        return false;
    }

    /** Called in yqc.onTouchEvent to track live horizontal scrubbing and commit target tab on release. */
    public static boolean onBarTouchEvent(View bar, MotionEvent ev) {
        if (bar == null || ev == null) return false;
        try {
            Object tag = bar.getTag(TAG_DOCK_CTRL);
            if (tag instanceof DockController) {
                DockController ctrl = (DockController) tag;
                if (ctrl.isActive()) {
                    return ctrl.handleTouchEvent(ev);
                }
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static DockController getOrCreateController(View bar) {
        Object tag = bar.getTag(TAG_DOCK_CTRL);
        if (tag instanceof DockController) {
            return (DockController) tag;
        }
        DockController ctrl = new DockController(bar);
        bar.setTag(TAG_DOCK_CTRL, ctrl);
        return ctrl;
    }

    private static void disableParentClipping(View bar) {
        if (bar instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) bar;
            vg.setClipChildren(false);
            vg.setClipToPadding(false);
        }
        ViewParent p = bar.getParent();
        for (int depth = 0; depth < 3 && p instanceof ViewGroup; depth++) {
            ViewGroup pg = (ViewGroup) p;
            pg.setClipChildren(false);
            pg.setClipToPadding(false);
            p = pg.getParent();
        }
    }

    private static void fixDockLabelsRecursively(ViewGroup vg, float d) {
        int n = vg.getChildCount();
        int maxTop = Math.round(4f * d);
        int minBot = Math.round(4f * d);
        for (int i = 0; i < n; i++) {
            View child = vg.getChildAt(i);
            if (child instanceof ViewGroup) {
                ViewGroup cg = (ViewGroup) child;
                cg.setClipChildren(false);
                cg.setClipToPadding(false);
                if (cg.getPaddingTop() > maxTop || cg.getPaddingBottom() < minBot) {
                    cg.setPadding(
                            cg.getPaddingLeft(),
                            Math.min(cg.getPaddingTop(), maxTop),
                            cg.getPaddingRight(),
                            Math.max(cg.getPaddingBottom(), minBot)
                    );
                }
                fixDockLabelsRecursively(cg, d);
            } else if (child instanceof TextView) {
                TextView tv = (TextView) child;
                tv.setIncludeFontPadding(false);
                tv.setSingleLine(true);
                tv.setMaxLines(1);
                tv.setHorizontallyScrolling(false);
                tv.setEllipsize(TextUtils.TruncateAt.END);
                CharSequence txt = tv.getText();
                if (txt != null && txt.length() >= 9) {
                    if (tv.getTextSize() > 9.6f * d) {
                        tv.setTextSize(9.3f);
                    }
                }
            }
        }
    }

    private static void applyTabsVisibility(View bar) {
        if (!(bar instanceof ViewGroup)) return;
        Context ctx = bar.getContext();
        boolean hideCalls = ModPrefs.getBool(ctx, KEY_HIDE_CALLS_TAB, false);
        boolean hideContacts = ModPrefs.getBool(ctx, KEY_HIDE_CONTACTS_TAB, false);
        if (!hideCalls && !hideContacts) return;

        ViewGroup vg = (ViewGroup) bar;
        int n = vg.getChildCount();
        int visible = 0;
        boolean changed = false;
        for (int i = 0; i < n; i++) {
            View ch = vg.getChildAt(i);
            if (ch == null) continue;
            List<String> labels = collectLabels(ch);
            boolean isCalls = false;
            boolean isContacts = false;
            for (int j = 0; j < labels.size(); j++) {
                String low = labels.get(j).toLowerCase(Locale.ROOT);
                if (low.contains("звонк") || low.contains("call")) isCalls = true;
                if (low.contains("контакт") || low.contains("contact")) isContacts = true;
            }
            if ((hideCalls && isCalls) || (hideContacts && isContacts)) {
                if (ch.getVisibility() != View.GONE) {
                    ch.setVisibility(View.GONE);
                    changed = true;
                }
            } else if (ch.getVisibility() == View.VISIBLE) {
                visible++;
            }
        }
        if (changed) {
            try {
                Method m = bar.getClass().getMethod("f");
                m.invoke(bar);
            } catch (Throwable ignored) {
                if (bar instanceof LinearLayout && visible > 0) {
                    ((LinearLayout) bar).setWeightSum((float) visible);
                }
            }
        }
    }

    private static List<String> collectLabels(View v) {
        ArrayList<String> out = new ArrayList<String>();
        if (v instanceof TextView) {
            CharSequence cs = ((TextView) v).getText();
            if (cs != null && cs.length() > 0) out.add(cs.toString());
        } else if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            for (int i = 0; i < vg.getChildCount(); i++) {
                View ch = vg.getChildAt(i);
                if (ch instanceof TextView) {
                    CharSequence cs = ((TextView) ch).getText();
                    if (cs != null && cs.length() > 0) out.add(cs.toString());
                } else if (ch instanceof ViewGroup) {
                    out.addAll(collectLabels(ch));
                }
            }
        }
        if (v.getContentDescription() != null) {
            out.add(v.getContentDescription().toString());
        }
        return out;
    }

    private static int resolveNavBottom(View bar) {
        try {
            WindowInsets insets = bar.getRootWindowInsets();
            if (insets != null) {
                if (Build.VERSION.SDK_INT >= 30) {
                    return insets.getInsets(WindowInsets.Type.navigationBars()).bottom;
                }
                return insets.getSystemWindowInsetBottom();
            }
        } catch (Throwable ignored) {}
        return 0;
    }

    private static int blendColor(int a, int b, float t) {
        float k = Math.max(0f, Math.min(1f, t));
        int alpha = Math.round(Color.alpha(a) + (Color.alpha(b) - Color.alpha(a)) * k);
        int red = Math.round(Color.red(a) + (Color.red(b) - Color.red(a)) * k);
        int green = Math.round(Color.green(a) + (Color.green(b) - Color.green(a)) * k);
        int blue = Math.round(Color.blue(a) + (Color.blue(b) - Color.blue(a)) * k);
        return Color.argb(alpha, red, green, blue);
    }

    private static final class CapsuleOutlineProvider extends ViewOutlineProvider {
        private final float insetX;
        private final float insetY;

        CapsuleOutlineProvider(Context ctx) {
            this.insetX = DuotoneUI.dpf(ctx, 4f);
            this.insetY = DuotoneUI.dpf(ctx, 5f);
        }

        @Override
        public void getOutline(View view, Outline outline) {
            int w = view.getWidth();
            int h = view.getHeight();
            if (w <= 0 || h <= 0) return;
            int l = Math.round(insetX);
            int t = Math.round(insetY);
            int r = Math.max(l + 1, w - l);
            int b = Math.max(t + 1, h - t);
            float rad = (b - t) * 0.5f;
            outline.setRoundRect(l, t, r, b, rad);
        }
    }

    private static final class DockController implements View.OnAttachStateChangeListener {
        final WeakReference<ViewGroup> barRef;
        final GlassBarDrawable bgDrawable;
        final GlassForegroundDrawable fgDrawable;

        ModPrefs.Palette pal;
        int style;
        int cardAlpha = 235;
        boolean attached;

        final float insetX;
        final float insetY;
        final float touchSlop;

        // Cached visible child geometry
        final float[] childCenters = new float[12];
        final float[] childWidths = new float[12];
        final View[] visibleViews = new View[12];
        int visibleCount;

        // Computed geometry shared by bg & fg drawables
        final RectF dockRect = new RectF();
        final RectF lensRect = new RectF();
        float lensRadius;

        // Spring state
        boolean initialized;
        float pos;
        float targetPos;
        float velocity;
        float lift;
        float targetLift;
        float liftVel;
        long lastNs;
        boolean animScheduled;

        // Touch / scrub state
        boolean touchDown;
        boolean dragging;
        float downX;
        float downY;
        float lastMoveX;
        long lastMoveNs;
        boolean scaledAnyChild;

        private final Runnable ticker = new Runnable() {
            @Override
            public void run() {
                animScheduled = false;
                stepPhysics();
            }
        };

        DockController(View bar) {
            Context ctx = bar.getContext();
            this.barRef = new WeakReference<ViewGroup>(bar instanceof ViewGroup ? (ViewGroup) bar : null);
            this.insetX = DuotoneUI.dpf(ctx, 4f);
            this.insetY = DuotoneUI.dpf(ctx, 5f);
            this.touchSlop = Math.max(DuotoneUI.dpf(ctx, 7f), ViewConfiguration.get(ctx).getScaledTouchSlop() * 0.85f);
            this.bgDrawable = new GlassBarDrawable(this);
            this.fgDrawable = new GlassForegroundDrawable(this);
            bar.addOnAttachStateChangeListener(this);
        }

        void configure(int style, ModPrefs.Palette pal, int cardAlpha) {
            this.style = style;
            this.pal = pal;
            this.cardAlpha = cardAlpha;
        }

        boolean isActive() {
            return style == 1 || style == 2;
        }

        void deactivate() {
            this.style = 0;
            this.dragging = false;
            this.touchDown = false;
            this.lift = 0f;
            this.targetLift = 0f;
            this.velocity = 0f;
            this.liftVel = 0f;
            stopTicker();
            resetChildScales();
        }

        @Override
        public void onViewAttachedToWindow(View v) {
            attached = true;
            disableParentClipping(v);
            syncSelectionFromBar(false);
        }

        @Override
        public void onViewDetachedFromWindow(View v) {
            attached = false;
            dragging = false;
            touchDown = false;
            stopTicker();
            resetChildScales();
        }

        void invalidateDrawables() {
            bgDrawable.invalidateSelf();
            fgDrawable.invalidateSelf();
            ViewGroup bar = barRef.get();
            if (bar != null) bar.invalidate();
        }

        private void stopTicker() {
            ViewGroup bar = barRef.get();
            if (bar != null) bar.removeCallbacks(ticker);
            animScheduled = false;
        }

        private void ensureTick() {
            ViewGroup bar = barRef.get();
            if (bar == null) return;
            if (ModPrefs.reduceAnim(bar.getContext())) {
                pos = targetPos;
                velocity = 0f;
                lift = 0f;
                targetLift = 0f;
                liftVel = 0f;
                resetChildScales();
                invalidateDrawables();
                return;
            }
            if (!animScheduled) {
                animScheduled = true;
                lastNs = System.nanoTime();
                bar.postOnAnimation(ticker);
            }
        }

        int refreshVisibleChildren() {
            ViewGroup bar = barRef.get();
            visibleCount = 0;
            if (bar == null) return 0;
            int n = bar.getChildCount();
            for (int i = 0; i < n && visibleCount < visibleViews.length; i++) {
                View ch = bar.getChildAt(i);
                if (ch != null && ch.getVisibility() == View.VISIBLE && ch.getWidth() > 0) {
                    visibleViews[visibleCount] = ch;
                    childWidths[visibleCount] = ch.getWidth();
                    childCenters[visibleCount] = (ch.getLeft() + ch.getRight()) * 0.5f;
                    visibleCount++;
                }
            }
            return visibleCount;
        }

        int findSelectedSlot() {
            for (int i = 0; i < visibleCount; i++) {
                if (visibleViews[i] != null && visibleViews[i].isSelected()) {
                    return i;
                }
            }
            return visibleCount > 0 ? 0 : -1;
        }

        void syncSelectionFromBar(boolean animate) {
            ViewGroup bar = barRef.get();
            if (bar == null || !isActive()) return;
            refreshVisibleChildren();
            int sel = findSelectedSlot();
            if (sel < 0) return;

            Integer lastTag = null;
            Object rawTag = bar.getTag(TAG_LAST_SEL);
            if (rawTag instanceof Integer) lastTag = (Integer) rawTag;

            if (!initialized || lastTag == null) {
                initialized = true;
                pos = sel;
                targetPos = sel;
                velocity = 0f;
                lift = 0f;
                targetLift = 0f;
                liftVel = 0f;
                bar.setTag(TAG_LAST_SEL, Integer.valueOf(sel));
                invalidateDrawables();
                return;
            }

            if (sel != lastTag.intValue() || (animate && Math.abs(targetPos - sel) > 0.01f)) {
                bar.setTag(TAG_LAST_SEL, Integer.valueOf(sel));
                if (!dragging) {
                    targetPos = sel;
                    boolean red = ModPrefs.reduceAnim(bar.getContext());
                    if (!red && animate && bar.getWidth() > 0) {
                        targetLift = 1f;
                        // Nudge velocity gently if starting from rest so jelly stretch reads immediately.
                        float dir = targetPos - pos;
                        if (Math.abs(dir) > 0.05f && Math.abs(velocity) < 1.2f) {
                            velocity += Math.signum(dir) * 2.2f;
                        }
                        ensureTick();
                    } else {
                        pos = sel;
                        velocity = 0f;
                        lift = 0f;
                        targetLift = 0f;
                        liftVel = 0f;
                        resetChildScales();
                        invalidateDrawables();
                    }
                }
            }
        }

        void handleDispatchTouch(MotionEvent ev) {
            ViewGroup bar = barRef.get();
            if (bar == null || bar.getWidth() <= 0 || !isActive()) return;
            if (ModPrefs.reduceAnim(bar.getContext())) return;

            switch (ev.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    refreshVisibleChildren();
                    if (visibleCount <= 0) return;
                    touchDown = true;
                    dragging = false;
                    downX = ev.getX();
                    downY = ev.getY();
                    lastMoveX = downX;
                    lastMoveNs = System.nanoTime();
                    targetLift = style == 2 ? 0.90f : 0.65f;
                    ensureTick();
                    break;

                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    touchDown = false;
                    if (!dragging) {
                        ensureTick();
                    }
                    break;
            }
        }

        boolean handleInterceptTouch(MotionEvent ev) {
            ViewGroup bar = barRef.get();
            if (bar == null || !isActive()) return false;
            if (ModPrefs.reduceAnim(bar.getContext())) return false;
            refreshVisibleChildren();
            if (visibleCount <= 1) return false;

            if (ev.getActionMasked() == MotionEvent.ACTION_MOVE && !dragging) {
                float dx = Math.abs(ev.getX() - downX);
                float dy = Math.abs(ev.getY() - downY);
                if (dx > touchSlop && dx > dy * 1.1f) {
                    dragging = true;
                    targetLift = 1f;
                    lastMoveX = ev.getX();
                    lastMoveNs = System.nanoTime();
                    if (bar.getParent() != null) {
                        bar.getParent().requestDisallowInterceptTouchEvent(true);
                    }
                    updateDragTo(ev.getX());
                    return true;
                }
            }
            return false;
        }

        boolean handleTouchEvent(MotionEvent ev) {
            ViewGroup bar = barRef.get();
            if (bar == null || !isActive()) return false;
            refreshVisibleChildren();
            if (visibleCount <= 0) return false;

            switch (ev.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    touchDown = true;
                    dragging = false;
                    downX = ev.getX();
                    downY = ev.getY();
                    lastMoveX = downX;
                    lastMoveNs = System.nanoTime();
                    targetLift = style == 2 ? 0.90f : 0.65f;
                    ensureTick();
                    return true;

                case MotionEvent.ACTION_MOVE:
                    if (!dragging) {
                        float dx = Math.abs(ev.getX() - downX);
                        if (dx > touchSlop) {
                            dragging = true;
                        }
                    }
                    if (dragging) {
                        targetLift = 1f;
                        updateDragTo(ev.getX());
                    }
                    return true;

                case MotionEvent.ACTION_UP: {
                    boolean wasDragging = dragging;
                    dragging = false;
                    touchDown = false;
                    int chosen = wasDragging ? clampSlot(Math.round(pos)) : nearestSlotForX(ev.getX());
                    targetPos = chosen;
                    targetLift = 1f;
                    ensureTick();
                    if (chosen >= 0 && chosen < visibleCount) {
                        View targetChild = visibleViews[chosen];
                        if (targetChild != null && (!targetChild.isSelected() || !wasDragging)) {
                            targetChild.performClick();
                        }
                    }
                    return true;
                }

                case MotionEvent.ACTION_CANCEL:
                    dragging = false;
                    touchDown = false;
                    int sel = findSelectedSlot();
                    if (sel >= 0) targetPos = sel;
                    ensureTick();
                    return true;
            }
            return false;
        }

        private void updateDragTo(float x) {
            long now = System.nanoTime();
            float dt = Math.max(0.004f, Math.min(0.04f, (now - lastMoveNs) / 1_000_000_000f));
            lastMoveNs = now;

            float raw = xToContinuousSlot(x);
            float clamped = Math.max(-0.18f, Math.min(visibleCount - 1 + 0.18f, raw));
            float oldPos = pos;
            pos = pos + (clamped - pos) * 0.56f;
            targetPos = clamped;
            velocity = Math.max(-14f, Math.min(14f, (pos - oldPos) / dt));
            lastMoveX = x;

            applyChildPreviewScale();
            invalidateDrawables();
            ensureTick();
        }

        private int clampSlot(int s) {
            if (visibleCount <= 0) return 0;
            return Math.max(0, Math.min(visibleCount - 1, s));
        }

        private int nearestSlotForX(float x) {
            if (visibleCount <= 0) return -1;
            int best = 0;
            float bestDist = Float.MAX_VALUE;
            for (int i = 0; i < visibleCount; i++) {
                float d = Math.abs(x - childCenters[i]);
                if (d < bestDist) {
                    bestDist = d;
                    best = i;
                }
            }
            return best;
        }

        private float xToContinuousSlot(float x) {
            if (visibleCount <= 1) return 0f;
            if (x <= childCenters[0]) {
                float span = Math.max(1f, childCenters[1] - childCenters[0]);
                return (x - childCenters[0]) / span;
            }
            if (x >= childCenters[visibleCount - 1]) {
                float span = Math.max(1f, childCenters[visibleCount - 1] - childCenters[visibleCount - 2]);
                return (visibleCount - 1) + (x - childCenters[visibleCount - 1]) / span;
            }
            for (int i = 0; i < visibleCount - 1; i++) {
                float c0 = childCenters[i];
                float c1 = childCenters[i + 1];
                if (x >= c0 && x <= c1) {
                    float span = Math.max(1f, c1 - c0);
                    return i + (x - c0) / span;
                }
            }
            return 0f;
        }

        private void stepPhysics() {
            ViewGroup bar = barRef.get();
            if (bar == null || !attached || !isActive()) return;

            long now = System.nanoTime();
            float dt = Math.min(0.032f, Math.max(0.004f, (now - lastNs) / 1_000_000_000f));
            lastNs = now;

            if (!dragging) {
                float force = (targetPos - pos) * 330f - velocity * 24f;
                velocity += force * dt;
                pos += velocity * dt;
            }

            if (!dragging && !touchDown && Math.abs(targetPos - pos) < 0.055f && Math.abs(velocity) < 0.30f) {
                targetLift = 0f;
            }

            float liftForce = (targetLift - lift) * 280f - liftVel * 21f;
            liftVel += liftForce * dt;
            lift = Math.max(0f, Math.min(1.18f, lift + liftVel * dt));

            if (touchDown && !dragging) {
                // Keep velocity decaying gently under stationary press
                velocity *= 0.85f;
            }

            applyChildPreviewScale();
            invalidateDrawables();

            boolean settled = !dragging && !touchDown
                    && Math.abs(targetPos - pos) < 0.003f && Math.abs(velocity) < 0.01f
                    && Math.abs(targetLift - lift) < 0.004f && Math.abs(liftVel) < 0.01f;
            if (settled) {
                pos = targetPos;
                velocity = 0f;
                lift = targetLift;
                liftVel = 0f;
                resetChildScales();
                invalidateDrawables();
            } else {
                animScheduled = true;
                bar.postOnAnimation(ticker);
            }
        }

        private void applyChildPreviewScale() {
            ViewGroup bar = barRef.get();
            if (bar == null || bar.getAlpha() < 0.99f || bar.getVisibility() != View.VISIBLE) return;
            refreshVisibleChildren();
            if (visibleCount <= 0) return;

            int preview = clampSlot(Math.round(pos));
            float activeScale = 1f + (style == 2 ? 0.075f : 0.045f) * Math.min(1.06f, lift);
            scaledAnyChild = true;
            for (int i = 0; i < visibleCount; i++) {
                View ch = visibleViews[i];
                if (ch == null) continue;
                float targetScale = (i == preview) ? activeScale : 1f;
                ch.setScaleX(targetScale);
                ch.setScaleY(targetScale);
            }
        }

        private void resetChildScales() {
            if (!scaledAnyChild) return;
            scaledAnyChild = false;
            ViewGroup bar = barRef.get();
            if (bar == null || bar.getAlpha() < 0.99f) return;
            int n = bar.getChildCount();
            for (int i = 0; i < n; i++) {
                View ch = bar.getChildAt(i);
                if (ch != null) {
                    ch.setScaleX(1f);
                    ch.setScaleY(1f);
                }
            }
        }

        boolean updateGeometry(int w, int h) {
            if (w <= 0 || h <= 0) return false;
            ViewGroup bar = barRef.get();
            Context ctx = bar != null ? bar.getContext() : null;
            if (ctx == null) return false;

            float padH = Math.min(insetX, w * 0.08f);
            float padV = Math.min(insetY, h * 0.14f);
            dockRect.set(padH, padV, w - padH, h - padV);

            refreshVisibleChildren();
            if (visibleCount <= 0) return false;

            if (!initialized) {
                int sel = findSelectedSlot();
                if (sel >= 0) {
                    pos = sel;
                    targetPos = sel;
                    initialized = true;
                    if (bar != null) bar.setTag(TAG_LAST_SEL, Integer.valueOf(sel));
                }
            }

            float cx;
            float baseW;
            if (visibleCount == 1) {
                cx = childCenters[0];
                baseW = Math.min(childWidths[0] + DuotoneUI.dpf(ctx, 8f), DuotoneUI.dpf(ctx, 136f));
            } else {
                float p = Math.max(-0.22f, Math.min(visibleCount - 1 + 0.22f, pos));
                if (p <= 0f) {
                    float step = childCenters[1] - childCenters[0];
                    cx = childCenters[0] + p * step;
                    baseW = childWidths[0];
                } else if (p >= visibleCount - 1) {
                    float step = childCenters[visibleCount - 1] - childCenters[visibleCount - 2];
                    cx = childCenters[visibleCount - 1] + (p - (visibleCount - 1)) * step;
                    baseW = childWidths[visibleCount - 1];
                } else {
                    int i0 = (int) Math.floor(p);
                    int i1 = Math.min(visibleCount - 1, i0 + 1);
                    float f = p - i0;
                    cx = childCenters[i0] + (childCenters[i1] - childCenters[i0]) * f;
                    baseW = childWidths[i0] + (childWidths[i1] - childWidths[i0]) * f;
                }
                float maxPillW = Math.max(DuotoneUI.dpf(ctx, 88f), dockRect.width() / visibleCount + DuotoneUI.dpf(ctx, 10f));
                maxPillW = Math.min(maxPillW, DuotoneUI.dpf(ctx, 136f));
                baseW = Math.min(maxPillW, Math.max(DuotoneUI.dpf(ctx, 64f), baseW + DuotoneUI.dpf(ctx, 8f)));
            }

            float velStretch = Math.min(0.32f, Math.abs(velocity) * 0.030f);
            float swellScaleW = (style == 2 ? 0.075f : 0.030f) * lift;
            float lensW = baseW * (1f + swellScaleW + velStretch);
            lensW = Math.min(lensW, dockRect.width() - DuotoneUI.dpf(ctx, 4f));

            // Rest inset inside capsule = 3.5dp; when lifted, Liquid Glass pops outside dockRect top & bottom!
            float restInsetV = DuotoneUI.dpf(ctx, 3.5f);
            float maxSwell = style == 2 ? DuotoneUI.dpf(ctx, 8.6f) : DuotoneUI.dpf(ctx, 2.0f);
            float swellV = maxSwell * lift;
            float top = dockRect.top + restInsetV - swellV;
            float bot = dockRect.bottom - restInsetV + swellV;

            float halfW = lensW * 0.5f;
            float minCx = dockRect.left + halfW + DuotoneUI.dpf(ctx, style == 2 ? 0f : 3f);
            float maxCx = dockRect.right - halfW - DuotoneUI.dpf(ctx, style == 2 ? 0f : 3f);
            if (minCx <= maxCx) {
                cx = Math.max(minCx, Math.min(maxCx, cx));
            } else {
                cx = dockRect.centerX();
            }

            lensRect.set(cx - halfW, top, cx + halfW, bot);
            lensRadius = Math.max(1f, (bot - top) * 0.5f);
            return true;
        }
    }

    private static final class GlassBarDrawable extends Drawable {
        private final DockController ctrl;
        private final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint sheenPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint rimPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint shadowHaloPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint lensFillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint lensSpecPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF haloRect = new RectF();
        private final Rect dirtyOut = new Rect();

        GlassBarDrawable(DockController ctrl) {
            this.ctrl = ctrl;
            fillPaint.setStyle(Paint.Style.FILL);
            sheenPaint.setStyle(Paint.Style.FILL);
            rimPaint.setStyle(Paint.Style.STROKE);
            shadowHaloPaint.setStyle(Paint.Style.FILL);
            lensFillPaint.setStyle(Paint.Style.FILL);
            lensSpecPaint.setStyle(Paint.Style.FILL);
        }

        @Override
        public Rect getDirtyBounds() {
            Rect b = getBounds();
            ViewGroup bar = ctrl.barRef.get();
            int pad = bar != null ? DuotoneUI.dp(bar.getContext(), 14f) : 42;
            dirtyOut.set(b.left - pad, b.top - pad, b.right + pad, b.bottom + pad);
            return dirtyOut;
        }

        @Override
        public void draw(Canvas canvas) {
            ModPrefs.Palette pal = ctrl.pal;
            ViewGroup bar = ctrl.barRef.get();
            if (pal == null || bar == null) return;
            Rect b = getBounds();
            int w = b.width();
            int h = b.height();
            if (w <= 0 || h <= 0) return;

            Context ctx = bar.getContext();
            boolean hasLens = ctrl.updateGeometry(w, h);
            RectF dock = ctrl.dockRect;
            float dockR = dock.height() * 0.5f;

            // 1. Floating Frosted Glass Capsule Base
            int dockColor;
            if (ctrl.style == 2) {
                int minA = Math.max(206, Math.min(240, ctrl.cardAlpha));
                int surf = ModPrefs.applyAlpha(pal.surface, minA);
                int glassTarget = pal.dark ? Color.argb(minA, 20, 22, 30) : Color.argb(minA, 243, 245, 250);
                dockColor = blendColor(glassTarget, surf, 0.30f);
            } else {
                dockColor = ModPrefs.applyAlpha(pal.surface, Math.max(198, ctrl.cardAlpha));
            }
            fillPaint.setColor(dockColor);
            canvas.drawRoundRect(dock, dockR, dockR, fillPaint);

            // Upper glass surface sheen across outer dock
            sheenPaint.setShader(new LinearGradient(
                    0f, dock.top, 0f, dock.bottom,
                    new int[]{
                            pal.dark ? 0x26FFFFFF : 0x62FFFFFF,
                            pal.dark ? 0x06FFFFFF : 0x0AFFFFFF,
                            pal.dark ? 0x10FFFFFF : 0x24DCE4F2
                    },
                    new float[]{0f, 0.45f, 1f},
                    Shader.TileMode.CLAMP
            ));
            canvas.drawRoundRect(dock, dockR, dockR, sheenPaint);
            sheenPaint.setShader(null);

            // Outer capsule rim stroke
            rimPaint.setStrokeWidth(DuotoneUI.dpf(ctx, ctrl.style == 2 ? 1.15f : 1.0f));
            rimPaint.setShader(new LinearGradient(
                    0f, dock.top, 0f, dock.bottom,
                    new int[]{
                            pal.dark ? 0x58FFFFFF : 0xFFFFFFFF,
                            pal.dark ? 0x16FFFFFF : 0x45B8C4DA,
                            pal.dark ? 0x2CFFFFFF : 0x76FFFFFF
                    },
                    new float[]{0f, 0.5f, 1f},
                    Shader.TileMode.CLAMP
            ));
            canvas.drawRoundRect(dock, dockR, dockR, rimPaint);
            rimPaint.setShader(null);

            if (!hasLens) return;

            // 2. Soft Ambient Cushion Behind Lifted Droplet (works consistently on API 26+)
            float liftClamped = Math.max(0f, Math.min(1f, ctrl.lift));
            if (ctrl.style == 2 && liftClamped > 0.02f) {
                float dHalo = DuotoneUI.dpf(ctx, 5f) * liftClamped;
                haloRect.set(
                        ctrl.lensRect.left - dHalo,
                        ctrl.lensRect.top - dHalo * 0.45f,
                        ctrl.lensRect.right + dHalo,
                        ctrl.lensRect.bottom + dHalo * 0.85f
                );
                shadowHaloPaint.setColor(Color.argb(Math.round((pal.dark ? 48f : 28f) * liftClamped), 10, 12, 22));
                canvas.drawRoundRect(haloRect, haloRect.height() * 0.5f, haloRect.height() * 0.5f, shadowHaloPaint);

                haloRect.inset(dHalo * 0.45f, dHalo * 0.45f);
                shadowHaloPaint.setColor(Color.argb(Math.round((pal.dark ? 54f : 32f) * liftClamped), 8, 10, 18));
                canvas.drawRoundRect(haloRect, haloRect.height() * 0.5f, haloRect.height() * 0.5f, shadowHaloPaint);
            }

            // 3. Crystalline Lens Interior Fill
            if (ctrl.style == 2) {
                int restFill = pal.dark ? 0x20FFFFFF : 0x1C8B97B8;
                int activeFill = pal.dark ? 0x30FFFFFF : 0x4EFFFFFF;
                lensFillPaint.setColor(blendColor(restFill, activeFill, liftClamped));
            } else {
                int restM3 = ModPrefs.applyAlpha(pal.accent, pal.dark ? 52 : 38);
                int activeM3 = ModPrefs.applyAlpha(pal.accent, pal.dark ? 78 : 62);
                lensFillPaint.setColor(blendColor(restM3, activeM3, liftClamped));
            }
            canvas.drawRoundRect(ctrl.lensRect, ctrl.lensRadius, ctrl.lensRadius, lensFillPaint);

            // 4. Internal Lens Specular Dome Shine + Subtle Accent Bounce
            int topAlpha = ctrl.style == 2
                    ? Math.round((pal.dark ? 50f : 72f) + 64f * liftClamped)
                    : Math.round(28f + 32f * liftClamped);
            int botAccentAlpha = ctrl.style == 2 ? Math.round(32f * liftClamped) : 0;
            lensSpecPaint.setShader(new LinearGradient(
                    0f, ctrl.lensRect.top, 0f, ctrl.lensRect.bottom,
                    new int[]{
                            Color.argb(topAlpha, 255, 255, 255),
                            Color.argb(Math.round(8f + 10f * liftClamped), 255, 255, 255),
                            Color.argb(botAccentAlpha, Color.red(pal.accent), Color.green(pal.accent), Color.blue(pal.accent))
                    },
                    new float[]{0f, 0.52f, 1f},
                    Shader.TileMode.CLAMP
            ));
            canvas.drawRoundRect(ctrl.lensRect, ctrl.lensRadius, ctrl.lensRadius, lensSpecPaint);
            lensSpecPaint.setShader(null);
        }

        @Override
        public void setAlpha(int alpha) {}

        @Override
        public void setColorFilter(ColorFilter colorFilter) {}

        @Override
        @SuppressWarnings("deprecation")
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }

    private static final class GlassForegroundDrawable extends Drawable {
        private final DockController ctrl;
        private final Paint domeGlazePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint chromaPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint innerRimPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF innerRect = new RectF();
        private final Matrix sweepMatrix = new Matrix();
        private final Rect dirtyOut = new Rect();

        GlassForegroundDrawable(DockController ctrl) {
            this.ctrl = ctrl;
            domeGlazePaint.setStyle(Paint.Style.FILL);
            chromaPaint.setStyle(Paint.Style.STROKE);
            innerRimPaint.setStyle(Paint.Style.STROKE);
        }

        @Override
        public Rect getDirtyBounds() {
            Rect b = getBounds();
            ViewGroup bar = ctrl.barRef.get();
            int pad = bar != null ? DuotoneUI.dp(bar.getContext(), 14f) : 42;
            dirtyOut.set(b.left - pad, b.top - pad, b.right + pad, b.bottom + pad);
            return dirtyOut;
        }

        @Override
        public void draw(Canvas canvas) {
            ModPrefs.Palette pal = ctrl.pal;
            ViewGroup bar = ctrl.barRef.get();
            if (pal == null || bar == null || !ctrl.isActive()) return;
            if (ctrl.lensRect.width() <= 0f || ctrl.lensRect.height() <= 0f) return;

            Context ctx = bar.getContext();
            RectF lr = ctrl.lensRect;
            float r = ctrl.lensRadius;
            float liftClamped = Math.max(0f, Math.min(1f, ctrl.lift));

            if (ctrl.style == 2) {
                // Ultra-clean upper arc glass glaze over active lens without muddying center icon/text
                if (liftClamped > 0.03f) {
                    domeGlazePaint.setShader(new LinearGradient(
                            0f, lr.top, 0f, lr.bottom,
                            new int[]{
                                    Color.argb(Math.round(52f * liftClamped), 255, 255, 255),
                                    0x00FFFFFF,
                                    0x00FFFFFF,
                                    Color.argb(Math.round(24f * liftClamped), 255, 255, 255)
                            },
                            new float[]{0f, 0.28f, 0.78f, 1f},
                            Shader.TileMode.CLAMP
                    ));
                    canvas.drawRoundRect(lr, r, r, domeGlazePaint);
                    domeGlazePaint.setShader(null);

                    // Signature iOS 26 Prismatic Chromatic Dispersion Rim
                    int alpha = Math.min(255, Math.round(230f * liftClamped));
                    int[] chroma = new int[]{
                            Color.argb(alpha, 255, 255, 255),   // top pure specular white (12 o'clock)
                            Color.argb(alpha, 78, 224, 255),    // vibrant cyan
                            Color.argb(alpha, 178, 126, 255),   // violet dispersion
                            Color.argb(Math.round(alpha * 0.85f), 255, 244, 214), // bottom warm bounce
                            Color.argb(alpha, 255, 162, 62),    // amber gold
                            Color.argb(alpha, 82, 224, 255),    // cyan shoulder
                            Color.argb(alpha, 255, 255, 255)    // wrap top white
                    };
                    float[] stops = new float[]{0f, 0.14f, 0.32f, 0.50f, 0.68f, 0.85f, 1f};
                    float cx = lr.centerX();
                    float cy = lr.centerY();
                    SweepGradient sweep = new SweepGradient(cx, cy, chroma, stops);
                    sweepMatrix.reset();
                    sweepMatrix.setRotate(-90f + (ctrl.pos - 1.5f) * 24f, cx, cy);
                    sweep.setLocalMatrix(sweepMatrix);

                    chromaPaint.setStrokeWidth(DuotoneUI.dpf(ctx, 1.35f + 0.90f * liftClamped));
                    chromaPaint.setShader(sweep);
                    canvas.drawRoundRect(lr, r, r, chromaPaint);
                    chromaPaint.setShader(null);

                    // Crisp secondary inner white top bevel
                    float bevel = DuotoneUI.dpf(ctx, 0.9f);
                    innerRect.set(lr.left + bevel, lr.top + bevel, lr.right - bevel, lr.bottom - bevel);
                    innerRimPaint.setStrokeWidth(DuotoneUI.dpf(ctx, 0.85f));
                    innerRimPaint.setShader(new LinearGradient(
                            0f, innerRect.top, 0f, innerRect.bottom,
                            Color.argb(Math.round(145f * liftClamped), 255, 255, 255),
                            0x00FFFFFF,
                            Shader.TileMode.CLAMP
                    ));
                    canvas.drawRoundRect(innerRect, Math.max(1f, r - bevel), Math.max(1f, r - bevel), innerRimPaint);
                    innerRimPaint.setShader(null);
                } else {
                    // At rest: crisp recessed bevel rim
                    chromaPaint.setStrokeWidth(DuotoneUI.dpf(ctx, 0.9f));
                    chromaPaint.setShader(new LinearGradient(
                            0f, lr.top, 0f, lr.bottom,
                            pal.dark ? 0x38FFFFFF : 0x70FFFFFF,
                            pal.dark ? 0x0CFFFFFF : 0x22687898,
                            Shader.TileMode.CLAMP
                    ));
                    canvas.drawRoundRect(lr, r, r, chromaPaint);
                    chromaPaint.setShader(null);
                }
            } else {
                // M3 Capsule clean accent stroke
                chromaPaint.setStrokeWidth(DuotoneUI.dpf(ctx, 1.0f));
                chromaPaint.setShader(null);
                chromaPaint.setColor(ModPrefs.applyAlpha(pal.accent, Math.round(62f + 68f * liftClamped)));
                canvas.drawRoundRect(lr, r, r, chromaPaint);
            }
        }

        @Override
        public void setAlpha(int alpha) {}

        @Override
        public void setColorFilter(ColorFilter colorFilter) {}

        @Override
        @SuppressWarnings("deprecation")
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }

    // =========================================================================
    // LIQUID GLASS 2.0 IN CHAT (Input Capsule, Frosted Toolbar & Bubble Studio)
    // =========================================================================

    private static final int TAG_CHAT_INPUT_STYLED = 0x7f610081;
    private static final int TAG_CHAT_HEADER_STYLED = 0x7f610082;
    private static final java.util.WeakHashMap<Drawable, BubbleShaderCache> BUBBLE_CACHE = new java.util.WeakHashMap<>();

    private static final class BubbleShaderCache {
        int w, h, style, cfgVer;
        boolean outgoing;
        Shader fillShader;
        Shader rimShader;
    }

    public static void styleChatInputBar(final View writeRoot) {
        if (writeRoot == null) return;
        try {
            final Context ctx = writeRoot.getContext();
            if (ctx == null) return;
            if (!ModPrefs.getBool(ctx, "chat_liquid_input", true)) return;
            if (Boolean.TRUE.equals(writeRoot.getTag(TAG_CHAT_INPUT_STYLED))) return;
            writeRoot.setTag(TAG_CHAT_INPUT_STYLED, Boolean.TRUE);

            writeRoot.post(new Runnable() {
                @Override
                public void run() {
                    applyChatInputCapsuleNow(writeRoot);
                }
            });
        } catch (Throwable ignored) {}
    }

    private static void applyChatInputCapsuleNow(final View writeRoot) {
        if (writeRoot == null) return;
        try {
            final Context ctx = writeRoot.getContext();
            if (ctx == null || !ModPrefs.getBool(ctx, "chat_liquid_input", true)) return;
            final HerTheme theme = HerTheme.resolve(ctx);
            final float d = ctx.getResources().getDisplayMetrics().density;

            disableParentClipping(writeRoot);

            ViewGroup.LayoutParams rawLp = writeRoot.getLayoutParams();
            if (rawLp instanceof ViewGroup.MarginLayoutParams) {
                ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) rawLp;
                int mh = Math.round(10f * d);
                int mb = Math.round(6f * d);
                if (mlp.leftMargin != mh || mlp.rightMargin != mh || mlp.bottomMargin < mb) {
                    mlp.leftMargin = mh;
                    mlp.rightMargin = mh;
                    mlp.bottomMargin = Math.max(mlp.bottomMargin, mb);
                    writeRoot.setLayoutParams(mlp);
                }
            }

            final float radiusPx = 26f * d;
            final float[] focusGlow = new float[]{0f};
            final HerMotion.Spring focusSpring = new HerMotion.Spring(0f).configure(420f, 0.72f);

            final Drawable capsuleBg = new Drawable() {
                private final Paint fillP = new Paint(Paint.ANTI_ALIAS_FLAG);
                private final Paint sheenP = new Paint(Paint.ANTI_ALIAS_FLAG);
                private final Paint rimP = new Paint(Paint.ANTI_ALIAS_FLAG);
                private final RectF box = new RectF();
                private final RectF sheenBox = new RectF();

                {
                    fillP.setStyle(Paint.Style.FILL);
                    sheenP.setStyle(Paint.Style.FILL);
                    rimP.setStyle(Paint.Style.STROKE);
                }

                @Override
                public void draw(Canvas canvas) {
                    Rect b = getBounds();
                    if (b.width() <= 0 || b.height() <= 0) return;
                    float inset = Math.max(1f, 0.8f * d);
                    box.set(b.left + inset, b.top + inset, b.right - inset, b.bottom - inset);
                    float r = Math.min(radiusPx, box.height() * 0.5f);

                    int alpha = theme.isDark ? 222 : 236;
                    int topFill = ModPrefs.applyAlpha(HerTheme.blend(theme.surfaceElevated, theme.primaryContainer, 0.22f), alpha);
                    int botFill = ModPrefs.applyAlpha(theme.surfaceCard, Math.min(250, alpha + 10));
                    fillP.setShader(new LinearGradient(0f, box.top, 0f, box.bottom, topFill, botFill, Shader.TileMode.CLAMP));
                    canvas.drawRoundRect(box, r, r, fillP);
                    fillP.setShader(null);

                    sheenBox.set(box.left + d * 2f, box.top + d * 0.8f, box.right - d * 2f, box.top + box.height() * 0.46f);
                    int sheenAlpha = theme.isDark ? 30 : 120;
                    sheenP.setShader(new LinearGradient(0f, sheenBox.top, 0f, sheenBox.bottom,
                            Color.argb(sheenAlpha, 255, 255, 255), 0x00FFFFFF, Shader.TileMode.CLAMP));
                    canvas.drawRoundRect(sheenBox, r, r, sheenP);
                    sheenP.setShader(null);

                    float fg = Math.max(0f, Math.min(1f, focusGlow[0]));
                    rimP.setStrokeWidth(Math.max(1.5f, (1.05f + 0.55f * fg) * d));
                    int rimTop = HerTheme.blend(theme.isDark ? 0x48FFFFFF : 0x90FFFFFF, theme.primaryAccent, 0.35f + 0.45f * fg);
                    int rimBot = HerTheme.blend(theme.strokeSubtle, theme.primaryAccent, 0.20f + 0.40f * fg);
                    rimP.setShader(new LinearGradient(box.left, box.top, box.right, box.bottom, rimTop, rimBot, Shader.TileMode.CLAMP));
                    canvas.drawRoundRect(box, r, r, rimP);
                    rimP.setShader(null);
                }

                @Override public void setAlpha(int a) {}
                @Override public void setColorFilter(ColorFilter cf) {}
                @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
            };

            focusSpring.setListener(new HerMotion.SpringUpdateListener() {
                @Override
                public void onSpringUpdate(float value, float velocity) {
                    focusGlow[0] = value;
                    capsuleBg.invalidateSelf();
                }
            });

            writeRoot.setBackground(capsuleBg);
            writeRoot.setElevation(9f * d);
            writeRoot.setOutlineProvider(new ViewOutlineProvider() {
                @Override
                public void getOutline(View v, Outline outline) {
                    int w = v.getWidth(), h = v.getHeight();
                    if (w > 0 && h > 0) {
                        outline.setRoundRect(0, 0, w, h, Math.min(radiusPx, h * 0.5f));
                    }
                }
            });
            writeRoot.setClipToOutline(true);

            if (writeRoot instanceof ViewGroup) {
                clearOpaqueInputChildren((ViewGroup) writeRoot, focusSpring, 0);
            }
        } catch (Throwable ignored) {}
    }

    private static void clearOpaqueInputChildren(ViewGroup vg, final HerMotion.Spring focusSpring, int depth) {
        if (vg == null || depth > 4) return;
        for (int i = 0, n = vg.getChildCount(); i < n; i++) {
            View c = vg.getChildAt(i);
            if (c == null) continue;
            if (depth <= 1 && c instanceof ViewGroup) {
                c.setBackground(null);
            }
            if (c instanceof android.widget.EditText) {
                c.setOnFocusChangeListener(new View.OnFocusChangeListener() {
                    @Override
                    public void onFocusChange(View v, boolean hasFocus) {
                        focusSpring.animateTo(hasFocus ? 1f : 0f);
                    }
                });
            } else if (c instanceof ViewGroup) {
                clearOpaqueInputChildren((ViewGroup) c, focusSpring, depth + 1);
            }
        }
    }

    public static void styleChatToolbar(final View toolbar) {
        if (toolbar == null) return;
        try {
            final Context ctx = toolbar.getContext();
            if (ctx == null || !ModPrefs.getBool(ctx, "chat_liquid_header", true)) return;
            final HerTheme theme = HerTheme.resolve(ctx);
            final float d = ctx.getResources().getDisplayMetrics().density;
            if (Boolean.TRUE.equals(toolbar.getTag(TAG_CHAT_HEADER_STYLED))) {
                toolbar.invalidate();
                return;
            }
            toolbar.setTag(TAG_CHAT_HEADER_STYLED, Boolean.TRUE);
            toolbar.setBackground(new Drawable() {
                private final Paint fillP = new Paint(Paint.ANTI_ALIAS_FLAG);
                private final Paint lineP = new Paint(Paint.ANTI_ALIAS_FLAG);
                @Override
                public void draw(Canvas canvas) {
                    Rect b = getBounds();
                    if (b.width() <= 0 || b.height() <= 0) return;
                    HerTheme t = HerTheme.resolve(ctx);
                    int alpha = t.isDark ? 218 : 234;
                    int topC = ModPrefs.applyAlpha(t.surfaceElevated, alpha);
                    int botC = ModPrefs.applyAlpha(HerTheme.blend(t.surfaceCard, t.primaryContainer, 0.12f), alpha);
                    fillP.setStyle(Paint.Style.FILL);
                    fillP.setShader(new LinearGradient(0f, b.top, 0f, b.bottom, topC, botC, Shader.TileMode.CLAMP));
                    canvas.drawRect(b, fillP);
                    fillP.setShader(null);

                    lineP.setStyle(Paint.Style.STROKE);
                    lineP.setStrokeWidth(Math.max(1.5f, 1.0f * d));
                    lineP.setColor(t.strokeSubtle);
                    float y = b.bottom - lineP.getStrokeWidth() * 0.5f;
                    canvas.drawLine(b.left, y, b.right, y, lineP);
                }
                @Override public void setAlpha(int a) {}
                @Override public void setColorFilter(ColorFilter cf) {}
                @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
            });
        } catch (Throwable ignored) {}
    }

    public static float resolveMainBubbleRadius(float defaultPx) {
        try {
            Context ctx = Boot.app;
            if (ctx == null) return ModTheme.getBubbleMainRadiusPx(defaultPx);
            int customDp = ModPrefs.getInt(ctx, "bubble_radius_dp", -1);
            if (customDp >= 6 && customDp <= 28) {
                return customDp * ctx.getResources().getDisplayMetrics().density;
            }
        } catch (Throwable ignored) {}
        return ModTheme.getBubbleMainRadiusPx(defaultPx);
    }

    public static float resolveSmallBubbleRadius(float defaultPx) {
        try {
            Context ctx = Boot.app;
            if (ctx != null && !ModPrefs.getBool(ctx, "bubble_tails", true)) {
                return resolveMainBubbleRadius(defaultPx * 2.6f);
            }
        } catch (Throwable ignored) {}
        return ModTheme.getBubbleSmallRadiusPx(defaultPx);
    }

    public static String bubbleStyleName(int style) {
        switch (style) {
            case 1: return "Expressive Tonal";
            case 2: return "Aurora Градиент";
            case 3: return "Liquid Glass";
            default: return "Классический";
        }
    }

    /** Custom Bubble Studio renderer hooked into w3b.draw(). Returns true if custom bubble was drawn. */
    public static boolean drawCustomBubble(Drawable w3b, Canvas canvas, Path path, Paint basePaint, boolean isOutgoing, int alpha) {
        if (w3b == null || canvas == null || path == null || basePaint == null) return false;
        try {
            Context ctx = Boot.app;
            if (ctx == null) return false;
            int style = ModPrefs.getInt(ctx, "bubble_style", 0);
            if (style <= 0) return false;

            Rect b = w3b.getBounds();
            int w = b.width();
            int h = b.height();
            if (w <= 0 || h <= 0) return false;

            HerTheme theme = HerTheme.resolve(ctx);
            int cfgVer = ModPrefs.getConfigVersion();
            BubbleShaderCache cache;
            synchronized (BUBBLE_CACHE) {
                cache = BUBBLE_CACHE.get(w3b);
                if (cache == null) {
                    cache = new BubbleShaderCache();
                    BUBBLE_CACHE.put(w3b, cache);
                }
            }
            if (cache.fillShader == null || cache.w != w || cache.h != h || cache.style != style
                    || cache.outgoing != isOutgoing || cache.cfgVer != cfgVer) {
                cache.w = w;
                cache.h = h;
                cache.style = style;
                cache.outgoing = isOutgoing;
                cache.cfgVer = cfgVer;
                buildBubbleShaders(theme, b, style, isOutgoing, cache);
            }

            basePaint.setStyle(Paint.Style.FILL);
            basePaint.setShader(cache.fillShader);
            basePaint.setAlpha(alpha);
            canvas.drawPath(path, basePaint);
            basePaint.setShader(null);

            if (cache.rimShader != null) {
                float d = ctx.getResources().getDisplayMetrics().density;
                basePaint.setStyle(Paint.Style.STROKE);
                basePaint.setStrokeWidth(Math.max(1.4f, 1.0f * d));
                basePaint.setShader(cache.rimShader);
                basePaint.setAlpha(Math.min(255, alpha));
                canvas.drawPath(path, basePaint);
                basePaint.setShader(null);
                basePaint.setStyle(Paint.Style.FILL);
            }
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static void buildBubbleShaders(HerTheme theme, Rect b, int style, boolean isOutgoing, BubbleShaderCache out) {
        out.rimShader = null;
        if (style == 1) {
            // Expressive Tonal
            int c1 = isOutgoing
                    ? HerTheme.blend(theme.primaryAccent, 0xFFFFFFFF, theme.isDark ? 0.08f : 0.04f)
                    : theme.surfaceElevated;
            int c2 = isOutgoing
                    ? HerTheme.blend(theme.primaryAccent, theme.primaryContainer, theme.isDark ? 0.34f : 0.18f)
                    : theme.surfaceCard;
            out.fillShader = new LinearGradient(b.left, b.top, b.right, b.bottom, c1, c2, Shader.TileMode.CLAMP);
            if (!isOutgoing) {
                out.rimShader = new LinearGradient(b.left, b.top, b.left, b.bottom,
                        theme.strokeSubtle, 0x10FFFFFF, Shader.TileMode.CLAMP);
            }
        } else if (style == 2) {
            // Aurora Multi-Stop Gradient
            if (isOutgoing) {
                float[] hsv = new float[3];
                Color.colorToHSV(theme.primaryAccent | 0xFF000000, hsv);
                float[] shifted = new float[]{(hsv[0] + 38f) % 360f, Math.min(1f, hsv[1] * 1.08f), Math.max(0.35f, hsv[2] * 0.92f)};
                int cMid = theme.primaryAccent;
                int cEnd = Color.HSVToColor(0xFF, shifted);
                int cStart = HerTheme.blend(theme.primaryAccent, 0xFFFFFFFF, 0.16f);
                out.fillShader = new LinearGradient(b.left, b.top, b.right, b.bottom,
                        new int[]{cStart, cMid, cEnd}, new float[]{0f, 0.52f, 1f}, Shader.TileMode.CLAMP);
            } else {
                int c1 = HerTheme.blend(theme.surfaceElevated, theme.primaryContainer, 0.14f);
                int c2 = theme.surfaceCard;
                out.fillShader = new LinearGradient(b.left, b.top, b.right, b.bottom, c1, c2, Shader.TileMode.CLAMP);
            }
        } else {
            // Style 3: Liquid Glass Specular Rim
            int baseA = theme.isDark ? 196 : 220;
            int c1 = isOutgoing
                    ? ModPrefs.applyAlpha(HerTheme.blend(theme.primaryAccent, 0xFFFFFFFF, 0.18f), baseA)
                    : ModPrefs.applyAlpha(theme.surfaceElevated, baseA);
            int c2 = isOutgoing
                    ? ModPrefs.applyAlpha(HerTheme.blend(theme.primaryAccent, theme.surfaceCard, 0.28f), Math.min(242, baseA + 18))
                    : ModPrefs.applyAlpha(theme.surfaceCard, Math.min(244, baseA + 18));
            out.fillShader = new LinearGradient(b.left, b.top, b.right, b.bottom, c1, c2, Shader.TileMode.CLAMP);
            int rimTop = isOutgoing ? 0x7AFFFFFF : (theme.isDark ? 0x44FFFFFF : 0x88FFFFFF);
            int rimMid = ModPrefs.applyAlpha(theme.primaryAccent, 76);
            int rimBot = isOutgoing ? 0x26FFFFFF : theme.strokeSubtle;
            out.rimShader = new LinearGradient(b.left, b.top, b.right, b.bottom,
                    new int[]{rimTop, rimMid, rimBot}, new float[]{0f, 0.55f, 1f}, Shader.TileMode.CLAMP);
        }
    }
}
