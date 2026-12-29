package her.mod;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;
import android.widget.EdgeEffect;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.io.InputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.ref.WeakReference;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Telegram 13.4.6 chat-screen, Chats tab, PinBar, Settings overlay, and multi-account helpers:
 * - Zero-lag crisp Liquid Glass surfaces (no per-frame RecyclerView double-draw / RenderNode thrashing)
 * - Exact TG 13.4.6 colors (Night OLED #000000 / #181818 / #242424, Day #FFFFFF / #F1F0F3)
 * - Correct Chats tab ordering (Telegram toolbar at index 0, Search pill at 1, Folder tabs at 2)
 * - Pinned message bar dense glass + left accent strip + single-line ellipsis + top inset measurement
 * - Live multi-account cache & switching inside Settings "Аккаунты" card
 */
public final class HerChat13 {
    public static final int ID_WALLPAPER = 0x7f6100b1;
    public static final int ID_CHANNEL_SEARCH = 0x7f610120;
    public static final int ID_STATUS_SCRIM = 0x7f610121;
    public static final int TAG_HIDDEN_CALL_BTN = 0x7f610122;
    public static final int TAG_BLUR_STATE = 0x7f610123;
    public static final int ID_SETTINGS_OVERLAY = 0x7f610124;
    public static final int TAG_PAD_LISTENER = 0x7f610125;
    public static final int TAG_PAD_PENDING = 0x7f610126;
    public static final int TAG_PIN_WATCHER = 0x7f610127;
    public static final int TAG_SPRING_ATTACHED = 0x7f610128;
    public static final int TAG_ENTER_ANIM_DONE = 0x7f610129;
    public static final int TAG_FAB_SCROLL_ATTACHED = 0x7f61012a;
    public static final int TAG_LAST_SEL_TAB = 0x7f61012b;
    public static final int TAG_RIPPLE_DONE = 0x7f61012c;
    public static final int TAG_CHAT_PREVIEW = 0x7f61012d;
    public static final int TAG_AVATAR_URL = 0x7f61012e;
    public static final int TAG_TAB_ANIM_ATTACHED = 0x7f61012f;
    private static final int ID_MAIN_CONTAINER = 0x7f0905ec;
    private static final int ID_TAB_CALLS = 0x7f0905e4;
    private static final int ID_TAB_CHATS = 0x7f0905e6;
    private static final int ID_TAB_CONTACTS = 0x7f0905e8;
    private static final int ID_TAB_SETTINGS = 0x7f0905ee;
    private static volatile int sLastTabId = -1;

    private static final ConcurrentHashMap<String, Bitmap> sAvatarCache = new ConcurrentHashMap<>();
    private static final ExecutorService sAvatarExec = Executors.newFixedThreadPool(2);
    private static final Handler sMain = new Handler(Looper.getMainLooper());
    private static final ThreadLocal<Boolean> sSyncingPolarity = new ThreadLocal<>();
    private static volatile WeakReference<Object> sRz4Ref = null;
    private static volatile WeakReference<ViewGroup> sChatsRootRef = null;
    private static volatile WeakReference<View> sSettingsRootRef = null;
    private static volatile WeakReference<LinearLayout> sAccountsCardRef = null;
    private static volatile String sAccountsSelfName = "";
    private static volatile String sAccountsSelfUser = "";

    private static final DecelerateInterpolator EASE_OUT = new DecelerateInterpolator(2.2f);
    private static final android.view.animation.PathInterpolator TAB_EASE =
            new android.view.animation.PathInterpolator(0.20f, 0.90f, 0.25f, 1.0f);
    private static final OvershootInterpolator SPRING_SOFT = new OvershootInterpolator(1.6f);
    private static final OvershootInterpolator SPRING_TAP = new OvershootInterpolator(2.5f);

    private static final int ID_CHATS_ROOT = 0x7f090257;
    private static final int ID_CHATS_PAGER = 0x7f090258;
    private static final int ID_CHATS_TABS = 0x7f090259;
    private static final int ID_CHATS_APPBAR = 0x7f090252;
    private static final int ID_CHATS_STORIES_GROUP = 0x7f09025e;
    private static final int ID_CHATS_STORIES_LIST = 0x7f09025f;
    private static final int ID_CHATS_TOOLBAR = 0x7f090260;
    private static final int ID_CHATS_LIST_RV = 0x7f090261;
    private static final int ID_SEARCH_PILL = 0x7f610101;
    private static final int ID_FAB_PRIMARY = 0x7f6100f2;
    private static final int ID_FAB_CAMERA = 0x7f610109;
    private static final int ID_SETTINGS_QR = 0x7f610108;
    private static final int ID_SETTINGS_RIGHT_PILL = 0x7f61010c;

    private static final int ID_CHAT_MAIN = 0x7f09021c;
    private static final int ID_CHAT_MESSAGES = 0x7f09021f;
    private static final int ID_CHAT_SEARCH = 0x7f090222;
    private static final int ID_CHAT_TOOLBAR = 0x7f090224;
    private static final int ID_CHAT_TOOLBAR_CONTAINER = 0x7f090225;
    private static final int ID_CHAT_BOTTOM_STATUS = 0x7f090216;
    private static final int ID_CHAT_BOTTOM_BAR = 0x7f090215;
    private static final int ID_MESSAGES_RV = 0x7f09040b;
    private static final int ID_LEFT_ICON = 0x7f090586;
    private static final int ID_RIGHT_PRIMARY = 0x7f090696;
    private static final int ID_RIGHT_SECONDARY = 0x7f090697;
    private static final int ID_RIGHT_THIRD = 0x7f090698;
    private static final int ID_TITLE_AVATAR = 0x7f090873;
    private static final int ID_TITLE = 0x7f090872;
    private static final int ID_SUBTITLE = 0x7f090871;
    private static final int ID_PINBARS = 0x7f0908e2;
    private static final int ID_CHATS_PINBARS_WRAP = 0x7f09025a;
    private static final int ID_DOCK = 0x7f0905e2;
    private static final int ID_DOCK_BADGE = 0x7f090463;
    private static final int ID_DOCK_ICON = 0x7f090465;
    private static final int ID_DOCK_LABEL = 0x7f090466;
    private static final int ID_TOOLBAR_SEARCH_BTN = 0x7f09069e;
    private static final int ID_PIN_WIDGET = 0x7f0908d6;
    private static final int ID_PIN_MULTIPIN = 0x7f0908d8;
    private static final int ID_SEARCH_BACK_BTN = 0x7f09069a;
    private static final int ID_INPUT_ROOT = 0x7f09060e;
    private static final int ID_INPUT_EDIT = 0x7f090605;
    private static final int ID_INPUT_LEFT = 0x7f090606;
    private static final int ID_INPUT_RIGHT = 0x7f090608;
    private static final int ID_INPUT_OUTER = 0x7f090609;
    private static final int ID_INPUT_VIDEO = 0x7f09060b;
    private static final int ID_WRITE_ROOT = 0x7f090b6c;
    private static final int ID_WRITE_TOP_WRAP = 0x7f090b69;
    private static final int ID_WRITE_REPLY_BAR = 0x7f090b6a;
    private static final int TAG_COMPOSER_WATCHED = 0x7f610130;
    private static final int TAG_DOCK_FAB_WATCHED = 0x7f610131;
    private static final int TAG_SEARCH_BTN_HIDDEN = 0x7f610132;
    private static final int TAG_THEME_ATTACH_WATCHER = 0x7f610133;
    private static final int TAG_LAST_PAINTED_DARK = 0x7f610134;

    // Exact colors from TG_VISUAL_SPEC.md
    public static final int NIGHT_GLASS_TOP = 0xFA242426;
    public static final int NIGHT_GLASS_BOT = 0xF81B1B1D;
    public static final int NIGHT_GLASS_FILL = 0xFA222224;
    public static final int NIGHT_GLASS_STROKE = 0xFF3B393A;
    public static final int NIGHT_GLASS_SHEEN = 0x1AFFFFFF;
    public static final int DAY_GLASS_TOP = 0xFAFFFFFF;
    public static final int DAY_GLASS_BOT = 0xF4F6F7FA;
    public static final int DAY_GLASS_FILL = 0xF7FFFFFF;
    public static final int DAY_GLASS_STROKE = 0xFFFFFFFF;
    public static final int DAY_GLASS_OUTER = 0x1E000000;
    public static final int NIGHT_SCRIM_TOP = 0xF5000000;
    public static final int DAY_SCRIM_TOP = 0xF0D1D58C;
    public static final int SEND_BLUE = 0xFF2099F1;
    public static final int NIGHT_ACCENT = 0xFF9766F1;
    public static final int NIGHT_DOCK_BADGE = 0xFF956AF3;
    public static final int DAY_DOCK_BADGE = 0xFF1C96F8;
    public static final int NIGHT_ACCENT_SOFT = 0xFFBDA8DB;
    public static final int NIGHT_PIN_BAR = 0xFFA085D7;
    public static final int DAY_PIN_BAR = 0xFF40A8F9;
    public static final int NIGHT_TAB_TRACK = 0xFF222222;
    public static final int NIGHT_TAB_ACTIVE_BG = 0xFF332E3A;
    public static final int NIGHT_TAB_ACTIVE_TXT = 0xFFB0A0D8;
    public static final int DAY_TAB_TRACK = 0xFFF3F3F3;
    public static final int DAY_TAB_ACTIVE_BG = 0xFFE3EDF7;
    public static final int DAY_TAB_ACTIVE_TXT = 0xFF247BBC;

    private static final int[] AVATAR_COLORS = new int[]{
            0xFF2390DC, 0xFF9766F1, 0xFF4EC743, 0xFFF09720, 0xFFE64256, 0xFF1BA5C5
    };

    private static final class AccountEntry {
        final int accountId;
        final String name;
        final String avatarUrl;
        final long contactId;
        final String initials;

        AccountEntry(int accountId, String name, String avatarUrl, long contactId, String initials) {
            this.accountId = accountId;
            this.name = (name == null || name.trim().isEmpty()) ? ("\u0410\u043a\u043a\u0430\u0443\u043d\u0442 " + (accountId + 1)) : name.trim();
            this.avatarUrl = (avatarUrl == null) ? "" : avatarUrl.trim();
            this.contactId = contactId;
            this.initials = initials;
        }
    }

    private static volatile List<AccountEntry> sOtherAccounts = Collections.emptyList();

    private HerChat13() {}

    /** Hooked from yhe.smali: enforces TG 13.4.6 dock badge color (#956AF3 Night / #1C96F8 Day). */
    public static int resolveBadgeColor(View view, int origColor) {
        if (view != null && view.getId() == ID_DOCK_BADGE) {
            try {
                Context ctx = view.getContext();
                if (HerTgUI.isTg(ctx)) {
                    return HerTgTheme.isDark(ctx) ? NIGHT_DOCK_BADGE : DAY_DOCK_BADGE;
                }
            } catch (Throwable ignored) {}
        }
        return origColor;
    }

    // -------------------------------------------------------------------------
    // Tactile spring / ripple / entrance / scroll-FAB motion helpers
    // -------------------------------------------------------------------------
    public static void attachSpringPress(final View v, final float downScale) {
        if (v == null || v.getTag(TAG_SPRING_ATTACHED) != null) return;
        v.setTag(TAG_SPRING_ATTACHED, Boolean.TRUE);
        // Never overwrite an existing native OnTouchListener (e.g. voice-record hold/slide gestures)
        try {
            Field liField = View.class.getDeclaredField("mListenerInfo");
            liField.setAccessible(true);
            Object li = liField.get(v);
            if (li != null) {
                Field tlField = li.getClass().getDeclaredField("mOnTouchListener");
                tlField.setAccessible(true);
                if (tlField.get(li) != null) return;
            }
        } catch (Throwable ignored) {}
        v.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View view, MotionEvent ev) {
                int a = ev.getActionMasked();
                if (a == MotionEvent.ACTION_DOWN) {
                    view.animate().cancel();
                    view.animate().scaleX(downScale).scaleY(downScale)
                            .setDuration(85L).setInterpolator(EASE_OUT).start();
                } else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
                    view.animate().cancel();
                    view.animate().scaleX(1.0f).scaleY(1.0f)
                            .setDuration(240L).setInterpolator(SPRING_TAP).start();
                }
                return false;
            }
        });
    }

    public static void attachRippleFg(View v, float radiusDp, boolean isDark) {
        if (v == null || Build.VERSION.SDK_INT < 23) return;
        if (v.getTag(TAG_RIPPLE_DONE) != null) return;
        v.setTag(TAG_RIPPLE_DONE, Boolean.TRUE);
        try {
            float d = HerTgTheme.dp(v.getContext());
            GradientDrawable mask = new GradientDrawable();
            mask.setColor(Color.WHITE);
            mask.setCornerRadius(radiusDp * d);
            int rippleColor = isDark ? 0x26FFFFFF : 0x16000000;
            RippleDrawable rd = new RippleDrawable(ColorStateList.valueOf(rippleColor), null, mask);
            v.setForeground(rd);
        } catch (Throwable ignored) {}
    }

    public static void animateEnterOnce(final View v, float startDyDp, long durationMs, long delayMs) {
        if (v == null || v.getTag(TAG_ENTER_ANIM_DONE) != null) return;
        v.setTag(TAG_ENTER_ANIM_DONE, Boolean.TRUE);
        try {
            float d = HerTgTheme.dp(v.getContext());
            v.setAlpha(0f);
            v.setTranslationY(startDyDp * d);
            v.animate().alpha(1f).translationY(0f)
                    .setStartDelay(delayMs)
                    .setDuration(durationMs)
                    .setInterpolator(EASE_OUT)
                    .start();
        } catch (Throwable ignored) {
            v.setAlpha(1f);
            v.setTranslationY(0f);
        }
    }

    public static void animatePopInOnce(final View v, long delayMs) {
        if (v == null || v.getTag(TAG_ENTER_ANIM_DONE) != null) return;
        v.setTag(TAG_ENTER_ANIM_DONE, Boolean.TRUE);
        try {
            v.setAlpha(0f);
            v.setScaleX(0.74f);
            v.setScaleY(0.74f);
            v.animate().alpha(1f).scaleX(1f).scaleY(1f)
                    .setStartDelay(delayMs)
                    .setDuration(280L)
                    .setInterpolator(SPRING_SOFT)
                    .start();
        } catch (Throwable ignored) {
            v.setAlpha(1f);
            v.setScaleX(1f);
            v.setScaleY(1f);
        }
    }

    private static void tintEdgeEffect(View rv, int color) {
        if (rv == null || Build.VERSION.SDK_INT < 21) return;
        try {
            Class<?> cls = rv.getClass();
            while (cls != null && cls != Object.class) {
                for (String fname : new String[]{"mTopGlow", "mBottomGlow"}) {
                    try {
                        Field f = cls.getDeclaredField(fname);
                        f.setAccessible(true);
                        Object glow = f.get(rv);
                        if (glow instanceof EdgeEffect) {
                            ((EdgeEffect) glow).setColor(color);
                        } else if (glow != null) {
                            try {
                                Field inner = glow.getClass().getDeclaredField("mEdgeEffect");
                                inner.setAccessible(true);
                                Object ee = inner.get(glow);
                                if (ee instanceof EdgeEffect) {
                                    ((EdgeEffect) ee).setColor(color);
                                }
                            } catch (Throwable ignored) {}
                        }
                    } catch (NoSuchFieldException ignored) {}
                }
                cls = cls.getSuperclass();
            }
        } catch (Throwable ignored) {}
    }

    /** Returns physical 360dp-normalized pixel scale (~3.0 on 1080px screen) so UI matches TG 13.4.6 even with Large Display Size. */
    private static float tgPx(Context ctx) {
        try {
            int w = ctx.getResources().getDisplayMetrics().widthPixels;
            if (w >= 720) return w / 360.0f;
        } catch (Throwable ignored) {}
        return HerTgTheme.dp(ctx);
    }

    /** Hooked from eu3.<init> directly on TextView b (no reflection): locks TG 13.4.6 Medium title. */
    public static void styleChatTitle(TextView tv) {
        if (tv == null) return;
        try {
            Context ctx = tv.getContext();
            if (!HerTgUI.isTg(ctx)) return;
            boolean isDark = HerTgTheme.isDark(ctx);
            float pxd = tgPx(ctx);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, 16.8f * pxd);
            tv.setTypeface(HerTgTheme.robotoMedium(), 0);
            if (tv.getPaint() != null) tv.getPaint().setFakeBoldText(false);
            if (Build.VERSION.SDK_INT >= 26) tv.setFontVariationSettings("'wght' 500");
            tv.setIncludeFontPadding(false);
            tv.setSingleLine(true);
            tv.setMaxLines(1);
            tv.setTextColor(isDark ? 0xFFF2F2F4 : 0xFF141414);
        } catch (Throwable ignored) {}
    }

    /** Hooked from eu3.<init> directly on TextView e (no reflection): locks TG 13.4.6 Regular date. */
    public static void styleChatDate(TextView tv) {
        if (tv == null) return;
        try {
            Context ctx = tv.getContext();
            if (!HerTgUI.isTg(ctx)) return;
            boolean isDark = HerTgTheme.isDark(ctx);
            float pxd = tgPx(ctx);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, 12.8f * pxd);
            tv.setTypeface(HerTgTheme.robotoRegular(), 0);
            if (tv.getPaint() != null) tv.getPaint().setFakeBoldText(false);
            if (Build.VERSION.SDK_INT >= 26) tv.setFontVariationSettings("'wght' 400");
            tv.setIncludeFontPadding(false);
            tv.setSingleLine(true);
            tv.setTextColor(isDark ? 0xFF888888 : 0xFF8E9296);
        } catch (Throwable ignored) {}
    }

    /** Hooked from eu3.<init>: locks compact TG 13.4.6 chat row typography (ignores font_scale bloat). */
    public static void styleChatRow(ViewGroup row) {
        if (row == null) return;
        try {
            Class<?> cls = row.getClass();
            try {
                Object bObj = cls.getField("b").get(row);
                if (bObj instanceof TextView) styleChatTitle((TextView) bObj);
            } catch (Throwable ignored) {}
            try {
                Object eObj = cls.getField("e").get(row);
                if (eObj instanceof TextView) styleChatDate((TextView) eObj);
            } catch (Throwable ignored) {}
        } catch (Throwable ignored) {}
    }

    /**
     * Hooked from au3 (:pswitch_1 / :pswitch_5) right after qo7.p():
     * Tags the chat-list qo7 view so qo7.e() never blows o/p back up to 18-20sp on rebind/theme change!
     * Note qo7.d(TextPaint) uses o = letterSpacing (ems!) and p = textSize (px!).
     */
    public static void styleChatPreview(View qo7) {
        if (qo7 == null) return;
        try {
            qo7.setTag(TAG_CHAT_PREVIEW, Boolean.TRUE);
            reapplyChatPreviewIfTagged(qo7);
        } catch (Throwable ignored) {}
    }

    /** Hooked from qo7.e() right after setting o & p: keeps ONLY tagged chat-list previews at crisp TG 13.4.6 size. */
    public static void reapplyChatPreviewIfTagged(View qo7) {
        if (qo7 == null || !Boolean.TRUE.equals(qo7.getTag(TAG_CHAT_PREVIEW))) return;
        try {
            Context ctx = qo7.getContext();
            if (!HerTgUI.isTg(ctx)) return;
            float pxd = tgPx(ctx);
            Class<?> cls = qo7.getClass();
            try { cls.getField("n").set(qo7, HerTgTheme.robotoRegular()); } catch (Throwable ignored) {}
            try { cls.getField("o").setFloat(qo7, 0.0f); } catch (Throwable ignored) {}
            try { cls.getField("p").setFloat(qo7, 14.8f * pxd); } catch (Throwable ignored) {}
        } catch (Throwable ignored) {}
    }

    /** Hooked from rz4.e(): keeps a weak handle to MAX's theme controller for two-way polarity sync. */
    public static void rememberRz4(Object rz4) {
        if (rz4 != null) {
            WeakReference<Object> cur = sRz4Ref;
            if (cur == null || cur.get() != rz4) {
                sRz4Ref = new WeakReference<>(rz4);
            }
        }
    }

    /** Clean login screen rebrand ONLY: replaces standalone "MAX"/"Max" text with "HerMax" with ZERO custom UI/AI-slop. */
    public static void rebrandLoginTexts(final View root) {
        if (root == null) return;
        try {
            rebrandLoginTree(root, 0);
            root.post(new Runnable() {
                @Override
                public void run() {
                    try { rebrandLoginTree(root, 0); } catch (Throwable ignored) {}
                }
            });
        } catch (Throwable ignored) {}
    }

    private static void rebrandLoginTree(View v, int depth) {
        if (v == null || depth > 10) return;
        if (v instanceof TextView && !(v instanceof android.widget.EditText)) {
            TextView tv = (TextView) v;
            CharSequence cs = tv.getText();
            if (cs != null && cs.length() > 0) {
                String s = cs.toString();
                if (s.contains("MAX") || s.contains("Max")) {
                    String replaced = s
                            .replace("HerMax (MAX)", "HerMax")
                            .replaceAll("(?<![A-Za-z])(MAX|Max)(?![A-Za-z])", "HerMax");
                    if (!replaced.equals(s)) {
                        tv.setText(replaced);
                    }
                }
            }
        }
        if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            for (int i = 0; i < vg.getChildCount(); i++) {
                rebrandLoginTree(vg.getChildAt(i), depth + 1);
            }
        }
    }

    private static Object resolveLiveRz4(Context ctx) {
        try {
            Context c = (ctx != null) ? ctx : resolveBootApp();
            if (c != null) {
                Class<?> rz4Cls = Class.forName("rz4");
                Object jObj = rz4Cls.getField("j").get(null);
                if (jObj != null) {
                    Object inst = jObj.getClass().getMethod("a", Context.class).invoke(jObj, c);
                    if (inst != null) {
                        rememberRz4(inst);
                        return inst;
                    }
                }
            }
        } catch (Throwable ignored) {}
        WeakReference<Object> ref = sRz4Ref;
        return (ref != null) ? ref.get() : null;
    }

    private static Context resolveBootApp() {
        try {
            Field af = Class.forName("her.mod.Boot").getField("app");
            Object v = af.get(null);
            if (v instanceof Context) return (Context) v;
        } catch (Throwable ignored) {}
        return null;
    }

    /** Keeps Android status & navigation bars 100% transparent with matching light/dark system icons across every theme switch! */
    public static void syncSystemBars(View anyView) {
        try {
            Context ctx = (anyView != null) ? anyView.getContext() : resolveBootApp();
            if (ctx == null || !HerTgUI.isTg(ctx)) return;
            android.app.Activity act = HerTelegramUI.findActivity(ctx);
            if (act == null) act = Cb.currentActivity();
            if (act == null) return;
            android.view.Window win = act.getWindow();
            if (win == null) return;
            boolean isDark = HerTgTheme.isDark(ctx);
            if (Build.VERSION.SDK_INT >= 21) {
                win.addFlags(android.view.WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS);
                win.clearFlags(android.view.WindowManager.LayoutParams.FLAG_TRANSLUCENT_STATUS);
                win.setStatusBarColor(Color.TRANSPARENT);
                win.setNavigationBarColor(Color.TRANSPARENT);
            }
            if (Build.VERSION.SDK_INT >= 29) {
                try {
                    win.setStatusBarContrastEnforced(false);
                    win.setNavigationBarContrastEnforced(false);
                } catch (Throwable ignored) {}
            }
            View decor = win.getDecorView();
            if (decor != null) {
                if (Build.VERSION.SDK_INT >= 30) {
                    try {
                        android.view.WindowInsetsController wic = win.getInsetsController();
                        if (wic != null) {
                            int mask = android.view.WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS
                                    | android.view.WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS;
                            wic.setSystemBarsAppearance(isDark ? 0 : mask, mask);
                        }
                    } catch (Throwable ignored) {}
                }
                int flags = decor.getSystemUiVisibility();
                flags &= ~View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
                if (!isDark) flags |= View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
                if (Build.VERSION.SDK_INT >= 26) {
                    flags &= ~View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
                    if (!isDark) flags |= View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
                }
                decor.setSystemUiVisibility(flags);
            }
        } catch (Throwable ignored) {}
    }

    private static void dispatchNativeTheme(ViewGroup vg) {
        if (vg == null) return;
        try {
            Object rz4 = resolveLiveRz4(vg.getContext());
            if (rz4 == null) return;
            Object mse = rz4.getClass().getMethod("d").invoke(rz4);
            if (mse == null) return;
            Class<?> mseCls = Class.forName("mse");
            rz4.getClass().getMethod("a", ViewGroup.class, mseCls).invoke(null, vg, mse);
        } catch (Throwable ignored) {}
    }

    private static void ensureThemeAttachWatcher(final View target, final int kind) {
        if (target == null || target.getTag(TAG_THEME_ATTACH_WATCHER) != null) return;
        target.setTag(TAG_THEME_ATTACH_WATCHER, Boolean.TRUE);
        target.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override
            public void onViewAttachedToWindow(final View v) {
                try {
                    boolean curDark = HerTgTheme.isDark(v.getContext());
                    Object prev = v.getTag(TAG_LAST_PAINTED_DARK);
                    if (!(prev instanceof Boolean) || ((Boolean) prev).booleanValue() != curDark) {
                        Runnable reApply = new Runnable() {
                            @Override
                            public void run() {
                                try {
                                    if (kind == 1 && v instanceof ViewGroup) {
                                        dispatchNativeTheme((ViewGroup) v);
                                        fixChatsTabLayout((ViewGroup) v);
                                        restyleVisibleChatRows(v, 0);
                                    } else if (kind == 2 && v instanceof ViewGroup) {
                                        dispatchNativeTheme((ViewGroup) v);
                                        fixSettingsOverlayButtons(v);
                                        WeakReference<LinearLayout> ar = sAccountsCardRef;
                                        LinearLayout acc = (ar != null) ? ar.get() : null;
                                        if (acc != null) populateAccountsCard(acc, sAccountsSelfName, sAccountsSelfUser);
                                    } else if (kind == 3 && v instanceof LinearLayout) {
                                        populateAccountsCard((LinearLayout) v, sAccountsSelfName, sAccountsSelfUser);
                                    }
                                    View rv = v.getRootView();
                                    if (rv != null) styleDockAndBadges(rv);
                                    syncSystemBars(v);
                                    HerLiquidDock.invalidateAll();
                                } catch (Throwable ignored) {}
                            }
                        };
                        reApply.run();
                        v.postDelayed(reApply, 95L);
                    }
                } catch (Throwable ignored) {}
            }
            @Override
            public void onViewDetachedFromWindow(View v) {}
        });
    }

    /** Re-paints ALL live HerMax TG chrome (Chats, Settings, Accounts card, Dock) atomically after any Dark/Light switch. */
    public static void refreshAllVisibleChrome(final Context ctx) {
        Runnable task = new Runnable() {
            @Override
            public void run() {
                try {
                    WeakReference<ViewGroup> cr = sChatsRootRef;
                    ViewGroup chatsRoot = (cr != null) ? cr.get() : null;
                    if (chatsRoot != null) {
                        dispatchNativeTheme(chatsRoot);
                        fixChatsTabLayout(chatsRoot);
                        restyleVisibleChatRows(chatsRoot, 0);
                        View rootV = chatsRoot.getRootView();
                        if (rootV != null) styleDockAndBadges(rootV);
                    }
                } catch (Throwable ignored) {}
                try {
                    WeakReference<View> sr = sSettingsRootRef;
                    View settingsRoot = (sr != null) ? sr.get() : null;
                    if (settingsRoot != null) {
                        if (settingsRoot instanceof ViewGroup) {
                            dispatchNativeTheme((ViewGroup) settingsRoot);
                        }
                        fixSettingsOverlayButtons(settingsRoot);
                        View rootV = settingsRoot.getRootView();
                        if (rootV != null) styleDockAndBadges(rootV);
                    }
                } catch (Throwable ignored) {}
                try {
                    WeakReference<LinearLayout> ar = sAccountsCardRef;
                    LinearLayout accCard = (ar != null) ? ar.get() : null;
                    if (accCard != null) {
                        populateAccountsCard(accCard, sAccountsSelfName, sAccountsSelfUser);
                    }
                } catch (Throwable ignored) {}
                try {
                    syncSystemBars(null);
                    HerLiquidDock.invalidateAll();
                } catch (Throwable ignored) {}
            }
        };
        sMain.post(task);
        sMain.postDelayed(task, 110L);
        sMain.postDelayed(task, 280L);
    }

    private static void restyleVisibleChatRows(View v, int depth) {
        if (v == null || depth > 10) return;
        if (v instanceof ViewGroup) {
            String cn = v.getClass().getName();
            if ("eu3".equals(cn) || cn.endsWith(".eu3")) {
                styleChatRow((ViewGroup) v);
                v.invalidate();
                return;
            }
            ViewGroup vg = (ViewGroup) v;
            for (int i = 0; i < vg.getChildCount(); i++) {
                restyleVisibleChatRows(vg.getChildAt(i), depth + 1);
            }
        }
    }

    /** Hooked from HerTelegramUI$TelegramDrawer: syncs drawer Night Mode switch back to MAX AppearanceSettings. */
    public static void syncPolarityToMax(Context ctx, String pol) {
        if (Boolean.TRUE.equals(sSyncingPolarity.get())) return;
        sSyncingPolarity.set(Boolean.TRUE);
        try {
            Object rz4 = resolveLiveRz4(ctx);
            if (rz4 != null) {
                String clsName;
                if ("light".equals(pol)) clsName = "tvd";
                else if ("dark".equals(pol)) clsName = "uvd";
                else clsName = "wvd";
                Class<?> xvdCls = Class.forName("xvd");
                Object modeObj = Class.forName(clsName).getField("b").get(null);
                rz4.getClass().getMethod("f", xvdCls).invoke(rz4, modeObj);
            }
            ModTheme.invalidateThemeCache();
            ModCore.invalidateTitleCache();
            refreshAllVisibleChrome(ctx);
        } catch (Throwable ignored) {
        } finally {
            sSyncingPolarity.set(Boolean.FALSE);
        }
    }

    /** Hooked from rz4.f(Lxvd): keeps HerMax theme_polarity in sync with MAX's native AppearanceSettings screen. */
    public static void syncPolarityFromMax(String maxNightMode) {
        if (Boolean.TRUE.equals(sSyncingPolarity.get())) return;
        sSyncingPolarity.set(Boolean.TRUE);
        try {
            String low = (maxNightMode == null) ? "" : maxNightMode.toLowerCase(Locale.ROOT);
            String pol;
            if (low.equals("disabled") || low.contains("light") || low.contains("day") || low.contains("off")) {
                pol = "light";
            } else if (low.equals("enabled") || low.contains("dark") || low.contains("night") || low.contains("on")) {
                pol = "dark";
            } else {
                pol = "auto";
            }
            final Context app = resolveBootApp();
            if (app != null) {
                ModPrefs.putStr(app, "theme_polarity", pol);
            }
            ModTheme.invalidateThemeCache();
            ModCore.invalidateTitleCache();
            // Post refresh right after rz4.f finishes emitting Lgpj;->m("nightmode") so MAX & HerMax stay 100% locked together!
            sMain.post(new Runnable() {
                @Override
                public void run() {
                    if (app != null) {
                        try {
                            Class.forName("her.mod.ModTheme")
                                .getMethod("notifyAppThemeRefresh", Context.class)
                                .invoke(null, app);
                        } catch (Throwable ignored) {}
                    }
                    refreshAllVisibleChrome(app);
                }
            });
        } catch (Throwable ignored) {
        } finally {
            sSyncingPolarity.set(Boolean.FALSE);
        }
    }

    /** Hooked from qo7.n(Lopl): bypasses oversized pre-built StaticLayout so chat previews rebuild at tgPx size. */
    public static boolean shouldBypassPrebuiltPreview(View qo7) {
        if (qo7 == null || !Boolean.TRUE.equals(qo7.getTag(TAG_CHAT_PREVIEW))) return false;
        try {
            if (!HerTgUI.isTg(qo7.getContext())) return false;
            reapplyChatPreviewIfTagged(qo7);
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    /** Hooked from HerTgUI.styleSettingsRowTitle13: removes bold spans & ALWAYS refreshes live light/dark text colors (fixes white-on-white / black-on-black!). */
    public static void clearSettingsFakeBold(TextView tv) {
        if (tv == null) return;
        try {
            Context ctx = tv.getContext();
            boolean isDark = HerTgTheme.isDark(ctx);
            int titleCol = isDark ? 0xFFFFFFFF : 0xFF141414;
            int subCol = isDark ? 0xFF888888 : 0xFF7A7A7A;

            android.graphics.Typeface reg = android.graphics.Typeface.create(android.graphics.Typeface.SANS_SERIF, android.graphics.Typeface.NORMAL);
            tv.setTypeface(reg, 0);
            if (Build.VERSION.SDK_INT >= 26) {
                try { tv.setFontVariationSettings("'wght' 400"); } catch (Throwable ignored) {}
            }
            tv.setPaintFlags(tv.getPaintFlags() & ~Paint.FAKE_BOLD_TEXT_FLAG);
            if (tv.getPaint() != null) {
                tv.getPaint().setFakeBoldText(false);
                tv.getPaint().setTypeface(reg);
            }
            tv.setTextColor(titleCol);

            CharSequence cs = tv.getText();
            if (cs != null && cs.length() > 0) {
                String raw = cs.toString();
                int nl = raw.indexOf('\n');
                boolean hasSpans = (cs instanceof android.text.Spanned);
                if (hasSpans || (nl > 0 && nl < raw.length() - 1)) {
                    android.text.SpannableStringBuilder ssb = (cs instanceof android.text.SpannableStringBuilder)
                            ? (android.text.SpannableStringBuilder) cs
                            : new android.text.SpannableStringBuilder(cs);
                    // Remove ALL bold/typeface spans AND stale ForegroundColorSpan from old theme polarity
                    Object[] allMetric = ssb.getSpans(0, ssb.length(), android.text.style.MetricAffectingSpan.class);
                    if (allMetric != null) {
                        for (Object s : allMetric) {
                            if (!(s instanceof android.text.style.AbsoluteSizeSpan)) {
                                ssb.removeSpan(s);
                            }
                        }
                    }
                    Object[] oldColors = ssb.getSpans(0, ssb.length(), android.text.style.ForegroundColorSpan.class);
                    if (oldColors != null) {
                        for (Object s : oldColors) {
                            ssb.removeSpan(s);
                        }
                    }
                    if (nl > 0 && nl < ssb.length() - 1) {
                        ssb.setSpan(new android.text.style.ForegroundColorSpan(titleCol), 0, nl, android.text.Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                        ssb.setSpan(new android.text.style.ForegroundColorSpan(subCol), nl + 1, ssb.length(), android.text.Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                    } else {
                        ssb.setSpan(new android.text.style.ForegroundColorSpan(titleCol), 0, ssb.length(), android.text.Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                    }
                    if (ssb != cs) {
                        tv.setText(ssb, TextView.BufferType.SPANNABLE);
                    }
                }
            }
            tv.requestLayout();
            tv.invalidate();
        } catch (Throwable ignored) {}
    }

    private static void clearSettingsTitlesRecursive(View v, int depth) {
        if (v == null || depth > 8) return;
        if (v instanceof TextView && v.getId() == 0x7f0906ab) {
            clearSettingsFakeBold((TextView) v);
            return;
        }
        if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            for (int i = 0; i < vg.getChildCount(); i++) {
                clearSettingsTitlesRecursive(vg.getChildAt(i), depth + 1);
            }
        }
    }

    private static void attachFabScrollBehavior(final View rv, final View fab, final View cam, final float d) {
        if (rv == null || (fab == null && cam == null)) return;
        if (rv.getTag(TAG_FAB_SCROLL_ATTACHED) != null) return;
        rv.setTag(TAG_FAB_SCROLL_ATTACHED, Boolean.TRUE);
        try {
            final int[] state = new int[]{0, 0}; // [lastFirstTop, hiddenFlag]
            final WeakReference<View>[] trackedRef = new WeakReference[]{new WeakReference<View>(null)};
            final float hideShift = 22.0f * d;
            final int dyThreshDown = Math.round(7.0f * d);
            final int dyThreshUp = Math.round(3.0f * d);
            final WeakReference<View> rvRef = new WeakReference<>(rv);
            final WeakReference<View> fabRef = new WeakReference<>(fab);
            final WeakReference<View> camRef = new WeakReference<>(cam);

            rv.getViewTreeObserver().addOnScrollChangedListener(new ViewTreeObserver.OnScrollChangedListener() {
                @Override
                public void onScrollChanged() {
                    View rvv = rvRef.get();
                    if (!(rvv instanceof ViewGroup)) return;
                    ViewGroup rvg = (ViewGroup) rvv;
                    if (rvg.getChildCount() == 0) return;
                    View first = rvg.getChildAt(0);
                    if (first == null) return;
                    boolean atTop = !rvv.canScrollVertically(-1);
                    View prev = trackedRef[0].get();
                    int dy = 0;
                    if (prev != null && prev.getParent() == rvg) {
                        // Exact signed scroll delta even across row boundaries! (prev moving up -> dy > 0)
                        dy = state[0] - prev.getTop();
                    }
                    // Always track current child 0 for the next scroll tick
                    trackedRef[0] = new WeakReference<>(first);
                    state[0] = first.getTop();

                    boolean hidden = (state[1] == 1);
                    if (atTop) {
                        if (hidden) {
                            state[1] = 0;
                            animateFabVisibility(fabRef.get(), true, hideShift, 0L);
                            animateFabVisibility(camRef.get(), true, hideShift, 30L);
                        }
                    } else if (!hidden && dy > dyThreshDown) {
                        state[1] = 1;
                        animateFabVisibility(fabRef.get(), false, hideShift, 0L);
                        animateFabVisibility(camRef.get(), false, hideShift, 20L);
                    } else if (hidden && dy < -dyThreshUp) {
                        state[1] = 0;
                        animateFabVisibility(fabRef.get(), true, hideShift, 0L);
                        animateFabVisibility(camRef.get(), true, hideShift, 30L);
                    }
                }
            });
        } catch (Throwable ignored) {}
    }

    private static void animateFabVisibility(View v, boolean show, float hideShift, long delayMs) {
        if (v == null) return;
        v.animate().cancel();
        if (show) {
            v.animate().alpha(1f).scaleX(1f).scaleY(1f).translationY(0f)
                    .setStartDelay(delayMs).setDuration(250L).setInterpolator(SPRING_SOFT).start();
        } else {
            v.animate().alpha(0f).scaleX(0.68f).scaleY(0.68f).translationY(hideShift)
                    .setStartDelay(delayMs).setDuration(155L).setInterpolator(EASE_OUT).start();
        }
    }

    private static Method findNoArgMethod(Class<?> cls, String name) {
        Class<?> cur = cls;
        while (cur != null && cur != Object.class) {
            try {
                return cur.getDeclaredMethod(name);
            } catch (NoSuchMethodException ignored) {}
            cur = cur.getSuperclass();
        }
        return null;
    }

    private static boolean isVerticalRecyclerView(View v) {
        if (v == null || !v.getClass().getName().contains("RecyclerView")) return false;
        try {
            Method getLm = findNoArgMethod(v.getClass(), "getLayoutManager");
            if (getLm != null) {
                getLm.setAccessible(true);
                Object lm = getLm.invoke(v);
                if (lm != null) {
                    Method canV = findNoArgMethod(lm.getClass(), "canScrollVertically");
                    if (canV != null) {
                        canV.setAccessible(true);
                        Object ok = canV.invoke(lm);
                        if (ok instanceof Boolean) return (Boolean) ok;
                    }
                }
            }
        } catch (Throwable ignored) {}
        return !(v.getParent() != null && v.getParent().getClass().getName().contains("ViewPager2"));
    }

    private static void wireChatsScrollMotion(final View pagerV, final View fab, final View cam, final int accent, final float d) {
        if (pagerV == null) return;
        View rv = pagerV.findViewById(ID_CHATS_LIST_RV);
        if (rv == null && pagerV instanceof ViewGroup) {
            rv = findFirstVerticalRv((ViewGroup) pagerV);
        }
        if (rv != null) {
            tintEdgeEffect(rv, accent);
            animateEnterOnce(rv, 10.0f, 220L, 15L);
            attachFabScrollBehavior(rv, fab, cam, d);
            return;
        }
        // Retry once after ViewPager2 finishes binding its inner chats_list_view
        pagerV.postDelayed(new Runnable() {
            @Override
            public void run() {
                View r2 = pagerV.findViewById(ID_CHATS_LIST_RV);
                if (r2 == null && pagerV instanceof ViewGroup) {
                    r2 = findFirstVerticalRv((ViewGroup) pagerV);
                }
                if (r2 != null) {
                    tintEdgeEffect(r2, accent);
                    attachFabScrollBehavior(r2, fab, cam, d);
                }
            }
        }, 450L);
    }

    private static View findFirstVerticalRv(ViewGroup vg) {
        for (int i = 0; i < vg.getChildCount(); i++) {
            View ch = vg.getChildAt(i);
            if (ch == null) continue;
            if (isVerticalRecyclerView(ch)) return ch;
            if (ch instanceof ViewGroup) {
                View inner = findFirstVerticalRv((ViewGroup) ch);
                if (inner != null) return inner;
            }
        }
        return null;
    }

    /** Enforces TG 13.4.6 dock active tab tint, badge color, and tactile spring bounce on tab switch. */
    public static void styleDockAndBadges(View anyRoot) {
        if (anyRoot == null) return;
        try {
            Context ctx = anyRoot.getContext();
            if (!HerTgUI.isTg(ctx)) return;
            boolean isDark = HerTgTheme.isDark(ctx);
            int barStyle = ModPrefs.getBarStyle(ctx);
            boolean isLiquidDock = (barStyle == 2 || barStyle == 0);
            int activeColor = isLiquidDock
                    ? (isDark ? 0xFFFFFFFF : 0xFF121216)
                    : (isDark ? NIGHT_ACCENT : DAY_DOCK_BADGE);
            int badgeColor = isDark ? NIGHT_DOCK_BADGE : DAY_DOCK_BADGE;
            int inactiveColor = isLiquidDock
                    ? (isDark ? 0xFFB0B3BC : 0xFF4C5058)
                    : (isDark ? 0xFF9A9AA0 : 0xFF666670);

            View dock = anyRoot.findViewById(ID_DOCK);
            if (!(dock instanceof ViewGroup)) return;
            ViewGroup dg = (ViewGroup) dock;
            int selIdx = -1;
            Object prevObj = dg.getTag(TAG_LAST_SEL_TAB);
            int prevIdx = (prevObj instanceof Integer) ? (Integer) prevObj : -1;

            for (int i = 0; i < dg.getChildCount(); i++) {
                View tab = dg.getChildAt(i);
                if (tab == null) continue;
                attachSpringPress(tab, 0.93f);
                boolean sel = tab.isSelected();
                if (sel) selIdx = i;
                int tint = sel ? activeColor : inactiveColor;
                View icon = tab.findViewById(ID_DOCK_ICON);
                if (icon instanceof ImageView) {
                    ImageView iv = (ImageView) icon;
                    iv.setImageTintList(ColorStateList.valueOf(tint));
                    iv.setColorFilter(tint, android.graphics.PorterDuff.Mode.SRC_IN);
                    if (sel && prevIdx >= 0 && prevIdx != i) {
                        iv.animate().cancel();
                        iv.setScaleX(0.80f);
                        iv.setScaleY(0.80f);
                        iv.animate().scaleX(1.0f).scaleY(1.0f)
                                .setDuration(270L).setInterpolator(SPRING_TAP).start();
                    }
                }
                View label = tab.findViewById(ID_DOCK_LABEL);
                if (label instanceof TextView) {
                    ((TextView) label).setTextColor(ColorStateList.valueOf(tint));
                    if (sel && prevIdx >= 0 && prevIdx != i) {
                        label.animate().cancel();
                        label.setScaleX(0.92f);
                        label.setScaleY(0.92f);
                        label.animate().scaleX(1.0f).scaleY(1.0f)
                                .setDuration(220L).setInterpolator(SPRING_SOFT).start();
                    }
                }
                View badge = tab.findViewById(ID_DOCK_BADGE);
                if (badge != null) {
                    float dd = HerTgTheme.dp(ctx);
                    badge.setScaleX(0.76f);
                    badge.setScaleY(0.76f);
                    badge.setTranslationX(-3.0f * dd);
                    badge.setTranslationY(2.5f * dd);
                    try {
                        Field oField = badge.getClass().getField("o");
                        Object bg = oField.get(badge);
                        if (bg instanceof GradientDrawable) {
                            ((GradientDrawable) bg).setColor(ColorStateList.valueOf(badgeColor));
                            badge.invalidate();
                        }
                    } catch (Throwable ignored) {}
                }
            }
            if (selIdx >= 0 && selIdx != prevIdx) {
                dg.setTag(TAG_LAST_SEL_TAB, Integer.valueOf(selIdx));
                HerLiquidDock.onTabChanged(dg);
            }
            attachMainTabAnimations(anyRoot, selIdx, prevIdx);
        } catch (Throwable ignored) {}
    }

    private static int tabOrderForId(int id) {
        if (id == ID_TAB_CONTACTS) return 0;
        if (id == ID_TAB_CALLS) return 1;
        if (id == ID_TAB_CHATS) return 2;
        if (id == ID_TAB_SETTINGS) return 3;
        return -1;
    }

    private static void playTabEnterAnim(final View child, final int dir) {
        if (child == null) return;
        try {
            final float pxd = tgPx(child.getContext());
            child.animate().cancel();
            child.setAlpha(0.01f);
            child.setTranslationX(dir * 14.0f * pxd);
            child.setScaleX(1.0f);
            child.setScaleY(1.0f);
            HerLiquidDock.onTabTransitionStart();

            final Runnable startAnim = new Runnable() {
                @Override
                public void run() {
                    try {
                        child.setLayerType(View.LAYER_TYPE_HARDWARE, null);
                        child.setAlpha(0.32f);
                        child.setTranslationX(dir * 14.0f * pxd);
                        child.animate()
                                .alpha(1.0f)
                                .translationX(0f)
                                .setDuration(200L)
                                .setInterpolator(TAB_EASE)
                                .withEndAction(new Runnable() {
                                    @Override
                                    public void run() {
                                        child.setLayerType(View.LAYER_TYPE_NONE, null);
                                        child.setAlpha(1.0f);
                                        child.setTranslationX(0f);
                                        HerLiquidDock.onTabTransitionEnd();
                                    }
                                })
                                .start();
                    } catch (Throwable ignored) {
                        child.setLayerType(View.LAYER_TYPE_NONE, null);
                        child.setAlpha(1.0f);
                        child.setTranslationX(0f);
                        HerLiquidDock.onTabTransitionEnd();
                    }
                }
            };

            final ViewTreeObserver vto = child.getViewTreeObserver();
            if (vto != null && vto.isAlive()) {
                vto.addOnPreDrawListener(new ViewTreeObserver.OnPreDrawListener() {
                    @Override
                    public boolean onPreDraw() {
                        ViewTreeObserver cur = child.getViewTreeObserver();
                        if (cur != null && cur.isAlive()) {
                            cur.removeOnPreDrawListener(this);
                        }
                        startAnim.run();
                        return true;
                    }
                });
            } else {
                startAnim.run();
            }
        } catch (Throwable ignored) {
            child.setLayerType(View.LAYER_TYPE_NONE, null);
            child.setAlpha(1.0f);
            child.setTranslationX(0f);
            HerLiquidDock.onTabTransitionEnd();
        }
    }

    /** Attaches smooth directional slide+fade+scale transitions to MainScreen's tab container. */
    public static void attachMainTabAnimations(View anyRoot, int selIdx, int prevIdx) {
        if (anyRoot == null) return;
        try {
            if (!HerTgUI.isTg(anyRoot.getContext())) return;
            View mcV = anyRoot.findViewById(ID_MAIN_CONTAINER);
            if (!(mcV instanceof ViewGroup)) return;
            ViewGroup mc = (ViewGroup) mcV;
            if (mc.getTag(TAG_TAB_ANIM_ATTACHED) == null) {
                mc.setTag(TAG_TAB_ANIM_ATTACHED, Boolean.TRUE);
                // Seed current visible child so cold-start renders with zero flash
                for (int i = 0; i < mc.getChildCount(); i++) {
                    View ch = mc.getChildAt(i);
                    if (ch != null && ch.getVisibility() == View.VISIBLE && tabOrderForId(ch.getId()) >= 0) {
                        sLastTabId = ch.getId();
                        break;
                    }
                }
                mc.setOnHierarchyChangeListener(new ViewGroup.OnHierarchyChangeListener() {
                    @Override
                    public void onChildViewAdded(View parent, View child) {
                        if (child == null) return;
                        int newId = child.getId();
                        int newOrd = tabOrderForId(newId);
                        if (newOrd < 0) return;
                        int oldId = sLastTabId;
                        sLastTabId = newId;
                        if (oldId != -1 && oldId != newId) {
                            int oldOrd = tabOrderForId(oldId);
                            int dir = (oldOrd >= 0 && newOrd < oldOrd) ? -1 : 1;
                            playTabEnterAnim(child, dir);
                            View rootV = parent.getRootView();
                            if (rootV != null) {
                                HerLiquidDock.onTabChanged(rootV.findViewById(ID_DOCK));
                            }
                        }
                    }
                    @Override
                    public void onChildViewRemoved(View parent, View child) {}
                });
            }
            if (selIdx >= 0 && prevIdx >= 0 && selIdx != prevIdx) {
                int targetId = -1;
                if (selIdx == 0) targetId = ID_TAB_CONTACTS;
                else if (selIdx == 1) targetId = ID_TAB_CALLS;
                else if (selIdx == 2) targetId = ID_TAB_CHATS;
                else if (selIdx == 3) targetId = ID_TAB_SETTINGS;
                View target = (targetId != -1) ? mc.findViewById(targetId) : null;
                if (target != null && targetId != sLastTabId) {
                    sLastTabId = targetId;
                    playTabEnterAnim(target, selIdx < prevIdx ? -1 : 1);
                }
            }
        } catch (Throwable ignored) {}
    }

    /** Replaces the broken drawer Calls handset path with a crisp, symmetric outline phone icon. */
    public static void drawDrawerCallsIcon(Canvas canvas, float cx, float cy, float d, Paint paint) {
        if (canvas == null || paint == null) return;
        float s = (21.0f * d) / 24.0f;
        android.graphics.Path p = new android.graphics.Path();
        float ox = cx - 12.0f * s;
        float oy = cy - 12.0f * s;
        // Standard symmetric Material outline phone handset (24x24 viewport)
        p.moveTo(ox + 6.62f * s, oy + 10.79f * s);
        p.cubicTo(ox + 8.06f * s, oy + 13.62f * s, ox + 10.38f * s, oy + 15.94f * s, ox + 13.21f * s, oy + 17.38f * s);
        p.lineTo(ox + 15.41f * s, oy + 15.18f * s);
        p.cubicTo(ox + 15.69f * s, oy + 14.90f * s, ox + 16.08f * s, oy + 14.82f * s, ox + 16.43f * s, oy + 14.93f * s);
        p.cubicTo(ox + 17.55f * s, oy + 15.30f * s, ox + 18.75f * s, oy + 15.50f * s, ox + 20.00f * s, oy + 15.50f * s);
        p.cubicTo(ox + 20.55f * s, oy + 15.50f * s, ox + 21.00f * s, oy + 15.95f * s, ox + 21.00f * s, oy + 16.50f * s);
        p.lineTo(ox + 21.00f * s, oy + 20.00f * s);
        p.cubicTo(ox + 21.00f * s, oy + 20.55f * s, ox + 20.55f * s, oy + 21.00f * s, ox + 20.00f * s, oy + 21.00f * s);
        p.cubicTo(ox + 10.61f * s, oy + 21.00f * s, ox + 3.00f * s, oy + 13.39f * s, ox + 3.00f * s, oy + 4.00f * s);
        p.cubicTo(ox + 3.00f * s, oy + 3.45f * s, ox + 3.45f * s, oy + 3.00f * s, ox + 4.00f * s, oy + 3.00f * s);
        p.lineTo(ox + 7.50f * s, oy + 3.00f * s);
        p.cubicTo(ox + 8.05f * s, oy + 3.00f * s, ox + 8.50f * s, oy + 3.45f * s, ox + 8.50f * s, oy + 4.00f * s);
        p.cubicTo(ox + 8.50f * s, oy + 5.25f * s, ox + 8.70f * s, oy + 6.45f * s, ox + 9.07f * s, oy + 7.57f * s);
        p.cubicTo(ox + 9.18f * s, oy + 7.92f * s, ox + 9.10f * s, oy + 8.31f * s, ox + 8.82f * s, oy + 8.59f * s);
        p.close();
        Paint.Style oldStyle = paint.getStyle();
        float oldW = paint.getStrokeWidth();
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(1.75f * d);
        paint.setStrokeCap(Paint.Cap.ROUND);
        paint.setStrokeJoin(Paint.Join.ROUND);
        canvas.drawPath(p, paint);
        paint.setStyle(oldStyle);
        paint.setStrokeWidth(oldW);
    }

    /** Handles self Profile action buttons ("Фото" idx=0, "Изм." idx=2) with proper MAX &type=contact routes. */
    public static void onSelfProfileAction(Context ctx, ViewGroup root, long uid, int idx) {
        try {
            long id = (uid > 0L) ? uid : HerTgUsernames.resolveUid(ctx);
            if (idx == 0) {
                // "Фото": open ProfileAvatarsScreen with &type=contact, fallback to ProfileEditScreen
                if (id > 0L) {
                    if (HerTelegramUI.navigateRoute(":profile/avatars?id=" + id + "&type=contact")) return;
                    if (HerTelegramUI.navigateRoute(":profile/edit?id=" + id + "&type=contact")) return;
                }
                if (root != null) {
                    View av = root.findViewById(0x7f09092a);
                    if (av != null) av.performClick();
                }
            } else if (idx == 2) {
                // "Изм.": open ProfileEditScreen with required &type=contact parameter
                if (id > 0L) {
                    if (HerTelegramUI.navigateRoute(":profile/edit?id=" + id + "&type=contact")) return;
                }
                if (HerTelegramUI.navigateRoute(":settings")) return;
            }
        } catch (Throwable ignored) {}
    }

    /** Lightweight no-op: dense Liquid Glass no longer re-renders RecyclerView per frame. */
    public static void invalidateGlass(View anyView) {
        // intentionally empty for silky 60/120fps scrolling
    }

    // -------------------------------------------------------------------------
    // Multi-account cache & switching (reads real gjd/kab/g8/sni/byg/jm6 via reflection)
    // -------------------------------------------------------------------------
    public static void cacheOtherAccounts(List<?> gjdList) {
        if (gjdList == null || gjdList.isEmpty()) {
            sOtherAccounts = Collections.emptyList();
            return;
        }
        try {
            ArrayList<AccountEntry> out = new ArrayList<>(gjdList.size());
            for (Object item : gjdList) {
                if (item == null) continue;
                try {
                    Class<?> cls = item.getClass();
                    Object kabObj = cls.getField("a").get(item);
                    int accId = -1;
                    if (kabObj != null) {
                        accId = kabObj.getClass().getField("a").getInt(kabObj);
                    }
                    if (accId < 0) continue;
                    Object nameObj = cls.getField("b").get(item);
                    String name = (nameObj != null) ? nameObj.toString() : "";
                    String avatarUrl = "";
                    try {
                        Object avObj = cls.getField("c").get(item);
                        if (avObj != null) avatarUrl = avObj.toString();
                    } catch (Throwable ignored) {}
                    long cid = 0L;
                    try { cid = cls.getField("d").getLong(item); } catch (Throwable ignored) {}
                    String init = "";
                    try {
                        Object initObj = cls.getField("e").get(item);
                        if (initObj != null) init = initObj.toString();
                    } catch (Throwable ignored) {}
                    out.add(new AccountEntry(accId, name, avatarUrl, cid, init));
                } catch (Throwable ignored) {}
            }
            sOtherAccounts = out;
            // If Settings card already rendered before p5 resolved profiles, refresh it on UI thread.
            final WeakReference<LinearLayout> ref = sAccountsCardRef;
            final LinearLayout card = (ref != null) ? ref.get() : null;
            if (card != null && !out.isEmpty()) {
                sMain.post(new Runnable() {
                    @Override
                    public void run() {
                        LinearLayout c = (sAccountsCardRef != null) ? sAccountsCardRef.get() : null;
                        if (c != null && c.isAttachedToWindow()) {
                            populateAccountsCard(c, sAccountsSelfName, sAccountsSelfUser);
                        }
                    }
                });
            }
        } catch (Throwable ignored) {}
    }

    private static int resolveCurrentAccountId(Context ctx) {
        // Primary: active screen's arg_account_id_override via jm6.b().k().b() (exact MAX mechanism)
        try {
            Object jm6 = resolveRouter();
            if (jm6 != null) {
                Object voe = jm6.getClass().getMethod("b").invoke(jm6);
                if (voe != null) {
                    Object uoe = voe.getClass().getMethod("k").invoke(voe);
                    if (uoe != null) {
                        Object kab = uoe.getClass().getMethod("b").invoke(uoe);
                        if (kab != null) {
                            return kab.getClass().getField("a").getInt(kab);
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
        // Fallback: match current user ID against Lg8.c() account scopes
        try {
            long curUid = (ctx != null) ? HerTgUsernames.resolveUid(ctx) : 0L;
            if (curUid > 0L) {
                Class<?> g8 = Class.forName("g8");
                Object mapObj = g8.getMethod("c").invoke(null);
                if (mapObj instanceof Map) {
                    for (Map.Entry<?, ?> e : ((Map<?, ?>) mapObj).entrySet()) {
                        Object key = e.getKey();
                        Object h7 = e.getValue();
                        if (key == null || h7 == null) continue;
                        long uid = readScopeUserId(h7);
                        if (uid == curUid) {
                            return key.getClass().getField("a").getInt(key);
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
        return -1;
    }

    private static long readScopeUserId(Object h7) {
        try {
            Object sni = h7.getClass().getField("a").get(h7);
            if (sni == null) return -1L;
            Object accessor = sni.getClass().getField("g").get(sni);
            if (accessor == null) return -1L;
            Object kri = accessor.getClass().getMethod("c", int.class).invoke(accessor, 0x53);
            if (kri == null) return -1L;
            Object v = kri.getClass().getMethod("v").invoke(kri);
            return (v instanceof Number) ? ((Number) v).longValue() : -1L;
        } catch (Throwable ignored) {
            return -1L;
        }
    }

    private static AccountEntry readAccountFromScope(int id, Object h7, AccountEntry cached) {
        long uid = (cached != null) ? cached.contactId : 0L;
        String name = (cached != null && !isFallbackAccountName(cached.name)) ? cached.name : "";
        String avatarUrl = (cached != null) ? cached.avatarUrl : "";
        String init = (cached != null && cached.initials != null) ? cached.initials : "";
        try {
            Object sni = (h7 != null) ? h7.getClass().getField("a").get(h7) : null;
            Object accessor = (sni != null) ? sni.getClass().getField("g").get(sni) : null;
            if (accessor != null) {
                Method getSvc = accessor.getClass().getMethod("c", int.class);
                Object kri = getSvc.invoke(accessor, 0x53);
                if (kri != null) {
                    Object v = kri.getClass().getMethod("v").invoke(kri);
                    if (v instanceof Number) {
                        long sUid = ((Number) v).longValue();
                        if (sUid > 0L) uid = sUid;
                    }
                }
                if (uid > 0L) {
                    Object byg = getSvc.invoke(accessor, 0xe2);
                    if (byg != null) {
                        Object flow = byg.getClass().getMethod("c", long.class).invoke(byg, uid);
                        Object fng = (flow != null) ? flow.getClass().getMethod("getValue").invoke(flow) : null;
                        Object qr5 = (fng != null) ? fng.getClass().getField("d").get(fng) : null;
                        if (qr5 != null) {
                            if (name.isEmpty()) {
                                Object n = qr5.getClass().getMethod("h", boolean.class).invoke(qr5, Boolean.FALSE);
                                if (n != null && !n.toString().trim().isEmpty()) {
                                    name = n.toString().trim();
                                }
                            }
                            if (avatarUrl.isEmpty()) {
                                Object x51j = Class.forName("x51").getField("j").get(null);
                                Class<?> v51Cls = Class.forName("v51");
                                Object av = qr5.getClass().getMethod("y", v51Cls).invoke(qr5, x51j);
                                if (av != null && !av.toString().trim().isEmpty()) {
                                    avatarUrl = av.toString().trim();
                                }
                            }
                            if (init.isEmpty()) {
                                Object ini = qr5.getClass().getMethod("u").invoke(qr5);
                                if (ini != null && !ini.toString().trim().isEmpty()) {
                                    init = ini.toString().trim();
                                }
                            }
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
        if (name.isEmpty()) {
            name = "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 #" + (id + 1);
        }
        return new AccountEntry(id, name, avatarUrl, uid, init);
    }

    private static boolean isFallbackAccountName(String name) {
        if (name == null) return true;
        String t = name.trim();
        return t.isEmpty() || t.startsWith("\u0410\u043a\u043a\u0430\u0443\u043d\u0442 ");
    }

    private static AccountEntry findCachedAccount(List<AccountEntry> cachedList, int id) {
        if (cachedList == null) return null;
        for (AccountEntry e : cachedList) {
            if (e != null && e.accountId == id) return e;
        }
        return null;
    }

    private static AccountEntry resolveCurrentAccountEntry(Context ctx, int currentAccountId) {
        if (currentAccountId < 0) return null;
        try {
            Class<?> g8 = Class.forName("g8");
            Object mapObj = g8.getMethod("c").invoke(null);
            if (mapObj instanceof Map) {
                for (Map.Entry<?, ?> e : ((Map<?, ?>) mapObj).entrySet()) {
                    Object key = e.getKey();
                    Object h7 = e.getValue();
                    if (key == null || h7 == null) continue;
                    int id = key.getClass().getField("a").getInt(key);
                    if (id == currentAccountId) {
                        return readAccountFromScope(id, h7, null);
                    }
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static List<AccountEntry> resolveAllOtherAccounts(Context ctx, int currentAccountId, long currentUid) {
        List<AccountEntry> cached = sOtherAccounts;
        ArrayList<AccountEntry> result = new ArrayList<>();
        HashSet<Integer> seenIds = new HashSet<>();
        try {
            Class<?> g8 = Class.forName("g8");
            Object mapObj = g8.getMethod("c").invoke(null);
            if (mapObj instanceof Map) {
                for (Map.Entry<?, ?> e : ((Map<?, ?>) mapObj).entrySet()) {
                    Object key = e.getKey();
                    Object h7 = e.getValue();
                    if (key == null || h7 == null) continue;
                    int id = key.getClass().getField("a").getInt(key);
                    if (id < 0) continue;
                    if (currentAccountId >= 0 && id == currentAccountId) continue;
                    long scopeUid = readScopeUserId(h7);
                    if (scopeUid <= 0L) continue;
                    if (currentUid > 0L && scopeUid == currentUid) continue;
                    AccountEntry entry = readAccountFromScope(id, h7, findCachedAccount(cached, id));
                    result.add(entry);
                    seenIds.add(Integer.valueOf(id));
                }
            }
        } catch (Throwable ignored) {}
        if (cached != null) {
            for (AccountEntry c : cached) {
                if (c == null || c.accountId < 0) continue;
                if (seenIds.contains(Integer.valueOf(c.accountId))) continue;
                if (currentAccountId >= 0 && c.accountId == currentAccountId) continue;
                if (currentUid > 0L && c.contactId > 0L && c.contactId == currentUid) continue;
                result.add(c);
                seenIds.add(Integer.valueOf(c.accountId));
            }
        }
        Collections.sort(result, new java.util.Comparator<AccountEntry>() {
            @Override
            public int compare(AccountEntry a, AccountEntry b) {
                return Integer.compare(a.accountId, b.accountId);
            }
        });
        return result;
    }

    public static boolean switchToAccount(int accountId) {
        try {
            if (accountId < 0) return false;
            int currentId = resolveCurrentAccountId(null);
            if (currentId >= 0 && accountId == currentId) {
                android.util.Log.i("HerMultiAcc", "Ignored switch to active account " + accountId);
                return false;
            }
            Class<?> kabCls = Class.forName("kab");
            Constructor<?> kabCtor = kabCls.getConstructor(int.class);
            Object kab = kabCtor.newInstance(accountId);

            Class<?> g8 = Class.forName("g8");
            Object mapObj = g8.getMethod("c").invoke(null);
            if (!(mapObj instanceof Map) || !((Map<?, ?>) mapObj).containsKey(kab)) {
                android.util.Log.w("HerMultiAcc", "Account scope not found in g8 for id=" + accountId);
                return false;
            }

            Object jm6 = resolveRouter();
            if (jm6 == null) {
                android.util.Log.w("HerMultiAcc", "Router jm6 is null");
                return false;
            }
            // Clear stale secondary-account cache before navigating so the target account reads fresh data.
            sOtherAccounts = Collections.emptyList();
            Method cMethod = jm6.getClass().getMethod("c", String.class, Bundle.class, kabCls);
            Object ret = cMethod.invoke(jm6, ":chat-list", null, kab);
            boolean ok = Boolean.TRUE.equals(ret);
            android.util.Log.i("HerMultiAcc", "switchToAccount(" + currentId + " -> " + accountId + ") => " + ok);
            return ok;
        } catch (Throwable t) {
            android.util.Log.e("HerMultiAcc", "switchToAccount(" + accountId + ") failed", t);
            return false;
        }
    }

    public static boolean openAddAccount() {
        try {
            Class<?> kabCls = Class.forName("kab");
            Object curKab = null;
            try {
                // Find lowest free local account id (matches Lyjd;->i())
                Class<?> g8 = Class.forName("g8");
                Object mapObj = g8.getMethod("c").invoke(null);
                int maxId = 0;
                if (mapObj instanceof Map) {
                    for (Object k : ((Map<?, ?>) mapObj).keySet()) {
                        if (k == null) continue;
                        int id = k.getClass().getField("a").getInt(k);
                        if (id >= maxId) maxId = id + 1;
                    }
                }
                curKab = kabCls.getConstructor(int.class).newInstance(maxId);
            } catch (Throwable ignored) {
                curKab = kabCls.getField("b").get(null);
            }

            Object jm6 = resolveRouter();
            if (jm6 == null) return false;
            Bundle b = new Bundle();
            b.putString("force_push", "true");
            Method cMethod = jm6.getClass().getMethod("c", String.class, Bundle.class, kabCls);
            Object ret = cMethod.invoke(jm6, ":login", b, curKab);
            return Boolean.TRUE.equals(ret);
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static Object resolveRouter() throws Exception {
        Class<?> km6Cls = Class.forName("km6");
        Field aField = km6Cls.getField("a");
        Object km6 = aField.get(null);
        Object lazy = km6Cls.getMethod("a").invoke(km6);
        return lazy.getClass().getMethod("getValue").invoke(lazy);
    }

    public static void populateAccountsCard(final LinearLayout card, final String selfName, final String selfUsername) {
        if (card == null) return;
        sAccountsCardRef = new WeakReference<>(card);
        sAccountsSelfName = (selfName == null) ? "" : selfName;
        sAccountsSelfUser = (selfUsername == null) ? "" : selfUsername;
        ensureThemeAttachWatcher(card, 3);
        try {
            final Context ctx = card.getContext();
            final boolean isDark = HerTgTheme.isDark(ctx);
            card.setTag(TAG_LAST_PAINTED_DARK, Boolean.valueOf(isDark));
            final float d = HerTgTheme.dp(ctx);

            int cardBg = isDark ? 0xFF181818 : 0xFFFFFFFF;
            int headerColor = isDark ? NIGHT_ACCENT_SOFT : 0xFF2A75BB;
            int titleColor = isDark ? 0xFFFFFFFF : 0xFF141414;
            int subColor = isDark ? 0xFF888888 : 0xFF7A7A7A;
            int accent = isDark ? NIGHT_ACCENT : 0xFF2499F0;
            int divColor = isDark ? 0xFF262626 : 0xFFEAEAEA;

            GradientDrawable bg = new GradientDrawable();
            bg.setCornerRadius(16.0f * d);
            bg.setColor(cardBg);
            card.setBackground(bg);

            int pL = Math.round(16.0f * d);
            int pT = Math.round(12.0f * d);
            int pR = Math.round(14.0f * d);
            int pB = Math.round(10.0f * d);
            card.setPadding(pL, pT, pR, pB);
            card.removeAllViews();
            animateEnterOnce(card, 12.0f, 220L, 0L);

            // Section header
            TextView hdr = new TextView(ctx);
            hdr.setText("\u0410\u043a\u043a\u0430\u0443\u043d\u0442\u044b");
            hdr.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 13.5f);
            hdr.setTypeface(HerTgTheme.robotoMedium(), 0);
            if (hdr.getPaint() != null) hdr.getPaint().setFakeBoldText(false);
            hdr.setTextColor(headerColor);
            LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            hlp.bottomMargin = Math.round(6.0f * d);
            card.addView(hdr, hlp);

            // Resolve active account ID and live profile directly from Lg8
            int currentAccountId = resolveCurrentAccountId(ctx);
            long currentUid = 0L;
            try { currentUid = HerTgUsernames.resolveUid(ctx); } catch (Throwable ignored) {}
            AccountEntry curEntry = resolveCurrentAccountEntry(ctx, currentAccountId);
            if (currentUid <= 0L && curEntry != null && curEntry.contactId > 0L) {
                currentUid = curEntry.contactId;
            }

            // Current account row
            String displaySelf = (selfName == null || selfName.trim().isEmpty())
                    ? ((curEntry != null && !isFallbackAccountName(curEntry.name)) ? curEntry.name : "\u041f\u0440\u043e\u0444\u0438\u043b\u044c")
                    : selfName.replaceAll("[\\s\\u00a0\\u200b\\u2060]+", " ").trim();
            String cleanUser = (selfUsername == null) ? "" : selfUsername.replaceAll("[\\s\\u00a0\\u200b\\u2060]+", "").trim();
            if (cleanUser.startsWith("@")) cleanUser = cleanUser.substring(1).trim();
            String labelSelf = cleanUser.isEmpty()
                    ? displaySelf
                    : (displaySelf + " \u00b7 @" + cleanUser);
            String selfAvatarUrl = "";
            if (curEntry != null && curEntry.avatarUrl != null && !curEntry.avatarUrl.isEmpty()) {
                selfAvatarUrl = curEntry.avatarUrl;
            } else {
                try {
                    selfAvatarUrl = ModPrefs.getStr(ctx, "tg_self_avatar", "");
                } catch (Throwable ignored) {}
            }
            View selfRow = buildAccountRow(ctx, d, displaySelf, labelSelf, selfAvatarUrl, accent, titleColor, subColor, true, false);
            attachRippleFg(selfRow, 12.0f, isDark);
            attachSpringPress(selfRow, 0.985f);
            selfRow.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    long uid = HerTgUsernames.resolveUid(ctx);
                    if (uid > 0L) {
                        HerTelegramUI.navigateRoute(":profile?id=" + uid + "&type=contact");
                    }
                }
            });
            card.addView(selfRow);

            // Secondary accounts resolved live from Lg8/Lbyg + p5.smali cache (never includes current account)
            List<AccountEntry> others = resolveAllOtherAccounts(ctx, currentAccountId, currentUid);
            for (int i = 0; i < others.size(); i++) {
                final AccountEntry entry = others.get(i);
                if (currentAccountId >= 0 && entry.accountId == currentAccountId) continue;
                card.addView(makeSubtleRowDivider(ctx, d, divColor));
                int avatarColor = AVATAR_COLORS[(i + 3) % AVATAR_COLORS.length];
                String initSrc = (entry.initials != null && !entry.initials.trim().isEmpty()) ? entry.initials : entry.name;
                View row = buildAccountRow(ctx, d, initSrc, entry.name, entry.avatarUrl, avatarColor, titleColor, subColor, false, true);
                attachRippleFg(row, 12.0f, isDark);
                attachSpringPress(row, 0.985f);
                row.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        switchToAccount(entry.accountId);
                    }
                });
                card.addView(row);
            }

            // Add account row (if fewer than 2 total accounts shown, allow adding 2nd account easily)
            if (others.isEmpty()) {
                card.addView(makeSubtleRowDivider(ctx, d, divColor));
                LinearLayout addRow = new LinearLayout(ctx);
                addRow.setOrientation(LinearLayout.HORIZONTAL);
                addRow.setGravity(Gravity.CENTER_VERTICAL);
                addRow.setLayoutParams(new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, Math.round(44.0f * d)));

                TextView plus = new TextView(ctx);
                plus.setText("+");
                plus.setGravity(Gravity.CENTER);
                plus.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 18.0f);
                plus.setTextColor(accent);
                GradientDrawable pbg = new GradientDrawable();
                pbg.setShape(GradientDrawable.OVAL);
                pbg.setColor((accent & 0x00FFFFFF) | 0x26000000);
                plus.setBackground(pbg);
                LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(
                        Math.round(32.0f * d), Math.round(32.0f * d));
                plp.rightMargin = Math.round(12.0f * d);
                addRow.addView(plus, plp);

                TextView addTv = new TextView(ctx);
                addTv.setText("\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442");
                addTv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 15.0f);
                addTv.setTypeface(HerTgTheme.robotoRegular(), 0);
                if (addTv.getPaint() != null) addTv.getPaint().setFakeBoldText(false);
                addTv.setTextColor(accent);
                addRow.addView(addTv, new LinearLayout.LayoutParams(
                        0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

                attachRippleFg(addRow, 12.0f, isDark);
                attachSpringPress(addRow, 0.985f);
                addRow.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        openAddAccount();
                    }
                });
                card.addView(addRow);
            }
        } catch (Throwable ignored) {}
    }

    private static View makeSubtleRowDivider(Context ctx, float d, int color) {
        View div = new View(ctx);
        div.setBackgroundColor(color);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, Math.round(0.6f * d)));
        lp.leftMargin = Math.round(44.0f * d);
        div.setLayoutParams(lp);
        return div;
    }

    private static void loadCircularAvatarAsync(final ImageView target, final String url, final int sizePx) {
        if (target == null || url == null || url.isEmpty()) return;
        target.setTag(TAG_AVATAR_URL, url);
        Bitmap cached = sAvatarCache.get(url);
        if (cached != null && !cached.isRecycled()) {
            target.setImageBitmap(cached);
            target.setAlpha(1.0f);
            target.setVisibility(View.VISIBLE);
            return;
        }
        final WeakReference<ImageView> ref = new WeakReference<>(target);
        sAvatarExec.execute(new Runnable() {
            @Override
            public void run() {
                Bitmap raw = null;
                HttpURLConnection conn = null;
                InputStream is = null;
                try {
                    if (url.startsWith("http://") || url.startsWith("https://")) {
                        conn = (HttpURLConnection) new URL(url).openConnection();
                        conn.setConnectTimeout(6000);
                        conn.setReadTimeout(7000);
                        conn.setInstanceFollowRedirects(true);
                        int code = conn.getResponseCode();
                        if (code >= 200 && code < 300) {
                            is = conn.getInputStream();
                            raw = BitmapFactory.decodeStream(is);
                        }
                    } else if (url.startsWith("file://")) {
                        raw = BitmapFactory.decodeFile(url.substring(7));
                    } else if (url.startsWith("/")) {
                        raw = BitmapFactory.decodeFile(url);
                    }
                    if (raw == null) return;
                    final Bitmap circ = toCircularBitmap(raw, Math.max(64, sizePx));
                    if (circ != raw) raw.recycle();
                    if (circ == null) return;
                    sAvatarCache.put(url, circ);
                    sMain.post(new Runnable() {
                        @Override
                        public void run() {
                            ImageView iv = ref.get();
                            if (iv == null) return;
                            if (!url.equals(iv.getTag(TAG_AVATAR_URL))) return;
                            iv.setImageBitmap(circ);
                            iv.setVisibility(View.VISIBLE);
                            iv.setAlpha(0f);
                            iv.animate().alpha(1f).setDuration(180L).start();
                        }
                    });
                } catch (Throwable ignored) {
                } finally {
                    try { if (is != null) is.close(); } catch (Throwable ignored) {}
                    try { if (conn != null) conn.disconnect(); } catch (Throwable ignored) {}
                }
            }
        });
    }

    private static Bitmap toCircularBitmap(Bitmap src, int outSize) {
        int sw = src.getWidth();
        int sh = src.getHeight();
        if (sw <= 0 || sh <= 0) return null;
        int min = Math.min(sw, sh);
        int x0 = (sw - min) / 2;
        int y0 = (sh - min) / 2;
        Bitmap sq = Bitmap.createBitmap(src, x0, y0, min, min);
        Bitmap scaled = (min == outSize) ? sq : Bitmap.createScaledBitmap(sq, outSize, outSize, true);
        if (scaled != sq) sq.recycle();
        Bitmap out = Bitmap.createBitmap(outSize, outSize, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(out);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        p.setShader(new BitmapShader(scaled, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP));
        float r = outSize * 0.5f;
        c.drawCircle(r, r, r, p);
        scaled.recycle();
        return out;
    }

    private static View buildAccountRow(Context ctx, float d, String initialSrc, String label, String avatarUrl,
                                        int circleColor, int titleColor, int subColor,
                                        boolean isCurrent, boolean showChevron) {
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.round(50.0f * d)));

        String letter = "H";
        if (initialSrc != null) {
            String t = initialSrc.trim();
            if (!t.isEmpty()) letter = t.substring(0, 1).toUpperCase(Locale.ROOT);
        }

        int avSz = Math.round(36.0f * d);
        FrameLayout avWrap = new FrameLayout(ctx);

        TextView avatar = new TextView(ctx);
        avatar.setText(letter);
        avatar.setGravity(Gravity.CENTER);
        avatar.setTextColor(Color.WHITE);
        avatar.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 14.5f);
        avatar.setTypeface(HerTgTheme.robotoMedium(), 0);
        if (avatar.getPaint() != null) avatar.getPaint().setFakeBoldText(false);
        GradientDrawable avBg = new GradientDrawable();
        avBg.setShape(GradientDrawable.OVAL);
        avBg.setColor(circleColor);
        avatar.setBackground(avBg);
        avWrap.addView(avatar, new FrameLayout.LayoutParams(avSz, avSz));

        ImageView avImg = new ImageView(ctx);
        avImg.setScaleType(ImageView.ScaleType.CENTER_CROP);
        avImg.setVisibility(View.GONE);
        avWrap.addView(avImg, new FrameLayout.LayoutParams(avSz, avSz));
        if (avatarUrl != null && !avatarUrl.trim().isEmpty()) {
            loadCircularAvatarAsync(avImg, avatarUrl.trim(), avSz);
        }

        LinearLayout.LayoutParams alp = new LinearLayout.LayoutParams(avSz, avSz);
        alp.rightMargin = Math.round(12.0f * d);
        row.addView(avWrap, alp);

        TextView nameTv = new TextView(ctx);
        nameTv.setText(label);
        nameTv.setSingleLine(true);
        nameTv.setEllipsize(TextUtils.TruncateAt.END);
        nameTv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 15.0f);
        nameTv.setTypeface(HerTgTheme.robotoRegular(), 0);
        if (Build.VERSION.SDK_INT >= 26) {
            try { nameTv.setFontVariationSettings("'wght' 400"); } catch (Throwable ignored) {}
        }
        if (nameTv.getPaint() != null) nameTv.getPaint().setFakeBoldText(false);
        nameTv.setTextColor(titleColor);
        row.addView(nameTv, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

        if (isCurrent) {
            TextView check = new TextView(ctx);
            check.setText("\u2713");
            check.setGravity(Gravity.CENTER);
            check.setTextColor(Color.WHITE);
            check.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 11.5f);
            check.setTypeface(HerTgTheme.robotoMedium(), 0);
            GradientDrawable cbg = new GradientDrawable();
            cbg.setShape(GradientDrawable.OVAL);
            cbg.setColor(circleColor);
            check.setBackground(cbg);
            int sz = Math.round(20.0f * d);
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(sz, sz);
            clp.leftMargin = Math.round(8.0f * d);
            row.addView(check, clp);
        } else if (showChevron) {
            ImageView chev = new ImageView(ctx);
            chev.setImageDrawable(HerTgTheme.makeVectorDrawable(
                    ctx,
                    "M27.5,16.5C28.6,15.4 30.4,15.4 31.5,16.5L48.5,33.5C49.9,34.9 49.9,37.1 48.5,38.5L31.5,55.5C30.4,56.6 28.6,56.6 27.5,55.5C26.4,54.4 26.4,52.6 27.5,51.5L43,36L27.5,20.5C26.4,19.4 26.4,17.6 27.5,16.5Z",
                    subColor, 16.0f));
            int sz = Math.round(18.0f * d);
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(sz, sz);
            clp.leftMargin = Math.round(6.0f * d);
            row.addView(chev, clp);
        }
        return row;
    }

    // -------------------------------------------------------------------------
    // Fast, crisp Liquid Glass surface (TG 13.4.6 spec, zero lag)
    // -------------------------------------------------------------------------
    public static void drawChatGlass(View host, Canvas canvas, RectF rf, float radiusPx,
                                     boolean isDark, float density, Paint fillP, Paint rimP, int slotIdx) {
        if (canvas == null || rf == null || rf.width() <= 2f || rf.height() <= 2f) return;

        // 1. Day ultra-subtle outer hairline for separation on bright wallpaper
        if (!isDark) {
            rimP.setShader(null);
            rimP.setStyle(Paint.Style.STROKE);
            rimP.setStrokeWidth(1.0f);
            rimP.setColor(DAY_GLASS_OUTER);
            canvas.drawRoundRect(rf.left - 0.5f, rf.top - 0.5f, rf.right + 0.5f, rf.bottom + 1.0f,
                    radiusPx + 0.5f, radiusPx + 0.5f, rimP);
        }

        // 2. Dense frosted Liquid Glass vertical gradient (zero sharp text bleed-through)
        fillP.setStyle(Paint.Style.FILL);
        fillP.setShader(new LinearGradient(
                0f, rf.top, 0f, rf.bottom,
                isDark ? NIGHT_GLASS_TOP : DAY_GLASS_TOP,
                isDark ? NIGHT_GLASS_BOT : DAY_GLASS_BOT,
                Shader.TileMode.CLAMP));
        canvas.drawRoundRect(rf, radiusPx, radiusPx, fillP);

        // 3. Crisp rim stroke: Night 1dp #3B393A, Day 1px #FFFFFF
        rimP.setShader(null);
        rimP.setStyle(Paint.Style.STROKE);
        float sw = isDark ? Math.max(1f, 1.0f * density) : 1.0f;
        rimP.setStrokeWidth(sw);
        rimP.setColor(isDark ? NIGHT_GLASS_STROKE : DAY_GLASS_STROKE);
        canvas.drawRoundRect(rf, radiusPx, radiusPx, rimP);

        // 4. Crisp top inner specular sheen
        float inset = sw * 0.9f;
        float sheenPad = Math.min(rf.width() * 0.25f, radiusPx * 0.55f);
        if (isDark) {
            rimP.setStrokeWidth(Math.max(1f, 0.75f * density));
            rimP.setColor(0x26FFFFFF);
        } else {
            rimP.setStrokeWidth(1.0f);
            rimP.setColor(0x66FFFFFF);
        }
        canvas.drawLine(rf.left + sheenPad, rf.top + inset,
                rf.right - sheenPad, rf.top + inset, rimP);
    }

    public static void ensureStatusScrim(ViewGroup chatRoot, boolean isDark, float density) {
        if (chatRoot == null) return;
        try {
            // Remove any misplaced scrim previously added inside a non-FrameLayout (fixes 205px gap above composer!)
            View existing = chatRoot.findViewById(ID_STATUS_SCRIM);
            if (existing != null && !(existing.getParent() instanceof FrameLayout)) {
                ((ViewGroup) existing.getParent()).removeView(existing);
                existing = null;
            }

            View tbContainer = chatRoot.findViewById(ID_CHAT_TOOLBAR_CONTAINER);
            ViewGroup host = null;
            if (tbContainer != null && tbContainer.getParent() instanceof FrameLayout) {
                host = (ViewGroup) tbContainer.getParent();
            } else if (chatRoot instanceof FrameLayout) {
                host = chatRoot;
            }
            if (host == null) {
                if (tbContainer != null) {
                    tbContainer.setElevation(12.0f * density);
                }
                return;
            }

            int statusTop = HerTelegramUI.resolveStatusTop(chatRoot);
            // Cover ONLY the status-bar zone strictly above the floating header pills so pills & text stay 100% bright!
            int scrimH = Math.max(statusTop + Math.round(4.0f * density), Math.round(32.0f * density));

            View scrim = host.findViewById(ID_STATUS_SCRIM);
            if (scrim == null) {
                scrim = new View(chatRoot.getContext());
                scrim.setId(ID_STATUS_SCRIM);
                scrim.setClickable(false);
                scrim.setFocusable(false);
                scrim.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
                FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, scrimH, Gravity.TOP);
                host.addView(scrim, lp);
            } else {
                ViewGroup.LayoutParams lp = scrim.getLayoutParams();
                if (lp != null && lp.height != scrimH) {
                    lp.height = scrimH;
                    scrim.setLayoutParams(lp);
                }
            }

            scrim.setElevation(1.0f * density);
            scrim.setTranslationZ(0f);
            int topColor = isDark ? 0xF8000000 : 0xF2D1D58C;
            int botColor = isDark ? 0xCC000000 : 0xB8D1D58C;
            GradientDrawable gd = new GradientDrawable(
                    GradientDrawable.Orientation.TOP_BOTTOM, new int[]{topColor, botColor});
            scrim.setBackground(gd);

            if (tbContainer != null) {
                tbContainer.setElevation(14.0f * density);
                tbContainer.setTranslationZ(4.0f * density);
            }
            scrim.setVisibility(View.VISIBLE);
            syncSystemBars(chatRoot);
        } catch (Throwable ignored) {}
    }

    public static void installChatHeaderGlass(ViewGroup toolbar) {
        if (toolbar == null) return;
        toolbar.setClipChildren(false);
        toolbar.setClipToPadding(false);
        toolbar.setOutlineProvider(null);
        toolbar.setClipToOutline(false);
        if (!(toolbar.getBackground() instanceof HeaderGlassDrawable)) {
            toolbar.setBackground(new HeaderGlassDrawable(toolbar.getContext(), toolbar));
        } else {
            toolbar.invalidate();
        }
    }

    public static void installUnifiedComposerGlass(ViewGroup inputContainer) {
        if (inputContainer == null) return;
        if (!(inputContainer.getBackground() instanceof UnifiedComposerDrawable)) {
            inputContainer.setBackground(new UnifiedComposerDrawable(inputContainer.getContext(), inputContainer));
        } else {
            inputContainer.invalidate();
        }
    }

    public static void installGlassDrawable(View view, float radiusDp) {
        if (view == null) return;
        Drawable bg = view.getBackground();
        if (bg instanceof BlurGlassDrawable) {
            BlurGlassDrawable d = (BlurGlassDrawable) bg;
            if (d.radiusDp == radiusDp) {
                view.invalidate();
                return;
            }
        }
        view.setBackground(new BlurGlassDrawable(view, radiusDp));
    }

    public static void stylePinBarsFromChild(View child) {
        if (child == null) return;
        ViewParent p = child.getParent();
        if (p instanceof View) {
            stylePinBars((View) p);
        }
    }

    private static boolean hasVisiblePinContent(View pinRoot) {
        if (!(pinRoot instanceof ViewGroup)) return false;
        ViewGroup vg = (ViewGroup) pinRoot;
        for (int i = 0; i < vg.getChildCount(); i++) {
            View ch = vg.getChildAt(i);
            if (ch != null && ch.getVisibility() == View.VISIBLE) {
                return true;
            }
        }
        return false;
    }

    private static void attachPinWatcher(final ViewGroup pvg) {
        if (pvg.getTag(TAG_PIN_WATCHER) == null) {
            pvg.setTag(TAG_PIN_WATCHER, Boolean.TRUE);
            pvg.setOnHierarchyChangeListener(new ViewGroup.OnHierarchyChangeListener() {
                @Override
                public void onChildViewAdded(View parent, View child) {
                    pvg.post(new Runnable() {
                        @Override
                        public void run() {
                            stylePinBars(pvg);
                        }
                    });
                }

                @Override
                public void onChildViewRemoved(View parent, View child) {
                    pvg.post(new Runnable() {
                        @Override
                        public void run() {
                            stylePinBars(pvg);
                            ViewGroup chatRoot = findChatRoot(pvg);
                            if (chatRoot != null) syncMessagesPadding(chatRoot);
                        }
                    });
                }
            });
        }
    }

    // -------------------------------------------------------------------------
    // Pinned message bar (0x7f0908e2): dense glass + accent stripe + single-line
    // Collapses completely when empty so no empty purple card shows up!
    // -------------------------------------------------------------------------
    public static void stylePinBars(final View pinRoot) {
        if (pinRoot == null) return;
        try {
            Context ctx = pinRoot.getContext();
            if (!HerTgUI.isTg(ctx)) return;
            boolean isDark = HerTgTheme.isDark(ctx);
            float d = HerTgTheme.dp(ctx);

            if (pinRoot instanceof ViewGroup) {
                attachPinWatcher((ViewGroup) pinRoot);
            }

            ViewParent wrapParent = pinRoot.getParent();
            View chatsPinWrap = (wrapParent instanceof View && ((View) wrapParent).getId() == ID_CHATS_PINBARS_WRAP)
                    ? (View) wrapParent : null;

            if (!hasVisiblePinContent(pinRoot)) {
                pinRoot.setBackground(null);
                pinRoot.setMinimumHeight(0);
                pinRoot.setElevation(0f);
                pinRoot.setPadding(0, 0, 0, 0);
                ViewGroup.LayoutParams elp = pinRoot.getLayoutParams();
                if (elp instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) elp;
                    if (mlp.topMargin != 0 || mlp.bottomMargin != 0) {
                        mlp.topMargin = 0;
                        mlp.bottomMargin = 0;
                        pinRoot.setLayoutParams(mlp);
                    }
                }
                if (chatsPinWrap != null) {
                    chatsPinWrap.setVisibility(View.GONE);
                    ViewGroup.LayoutParams wlp = chatsPinWrap.getLayoutParams();
                    if (wlp != null && wlp.height != 0) {
                        wlp.height = 0;
                        chatsPinWrap.setLayoutParams(wlp);
                    }
                }
                ViewGroup emptyChatRoot = findChatRoot(pinRoot);
                if (emptyChatRoot != null) {
                    syncMessagesPadding(emptyChatRoot);
                }
                return;
            }

            if (chatsPinWrap != null) {
                chatsPinWrap.setVisibility(View.VISIBLE);
                ViewGroup.LayoutParams wlp = chatsPinWrap.getLayoutParams();
                if (wlp != null && wlp.height == 0) {
                    wlp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
                    chatsPinWrap.setLayoutParams(wlp);
                }
            }

            pinRoot.setElevation(10.0f * d);
            pinRoot.setOutlineProvider(null);
            pinRoot.setClipToOutline(false);
            if (!(pinRoot.getBackground() instanceof PinBarGlassDrawable)) {
                pinRoot.setBackground(new PinBarGlassDrawable(pinRoot, 16.0f));
            }
            attachRippleFg(pinRoot, 16.0f, isDark);
            attachSpringPress(pinRoot, 0.98f);
            animateEnterOnce(pinRoot, -10.0f, 220L, 0L);

            ViewGroup.LayoutParams glp = pinRoot.getLayoutParams();
            if (glp instanceof ViewGroup.MarginLayoutParams) {
                ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) glp;
                int mh = Math.round(8.0f * d);
                int mt = Math.round(4.0f * d);
                if (mlp.leftMargin != mh || mlp.rightMargin != mh || mlp.topMargin < mt) {
                    mlp.leftMargin = mh;
                    mlp.rightMargin = mh;
                    mlp.setMarginStart(mh);
                    mlp.setMarginEnd(mh);
                    if (mlp.topMargin < mt) mlp.topMargin = mt;
                    pinRoot.setLayoutParams(mlp);
                }
            }

            // Clear conflicting MAX native child backgrounds (pg5) and style hne / kme pin widgets
            boolean hasKme = false;
            if (pinRoot instanceof ViewGroup) {
                final ViewGroup pvg = (ViewGroup) pinRoot;
                for (int i = 0; i < pvg.getChildCount(); i++) {
                    View ch = pvg.getChildAt(i);
                    if (ch != null) {
                        ch.setBackground(null);
                        if (ch.getId() == ID_PIN_WIDGET) {
                            styleHneChild(ch, isDark);
                        } else if (ch.getId() == ID_PIN_MULTIPIN) {
                            hasKme = true;
                            styleKmeView(ch);
                        }
                    }
                }
            }
            pinRoot.setTag(ID_PIN_MULTIPIN, hasKme ? Boolean.TRUE : null);
            int pL = Math.round((hasKme ? 10.0f : 16.0f) * d);
            int pR = Math.round(10.0f * d);
            int pV = Math.round((hasKme ? 4.0f : 6.0f) * d);
            pinRoot.setPadding(pL, pV, pR, pV);
            pinRoot.setMinimumHeight(Math.round((hasKme ? 54.0f : 48.0f) * d));

            // Force single-line + END ellipsis on every TextView inside pinned bar so title never wraps over preview
            enforcePinTextViews(pinRoot, isDark, d, new int[]{0});
            HerTgTheme.enforceRobotoTree(pinRoot);

            // Re-sync messages RecyclerView top padding so bubble & date pill sit cleanly below pinbar
            ViewGroup chatRoot = findChatRoot(pinRoot);
            if (chatRoot != null) {
                syncMessagesPadding(chatRoot);
            }
        } catch (Throwable ignored) {}
    }

    /** Prevents ← back button (0x7f09069a) from overlapping search EditText hint in :chats-search. */
    public static void fixSearchBarOverlap(final View editView) {
        if (editView == null) return;
        try {
            final float d = HerTgTheme.dp(editView.getContext());
            final int minPad = Math.round(44.0f * d);
            if (editView.getPaddingLeft() < minPad) {
                editView.setPadding(minPad, editView.getPaddingTop(), editView.getPaddingRight(), editView.getPaddingBottom());
            }
            editView.post(new Runnable() {
                @Override
                public void run() {
                    try {
                        ViewParent p = editView.getParent();
                        if (!(p instanceof ViewGroup)) return;
                        View back = ((ViewGroup) p).findViewById(ID_SEARCH_BACK_BTN);
                        if (back == null || back.getVisibility() != View.VISIBLE) return;
                        int wantPad = minPad;
                        if (back.getRight() > 0 && editView.getLeft() >= 0) {
                            int overlap = back.getRight() - editView.getLeft();
                            if (overlap > 0) {
                                wantPad = Math.max(wantPad, overlap + Math.round(8.0f * d));
                            }
                        }
                        if (editView.getPaddingLeft() < wantPad) {
                            editView.setPadding(wantPad, editView.getPaddingTop(), editView.getPaddingRight(), editView.getPaddingBottom());
                        }
                    } catch (Throwable ignored) {}
                }
            });
        } catch (Throwable ignored) {}
    }

    /** Styles Lkme; (pinbars_multipin): purple/blue animated 4-segment bar, single-line title, no top divider. */
    public static void styleKmeView(View kme) {
        if (kme == null) return;
        try {
            Context ctx = kme.getContext();
            if (!HerTgUI.isTg(ctx)) return;
            boolean isDark = HerTgTheme.isDark(ctx);
            float d = HerTgTheme.dp(ctx);
            int barAccent = isDark ? NIGHT_PIN_BAR : DAY_PIN_BAR;
            int titleAccent = isDark ? NIGHT_ACCENT_SOFT : DAY_PIN_BAR;
            int bodyColor = isDark ? 0xFFE6E6EA : 0xFF141414;

            Class<?> cls = kme.getClass();
            // 1. Hide top 1dp divider line (field c:Paint)
            try {
                Object cObj = cls.getField("c").get(kme);
                if (cObj instanceof Paint) ((Paint) cObj).setColor(0);
            } catch (Throwable ignored) {}

            // 2. Recolor animated multi-pin segmented bar (field e.b:Paint)
            try {
                Object eObj = cls.getField("e").get(kme);
                if (eObj != null) {
                    Object bObj = eObj.getClass().getField("b").get(eObj);
                    if (bObj instanceof Paint) ((Paint) bObj).setColor(barAccent);
                }
            } catch (Throwable ignored) {}

            // 3. Recolor right pin icon (field a:ImageView)
            try {
                Object aObj = cls.getField("a").get(kme);
                if (aObj instanceof ImageView) {
                    ((ImageView) aObj).setImageTintList(ColorStateList.valueOf(barAccent));
                }
            } catch (Throwable ignored) {}

            // 4. Recolor & replace immutable Lcxf (field h) so title + "#4" stay on 1 crisp centered line!
            try {
                Field hField = cls.getField("h");
                Object hObj = hField.get(kme);
                if (hObj != null) {
                    Class<?> cxfCls = hObj.getClass();
                    Object lObj = cxfCls.getField("a").get(hObj);
                    if (lObj instanceof android.text.Layout) {
                        android.text.Layout lay = (android.text.Layout) lObj;
                        android.text.TextPaint tp = lay.getPaint();
                        if (tp != null) {
                            tp.setColor(titleAccent);
                            tp.setTextSize(12.5f * d);
                            tp.setFakeBoldText(false);
                            tp.setTypeface(HerTgTheme.robotoMedium());
                        }
                        if (android.os.Build.VERSION.SDK_INT >= 23 && lay.getText() != null && tp != null) {
                            String orig = lay.getText().toString();
                            boolean alreadyClean = (lay.getLineCount() == 1 && orig.endsWith("#"));
                            if (!alreadyClean && (lay.getLineCount() > 1 || orig.contains("\n") || orig.contains("\u0438\u0437"))) {
                                String label = orig.replace('\n', ' ').trim();
                                // Strip trailing "1 из 4" / "из N" placeholder so kme's animated index draws cleanly after "#"
                                label = label.replaceAll("\\s*\\d*\\s*\\u0438\\u0437\\s+\\d+.*$", "").trim();
                                label = label.replaceAll("\\s+\\d+$", "").trim();
                                if (label.isEmpty()) label = "\u0417\u0430\u043a\u0440\u0435\u043f\u043b\u0451\u043d\u043d\u043e\u0435 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435";
                                int kw = kme.getWidth();
                                int maxW = (kw > 0)
                                        ? Math.max(Math.round(130.0f * d), kw - Math.round(92.0f * d))
                                        : Math.round(200.0f * d);
                                String cleanText = label + " #";
                                android.text.StaticLayout fixed = android.text.StaticLayout.Builder
                                        .obtain(cleanText, 0, cleanText.length(), tp, maxW)
                                        .setMaxLines(1)
                                        .setEllipsize(TextUtils.TruncateAt.END)
                                        .setIncludePad(false)
                                        .build();
                                float numX = fixed.getLineWidth(0) + Math.round(1.0f * d);
                                Constructor<?> ctor = cxfCls.getConstructor(android.text.Layout.class, float.class, float.class);
                                Object newCxf = ctor.newInstance(fixed, numX, 0.0f);
                                hField.set(kme, newCxf);
                                kme.invalidate();
                            }
                        }
                    }
                }
            } catch (Throwable ignored) {}

            // 5. Recolor preview layouts (field g:List<Layout>) cleanly
            try {
                Object gObj = cls.getField("g").get(kme);
                if (gObj instanceof List) {
                    for (Object item : (List<?>) gObj) {
                        if (item instanceof android.text.Layout) {
                            android.text.TextPaint tp = ((android.text.Layout) item).getPaint();
                            if (tp != null) {
                                tp.setColor(bodyColor);
                                tp.setTextSize(12.5f * d);
                                tp.setFakeBoldText(false);
                                tp.setTypeface(HerTgTheme.robotoRegular());
                            }
                        }
                    }
                }
            } catch (Throwable ignored) {}
        } catch (Throwable ignored) {}
    }

    private static void styleHneChild(View hne, boolean isDark) {
        try {
            int accent = isDark ? NIGHT_PIN_BAR : DAY_PIN_BAR;
            // Tint pin icon (field u) to match our accent stripe instead of MAX bright blue
            Field uField = hne.getClass().getField("u");
            Object uObj = uField.get(hne);
            if (uObj instanceof ImageView) {
                ((ImageView) uObj).setImageTintList(ColorStateList.valueOf(accent));
            }
        } catch (Throwable ignored) {}
        try {
            // Ensure title TextView (field s:Lyqj) stays single-line, compact, and accent-colored
            Field sField = hne.getClass().getField("s");
            Object sObj = sField.get(hne);
            if (sObj instanceof TextView) {
                TextView tv = (TextView) sObj;
                tv.setSingleLine(true);
                tv.setMaxLines(1);
                tv.setEllipsize(TextUtils.TruncateAt.END);
                tv.setIncludeFontPadding(false);
                tv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 13.0f);
                tv.setTypeface(HerTgTheme.robotoMedium(), 0);
                if (tv.getPaint() != null) tv.getPaint().setFakeBoldText(false);
                tv.setTextColor(isDark ? NIGHT_ACCENT_SOFT : DAY_PIN_BAR);
            }
        } catch (Throwable ignored) {}
    }

    private static void enforcePinTextViews(View v, boolean isDark, float d, int[] idx) {
        if (v instanceof TextView) {
            TextView tv = (TextView) v;
            boolean isTitle = (idx[0] == 0);
            idx[0]++;
            tv.setSingleLine(true);
            tv.setMaxLines(1);
            tv.setEllipsize(TextUtils.TruncateAt.END);
            tv.setIncludeFontPadding(false);
            if (isTitle) {
                tv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 13.0f);
                tv.setTypeface(HerTgTheme.robotoMedium(), 0);
                tv.setTextColor(isDark ? NIGHT_ACCENT_SOFT : DAY_PIN_BAR);
            } else {
                tv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 12.5f);
                tv.setTypeface(HerTgTheme.robotoRegular(), 0);
                tv.setTextColor(isDark ? 0xFFE6E6EA : 0xFF141414);
            }
            if (tv.getPaint() != null) tv.getPaint().setFakeBoldText(false);
            return;
        }
        if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            for (int i = 0; i < vg.getChildCount(); i++) {
                enforcePinTextViews(vg.getChildAt(i), isDark, d, idx);
            }
        }
    }

    private static ViewGroup findChatRoot(View v) {
        View cur = v;
        ViewGroup fallback = null;
        int depth = 0;
        while (cur != null && depth < 14) {
            if (cur instanceof ViewGroup) {
                ViewGroup vg = (ViewGroup) cur;
                int id = vg.getId();
                if (id == ID_CHAT_MAIN) {
                    return vg;
                }
                if (vg.findViewById(ID_CHAT_MESSAGES) != null && vg.findViewById(ID_CHAT_TOOLBAR_CONTAINER) != null) {
                    return vg;
                }
                fallback = vg;
            }
            ViewParent p = cur.getParent();
            cur = (p instanceof View) ? (View) p : null;
            depth++;
        }
        return fallback;
    }

    public static boolean isOverflowButton(View v) {
        if (v == null) return false;
        CharSequence cd = v.getContentDescription();
        if (cd != null) {
            String s = cd.toString().toLowerCase(Locale.ROOT);
            if (s.contains("меню") || s.contains("ещ") || s.contains("more")
                    || s.contains("menu") || s.contains("действи") || s.contains("option")
                    || s.contains("параметр")) {
                return true;
            }
        }
        return false;
    }

    /**
     * Picks the single right-side overflow button (⋮) deterministically even before first layout,
     * hiding extra call/video buttons so the central title capsule keeps full width (~264dp+).
     */
    private static View pickAndHideRightButtons(ViewGroup toolbar) {
        int[] ids = new int[]{ID_RIGHT_PRIMARY, ID_RIGHT_SECONDARY, ID_RIGHT_THIRD, ID_CHAT_SEARCH};
        List<View> candidates = new ArrayList<>(4);
        for (int id : ids) {
            View v = toolbar.findViewById(id);
            if (v == null) continue;
            if (v.getVisibility() == View.VISIBLE || Boolean.TRUE.equals(v.getTag(TAG_HIDDEN_CALL_BTN))) {
                if (!candidates.contains(v)) candidates.add(v);
            }
        }
        if (candidates.isEmpty()) return null;

        View keep = null;
        // 1. Prefer explicit overflow contentDescription
        for (View v : candidates) {
            if (v.getId() != ID_CHAT_SEARCH && isOverflowButton(v)) {
                keep = v;
                break;
            }
        }
        // 2. If already laid out (some left > 0), pick rightmost non-search button
        if (keep == null) {
            boolean anyLaidOut = false;
            for (View v : candidates) {
                if (v.getId() != ID_CHAT_SEARCH && v.getLeft() > 0) {
                    anyLaidOut = true;
                    break;
                }
            }
            if (anyLaidOut) {
                int bestLeft = Integer.MIN_VALUE;
                for (View v : candidates) {
                    if (v.getId() == ID_CHAT_SEARCH) continue;
                    int left = v.getLeft();
                    if (keep == null || left > bestLeft || (left == bestLeft && v.getId() == ID_RIGHT_PRIMARY)) {
                        keep = v;
                        bestLeft = left;
                    }
                }
            } else {
                // Pre-layout deterministic priority: primary overflow 0x7f090696 -> secondary -> third
                for (int id : new int[]{ID_RIGHT_PRIMARY, ID_RIGHT_SECONDARY, ID_RIGHT_THIRD}) {
                    for (View v : candidates) {
                        if (v.getId() == id) {
                            keep = v;
                            break;
                        }
                    }
                    if (keep != null) break;
                }
            }
        }
        if (keep == null) keep = candidates.get(0);

        for (View v : candidates) {
            if (v == keep) {
                if (Boolean.TRUE.equals(v.getTag(TAG_HIDDEN_CALL_BTN))) {
                    v.setTag(TAG_HIDDEN_CALL_BTN, null);
                }
                v.setVisibility(View.VISIBLE);
                v.setClickable(true);
            } else {
                v.setTag(TAG_HIDDEN_CALL_BTN, Boolean.TRUE);
                v.setVisibility(View.GONE);
            }
        }
        return keep;
    }

    public static void applyHeaderLayout(ViewGroup toolbar) {
        if (toolbar == null) return;
        Context ctx = toolbar.getContext();
        if (!HerTgUI.isTg(ctx)) return;
        float d = HerTgTheme.dp(ctx);
        int w = toolbar.getWidth();
        int h = toolbar.getHeight();
        if (w <= 0 || h <= 0) return;

        int minTbH = Math.round(56.0f * d);
        if (toolbar.getMinimumHeight() < minTbH) {
            toolbar.setMinimumHeight(minTbH);
        }

        int margin = Math.round(7.0f * d);
        int gap = Math.round(7.5f * d);
        int pillH = Math.round(48.0f * d);
        if (h < pillH + Math.round(4.0f * d)) {
            pillH = Math.max(Math.round(42.0f * d), h - Math.round(4.0f * d));
        }
        int centerY = h / 2;
        int pillTop = Math.max(0, centerY - pillH / 2);
        int pillBottom = pillTop + pillH;
        int btnPad = Math.round(12.0f * d);

        boolean isDark = HerTgTheme.isDark(ctx);
        int centerLeft = margin;
        View leftBtn = toolbar.findViewById(ID_LEFT_ICON);
        if (leftBtn != null && leftBtn.getVisibility() == View.VISIBLE) {
            leftBtn.setPadding(btnPad, btnPad, btnPad, btnPad);
            leftBtn.layout(margin, pillTop, margin + pillH, pillBottom);
            leftBtn.setClickable(true);
            attachRippleFg(leftBtn, 24.0f, isDark);
            attachSpringPress(leftBtn, 0.90f);
            centerLeft = margin + pillH + gap;
        }

        int centerRight = w - margin;
        View rightBtn = pickAndHideRightButtons(toolbar);
        if (rightBtn != null) {
            rightBtn.setPadding(btnPad, btnPad, btnPad, btnPad);
            int rl = w - margin - pillH;
            rightBtn.layout(rl, pillTop, w - margin, pillBottom);
            rightBtn.setClickable(true);
            attachRippleFg(rightBtn, 24.0f, isDark);
            attachSpringPress(rightBtn, 0.90f);
            centerRight = rl - gap;
        }

        int avatarInset = Math.round(3.0f * d);
        int avatarSize = Math.max(Math.round(36.0f * d), pillH - avatarInset * 2);
        int textStart = centerLeft + Math.round(12.0f * d);
        View avatar = toolbar.findViewById(ID_TITLE_AVATAR);
        if (avatar != null && avatar.getVisibility() == View.VISIBLE
                && (avatar.getWidth() > 0 || avatar.getMeasuredWidth() > 0)) {
            int al = centerLeft + avatarInset;
            int at = centerY - avatarSize / 2;
            avatar.layout(al, at, al + avatarSize, at + avatarSize);
            textStart = al + avatarSize + Math.round(7.0f * d);
        }

        int availTextW = Math.max(Math.round(120.0f * d), centerRight - Math.round(8.0f * d) - textStart);
        int titleSpecH = View.MeasureSpec.makeMeasureSpec(h, View.MeasureSpec.AT_MOST);
        int exactTextSpecW = View.MeasureSpec.makeMeasureSpec(availTextW, View.MeasureSpec.EXACTLY);

        View titleV = toolbar.findViewById(ID_TITLE);
        View subV = toolbar.findViewById(ID_SUBTITLE);
        boolean hasSub = (subV != null && subV.getVisibility() == View.VISIBLE);

        if (titleV instanceof TextView) {
            TextView tv = (TextView) titleV;
            CharSequence ttxt = tv.getText();
            float tSize = (ttxt != null && ttxt.length() > 18) ? 15.0f : 16.0f;
            tv.setPadding(0, 0, 0, 0);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, tSize);
            tv.setTypeface(HerTgTheme.robotoMedium(), 0);
            if (tv.getPaint() != null) tv.getPaint().setFakeBoldText(false);
            tv.setIncludeFontPadding(false);
            tv.setSingleLine(true);
            tv.setMaxLines(1);
            tv.setMaxEms(Integer.MAX_VALUE);
            tv.setMinWidth(0);
            tv.setMaxWidth(availTextW);
            tv.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
            tv.setEllipsize(null);
            tv.setEllipsize(TextUtils.TruncateAt.END);
            ViewGroup.LayoutParams tlp = tv.getLayoutParams();
            if (tlp != null && tlp.width != availTextW) {
                tlp.width = availTextW;
            }
            tv.measure(exactTextSpecW, titleSpecH);
        }
        if (hasSub && subV instanceof TextView) {
            TextView sv = (TextView) subV;
            sv.setPadding(0, 0, 0, 0);
            sv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 12.5f);
            sv.setTypeface(HerTgTheme.robotoRegular(), 0);
            if (sv.getPaint() != null) sv.getPaint().setFakeBoldText(false);
            sv.setIncludeFontPadding(false);
            sv.setSingleLine(true);
            sv.setMaxLines(1);
            sv.setMaxEms(Integer.MAX_VALUE);
            sv.setMinWidth(0);
            sv.setMaxWidth(availTextW);
            sv.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
            sv.setEllipsize(null);
            sv.setEllipsize(TextUtils.TruncateAt.END);
            ViewGroup.LayoutParams slp = sv.getLayoutParams();
            if (slp != null && slp.width != availTextW) {
                slp.width = availTextW;
            }
            sv.measure(exactTextSpecW, titleSpecH);
            if (sv.getMeasuredHeight() <= 0) hasSub = false;
        }

        if (titleV != null && titleV.getVisibility() == View.VISIBLE) {
            int th = Math.max(Math.round(19.0f * d), titleV.getMeasuredHeight());
            if (hasSub) {
                int sh = Math.max(Math.round(15.0f * d), subV.getMeasuredHeight());
                int lineGap = Math.round(1.0f * d);
                int totalH = th + lineGap + sh;
                int topY = centerY - totalH / 2;
                titleV.layout(textStart, topY, textStart + availTextW, topY + th);
                subV.layout(textStart, topY + th + lineGap, textStart + availTextW, topY + totalH);
            } else {
                int topY = centerY - th / 2;
                titleV.layout(textStart, topY, textStart + availTextW, topY + th);
            }
        }

        installChatHeaderGlass(toolbar);
        toolbar.invalidate();
    }

    public static void styleHeaderTexts(ViewGroup toolbar) {
        if (toolbar == null) return;
        View titleV = toolbar.findViewById(ID_TITLE);
        if (titleV instanceof TextView) {
            TextView tv = (TextView) titleV;
            tv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 16.0f);
            tv.setTypeface(HerTgTheme.robotoMedium(), 0);
            if (tv.getPaint() != null) tv.getPaint().setFakeBoldText(false);
            tv.setIncludeFontPadding(false);
            tv.setSingleLine(true);
            tv.setMaxLines(1);
        }
        View subV = toolbar.findViewById(ID_SUBTITLE);
        if (subV instanceof TextView) {
            TextView sv = (TextView) subV;
            sv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 12.5f);
            sv.setTypeface(HerTgTheme.robotoRegular(), 0);
            if (sv.getPaint() != null) sv.getPaint().setFakeBoldText(false);
            sv.setIncludeFontPadding(false);
            sv.setSingleLine(true);
            sv.setMaxLines(1);
            sv.setEllipsize(TextUtils.TruncateAt.END);
        }
    }

    /** Hooked from jlc.onThemeChanged(Lmse): prevents MAX from wiping floating composer pill to a flat box! */
    public static void onComposerThemeChanged(final View jlc) {
        if (jlc == null) return;
        try {
            if (!HerTgUI.isTg(jlc.getContext())) return;
            View target = jlc;
            ViewParent p = jlc.getParent();
            for (int depth = 0; depth < 4 && p instanceof View; depth++) {
                View pv = (View) p;
                int pid = pv.getId();
                if (pid == ID_WRITE_ROOT || pid == ID_CHAT_BOTTOM_BAR) {
                    target = pv;
                    break;
                }
                p = pv.getParent();
            }
            applyUnifiedComposer(target);
        } catch (Throwable ignored) {}
    }

    private static void clearComposerContainerBg(View v) {
        if (v == null) return;
        v.setBackground(null);
        v.setBackgroundColor(0);
        if (v instanceof ViewGroup) {
            ((ViewGroup) v).setClipChildren(false);
            ((ViewGroup) v).setClipToPadding(false);
        }
        v.setOutlineProvider(null);
        v.setClipToOutline(false);
    }

    private static void styleReplyQuoteBar(View replyBar, boolean isDark, float pxd) {
        if (replyBar == null) return;
        boolean vis = (replyBar.getVisibility() == View.VISIBLE);
        if (replyBar instanceof ViewGroup && ((ViewGroup) replyBar).getChildCount() == 0) {
            vis = false;
        }
        if (!vis) {
            replyBar.setBackground(null);
            return;
        }
        // Float Reply/Edit/Quote preview as a sleek rounded glass card above the input pill (never a flat slab!)
        replyBar.setElevation(10.0f * pxd);
        installGlassDrawable(replyBar, 16.0f);
        if (replyBar instanceof ViewGroup) {
            ViewGroup rg = (ViewGroup) replyBar;
            rg.setClipChildren(false);
            rg.setClipToPadding(false);
            for (int i = 0; i < rg.getChildCount(); i++) {
                View ch = rg.getChildAt(i);
                if (ch != null) {
                    ch.setBackground(null);
                }
            }
        }
        ViewGroup.LayoutParams rlp = replyBar.getLayoutParams();
        if (rlp instanceof ViewGroup.MarginLayoutParams) {
            ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) rlp;
            int mH = Math.round(8.0f * pxd);
            int mB = Math.round(4.0f * pxd);
            if (mlp.leftMargin != mH || mlp.rightMargin != mH || mlp.bottomMargin != mB) {
                mlp.leftMargin = mH;
                mlp.rightMargin = mH;
                mlp.setMarginStart(mH);
                mlp.setMarginEnd(mH);
                mlp.bottomMargin = mB;
                replyBar.setLayoutParams(mlp);
            }
        }
    }

    public static void applyUnifiedComposer(View rootView) {
        if (rootView == null) return;
        try {
            Context ctx = rootView.getContext();
            if (!HerTgUI.isTg(ctx)) return;
            boolean isDark = HerTgTheme.isDark(ctx);
            float pxd = tgPx(ctx);

            // Walk up to include MessageWriteWidget root (0x7f090b6c) and chat bottom bar (0x7f090215)
            View scope = rootView;
            ViewParent p = rootView.getParent();
            for (int depth = 0; depth < 4 && p instanceof View; depth++) {
                View pv = (View) p;
                int pid = pv.getId();
                if (pid == ID_WRITE_ROOT || pid == ID_WRITE_TOP_WRAP || pid == ID_CHAT_BOTTOM_BAR) {
                    clearComposerContainerBg(pv);
                    scope = pv;
                }
                p = pv.getParent();
            }
            for (int cid : new int[]{ID_CHAT_BOTTOM_BAR, ID_WRITE_ROOT, ID_WRITE_TOP_WRAP}) {
                View cv = (scope.getId() == cid) ? scope : scope.findViewById(cid);
                if (cv != null) clearComposerContainerBg(cv);
            }

            // Watch MessageWriteWidget root so reply/quote bar appearing or theme updates stay floating glass pills
            final View writeRoot = (scope.getId() == ID_WRITE_ROOT) ? scope : scope.findViewById(ID_WRITE_ROOT);
            if (writeRoot instanceof ViewGroup && writeRoot.getTag(TAG_COMPOSER_WATCHED) == null) {
                writeRoot.setTag(TAG_COMPOSER_WATCHED, Boolean.TRUE);
                final ViewGroup wrg = (ViewGroup) writeRoot;
                wrg.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
                    @Override
                    public void onLayoutChange(View v, int l, int t, int r, int b,
                                               int ol, int ot, int or, int ob) {
                        View rb = wrg.findViewById(ID_WRITE_REPLY_BAR);
                        if (rb != null) {
                            styleReplyQuoteBar(rb, HerTgTheme.isDark(wrg.getContext()), tgPx(wrg.getContext()));
                        }
                    }
                });
            }

            View replyBar = scope.findViewById(ID_WRITE_REPLY_BAR);
            if (replyBar != null) {
                styleReplyQuoteBar(replyBar, isDark, pxd);
            }

            View input = (scope.getId() == ID_INPUT_ROOT) ? scope : scope.findViewById(ID_INPUT_ROOT);
            if (input instanceof ViewGroup) {
                ViewGroup ig = (ViewGroup) input;
                ig.setClipChildren(false);
                ig.setClipToPadding(false);
                ig.setOutlineProvider(null);
                ig.setClipToOutline(false);
                ig.setElevation(12.0f * pxd);
                ig.setMinimumHeight(Math.round(44.0f * pxd));

                int padH = Math.round(4.0f * pxd);
                int padV = Math.round(3.0f * pxd);
                if (ig.getPaddingLeft() != padH || ig.getPaddingTop() != padV
                        || ig.getPaddingRight() != padH || ig.getPaddingBottom() != padV) {
                    ig.setPadding(padH, padV, padH, padV);
                }

                ViewGroup.LayoutParams glp = ig.getLayoutParams();
                if (glp instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) glp;
                    int mH = Math.round(8.0f * pxd);
                    int mB = Math.max(mlp.bottomMargin, Math.round(8.0f * pxd));
                    if (mlp.leftMargin != mH || mlp.rightMargin != mH || mlp.bottomMargin != mB) {
                        mlp.leftMargin = mH;
                        mlp.rightMargin = mH;
                        mlp.setMarginStart(mH);
                        mlp.setMarginEnd(mH);
                        mlp.bottomMargin = mB;
                        ig.setLayoutParams(mlp);
                    }
                }

                installUnifiedComposerGlass(ig);
                animateEnterOnce(ig, 8.0f, 200L, 0L);
            }

            int iconColor = isDark ? 0xFF9EA3A9 : 0xFF798186;
            int iconH = Math.round(38.0f * pxd);
            int iconPad = Math.round(6.0f * pxd);
            int[][] iconSpecs = new int[][]{{ID_INPUT_LEFT, 36}, {ID_INPUT_RIGHT, 34}, {ID_INPUT_VIDEO, 34}};
            for (int[] spec : iconSpecs) {
                View iv = scope.findViewById(spec[0]);
                if (iv == null) continue;
                iv.setBackground(null);
                iv.setMinimumWidth(0);
                iv.setMinimumHeight(0);
                iv.setPadding(iconPad, iconPad, iconPad, iconPad);
                int iw = Math.round(spec[1] * pxd);
                ViewGroup.LayoutParams ilp = iv.getLayoutParams();
                if (ilp instanceof LinearLayout.LayoutParams) {
                    LinearLayout.LayoutParams llp = (LinearLayout.LayoutParams) ilp;
                    if (llp.width != iw || llp.height != iconH || llp.leftMargin != 0
                            || llp.rightMargin != 0 || llp.bottomMargin != 0 || llp.gravity != Gravity.BOTTOM) {
                        llp.width = iw;
                        llp.height = iconH;
                        llp.leftMargin = 0;
                        llp.rightMargin = 0;
                        llp.setMarginStart(0);
                        llp.setMarginEnd(0);
                        llp.topMargin = 0;
                        llp.bottomMargin = 0;
                        llp.gravity = Gravity.BOTTOM;
                        iv.setLayoutParams(llp);
                    }
                }
                if (iv instanceof ImageView) {
                    ImageView img = (ImageView) iv;
                    img.clearColorFilter();
                    img.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
                    img.setImageTintList(ColorStateList.valueOf(iconColor));
                    Drawable dr = img.getDrawable();
                    if (dr != null) dr.mutate().setTint(iconColor);
                }
                attachSpringPress(iv, 0.88f);
            }

            View editV = scope.findViewById(ID_INPUT_EDIT);
            if (editV instanceof TextView) {
                TextView et = (TextView) editV;
                et.setBackground(null);
                et.setTextSize(TypedValue.COMPLEX_UNIT_PX, 15.5f * pxd);
                et.setTypeface(HerTgTheme.robotoRegular(), 0);
                if (et.getPaint() != null) et.getPaint().setFakeBoldText(false);
                et.setTextColor(HerTgTheme.title(isDark));
                et.setHintTextColor(isDark ? 0xFF8A9098 : 0xFF7A828A);
                CharSequence curHint = et.getHint();
                if (curHint == null || curHint.toString().trim().isEmpty()) {
                    et.setHint("\u0421\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435");
                }
                et.setSingleLine(false);
                et.setMaxLines(5);
                et.setMinHeight(iconH);
                et.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
                int pL = Math.round(6.0f * pxd);
                int pR = Math.round(4.0f * pxd);
                int pV = Math.round(4.0f * pxd);
                et.setPadding(pL, pV, pR, pV);
                ViewGroup.LayoutParams elp = et.getLayoutParams();
                if (elp instanceof LinearLayout.LayoutParams) {
                    LinearLayout.LayoutParams llp = (LinearLayout.LayoutParams) elp;
                    if (llp.width != 0 || llp.weight != 1.0f || llp.leftMargin != 0 || llp.rightMargin != 0) {
                        llp.width = 0;
                        llp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
                        llp.weight = 1.0f;
                        llp.leftMargin = 0;
                        llp.rightMargin = 0;
                        llp.setMarginStart(0);
                        llp.setMarginEnd(0);
                        llp.topMargin = 0;
                        llp.bottomMargin = 0;
                        llp.gravity = Gravity.CENTER_VERTICAL;
                        et.setLayoutParams(llp);
                    }
                }
            }

            View rightCircle = scope.findViewById(ID_INPUT_OUTER);
            if (rightCircle != null) {
                styleRightCircle(rightCircle, pxd);
                attachRippleFg(rightCircle, 19.0f, true);
            }
        } catch (Throwable ignored) {}
    }

    public static void styleRightCircle(View v, float d) {
        if (v == null) return;
        float pxd = tgPx(v.getContext());
        int sz = Math.round(38.0f * pxd);
        int leftGap = Math.round(4.0f * pxd);
        ViewGroup.LayoutParams lp = v.getLayoutParams();
        if (lp instanceof LinearLayout.LayoutParams) {
            LinearLayout.LayoutParams llp = (LinearLayout.LayoutParams) lp;
            if (llp.width != sz || llp.height != sz || llp.leftMargin != leftGap
                    || llp.rightMargin != 0 || llp.bottomMargin != 0 || llp.gravity != Gravity.BOTTOM) {
                llp.width = sz;
                llp.height = sz;
                llp.leftMargin = leftGap;
                llp.setMarginStart(leftGap);
                llp.rightMargin = 0;
                llp.setMarginEnd(0);
                llp.topMargin = 0;
                llp.bottomMargin = 0;
                llp.gravity = Gravity.BOTTOM;
                v.setLayoutParams(llp);
            }
        }
        int pad = Math.round(8.0f * pxd);
        v.setPadding(pad, pad, pad, pad);
        GradientDrawable gd = new GradientDrawable();
        gd.setShape(GradientDrawable.OVAL);
        gd.setColor(SEND_BLUE);
        v.setBackground(gd);
        if (v instanceof ImageView) {
            ImageView iv = (ImageView) v;
            iv.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
            iv.setImageTintList(ColorStateList.valueOf(Color.WHITE));
            Drawable dr = iv.getDrawable();
            if (dr != null) dr.mutate().setTint(Color.WHITE);
        }
    }

    // -------------------------------------------------------------------------
    // Drawables
    // -------------------------------------------------------------------------
    static final class HeaderGlassDrawable extends Drawable {
        private final Context ctx;
        private final WeakReference<ViewGroup> tbRef;
        private final Paint fillP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint rimP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rf = new RectF();

        HeaderGlassDrawable(Context ctx, ViewGroup tb) {
            this.ctx = ctx;
            this.tbRef = new WeakReference<>(tb);
        }

        @Override
        public void draw(Canvas canvas) {
            ViewGroup tb = tbRef.get();
            if (tb == null) return;
            Rect b = getBounds();
            int w = b.width();
            int h = b.height();
            if (w <= 8 || h <= 8) return;

            float d = HerTgTheme.dp(ctx);
            boolean isDark = HerTgTheme.isDark(ctx);

            // Soft full-width fade scrim drawn strictly BEHIND the 3 bright header pills so messages dissolve cleanly
            fillP.setStyle(Paint.Style.FILL);
            fillP.setShader(new LinearGradient(
                    0f, 0f, 0f, h,
                    isDark ? 0xCC000000 : 0xB8D1D58C,
                    0x00000000,
                    Shader.TileMode.CLAMP));
            canvas.drawRect(0f, 0f, w, h, fillP);

            float pillH = Math.min(48.0f * d, Math.max(42.0f * d, h - 4.0f * d));
            float radius = pillH * 0.5f;
            float strokeHalf = (isDark ? Math.max(1f, d) : 1.0f) * 0.5f;
            float margin = 7.0f * d;
            float gap = 7.5f * d;

            float cy = h * 0.5f;
            View leftBtn = tb.findViewById(ID_LEFT_ICON);
            boolean hasLeft = leftBtn != null && leftBtn.getVisibility() == View.VISIBLE;
            if (hasLeft && leftBtn.getHeight() > 0) {
                cy = (leftBtn.getTop() + leftBtn.getBottom()) * 0.5f;
            }
            float top = Math.max(strokeHalf, cy - radius);
            float bot = Math.min(h - strokeHalf, top + pillH);
            if (bot - top < 20.0f * d) {
                top = strokeHalf;
                bot = h - strokeHalf;
            }
            float r = (bot - top) * 0.5f;

            float centerLeft = margin;
            if (hasLeft) {
                rf.set(margin + strokeHalf, top + strokeHalf, margin + pillH - strokeHalf, bot - strokeHalf);
                drawChatGlass(tb, canvas, rf, r, isDark, d, fillP, rimP, 0);
                centerLeft = margin + pillH + gap;
            }

            float centerRight = w - margin;
            int[] rIds = new int[]{ID_RIGHT_PRIMARY, ID_RIGHT_SECONDARY, ID_RIGHT_THIRD, ID_CHAT_SEARCH};
            boolean hasRight = false;
            for (int id : rIds) {
                View rv = tb.findViewById(id);
                if (rv != null && rv.getVisibility() == View.VISIBLE && rv.getWidth() > 0) {
                    hasRight = true;
                    break;
                }
            }
            if (hasRight) {
                float rl = w - margin - pillH;
                rf.set(rl + strokeHalf, top + strokeHalf, w - margin - strokeHalf, bot - strokeHalf);
                drawChatGlass(tb, canvas, rf, r, isDark, d, fillP, rimP, 1);
                centerRight = rl - gap;
            }

            if (centerRight - centerLeft >= 56.0f * d) {
                rf.set(centerLeft + strokeHalf, top + strokeHalf, centerRight - strokeHalf, bot - strokeHalf);
                drawChatGlass(tb, canvas, rf, r, isDark, d, fillP, rimP, 2);
            }
        }

        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
        @Override public void setAlpha(int alpha) {}
        @Override public void setColorFilter(ColorFilter cf) {}
    }

    static final class UnifiedComposerDrawable extends Drawable {
        private final Context ctx;
        private final WeakReference<ViewGroup> hostRef;
        private final Paint fillP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint rimP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rf = new RectF();

        UnifiedComposerDrawable(Context ctx, ViewGroup host) {
            this.ctx = ctx;
            this.hostRef = new WeakReference<>(host);
        }

        @Override
        public void draw(Canvas canvas) {
            ViewGroup host = hostRef.get();
            if (host == null) return;
            Rect b = getBounds();
            if (b.width() <= 8 || b.height() <= 8) return;

            float d = HerTgTheme.dp(ctx);
            boolean isDark = HerTgTheme.isDark(ctx);
            float strokeHalf = (isDark ? Math.max(1f, d) : 1.0f) * 0.5f;
            rf.set(b.left + strokeHalf, b.top + strokeHalf, b.right - strokeHalf, b.bottom - strokeHalf);
            float r = Math.min(24.0f * d, rf.height() * 0.5f);
            drawChatGlass(host, canvas, rf, r, isDark, d, fillP, rimP, 3);
        }

        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
        @Override public void setAlpha(int alpha) {}
        @Override public void setColorFilter(ColorFilter cf) {}
    }

    static final class BlurGlassDrawable extends Drawable {
        private final WeakReference<View> hostRef;
        final float radiusDp;
        private final Paint fillP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint rimP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rf = new RectF();

        BlurGlassDrawable(View host, float radiusDp) {
            this.hostRef = new WeakReference<>(host);
            this.radiusDp = radiusDp;
        }

        @Override
        public void draw(Canvas canvas) {
            View host = hostRef.get();
            if (host == null) return;
            Rect b = getBounds();
            if (b.width() <= 4 || b.height() <= 4) return;
            Context ctx = host.getContext();
            float d = HerTgTheme.dp(ctx);
            boolean isDark = HerTgTheme.isDark(ctx);
            float strokeHalf = (isDark ? Math.max(1f, d) : 1.0f) * 0.5f;
            rf.set(b.left + strokeHalf, b.top + strokeHalf, b.right - strokeHalf, b.bottom - strokeHalf);
            float r = Math.min(radiusDp * d, rf.height() * 0.5f);
            drawChatGlass(host, canvas, rf, r, isDark, d, fillP, rimP, 3);
        }

        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
        @Override public void setAlpha(int alpha) {}
        @Override public void setColorFilter(ColorFilter cf) {}
    }

    static final class PinBarGlassDrawable extends Drawable {
        private final WeakReference<View> hostRef;
        final float radiusDp;
        private final Paint fillP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint rimP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint barP = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rf = new RectF();
        private final RectF barRf = new RectF();

        PinBarGlassDrawable(View host, float radiusDp) {
            this.hostRef = new WeakReference<>(host);
            this.radiusDp = radiusDp;
            barP.setStyle(Paint.Style.FILL);
        }

        @Override
        public void draw(Canvas canvas) {
            View host = hostRef.get();
            if (host == null) return;
            Rect b = getBounds();
            if (b.width() <= 6 || b.height() <= 6) return;
            Context ctx = host.getContext();
            float d = HerTgTheme.dp(ctx);
            boolean isDark = HerTgTheme.isDark(ctx);
            float strokeHalf = (isDark ? Math.max(1f, d) : 1.0f) * 0.5f;
            rf.set(b.left + strokeHalf, b.top + strokeHalf, b.right - strokeHalf, b.bottom - strokeHalf);
            float r = Math.min(radiusDp * d, rf.height() * 0.5f);
            drawChatGlass(host, canvas, rf, r, isDark, d, fillP, rimP, 3);

            // Crisp 3dp left accent strip (#A085D7 Night / #40A8F9 Day) — skip when Lkme; draws its own animated multi-pin bar!
            if (!Boolean.TRUE.equals(host.getTag(ID_PIN_MULTIPIN))) {
                barP.setColor(isDark ? NIGHT_PIN_BAR : DAY_PIN_BAR);
                float bx = rf.left + 6.0f * d;
                float bw = Math.max(2.0f, 3.0f * d);
                float padV = Math.min(8.0f * d, rf.height() * 0.18f);
                barRf.set(bx, rf.top + padV, bx + bw, rf.bottom - padV);
                canvas.drawRoundRect(barRf, bw * 0.5f, bw * 0.5f, barP);
            }
        }

        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
        @Override public void setAlpha(int alpha) {}
        @Override public void setColorFilter(ColorFilter cf) {}
    }

    // -------------------------------------------------------------------------
    // Chat screen padding fix: measures BOTH toolbar AND visible pinbars_root!
    // -------------------------------------------------------------------------
    public static void syncMessagesPadding(final ViewGroup chatRoot) {
        if (chatRoot == null) return;
        try {
            final float d = HerTgTheme.dp(chatRoot.getContext());
            final View msgContainer = chatRoot.findViewById(ID_CHAT_MESSAGES);
            final View rv = chatRoot.findViewById(ID_MESSAGES_RV);
            final View tb = chatRoot.findViewById(ID_CHAT_TOOLBAR);
            final View tbContainer = chatRoot.findViewById(ID_CHAT_TOOLBAR_CONTAINER);
            final View pinbars = chatRoot.findViewById(ID_PINBARS);
            final View bottomContainer = chatRoot.findViewById(ID_CHAT_BOTTOM_BAR);
            final View composer = chatRoot.findViewById(ID_INPUT_ROOT);

            if (msgContainer != null) {
                ViewGroup.LayoutParams mclp = msgContainer.getLayoutParams();
                if (mclp instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) mclp;
                    if (mlp.bottomMargin != 0 || mlp.topMargin != 0) {
                        mlp.topMargin = 0;
                        mlp.bottomMargin = 0;
                        msgContainer.setLayoutParams(mlp);
                    }
                }
            }

            if (rv != null) {
                if (rv instanceof ViewGroup) {
                    ((ViewGroup) rv).setClipToPadding(false);
                    ((ViewGroup) rv).setClipChildren(false);
                }

                int statusTop = HerTelegramUI.resolveStatusTop(chatRoot);
                int topAnchorH = (tbContainer != null && tbContainer.getHeight() > 0)
                        ? tbContainer.getHeight()
                        : (statusTop + ((tb != null && tb.getHeight() > 0) ? tb.getHeight() : Math.round(56.0f * d)));

                boolean hasPin = (pinbars != null && pinbars.getVisibility() == View.VISIBLE && pinbars.getHeight() > 0);
                int wantTop;
                int wantBot;
                if (rv.isAttachedToWindow() && rv.getHeight() > 0) {
                    int[] rvLoc = new int[2];
                    rv.getLocationInWindow(rvLoc);
                    int rvTop = rvLoc[1];
                    int rvBot = rvTop + rv.getHeight();

                    int topBot = rvTop + topAnchorH;
                    View topRef = (tb != null && tb.getHeight() > 0) ? tb : tbContainer;
                    int[] tLoc = new int[2];
                    if (topRef != null && topRef.getHeight() > 0) {
                        topRef.getLocationInWindow(tLoc);
                        topBot = tLoc[1] + topRef.getHeight();
                    }
                    if (hasPin) {
                        pinbars.getLocationInWindow(tLoc);
                        int pinBot = tLoc[1] + pinbars.getHeight();
                        if (pinBot > topBot) topBot = pinBot;
                    }
                    int overlapTop = Math.max(0, topBot - rvTop);
                    // 42dp clears read-only jjk.smali sticky date pill cleanly above first bubble
                    wantTop = overlapTop + Math.round(42.0f * d);

                    int compTop = rvBot;
                    View botRef = (composer != null && composer.getVisibility() == View.VISIBLE && composer.getHeight() > 0)
                            ? composer : bottomContainer;
                    if (botRef != null && botRef.getVisibility() == View.VISIBLE && botRef.getHeight() > 0) {
                        int[] bLoc = new int[2];
                        botRef.getLocationInWindow(bLoc);
                        compTop = bLoc[1];
                    }
                    int overlapBot = Math.max(0, rvBot - compTop);
                    wantBot = Math.max(Math.round(8.0f * d), overlapBot + Math.round(8.0f * d));
                } else {
                    int pinExtra = hasPin ? (pinbars.getHeight() + Math.round(6.0f * d)) : 0;
                    wantTop = topAnchorH + pinExtra + Math.round(42.0f * d);
                    int botH = (bottomContainer != null && bottomContainer.getHeight() > 0)
                            ? bottomContainer.getHeight() : Math.round(56.0f * d);
                    wantBot = Math.max(Math.round(8.0f * d), botH + Math.round(8.0f * d));
                }

                if (Math.abs(rv.getPaddingTop() - wantTop) > 2 || Math.abs(rv.getPaddingBottom() - wantBot) > 2) {
                    rv.setPadding(rv.getPaddingLeft(), wantTop, rv.getPaddingRight(), wantBot);
                }
            }

            // Watch layout changes with coalescing flag (no runnable storm)
            View[] watch = new View[]{bottomContainer, tb, pinbars, msgContainer};
            for (View wv : watch) {
                if (wv == null) continue;
                if (wv.getTag(TAG_PAD_LISTENER) == null) {
                    wv.setTag(TAG_PAD_LISTENER, Boolean.TRUE);
                    wv.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
                        @Override
                        public void onLayoutChange(View v, int l, int t, int r, int b,
                                                   int ol, int ot, int or, int ob) {
                            if (l != ol || t != ot || r != or || b != ob) {
                                if (!Boolean.TRUE.equals(chatRoot.getTag(TAG_PAD_PENDING))) {
                                    chatRoot.setTag(TAG_PAD_PENDING, Boolean.TRUE);
                                    chatRoot.post(new Runnable() {
                                        @Override
                                        public void run() {
                                            chatRoot.setTag(TAG_PAD_PENDING, null);
                                            syncMessagesPadding(chatRoot);
                                        }
                                    });
                                }
                            }
                        }
                    });
                }
            }
        } catch (Throwable ignored) {}
    }

    // -------------------------------------------------------------------------
    // Chats tab (TG 13.4.6):
    // - Folder tabs (0x7f090259 "Все | Сферум 1") CUT OUT completely
    // - Seamless #181818 / #FFFFFF canvas (no harsh shadow seams or two-tone cuts)
    // - Crisp centered "Поиск чатов" pill (zero vertical clipping)
    // - Smooth scroll-reactive FABs, pop-in, ripples, spring presses, edge tint
    // -------------------------------------------------------------------------
    static final class HamburgerMenuDrawable extends Drawable {
        private final float pxd;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rf = new RectF();

        HamburgerMenuDrawable(int color, float pxd) {
            this.pxd = pxd;
            paint.setColor(color);
            paint.setStyle(Paint.Style.FILL);
        }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            float cx = b.exactCenterX();
            float cy = b.exactCenterY();
            float hw = 9.5f * pxd;
            float hh = Math.max(1.5f, 1.05f * pxd);
            float gap = 5.6f * pxd;
            for (int i = -1; i <= 1; i++) {
                float y = cy + i * gap;
                rf.set(cx - hw, y - hh, cx + hw, y + hh);
                canvas.drawRoundRect(rf, hh, hh, paint);
            }
        }

        @Override public int getIntrinsicWidth() { return Math.round(24.0f * pxd); }
        @Override public int getIntrinsicHeight() { return Math.round(24.0f * pxd); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
        @Override public void setAlpha(int alpha) { paint.setAlpha(alpha); }
        @Override public void setColorFilter(ColorFilter cf) { paint.setColorFilter(cf); }
    }

    public static void fixChatsTabLayout(ViewGroup root) {
        if (root == null) return;
        sChatsRootRef = new WeakReference<>(root);
        ensureThemeAttachWatcher(root, 1);
        try {
            Context ctx = root.getContext();
            if (!HerTgUI.isTg(ctx)) return;
            boolean isDark = HerTgTheme.isDark(ctx);
            root.setTag(TAG_LAST_PAINTED_DARK, Boolean.valueOf(isDark));
            float d = HerTgTheme.dp(ctx);

            int bg = isDark ? 0xFF181818 : 0xFFFFFFFF;
            int searchBg = isDark ? 0xFF262628 : 0xFFF2F2F4;
            int searchStroke = isDark ? 0x16FFFFFF : 0x0C000000;
            int titleColor = isDark ? 0xFFFFFFFF : 0xFF141414;
            int accent = isDark ? NIGHT_ACCENT : 0xFF2499F0;

            root.setBackgroundColor(bg);
            root.setClipChildren(false);
            root.setClipToPadding(false);
            int[] bgIds = new int[]{ID_CHATS_ROOT, ID_CHATS_PAGER};
            for (int id : bgIds) {
                View v = root.findViewById(id);
                if (v != null) {
                    v.setBackgroundColor(bg);
                    v.setElevation(0f);
                }
            }
            // Force uniform #181818 / #FFFFFF inside pager RecyclerViews & give Архив crisp top breathing room
            View pagerV = root.findViewById(ID_CHATS_PAGER);
            if (pagerV != null) {
                disablePagerSwipeAndReset(pagerV);
                if (pagerV instanceof ViewGroup) {
                    paintChatsPagerBg((ViewGroup) pagerV, bg, Math.round(10.0f * d));
                }
            }

            // 1. Collapse stories container & 88dp spacer
            int[] collapseIds = new int[]{ID_CHATS_STORIES_GROUP, ID_CHATS_STORIES_LIST};
            for (int id : collapseIds) {
                collapseCompletely(root.findViewById(id));
            }

            // 2. Chats toolbar: status-bar top padding, crisp "Telegram" title, zero artificial drop-shadow
            View tb = root.findViewById(ID_CHATS_TOOLBAR);
            View pill = root.findViewById(ID_SEARCH_PILL);
            View tabs = root.findViewById(ID_CHATS_TABS);
            if (tb != null) {
                tb.setBackgroundColor(bg);
                tb.setElevation(0f);
                if (tb instanceof ViewGroup) {
                    ((ViewGroup) tb).setClipChildren(false);
                    ((ViewGroup) tb).setClipToPadding(false);
                }
                int statusTop = HerTelegramUI.resolveStatusTop(root);
                int padH = Math.round(16.0f * d);
                int padB = Math.round(2.0f * d);
                int wantMinH = statusTop + Math.round(44.0f * d);
                if (tb.getPaddingTop() != statusTop || tb.getPaddingBottom() != padB) {
                    tb.setPadding(tb.getPaddingLeft(), statusTop, tb.getPaddingRight(), padB);
                }
                if (tb.getMinimumHeight() != wantMinH) {
                    tb.setMinimumHeight(wantMinH);
                }
                ViewGroup.LayoutParams tlp = tb.getLayoutParams();
                if (tlp != null && tlp.height != ViewGroup.LayoutParams.WRAP_CONTENT && tlp.height < wantMinH) {
                    tlp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
                    tb.setLayoutParams(tlp);
                }
                View tvV = tb.findViewById(ID_TITLE);
                if (tvV instanceof TextView) {
                    TextView tv = (TextView) tvV;
                    float pxd = tgPx(ctx);
                    tv.setText("Telegram");
                    tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, 22.0f * pxd);
                    tv.setTypeface(HerTgTheme.robotoMedium(), 0);
                    if (Build.VERSION.SDK_INT >= 26) {
                        try { tv.setFontVariationSettings("'wght' 500"); } catch (Throwable ignored) {}
                    }
                    if (tv.getPaint() != null) tv.getPaint().setFakeBoldText(false);
                    tv.setIncludeFontPadding(false);
                    tv.setTextColor(titleColor);
                    // Restore sleek 3-line hamburger menu (☰) connected to HerTelegramUI$TelegramDrawer
                    tv.setMaxWidth(Integer.MAX_VALUE);
                    HamburgerMenuDrawable hb = new HamburgerMenuDrawable(titleColor, pxd);
                    tv.setCompoundDrawablesWithIntrinsicBounds(hb, null, null, null);
                    tv.setCompoundDrawablePadding(Math.round(14.0f * pxd));
                    tv.setClickable(true);
                    tv.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            HerTelegramUI.openMenuOrSettings(v);
                        }
                    });
                    attachSpringPress(tv, 0.94f);
                    if (tv.getPaddingLeft() > padH) {
                        tv.setPadding(0, tv.getPaddingTop(), tv.getPaddingRight(), tv.getPaddingBottom());
                    }
                }
                // Permanently hide redundant top-right magnifying glass even after Light/Dark theme switch!
                for (int hId : new int[]{ID_RIGHT_SECONDARY, ID_TOOLBAR_SEARCH_BTN}) {
                    View hv = tb.findViewById(hId);
                    if (hv != null) {
                        hv.setVisibility(View.GONE);
                        hv.setAlpha(0f);
                        hv.setClickable(false);
                        ViewGroup.LayoutParams hlp = hv.getLayoutParams();
                        if (hlp != null && (hlp.width != 0 || hlp.height != 0)) {
                            hlp.width = 0;
                            hlp.height = 0;
                            hv.setLayoutParams(hlp);
                        }
                    }
                }
                if (tb.getTag(TAG_SEARCH_BTN_HIDDEN) == null) {
                    tb.setTag(TAG_SEARCH_BTN_HIDDEN, Boolean.TRUE);
                    final View tbRef = tb;
                    tb.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
                        @Override
                        public void onLayoutChange(View v, int l, int t, int r, int b,
                                                   int ol, int ot, int or, int ob) {
                            for (int hId : new int[]{ID_RIGHT_SECONDARY, ID_TOOLBAR_SEARCH_BTN}) {
                                View hv = tbRef.findViewById(hId);
                                if (hv != null && hv.getVisibility() != View.GONE) {
                                    hv.setVisibility(View.GONE);
                                    hv.setAlpha(0f);
                                }
                            }
                        }
                    });
                }
            }

            // Collapse empty pinbars_root / chats_list_pinbars_view on Chats tab
            View chatsPinRoot = root.findViewById(ID_PINBARS);
            boolean hasPinOnChats = false;
            if (chatsPinRoot != null) {
                stylePinBars(chatsPinRoot);
                hasPinOnChats = hasVisiblePinContent(chatsPinRoot);
            }
            View chatsPinWrap = root.findViewById(ID_CHATS_PINBARS_WRAP);
            if (chatsPinWrap != null && !hasPinOnChats) {
                collapseCompletely(chatsPinWrap);
            }

            // 3. CUT OUT folder tabs (0x7f090259) completely & collapse empty appBar (0x7f090252)
            collapseCompletely(tabs);

            View appBar = root.findViewById(ID_CHATS_APPBAR);
            if (appBar instanceof ViewGroup) {
                ViewGroup ab = (ViewGroup) appBar;
                ab.setBackground(null);
                ab.setElevation(0f);
                ab.setTranslationY(0f);
                ab.setClipChildren(false);
                ab.setClipToPadding(false);

                // Keep ScrollView (parent of appBar AND chats_list_folders_pager) strictly VISIBLE & unified
                ViewParent abP = ab.getParent();
                if (abP instanceof View) {
                    View scrollWrap = (View) abP;
                    scrollWrap.setVisibility(View.VISIBLE);
                    scrollWrap.setBackgroundColor(bg);
                    scrollWrap.setElevation(0f);
                    scrollWrap.setOverScrollMode(View.OVER_SCROLL_NEVER);
                    if (scrollWrap instanceof ViewGroup) {
                        ((ViewGroup) scrollWrap).setClipChildren(false);
                        ((ViewGroup) scrollWrap).setClipToPadding(false);
                    }
                }

                boolean abHoldsTb = (tb != null && tb.getParent() == ab);
                boolean abHoldsPill = (pill != null && pill.getParent() == ab);
                if (!hasPinOnChats && !abHoldsTb && !abHoldsPill) {
                    collapseCompletely(ab);
                } else {
                    ab.setVisibility(View.VISIBLE);
                    ab.setAlpha(1.0f);
                    ab.setBackgroundColor(bg);
                    ab.setPadding(ab.getPaddingLeft(), ab.getPaddingTop(), ab.getPaddingRight(), 0);
                    ensureChildIndex(ab, tb, 0);
                    if (abHoldsPill) {
                        ensureChildIndex(ab, pill, abHoldsTb ? 1 : 0);
                    }
                }
            }

            // 4. Search pill (0x7f610101): seamless flat TG 13.4.6 capsule, dead-center text, zero clipping
            if (pill != null) {
                pill.setVisibility(View.VISIBLE);
                pill.setAlpha(1.0f);
                pill.setElevation(0f);
                if (pill instanceof ViewGroup) {
                    ((ViewGroup) pill).setClipChildren(false);
                    ((ViewGroup) pill).setClipToPadding(false);
                    if (pill.getParent() instanceof ViewGroup) {
                        ((ViewGroup) pill.getParent()).setClipChildren(false);
                        ((ViewGroup) pill.getParent()).setClipToPadding(false);
                    }
                }
                GradientDrawable sbg = new GradientDrawable();
                sbg.setCornerRadius(22.0f * d);
                sbg.setColor(searchBg);
                sbg.setStroke(Math.max(1, Math.round(0.6f * d)), searchStroke);
                pill.setBackground(sbg);
                int pillMinPad = 0;
                if (pill.getPaddingTop() != pillMinPad || pill.getPaddingBottom() != pillMinPad) {
                    pill.setPadding(pill.getPaddingLeft(), pillMinPad, pill.getPaddingRight(), pillMinPad);
                }
                ViewGroup.LayoutParams plp = pill.getLayoutParams();
                if (plp instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) plp;
                    float pxd = tgPx(ctx);
                    int mh = Math.round(11.0f * pxd);
                    int mt = Math.round(3.0f * pxd);
                    int mb = Math.round(5.0f * pxd);
                    int ph = Math.round(42.0f * pxd);
                    if (mlp.height != ph || mlp.leftMargin != mh || mlp.rightMargin != mh
                            || mlp.topMargin != mt || mlp.bottomMargin != mb) {
                        mlp.height = ph;
                        mlp.leftMargin = mh;
                        mlp.rightMargin = mh;
                        mlp.topMargin = mt;
                        mlp.bottomMargin = mb;
                        pill.setLayoutParams(mlp);
                    }
                }
                centerSearchPillContent(pill, tgPx(ctx), isDark);
                attachRippleFg(pill, 20.0f, isDark);
                attachSpringPress(pill, 0.975f);
            }

            // 5. Exact TG 13.4.6 FAB geometry (lowered cleanly right above floating dock!)
            final View fab = root.findViewById(ID_FAB_PRIMARY);
            final View cam = root.findViewById(ID_FAB_CAMERA);
            final float pxdFab = tgPx(ctx);
            final int fabSz = Math.round(48.0f * pxdFab);
            final int camSz = Math.round(48.0f * pxdFab);
            final int sideM = Math.round(16.0f * pxdFab);
            int fabBot = positionChatsFabs(root, fab, cam, fabSz, camSz, sideM, d, pxdFab, true);
            if (fab != null && fab.getLayoutParams() instanceof FrameLayout.LayoutParams) {
                GradientDrawable fbg = new GradientDrawable();
                fbg.setShape(GradientDrawable.OVAL);
                fbg.setColor(accent);
                fab.setBackground(fbg);
                fab.setElevation(7.0f * d);
                attachRippleFg(fab, 24.0f, true);
                attachSpringPress(fab, 0.89f);
                animatePopInOnce(fab, 60L);
            }
            if (cam != null && cam.getLayoutParams() instanceof FrameLayout.LayoutParams) {
                // Solid opaque TG 13.4.6 camera circle so timestamps (17:03 / 7,4K) NEVER bleed through!
                GradientDrawable cbg = new GradientDrawable();
                cbg.setShape(GradientDrawable.OVAL);
                cbg.setColor(isDark ? 0xFF28282B : 0xFFFFFFFF);
                cbg.setStroke(Math.max(1, Math.round(0.75f * d)), isDark ? 0x33FFFFFF : 0x1A000000);
                cam.setBackground(cbg);
                cam.setAlpha(1.0f);
                if (cam instanceof ImageView) {
                    ImageView civ = (ImageView) cam;
                    civ.setImageTintList(ColorStateList.valueOf(isDark ? 0xFFFFFFFF : 0xFF3A444D));
                }
                cam.setElevation(8.0f * d);
                cam.bringToFront();
                attachRippleFg(cam, 24.0f, isDark);
                attachSpringPress(cam, 0.89f);
            }
            if (fab != null) {
                fab.setAlpha(1.0f);
                fab.setElevation(9.0f * d);
                fab.bringToFront();
            }

            // 6. Wire smooth scroll-reactive FAB hiding + edge glow + gentle list entrance
            wireChatsScrollMotion(pagerV, fab, cam, accent, d);

            // 7. Re-sync dock active tab tint, badge color, system status bar, and spring bounce
            styleDockAndBadges(root.getRootView());
            syncSystemBars(root);
        } catch (Throwable ignored) {}
    }

    private static void collapseCompletely(View v) {
        if (v == null) return;
        v.setVisibility(View.GONE);
        v.setAlpha(0f);
        v.setBackground(null);
        v.setMinimumHeight(0);
        v.setPadding(0, 0, 0, 0);
        v.setElevation(0f);
        ViewGroup.LayoutParams lp = v.getLayoutParams();
        if (lp != null) {
            boolean changed = (lp.height != 0);
            lp.height = 0;
            if (lp instanceof ViewGroup.MarginLayoutParams) {
                ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
                if (mlp.topMargin != 0 || mlp.bottomMargin != 0) {
                    mlp.topMargin = 0;
                    mlp.bottomMargin = 0;
                    changed = true;
                }
            }
            if (changed) v.setLayoutParams(lp);
        }
    }

    private static void centerSearchPillContent(View pill, float d, boolean isDark) {
        if (!(pill instanceof ViewGroup)) return;
        int hintColor = isDark ? 0xFF8E8E93 : 0xFF7A7E85;
        ViewGroup pg = (ViewGroup) pill;
        for (int i = 0; i < pg.getChildCount(); i++) {
            View ch = pg.getChildAt(i);
            if (ch instanceof LinearLayout) {
                LinearLayout ll = (LinearLayout) ch;
                ll.setGravity(Gravity.CENTER_VERTICAL);
                int padH = Math.round(15.0f * d);
                ll.setPadding(padH, 0, padH, 0);
                for (int j = 0; j < ll.getChildCount(); j++) {
                    View inner = ll.getChildAt(j);
                    if (inner instanceof ImageView) {
                        ImageView iv = (ImageView) inner;
                        iv.setImageTintList(ColorStateList.valueOf(hintColor));
                        Drawable dr = iv.getDrawable();
                        if (dr != null) dr.mutate().setTint(hintColor);
                    } else if (inner instanceof TextView) {
                        TextView tv = (TextView) inner;
                        tv.setIncludeFontPadding(false);
                        tv.setGravity(Gravity.CENTER_VERTICAL);
                        tv.setSingleLine(true);
                        tv.setTextColor(hintColor);
                        tv.setHintTextColor(hintColor);
                        tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, 16.0f * d);
                        tv.setTypeface(HerTgTheme.robotoRegular(), 0);
                        if (Build.VERSION.SDK_INT >= 26) {
                            try { tv.setFontVariationSettings("'wght' 400"); } catch (Throwable ignored) {}
                        }
                        if (tv.getPaint() != null) tv.getPaint().setFakeBoldText(false);
                        ViewGroup.LayoutParams lp = tv.getLayoutParams();
                        if (lp != null && lp.height != ViewGroup.LayoutParams.WRAP_CONTENT) {
                            lp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
                            tv.setLayoutParams(lp);
                        }
                    }
                }
            }
        }
    }

    private static void disablePagerSwipeAndReset(View pagerV) {
        if (pagerV == null) return;
        try {
            Method setSwipe = pagerV.getClass().getMethod("setUserInputEnabled", boolean.class);
            setSwipe.invoke(pagerV, Boolean.FALSE);
        } catch (Throwable ignored) {}
        try {
            Method getItem = pagerV.getClass().getMethod("getCurrentItem");
            Object cur = getItem.invoke(pagerV);
            if (cur instanceof Integer && ((Integer) cur) != 0) {
                Method setItem = pagerV.getClass().getMethod("setCurrentItem", int.class, boolean.class);
                setItem.invoke(pagerV, 0, Boolean.FALSE);
            }
        } catch (Throwable ignored) {}
    }

    private static void paintChatsPagerBg(ViewGroup vg, int bg, int rvTopPad) {
        if (vg == null) return;
        for (int i = 0; i < vg.getChildCount(); i++) {
            View ch = vg.getChildAt(i);
            if (ch == null) continue;
            if (ch.getClass().getName().contains("RecyclerView")) {
                ch.setBackgroundColor(bg);
                if (ch instanceof ViewGroup) {
                    ((ViewGroup) ch).setClipToPadding(false);
                }
                if (ch.getPaddingTop() < rvTopPad) {
                    ch.setPadding(ch.getPaddingLeft(), rvTopPad, ch.getPaddingRight(), ch.getPaddingBottom());
                }
            } else if (ch instanceof ViewGroup) {
                ch.setBackgroundColor(bg);
                paintChatsPagerBg((ViewGroup) ch, bg, rvTopPad);
            }
        }
    }

    private static void ensureChildIndex(ViewGroup parent, View child, int wantIdx) {
        if (parent == null || child == null || child.getParent() != parent) return;
        int cur = parent.indexOfChild(child);
        int clamped = Math.max(0, Math.min(wantIdx, parent.getChildCount() - 1));
        if (cur >= 0 && cur != clamped) {
            parent.removeViewAt(cur);
            parent.addView(child, Math.min(clamped, parent.getChildCount()));
        }
    }

    private static void styleFolderTabsDeep(View v, int activeBg, int activeTxt, int inactiveTxt,
                                            boolean isDark, float d) {
        if (!(v instanceof ViewGroup)) return;
        ViewGroup vg = (ViewGroup) v;
        if (vg.getClass().getSimpleName().contains("SlidingTabStrip")
                || (vg.getChildCount() >= 2 && v.getId() != ID_CHATS_TABS)) {
            boolean looksLikeTabs = false;
            for (int i = 0; i < vg.getChildCount(); i++) {
                View c = vg.getChildAt(i);
                if (c != null && c.isSelected()) {
                    looksLikeTabs = true;
                    break;
                }
            }
            if (looksLikeTabs) {
                for (int i = 0; i < vg.getChildCount(); i++) {
                    View c = vg.getChildAt(i);
                    if (c == null) continue;
                    boolean sel = c.isSelected();
                    if (sel) {
                        GradientDrawable gd = new GradientDrawable();
                        gd.setCornerRadius(14.0f * d);
                        gd.setColor(activeBg);
                        c.setBackground(gd);
                    } else {
                        c.setBackground(null);
                    }
                    int ph = Math.round(12.0f * d);
                    int pv = Math.round(2.0f * d);
                    c.setPadding(ph, pv, ph, pv);
                    styleTabChildren(c, sel ? activeTxt : inactiveTxt, sel, isDark, d);
                }
                return;
            }
        }
        for (int i = 0; i < vg.getChildCount(); i++) {
            styleFolderTabsDeep(vg.getChildAt(i), activeBg, activeTxt, inactiveTxt, isDark, d);
        }
    }

    private static void styleTabChildren(View v, int color, boolean sel, boolean isDark, float d) {
        if (v instanceof TextView) {
            TextView tv = (TextView) v;
            String txt = (tv.getText() == null) ? "" : tv.getText().toString().trim();
            boolean isNumericBadge = !txt.isEmpty() && txt.length() <= 5 && Character.isDigit(txt.charAt(0));
            if (isNumericBadge) {
                // Ensure gap between folder label ("Сферум") and numeric counter ("1")
                ViewGroup.LayoutParams lp = tv.getLayoutParams();
                if (lp instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
                    int wantGap = Math.round(6.0f * d);
                    if (mlp.leftMargin < wantGap) {
                        mlp.leftMargin = wantGap;
                        mlp.setMarginStart(wantGap);
                        tv.setLayoutParams(mlp);
                    }
                }
                GradientDrawable bg = new GradientDrawable();
                bg.setCornerRadius(10.0f * d);
                bg.setColor(sel ? (isDark ? NIGHT_ACCENT : 0xFF1C96F8) : (isDark ? 0xFF454545 : 0xFFC3C4C7));
                tv.setBackground(bg);
                tv.setTextColor(Color.WHITE);
                tv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 11.5f);
                int bpH = Math.round(5.0f * d);
                tv.setPadding(bpH, 0, bpH, 0);
            } else {
                tv.setTextColor(ColorStateList.valueOf(color));
                tv.setSingleLine(true);
            }
            tv.setTypeface(sel ? HerTgTheme.robotoMedium() : HerTgTheme.robotoRegular(), 0);
            if (tv.getPaint() != null) tv.getPaint().setFakeBoldText(false);
        } else if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            vg.setClipChildren(false);
            vg.setClipToPadding(false);
            for (int i = 0; i < vg.getChildCount(); i++) {
                styleTabChildren(vg.getChildAt(i), color, sel, isDark, d);
            }
        }
    }

    // -------------------------------------------------------------------------
    // Reliable Search & Camera button handlers for Chats tab
    // -------------------------------------------------------------------------
    public static void triggerChatsSearch(View anchor) {
        if (anchor != null) {
            try {
                View searchRoot = anchor;
                ViewGroup root = findChatsRoot(anchor);
                if (root != null) {
                    View tb = root.findViewById(ID_CHATS_TOOLBAR);
                    if (tb != null && clickSearchRecursive(tb, 0)) return;
                    searchRoot = root;
                }
                if (clickSearchRecursive(searchRoot, 0)) return;
            } catch (Throwable ignored) {}
        }
        HerTelegramUI.navigateRoute(":chats-search");
    }

    private static int positionChatsFabs(final ViewGroup root, final View fab, final View cam,
                                         final int fabSz, final int camSz, final int sideM,
                                         final float d, final float pxdFab, boolean allowPost) {
        // Idempotent parent-relative math (NEVER accumulates curMargin + delta!)
        int fabBot = Math.round(74.0f * pxdFab);
        boolean measured = false;
        try {
            final View dock = root.getRootView().findViewById(ID_DOCK);
            ViewParent fp = (fab != null) ? fab.getParent() : null;
            if (fp instanceof View && dock != null && dock.getHeight() > 0 && ((View) fp).getHeight() > 0) {
                View parentV = (View) fp;
                int[] pLoc = new int[2];
                int[] dLoc = new int[2];
                parentV.getLocationInWindow(pLoc);
                dock.getLocationInWindow(dLoc);
                int parentInnerBottomY = pLoc[1] + parentV.getHeight() - parentV.getPaddingBottom();
                // Place pencil bottom snug ~6dp above the visible top of the floating Liquid Glass dock
                int dockVisibleTopY = dLoc[1] + Math.round(4.0f * pxdFab);
                int desiredFabBottomY = dockVisibleTopY - Math.round(6.0f * pxdFab);
                int computed = parentInnerBottomY - desiredFabBottomY;
                fabBot = Math.max(Math.round(58.0f * pxdFab), Math.min(Math.round(112.0f * pxdFab), computed));
                measured = true;

                if (dock.getTag(TAG_DOCK_FAB_WATCHED) == null) {
                    dock.setTag(TAG_DOCK_FAB_WATCHED, Boolean.TRUE);
                    dock.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
                        @Override
                        public void onLayoutChange(View v, int l, int t, int r, int b,
                                                   int ol, int ot, int or, int ob) {
                            if (t != ot || b != ob) {
                                positionChatsFabs(root, fab, cam, fabSz, camSz, sideM, d, pxdFab, false);
                            }
                        }
                    });
                }
            }
        } catch (Throwable ignored) {}
        if (fab != null && fab.getLayoutParams() instanceof FrameLayout.LayoutParams) {
            FrameLayout.LayoutParams flp = (FrameLayout.LayoutParams) fab.getLayoutParams();
            if (flp.width != fabSz || flp.height != fabSz || flp.rightMargin != sideM || flp.bottomMargin != fabBot) {
                flp.width = fabSz;
                flp.height = fabSz;
                flp.rightMargin = sideM;
                flp.setMarginEnd(sideM);
                flp.bottomMargin = fabBot;
                fab.setLayoutParams(flp);
            }
        }
        if (cam != null && cam.getLayoutParams() instanceof FrameLayout.LayoutParams) {
            FrameLayout.LayoutParams clp = (FrameLayout.LayoutParams) cam.getLayoutParams();
            int camBot = fabBot + fabSz + Math.round(7.0f * pxdFab);
            if (clp.width != camSz || clp.height != camSz || clp.rightMargin != sideM || clp.bottomMargin != camBot) {
                clp.width = camSz;
                clp.height = camSz;
                clp.rightMargin = sideM;
                clp.setMarginEnd(sideM);
                clp.bottomMargin = camBot;
                cam.setLayoutParams(clp);
            }
        }
        if (!measured && allowPost && fab != null) {
            fab.post(new Runnable() {
                @Override
                public void run() {
                    positionChatsFabs(root, fab, cam, fabSz, camSz, sideM, d, pxdFab, false);
                }
            });
        }
        return fabBot;
    }

    public static void onChatsCameraClick(ViewGroup root, View fab) {
        try {
            if (HerTelegramUI.navigateRoute(":story/editor?type=1")) return;
        } catch (Throwable ignored) {}
        try {
            if (HerTelegramUI.navigateRoute(":stories/history")) return;
        } catch (Throwable ignored) {}
        try {
            if (HerTelegramUI.navigateRoute(":media-picker/select/photo")) return;
        } catch (Throwable ignored) {}
        if (root != null) {
            try {
                View storiesList = root.findViewById(ID_CHATS_STORIES_LIST);
                if (storiesList instanceof ViewGroup && ((ViewGroup) storiesList).getChildCount() > 0) {
                    View first = ((ViewGroup) storiesList).getChildAt(0);
                    if (first != null && first.performClick()) return;
                }
                View tb = root.findViewById(ID_CHATS_TOOLBAR);
                if (tb != null && clickCameraRecursive(tb, 0)) return;
            } catch (Throwable ignored) {}
        }
    }

    private static ViewGroup findChatsRoot(View v) {
        View cur = v;
        int depth = 0;
        while (cur != null && depth < 10) {
            if (cur instanceof ViewGroup) {
                ViewGroup vg = (ViewGroup) cur;
                if (vg.findViewById(ID_CHATS_TOOLBAR) != null || vg.findViewById(ID_CHATS_APPBAR) != null) {
                    return vg;
                }
            }
            ViewParent p = cur.getParent();
            cur = (p instanceof View) ? (View) p : null;
            depth++;
        }
        return null;
    }

    private static boolean clickSearchRecursive(View v, int depth) {
        if (v == null || depth > 6 || v.getId() == ID_SEARCH_PILL) return false;
        CharSequence cd = v.getContentDescription();
        if (cd != null && v.getVisibility() == View.VISIBLE) {
            String s = cd.toString().toLowerCase(Locale.ROOT);
            if ((s.contains("поиск") || s.contains("search")) && v.performClick()) {
                return true;
            }
        }
        if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            for (int i = 0; i < vg.getChildCount(); i++) {
                if (clickSearchRecursive(vg.getChildAt(i), depth + 1)) return true;
            }
        }
        return false;
    }

    private static boolean clickCameraRecursive(View v, int depth) {
        if (v == null || depth > 6 || v.getId() == ID_SEARCH_PILL || v.getId() == ID_FAB_CAMERA) return false;
        CharSequence cd = v.getContentDescription();
        if (cd != null) {
            String s = cd.toString().toLowerCase(Locale.ROOT);
            if ((s.contains("камер") || s.contains("истор") || s.contains("camera") || s.contains("story"))
                    && !s.contains("поиск") && !s.contains("search") && v.performClick()) {
                return true;
            }
        }
        if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            for (int i = 0; i < vg.getChildCount(); i++) {
                if (clickCameraRecursive(vg.getChildAt(i), depth + 1)) return true;
            }
        }
        return false;
    }

    // -------------------------------------------------------------------------
    // Settings / Profile screen overlay fix (OLED #000000 Night / #F1F0F3 Day)
    // -------------------------------------------------------------------------
    public static void fixSettingsOverlayButtons(View root) {
        if (!(root instanceof ViewGroup)) return;
        sSettingsRootRef = new WeakReference<>(root);
        ensureThemeAttachWatcher(root, 2);
        try {
            ViewGroup rootVg = (ViewGroup) root;
            Context ctx = rootVg.getContext();
            if (!HerTgUI.isTg(ctx)) return;
            float d = HerTgTheme.dp(ctx);
            int statusTop = HerTelegramUI.resolveStatusTop(rootVg);
            int topMargin = statusTop + Math.round(8.0f * d);
            int sideMargin = Math.round(12.0f * d);
            int btnH = Math.round(40.0f * d);

            boolean isDark = HerTgTheme.isDark(ctx);
            rootVg.setTag(TAG_LAST_PAINTED_DARK, Boolean.valueOf(isDark));
            int pageBg = isDark ? 0xFF000000 : 0xFFF1F0F3;
            rootVg.setBackgroundColor(pageBg);
            View appbar = rootVg.findViewById(0x7f0906d0);
            if (appbar != null) {
                appbar.setBackgroundColor(0);
            }
            // Keep Settings RecyclerView pure OLED / Day background (never stale slate) & invalidate card ItemDecorations
            for (int i = 0; i < rootVg.getChildCount(); i++) {
                View ch = rootVg.getChildAt(i);
                if (ch != null && ch.getClass().getName().contains("RecyclerView")) {
                    ch.setBackgroundColor(pageBg);
                    ch.invalidate();
                    try { ch.getClass().getMethod("invalidateItemDecorations").invoke(ch); } catch (Throwable ignored) {}
                }
            }
            View srvMain = rootVg.findViewById(0x7f0907b8);
            if (srvMain != null) {
                srvMain.setBackgroundColor(pageBg);
                srvMain.invalidate();
                try { srvMain.getClass().getMethod("invalidateItemDecorations").invoke(srvMain); } catch (Throwable ignored) {}
            }
            clearSettingsTitlesRecursive(rootVg, 0);

            View qr = rootVg.findViewById(ID_SETTINGS_QR);
            View rightPill = rootVg.findViewById(ID_SETTINGS_RIGHT_PILL);
            if (qr == null && rightPill == null) return;

            // 1. Hide ALL native toolbar icons inside 0x7f0906d1 / 0x7f09078b (fixes double QR icon!)
            View settingsTb = rootVg.findViewById(0x7f0906d1);
            if (settingsTb instanceof ViewGroup) {
                ViewGroup stg = (ViewGroup) settingsTb;
                for (int i = 0; i < stg.getChildCount(); i++) {
                    View ch = stg.getChildAt(i);
                    if (ch == null) continue;
                    int cid = ch.getId();
                    if (cid == ID_SETTINGS_QR || cid == ID_SETTINGS_RIGHT_PILL || cid == ID_SETTINGS_OVERLAY) continue;
                    ch.setAlpha(0f);
                    ch.setVisibility(View.INVISIBLE);
                }
            }
            for (int hideId : new int[]{0x7f09078b, ID_LEFT_ICON, ID_RIGHT_PRIMARY, ID_RIGHT_SECONDARY, ID_RIGHT_THIRD, ID_TITLE, ID_SUBTITLE}) {
                View hv = (settingsTb != null) ? settingsTb.findViewById(hideId) : rootVg.findViewById(hideId);
                if (hv != null) {
                    hv.setAlpha(0f);
                    hv.setVisibility(View.INVISIBLE);
                }
            }

            // 2. Enforce crisp TG 13.4.6 Settings header text colors (no blue masked phone / @username!)
            int subColor = isDark ? 0xFF888888 : 0xFF7A7A7A;
            int nameColor = isDark ? 0xFFFFFFFF : 0xFF141414;
            View nameTv = rootVg.findViewById(0x7f090790);
            if (nameTv instanceof TextView) {
                ((TextView) nameTv).setTextColor(nameColor);
            }
            for (int subId : new int[]{0x7f090792, 0x7f09078f, 0x7f090791}) {
                View sv = rootVg.findViewById(subId);
                if (sv instanceof TextView) {
                    TextView tv = (TextView) sv;
                    tv.setTextColor(subColor);
                    tv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, 13.0f);
                    tv.setTypeface(HerTgTheme.robotoRegular(), 0);
                    if (tv.getPaint() != null) tv.getPaint().setFakeBoldText(false);
                    CharSequence scs = tv.getText();
                    if (scs instanceof android.text.Spanned) {
                        android.text.SpannableStringBuilder ssb = new android.text.SpannableStringBuilder(scs.toString());
                        ssb.setSpan(new android.text.style.ForegroundColorSpan(subColor), 0, ssb.length(), android.text.Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                        tv.setText(ssb, TextView.BufferType.SPANNABLE);
                    }
                }
            }
            // Refresh floating QR & Search/Menu pill glass backgrounds + icon tints on live Dark/Light change!
            int pillBgCol = isDark ? 0xFF1F1F22 : 0xFFFFFFFF;
            int pillStrokeCol = isDark ? 0xFF34343A : 0x16000000;
            int pillIconCol = isDark ? 0xFFFFFFFF : 0xFF141414;
            restyleSettingsGlassPill(qr, pillBgCol, pillStrokeCol, pillIconCol, d);
            restyleSettingsGlassPill(rightPill, pillBgCol, pillStrokeCol, pillIconCol, d);

            // 3. Deduplicate any stray extra QR / rightPill clones created before reparenting
            FrameLayout overlay = rootVg.findViewById(ID_SETTINGS_OVERLAY);
            if (overlay == null) {
                overlay = new FrameLayout(ctx);
                overlay.setId(ID_SETTINGS_OVERLAY);
                overlay.setClickable(false);
                overlay.setFocusable(false);
                overlay.setClipChildren(false);
                overlay.setClipToPadding(false);
                overlay.setElevation(14.0f * d);
                ViewGroup.LayoutParams olp = new ViewGroup.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, topMargin + btnH + Math.round(8.0f * d));
                rootVg.addView(overlay, olp);
            } else {
                overlay.setElevation(14.0f * d);
                ViewGroup.LayoutParams olp = overlay.getLayoutParams();
                int wantH = topMargin + btnH + Math.round(8.0f * d);
                if (olp != null && olp.height != wantH) {
                    olp.height = wantH;
                    overlay.setLayoutParams(olp);
                }
            }
            removeDuplicateIds(rootVg, overlay, ID_SETTINGS_QR);
            removeDuplicateIds(rootVg, overlay, ID_SETTINGS_RIGHT_PILL);
            qr = overlay.findViewById(ID_SETTINGS_QR);
            if (qr == null) qr = rootVg.findViewById(ID_SETTINGS_QR);
            rightPill = overlay.findViewById(ID_SETTINGS_RIGHT_PILL);
            if (rightPill == null) rightPill = rootVg.findViewById(ID_SETTINGS_RIGHT_PILL);

            if (qr != null) {
                if (qr.getParent() != overlay) {
                    if (qr.getParent() instanceof ViewGroup) ((ViewGroup) qr.getParent()).removeView(qr);
                    FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(btnH, btnH, Gravity.TOP | Gravity.START);
                    lp.leftMargin = sideMargin;
                    lp.setMarginStart(sideMargin);
                    lp.topMargin = topMargin;
                    overlay.addView(qr, lp);
                } else if (qr.getLayoutParams() instanceof FrameLayout.LayoutParams) {
                    FrameLayout.LayoutParams lp = (FrameLayout.LayoutParams) qr.getLayoutParams();
                    lp.gravity = Gravity.TOP | Gravity.START;
                    lp.leftMargin = sideMargin;
                    lp.setMarginStart(sideMargin);
                    lp.topMargin = topMargin;
                    qr.setLayoutParams(lp);
                }
                qr.setVisibility(View.VISIBLE);
                attachRippleFg(qr, 20.0f, isDark);
                attachSpringPress(qr, 0.90f);
            }

            if (rightPill != null) {
                if (rightPill.getParent() != overlay) {
                    if (rightPill.getParent() instanceof ViewGroup) ((ViewGroup) rightPill.getParent()).removeView(rightPill);
                    FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                            ViewGroup.LayoutParams.WRAP_CONTENT, btnH, Gravity.TOP | Gravity.END);
                    lp.rightMargin = sideMargin;
                    lp.setMarginEnd(sideMargin);
                    lp.topMargin = topMargin;
                    overlay.addView(rightPill, lp);
                } else if (rightPill.getLayoutParams() instanceof FrameLayout.LayoutParams) {
                    FrameLayout.LayoutParams lp = (FrameLayout.LayoutParams) rightPill.getLayoutParams();
                    lp.gravity = Gravity.TOP | Gravity.END;
                    lp.rightMargin = sideMargin;
                    lp.setMarginEnd(sideMargin);
                    lp.topMargin = topMargin;
                    rightPill.setLayoutParams(lp);
                }
                rightPill.setVisibility(View.VISIBLE);
                attachRippleFg(rightPill, 20.0f, isDark);
                attachSpringPress(rightPill, 0.94f);
            }

            View srv = rootVg.findViewById(0x7f0907b8);
            if (srv != null) {
                tintEdgeEffect(srv, isDark ? NIGHT_ACCENT : 0xFF2499F0);
                animateEnterOnce(srv, 14.0f, 240L, 40L);
            }

            overlay.bringToFront();
            styleDockAndBadges(rootVg.getRootView());
            syncSystemBars(rootVg);
            final ViewGroup postRoot = rootVg;
            rootVg.post(new Runnable() {
                @Override
                public void run() {
                    try {
                        boolean dk = HerTgTheme.isDark(postRoot.getContext());
                        int sc = dk ? 0xFF888888 : 0xFF7A7A7A;
                        int ic = dk ? 0xFFFFFFFF : 0xFF141414;
                        for (int sid : new int[]{0x7f090792, 0x7f09078f, 0x7f090791}) {
                            View sv = postRoot.findViewById(sid);
                            if (sv instanceof TextView) {
                                TextView tv = (TextView) sv;
                                tv.setTextColor(sc);
                                CharSequence scs = tv.getText();
                                if (scs instanceof android.text.Spanned) {
                                    android.text.SpannableStringBuilder ssb = new android.text.SpannableStringBuilder(scs.toString());
                                    ssb.setSpan(new android.text.style.ForegroundColorSpan(sc), 0, ssb.length(), android.text.Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                                    tv.setText(ssb, TextView.BufferType.SPANNABLE);
                                }
                            }
                        }
                        tintIconsRecursive(postRoot.findViewById(ID_SETTINGS_QR), ic, 0);
                        tintIconsRecursive(postRoot.findViewById(ID_SETTINGS_RIGHT_PILL), ic, 0);
                        syncSystemBars(postRoot);
                    } catch (Throwable ignored) {}
                }
            });
        } catch (Throwable ignored) {}
    }

    private static void restyleSettingsGlassPill(View pill, int bgCol, int strokeCol, int iconCol, float d) {
        if (pill == null) return;
        try {
            GradientDrawable gd = new GradientDrawable();
            gd.setCornerRadius(20.0f * d);
            gd.setColor(bgCol);
            gd.setStroke(Math.max(1, Math.round(0.75f * d)), strokeCol);
            pill.setBackground(gd);
            tintIconsRecursive(pill, iconCol, 0);
        } catch (Throwable ignored) {}
    }

    private static void tintIconsRecursive(View v, int color, int depth) {
        if (v == null || depth > 5) return;
        if (v instanceof ImageView) {
            ImageView iv = (ImageView) v;
            iv.setImageTintList(ColorStateList.valueOf(color));
            iv.setColorFilter(color, android.graphics.PorterDuff.Mode.SRC_IN);
            Drawable dr = iv.getDrawable();
            if (dr != null) {
                dr.setColorFilter(new android.graphics.PorterDuffColorFilter(color, android.graphics.PorterDuff.Mode.SRC_IN));
            }
        } else if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            for (int i = 0; i < vg.getChildCount(); i++) {
                tintIconsRecursive(vg.getChildAt(i), color, depth + 1);
            }
        }
    }

    private static void removeDuplicateIds(ViewGroup parent, ViewGroup keepOverlay, int targetId) {
        for (int i = parent.getChildCount() - 1; i >= 0; i--) {
            View ch = parent.getChildAt(i);
            if (ch == null || ch == keepOverlay) continue;
            if (ch.getId() == targetId) {
                // Keep first one only if overlay doesn't have one yet
                if (keepOverlay.findViewById(targetId) != null) {
                    parent.removeViewAt(i);
                }
            } else if (ch instanceof ViewGroup) {
                removeDuplicateIds((ViewGroup) ch, keepOverlay, targetId);
            }
        }
    }
}
