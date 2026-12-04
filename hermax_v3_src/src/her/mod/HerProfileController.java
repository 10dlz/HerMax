package her.mod;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Collections;
import java.util.Map;
import java.util.WeakHashMap;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * HerMax 2.5 Universal Profile Controller & Telegram-Style Expandable Hero Avatar:
 * 1) Ensures Music (Now Playing Vinyl/Equalizer Pill) & Badges appear reliably in ALL profile entry routes
 *    even when contact/cloud metadata resolves asynchronously after onViewCreated().
 * 2) Adds smooth Telegram-style vertical swipe/pull gesture on the profile header to expand the circular
 *    avatar into a full-width square Hero photo with gradient scrim & title overlay (zero click needed).
 */
public final class HerProfileController {
    private static final int ID_MOD_PROFILE_HOST = 0x7f610002;
    private static final int ID_TG_HERO_STAGE = 0x7f610095;
    private static final int ID_MAX_AVATAR_VIEW = 0x7f0909a0;
    private static final int TAG_HERO_CTRL = 0x7f610096;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService IMG_POOL = Executors.newFixedThreadPool(2);
    private static final ConcurrentHashMap<String, Bitmap> AVATAR_BMP_CACHE = new ConcurrentHashMap<>();
    private static final Map<Object, WeakReference<View>> SCREEN_ROOTS =
            Collections.synchronizedMap(new WeakHashMap<Object, WeakReference<View>>());

    private HerProfileController() {}

    /** Called at the end of ModCore.attachProfileUI(profileScreen, rootView). */
    public static void onProfileAttached(final Object profileScreen, final View rootView) {
        if (profileScreen == null || !(rootView instanceof ViewGroup)) return;
        SCREEN_ROOTS.put(profileScreen, new WeakReference<>(rootView));
        try {
            attachOrUpdateHeroAvatar(profileScreen, (ViewGroup) rootView);
            scheduleCloudRefreshChecks(profileScreen, (ViewGroup) rootView);
        } catch (Throwable ignored) {}
    }

    /** Called from ModCore.bindProfileNameView whenever reactive profile ViewModel emits updated state. */
    public static void onProfileNameBound(final Object profileScreen, final TextView nameTv) {
        if (profileScreen == null || nameTv == null) return;
        try {
            WeakReference<View> ref = SCREEN_ROOTS.get(profileScreen);
            View root = ref != null ? ref.get() : findScreenRoot(nameTv);
            if (!(root instanceof ViewGroup)) return;

            final ViewGroup vg = (ViewGroup) root;
            final CharSequence titleText = nameTv.getText();
            long entityId = HerCoreV3.extractProfileEntityId(profileScreen);
            if (entityId != 0L) {
                refreshModProfileSectionIfNeeded(profileScreen, vg, entityId);
            }
            updateHeroTitleAndPhoto(profileScreen, vg, titleText);
        } catch (Throwable ignored) {}
    }

    private static void scheduleCloudRefreshChecks(final Object profileScreen, final ViewGroup rootView) {
        long[] delays = new long[]{450L, 1250L, 2600L};
        for (long delay : delays) {
            MAIN.postDelayed(new Runnable() {
                @Override
                public void run() {
                    if (!rootView.isAttachedToWindow()) return;
                    long entityId = HerCoreV3.extractProfileEntityId(profileScreen);
                    if (entityId != 0L) {
                        refreshModProfileSectionIfNeeded(profileScreen, rootView, entityId);
                    }
                    updateHeroTitleAndPhoto(profileScreen, rootView, null);
                }
            }, delay);
        }
    }

    private static void refreshModProfileSectionIfNeeded(Object profileScreen, ViewGroup rootView, long entityId) {
        try {
            Context ctx = rootView.getContext();
            if (ctx == null) return;
            View avatar = rootView.findViewById(ID_MAX_AVATAR_VIEW);
            if (avatar != null && entityId > 0L) {
                ModFrames.bindAvatarViewUid(avatar, entityId);
            }

            ViewGroup appBar = findAppBarLayout(rootView);
            if (appBar == null) return;

            long selfId = ModBadges.getSelfUserId(ctx);
            boolean isSelf = (entityId > 0L && selfId > 0L && entityId == selfId);
            ModBadges.PeerMeta meta = (entityId > 0L && !isSelf) ? ModBadges.getPeerMeta(ctx, entityId) : null;
            boolean hasPeerMusic = meta != null && meta.musicIcon != 15
                    && meta.musicTitle != null && !meta.musicTitle.isEmpty();
            int badgeCount = HerBadgesV3.getOrderedBadgeIds(ctx, entityId, isSelf, 0).size();

            int signature = (int) (entityId ^ (entityId >>> 32)) * 31
                    + (hasPeerMusic ? meta.musicTitle.hashCode() : 0) * 17
                    + badgeCount * 7 + (isSelf ? 3 : 0);

            View existing = appBar.findViewById(ID_MOD_PROFILE_HOST);
            if (existing != null) {
                Object prevSig = existing.getTag(TAG_HERO_CTRL);
                if (prevSig instanceof Integer && ((Integer) prevSig) == signature) {
                    return; // Already up-to-date
                }
            }

            ModCore.attachProfileUI(profileScreen, rootView);
            View updated = appBar.findViewById(ID_MOD_PROFILE_HOST);
            if (updated instanceof LinearLayout) {
                updated.setTag(TAG_HERO_CTRL, signature);
                upgradePeerMusicPillIfPresent(ctx, (LinearLayout) updated, entityId, meta, isSelf);
            }
        } catch (Throwable ignored) {}
    }

    /** Enhances peer music row inside Profile with a sleek Liquid Glass Now Playing pill if present. */
    private static void upgradePeerMusicPillIfPresent(final Context ctx, LinearLayout modHost,
                                                      final long peerId, final ModBadges.PeerMeta meta, boolean isSelf) {
        if (isSelf || meta == null || meta.musicTitle == null || meta.musicTitle.isEmpty() || meta.musicIcon == 15) {
            return;
        }
        if (!ModPrefs.getBool(ctx, "music_enabled", true)) return;
        if (modHost.getChildCount() > 0) {
            View first = modHost.getChildAt(0);
            if (first != null && "her_np_v25".equals(first.getTag())) {
                return;
            }
            if (first != null && !isBadgesStripView(first)) {
                modHost.removeViewAt(0);
            }
        }
        View glassPill = buildNowPlayingGlassPill(ctx, peerId, meta);
        glassPill.setTag("her_np_v25");
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = Math.round(8f * ctx.getResources().getDisplayMetrics().density);
        modHost.addView(glassPill, 0, lp);
    }

    private static boolean isBadgesStripView(View v) {
        if (v instanceof TextView) {
            CharSequence cs = ((TextView) v).getText();
            if (cs != null) {
                String s = cs.toString();
                if (s.startsWith("MAX ID:") || s.startsWith("ID чата:")) return true;
            }
            return false;
        }
        if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            for (int i = 0; i < vg.getChildCount(); i++) {
                if (isBadgesStripView(vg.getChildAt(i))) return true;
            }
        }
        return false;
    }

    public static View buildNowPlayingGlassPill(final Context ctx, final long peerId, final ModBadges.PeerMeta meta) {
        final HerTheme theme = HerTheme.resolve(ctx);
        final float d = ctx.getResources().getDisplayMetrics().density;
        int hairline = Math.max(2, Math.round(1f * d));
        int endTone = HerTheme.blend(theme.surfaceCard, theme.primaryContainer, 0.48f);

        LinearLayout pill = new LinearLayout(ctx);
        pill.setOrientation(LinearLayout.HORIZONTAL);
        pill.setGravity(Gravity.CENTER_VERTICAL);
        pill.setPadding(Math.round(12 * d), Math.round(10 * d), Math.round(12 * d), Math.round(10 * d));
        pill.setBackground(HerShapes.storefrontHeroDrawable(
                theme.surfaceCard, endTone, theme.primaryAccent, theme.strokeSubtle, hairline, 22f * d));

        FrameLayout disc = new FrameLayout(ctx);
        disc.setBackground(new HerShapes.ScallopedDrawable(
                theme.primaryContainer, theme.primaryAccent, HerShapes.GlyphDrawable.ICON_MUSIC, 12));
        pill.addView(disc, new LinearLayout.LayoutParams(Math.round(40 * d), Math.round(40 * d)));

        LinearLayout col = new LinearLayout(ctx);
        col.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        clp.leftMargin = Math.round(11 * d);
        clp.rightMargin = Math.round(8 * d);

        TextView status = new TextView(ctx);
        status.setText("Слушает в профиле");
        status.setTextSize(10.5f);
        status.setTextColor(theme.primaryAccent);
        status.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        col.addView(status);

        TextView track = new TextView(ctx);
        String artist = (meta.musicArtist != null && !meta.musicArtist.isEmpty()) ? (" — " + meta.musicArtist) : "";
        track.setText(meta.musicTitle + artist);
        track.setTextSize(13.5f);
        track.setTextColor(theme.textPrimary);
        track.setSingleLine(true);
        track.setEllipsize(TextUtils.TruncateAt.MARQUEE);
        track.setSelected(true);
        track.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        col.addView(track);
        pill.addView(col, clp);

        final FrameLayout playBtn = new FrameLayout(ctx);
        playBtn.setBackground(HerShapes.oval(theme.primaryAccent, 0, 0));
        final ImageView playIcon = new ImageView(ctx);
        playIcon.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_PLAY, theme.onPrimaryAccent));
        playBtn.addView(playIcon, new FrameLayout.LayoutParams(Math.round(16 * d), Math.round(16 * d), Gravity.CENTER));
        pill.addView(playBtn, new LinearLayout.LayoutParams(Math.round(34 * d), Math.round(34 * d)));

        HerMotion.touch(pill);
        ModMusicV2.wirePeerCard(ctx, pill, peerId, meta);
        return pill;
    }

    // =========================================================================
    // TELEGRAM-STYLE PULL / SWIPE EXPANDABLE FULL-WIDTH HERO AVATAR
    // =========================================================================

    private static final class HeroStageHolder {
        FrameLayout stage;
        ImageView heroImage;
        TextView nameOverlay;
        HerMotion.Spring expandSpring;
        boolean expanded = false;
        boolean hasValidPhoto = false;
        String loadedUrl = "";
        int maxHeightPx;
    }

    private static void ensureCircleAvatarVisible(ViewGroup rootView) {
        if (rootView == null) return;
        View circleAvatar = rootView.findViewById(ID_MAX_AVATAR_VIEW);
        if (circleAvatar != null) {
            if (circleAvatar.getAlpha() < 0.99f) circleAvatar.setAlpha(1f);
            if (circleAvatar.getScaleX() != 1f) circleAvatar.setScaleX(1f);
            if (circleAvatar.getScaleY() != 1f) circleAvatar.setScaleY(1f);
            if (circleAvatar.getVisibility() != View.VISIBLE) circleAvatar.setVisibility(View.VISIBLE);
        }
    }

    private static void attachOrUpdateHeroAvatar(final Object profileScreen, final ViewGroup rootView) {
        ensureCircleAvatarVisible(rootView);
        final Context ctx = rootView.getContext();
        if (ctx == null || !ModPrefs.getBool(ctx, "tg_expand_avatar", true)) return;
        final ViewGroup appBar = findAppBarLayout(rootView);
        if (appBar == null) return;

        // Clean up any legacy stage that might have been attached inside AppBarLayout
        View legacyInAppBar = appBar.findViewById(ID_TG_HERO_STAGE);
        if (legacyInAppBar != null) {
            appBar.removeView(legacyInAppBar);
        }

        View existing = rootView.findViewById(ID_TG_HERO_STAGE);
        if (existing != null && existing.getTag(TAG_HERO_CTRL) instanceof HeroStageHolder) {
            updateHeroTitleAndPhoto(profileScreen, rootView, null);
            return;
        }

        final float d = ctx.getResources().getDisplayMetrics().density;
        final HerTheme theme = HerTheme.resolve(ctx);
        int screenW = ctx.getResources().getDisplayMetrics().widthPixels;
        final int targetHeight = Math.min(screenW, Math.round(360f * d));

        final HeroStageHolder h = new HeroStageHolder();
        h.maxHeightPx = targetHeight;

        // Attach hero overlay to CoordinatorLayout rootView (NEVER inside AppBarLayout index 0!),
        // and keep it View.GONE at rest so MAX's native CollapsingToolbarLayout & avatar (0x7f0909a0)
        // are 100% untouched and can NEVER disappear or lose scroll behavior.
        FrameLayout stage = new FrameLayout(ctx);
        stage.setId(ID_TG_HERO_STAGE);
        stage.setBackgroundColor(theme.surfaceElevated);
        stage.setClipChildren(true);
        stage.setVisibility(View.GONE);
        stage.setElevation(14f * d);
        stage.setClickable(true);

        ImageView heroIv = new ImageView(ctx);
        heroIv.setScaleType(ImageView.ScaleType.CENTER_CROP);
        stage.addView(heroIv, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        // Bottom gradient scrim for crisp Telegram-style text legibility
        View scrim = new View(ctx);
        scrim.setBackground(new Drawable() {
            private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            @Override
            public void draw(Canvas c) {
                Rect b = getBounds();
                if (b.height() <= 0) return;
                p.setShader(new LinearGradient(0f, b.height() * 0.42f, 0f, b.bottom,
                        0x00000000, 0xCC0B0910, Shader.TileMode.CLAMP));
                c.drawRect(b, p);
                p.setShader(null);
            }
            @Override public void setAlpha(int a) {}
            @Override public void setColorFilter(android.graphics.ColorFilter cf) {}
            @Override public int getOpacity() { return android.graphics.PixelFormat.TRANSLUCENT; }
        });
        stage.addView(scrim, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        LinearLayout bottomInfo = new LinearLayout(ctx);
        bottomInfo.setOrientation(LinearLayout.VERTICAL);
        bottomInfo.setPadding(Math.round(18 * d), Math.round(12 * d), Math.round(18 * d), Math.round(16 * d));

        TextView nameTv = new TextView(ctx);
        nameTv.setTextColor(Color.WHITE);
        nameTv.setTextSize(22f);
        nameTv.setSingleLine(true);
        nameTv.setEllipsize(TextUtils.TruncateAt.END);
        nameTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        bottomInfo.addView(nameTv);

        TextView collapseHint = new TextView(ctx);
        collapseHint.setText("Свайп вверх или тап — свернуть");
        collapseHint.setTextColor(0xCCFFFFFF);
        collapseHint.setTextSize(12f);
        collapseHint.setPadding(0, Math.round(2 * d), 0, 0);
        bottomInfo.addView(collapseHint);

        stage.addView(bottomInfo, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.BOTTOM));

        h.stage = stage;
        h.heroImage = heroIv;
        h.nameOverlay = nameTv;
        h.expanded = false;

        h.expandSpring = new HerMotion.Spring(0f).configure(420f, 0.76f).setPrecision(0.002f)
                .setListener(new HerMotion.SpringUpdateListener() {
                    @Override
                    public void onSpringUpdate(float prog, float vel) {
                        float k = Math.max(0f, Math.min(1.06f, prog));
                        if (k <= 0.01f || !h.hasValidPhoto) {
                            if (h.stage.getVisibility() != View.GONE) {
                                h.stage.setVisibility(View.GONE);
                            }
                            h.stage.setAlpha(0f);
                            ensureCircleAvatarVisible(rootView);
                            return;
                        }
                        if (h.stage.getVisibility() != View.VISIBLE) {
                            h.stage.setVisibility(View.VISIBLE);
                            h.stage.bringToFront();
                        }
                        int curH = Math.max(1, Math.round(h.maxHeightPx * Math.min(1f, k)));
                        ViewGroup.LayoutParams lp = h.stage.getLayoutParams();
                        if (lp != null && lp.height != curH) {
                            lp.height = curH;
                            h.stage.setLayoutParams(lp);
                        }
                        h.stage.setAlpha(Math.min(1f, k * 1.35f));
                        float imgScale = 1.07f - 0.07f * Math.min(1f, k);
                        h.heroImage.setScaleX(imgScale);
                        h.heroImage.setScaleY(imgScale);
                        // NEVER hide or zero-alpha MAX's native circular avatar (0x7f0909a0)!
                        ensureCircleAvatarVisible(rootView);
                    }
                });

        stage.setTag(TAG_HERO_CTRL, h);
        ViewGroup.LayoutParams slp = new ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0);
        rootView.addView(stage, slp);

        // Collapse smoothly on vertical swipe up or tap on expanded stage
        final int touchSlop = ViewConfiguration.get(ctx).getScaledTouchSlop();
        stage.setOnTouchListener(new View.OnTouchListener() {
            float downY;
            boolean dragging;
            @Override
            public boolean onTouch(View v, MotionEvent ev) {
                int act = ev.getActionMasked();
                if (act == MotionEvent.ACTION_DOWN) {
                    downY = ev.getRawY();
                    dragging = false;
                    return true;
                } else if (act == MotionEvent.ACTION_MOVE) {
                    float dy = ev.getRawY() - downY;
                    if (Math.abs(dy) > touchSlop) {
                        dragging = true;
                        if (v.getParent() != null) v.getParent().requestDisallowInterceptTouchEvent(true);
                        float frac = Math.max(0f, Math.min(1f, 1f + dy / Math.max(1f, h.maxHeightPx * 0.72f)));
                        h.expandSpring.snapTo(frac);
                    }
                    return true;
                } else if (act == MotionEvent.ACTION_UP || act == MotionEvent.ACTION_CANCEL) {
                    float dy = ev.getRawY() - downY;
                    if (!dragging || dy < -touchSlop * 1.3f || h.expandSpring.getValue() < 0.68f) {
                        HerMotion.hapticTick(v);
                        h.expanded = false;
                        h.expandSpring.configure(440f, 0.78f).animateTo(0f);
                    } else {
                        h.expanded = true;
                        h.expandSpring.configure(430f, 0.74f).animateTo(1f);
                    }
                    return true;
                }
                return false;
            }
        });

        // Attach intentional pull-down-from-top gesture without interfering with normal scrolling or clicks
        bindHeaderExpandGesture(rootView, appBar, h, touchSlop);
        updateHeroTitleAndPhoto(profileScreen, rootView, null);
    }

    private static void bindHeaderExpandGesture(final ViewGroup rootView, final ViewGroup appBar,
                                                final HeroStageHolder h, final int touchSlop) {
        appBar.post(new Runnable() {
            @Override
            public void run() {
                ensureCircleAvatarVisible(rootView);
                final View scrollHost = findNestedScrollView(rootView);
                if (scrollHost == null) return;

                // Only trigger Telegram-style hero expansion on intentional downward over-pull
                // when BOTH NestedScrollView is at top (scrollY == 0) AND AppBarLayout is fully expanded (top >= 0)
                // AND a real non-empty photo bitmap is actually loaded!
                scrollHost.setOnTouchListener(new View.OnTouchListener() {
                    float startY, startX;
                    boolean pullingFromTop;

                    @Override
                    public boolean onTouch(View v, MotionEvent ev) {
                        int a = ev.getActionMasked();
                        if (a == MotionEvent.ACTION_DOWN) {
                            startY = ev.getRawY();
                            startX = ev.getRawX();
                            pullingFromTop = false;
                            return false;
                        } else if (a == MotionEvent.ACTION_MOVE) {
                            float dy = ev.getRawY() - startY;
                            float dx = ev.getRawX() - startX;
                            if (h.expanded && dy < -touchSlop * 1.4f && Math.abs(dy) > Math.abs(dx) * 1.3f) {
                                h.expanded = false;
                                h.expandSpring.configure(430f, 0.78f).animateTo(0f);
                                return false;
                            }
                            boolean atVeryTop = (v.getScrollY() <= 0) && (appBar.getTop() >= 0);
                            if (!h.expanded && h.hasValidPhoto && atVeryTop
                                    && dy > touchSlop * 2.2f && dy > Math.abs(dx) * 1.5f) {
                                if (!pullingFromTop) {
                                    pullingFromTop = true;
                                    HerMotion.hapticTick(v);
                                }
                                float frac = Math.max(0.06f, Math.min(1f, (dy - touchSlop * 1.8f) / (h.maxHeightPx * 0.55f)));
                                h.expandSpring.snapTo(frac);
                                return true;
                            }
                        } else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
                            if (pullingFromTop) {
                                pullingFromTop = false;
                                if (h.expandSpring.getValue() > 0.28f) {
                                    h.expanded = true;
                                    h.expandSpring.configure(390f, 0.72f).animateTo(1f);
                                } else {
                                    h.expanded = false;
                                    h.expandSpring.configure(440f, 0.78f).animateTo(0f);
                                }
                                return true;
                            }
                        }
                        return false;
                    }
                });
            }
        });
    }

    private static View findNestedScrollView(ViewGroup root) {
        if (root == null) return null;
        for (int i = 0, n = root.getChildCount(); i < n; i++) {
            View c = root.getChildAt(i);
            if (c == null) continue;
            Class<?> cl = c.getClass();
            while (cl != null && cl != Object.class) {
                if (cl.getName().endsWith("NestedScrollView")) return c;
                cl = cl.getSuperclass();
            }
            if (c instanceof ViewGroup) {
                View hit = findNestedScrollView((ViewGroup) c);
                if (hit != null) return hit;
            }
        }
        return null;
    }

    private static boolean hasVisiblePixels(Bitmap bmp) {
        if (bmp == null || bmp.isRecycled() || bmp.getWidth() < 4 || bmp.getHeight() < 4) return false;
        int w = bmp.getWidth();
        int h = bmp.getHeight();
        int[][] pts = new int[][]{
                {w / 2, h / 2}, {w / 3, h / 3}, {2 * w / 3, h / 3},
                {w / 3, 2 * h / 3}, {2 * w / 3, 2 * h / 3}
        };
        for (int[] p : pts) {
            if (Color.alpha(bmp.getPixel(p[0], p[1])) > 20) return true;
        }
        return false;
    }

    private static void updateHeroTitleAndPhoto(Object profileScreen, ViewGroup rootView, CharSequence optTitle) {
        ensureCircleAvatarVisible(rootView);
        View stageView = rootView.findViewById(ID_TG_HERO_STAGE);
        if (stageView == null || !(stageView.getTag(TAG_HERO_CTRL) instanceof HeroStageHolder)) return;
        final HeroStageHolder h = (HeroStageHolder) stageView.getTag(TAG_HERO_CTRL);

        if (optTitle != null && optTitle.length() > 0) {
            h.nameOverlay.setText(optTitle);
        }

        final String url = HerCoreV3.extractProfileAvatarUrl(profileScreen);
        if (url != null && !url.isEmpty() && !url.equals(h.loadedUrl)) {
            h.loadedUrl = url;
            Bitmap cached = AVATAR_BMP_CACHE.get(url);
            if (cached != null && !cached.isRecycled()) {
                h.heroImage.setImageBitmap(cached);
                h.hasValidPhoto = true;
                return;
            }
            IMG_POOL.execute(new Runnable() {
                @Override
                public void run() {
                    final Bitmap bmp = downloadAvatarBitmap(url);
                    if (bmp != null && !bmp.isRecycled()) {
                        if (AVATAR_BMP_CACHE.size() > 28) AVATAR_BMP_CACHE.clear();
                        AVATAR_BMP_CACHE.put(url, bmp);
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                h.heroImage.setImageBitmap(bmp);
                                h.hasValidPhoto = true;
                            }
                        });
                    }
                }
            });
        } else if (!h.hasValidPhoto) {
            // Safe validated snapshot only if URL wasn't available yet and view actually has non-blank pixels
            View circleAvatar = rootView.findViewById(ID_MAX_AVATAR_VIEW);
            if (circleAvatar != null && circleAvatar.getWidth() > 16 && circleAvatar.getHeight() > 16) {
                try {
                    Bitmap snap = Bitmap.createBitmap(circleAvatar.getWidth(), circleAvatar.getHeight(), Bitmap.Config.ARGB_8888);
                    Canvas c = new Canvas(snap);
                    circleAvatar.draw(c);
                    if (hasVisiblePixels(snap)) {
                        h.heroImage.setImageBitmap(snap);
                        h.hasValidPhoto = true;
                    } else {
                        snap.recycle();
                    }
                } catch (Throwable ignored) {}
            }
        }
    }

    private static Bitmap downloadAvatarBitmap(String urlStr) {
        HttpURLConnection conn = null;
        try {
            conn = (HttpURLConnection) new URL(urlStr).openConnection();
            conn.setConnectTimeout(6000);
            conn.setReadTimeout(9000);
            conn.setInstanceFollowRedirects(true);
            if (conn.getResponseCode() >= 200 && conn.getResponseCode() < 300) {
                try (InputStream is = conn.getInputStream()) {
                    return BitmapFactory.decodeStream(is);
                }
            }
        } catch (Throwable ignored) {
        } finally {
            if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
        }
        return null;
    }

    private static ViewGroup findAppBarLayout(ViewGroup root) {
        if (root == null) return null;
        for (int i = 0, n = root.getChildCount(); i < n; i++) {
            View c = root.getChildAt(i);
            if (c instanceof ViewGroup) {
                String nm = c.getClass().getSimpleName();
                if ("ns".equals(nm) || c.getClass().getName().contains("AppBarLayout")) {
                    return (ViewGroup) c;
                }
                if (i == 0 && c instanceof LinearLayout && ((LinearLayout) c).getChildCount() > 0) {
                    return (ViewGroup) c;
                }
            }
        }
        return null;
    }

    private static View findScreenRoot(View v) {
        View cur = v;
        while (cur != null && cur.getParent() instanceof View) {
            View p = (View) cur.getParent();
            if (p.findViewById(ID_MAX_AVATAR_VIEW) != null) {
                // Keep climbing to CoordinatorLayout containing AppBarLayout
                if (p instanceof ViewGroup && findAppBarLayout((ViewGroup) p) != null) {
                    return p;
                }
            }
            cur = p;
        }
        return null;
    }
}
