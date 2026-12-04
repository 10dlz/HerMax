package her.mod;

import android.content.Context;
import java.util.concurrent.ConcurrentHashMap;

public final class ModBadges {
    public static final class PeerMeta {
        public volatile int badgeMask;
        public volatile int frameStyle;
        public volatile String musicArtist;
        public volatile int musicIcon;
        public volatile String musicTitle;
        public volatile long updatedAtMs;

        public PeerMeta(int b, int f, int mi, String mt, String ma, long ts) {
            this.badgeMask = b;
            this.frameStyle = f;
            this.musicIcon = mi;
            this.musicTitle = mt == null ? "" : mt;
            this.musicArtist = ma == null ? "" : ma;
            this.updatedAtMs = ts;
        }
    }

    public static final ConcurrentHashMap<Long, Integer> OFFICIAL_BADGES = new ConcurrentHashMap<>();
    public static CharSequence decorateName(Context c, CharSequence s, long u, boolean self, int sz) { return s; }
    public static void ensureLoaded(Context c) {}
    public static int getBadgesForUser(Context c, long uid, boolean self) { return 0; }
    public static PeerMeta getPeerMeta(Context c, long uid) { return null; }
    public static long getSelfUserId(Context c) { return 0L; }
    public static void invalidateCache() {}
    public static int redeemToken(Context c, String tok) { return 0; }
}
