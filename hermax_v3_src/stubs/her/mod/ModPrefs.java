package her.mod;

import android.content.Context;
import android.content.SharedPreferences;

public final class ModPrefs {
    public static final class Palette {
        public final int accent;
        public final int accentSoft;
        public final int bg;
        public final boolean dark;
        public final int flameBg;
        public final int flameInk;
        public final int ink;
        public final int inkMuted;
        public final int onAccent;
        public final int surface;
        public final int surfaceAlt;

        public Palette(boolean z, int i1, int i2, int i3, int i4, int i5, int i6, int i7, int i8, int i9, int i10) {
            this.dark = z;
            this.bg = i1;
            this.surface = i2;
            this.surfaceAlt = i3;
            this.accent = i4;
            this.accentSoft = i5;
            this.onAccent = i6;
            this.ink = i7;
            this.inkMuted = i8;
            this.flameBg = i9;
            this.flameInk = i10;
        }
    }

    public static int applyAlpha(int color, int alpha) { return color; }
    public static void bumpConfigVersion() {}
    public static Context ctx(Context c) { return c; }
    public static int getBarStyle(Context c) { return 0; }
    public static boolean getBool(Context c, String k, boolean d) { return d; }
    public static int getBubbleRadiusDp(Context c) { return 20; }
    public static int getCardAlpha(Context c) { return 255; }
    public static int getCardRadiusDp(Context c) { return 24; }
    public static int getConfigVersion() { return 1; }
    public static int getFontPreset(Context c) { return 0; }
    public static int getFontScale(Context c) { return 100; }
    public static int getFontWeight(Context c) { return 400; }
    public static int getFrameStyle(Context c) { return 1; }
    public static int getInt(Context c, String k, int d) { return d; }
    public static long getLong(Context c, String k, long d) { return d; }
    public static boolean getModFlag(Context c, String k) { return false; }
    public static int getMusicIcon(Context c) { return 0; }
    public static int getNickStyle(Context c) { return 0; }
    public static int getPaddingMode(Context c) { return 0; }
    public static String getStr(Context c, String k, String d) { return d; }
    public static String getThemeMode(Context c) { return "pixel"; }
    public static boolean isBypassVpnFast() { return true; }
    public static boolean isDarkMode(Context c) { return true; }
    public static boolean isFramesEnabled(Context c) { return true; }
    public static SharedPreferences modsPrefs(Context c) { return null; }
    public static Palette palette(Context c) { return null; }
    public static SharedPreferences prefs(Context c) { return null; }
    public static void putBool(Context c, String k, boolean v) {}
    public static void putInt(Context c, String k, int v) {}
    public static void putLong(Context c, String k, long v) {}
    public static void putStr(Context c, String k, String v) {}
    public static boolean reduceAnim(Context c) { return false; }
    public static void resetAllModSettings(Context c) {}
    public static void setModFlag(Context c, String k, boolean v) {}
}
