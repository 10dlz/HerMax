package her.mod;

import android.content.Context;
import java.util.concurrent.ConcurrentHashMap;

public final class ModStreaks {
    public static final class StreakState {
        public long inDay = -1L;
        public long outDay = -1L;
        public long lastMutual = -1L;
        public int streak = 0;
    }

    public static final ConcurrentHashMap<Long, StreakState> STATE_CACHE = new ConcurrentHashMap<>();
    public static int countActiveStreaks(Context c) { return 0; }
    public static void ensureLoaded(Context c) {}
    public static boolean forceDeveloperStart(Context c, long peerId, boolean hot) { return false; }
    public static int getActiveStreak(Context c, long peerId, boolean dmOnly) { return 0; }
    public static int getRawStreakDays(Context c, long peerId, boolean dmOnly) { return 0; }
    public static void invalidateCache() {}
    public static long todayEpochDay() { return 0L; }
}
