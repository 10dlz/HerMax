package her.mod;

import android.content.Context;
import java.util.Collections;
import java.util.List;

public final class ModAyu {
    public static final class ArchiveEntry {
        public final long chatId;
        public final String kind;
        public final long localId;
        public final String newText;
        public final long senderUid;
        public final long serverId;
        public final String text;
        public final long timeMs;

        public ArchiveEntry(String kind, long chatId, long localId, long serverId,
                            long senderUid, long timeMs, String text, String newText) {
            this.kind = kind;
            this.chatId = chatId;
            this.localId = localId;
            this.serverId = serverId;
            this.senderUid = senderUid;
            this.timeMs = timeMs;
            this.text = text == null ? "" : text;
            this.newText = newText == null ? "" : newText;
        }
    }

    public static void clearArchive(Context c) {}
    public static String decorateRenderedText(Object o, String s) { return s; }
    public static void ensureLoaded(Context c) {}
    public static int filterJpegQuality(int q) { return q; }
    public static List<ArchiveEntry> getArchiveSnapshot(Context c) { return Collections.emptyList(); }
    public static boolean interceptDeleteList(long chatId, List<?> ids) { return false; }
    public static boolean isAntiDelete(Context c) { return true; }
    public static boolean isAntiEdit(Context c) { return true; }
    public static boolean isNoListen(Context c) { return false; }
    public static boolean isOrigMedia(Context c) { return true; }
    public static void openArchiveScreen(Context c) {}
}
