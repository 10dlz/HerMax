package her.mod;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.text.Layout;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.VideoView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * HerMax 2.5 Anti-Delete Pro:
 * 1) Inline semi-transparent ghost-deleted bubbles right inside MAX chats ("удалено" pill + 0.54 alpha)
 * 2) Full multi-version chronological Edit History timeline
 * 3) Deleted Media Vault (photos, voice messages, round video circles) with quota management
 */
public final class HerAyuPro {
    public static final String MARK_DELETED = "\u2063\u200d";
    public static final String MARK_EDITED = "\u2063\u200e";

    public static final int MEDIA_NONE = 0;
    public static final int MEDIA_PHOTO = 1;
    public static final int MEDIA_VOICE = 2;
    public static final int MEDIA_VIDEO = 3;
    public static final int MEDIA_ROUND = 4;

    private static final int TAG_BUBBLE_STATE = 0x7f610091;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService VAULT_POOL = Executors.newFixedThreadPool(2);

    private static final ConcurrentHashMap<String, List<EditRevision>> EDIT_HISTORY = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, MediaVaultItem> MEDIA_VAULT = new ConcurrentHashMap<>();
    private static final Set<String> LIVE_DELETED_SNIPPETS = Collections.newSetFromMap(new ConcurrentHashMap<String, Boolean>());

    private static volatile boolean loaded = false;
    private static volatile MediaPlayer activeVoicePlayer = null;

    // Cached reflection handles for zero-lag inspection
    private static volatile Field fLpcB;
    private static volatile Method mLs86D;
    private static volatile Field fK5bLocal, fK5bServer, fK5bChat, fK5bSender, fK5bTime, fK5bText, fK5bAttaches;

    public static final class EditRevision {
        public final long timeMs;
        public final String text;

        public EditRevision(long timeMs, String text) {
            this.timeMs = timeMs;
            this.text = text == null ? "" : text;
        }
    }

    public static final class MediaVaultItem {
        public final String key;
        public final long chatId;
        public final long localId;
        public final long serverId;
        public final long timeMs;
        public final int mediaType; // 1=photo, 2=voice, 3=video, 4=round
        public String localFilePath;
        public final String sourceUrl;
        public final long durationMs;

        public MediaVaultItem(String key, long chatId, long localId, long serverId, long timeMs,
                              int mediaType, String localFilePath, String sourceUrl, long durationMs) {
            this.key = key;
            this.chatId = chatId;
            this.localId = localId;
            this.serverId = serverId;
            this.timeMs = timeMs;
            this.mediaType = mediaType;
            this.localFilePath = localFilePath == null ? "" : localFilePath;
            this.sourceUrl = sourceUrl == null ? "" : sourceUrl;
            this.durationMs = durationMs;
        }

        public String mediaLabelRu() {
            switch (mediaType) {
                case MEDIA_PHOTO: return "Фотография";
                case MEDIA_VOICE: return "Голосовое сообщение";
                case MEDIA_ROUND: return "Видеокружок";
                case MEDIA_VIDEO: return "Видеозапись";
                default: return "Вложение";
            }
        }
    }

    private static final class BubbleCellCache {
        int lastTextHash;
        boolean deleted;
        boolean newlyLiveDeleted;
        boolean edited;
        final Paint pillFill = new Paint(Paint.ANTI_ALIAS_FLAG);
        final Paint pillStroke = new Paint(Paint.ANTI_ALIAS_FLAG);
        final Paint pillText = new Paint(Paint.ANTI_ALIAS_FLAG);
        final RectF pillRect = new RectF();

        BubbleCellCache() {
            pillFill.setStyle(Paint.Style.FILL);
            pillStroke.setStyle(Paint.Style.STROKE);
            pillText.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        }
    }

    private HerAyuPro() {}

    private static File editsFile(Context ctx) {
        return new File(ctx.getFilesDir(), "hermax_ayu_edits_v2.json");
    }

    private static File vaultMetaFile(Context ctx) {
        return new File(ctx.getFilesDir(), "hermax_ayu_vault_v2.json");
    }

    public static File vaultDir(Context ctx) {
        File dir = new File(ctx.getFilesDir(), "hermax_ayu_vault");
        if (!dir.exists()) dir.mkdirs();
        return dir;
    }

    public static void ensureLoaded(Context ctx) {
        if (loaded) return;
        ctx = ModPrefs.ctx(ctx);
        if (ctx == null) return;
        synchronized (HerAyuPro.class) {
            if (loaded) return;
            loadEditsLocked(ctx);
            loadVaultMetaLocked(ctx);
            loaded = true;
        }
    }

    private static String msgKey(long chatId, long serverId, long localId) {
        if (serverId != 0L) return "s:" + chatId + ":" + serverId;
        return "l:" + chatId + ":" + localId;
    }

    private static String fallbackKey(long serverId, long localId) {
        if (serverId != 0L) return "gs:" + serverId;
        return "gl:" + localId;
    }

    // =========================================================================
    // 1. INLINE GHOST-DELETED BUBBLES & DECORATION
    // =========================================================================

    /** Replaces ModAyu's "[Удалено] " prefix with invisible marker so postDrawChatCell renders ghost alpha + crisp "удалено" pill. */
    public static String formatDecoratedMessage(Object k5b, String baseDecorated) {
        if (baseDecorated == null) return null;
        try {
            boolean wasDel = baseDecorated.startsWith("[Удалено] ") || baseDecorated.startsWith("[Удалено]");
            String out = baseDecorated;
            if (wasDel) {
                if (out.startsWith("[Удалено] ")) out = out.substring("[Удалено] ".length());
                else if (out.startsWith("[Удалено]")) out = out.substring("[Удалено]".length());
                if (!out.contains(MARK_DELETED)) {
                    out = out + MARK_DELETED;
                }
            }
            if (out.contains("\nБыло: ")) {
                out = out.replace("\nБыло: ", MARK_EDITED + "\n✎ было: ");
            }
            return out;
        } catch (Throwable t) {
            return baseDecorated;
        }
    }

    /** Called from ModCore.v2(0xe, view, canvas) on every chat message cell draw (Llpc;). */
    public static void postDrawChatCell(View cellView, Canvas canvas) {
        if (cellView == null || canvas == null) return;
        try {
            if (!"lpc".equals(cellView.getClass().getSimpleName())) return;
            Context ctx = cellView.getContext();
            if (ctx == null || !ModPrefs.getBool(ctx, "ayu_ghost_bubbles", true)) {
                resetBubbleAlphaIfNeeded(cellView);
                return;
            }

            CharSequence cs = extractLpcText(cellView);
            int hash = cs != null ? (cs.hashCode() * 31 + cs.length()) : 0;

            BubbleCellCache state = (BubbleCellCache) cellView.getTag(TAG_BUBBLE_STATE);
            if (state == null) {
                state = new BubbleCellCache();
                cellView.setTag(TAG_BUBBLE_STATE, state);
            }

            if (state.lastTextHash != hash) {
                state.lastTextHash = hash;
                String s = cs != null ? cs.toString() : "";
                boolean hasMarker = s.indexOf(MARK_DELETED) >= 0 || s.startsWith("[Удалено]");
                boolean liveMatch = false;
                if (!hasMarker && !s.isEmpty() && !LIVE_DELETED_SNIPPETS.isEmpty()) {
                    String clean = stripModMarkers(s);
                    if (!clean.isEmpty() && LIVE_DELETED_SNIPPETS.contains(clean)) {
                        liveMatch = true;
                    }
                }
                state.deleted = hasMarker || liveMatch;
                state.newlyLiveDeleted = liveMatch && !hasMarker;
                state.edited = s.indexOf(MARK_EDITED) >= 0 || s.contains("✎ было:");
            }

            if (state.deleted) {
                applyBubbleAlpha(cellView, 0.54f);
                drawGhostDeletedPill(ctx, cellView, canvas, state);
            } else {
                resetBubbleAlphaIfNeeded(cellView);
            }
        } catch (Throwable ignored) {}
    }

    private static void applyBubbleAlpha(View lpcView, float targetAlpha) {
        View target = resolveBubbleWrapper(lpcView);
        if (Math.abs(target.getAlpha() - targetAlpha) > 0.02f) {
            target.setAlpha(targetAlpha);
        }
    }

    private static void resetBubbleAlphaIfNeeded(View lpcView) {
        View target = resolveBubbleWrapper(lpcView);
        if (target.getAlpha() > 0.50f && target.getAlpha() < 0.58f) {
            target.setAlpha(1.0f);
        }
    }

    private static View resolveBubbleWrapper(View lpcView) {
        if (lpcView.getParent() instanceof ViewGroup) {
            View p = (View) lpcView.getParent();
            if (isRecyclerInstance(p.getParent()) || p.getClass().getSimpleName().length() <= 5) {
                return p;
            }
        }
        return lpcView;
    }

    private static boolean isRecyclerInstance(Object obj) {
        if (obj == null) return false;
        Class<?> c = obj.getClass();
        while (c != null && c != Object.class) {
            if (c.getName().endsWith("RecyclerView")) return true;
            c = c.getSuperclass();
        }
        return false;
    }

    private static void drawGhostDeletedPill(Context ctx, View cellView, Canvas canvas, BubbleCellCache state) {
        float d = ctx.getResources().getDisplayMetrics().density;
        HerTheme theme = HerTheme.resolve(ctx);
        String label = "удалено";
        state.pillText.setTextSize(9.5f * d);
        state.pillText.setColor(theme.isDark ? 0xFFF0E6FF : 0xFF33264F);
        float tw = state.pillText.measureText(label);
        float padH = 6f * d;
        float ph = 15.5f * d;
        float pw = tw + padH * 2f;
        float right = cellView.getWidth() - 3f * d;
        float top = Math.max(1.5f * d, cellView.getHeight() >= Math.round(28f * d) ? 2f * d : (cellView.getHeight() - ph) * 0.5f);
        if (right <= pw + 4f * d) return;
        state.pillRect.set(right - pw, top, right, top + ph);

        state.pillFill.setColor(theme.isDark ? 0xD8261E34 : 0xE6E9DDFF);
        canvas.drawRoundRect(state.pillRect, ph * 0.5f, ph * 0.5f, state.pillFill);

        state.pillStroke.setStrokeWidth(Math.max(1.1f, 0.85f * d));
        state.pillStroke.setColor(theme.strokeSubtle);
        canvas.drawRoundRect(state.pillRect, ph * 0.5f, ph * 0.5f, state.pillStroke);

        Paint.FontMetrics fm = state.pillText.getFontMetrics();
        float ty = state.pillRect.centerY() - (fm.ascent + fm.descent) * 0.5f;
        canvas.drawText(label, state.pillRect.left + padH, ty, state.pillText);
    }

    private static CharSequence extractLpcText(View lpcView) {
        try {
            if (fLpcB == null) {
                Field f = lpcView.getClass().getField("b");
                f.setAccessible(true);
                fLpcB = f;
            }
            Object ls86 = fLpcB.get(lpcView);
            if (ls86 == null) return null;
            if (mLs86D == null) {
                Method m = ls86.getClass().getMethod("d");
                m.setAccessible(true);
                mLs86D = m;
            }
            Object layoutObj = mLs86D.invoke(ls86);
            if (layoutObj instanceof Layout) {
                return ((Layout) layoutObj).getText();
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static String stripModMarkers(String s) {
        if (s == null) return "";
        int i = s.indexOf(MARK_DELETED);
        if (i >= 0) s = s.substring(0, i);
        int j = s.indexOf(MARK_EDITED);
        if (j >= 0) s = s.substring(0, j);
        return s.replace("\u200b", "").replace("\u200c", "").replace("\u2060", "").replace("\u2063", "").trim();
    }

    // =========================================================================
    // 2. LIVE DELETE HOOK + DELETED MEDIA VAULT
    // =========================================================================

    public static void onBeforeMessagesDeleted(final long chatId, final List<?> k5bList) {
        if (k5bList == null || k5bList.isEmpty()) return;
        try {
            final Context ctx = ModPrefs.ctx(null);
            if (ctx == null || !ModAyu.isAntiDelete(ctx)) return;
            ensureLoaded(ctx);

            boolean anyTextAdded = false;
            for (Object k5b : k5bList) {
                if (k5b == null) continue;
                initK5bReflection(k5b.getClass());
                long localId = getLong(fK5bLocal, k5b);
                long serverId = getLong(fK5bServer, k5b);
                long msgChat = getLong(fK5bChat, k5b);
                if (msgChat <= 0L) msgChat = chatId;
                long timeMs = getLong(fK5bTime, k5b);
                if (timeMs <= 0L) timeMs = System.currentTimeMillis();
                String rawText = getStr(fK5bText, k5b);
                String clean = stripModMarkers(rawText);
                if (!clean.isEmpty()) {
                    if (LIVE_DELETED_SNIPPETS.size() > 160) LIVE_DELETED_SNIPPETS.clear();
                    LIVE_DELETED_SNIPPETS.add(clean);
                    anyTextAdded = true;
                }
                if (ModPrefs.getBool(ctx, "ayu_save_media", true)) {
                    preserveMessageAttachments(ctx, k5b, msgChat, localId, serverId, timeMs);
                }
            }

            if (anyTextAdded) {
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        refreshVisibleChatCells();
                    }
                });
            }
        } catch (Throwable ignored) {}
    }

    private static void refreshVisibleChatCells() {
        try {
            Activity act = Cb.currentActivity();
            if (act == null || act.getWindow() == null) return;
            View decor = act.getWindow().getDecorView();
            invalidateLpcTree(decor);
        } catch (Throwable ignored) {}
    }

    private static void invalidateLpcTree(View v) {
        if (v == null) return;
        if ("lpc".equals(v.getClass().getSimpleName())) {
            BubbleCellCache st = (BubbleCellCache) v.getTag(TAG_BUBBLE_STATE);
            if (st != null) st.lastTextHash = 0;
            v.invalidate();
            return;
        }
        if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            for (int i = 0, n = vg.getChildCount(); i < n; i++) {
                invalidateLpcTree(vg.getChildAt(i));
            }
        }
    }

    private static void preserveMessageAttachments(final Context ctx, Object k5b,
                                                   final long chatId, final long localId,
                                                   final long serverId, final long timeMs) {
        try {
            if (fK5bAttaches == null) return;
            Object ds3 = fK5bAttaches.get(k5b);
            if (ds3 == null) return;
            Method mCount = ds3.getClass().getMethod("g");
            Method mGet = ds3.getClass().getMethod("e", int.class);
            int count = (Integer) mCount.invoke(ds3);
            if (count <= 0) return;

            for (int i = 0; i < count; i++) {
                Object g90 = mGet.invoke(ds3, i);
                if (g90 == null) continue;
                extractAndSaveSingleAttach(ctx, g90, chatId, localId, serverId, timeMs, i);
            }
        } catch (Throwable ignored) {}
    }

    private static void extractAndSaveSingleAttach(final Context ctx, Object g90,
                                                   long chatId, long localId, long serverId,
                                                   long timeMs, int idx) {
        try {
            Class<?> cls = g90.getClass();
            String localPath = optStrField(cls, g90, "t");
            if (localPath.isEmpty()) localPath = optStrField(cls, g90, "u");

            Object photo = optObjField(cls, g90, "b"); // q80
            Object video = optObjField(cls, g90, "d"); // f90
            Object audio = optObjField(cls, g90, "e"); // d80

            int mediaType = MEDIA_NONE;
            String remoteUrl = "";
            long durationMs = 0L;
            String ext = ".bin";

            if (photo != null) {
                mediaType = MEDIA_PHOTO;
                ext = ".jpg";
                remoteUrl = firstNonEmpty(
                        invokeNoArgStr(photo, "a"),
                        optStrField(photo.getClass(), photo, "a"),
                        optStrField(photo.getClass(), photo, "b"),
                        optStrField(photo.getClass(), photo, "h"));
            } else if (audio != null) {
                mediaType = MEDIA_VOICE;
                ext = ".ogg";
                durationMs = optLongField(audio.getClass(), audio, "c");
                remoteUrl = firstNonEmpty(
                        optStrField(audio.getClass(), audio, "e"),
                        optStrField(audio.getClass(), audio, "b"),
                        optStrField(audio.getClass(), audio, "f"));
            } else if (video != null) {
                boolean isRound = optBoolField(video.getClass(), video, "h")
                        || optIntField(video.getClass(), video, "b") == 1;
                mediaType = isRound ? MEDIA_ROUND : MEDIA_VIDEO;
                ext = ".mp4";
                durationMs = optLongField(video.getClass(), video, "c");
                remoteUrl = firstNonEmpty(
                        optStrField(video.getClass(), video, "i"),
                        optStrField(video.getClass(), video, "e"),
                        optStrField(video.getClass(), video, "j"),
                        optStrField(video.getClass(), video, "o"));
            }

            if (mediaType == MEDIA_NONE) return;
            final String key = msgKey(chatId, serverId, localId);
            final String fbKey = fallbackKey(serverId, localId);
            File vaultDir = vaultDir(ctx);
            final File dst = new File(vaultDir, "m_" + Math.abs(chatId) + "_" + Math.abs(serverId != 0L ? serverId : localId) + "_" + idx + ext);

            // Fast synchronous copy BEFORE MAX purges its cache file
            if (!localPath.isEmpty()) {
                File src = new File(localPath);
                if (!src.exists() && localPath.startsWith("file://")) {
                    src = new File(Uri.parse(localPath).getPath());
                }
                if (src.exists() && src.isFile() && src.length() > 0) {
                    copyFile(src, dst);
                }
            }

            final MediaVaultItem item = new MediaVaultItem(
                    key, chatId, localId, serverId, timeMs, mediaType,
                    dst.exists() ? dst.getAbsolutePath() : "", remoteUrl, durationMs);
            MEDIA_VAULT.put(key, item);
            MEDIA_VAULT.put(fbKey, item);
            saveVaultMetaAsync(ctx);

            if ((!dst.exists() || dst.length() == 0) && remoteUrl.startsWith("http")) {
                final String dlUrl = remoteUrl;
                VAULT_POOL.execute(new Runnable() {
                    @Override
                    public void run() {
                        if (downloadFile(dlUrl, dst)) {
                            item.localFilePath = dst.getAbsolutePath();
                            enforceVaultQuota(ctx);
                            saveVaultMetaLocked(ctx);
                        }
                    }
                });
            } else if (dst.exists()) {
                VAULT_POOL.execute(new Runnable() {
                    @Override
                    public void run() {
                        enforceVaultQuota(ctx);
                    }
                });
            }
        } catch (Throwable ignored) {}
    }

    public static MediaVaultItem findMediaForEntry(Context ctx, long chatId, long localId, long serverId) {
        ensureLoaded(ctx);
        MediaVaultItem item = MEDIA_VAULT.get(msgKey(chatId, serverId, localId));
        if (item == null) item = MEDIA_VAULT.get(fallbackKey(serverId, localId));
        if (item != null && item.localFilePath != null && !item.localFilePath.isEmpty()) {
            if (new File(item.localFilePath).exists()) return item;
        }
        return item != null && item.sourceUrl != null && !item.sourceUrl.isEmpty() ? item : null;
    }

    public static long measureVaultBytes(Context ctx) {
        long total = 0L;
        File[] files = vaultDir(ctx).listFiles();
        if (files != null) {
            for (File f : files) {
                if (f != null && f.isFile()) total += f.length();
            }
        }
        return total;
    }

    public static synchronized void clearMediaVault(Context ctx) {
        stopActiveVoice();
        MEDIA_VAULT.clear();
        File[] files = vaultDir(ctx).listFiles();
        if (files != null) {
            for (File f : files) {
                if (f != null) f.delete();
            }
        }
        try { vaultMetaFile(ctx).delete(); } catch (Throwable ignored) {}
    }

    public static synchronized long clearAllVaultMedia(Context ctx) {
        ctx = ModPrefs.ctx(ctx);
        if (ctx == null) return 0L;
        long before = measureVaultBytes(ctx);
        clearMediaVault(ctx);
        return before;
    }

    public static synchronized long cleanOldVaultMedia(Context ctx, int maxAgeDays) {
        ctx = ModPrefs.ctx(ctx);
        if (ctx == null) return 0L;
        ensureLoaded(ctx);
        long cutoffMs = System.currentTimeMillis() - (long) Math.max(1, maxAgeDays) * 86400000L;
        long freed = 0L;
        java.util.HashSet<String> removedPaths = new java.util.HashSet<>();
        File[] files = vaultDir(ctx).listFiles();
        if (files != null) {
            for (File f : files) {
                if (f != null && f.isFile() && f.lastModified() > 0L && f.lastModified() < cutoffMs) {
                    long len = f.length();
                    String abs = f.getAbsolutePath();
                    if (f.delete()) {
                        freed += len;
                        removedPaths.add(abs);
                    }
                }
            }
        }
        if (!removedPaths.isEmpty()) {
            java.util.Iterator<java.util.Map.Entry<String, MediaVaultItem>> it = MEDIA_VAULT.entrySet().iterator();
            while (it.hasNext()) {
                java.util.Map.Entry<String, MediaVaultItem> e = it.next();
                MediaVaultItem item = e.getValue();
                if (item == null) {
                    it.remove();
                    continue;
                }
                if (item.localFilePath != null && removedPaths.contains(item.localFilePath)) {
                    item.localFilePath = "";
                    if (item.sourceUrl == null || item.sourceUrl.isEmpty()) {
                        it.remove();
                    }
                }
            }
            saveVaultMetaLocked(ctx);
        }
        return freed;
    }

    private static void enforceVaultQuota(Context ctx) {
        int quotaMb = ModPrefs.getInt(ctx, "ayu_vault_quota_mb", 250);
        if (quotaMb <= 0) return; // 0 = unlimited
        long maxBytes = quotaMb * 1024L * 1024L;
        File[] files = vaultDir(ctx).listFiles();
        if (files == null || files.length <= 1) return;
        long total = 0L;
        List<File> list = new ArrayList<>();
        for (File f : files) {
            if (f != null && f.isFile()) {
                total += f.length();
                list.add(f);
            }
        }
        if (total <= maxBytes) return;
        Collections.sort(list, new Comparator<File>() {
            @Override
            public int compare(File a, File b) {
                return Long.compare(a.lastModified(), b.lastModified());
            }
        });
        for (File f : list) {
            if (total <= maxBytes) break;
            long len = f.length();
            if (f.delete()) total -= len;
        }
    }

    // =========================================================================
    // 3. MULTI-VERSION EDIT HISTORY TIMELINE
    // =========================================================================

    public static void recordEditFromEntry(ModAyu.ArchiveEntry entry) {
        if (entry == null) return;
        recordEditRevision(null, entry.chatId, entry.localId, entry.serverId,
                entry.timeMs, entry.text, entry.newText);
    }

    public static void recordEditRevision(Context ctx, long chatId, long localId, long serverId,
                                          long timeMs, String oldText, String newText) {
        try {
            ctx = ModPrefs.ctx(ctx);
            if (ctx == null) return;
            ensureLoaded(ctx);
            String cleanOld = stripModMarkers(oldText);
            String cleanNew = stripModMarkers(newText);
            if (cleanOld.isEmpty() || cleanOld.equals(cleanNew)) return;

            String key = msgKey(chatId, serverId, localId);
            synchronized (HerAyuPro.class) {
                List<EditRevision> list = EDIT_HISTORY.get(key);
                if (list == null) {
                    list = new ArrayList<>();
                    EDIT_HISTORY.put(key, list);
                }
                if (list.isEmpty()) {
                    list.add(new EditRevision(Math.max(1L, timeMs - 1000L), cleanOld));
                } else {
                    String last = list.get(list.size() - 1).text;
                    if (!last.equals(cleanOld)) {
                        list.add(new EditRevision(Math.max(1L, timeMs - 500L), cleanOld));
                    }
                }
                list.add(new EditRevision(timeMs > 0L ? timeMs : System.currentTimeMillis(), cleanNew));
                while (list.size() > 25) list.remove(0);
                EDIT_HISTORY.put(fallbackKey(serverId, localId), list);
                saveEditsLocked(ctx);
            }
        } catch (Throwable ignored) {}
    }

    public static List<EditRevision> getEditHistory(Context ctx, long chatId, long localId, long serverId) {
        ensureLoaded(ctx);
        List<EditRevision> list = EDIT_HISTORY.get(msgKey(chatId, serverId, localId));
        if (list == null) list = EDIT_HISTORY.get(fallbackKey(serverId, localId));
        return list == null ? Collections.<EditRevision>emptyList() : new ArrayList<>(list);
    }

    public static void showEditHistorySheet(final Activity act, long chatId, long localId, long serverId,
                                            String fallbackOld, String fallbackNew, long fallbackTime) {
        if (act == null || act.isFinishing()) return;
        final HerTheme theme = HerTheme.resolve(act);
        float d = act.getResources().getDisplayMetrics().density;
        int hairline = Math.max(2, Math.round(1f * d));

        List<EditRevision> revs = getEditHistory(act, chatId, localId, serverId);
        if (revs.isEmpty()) {
            revs = new ArrayList<>();
            if (fallbackOld != null && !fallbackOld.isEmpty()) {
                revs.add(new EditRevision(fallbackTime, fallbackOld));
            }
            if (fallbackNew != null && !fallbackNew.isEmpty()) {
                revs.add(new EditRevision(fallbackTime, fallbackNew));
            }
        }

        LinearLayout body = new LinearLayout(act);
        body.setOrientation(LinearLayout.VERTICAL);
        SimpleDateFormat sdf = new SimpleDateFormat("dd MMM, HH:mm:ss", new Locale("ru"));

        int n = revs.size();
        for (int i = 0; i < n; i++) {
            final EditRevision rev = revs.get(i);
            boolean isFirst = (i == 0);
            boolean isLatest = (i == n - 1 && n > 1);

            LinearLayout row = new LinearLayout(act);
            row.setOrientation(LinearLayout.VERTICAL);
            row.setPadding(Math.round(14 * d), Math.round(12 * d), Math.round(14 * d), Math.round(12 * d));
            row.setClickable(true);
            HerShapes.applyExpressiveIslandRow(
                    row,
                    isLatest ? HerTheme.blend(theme.surfaceElevated, theme.primaryContainer, 0.25f) : theme.surfaceElevated,
                    theme.primaryAccent,
                    theme.strokeSubtle, hairline, i, n, 22f * d, 6f * d);

            LinearLayout head = new LinearLayout(act);
            head.setOrientation(LinearLayout.HORIZONTAL);
            head.setGravity(Gravity.CENTER_VERTICAL);

            TextView badge = new TextView(act);
            badge.setText(isFirst ? "Оригинал" : (isLatest ? "Актуальная версия" : ("Правка #" + i)));
            badge.setTextSize(11.5f);
            badge.setTextColor(isLatest ? theme.primaryAccent : theme.textSecondary);
            badge.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            head.addView(badge, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            TextView ts = new TextView(act);
            ts.setText(sdf.format(new Date(rev.timeMs)));
            ts.setTextSize(11f);
            ts.setTextColor(theme.textSecondary);
            head.addView(ts);
            row.addView(head);

            TextView txt = new TextView(act);
            txt.setText(rev.text);
            txt.setTextColor(theme.textPrimary);
            txt.setTextSize(14.5f);
            txt.setPadding(0, Math.round(6 * d), 0, 0);
            row.addView(txt);

            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HerMotion.hapticTick(v);
                    ModCore.copyToClipboard(act, "HerMax Edit", rev.text, "Версия скопирована");
                }
            });

            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            if (i < n - 1) rlp.bottomMargin = Math.round(2.5f * d);
            body.addView(row, rlp);
        }

        HerSheet.showBottomSheet(act, theme, "История изменений",
                "Версий сохранено: " + n + " · нажмите на карточку, чтобы скопировать",
                body, "Готово", null, null, null);
    }

    // =========================================================================
    // 4. INLINE ARCHIVE MEDIA WIDGETS (Photo, Voice, Round Video)
    // =========================================================================

    public static View buildMediaVaultPreview(final Activity act, final HerTheme theme, final MediaVaultItem media) {
        if (act == null || media == null) return null;
        final float d = act.getResources().getDisplayMetrics().density;
        final File localFile = (media.localFilePath != null && !media.localFilePath.isEmpty())
                ? new File(media.localFilePath) : null;
        final boolean hasLocal = localFile != null && localFile.exists() && localFile.length() > 0;

        if (media.mediaType == MEDIA_PHOTO && hasLocal) {
            FrameLayout wrap = new FrameLayout(act);
            ImageView iv = new ImageView(act);
            iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
            Bitmap bmp = decodeSampledBitmap(localFile.getAbsolutePath(), Math.round(320 * d), Math.round(220 * d));
            if (bmp != null) iv.setImageBitmap(bmp);
            final float r = 16f * d;
            wrap.setOutlineProvider(new ViewOutlineProvider() {
                @Override
                public void getOutline(View v, android.graphics.Outline o) {
                    o.setRoundRect(0, 0, v.getWidth(), v.getHeight(), r);
                }
            });
            wrap.setClipToOutline(true);
            wrap.addView(iv, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, Math.round(186 * d)));
            HerMotion.touch(wrap);
            wrap.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HerMotion.hapticTick(v);
                    showFullPhotoSheet(act, theme, localFile);
                }
            });
            return wrap;
        }

        if (media.mediaType == MEDIA_VOICE && hasLocal) {
            return buildVoicePlayerRow(act, theme, localFile, media.durationMs);
        }

        if ((media.mediaType == MEDIA_ROUND || media.mediaType == MEDIA_VIDEO) && hasLocal) {
            final boolean round = (media.mediaType == MEDIA_ROUND);
            int size = round ? Math.round(196 * d) : ViewGroup.LayoutParams.MATCH_PARENT;
            int height = round ? Math.round(196 * d) : Math.round(190 * d);

            LinearLayout host = new LinearLayout(act);
            host.setOrientation(LinearLayout.VERTICAL);
            host.setGravity(Gravity.CENTER_HORIZONTAL);

            final FrameLayout frame = new FrameLayout(act);
            frame.setBackgroundColor(0xFF000000);
            frame.setOutlineProvider(new ViewOutlineProvider() {
                @Override
                public void getOutline(View v, android.graphics.Outline o) {
                    if (round) o.setOval(0, 0, v.getWidth(), v.getHeight());
                    else o.setRoundRect(0, 0, v.getWidth(), v.getHeight(), 16f * d);
                }
            });
            frame.setClipToOutline(true);

            final VideoView vv = new VideoView(act);
            vv.setVideoPath(localFile.getAbsolutePath());
            FrameLayout.LayoutParams vlp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT, Gravity.CENTER);
            frame.addView(vv, vlp);

            final FrameLayout playBadge = new FrameLayout(act);
            playBadge.setBackground(HerShapes.oval(0xAA161320, 0x55FFFFFF, Math.round(1.2f * d)));
            ImageView piv = new ImageView(act);
            piv.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_PLAY, Color.WHITE));
            playBadge.addView(piv, new FrameLayout.LayoutParams(Math.round(22 * d), Math.round(22 * d), Gravity.CENTER));
            frame.addView(playBadge, new FrameLayout.LayoutParams(Math.round(48 * d), Math.round(48 * d), Gravity.CENTER));

            vv.setOnCompletionListener(new MediaPlayer.OnCompletionListener() {
                @Override
                public void onCompletion(MediaPlayer mp) {
                    playBadge.setVisibility(View.VISIBLE);
                }
            });
            frame.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HerMotion.hapticTick(v);
                    if (vv.isPlaying()) {
                        vv.pause();
                        playBadge.setVisibility(View.VISIBLE);
                    } else {
                        playBadge.setVisibility(View.GONE);
                        vv.start();
                    }
                }
            });
            host.addView(frame, new LinearLayout.LayoutParams(size, height));
            return host;
        }

        // Metadata fallback pill
        TextView pill = new TextView(act);
        pill.setText("Сохранено вложение: " + media.mediaLabelRu());
        pill.setTextSize(12.5f);
        pill.setTextColor(theme.primaryAccent);
        pill.setPadding(Math.round(12 * d), Math.round(8 * d), Math.round(12 * d), Math.round(8 * d));
        pill.setBackground(HerShapes.squircleCard(theme.surfaceElevated, theme.strokeSubtle, Math.max(2, Math.round(d)), 12f * d));
        return pill;
    }

    private static View buildVoicePlayerRow(final Activity act, final HerTheme theme, final File audioFile, long durationMs) {
        final float d = act.getResources().getDisplayMetrics().density;
        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(Math.round(10 * d), Math.round(9 * d), Math.round(12 * d), Math.round(9 * d));
        row.setBackground(HerShapes.squircleCard(theme.surfaceElevated, theme.strokeSubtle, Math.max(2, Math.round(d)), 16f * d));

        final FrameLayout btn = new FrameLayout(act);
        btn.setBackground(HerShapes.oval(theme.primaryAccent, 0, 0));
        final ImageView icon = new ImageView(act);
        icon.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_PLAY, theme.onPrimaryAccent));
        btn.addView(icon, new FrameLayout.LayoutParams(Math.round(18 * d), Math.round(18 * d), Gravity.CENTER));
        row.addView(btn, new LinearLayout.LayoutParams(Math.round(38 * d), Math.round(38 * d)));

        LinearLayout col = new LinearLayout(act);
        col.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        clp.leftMargin = Math.round(10 * d);

        final TextView title = new TextView(act);
        long sec = Math.max(1L, durationMs / 1000L);
        title.setText(durationMs > 0L ? String.format(Locale.US, "Голосовое · %d:%02d", sec / 60L, sec % 60L) : "Голосовое сообщение");
        title.setTextColor(theme.textPrimary);
        title.setTextSize(13f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        col.addView(title);

        final ProgressBar pb = new ProgressBar(act, null, android.R.attr.progressBarStyleHorizontal);
        pb.setMax(1000);
        pb.setProgress(0);
        col.addView(pb, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, Math.round(8 * d)));
        row.addView(col, clp);

        final MediaPlayer[] holder = new MediaPlayer[1];
        final Runnable ticker = new Runnable() {
            @Override
            public void run() {
                MediaPlayer mp = holder[0];
                if (mp != null && activeVoicePlayer == mp) {
                    try {
                        if (mp.isPlaying()) {
                            int dur = Math.max(1, mp.getDuration());
                            pb.setProgress(Math.min(1000, (mp.getCurrentPosition() * 1000) / dur));
                            MAIN.postDelayed(this, 60L);
                        }
                    } catch (Throwable ignored) {}
                }
            }
        };

        HerMotion.touch(btn);
        btn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                try {
                    if (holder[0] != null && activeVoicePlayer == holder[0] && holder[0].isPlaying()) {
                        holder[0].pause();
                        icon.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_PLAY, theme.onPrimaryAccent));
                        return;
                    }
                    stopActiveVoice();
                    MediaPlayer mp = new MediaPlayer();
                    mp.setDataSource(audioFile.getAbsolutePath());
                    mp.prepare();
                    mp.setOnCompletionListener(new MediaPlayer.OnCompletionListener() {
                        @Override
                        public void onCompletion(MediaPlayer m) {
                            pb.setProgress(0);
                            icon.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_PLAY, theme.onPrimaryAccent));
                            stopActiveVoice();
                        }
                    });
                    holder[0] = mp;
                    activeVoicePlayer = mp;
                    mp.start();
                    icon.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_PAUSE, theme.onPrimaryAccent));
                    MAIN.post(ticker);
                } catch (Throwable ignored) {}
            }
        });
        return row;
    }

    private static void showFullPhotoSheet(Activity act, HerTheme theme, File file) {
        float d = act.getResources().getDisplayMetrics().density;
        ImageView iv = new ImageView(act);
        iv.setAdjustViewBounds(true);
        Bitmap bmp = decodeSampledBitmap(file.getAbsolutePath(), 1440, 1440);
        if (bmp != null) iv.setImageBitmap(bmp);
        LinearLayout box = new LinearLayout(act);
        box.setOrientation(LinearLayout.VERTICAL);
        box.addView(iv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        HerSheet.showBottomSheet(act, theme, "Удалённое фото", file.getName(), box, "Закрыть", null, null, null);
    }

    public static void stopActiveVoice() {
        MediaPlayer mp = activeVoicePlayer;
        activeVoicePlayer = null;
        if (mp != null) {
            try { mp.stop(); } catch (Throwable ignored) {}
            try { mp.release(); } catch (Throwable ignored) {}
        }
    }

    private static Bitmap decodeSampledBitmap(String path, int reqW, int reqH) {
        try {
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inJustDecodeBounds = true;
            BitmapFactory.decodeFile(path, opts);
            int sample = 1;
            while ((opts.outWidth / sample) > reqW * 2 || (opts.outHeight / sample) > reqH * 2) {
                sample *= 2;
            }
            opts.inJustDecodeBounds = false;
            opts.inSampleSize = Math.max(1, sample);
            return BitmapFactory.decodeFile(path, opts);
        } catch (Throwable t) {
            return null;
        }
    }

    // =========================================================================
    // PERSISTENCE & REFLECTION HELPERS
    // =========================================================================

    private static void initK5bReflection(Class<?> cls) {
        if (fK5bLocal != null) return;
        fK5bLocal = findField(cls, "b");
        fK5bServer = findField(cls, "c");
        fK5bTime = findField(cls, "d");
        fK5bSender = findField(cls, "e");
        fK5bChat = findField(cls, "f");
        fK5bText = findField(cls, "g");
        fK5bAttaches = findField(cls, "n");
    }

    private static Field findField(Class<?> c, String name) {
        while (c != null && c != Object.class) {
            try {
                Field f = c.getDeclaredField(name);
                f.setAccessible(true);
                return f;
            } catch (Throwable ignored) {}
            c = c.getSuperclass();
        }
        return null;
    }

    private static long getLong(Field f, Object o) {
        try { return f != null ? f.getLong(o) : 0L; } catch (Throwable t) { return 0L; }
    }

    private static String getStr(Field f, Object o) {
        try {
            Object v = f != null ? f.get(o) : null;
            return v instanceof String ? (String) v : "";
        } catch (Throwable t) { return ""; }
    }

    private static Object optObjField(Class<?> c, Object o, String name) {
        try {
            Field f = findField(c, name);
            return f != null ? f.get(o) : null;
        } catch (Throwable t) { return null; }
    }

    private static String optStrField(Class<?> c, Object o, String name) {
        Object v = optObjField(c, o, name);
        return v instanceof String ? (String) v : "";
    }

    private static long optLongField(Class<?> c, Object o, String name) {
        try {
            Field f = findField(c, name);
            return f != null ? f.getLong(o) : 0L;
        } catch (Throwable t) { return 0L; }
    }

    private static int optIntField(Class<?> c, Object o, String name) {
        try {
            Field f = findField(c, name);
            return f != null ? f.getInt(o) : 0;
        } catch (Throwable t) { return 0; }
    }

    private static boolean optBoolField(Class<?> c, Object o, String name) {
        try {
            Field f = findField(c, name);
            return f != null && f.getBoolean(o);
        } catch (Throwable t) { return false; }
    }

    private static String invokeNoArgStr(Object o, String method) {
        try {
            Method m = o.getClass().getMethod(method);
            Object r = m.invoke(o);
            return r instanceof String ? (String) r : "";
        } catch (Throwable t) { return ""; }
    }

    private static String firstNonEmpty(String... vals) {
        if (vals == null) return "";
        for (String s : vals) {
            if (s != null && !s.trim().isEmpty()) return s.trim();
        }
        return "";
    }

    private static boolean copyFile(File src, File dst) {
        try (InputStream in = new FileInputStream(src);
             FileOutputStream out = new FileOutputStream(dst)) {
            byte[] buf = new byte[16384];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean downloadFile(String urlStr, File dst) {
        HttpURLConnection conn = null;
        try {
            conn = (HttpURLConnection) new URL(urlStr).openConnection();
            conn.setConnectTimeout(8000);
            conn.setReadTimeout(15000);
            conn.setInstanceFollowRedirects(true);
            int code = conn.getResponseCode();
            if (code < 200 || code >= 300) return false;
            try (InputStream in = conn.getInputStream();
                 FileOutputStream out = new FileOutputStream(dst)) {
                byte[] buf = new byte[16384];
                int n;
                while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            }
            return dst.exists() && dst.length() > 0;
        } catch (Throwable t) {
            return false;
        } finally {
            if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
        }
    }

    private static void saveVaultMetaAsync(final Context ctx) {
        VAULT_POOL.execute(new Runnable() {
            @Override
            public void run() {
                synchronized (HerAyuPro.class) {
                    saveVaultMetaLocked(ctx);
                }
            }
        });
    }

    private static void saveEditsLocked(Context ctx) {
        try {
            JSONObject root = new JSONObject();
            for (java.util.Map.Entry<String, List<EditRevision>> e : EDIT_HISTORY.entrySet()) {
                if (e.getKey().startsWith("g")) continue;
                JSONArray arr = new JSONArray();
                for (EditRevision r : e.getValue()) {
                    JSONObject o = new JSONObject();
                    o.put("t", r.timeMs);
                    o.put("v", r.text);
                    arr.put(o);
                }
                root.put(e.getKey(), arr);
            }
            writeString(editsFile(ctx), root.toString());
        } catch (Throwable ignored) {}
    }

    private static void loadEditsLocked(Context ctx) {
        try {
            String raw = readString(editsFile(ctx));
            if (raw.isEmpty()) return;
            JSONObject root = new JSONObject(raw);
            java.util.Iterator<String> keys = root.keys();
            while (keys.hasNext()) {
                String k = keys.next();
                JSONArray arr = root.optJSONArray(k);
                if (arr == null) continue;
                List<EditRevision> list = new ArrayList<>();
                for (int i = 0; i < arr.length(); i++) {
                    JSONObject o = arr.optJSONObject(i);
                    if (o != null) list.add(new EditRevision(o.optLong("t"), o.optString("v")));
                }
                if (!list.isEmpty()) EDIT_HISTORY.put(k, list);
            }
        } catch (Throwable ignored) {}
    }

    private static void saveVaultMetaLocked(Context ctx) {
        try {
            JSONArray arr = new JSONArray();
            java.util.HashSet<String> seen = new java.util.HashSet<>();
            for (MediaVaultItem it : MEDIA_VAULT.values()) {
                if (it == null || !seen.add(it.key)) continue;
                JSONObject o = new JSONObject();
                o.put("k", it.key);
                o.put("c", it.chatId);
                o.put("l", it.localId);
                o.put("s", it.serverId);
                o.put("t", it.timeMs);
                o.put("m", it.mediaType);
                o.put("p", it.localFilePath);
                o.put("u", it.sourceUrl);
                o.put("d", it.durationMs);
                arr.put(o);
            }
            writeString(vaultMetaFile(ctx), arr.toString());
        } catch (Throwable ignored) {}
    }

    private static void loadVaultMetaLocked(Context ctx) {
        try {
            String raw = readString(vaultMetaFile(ctx));
            if (raw.isEmpty()) return;
            JSONArray arr = new JSONArray(raw);
            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.optJSONObject(i);
                if (o == null) continue;
                MediaVaultItem it = new MediaVaultItem(
                        o.optString("k"), o.optLong("c"), o.optLong("l"),
                        o.optLong("s"), o.optLong("t"), o.optInt("m"),
                        o.optString("p"), o.optString("u"), o.optLong("d"));
                MEDIA_VAULT.put(it.key, it);
                MEDIA_VAULT.put(fallbackKey(it.serverId, it.localId), it);
            }
        } catch (Throwable ignored) {}
    }

    private static void writeString(File f, String content) {
        try (FileOutputStream fos = new FileOutputStream(f)) {
            fos.write(content.getBytes(StandardCharsets.UTF_8));
        } catch (Throwable ignored) {}
    }

    private static String readString(File f) {
        if (f == null || !f.exists()) return "";
        try (FileInputStream fis = new FileInputStream(f);
             ByteArrayOutputStream bos = new ByteArrayOutputStream()) {
            byte[] buf = new byte[8192];
            int n;
            while ((n = fis.read(buf)) > 0) bos.write(buf, 0, n);
            return new String(bos.toByteArray(), StandardCharsets.UTF_8);
        } catch (Throwable t) {
            return "";
        }
    }
}
