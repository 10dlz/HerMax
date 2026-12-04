package her.mod;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Region;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.SystemClock;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.ViewParent;
import android.view.WindowInsets;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * HerMax 2.5 True 1:1 iOS 26 Liquid Glass Optical Lens Dock (yqc)
 * + Liquid Glass 2.0 Chat Input Capsule, Frosted Toolbar & Bubble Studio.
 */
public final class ModGlass {
    public static final String KEY_HIDE_CALLS_TAB = "hide_calls_tab";
    public static final String KEY_HIDE_CONTACTS_TAB = "hide_contacts_tab";

    private static final int TAG_OUTLINE = 0x7f610010;
    private static final int TAG_LAST_STYLE = 0x7f610011;
    private static final int TAG_LAST_SEL = 0x7f610031;
    private static final int TAG_DOCK_CTRL = 0x7f610032;

    private static final int ID_TAB_ICON = 0x7f09042d;
    private static final int ID_TAB_LABEL = 0x7f09042e;

    private static final float DOCK_HEIGHT_DP = 62f;
    private static final float RUNWAY_V_DP = 13f;
    private static final float RUNWAY_H_DP = 8f;
    private static final float SCREEN_MARGIN_H_DP = 12f;

    private static volatile Method cachedSuperDispatchDraw;
    private static volatile Method cachedY51Refresh;

    private ModGlass() {}

    /**
     * Hooked at top of yqc.onMeasure(II)V.
     * Returns exact View height in px (62dp dock + 26dp transparent lens runway) when capsule/glass is active,
     * or -1 to fall back to MAX's original onMeasure in Classic mode.
     */
    public static int measureBottomBarHeight(View bar) {
        if (bar == null) return -1;
        try {
            Context ctx = bar.getContext();
            if (ctx == null) return -1;
            int barStyle = ModPrefs.getBarStyle(ctx);
            if (barStyle != 1 && barStyle != 2) return -1;

            float d = ctx.getResources().getDisplayMetrics().density;
            int padV = Math.round(RUNWAY_V_DP * d);
            int padH = Math.round((RUNWAY_H_DP + 4f) * d);
            if (bar.getPaddingLeft() != padH || bar.getPaddingTop() != padV
                    || bar.getPaddingRight() != padH || bar.getPaddingBottom() != padV) {
                bar.setPadding(padH, padV, padH, padV);
            }
            if (bar instanceof ViewGroup) {
                normalizeDockChildrenLayout((ViewGroup) bar, d);
            }
            return Math.round((DOCK_HEIGHT_DP + RUNWAY_V_DP * 2f) * d);
        } catch (Throwable ignored) {
            return -1;
        }
    }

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

            if (barStyle == 1 || barStyle == 2) {
                disableParentClipping(bar);
                bar.setWillNotDraw(false);
                bar.setElevation(0f);
                bar.setOutlineProvider(null);
                bar.setClipToOutline(false);
                if (bar.getBackground() != null) {
                    bar.setBackground(null);
                }
                if (Build.VERSION.SDK_INT >= 23 && bar.getForeground() != null) {
                    bar.setForeground(null);
                }

                int padV = Math.round(RUNWAY_V_DP * d);
                int padH = Math.round((RUNWAY_H_DP + 4f) * d);
                if (bar.getPaddingLeft() != padH || bar.getPaddingTop() != padV
                        || bar.getPaddingRight() != padH || bar.getPaddingBottom() != padV) {
                    bar.setPadding(padH, padV, padH, padV);
                }

                if (bar instanceof ViewGroup) {
                    normalizeDockChildrenLayout((ViewGroup) bar, d);
                    fixDockLabelsRecursively((ViewGroup) bar, d);
                }

                int totalH = Math.round((DOCK_HEIGHT_DP + RUNWAY_V_DP * 2f) * d);
                if (bar.getMinimumHeight() != totalH) {
                    bar.setMinimumHeight(totalH);
                }

                ViewGroup.LayoutParams lp = bar.getLayoutParams();
                if (lp instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
                    int hm = Math.round(SCREEN_MARGIN_H_DP * d);
                    // Because dockRect sits RUNWAY_V_DP (13dp) above bar.bottom, subtracting 3dp leaves a crisp 10dp float above nav bar.
                    int bm = Math.max(0, navBottom - Math.round(3f * d));
                    boolean changed = false;
                    if (mlp.leftMargin != hm) { mlp.leftMargin = hm; changed = true; }
                    if (mlp.rightMargin != hm) { mlp.rightMargin = hm; changed = true; }
                    if (mlp.bottomMargin != bm) { mlp.bottomMargin = bm; changed = true; }
                    if (mlp.height > 0 && mlp.height != totalH) { mlp.height = totalH; changed = true; }
                    if (changed) bar.setLayoutParams(mlp);
                }

                DockController ctrl = getOrCreateController(bar);
                ctrl.configure(barStyle, pal, cardAlpha);

                String sig = barStyle + ":" + pal.dark + ":" + pal.surface + ":" + pal.accent + ":" + cardAlpha;
                if (!sig.equals(bar.getTag(TAG_LAST_STYLE))) {
                    bar.setTag(TAG_LAST_STYLE, sig);
                    ctrl.markSurfacesDirty();
                }

                ctrl.syncSelectionFromBar(false);
                bar.invalidate();
            } else {
                Object existingCtrl = bar.getTag(TAG_DOCK_CTRL);
                if (existingCtrl instanceof DockController) {
                    ((DockController) existingCtrl).deactivate();
                }
                bar.setTag(TAG_OUTLINE, null);
                bar.setElevation(0f);
                bar.setOutlineProvider(ViewOutlineProvider.BACKGROUND);
                bar.setClipToOutline(false);
                bar.setMinimumHeight(0);
                if (Build.VERSION.SDK_INT >= 23 && bar.getForeground() != null) {
                    bar.setForeground(null);
                }

                if (bar.getPaddingBottom() != navBottom) {
                    bar.setPadding(bar.getPaddingLeft(), 0, bar.getPaddingRight(), navBottom);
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

    /** Hooked in yqc.dispatchDraw(Canvas). Returns true if custom Liquid Glass dock rendered the entire frame. */
    public static boolean dispatchDrawBottomBar(View bar, Canvas canvas) {
        if (bar == null || canvas == null) return false;
        try {
            Object tag = bar.getTag(TAG_DOCK_CTRL);
            if (!(tag instanceof DockController)) return false;
            DockController ctrl = (DockController) tag;
            if (!ctrl.isActive()) return false;
            return ctrl.dispatchDraw(canvas);
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static void invokeSuperDispatchDraw(View bar, Canvas canvas) {
        if (bar == null || canvas == null) return;
        try {
            Method m = cachedSuperDispatchDraw;
            if (m == null) {
                m = bar.getClass().getMethod("superDispatchDraw", Canvas.class);
                m.setAccessible(true);
                cachedSuperDispatchDraw = m;
            }
            m.invoke(bar, canvas);
        } catch (Throwable ignored) {}
    }

    private static void invokeTabRefresh(View tabView) {
        if (tabView == null) return;
        try {
            Method m = cachedY51Refresh;
            if (m == null) {
                m = tabView.getClass().getMethod("w");
                m.setAccessible(true);
                cachedY51Refresh = m;
            }
            m.invoke(tabView);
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
                    ctrl.markTabsDirty();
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

    private static void normalizeDockChildrenLayout(ViewGroup bar, float d) {
        int n = bar.getChildCount();
        int visible = 0;
        int padTop = Math.round(5f * d);
        for (int i = 0; i < n; i++) {
            View ch = bar.getChildAt(i);
            if (ch == null) continue;
            if (ch.getVisibility() == View.VISIBLE) {
                visible++;
                ViewGroup.LayoutParams lp = ch.getLayoutParams();
                if (lp instanceof LinearLayout.LayoutParams) {
                    LinearLayout.LayoutParams llp = (LinearLayout.LayoutParams) lp;
                    boolean dirty = false;
                    if (llp.topMargin != 0) { llp.topMargin = 0; dirty = true; }
                    if (llp.bottomMargin != 0) { llp.bottomMargin = 0; dirty = true; }
                    if (llp.leftMargin != 0) { llp.leftMargin = 0; dirty = true; }
                    if (llp.rightMargin != 0) { llp.rightMargin = 0; dirty = true; }
                    if (llp.width != 0) { llp.width = 0; dirty = true; }
                    if (llp.height != ViewGroup.LayoutParams.MATCH_PARENT) {
                        llp.height = ViewGroup.LayoutParams.MATCH_PARENT;
                        dirty = true;
                    }
                    if (Math.abs(llp.weight - 1f) > 0.01f) { llp.weight = 1f; dirty = true; }
                    if (llp.gravity != Gravity.CENTER) { llp.gravity = Gravity.CENTER; dirty = true; }
                    if (dirty) ch.setLayoutParams(llp);
                }
                if (ch.getPaddingTop() != padTop || ch.getPaddingBottom() != 0) {
                    ch.setPadding(0, padTop, 0, 0);
                }
            }
        }
        if (bar instanceof LinearLayout && visible > 0) {
            LinearLayout ll = (LinearLayout) bar;
            if (Math.abs(ll.getWeightSum() - (float) visible) > 0.01f) {
                ll.setWeightSum((float) visible);
            }
        }
    }

    private static void fixDockLabelsRecursively(ViewGroup vg, float d) {
        int n = vg.getChildCount();
        for (int i = 0; i < n; i++) {
            View child = vg.getChildAt(i);
            if (child instanceof ViewGroup) {
                ViewGroup cg = (ViewGroup) child;
                cg.setClipChildren(false);
                cg.setClipToPadding(false);
                fixDockLabelsRecursively(cg, d);
            } else if (child instanceof TextView && child.getId() == ID_TAB_LABEL) {
                TextView tv = (TextView) child;
                tv.setIncludeFontPadding(false);
                tv.setSingleLine(true);
                tv.setMaxLines(1);
                tv.setHorizontallyScrolling(false);
                tv.setEllipsize(TextUtils.TruncateAt.END);
                CharSequence txt = tv.getText();
                if (txt != null && txt.length() >= 9 && tv.getTextSize() > 10.2f * d) {
                    tv.setTextSize(9.8f);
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
        if (changed && bar instanceof LinearLayout && visible > 0) {
            ((LinearLayout) bar).setWeightSum((float) visible);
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

    @SuppressWarnings("deprecation")
    private static void clipOutPathCompat(Canvas canvas, Path path) {
        if (Build.VERSION.SDK_INT >= 26) {
            canvas.clipOutPath(path);
        } else {
            canvas.clipPath(path, Region.Op.DIFFERENCE);
        }
    }

    // =========================================================================
    // 1:1 iOS 26 LIQUID GLASS OPTICAL REFRACTION DOCK CONTROLLER
    // =========================================================================

    private static final class DockController implements View.OnAttachStateChangeListener {
        private static final int MESH_COLS = 44;
        private static final int MESH_ROWS = 14;

        final WeakReference<ViewGroup> barRef;
        final float density;
        final float runwayV;
        final float runwayH;
        final float touchSlop;

        ModPrefs.Palette pal;
        int style;
        int cardAlpha = 235;
        boolean attached;

        // Visible child geometry
        final float[] childCenters = new float[12];
        final float[] childWidths = new float[12];
        final View[] visibleViews = new View[12];
        int visibleCount;

        // Computed rects & paths (zero alloc per frame)
        final RectF dockRect = new RectF();
        final RectF pillRect = new RectF();
        final RectF lensRect = new RectF();
        final RectF shadowRect = new RectF();
        final RectF rimRect = new RectF();
        final RectF innerBezelRect = new RectF();
        final Path lensPath = new Path();
        final Path innerBezelPath = new Path();
        final Matrix shaderMatrix = new Matrix();
        final float[] meshVerts = new float[(MESH_COLS + 1) * (MESH_ROWS + 1) * 2];
        final float[] cyanVerts = new float[(MESH_COLS + 1) * (MESH_ROWS + 1) * 2];
        final float[] amberVerts = new float[(MESH_COLS + 1) * (MESH_ROWS + 1) * 2];

        // Reusable Paints & Cached Shaders (ZERO allocations during draw!)
        final Paint shadowPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        final Paint rimPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        final Paint meshPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        final Paint cyanMeshPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        final Paint amberMeshPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        final Paint domePaint = new Paint(Paint.ANTI_ALIAS_FLAG);

        final RadialGradient domeDarkRadial = new RadialGradient(
                0f, 0f, 1f,
                new int[]{0x00FFFFFF, 0x05FFFFFF, 0x16FFFFFF, 0x3EFFFFFF},
                new float[]{0f, 0.58f, 0.82f, 1f},
                Shader.TileMode.CLAMP);
        final RadialGradient domeLightRadial = new RadialGradient(
                0f, 0f, 1f,
                new int[]{0x04FFFFFF, 0x0EFFFFFF, 0x30FFFFFF, 0x5EFFFFFF},
                new float[]{0f, 0.56f, 0.80f, 1f},
                Shader.TileMode.CLAMP);
        final LinearGradient domeTopSheen = new LinearGradient(
                0f, -1f, 0f, 1f,
                new int[]{0x48FFFFFF, 0x08FFFFFF, 0x00FFFFFF, 0x00FFFFFF, 0x20FFFFFF},
                new float[]{0f, 0.22f, 0.42f, 0.82f, 1f},
                Shader.TileMode.CLAMP);
        final SweepGradient prismSweep = new SweepGradient(
                0f, 0f,
                new int[]{
                        0xF0FFFFFF, // top crisp specular white
                        0xE83CE2FF, // vibrant cyan shoulder
                        0xD69D78FF, // subtle violet bridge
                        0xEAFF9A28, // rich amber-orange bottom shoulder
                        0xD8FFF0CC, // warm bottom bounce
                        0xE838DCFF, // left cyan shoulder
                        0xF0FFFFFF  // close top white
                },
                new float[]{0f, 0.14f, 0.30f, 0.48f, 0.64f, 0.82f, 1f});
        final LinearGradient fresnelRimDark = new LinearGradient(
                0f, -1f, 0f, 1f,
                new int[]{0xEAFFFFFF, 0x1AFFFFFF, 0x08FFFFFF, 0x8CFFE2BC},
                new float[]{0f, 0.30f, 0.72f, 1f},
                Shader.TileMode.CLAMP);
        final LinearGradient fresnelRimLight = new LinearGradient(
                0f, -1f, 0f, 1f,
                new int[]{0xFFFFFFFF, 0x48FFFFFF, 0x18FFFFFF, 0xB8FFFFFF},
                new float[]{0f, 0.30f, 0.72f, 1f},
                Shader.TileMode.CLAMP);
        final LinearGradient restPillRimDark = new LinearGradient(
                0f, -1f, 0f, 1f,
                new int[]{0x2CFFFFFF, 0x06FFFFFF, 0x10FFFFFF},
                new float[]{0f, 0.45f, 1f},
                Shader.TileMode.CLAMP);
        final LinearGradient restPillRimLight = new LinearGradient(
                0f, -1f, 0f, 1f,
                new int[]{0xCCFFFFFF, 0x22FFFFFF, 0x44FFFFFF},
                new float[]{0f, 0.50f, 1f},
                Shader.TileMode.CLAMP);

        // Offscreen cached bitmaps for real optical refraction
        Bitmap dockBgBmp;
        Canvas dockBgCanvas;
        Bitmap tabsBmp;
        Canvas tabsCanvas;
        Bitmap compositeBmp;
        Canvas compositeCanvas;
        int cachedBmpW;
        int cachedBmpH;
        boolean dockBgDirty = true;
        boolean tabsDirty = true;
        long lastTabsCaptureMs = 0L;
        long animBoostUntilMs = 0L;

        // Spring state (120Hz damped spring)
        boolean initialized;
        float pos;
        float targetPos;
        float velocity;
        float lift;
        float targetLift;
        float liftVel;
        float lensRadius;
        long lastNs;
        boolean animScheduled;

        // Touch / scrub state
        boolean touchDown;
        boolean dragging;
        int hoverSlot = -1;
        boolean tintedDragPreview;
        float downX;
        float downY;
        long lastMoveNs;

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
            this.density = ctx.getResources().getDisplayMetrics().density;
            this.runwayV = RUNWAY_V_DP * density;
            this.runwayH = RUNWAY_H_DP * density;
            this.touchSlop = Math.max(6f * density, ViewConfiguration.get(ctx).getScaledTouchSlop() * 0.75f);

            shadowPaint.setStyle(Paint.Style.FILL);
            fillPaint.setStyle(Paint.Style.FILL);
            rimPaint.setStyle(Paint.Style.STROKE);
            domePaint.setStyle(Paint.Style.FILL);
            cyanMeshPaint.setColorFilter(new PorterDuffColorFilter(0xFF38E4FF, PorterDuff.Mode.SRC_ATOP));
            amberMeshPaint.setColorFilter(new PorterDuffColorFilter(0xFFFF9A26, PorterDuff.Mode.SRC_ATOP));

            bar.addOnAttachStateChangeListener(this);
        }

        void configure(int style, ModPrefs.Palette pal, int cardAlpha) {
            if (this.style != style || this.cardAlpha != cardAlpha
                    || this.pal == null || pal == null
                    || this.pal.dark != pal.dark || this.pal.surface != pal.surface || this.pal.accent != pal.accent) {
                dockBgDirty = true;
                tabsDirty = true;
            }
            this.style = style;
            this.pal = pal;
            this.cardAlpha = cardAlpha;
        }

        boolean isActive() {
            return style == 1 || style == 2;
        }

        void markSurfacesDirty() {
            dockBgDirty = true;
            tabsDirty = true;
            invalidateBar();
        }

        void markTabsDirty() {
            tabsDirty = true;
            animBoostUntilMs = SystemClock.uptimeMillis() + 300L;
            invalidateBar();
        }

        void invalidateBar() {
            ViewGroup bar = barRef.get();
            if (bar != null) bar.invalidate();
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
            restoreDragPreviewTints();
            recycleBitmaps();
        }

        @Override
        public void onViewAttachedToWindow(View v) {
            attached = true;
            disableParentClipping(v);
            dockBgDirty = true;
            tabsDirty = true;
            syncSelectionFromBar(false);
        }

        @Override
        public void onViewDetachedFromWindow(View v) {
            attached = false;
            dragging = false;
            touchDown = false;
            stopTicker();
            restoreDragPreviewTints();
        }

        private void recycleBitmaps() {
            if (dockBgBmp != null && !dockBgBmp.isRecycled()) dockBgBmp.recycle();
            if (tabsBmp != null && !tabsBmp.isRecycled()) tabsBmp.recycle();
            if (compositeBmp != null && !compositeBmp.isRecycled()) compositeBmp.recycle();
            dockBgBmp = null;
            tabsBmp = null;
            compositeBmp = null;
            cachedBmpW = 0;
            cachedBmpH = 0;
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
                invalidateBar();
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
                tabsDirty = true;
                invalidateBar();
                return;
            }

            if (sel != lastTag.intValue() || (animate && Math.abs(targetPos - sel) > 0.01f)) {
                bar.setTag(TAG_LAST_SEL, Integer.valueOf(sel));
                tabsDirty = true;
                animBoostUntilMs = SystemClock.uptimeMillis() + 340L;
                if (!dragging) {
                    targetPos = sel;
                    boolean red = ModPrefs.reduceAnim(bar.getContext());
                    if (!red && animate && bar.getWidth() > 0) {
                        targetLift = 1f;
                        float dir = targetPos - pos;
                        if (Math.abs(dir) > 0.05f && Math.abs(velocity) < 1.4f) {
                            velocity += Math.signum(dir) * 2.6f;
                        }
                        ensureTick();
                    } else {
                        pos = sel;
                        velocity = 0f;
                        lift = 0f;
                        targetLift = 0f;
                        liftVel = 0f;
                        invalidateBar();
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
                    lastMoveNs = System.nanoTime();
                    targetLift = style == 2 ? 1.0f : 0.55f;
                    tabsDirty = true;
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
                if (dx > touchSlop && dx > dy * 0.95f) {
                    dragging = true;
                    targetLift = 1f;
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
                    lastMoveNs = System.nanoTime();
                    targetLift = style == 2 ? 1.0f : 0.55f;
                    tabsDirty = true;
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
                    restoreDragPreviewTints();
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
                    restoreDragPreviewTints();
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
            float clamped = Math.max(-0.16f, Math.min(visibleCount - 1 + 0.16f, raw));
            float oldPos = pos;
            pos = pos + (clamped - pos) * 0.52f;
            targetPos = clamped;
            velocity = Math.max(-16f, Math.min(16f, (pos - oldPos) / dt));

            int near = clampSlot(Math.round(pos));
            if (near != hoverSlot) {
                hoverSlot = near;
                ViewGroup bar = barRef.get();
                if (bar != null) HerMotion.hapticTick(bar);
                applyDragPreviewTints(near);
                tabsDirty = true;
            }

            invalidateBar();
            ensureTick();
        }

        private void applyDragPreviewTints(int activeSlot) {
            if (pal == null || visibleCount <= 0) return;
            int activeCol = pal.accent;
            int idleCol = pal.dark ? 0xFF969CA8 : 0xFF646C7A;
            tintedDragPreview = true;
            for (int i = 0; i < visibleCount; i++) {
                View tab = visibleViews[i];
                if (tab == null) continue;
                int col = (i == activeSlot) ? activeCol : idleCol;
                View iconV = tab.findViewById(ID_TAB_ICON);
                if (iconV instanceof ImageView) {
                    ((ImageView) iconV).setColorFilter(col, PorterDuff.Mode.SRC_IN);
                }
                View lblV = tab.findViewById(ID_TAB_LABEL);
                if (lblV instanceof TextView) {
                    ((TextView) lblV).setTextColor(col);
                }
            }
        }

        private void restoreDragPreviewTints() {
            hoverSlot = -1;
            if (!tintedDragPreview) return;
            tintedDragPreview = false;
            refreshVisibleChildren();
            for (int i = 0; i < visibleCount; i++) {
                View tab = visibleViews[i];
                if (tab == null) continue;
                View iconV = tab.findViewById(ID_TAB_ICON);
                if (iconV instanceof ImageView) {
                    ((ImageView) iconV).clearColorFilter();
                }
                invokeTabRefresh(tab);
            }
            tabsDirty = true;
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
                float force = (targetPos - pos) * 340f - velocity * 23f;
                velocity += force * dt;
                pos += velocity * dt;
            } else {
                velocity *= 0.88f;
            }

            if (!dragging && !touchDown && Math.abs(targetPos - pos) < 0.055f && Math.abs(velocity) < 0.28f) {
                targetLift = 0f;
            }

            float liftForce = (targetLift - lift) * 360f - liftVel * 23.5f;
            liftVel += liftForce * dt;
            lift = Math.max(0f, Math.min(1.18f, lift + liftVel * dt));

            if (touchDown && !dragging) {
                velocity *= 0.84f;
            }

            invalidateBar();

            boolean settled = !dragging && !touchDown
                    && Math.abs(targetPos - pos) < 0.003f && Math.abs(velocity) < 0.01f
                    && Math.abs(targetLift - lift) < 0.004f && Math.abs(liftVel) < 0.01f;
            if (settled) {
                pos = targetPos;
                velocity = 0f;
                lift = targetLift;
                liftVel = 0f;
                invalidateBar();
            } else {
                animScheduled = true;
                bar.postOnAnimation(ticker);
            }
        }

        private boolean updateGeometry(int w, int h) {
            if (w <= 0 || h <= 0) return false;
            float padH = Math.min(runwayH, w * 0.08f);
            float padV = Math.min(runwayV, h * 0.22f);
            dockRect.set(padH, padV, w - padH, h - padV);

            refreshVisibleChildren();
            if (visibleCount <= 0) return false;

            if (!initialized) {
                int sel = findSelectedSlot();
                if (sel >= 0) {
                    pos = sel;
                    targetPos = sel;
                    initialized = true;
                    ViewGroup bar = barRef.get();
                    if (bar != null) bar.setTag(TAG_LAST_SEL, Integer.valueOf(sel));
                }
            }

            float cx;
            float baseW;
            if (visibleCount == 1) {
                cx = childCenters[0];
                baseW = Math.min(childWidths[0], 116f * density);
            } else {
                float p = Math.max(-0.18f, Math.min(visibleCount - 1 + 0.18f, pos));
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
                baseW = Math.max(66f * density, Math.min(baseW - 2f * density, 120f * density));
            }

            // Settled resting pill inside dockRect
            float restInsetV = 4f * density;
            float restHalfW = baseW * 0.5f;
            float minRestCx = dockRect.left + restHalfW + 4f * density;
            float maxRestCx = dockRect.right - restHalfW - 4f * density;
            float clampedRestCx = (minRestCx <= maxRestCx)
                    ? Math.max(minRestCx, Math.min(maxRestCx, cx)) : dockRect.centerX();
            pillRect.set(clampedRestCx - restHalfW, dockRect.top + restInsetV,
                    clampedRestCx + restHalfW, dockRect.bottom - restInsetV);

            // Swollen crystal droplet geometry (pops ABOVE & BELOW dockRect cleanly inside runwayV!)
            float velStretch = Math.min(0.24f, Math.abs(velocity) * 0.022f);
            float bulgeX = (style == 2 ? 7.5f : 2.5f) * density * lift + baseW * velStretch * 0.5f;
            float bulgeY = (style == 2 ? 10.0f : 2.0f) * density * lift;

            float lensHalfW = Math.min(dockRect.width() * 0.48f, restHalfW + bulgeX);
            float minLensCx = Math.max(2f * density + lensHalfW, dockRect.left + lensHalfW - (style == 2 ? 6f * density * lift : 0f));
            float maxLensCx = Math.min(w - 2f * density - lensHalfW, dockRect.right - lensHalfW + (style == 2 ? 6f * density * lift : 0f));
            float clampedLensCx = (minLensCx <= maxLensCx)
                    ? Math.max(minLensCx, Math.min(maxLensCx, cx)) : dockRect.centerX();

            float lTop = Math.max(1.5f * density, pillRect.top - bulgeY);
            float lBot = Math.min(h - 1.5f * density, pillRect.bottom + bulgeY);
            lensRect.set(clampedLensCx - lensHalfW, lTop, clampedLensCx + lensHalfW, lBot);
            lensRadius = Math.max(1f, Math.min(lensRect.width(), lensRect.height()) * 0.5f);
            return true;
        }

        private void ensureBitmaps(int w, int h) {
            if (cachedBmpW == w && cachedBmpH == h && dockBgBmp != null && !dockBgBmp.isRecycled()) {
                return;
            }
            recycleBitmaps();
            cachedBmpW = w;
            cachedBmpH = h;
            dockBgBmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
            dockBgCanvas = new Canvas(dockBgBmp);
            tabsBmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
            tabsCanvas = new Canvas(tabsBmp);
            compositeBmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
            compositeCanvas = new Canvas(compositeBmp);
            dockBgDirty = true;
            tabsDirty = true;
        }

        private void renderDockSurfaceToBitmap() {
            if (dockBgBmp == null || dockBgCanvas == null || pal == null) return;
            dockBgBmp.eraseColor(Color.TRANSPARENT);
            float dockR = dockRect.height() * 0.5f;

            // 1. Deep Apple smoked obsidian / frosted porcelain glass fill
            int dockFill;
            if (style == 2) {
                int alpha = Math.max(212, Math.min(238, cardAlpha));
                int appleBase = pal.dark ? Color.argb(alpha, 20, 21, 26) : Color.argb(alpha, 242, 245, 252);
                int tinted = ModPrefs.applyAlpha(pal.surface, alpha);
                dockFill = blendColor(appleBase, tinted, 0.12f);
            } else {
                dockFill = ModPrefs.applyAlpha(pal.surface, Math.max(206, cardAlpha));
            }
            fillPaint.setShader(null);
            fillPaint.setColor(dockFill);
            dockBgCanvas.drawRoundRect(dockRect, dockR, dockR, fillPaint);

            // 2. Subtle curved surface sheen across capsule top & bottom
            fillPaint.setShader(new LinearGradient(
                    0f, dockRect.top, 0f, dockRect.bottom,
                    new int[]{
                            pal.dark ? 0x1EFFFFFF : 0x6AFFFFFF,
                            0x00FFFFFF,
                            pal.dark ? 0x0AFFFFFF : 0x1CC8D2E6
                    },
                    new float[]{0f, 0.45f, 1f},
                    Shader.TileMode.CLAMP));
            dockBgCanvas.drawRoundRect(dockRect, dockR, dockR, fillPaint);
            fillPaint.setShader(null);

            // 3. Crisp 1dp Apple specular capsule rim (visible refracting through lens!)
            rimRect.set(dockRect);
            float halfStroke = 0.55f * density;
            rimRect.inset(halfStroke, halfStroke);
            float rimR = Math.max(1f, dockR - halfStroke);
            rimPaint.setStrokeWidth(Math.max(1.2f, 1.05f * density));
            rimPaint.setShader(new LinearGradient(
                    0f, rimRect.top, 0f, rimRect.bottom,
                    new int[]{
                            pal.dark ? 0x48FFFFFF : 0xFFFFFFFF,
                            pal.dark ? 0x14FFFFFF : 0x3898A6C0,
                            pal.dark ? 0x26FFFFFF : 0x80FFFFFF
                    },
                    new float[]{0f, 0.50f, 1f},
                    Shader.TileMode.CLAMP));
            dockBgCanvas.drawRoundRect(rimRect, rimR, rimR, rimPaint);
            rimPaint.setShader(null);
            dockBgDirty = false;
        }

        private void drawDockAmbientShadow(Canvas canvas) {
            float dockR = dockRect.height() * 0.5f;
            shadowRect.set(dockRect);
            shadowRect.inset(-1.8f * density, -1.0f * density);
            shadowRect.offset(0f, 3.8f * density);
            shadowPaint.setColor(pal.dark ? 0x34000000 : 0x1C141828);
            canvas.drawRoundRect(shadowRect, dockR + 2f * density, dockR + 2f * density, shadowPaint);

            shadowRect.set(dockRect);
            shadowRect.offset(0f, 2.0f * density);
            shadowPaint.setColor(pal.dark ? 0x44000000 : 0x20141828);
            canvas.drawRoundRect(shadowRect, dockR, dockR, shadowPaint);
        }

        private void drawRestingActivePill(Canvas canvas) {
            float pr = pillRect.height() * 0.5f;
            fillPaint.setShader(null);
            if (style == 2) {
                int restFill = pal.dark
                        ? blendColor(0xD82A2C33, pal.accent, 0.08f)
                        : 0xEBFFFFFF;
                fillPaint.setColor(restFill);
                canvas.drawRoundRect(pillRect, pr, pr, fillPaint);

                // Ultra-clean hairline bevel (no rainbow ring at rest — matches iPhone 00:04!)
                rimRect.set(pillRect);
                rimRect.inset(0.5f * density, 0.5f * density);
                shaderMatrix.setScale(1f, Math.max(1f, rimRect.height() * 0.5f));
                shaderMatrix.postTranslate(rimRect.centerX(), rimRect.centerY());
                LinearGradient restRim = pal.dark ? restPillRimDark : restPillRimLight;
                restRim.setLocalMatrix(shaderMatrix);
                rimPaint.setStrokeWidth(Math.max(1f, 0.8f * density));
                rimPaint.setShader(restRim);
                rimPaint.setAlpha(255);
                canvas.drawRoundRect(rimRect, Math.max(1f, pr - 0.5f * density), Math.max(1f, pr - 0.5f * density), rimPaint);
                rimPaint.setShader(null);
            } else {
                // M3 Expressive Tonal pill
                fillPaint.setColor(ModPrefs.applyAlpha(pal.accent, pal.dark ? 54 : 38));
                canvas.drawRoundRect(pillRect, pr, pr, fillPaint);
            }
        }

        /**
         * Builds the 44x14 2D Snell optical refraction mesh + RGB chromatic meniscus dispersion meshes.
         * Uses true rounded-capsule SDF so top/bottom horizontal edges of dockBgBmp physically bend
         * around the droplet's curved glass walls just like iOS 26 (media_1796291974349_b3404ee9.mp4).
         */
        private void buildOpticalRefractionMeshes(int bw, int bh, float liftClamped) {
            float cx = lensRect.centerX();
            float cy = lensRect.centerY();
            float halfW = Math.max(8f, lensRect.width() * 0.5f);
            float halfH = Math.max(8f, lensRect.height() * 0.5f);
            float rCorner = Math.min(halfW, halfH);
            float coreHalfW = Math.max(0f, halfW - rCorner);
            float padRadius = rCorner * 1.10f;

            float centerMag = 0.21f * liftClamped;
            float meniscusPull = 9.5f * density * liftClamped;
            float chromaDisp = 2.0f * density * liftClamped;

            int idx = 0;
            for (int iy = 0; iy <= MESH_ROWS; iy++) {
                float sy = (iy / (float) MESH_ROWS) * bh;
                float dy = sy - cy;
                for (int ix = 0; ix <= MESH_COLS; ix++) {
                    float sx = (ix / (float) MESH_COLS) * bw;
                    float dx = sx - cx;

                    // Capsule spine projection
                    float px = Math.max(-coreHalfW, Math.min(coreHalfW, dx));
                    float vx = dx - px;
                    float vy = dy;
                    float dist = (float) Math.sqrt(vx * vx + vy * vy);
                    float u = dist / padRadius;

                    if (u < 1f) {
                        float u2 = u * u;
                        // 1) Convex interior magnification (~1.21x near center)
                        float scale = 1f + centerMag * (1f - u2);
                        float mx = cx + dx * scale;
                        float my = cy + dy * scale;

                        // 2) Meniscus radial wall bend near curved outer rim (u in 0.62..1.0)
                        float nx = (dist > 0.001f) ? (vx / dist) : 0f;
                        float ny = (dist > 0.001f) ? (vy / dist) : 0f;
                        if (u > 0.62f) {
                            float t = (u - 0.62f) / 0.38f;
                            float bend = t * t * meniscusPull;
                            mx += nx * bend;
                            my += ny * bend;
                        }

                        meshVerts[idx] = mx;
                        meshVerts[idx + 1] = my;

                        // Chromatic RGB dispersion shifts strongest along top/bottom & side curved glass walls
                        float cFactor = (0.35f + 0.65f * u) * chromaDisp;
                        cyanVerts[idx] = mx + nx * cFactor;
                        cyanVerts[idx + 1] = my + ny * cFactor * 1.15f;
                        amberVerts[idx] = mx - nx * cFactor;
                        amberVerts[idx + 1] = my - ny * cFactor * 1.15f;
                    } else {
                        meshVerts[idx] = sx;
                        meshVerts[idx + 1] = sy;
                        cyanVerts[idx] = sx;
                        cyanVerts[idx + 1] = sy;
                        amberVerts[idx] = sx;
                        amberVerts[idx + 1] = sy;
                    }
                    idx += 2;
                }
            }
        }

        boolean dispatchDraw(Canvas canvas) {
            ViewGroup bar = barRef.get();
            if (bar == null || pal == null) return false;
            int w = bar.getWidth();
            int h = bar.getHeight();
            if (w <= 0 || h <= 0) return false;

            boolean hasLens = updateGeometry(w, h);
            ensureBitmaps(w, h);
            if (dockBgDirty) {
                renderDockSurfaceToBitmap();
            }

            float liftClamped = Math.max(0f, Math.min(1f, lift));

            // 1. Settled state OR style 1 OR fading bar -> zero offscreen tab capture, crisp native rendering!
            if (style != 2 || !hasLens || liftClamped <= 0.015f || bar.getAlpha() < 0.98f) {
                drawDockAmbientShadow(canvas);
                if (dockBgBmp != null && !dockBgBmp.isRecycled()) {
                    canvas.drawBitmap(dockBgBmp, 0f, 0f, null);
                }
                if (hasLens) {
                    if (style == 1 && liftClamped > 0.015f) {
                        float lr = lensRadius;
                        fillPaint.setShader(null);
                        fillPaint.setColor(ModPrefs.applyAlpha(pal.accent, Math.round((pal.dark ? 54f : 38f) + 26f * liftClamped)));
                        canvas.drawRoundRect(lensRect, lr, lr, fillPaint);
                    } else {
                        drawRestingActivePill(canvas);
                    }
                }
                invokeSuperDispatchDraw(bar, canvas);
                return true;
            }

            // 2. Active iOS 26 Liquid Glass Optical Droplet Mode (1:1 refraction + RGB chromatic meniscus!)
            long nowMs = SystemClock.uptimeMillis();
            if (tabsDirty || (nowMs < animBoostUntilMs && nowMs - lastTabsCaptureMs > 28L)) {
                tabsBmp.eraseColor(Color.TRANSPARENT);
                invokeSuperDispatchDraw(bar, tabsCanvas);
                tabsDirty = false;
                lastTabsCaptureMs = nowMs;

                compositeBmp.eraseColor(Color.TRANSPARENT);
                compositeCanvas.drawBitmap(dockBgBmp, 0f, 0f, null);
                compositeCanvas.drawBitmap(tabsBmp, 0f, 0f, null);
            }

            lensPath.rewind();
            lensPath.addRoundRect(lensRect, lensRadius, lensRadius, Path.Direction.CW);

            // 2a. Ambient dock shadow + un-warped 1.0x outer dock & inactive tabs OUTSIDE the droplet
            drawDockAmbientShadow(canvas);
            canvas.save();
            clipOutPathCompat(canvas, lensPath);
            canvas.drawBitmap(compositeBmp, 0f, 0f, null);
            canvas.restore();

            // 2b. Floating elevation drop shadow underneath protruding glass droplet
            shadowRect.set(lensRect);
            shadowRect.inset(-2.2f * density * liftClamped, -1.5f * density * liftClamped);
            shadowRect.offset(0f, 2.2f * density * liftClamped);
            shadowPaint.setColor(Color.argb(Math.round((pal.dark ? 62f : 30f) * liftClamped), 0, 0, 0));
            canvas.drawRoundRect(shadowRect, lensRadius + 2f * density, lensRadius + 2f * density, shadowPaint);

            // 2c. Inside the Crystal Water Droplet: Real 2D Optical Refraction + Chromatic Meniscus!
            buildOpticalRefractionMeshes(w, h, liftClamped);

            canvas.save();
            canvas.clipPath(lensPath);

            // Subtle dark/frost backdrop base inside protruding top/bottom lens overhangs
            fillPaint.setShader(null);
            fillPaint.setColor(pal.dark
                    ? Color.argb(Math.round(138f * liftClamped), 14, 15, 20)
                    : Color.argb(Math.round(168f * liftClamped), 244, 247, 254));
            canvas.drawRoundRect(lensRect, lensRadius, lensRadius, fillPaint);

            // Primary refracted composite (dock glass edges + active tab magnified ~1.21x!)
            meshPaint.setAlpha(255);
            canvas.drawBitmapMesh(compositeBmp, MESH_COLS, MESH_ROWS, meshVerts, 0, null, 0, meshPaint);

            // Genuine Optical RGB Chromatic Dispersion restricted to the outer curved meniscus bezel!
            float bezelInset = Math.max(3.5f * density, Math.min(lensRadius * 0.34f, 6.2f * density * liftClamped));
            innerBezelRect.set(lensRect);
            innerBezelRect.inset(bezelInset, bezelInset);
            if (innerBezelRect.width() > 4f && innerBezelRect.height() > 4f) {
                innerBezelPath.rewind();
                float inR = Math.max(1f, Math.min(innerBezelRect.width(), innerBezelRect.height()) * 0.5f);
                innerBezelPath.addRoundRect(innerBezelRect, inR, inR, Path.Direction.CW);

                canvas.save();
                clipOutPathCompat(canvas, innerBezelPath);
                cyanMeshPaint.setAlpha(Math.round(130f * liftClamped));
                canvas.drawBitmapMesh(dockBgBmp, MESH_COLS, MESH_ROWS, cyanVerts, 0, null, 0, cyanMeshPaint);
                amberMeshPaint.setAlpha(Math.round(122f * liftClamped));
                canvas.drawBitmapMesh(dockBgBmp, MESH_COLS, MESH_ROWS, amberVerts, 0, null, 0, amberMeshPaint);
                canvas.restore();
            }

            // Hollow Crystal Dome Glass Thickness (crystal clear center, bright meniscus perimeter)
            shaderMatrix.setScale(Math.max(1f, lensRect.width() * 0.5f), Math.max(1f, lensRect.height() * 0.5f));
            shaderMatrix.postTranslate(lensRect.centerX(), lensRect.centerY());
            RadialGradient domeGrad = pal.dark ? domeDarkRadial : domeLightRadial;
            domeGrad.setLocalMatrix(shaderMatrix);
            domePaint.setShader(domeGrad);
            domePaint.setAlpha(Math.round(220f * liftClamped));
            canvas.drawRoundRect(lensRect, lensRadius, lensRadius, domePaint);

            // Curved upper glass reflection arc
            shaderMatrix.setScale(1f, Math.max(1f, lensRect.height() * 0.5f));
            shaderMatrix.postTranslate(lensRect.centerX(), lensRect.centerY());
            domeTopSheen.setLocalMatrix(shaderMatrix);
            domePaint.setShader(domeTopSheen);
            domePaint.setAlpha(Math.round(210f * liftClamped));
            canvas.drawRoundRect(lensRect, lensRadius, lensRadius, domePaint);
            domePaint.setShader(null);
            domePaint.setAlpha(255);

            canvas.restore();

            // 2d. Outer Signature iOS 26 Chromatic Dispersion Rim (Cyan <-> White <-> Amber)
            float cx = lensRect.centerX();
            float cy = lensRect.centerY();
            shaderMatrix.setRotate(-90f + Math.max(-42f, Math.min(42f, velocity * 3.8f)), 0f, 0f);
            shaderMatrix.postTranslate(cx, cy);
            prismSweep.setLocalMatrix(shaderMatrix);

            rimRect.set(lensRect);
            float rimIn = 0.75f * density;
            rimRect.inset(rimIn, rimIn);
            float rr = Math.max(1f, lensRadius - rimIn);
            rimPaint.setShader(prismSweep);
            rimPaint.setStrokeWidth(Math.max(1.4f, (1.25f + 0.55f * liftClamped) * density));
            rimPaint.setAlpha(Math.min(255, Math.round(225f * liftClamped)));
            canvas.drawRoundRect(rimRect, rr, rr, rimPaint);

            // 2e. Razor-sharp Inner Fresnel Specular Bevel (top crisp white, bottom warm glass bounce)
            rimRect.set(lensRect);
            float bevelIn = 1.45f * density;
            rimRect.inset(bevelIn, bevelIn);
            float br = Math.max(1f, lensRadius - bevelIn);
            shaderMatrix.setScale(1f, Math.max(1f, rimRect.height() * 0.5f));
            shaderMatrix.postTranslate(rimRect.centerX(), rimRect.centerY());
            LinearGradient fresnel = pal.dark ? fresnelRimDark : fresnelRimLight;
            fresnel.setLocalMatrix(shaderMatrix);
            rimPaint.setShader(fresnel);
            rimPaint.setStrokeWidth(Math.max(1.0f, 0.9f * density));
            rimPaint.setAlpha(Math.min(255, Math.round(240f * liftClamped)));
            canvas.drawRoundRect(rimRect, br, br, rimPaint);
            rimPaint.setShader(null);
            rimPaint.setAlpha(255);

            return true;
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
            // Only strip flat ColorDrawable slabs on outer wrappers; preserve circular Send/Mic button drawables!
            if (depth <= 1 && c instanceof ViewGroup && c.getBackground() instanceof ColorDrawable) {
                c.setBackground(null);
            }
            if (c instanceof android.widget.EditText) {
                final View.OnFocusChangeListener prev = c.getOnFocusChangeListener();
                c.setOnFocusChangeListener(new View.OnFocusChangeListener() {
                    @Override
                    public void onFocusChange(View v, boolean hasFocus) {
                        focusSpring.animateTo(hasFocus ? 1f : 0f);
                        if (prev != null) prev.onFocusChange(v, hasFocus);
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
