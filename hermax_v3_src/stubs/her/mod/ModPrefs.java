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
    public static boolean getBool(Context c, String k, boolean d) { return d; }
    public static int getCardAlpha(Context c) { return 255; }
    public static int getConfigVersion() { return 1; }
    public static long getLong(Context c, String k, long d) { return d; }
    public static String getStr(Context c, String k, String d) { return d; }
    public static Palette palette(Context c) { return null; }
    public static SharedPreferences prefs(Context c) { return null; }
    public static void putBool(Context c, String k, boolean v) {}
    public static void putLong(Context c, String k, long v) {}
    public static void putStr(Context c, String k, String v) {}
}
