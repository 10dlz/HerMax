package her.mod;

import android.content.Context;
import android.view.View;
import android.widget.LinearLayout;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

public final class HerCoreV3 {

    private HerCoreV3() {}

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

            // LOCAL_CHAT / SERVER_CHAT -> extract server chat/group/channel ID via vm.g1.l()
            try {
                Field fG1 = vm.getClass().getField("g1");
                Object hje = fG1.get(vm);
                if (hje != null) {
                    try {
                        Method mL = hje.getClass().getMethod("l");
                        Object srv = mL.invoke(hje);
                        if (srv instanceof Long) {
                            long sid = (Long) srv;
                            if (sid != 0L) return sid;
                        }
                    } catch (Throwable ignored) {}
                }
            } catch (Throwable ignored) {}

            return rawC;
        } catch (Throwable ignored) {
            return 0L;
        }
    }

    public static long resolveHeaderGroupServerId(Context ctx, Object chatObj) {
        if (chatObj == null) return 0L;
        try {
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

    public static CharSequence decorateNonDmListTitle(Context ctx, Object qh3Obj, CharSequence baseTitle) {
        if (ctx == null || qh3Obj == null || baseTitle == null) return baseTitle;
        try {
            long serverId = 0L;
            try {
                Field fV = qh3Obj.getClass().getField("v");
                Object vObj = fV.get(qh3Obj);
                if (vObj instanceof Long) serverId = (Long) vObj;
            } catch (Throwable ignored) {}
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
