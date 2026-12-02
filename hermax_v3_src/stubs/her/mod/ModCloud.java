package her.mod;

import android.content.Context;

public final class ModCloud {
    public static void ensureLoaded(Context c) {}
    public static void fetchKnownPeersAsync(Context c) {}
    public static void fetchPeerBlocking(Context c, long peerId) {}
    public static String getPeerPreviewUrl(Context c, long peerId, boolean self) { return ""; }
    public static String getStatusText() { return ""; }
    public static int getUserFrameColor(Context c, long peerId, boolean self) { return 0; }
    public static int getUserNickColor(Context c, long peerId, boolean self) { return 0; }
    public static String getUserVibe(Context c, long peerId, boolean self) { return ""; }
    public static String httpRequest(String method, String url, String body) { return null; }
    public static void init(Context c) {}
    public static void pushOwnerGrantAsync(Context c, long peerId, int mask, Runnable cb) {}
    public static void scheduleFetchPeer(Context c, long peerId) {}
    public static void uploadSelfStateAsync(Context c, boolean forceToast) {}
}
