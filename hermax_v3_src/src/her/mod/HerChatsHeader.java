package her.mod;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

/**
 * HerMax 2.5 Expressive Chat Filter Chips & Hidden Vault Gateway:
 * - Attaches spring-animated filter strip (Все, Непрочитанные, Личные, Группы, Огоньки) above ChatsListWidget
 * - Filters List<qh3> seamlessly (hiding Vault chats across all folders + applying quick filter)
 * - Long-pressing "Все" opens Biometric / PIN Hidden Chats Vault
 */
public final class HerChatsHeader {
    private static final int ID_FILTER_BAR_HOST = 0x7f610098;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    public static final String FILTER_ALL = "all";
    public static final String FILTER_UNREAD = "unread";
    public static final String FILTER_DM = "dm";
    public static final String FILTER_GROUPS = "groups";
    public static final String FILTER_STREAKS = "streaks";

    private static volatile String activeFilter = FILTER_ALL;
    private static volatile WeakReference<Object> activeMainWidgetRef = null;
    private static volatile List<Object> lastMainRawList = null;
    private static volatile WeakReference<TextView> unreadChipRef = null;
    private static volatile int lastUnreadChatsCount = 0;
    private static volatile WeakReference<TextView> streakChipRef = null;
    private static volatile int lastStreakChatsCount = 0;

    private HerChatsHeader() {}

    /** Hooked in ChatsListWidget.onCreateView right alongside ModStreaksV2.attachChatsWidgetBanner. */
    public static void attachToChatsWidget(final Object chatsWidget, final View rootView) {
        if (chatsWidget == null || !(rootView instanceof ViewGroup)) return;
        try {
            final Context ctx = rootView.getContext();
            if (ctx == null) return;
            HerPrivacy.ensureLoaded(ctx);
            StreakWidgetProvider.requestUpdate(ctx);

            String folderId = getWidgetFolderId(chatsWidget);
            boolean isMainAllFolder = (folderId == null || folderId.isEmpty() || "all.chat.folder".equals(folderId));
            if (isMainAllFolder) {
                activeMainWidgetRef = new WeakReference<>(chatsWidget);
            }
            if (!isMainAllFolder || !ModPrefs.getBool(ctx, "chat_filter_chips", true)) {
                return;
            }

            rootView.post(new Runnable() {
                @Override
                public void run() {
                    mountFilterStrip(chatsWidget, (ViewGroup) rootView);
                }
            });
        } catch (Throwable ignored) {}
    }

    private static void mountFilterStrip(final Object chatsWidget, final ViewGroup rootView) {
        try {
            final Context ctx = rootView.getContext();
            if (ctx == null) return;
            View old = rootView.findViewById(ID_FILTER_BAR_HOST);
            if (old != null) rootView.removeView(old);

            final HerTheme theme = HerTheme.resolve(ctx);
            final float d = ctx.getResources().getDisplayMetrics().density;
            int hairline = Math.max(2, Math.round(d));

            final LinearLayout outer = new LinearLayout(ctx);
            outer.setId(ID_FILTER_BAR_HOST);
            outer.setOrientation(LinearLayout.VERTICAL);
            outer.setPadding(Math.round(12 * d), Math.round(6 * d), Math.round(12 * d), Math.round(6 * d));

            HorizontalScrollView hsv = new HorizontalScrollView(ctx);
            hsv.setHorizontalScrollBarEnabled(false);
            hsv.setClipToPadding(false);

            final FrameLayout track = new FrameLayout(ctx);
            int trackPad = Math.round(3.5f * d);
            track.setPadding(trackPad, trackPad, trackPad, trackPad);
            track.setBackground(HerShapes.squircleCard(
                    ModPrefs.applyAlpha(theme.surfaceElevated, theme.isDark ? 228 : 242),
                    theme.strokeSubtle, hairline, 999f * d));

            final View indicatorPill = new View(ctx);
            indicatorPill.setBackground(HerShapes.squircleCard(theme.primaryAccent, 0, 0, 999f * d));
            track.addView(indicatorPill, new FrameLayout.LayoutParams(Math.round(58 * d), Math.round(30 * d)));

            final LinearLayout chipsRow = new LinearLayout(ctx);
            chipsRow.setOrientation(LinearLayout.HORIZONTAL);
            chipsRow.setGravity(Gravity.CENTER_VERTICAL);

            final String[][] defs = new String[][]{
                    {FILTER_ALL, "Все"},
                    {FILTER_UNREAD, lastUnreadChatsCount > 0 ? ("Непрочитанные · " + lastUnreadChatsCount) : "Непрочитанные"},
                    {FILTER_DM, "Личные"},
                    {FILTER_GROUPS, "Группы"},
                    {FILTER_STREAKS, lastStreakChatsCount > 0 ? ("Огоньки · " + lastStreakChatsCount) : "Огоньки"}
            };

            final TextView[] chipViews = new TextView[defs.length];
            for (int i = 0; i < defs.length; i++) {
                final int idx = i;
                final String key = defs[i][0];
                boolean sel = key.equals(activeFilter);

                final TextView tv = new TextView(ctx);
                tv.setText(defs[i][1]);
                tv.setTextSize(12.5f);
                tv.setSingleLine(true);
                tv.setGravity(Gravity.CENTER);
                tv.setPadding(Math.round(13 * d), Math.round(6 * d), Math.round(13 * d), Math.round(6 * d));
                tv.setTypeface(Typeface.create("sans-serif-medium", sel ? Typeface.BOLD : Typeface.NORMAL));
                tv.setTextColor(sel ? theme.onPrimaryAccent : theme.textSecondary);
                chipViews[i] = tv;
                if (FILTER_UNREAD.equals(key)) {
                    unreadChipRef = new WeakReference<>(tv);
                } else if (FILTER_STREAKS.equals(key)) {
                    streakChipRef = new WeakReference<>(tv);
                }

                tv.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        if (key.equals(activeFilter)) return;
                        HerMotion.hapticTick(v);
                        activeFilter = key;
                        for (int j = 0; j < chipViews.length; j++) {
                            boolean s = defs[j][0].equals(activeFilter);
                            chipViews[j].setTextColor(s ? theme.onPrimaryAccent : theme.textSecondary);
                            chipViews[j].setTypeface(Typeface.create("sans-serif-medium", s ? Typeface.BOLD : Typeface.NORMAL));
                        }
                        HerMotion.animateIndicatorPill(indicatorPill, v.getLeft(), v.getWidth(), true);
                        requestRefreshActiveList();
                    }
                });

                if (FILTER_ALL.equals(key)) {
                    tv.setOnLongClickListener(new View.OnLongClickListener() {
                        @Override
                        public boolean onLongClick(View v) {
                            HerMotion.hapticConfirm(v);
                            Activity act = HerDialogs.findActivity(ctx);
                            if (act != null) {
                                HerPrivacy.unlockAndOpenVault(act, chatsWidget);
                            }
                            return true;
                        }
                    });
                } else if (FILTER_UNREAD.equals(key)) {
                    tv.setOnLongClickListener(new View.OnLongClickListener() {
                        @Override
                        public boolean onLongClick(View v) {
                            HerMotion.hapticConfirm(v);
                            Activity act = HerDialogs.findActivity(ctx);
                            if (act != null) {
                                showUnreadPeekSheet(act, chatsWidget, chipViews, defs, indicatorPill);
                            }
                            return true;
                        }
                    });
                }

                chipsRow.addView(tv, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, Math.round(30 * d)));
            }

            track.addView(chipsRow, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            hsv.addView(track);
            outer.addView(hsv, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            FrameLayout.LayoutParams hostLp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.TOP);
            rootView.addView(outer, hostLp);

            // Position indicator & offset RecyclerView top padding cleanly (also re-sync after ModStreaksV2 mounts!)
            final Runnable syncTopOffsets = new Runnable() {
                @Override
                public void run() {
                    if (!outer.isAttachedToWindow()) return;
                    for (int j = 0; j < defs.length; j++) {
                        if (defs[j][0].equals(activeFilter) && chipViews[j].getWidth() > 0) {
                            HerMotion.animateIndicatorPill(indicatorPill,
                                    chipViews[j].getLeft(), chipViews[j].getWidth(), false);
                            break;
                        }
                    }
                    View recycler = findRecyclerView(rootView);
                    if (recycler != null) {
                        int barH = outer.getHeight();
                        if (barH <= 0) barH = Math.round(48 * d);
                        View streakBanner = rootView.findViewById(0x7f610035);
                        if (streakBanner != null && streakBanner.getVisibility() == View.VISIBLE) {
                            ViewGroup.LayoutParams sblp = streakBanner.getLayoutParams();
                            if (sblp instanceof ViewGroup.MarginLayoutParams) {
                                ViewGroup.MarginLayoutParams sm = (ViewGroup.MarginLayoutParams) sblp;
                                if (sm.topMargin != barH) {
                                    sm.topMargin = barH;
                                    streakBanner.setLayoutParams(sm);
                                }
                            }
                            int sH = streakBanner.getHeight();
                            if (sH <= 0) sH = Math.round(54 * d);
                            barH += sH + Math.round(8 * d);
                        }
                        if (recycler.getPaddingTop() != barH) {
                            recycler.setPadding(recycler.getPaddingLeft(), barH,
                                    recycler.getPaddingRight(), recycler.getPaddingBottom());
                            if (recycler instanceof ViewGroup) {
                                ((ViewGroup) recycler).setClipToPadding(false);
                            }
                        }
                    }
                }
            };
            outer.post(syncTopOffsets);
            outer.postDelayed(syncTopOffsets, 180L);
            outer.postDelayed(syncTopOffsets, 550L);
        } catch (Throwable ignored) {}
    }

    /** Hooked into wv3.w(Object) right before List<qh3> is submitted to ChatsListWidget's adapter. */
    @SuppressWarnings("unchecked")
    public static List<?> filterChatList(Object chatsWidget, List<?> rawList) {
        if (rawList == null) return null;
        try {
            Context ctx = ModPrefs.ctx(null);
            if (ctx == null) return rawList;
            HerPrivacy.ensureLoaded(ctx);

            String folderId = getWidgetFolderId(chatsWidget);
            boolean isMain = (folderId == null || folderId.isEmpty() || "all.chat.folder".equals(folderId));
            if (isMain) {
                activeMainWidgetRef = new WeakReference<>(chatsWidget);
                lastMainRawList = new ArrayList<Object>(rawList);
            }

            String filter = isMain && ModPrefs.getBool(ctx, "chat_filter_chips", true) ? activeFilter : FILTER_ALL;
            int unreadCount = 0;
            int streakCount = 0;
            List<Object> out = new ArrayList<>(rawList.size());

            for (int i = 0, n = rawList.size(); i < n; i++) {
                Object qh3 = rawList.get(i);
                if (qh3 == null) continue;
                HerPrivacy.updateChatSummaryFromQh3(ctx, qh3);
                long cid = HerCoreV3.getQh3ChatId(qh3);

                // Always hide Vault chats across every folder!
                if (HerPrivacy.isChatHidden(ctx, cid)) {
                    continue;
                }

                int unread = HerCoreV3.getQh3Unread(qh3);
                if (unread > 0) unreadCount++;
                long peerId = HerCoreV3.getQh3PeerId(qh3);
                boolean isDm = peerId > 0L;
                boolean hasStreak = isDm && ModStreaks.getActiveStreak(ctx, cid, true) > 0;
                if (hasStreak) streakCount++;

                if (!FILTER_ALL.equals(filter)) {
                    if (FILTER_UNREAD.equals(filter) && unread <= 0) continue;
                    if (FILTER_DM.equals(filter) && !isDm) continue;
                    if (FILTER_GROUPS.equals(filter) && isDm) continue;
                    if (FILTER_STREAKS.equals(filter) && !hasStreak) continue;
                }
                out.add(qh3);
            }

            if (isMain && (unreadCount != lastUnreadChatsCount || streakCount != lastStreakChatsCount)) {
                lastUnreadChatsCount = unreadCount;
                lastStreakChatsCount = streakCount;
                final int uc = unreadCount;
                final int sc = streakCount;
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        TextView tv = unreadChipRef != null ? unreadChipRef.get() : null;
                        if (tv != null) {
                            tv.setText(uc > 0 ? ("Непрочитанные · " + uc) : "Непрочитанные");
                        }
                        TextView stv = streakChipRef != null ? streakChipRef.get() : null;
                        if (stv != null) {
                            stv.setText(sc > 0 ? ("Огоньки · " + sc) : "Огоньки");
                        }
                    }
                });
            }
            return out;
        } catch (Throwable t) {
            return rawList;
        }
    }

    public static void requestRefreshActiveList() {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    Object widget = activeMainWidgetRef != null ? activeMainWidgetRef.get() : null;
                    List<Object> raw = lastMainRawList;
                    if (widget == null || raw == null) return;
                    List<?> filtered = filterChatList(widget, raw);
                    Field fAdapter = widget.getClass().getField("u");
                    Object adapter = fAdapter.get(widget);
                    if (adapter != null) {
                        Method mSubmit = adapter.getClass().getMethod("I", List.class);
                        mSubmit.invoke(adapter, filtered);
                    }
                } catch (Throwable ignored) {}
            }
        });
    }

    public static void openChatById(Activity act, Object optChatsWidget, long chatId) {
        if (chatId == 0L) return;
        try {
            Object widget = optChatsWidget != null ? optChatsWidget
                    : (activeMainWidgetRef != null ? activeMainWidgetRef.get() : null);
            if (widget != null) {
                Method mOpen = widget.getClass().getMethod("x1", long.class);
                mOpen.invoke(widget, chatId);
            }
        } catch (Throwable ignored) {}
    }

    private static void showUnreadPeekSheet(
            final Activity act,
            final Object chatsWidget,
            final TextView[] chipViews,
            final String[][] defs,
            final View indicatorPill) {
        List<Object> raw = lastMainRawList;
        if (raw == null || raw.isEmpty()) {
            Toast.makeText(act, "Список чатов ещё загружается", Toast.LENGTH_SHORT).show();
            return;
        }
        final HerTheme theme = HerTheme.resolve(act);
        float d = act.getResources().getDisplayMetrics().density;
        int hairline = Math.max(2, Math.round(1f * d));

        List<Object> unreadList = new ArrayList<>();
        int totalMsgs = 0;
        for (int i = 0, n = raw.size(); i < n; i++) {
            Object qh3 = raw.get(i);
            if (qh3 == null) continue;
            long cid = HerCoreV3.getQh3ChatId(qh3);
            if (HerPrivacy.isChatHidden(act, cid)) continue;
            int u = HerCoreV3.getQh3Unread(qh3);
            if (u > 0) {
                unreadList.add(qh3);
                totalMsgs += u;
            }
        }

        if (unreadList.isEmpty()) {
            Toast.makeText(act, "Все открытые чаты прочитаны", Toast.LENGTH_SHORT).show();
            return;
        }

        final Dialog[] dlgRef = new Dialog[1];
        ScrollView sv = new ScrollView(act);
        sv.setVerticalScrollBarEnabled(false);
        int maxH = Math.min(Math.round(act.getResources().getDisplayMetrics().heightPixels * 0.52f), Math.round(420 * d));
        sv.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, maxH));

        LinearLayout listCol = new LinearLayout(act);
        listCol.setOrientation(LinearLayout.VERTICAL);

        for (int i = 0, n = unreadList.size(); i < n; i++) {
            Object qh3 = unreadList.get(i);
            final long cid = HerCoreV3.getQh3ChatId(qh3);
            int unread = HerCoreV3.getQh3Unread(qh3);
            String rawTitle = HerCoreV3.getQh3Title(qh3);
            final String title = (rawTitle == null || rawTitle.trim().isEmpty()) ? ("Чат #" + cid) : rawTitle.trim();
            String rawSub = HerCoreV3.getQh3Subtitle(qh3);
            final String preview = (rawSub == null || rawSub.trim().isEmpty()) ? "Новое сообщение" : rawSub.trim();

            LinearLayout card = new LinearLayout(act);
            card.setOrientation(LinearLayout.VERTICAL);
            card.setPadding(Math.round(13 * d), Math.round(11 * d), Math.round(13 * d), Math.round(11 * d));
            card.setBackground(HerShapes.rippleSquircle(theme.surfaceElevated, theme.primaryContainer, theme.strokeSubtle, hairline, 18 * d));

            LinearLayout top = new LinearLayout(act);
            top.setOrientation(LinearLayout.HORIZONTAL);
            top.setGravity(Gravity.CENTER_VERTICAL);

            TextView tTv = new TextView(act);
            tTv.setText(title);
            tTv.setTextColor(theme.textPrimary);
            tTv.setTextSize(14f);
            tTv.setSingleLine(true);
            tTv.setEllipsize(TextUtils.TruncateAt.END);
            tTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            top.addView(tTv, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            TextView badge = new TextView(act);
            badge.setText(String.valueOf(unread));
            badge.setTextColor(theme.onPrimaryAccent);
            badge.setTextSize(11f);
            badge.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            badge.setPadding(Math.round(7 * d), Math.round(2 * d), Math.round(7 * d), Math.round(2 * d));
            badge.setBackground(HerShapes.squircleCard(theme.primaryAccent, 0, 0, 999f * d));
            LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            blp.leftMargin = Math.round(8 * d);
            top.addView(badge, blp);

            FrameLayout copyBtn = new FrameLayout(act);
            int cSz = Math.round(28 * d);
            copyBtn.setBackground(HerShapes.rippleSquircle(theme.surfaceCard, theme.primaryContainer, theme.strokeSubtle, hairline, 9 * d));
            ImageView copyIco = new ImageView(act);
            copyIco.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_COPY, theme.primaryAccent));
            copyBtn.addView(copyIco, new FrameLayout.LayoutParams(Math.round(14 * d), Math.round(14 * d), Gravity.CENTER));
            HerMotion.touch(copyBtn);
            copyBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HerMotion.hapticTick(v);
                    ModCore.copyToClipboard(act, "Непрочитанное", title + ": " + preview, "Текст скопирован без прочтения");
                }
            });
            LinearLayout.LayoutParams cblp = new LinearLayout.LayoutParams(cSz, cSz);
            cblp.leftMargin = Math.round(6 * d);
            top.addView(copyBtn, cblp);

            card.addView(top);

            TextView pTv = new TextView(act);
            pTv.setText(preview);
            pTv.setTextColor(theme.textSecondary);
            pTv.setTextSize(12.5f);
            pTv.setMaxLines(2);
            pTv.setEllipsize(TextUtils.TruncateAt.END);
            pTv.setPadding(0, Math.round(4 * d), 0, 0);
            card.addView(pTv);

            HerMotion.touch(card);
            card.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HerMotion.hapticTick(v);
                    if (dlgRef[0] != null) dlgRef[0].dismiss();
                    openChatById(act, chatsWidget, cid);
                }
            });

            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            if (i < n - 1) clp.bottomMargin = Math.round(7 * d);
            listCol.addView(card, clp);
        }
        sv.addView(listCol);

        dlgRef[0] = HerSheet.showBottomSheet(
                act, theme,
                "Обзор непрочитанных",
                unreadList.size() + " чатов · " + totalMsgs + " сообщ. (без галочек прочтения)",
                sv,
                "Открыть фильтр", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        activeFilter = FILTER_UNREAD;
                        for (int j = 0; j < chipViews.length; j++) {
                            boolean s = defs[j][0].equals(activeFilter);
                            chipViews[j].setTextColor(s ? theme.onPrimaryAccent : theme.textSecondary);
                            chipViews[j].setTypeface(Typeface.create("sans-serif-medium", s ? Typeface.BOLD : Typeface.NORMAL));
                        }
                        if (chipViews.length > 1) {
                            HerMotion.animateIndicatorPill(indicatorPill, chipViews[1].getLeft(), chipViews[1].getWidth(), true);
                        }
                        requestRefreshActiveList();
                    }
                },
                "Закрыть", null);
    }

    private static String getWidgetFolderId(Object widget) {
        if (widget == null) return "";
        try {
            Field fE = widget.getClass().getField("e");
            Object v = fE.get(widget);
            return v instanceof String ? (String) v : "";
        } catch (Throwable t) {
            return "";
        }
    }

    private static View findRecyclerView(ViewGroup vg) {
        for (int i = 0, n = vg.getChildCount(); i < n; i++) {
            View c = vg.getChildAt(i);
            if (c != null) {
                Class<?> cl = c.getClass();
                while (cl != null && cl != Object.class) {
                    if (cl.getName().contains("Recycler")) return c;
                    cl = cl.getSuperclass();
                }
            }
        }
        return null;
    }
}
