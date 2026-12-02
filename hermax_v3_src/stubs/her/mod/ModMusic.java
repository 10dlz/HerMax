package her.mod;

import android.content.Context;
import android.net.Uri;
import android.widget.LinearLayout;
import java.util.Collections;
import java.util.List;

public final class ModMusic {
    public static final class TrackItem {
        public String artist;
        public int iconIdx;
        public String path;
        public String title;

        public TrackItem(String title, String artist, String path, int iconIdx) {
            this.title = title;
            this.artist = artist;
            this.path = path;
            this.iconIdx = iconIdx;
        }
    }

    public static LinearLayout createMusicCard(Context c, boolean self, Runnable onChanged) { return null; }
    public static TrackItem currentTrack(Context c) { return null; }
    public static int getActiveIndex(Context c, int size) { return 0; }
    public static List<TrackItem> getPlaylist(Context c) { return Collections.emptyList(); }
    public static String iconName(int idx) { return ""; }
    public static boolean importTrack(Context c, Uri uri) { return false; }
    public static boolean isPlaying() { return false; }
    public static void removeActiveTrack(Context c) {}
    public static void selectTrack(Context c, int idx) {}
    public static void stepTrack(Context c, int delta) {}
    public static void stop() {}
    public static boolean togglePlay(Context c) { return false; }
    public static void updateCurrentMeta(Context c, String title, String artist, int iconIdx) {}
}
