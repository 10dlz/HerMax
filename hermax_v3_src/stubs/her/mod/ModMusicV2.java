package her.mod;

import android.content.Context;
import android.view.View;

public final class ModMusicV2 {
    public static void applyTrackToProfile(Context c, String title, String artist, String previewUrl) {}
    public static boolean isStreamingUrl(String s) { return false; }
    public static void stopStream() {}
    public static void toggleStreamPreview(Context c, String url, Runnable onStateChanged) {}
    public static void wirePeerCard(Context c, View card, long peerId, ModBadges.PeerMeta meta) {}
}
