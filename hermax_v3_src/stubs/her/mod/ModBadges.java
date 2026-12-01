package her.mod;

import android.content.Context;
import java.util.concurrent.ConcurrentHashMap;

public final class ModBadges {
    public static final ConcurrentHashMap<Long, Integer> OFFICIAL_BADGES = new ConcurrentHashMap<>();
    public static CharSequence decorateName(Context c, CharSequence s, long u, boolean self, int sz) { return s; }
    public static void ensureLoaded(Context c) {}
    public static int getBadgesForUser(Context c, long uid, boolean self) { return 0; }
    public static long getSelfUserId(Context c) { return 0L; }
    public static void invalidateCache() {}
    public static int redeemToken(Context c, String tok) { return 0; }
}

