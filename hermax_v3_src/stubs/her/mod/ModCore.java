package her.mod;

import android.content.Context;
import android.graphics.Typeface;
import android.view.View;

public final class ModCore {
    public static void attachProfileUI(Object screen, View root) {}
    public static long cleanAppCache(Context c) { return 0L; }
    public static void consumeRecreateIfNeeded(android.app.Activity a) {}
    public static void copyToClipboard(Context c, String label, String text, String toastMsg) {}
    public static void invalidateTitleCache() {}
    public static boolean isBypassVpn() { return true; }
    public static void markNeedsRecreate() {}
    public static long measureCacheBytes(Context c) { return 0L; }
    public static void onOfflineToggled(Context c, boolean offline) {}
    public static void openSettings(Context c) {}
    public static Typeface resolveTypeface(Context c, Typeface orig, int weight) { return orig; }
    public static long scalePackedDimen(long v) { return v; }
    public static boolean shouldHideTyping() { return false; }
    public static void styleBottomBar(View v) {}
}
