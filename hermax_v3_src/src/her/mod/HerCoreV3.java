package her.mod;

import android.content.Context;
import android.view.View;
import android.widget.LinearLayout;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * Core reflection & entity resolution bridge for HerMax 2.5:
 * - Fixes 1-on-1 Chat Profile userId resolution across all hje delegates (fk3, fx4, d51, ltg)
 * - Eliminates per-row reflection lag during ChatsListWidget scrolling via cached Field handles
 */
public final class HerCoreV3 {

    private static volatile Field fQh3Id, fQh3Flags, fQh3Peer, fQh3Server, fQh3Title, fQh3Sub, fQh3Unread;
    private static volatile boolean qh3FieldsInitialized = false;

    private HerCoreV3() {}

    /**
     * Resolves positive userId (>0) for ALL 1-on-1 user profiles regardless of entry route
     * (Contact list, Group member tap, 1-on-1 Chat Header, Self profile), and negative
     * -serverChatId (<0) ONLY for actual multi-user groups and channels.
     */
    public static long extractProfileEntityId(Object profileScreen) {
        if (profileScreen == null) return 0L;
        try {
            Method w1 = profileScreen.getClass().getMethod("w1");
            Object vm = w1.invoke(profileScreen);
            if (vm == null) return 0L;

            long rawC = 0L;
            try {
                Field fC = vm.getClass().getField("c");
                rawC = fC.getLong(vm);
            } catch (Throwable ignored) {}

            String typeName = "";
            try {
                Field fD = vm.getClass().getField("d");
                Object dObj = fD.get(vm);
                if (dObj != null) typeName = dObj.toString();
            } catch (Throwable ignored) {}

            if ("CONTACT".equals(typeName) && rawC > 0L) {
                return rawC;
            }

            Object hje = null;
            try {
                Field fG1 = vm.getClass().getField("g1");
                hje = fG1.get(vm);
            } catch (Throwable ignored) {}

            if (hje != null) {
                Class<?> hCls = hje.getClass();
                String simple = hCls.getSimpleName();

                // 1) fk3 (ChatProfileDelegate): check synchronous v33.v() -> gs4.v() first, then fk3.i()
                if ("fk3".equals(simple)) {
                    try {
                        Method mK = hCls.getMethod("K");
                        Object v33 = mK.invoke(hje);
                        if (v33 != null) {
                            Method mPeer = v33.getClass().getMethod("v");
                            Object gs4 = mPeer.invoke(v33);
                            if (gs4 != null) {
                                Method mUid = gs4.getClass().getMethod("v");
                                long uid = (Long) mUid.invoke(gs4);
                                if (uid > 0L) return uid;
                            }
                        }
                    } catch (Throwable ignored) {}
                    try {
                        Method mI = hCls.getMethod("i");
                        long uid = (Long) mI.invoke(hje);
                        if (uid > 0L) return uid;
                    } catch (Throwable ignored) {}
                }

                // 2) fx4 (Dialog/Contact delegate): fx4.L() -> gs4.v()
                if ("fx4".equals(simple)) {
                    try {
                        Method mL = hCls.getMethod("L");
                        Object gs4 = mL.invoke(hje);
                        if (gs4 != null) {
                            Method mUid = gs4.getClass().getMethod("v");
                            long uid = (Long) mUid.invoke(gs4);
                            if (uid > 0L) return uid;
                        }
                    } catch (Throwable ignored) {}
                    try {
                        Method mP = hCls.getMethod("p");
                        long uid = (Long) mP.invoke(hje);
                        if (uid > 0L) return uid;
                    } catch (Throwable ignored) {}
                }

                // 3) d51 (Contact/Bot delegate): hje.p() is already contactId > 0
                if ("d51".equals(simple)) {
                    try {
                        Method mP = hCls.getMethod("p");
                        long uid = (Long) mP.invoke(hje);
                        if (uid > 0L) return uid;
                    } catch (Throwable ignored) {}
                }

                // 4) Real Group / Channel: extract server chat ID (<0 normalized)
                try {
                    Method mSrv = hCls.getMethod("l");
                    Object srv = mSrv.invoke(hje);
                    if (srv instanceof Long) {
                        long sid = (Long) srv;
                        if (sid != 0L) {
                            return sid > 0L ? -sid : sid;
                        }
                    }
                } catch (Throwable ignored) {}
            }

            return "CONTACT".equals(typeName) ? rawC : (rawC > 0L ? -rawC : rawC);
        } catch (Throwable ignored) {
            return 0L;
        }
    }

    /** Extracts high-resolution avatar URL from ProfileScreen's hje.j() if available. */
    public static String extractProfileAvatarUrl(Object profileScreen) {
        if (profileScreen == null) return null;
        try {
            Method w1 = profileScreen.getClass().getMethod("w1");
            Object vm = w1.invoke(profileScreen);
            if (vm == null) return null;
            Field fG1 = vm.getClass().getField("g1");
            Object hje = fG1.get(vm);
            if (hje == null) return null;
            Method mJ = hje.getClass().getMethod("j");
            Object url = mJ.invoke(hje);
            return (url instanceof String && !((String) url).isEmpty()) ? (String) url : null;
        } catch (Throwable t) {
            return null;
        }
    }

    public static long resolveHeaderGroupServerId(Context ctx, Object chatObj) {
        if (chatObj == null) return 0L;
        try {
            // Also check if 1-on-1 chat has peer contactId first? Keep group server ID negative/raw as expected by ModCore
            Method mA = chatObj.getClass().getMethod("A");
            Object res = mA.invoke(chatObj);
            if (res instanceof Long) {
                long sid = (Long) res;
                if (sid != 0L) {
                    HerBadgesV3.setLastViewedChatId(ctx, sid);
                }
                return sid;
            }
        } catch (Throwable ignored) {}
        return 0L;
    }

    public static void ensureQh3Cached(Class<?> cls) {
        if (qh3FieldsInitialized || cls == null) return;
        try { fQh3Id = cls.getField("a"); } catch (Throwable ignored) {}
        try { fQh3Flags = cls.getField("u"); } catch (Throwable ignored) {}
        try { fQh3Peer = cls.getField("r"); } catch (Throwable ignored) {}
        try { fQh3Server = cls.getField("v"); } catch (Throwable ignored) {}
        try { fQh3Title = cls.getField("c"); } catch (Throwable ignored) {}
        try { fQh3Sub = cls.getField("f"); } catch (Throwable ignored) {}
        try { fQh3Unread = cls.getField("j"); } catch (Throwable ignored) {}
        qh3FieldsInitialized = true;
    }

    public static long getQh3ChatId(Object qh3) {
        if (qh3 == null) return 0L;
        ensureQh3Cached(qh3.getClass());
        try { return fQh3Id != null ? fQh3Id.getLong(qh3) : 0L; } catch (Throwable t) { return 0L; }
    }

    public static long getQh3Flags(Object qh3) {
        if (qh3 == null) return 0L;
        ensureQh3Cached(qh3.getClass());
        try { return fQh3Flags != null ? fQh3Flags.getLong(qh3) : 0L; } catch (Throwable t) { return 0L; }
    }

    public static long getQh3PeerId(Object qh3) {
        if (qh3 == null) return 0L;
        ensureQh3Cached(qh3.getClass());
        try {
            Object v = fQh3Peer != null ? fQh3Peer.get(qh3) : null;
            return v instanceof Long ? (Long) v : 0L;
        } catch (Throwable t) { return 0L; }
    }

    public static int getQh3Unread(Object qh3) {
        if (qh3 == null) return 0;
        ensureQh3Cached(qh3.getClass());
        try { return fQh3Unread != null ? fQh3Unread.getInt(qh3) : 0; } catch (Throwable t) { return 0; }
    }

    public static String getQh3Title(Object qh3) {
        if (qh3 == null) return "";
        ensureQh3Cached(qh3.getClass());
        try {
            Object v = fQh3Title != null ? fQh3Title.get(qh3) : null;
            return v != null ? v.toString() : "";
        } catch (Throwable t) { return ""; }
    }

    public static String getQh3Subtitle(Object qh3) {
        if (qh3 == null) return "";
        ensureQh3Cached(qh3.getClass());
        try {
            Object v = fQh3Sub != null ? fQh3Sub.get(qh3) : null;
            return v != null ? v.toString() : "";
        } catch (Throwable t) { return ""; }
    }

    public static CharSequence decorateNonDmListTitle(Context ctx, Object qh3Obj, CharSequence baseTitle) {
        if (ctx == null || qh3Obj == null || baseTitle == null) return baseTitle;
        try {
            ensureQh3Cached(qh3Obj.getClass());
            long serverId = 0L;
            if (fQh3Server != null) {
                Object vObj = fQh3Server.get(qh3Obj);
                if (vObj instanceof Long) serverId = (Long) vObj;
            }
            if (serverId == 0L) return baseTitle;

            ModCloud.scheduleFetchPeer(ctx, serverId);
            if (!HerBadgesV3.hasAnyBadges(ctx, serverId, false, 0)) {
                return baseTitle;
            }
            return ModBadges.decorateName(ctx, baseTitle, serverId, false, 0);
        } catch (Throwable ignored) {
            return baseTitle;
        }
    }

    public static void attachProfileBadgesView(Context ctx, LinearLayout container, long entityId, boolean isSelf) {
        if (ctx == null || container == null || (entityId == 0L && !isSelf)) return;
        try {
            View strip = HerBadgesUI.buildProfileBadgesStrip(ctx, entityId, isSelf);
            if (strip == null) return;
            if (container.getChildCount() > 0) {
                container.addView(DuotoneUI.spacer(ctx, 1, 8));
            }
            container.addView(strip);
        } catch (Throwable ignored) {}
    }
}
