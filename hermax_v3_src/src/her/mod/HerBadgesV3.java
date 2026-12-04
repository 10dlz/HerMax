package her.mod;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.style.ImageSpan;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public final class HerBadgesV3 {

    private static final String RTDB_CLOUD_BADGES = "https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app/hermax/cloudBadges";
    private static final String REDEEM_API_URL = "https://herstore.pages.dev/api/redeem";
    private static final String USER_AGENT = "HerMax/2.3 (Android)";
    private static final String PREF_CLOUD_MAP = "cloud_badges_v3_json";
    private static final String PREF_LAST_CHAT = "her_last_chat_id";
    private static final long CREATOR_UID = 130431202L;
    private static final long PEER_COOLDOWN_MS = 45_000L;
    private static final long BULK_COOLDOWN_MS = 60_000L;
    private static final int MAX_INLINE_BADGES = 3;

    private static final ConcurrentHashMap<Long, List<String>> CLOUD_BADGES = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<Long, Long> LAST_PEER_FETCH_MS = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, Drawable> ICON_CACHE = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<Integer, Path> SCALLOP_CACHE = new ConcurrentHashMap<>();

    private static final ExecutorService POOL = Executors.newFixedThreadPool(2);
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static volatile boolean cacheLoaded = false;
    private static volatile long lastBulkSyncMs = 0L;
    private static volatile long lastViewedChatId = 0L;

    public interface RedeemCallback {
        void onResult(RedeemResult res);
    }

    public static final class CodeInfo {
        public boolean ok;
        public String code = "";
        public List<String> presets = Collections.emptyList();
        public String titleRu = "";
        public String aboutRu = "";
        public boolean allowChats = false;
        public int used = 0;
        public int max = 0;
        public int remaining = 0;
        public String error = "";
        public String message = "";
    }

    public static final class RedeemResult {
        public boolean ok;
        public boolean already;
        public String code = "";
        public long peerId;
        public List<String> presets = Collections.emptyList();
        public String titleRu = "";
        public String error = "";
        public String message = "";
    }

    private static final class CenteredBadgeSpan extends ImageSpan {
        CenteredBadgeSpan(Drawable d) {
            super(d, ALIGN_BOTTOM);
        }

        @Override
        public int getSize(Paint paint, CharSequence text, int start, int end, Paint.FontMetricsInt fm) {
            Drawable d = getDrawable();
            if (d == null) return 0;
            android.graphics.Rect rect = d.getBounds();
            if (fm != null) {
                Paint.FontMetricsInt pfm = paint.getFontMetricsInt();
                int lineH = pfm.descent - pfm.ascent;
                if (rect.height() > lineH) {
                    int diff = (rect.height() - lineH) / 2;
                    fm.ascent = pfm.ascent - diff;
                    fm.descent = pfm.descent + diff;
                    fm.top = Math.min(pfm.top, fm.ascent);
                    fm.bottom = Math.max(pfm.bottom, fm.descent);
                }
            }
            return rect.right;
        }

        @Override
        public void draw(Canvas canvas, CharSequence text, int start, int end,
                         float x, int top, int y, int bottom, Paint paint) {
            Drawable d = getDrawable();
            if (d == null) return;
            canvas.save();
            Paint.FontMetricsInt pfm = paint.getFontMetricsInt();
            float textCenterY = y + (pfm.ascent + pfm.descent) * 0.5f;
            float transY = textCenterY - d.getBounds().height() * 0.5f;
            canvas.translate(x, transY);
            d.draw(canvas);
            canvas.restore();
        }
    }

    private HerBadgesV3() {}

    public static void ensureLoaded(Context ctx) {
        if (cacheLoaded) return;
        ctx = ModPrefs.ctx(ctx);
        if (ctx == null) return;
        synchronized (HerBadgesV3.class) {
            if (cacheLoaded) return;
            try {
                String raw = ModPrefs.getStr(ctx, PREF_CLOUD_MAP, "");
                if (raw != null && !raw.isEmpty()) {
                    parseAndApplyBulkJson(raw, false);
                }
                long savedChat = ModPrefs.getLong(ctx, PREF_LAST_CHAT, 0L);
                if (savedChat != 0L && lastViewedChatId == 0L) {
                    lastViewedChatId = savedChat;
                }
            } catch (Throwable ignored) {
            }
            cacheLoaded = true;
        }
    }

    public static void setLastViewedChatId(Context ctx, long chatId) {
        if (chatId == 0L) return;
        lastViewedChatId = chatId;
        Context c = ModPrefs.ctx(ctx);
        if (c != null) {
            try {
                ModPrefs.putLong(c, PREF_LAST_CHAT, chatId);
            } catch (Throwable ignored) {}
        }
    }

    public static long getLastViewedChatId(Context ctx) {
        ensureLoaded(ctx);
        return lastViewedChatId;
    }

    public static int getLoadedCloudPeerCount(Context ctx) {
        ensureLoaded(ctx);
        return CLOUD_BADGES.size();
    }

    public static void invalidateDrawableCache() {
        ICON_CACHE.clear();
        SCALLOP_CACHE.clear();
    }

    public static void syncAllAsync(final Context ctx) {
        syncAllAsync(ctx, false, null);
    }

    public static void syncAllAsync(final Context ctx, final boolean force, final Runnable onDone) {
        final Context appCtx = ModPrefs.ctx(ctx);
        if (appCtx == null) {
            if (onDone != null) MAIN.post(onDone);
            return;
        }
        ensureLoaded(appCtx);
        long now = System.currentTimeMillis();
        if (!force && (now - lastBulkSyncMs) < BULK_COOLDOWN_MS) {
            if (onDone != null) MAIN.post(onDone);
            return;
        }
        lastBulkSyncMs = now;
        POOL.execute(new Runnable() {
            @Override
            public void run() {
                syncAllBlocking(appCtx, force);
                if (onDone != null) MAIN.post(onDone);
            }
        });
    }

    public static void syncAllBlocking(Context ctx) {
        syncAllBlocking(ctx, false);
    }

    public static void syncAllBlocking(Context ctx, boolean force) {
        ctx = ModPrefs.ctx(ctx);
        if (ctx == null) return;
        ensureLoaded(ctx);
        long now = System.currentTimeMillis();
        if (!force && lastBulkSyncMs > 0L && (now - lastBulkSyncMs) < 15_000L && !CLOUD_BADGES.isEmpty()) {
            return;
        }
        lastBulkSyncMs = now;
        try {
            String resp = httpCall("GET", RTDB_CLOUD_BADGES + ".json", null);
            if (resp != null && !resp.isEmpty() && !"null".equals(resp)) {
                boolean changed = parseAndApplyBulkJson(resp, true);
                persistCloudMap(ctx);
                if (changed) {
                    refreshCaches();
                }
            }
        } catch (Throwable ignored) {}
    }

    public static void fetchPeerBlocking(Context ctx, long peerId) {
        if (peerId == 0L) return;
        ctx = ModPrefs.ctx(ctx);
        if (ctx == null) return;
        ensureLoaded(ctx);
        long now = System.currentTimeMillis();
        Long prev = LAST_PEER_FETCH_MS.get(peerId);
        if (prev != null && (now - prev) < PEER_COOLDOWN_MS) return;
        LAST_PEER_FETCH_MS.put(peerId, now);
        try {
            String resp = httpCall("GET", RTDB_CLOUD_BADGES + "/" + peerId + ".json", null);
            if (resp == null || resp.isEmpty()) return;
            boolean changed;
            if ("null".equals(resp)) {
                changed = (CLOUD_BADGES.remove(peerId) != null);
            } else {
                JSONObject obj = new JSONObject(resp);
                List<String> list = extractPresetList(obj);
                changed = updatePeerEntry(peerId, list, obj.optInt("m", 0));
            }
            if (changed) {
                persistCloudMap(ctx);
                refreshCaches();
            }
        } catch (Throwable ignored) {}
    }

    private static void refreshCaches() {
        ModBadges.invalidateCache();
        ModCore.invalidateTitleCache();
        ModPrefs.bumpConfigVersion();
    }

    private static boolean parseAndApplyBulkJson(String raw, boolean replaceMissing) {
        boolean changed = false;
        try {
            JSONObject root = new JSONObject(raw);
            Set<Long> seen = new LinkedHashSet<>();
            Iterator<String> keys = root.keys();
            while (keys.hasNext()) {
                String k = keys.next();
                long pid;
                try {
                    pid = Long.parseLong(k);
                } catch (Throwable e) {
                    continue;
                }
                if (pid == 0L) continue;
                seen.add(pid);
                Object val = root.opt(k);
                List<String> list;
                int mask = 0;
                if (val instanceof JSONObject) {
                    JSONObject obj = (JSONObject) val;
                    list = extractPresetList(obj);
                    mask = obj.optInt("m", 0);
                } else if (val instanceof JSONArray) {
                    list = parseJsonArray((JSONArray) val);
                } else {
                    list = Collections.emptyList();
                }
                if (updatePeerEntry(pid, list, mask)) {
                    changed = true;
                }
            }
            if (replaceMissing) {
                Iterator<Long> it = CLOUD_BADGES.keySet().iterator();
                while (it.hasNext()) {
                    Long k = it.next();
                    if (!seen.contains(k)) {
                        it.remove();
                        changed = true;
                    }
                }
            }
        } catch (Throwable ignored) {}
        return changed;
    }

    private static boolean updatePeerEntry(long peerId, List<String> list, int mask) {
        List<String> normalized = normalizeList(list, mask);
        if (normalized.isEmpty()) {
            return CLOUD_BADGES.remove(peerId) != null;
        }
        List<String> old = CLOUD_BADGES.get(peerId);
        if (old != null && old.equals(normalized)) {
            return false;
        }
        CLOUD_BADGES.put(peerId, normalized);
        if (mask != 0) {
            Integer cur = ModBadges.OFFICIAL_BADGES.get(peerId);
            int merged = (cur != null ? cur : 0) | (mask & 7);
            ModBadges.OFFICIAL_BADGES.put(peerId, merged);
        }
        return true;
    }

    private static void persistCloudMap(Context ctx) {
        try {
            JSONObject root = new JSONObject();
            for (Map.Entry<Long, List<String>> e : CLOUD_BADGES.entrySet()) {
                JSONArray arr = new JSONArray();
                for (String s : e.getValue()) arr.put(s);
                JSONObject item = new JSONObject();
                item.put("p", arr);
                root.put(String.valueOf(e.getKey()), item);
            }
            ModPrefs.putStr(ctx, PREF_CLOUD_MAP, root.toString());
        } catch (Throwable ignored) {}
    }

    private static List<String> extractPresetList(JSONObject obj) {
        List<String> out = new ArrayList<>();
        if (obj == null) return out;
        // 1. Primary HerStore RTDB schema: "badges": [ { "preset": "supporter", ... } ]
        Object badgesObj = obj.opt("badges");
        if (badgesObj instanceof JSONArray) {
            JSONArray barr = (JSONArray) badgesObj;
            for (int i = 0; i < barr.length(); i++) {
                Object el = barr.opt(i);
                if (el instanceof JSONObject) {
                    JSONObject bo = (JSONObject) el;
                    String p = bo.optString("preset", bo.optString("id", ""));
                    if (!p.trim().isEmpty()) out.add(p.trim());
                } else if (el instanceof String) {
                    String s = ((String) el).trim();
                    if (!s.isEmpty()) out.add(s);
                }
            }
        }
        // 2. Compact / cached schema: "p", "presets", "preset"
        String[] keys = new String[]{"p", "presets", "preset"};
        for (String keyField : keys) {
            Object pObj = obj.opt(keyField);
            if (pObj instanceof JSONArray) {
                out.addAll(parseJsonArray((JSONArray) pObj));
            } else if (pObj instanceof JSONObject) {
                JSONObject pm = (JSONObject) pObj;
                Iterator<String> it = pm.keys();
                while (it.hasNext()) {
                    String key = it.next();
                    if (pm.optBoolean(key, false) || pm.optInt(key, 0) != 0) {
                        out.add(key);
                    }
                }
            } else if (pObj instanceof String) {
                addSplitPresets(out, (String) pObj);
            }
        }
        return out;
    }

    private static void addSplitPresets(List<String> out, String raw) {
        if (raw == null || raw.isEmpty()) return;
        for (String part : raw.split("[,\\s]+")) {
            String t = part.trim();
            if (!t.isEmpty()) out.add(t);
        }
    }

    private static List<String> parsePresetsField(JSONObject obj) {
        List<String> out = new ArrayList<>();
        if (obj == null) return out;
        Object raw = obj.opt("presets");
        if (raw instanceof JSONArray) {
            out.addAll(parseJsonArray((JSONArray) raw));
        } else if (raw instanceof String) {
            addSplitPresets(out, (String) raw);
        }
        if (out.isEmpty()) {
            String single = obj.optString("preset", "");
            addSplitPresets(out, single);
        }
        return out;
    }

    private static List<String> parseJsonArray(JSONArray arr) {
        List<String> out = new ArrayList<>();
        if (arr == null) return out;
        for (int i = 0; i < arr.length(); i++) {
            Object el = arr.opt(i);
            if (el instanceof JSONObject) {
                String p = ((JSONObject) el).optString("preset", ((JSONObject) el).optString("id", ""));
                if (!p.trim().isEmpty()) out.add(p.trim());
            } else {
                String s = arr.optString(i, null);
                if (s != null && !s.trim().isEmpty()) out.add(s.trim());
            }
        }
        return out;
    }

    private static List<String> normalizeList(List<String> raw, int legacyMask) {
        LinkedHashSet<String> set = new LinkedHashSet<>();
        if (raw != null) {
            for (String r : raw) {
                String norm = HerBadgesCatalog.normalizeId(r);
                if (norm != null) set.add(norm);
            }
        }
        if ((legacyMask & 2) != 0) set.add("verified");
        if ((legacyMask & 4) != 0) set.add("friend");
        if ((legacyMask & 1) != 0) set.add("hermax");
        if (set.isEmpty()) return Collections.emptyList();
        return sortByPriority(set);
    }

    private static List<String> sortByPriority(Set<String> set) {
        List<String> ordered = new ArrayList<>(set.size());
        for (String p : HerBadgesCatalog.PRIORITY_ORDER) {
            if (set.contains(p)) ordered.add(p);
        }
        for (String s : set) {
            if (!ordered.contains(s)) ordered.add(s);
        }
        return Collections.unmodifiableList(ordered);
    }

    public static List<String> getOrderedBadgeIds(Context ctx, long peerId, boolean isSelf, int legacyMask) {
        ctx = ModPrefs.ctx(ctx);
        if (ctx == null) return Collections.emptyList();
        ensureLoaded(ctx);
        syncAllAsync(ctx, false, null);

        LinkedHashSet<String> set = new LinkedHashSet<>();
        if (peerId == CREATOR_UID) {
            set.add("owner");
            set.add("verified");
            set.add("dev");
            set.add("hermax");
            set.add("friend");
        }
        if (peerId != 0L) {
            List<String> cloud = CLOUD_BADGES.get(peerId);
            if (cloud != null) set.addAll(cloud);
        }
        if (legacyMask == 0 && peerId != 0L) {
            legacyMask = ModBadges.getBadgesForUser(ctx, peerId, isSelf);
        }
        if ((legacyMask & 2) != 0) set.add("verified");
        if ((legacyMask & 4) != 0) set.add("friend");
        if ((legacyMask & 1) != 0) set.add("hermax");

        if (isSelf) {
            boolean showSelfHerMax = ModPrefs.getBool(ctx, "badge_show_hermax", true);
            if (showSelfHerMax) {
                set.add("hermax");
            }
        }
        if (set.isEmpty()) return Collections.emptyList();
        return sortByPriority(set);
    }

    public static boolean hasAnyBadges(Context ctx, long peerId, boolean isSelf) {
        return hasAnyBadges(ctx, peerId, isSelf, 0);
    }

    public static boolean hasAnyBadges(Context ctx, long peerId, boolean isSelf, int legacyMask) {
        if (peerId == CREATOR_UID) return true;
        if ((legacyMask & 7) != 0) return true;
        ctx = ModPrefs.ctx(ctx);
        if (ctx == null) return false;
        ensureLoaded(ctx);
        if (peerId != 0L) {
            List<String> cloud = CLOUD_BADGES.get(peerId);
            if (cloud != null && !cloud.isEmpty()) return true;
        }
        if (isSelf && ModPrefs.getBool(ctx, "badge_show_hermax", true)) return true;
        return false;
    }

    public static boolean isShowBadgesEnabled(Context ctx) {
        ctx = ModPrefs.ctx(ctx);
        if (ctx == null) return true;
        return ModPrefs.getBool(ctx, "badge_show_v3", true);
    }

    public static void setShowBadgesEnabled(Context ctx, boolean enabled) {
        ctx = ModPrefs.ctx(ctx);
        if (ctx == null) return;
        ModPrefs.putBool(ctx, "badge_show_v3", enabled);
        refreshCaches();
    }

    public static Drawable createBadgeDrawable(String badgeId, int sizePx) {
        Context ctx = Boot.app;
        if (ctx == null) return null;
        return getBadgeDrawable(ctx, badgeId, sizePx);
    }

    public static void appendBadgesToSpannable(Context ctx, SpannableStringBuilder ssb,
                                               long peerId, boolean isSelf, int sizePx, int legacyMask) {
        if (ctx == null || ssb == null || !isShowBadgesEnabled(ctx)) return;
        List<String> ids = getOrderedBadgeIds(ctx, peerId, isSelf, legacyMask);
        if (ids.isEmpty()) return;
        if (sizePx <= 0) sizePx = DuotoneUI.dp(ctx, 15.0f);
        int count = Math.min(ids.size(), MAX_INLINE_BADGES);
        for (int i = 0; i < count; i++) {
            Drawable d = getBadgeDrawable(ctx, ids.get(i), sizePx);
            if (d == null) continue;
            ssb.append(" \u200b");
            int idx = ssb.length() - 1;
            ssb.setSpan(new CenteredBadgeSpan(d), idx, ssb.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
    }

    public static Drawable getBadgeDrawable(Context ctx, String badgeId, int sizePx) {
        HerBadgesCatalog.BadgeDef def = HerBadgesCatalog.get(badgeId);
        if (def == null) return null;
        if (sizePx <= 0) sizePx = DuotoneUI.dp(ctx, 16.0f);
        String key = def.id + ":" + sizePx;
        Drawable cached = ICON_CACHE.get(key);
        if (cached != null) return cached;
        if (ICON_CACHE.size() > 240) ICON_CACHE.clear();

        Bitmap bmp = Bitmap.createBitmap(sizePx, sizePx, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bmp);

        Path scallop = getScallopPath(sizePx);

        Paint bgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        bgPaint.setStyle(Paint.Style.FILL);
        bgPaint.setShader(new android.graphics.LinearGradient(
                0f, 0f, sizePx, sizePx,
                def.bg, def.bgEnd, android.graphics.Shader.TileMode.CLAMP));
        canvas.drawPath(scallop, bgPaint);

        int save = canvas.save();
        canvas.clipPath(scallop);
        Paint sheenPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        sheenPaint.setStyle(Paint.Style.FILL);
        sheenPaint.setShader(new android.graphics.RadialGradient(
                sizePx * 0.28f, sizePx * 0.18f, sizePx * 0.62f,
                0x36FFFFFF, 0x00FFFFFF, android.graphics.Shader.TileMode.CLAMP));
        canvas.drawCircle(sizePx * 0.28f, sizePx * 0.18f, sizePx * 0.62f, sheenPaint);
        canvas.restoreToCount(save);

        if (sizePx >= 20) {
            Paint rimPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            rimPaint.setStyle(Paint.Style.STROKE);
            rimPaint.setStrokeWidth(Math.max(1.1f, sizePx * 0.036f));
            rimPaint.setColor(def.tier >= HerBadgesCatalog.TIER_OFFICIAL ? 0x58FFFFFF : 0x34FFFFFF);
            canvas.drawPath(scallop, rimPaint);
        }

        Path fgPath = HerSvgPath.buildPath(def.fgSpec, sizePx, sizePx, def.trans512, def.scale512);
        if (sizePx >= 24) {
            Paint shadowPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            shadowPaint.setStyle(Paint.Style.FILL);
            shadowPaint.setColor(0x28000000);
            canvas.save();
            canvas.translate(0f, Math.max(0.8f, sizePx * 0.025f));
            canvas.drawPath(fgPath, shadowPaint);
            canvas.restore();
        }

        Paint fgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        fgPaint.setStyle(Paint.Style.FILL);
        fgPaint.setColor(def.fg);
        canvas.drawPath(fgPath, fgPaint);

        BitmapDrawable bd = new BitmapDrawable(ctx.getResources(), bmp);
        bd.setBounds(0, 0, sizePx, sizePx);
        ICON_CACHE.put(key, bd);
        return bd;
    }

    private static Path getScallopPath(int sizePx) {
        Path cached = SCALLOP_CACHE.get(sizePx);
        if (cached != null) return cached;
        Path p = HerSvgPath.buildPath(HerBadgesCatalog.SCALLOP_PATH_512, sizePx, sizePx, 0.0f, 1.0f);
        SCALLOP_CACHE.put(sizePx, p);
        return p;
    }

    public static String extractCodeFromInput(String raw) {
        if (raw == null) return "";
        String s = raw.trim();
        if (s.isEmpty()) return "";
        try {
            if (s.contains("hermax-code=")) {
                int i = s.indexOf("hermax-code=") + "hermax-code=".length();
                String sub = s.substring(i);
                int amp = sub.indexOf('&');
                if (amp >= 0) sub = sub.substring(0, amp);
                s = Uri.decode(sub);
            } else if (s.contains("redeem=")) {
                int i = s.indexOf("redeem=") + "redeem=".length();
                String sub = s.substring(i);
                int amp = sub.indexOf('&');
                if (amp >= 0) sub = sub.substring(0, amp);
                s = Uri.decode(sub);
            } else if (s.startsWith("hermax://") || s.startsWith("http://") || s.startsWith("https://")) {
                Uri uri = Uri.parse(s);
                String q = uri.getQueryParameter("code");
                if (q != null && !q.trim().isEmpty()) {
                    s = q;
                } else {
                    String frag = uri.getFragment();
                    if (frag != null && frag.contains("code=")) {
                        int i = frag.indexOf("code=") + 5;
                        String sub = frag.substring(i);
                        int amp = sub.indexOf('&');
                        if (amp >= 0) sub = sub.substring(0, amp);
                        s = Uri.decode(sub);
                    } else if (frag != null && frag.contains("redeem=")) {
                        int i = frag.indexOf("redeem=") + 7;
                        String sub = frag.substring(i);
                        int amp = sub.indexOf('&');
                        if (amp >= 0) sub = sub.substring(0, amp);
                        s = Uri.decode(sub);
                    } else if ("redeem".equalsIgnoreCase(uri.getHost()) && uri.getPathSegments() != null && !uri.getPathSegments().isEmpty()) {
                        s = uri.getPathSegments().get(0);
                    }
                }
            }
        } catch (Throwable ignored) {}
        return s.trim().toUpperCase().replaceAll("[^A-Z0-9_-]", "");
    }

    public static void inspectCodeAsync(final String rawCode, final Runnable onStart, final InspectCallback cb) {
        if (onStart != null) onStart.run();
        final String code = normalizeCodePreserveLegacy(rawCode);
        POOL.execute(new Runnable() {
            @Override
            public void run() {
                final CodeInfo info = inspectCodeBlocking(code);
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        if (cb != null) cb.onResult(info);
                    }
                });
            }
        });
    }

    public interface InspectCallback {
        void onResult(CodeInfo info);
    }

    private static String normalizeCodePreserveLegacy(String raw) {
        if (raw == null) return "";
        String t = raw.trim();
        if (t.toUpperCase().startsWith("HMX1-")) return t.toUpperCase();
        return extractCodeFromInput(t);
    }

    public static CodeInfo inspectCodeBlocking(String rawCode) {
        CodeInfo out = new CodeInfo();
        String code = normalizeCodePreserveLegacy(rawCode);
        out.code = code;
        if (code.isEmpty()) {
            out.error = "EMPTY_CODE";
            out.message = "Введите код активации";
            return out;
        }
        try {
            String url = REDEEM_API_URL + "?code=" + URLEncoder.encode(code, "UTF-8");
            String body = httpCall("GET", url, null);
            if (body == null || body.isEmpty()) {
                out.error = "NETWORK_ERROR";
                out.message = "Нет ответа от сервера HerStore";
                return out;
            }
            JSONObject obj = new JSONObject(body);
            out.ok = obj.optBoolean("ok", false);
            String errCode = obj.optString("code", "");
            String errText = obj.optString("error", "");
            String msgText = obj.optString("message", "");
            if (out.ok) {
                out.code = obj.optString("code", code);
                out.presets = parsePresetsField(obj);
                if (out.presets.isEmpty()) out.presets = Collections.singletonList("supporter");
                out.titleRu = obj.optString("title_ru", "");
                out.aboutRu = obj.optString("about_ru", "");
                out.allowChats = obj.optBoolean("allow_chats", false) || obj.optInt("allow_chats", 0) != 0;
                out.used = obj.optInt("used", 0);
                out.max = obj.optInt("max", 0);
                out.remaining = obj.optInt("remaining", Math.max(0, out.max - out.used));
            } else {
                out.error = !errCode.isEmpty() ? errCode : errText;
                out.message = !msgText.isEmpty() ? msgText : (!errText.isEmpty() && !errText.equals(out.error) ? errText : humanizeError(out.error));
            }
        } catch (Throwable t) {
            out.ok = false;
            out.error = "NETWORK_ERROR";
            out.message = "Ошибка проверки кода";
        }
        return out;
    }

    public static void redeemCodeAsync(final Context ctx, final String rawCode, final long targetPeerId, final RedeemCallback cb) {
        redeemCodeAsync(ctx, rawCode, targetPeerId, null, cb);
    }

    public static void redeemCodeAsync(final Context ctx, final String rawCode, final long targetPeerId, final String peerKind, final RedeemCallback cb) {
        final Context appCtx = ModPrefs.ctx(ctx);
        final String code = normalizeCodePreserveLegacy(rawCode);
        POOL.execute(new Runnable() {
            @Override
            public void run() {
                final RedeemResult res = redeemCodeBlocking(appCtx, code, targetPeerId, peerKind);
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        if (cb != null) cb.onResult(res);
                    }
                });
            }
        });
    }

    public static RedeemResult redeemCodeBlocking(Context ctx, String rawCode, long targetPeerId) {
        return redeemCodeBlocking(ctx, rawCode, targetPeerId, null);
    }

    public static RedeemResult redeemCodeBlocking(Context ctx, String rawCode, long targetPeerId, String peerKind) {
        RedeemResult res = new RedeemResult();
        ctx = ModPrefs.ctx(ctx);
        String code = normalizeCodePreserveLegacy(rawCode);
        res.code = code;
        res.peerId = targetPeerId;

        if (code.isEmpty()) {
            res.error = "EMPTY_CODE";
            res.message = "Введите код значка";
            return res;
        }
        if (ctx == null) {
            res.error = "NO_CONTEXT";
            res.message = "Нет контекста приложения";
            return res;
        }

        // Legacy offline HMX1-... token fallback
        if (code.startsWith("HMX1-")) {
            int mask = ModBadges.redeemToken(ctx, code);
            if (mask > 0) {
                res.ok = true;
                res.presets = normalizeList(Collections.<String>emptyList(), mask);
                res.titleRu = "Код активирован";
                ModCore.markNeedsRecreate();
            } else if (mask == -1) {
                res.error = "WRONG_UID";
                res.message = "Код привязан к другому MAX ID";
            } else {
                res.error = "BAD_SIG";
                res.message = "Неверная подпись кода";
            }
            return res;
        }

        if (targetPeerId == 0L) {
            long selfId = ModBadges.getSelfUserId(ctx);
            if (selfId == 0L) {
                res.error = "NO_PEER_ID";
                res.message = "Откройте любой чат или свой профиль, чтобы определить MAX ID";
                return res;
            }
            targetPeerId = selfId;
            res.peerId = selfId;
        }

        try {
            JSONObject payload = new JSONObject();
            payload.put("code", code);
            payload.put("peerId", targetPeerId);
            String resolvedKind = peerKind;
            if (resolvedKind == null || resolvedKind.trim().isEmpty()) {
                resolvedKind = targetPeerId < 0L ? "chat" : "user";
            }
            payload.put("kind", resolvedKind);
            String body = httpCall("POST", REDEEM_API_URL, payload.toString());
            if (body == null || body.isEmpty()) {
                res.error = "NETWORK_ERROR";
                res.message = "Не удалось связаться с сервером активации";
                return res;
            }
            JSONObject obj = new JSONObject(body);
            res.ok = obj.optBoolean("ok", false);
            res.already = obj.optBoolean("already", false);
            String errCode = obj.optString("code", "");
            String errText = obj.optString("error", "");
            String msgText = obj.optString("message", "");
            if (res.ok) {
                res.code = obj.optString("code", code);
                res.titleRu = obj.optString("title_ru", "");
                List<String> newPresets = parsePresetsField(obj);
                if (newPresets.isEmpty()) newPresets = Collections.singletonList("supporter");
                LinkedHashSet<String> merged = new LinkedHashSet<>();
                List<String> prev = CLOUD_BADGES.get(targetPeerId);
                if (prev != null) merged.addAll(prev);
                merged.addAll(newPresets);
                List<String> finalPresets = sortByPriority(merged);
                res.presets = normalizeList(newPresets, 0);
                updatePeerEntry(targetPeerId, finalPresets, 0);
                persistCloudMap(ctx);
                refreshCaches();
                ModCore.markNeedsRecreate();
                LAST_PEER_FETCH_MS.remove(targetPeerId);
                syncAllAsync(ctx, true, null);
            } else {
                res.error = !errCode.isEmpty() ? errCode : errText;
                res.message = !msgText.isEmpty() ? msgText : (!errText.isEmpty() && !errText.equals(res.error) ? errText : humanizeError(res.error));
            }
        } catch (Throwable t) {
            res.ok = false;
            res.error = "NETWORK_ERROR";
            res.message = "Ошибка сети при активации кода";
        }
        return res;
    }

    private static String humanizeError(String code) {
        if ("CODE_NOT_FOUND".equals(code) || "NOT_FOUND".equals(code)) return "Код не найден или отозван";
        if ("CODE_EXHAUSTED".equals(code) || "USED_UP".equals(code)) return "Лимит активаций этого кода исчерпан";
        if ("CHATS_NOT_ALLOWED".equals(code) || "ONLY_USER".equals(code)) return "Этот код только для личных профилей (не для групп/каналов)";
        if ("INVALID_CODE".equals(code)) return "Некорректный формат кода";
        if ("INVALID_PEER".equals(code)) return "Некорректный MAX ID получателя";
        if ("CODE_DISABLED".equals(code)) return "Код отключён создателем";
        if ("CODE_EXPIRED".equals(code)) return "Срок действия кода истёк";
        if ("RATE_LIMITED".equals(code) || "RATE_LIMIT".equals(code)) return "Слишком много попыток. Подождите минуту";
        if ("CONFIG_MISSING".equals(code)) return "Серверная база RTDB временно не настроена";
        return code != null && !code.isEmpty() ? code : "Не удалось активировать код";
    }

    public static String httpCall(String method, String urlStr, String jsonBody) {
        HttpURLConnection conn = null;
        try {
            URL url = new URL(urlStr);
            conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod(method);
            conn.setConnectTimeout(6000);
            conn.setReadTimeout(7500);
            conn.setInstanceFollowRedirects(true);
            conn.setRequestProperty("Accept", "application/json");
            conn.setRequestProperty("User-Agent", USER_AGENT);
            if (jsonBody != null) {
                conn.setDoOutput(true);
                conn.setRequestProperty("Content-Type", "application/json; charset=UTF-8");
                byte[] bytes = jsonBody.getBytes(StandardCharsets.UTF_8);
                try (OutputStream os = conn.getOutputStream()) {
                    os.write(bytes);
                }
            }
            int code = conn.getResponseCode();
            InputStream is = (code >= 200 && code < 400) ? conn.getInputStream() : conn.getErrorStream();
            if (is == null) return null;
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            int n;
            while ((n = is.read(buf)) != -1) {
                bos.write(buf, 0, n);
            }
            return new String(bos.toByteArray(), StandardCharsets.UTF_8);
        } catch (Throwable t) {
            return null;
        } finally {
            if (conn != null) {
                try { conn.disconnect(); } catch (Throwable ignored) {}
            }
        }
    }

    public static void checkActivityIntent(Activity act) {
        if (act == null || act.isFinishing()) return;
        if (act instanceof RedeemActivity) return;
        Intent intent = act.getIntent();
        if (intent == null) return;
        if (intent.getBooleanExtra("her_redeem_handled", false)) return;
        Uri data = intent.getData();
        if (data == null) return;
        String host = data.getHost() == null ? "" : data.getHost().toLowerCase();
        if ("theme".equals(host) || data.getQueryParameter("d") != null) {
            intent.putExtra("her_redeem_handled", true);
            HerThemeShare.showImportThemeSheet(act, data.toString(), null);
            return;
        }
        String code = extractCodeFromInput(data.toString());
        if (code.isEmpty()) return;
        intent.putExtra("her_redeem_handled", true);
        long peer = 0L;
        try {
            String p = data.getQueryParameter("peer");
            if (p != null && !p.trim().isEmpty()) peer = Long.parseLong(p.trim());
        } catch (Throwable ignored) {}
        HerBadgesUI.showRedeemModal(act, code, peer, null);
    }
}
