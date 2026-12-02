package her.mod;

import android.content.Context;
import android.graphics.Typeface;
import java.io.File;
import java.io.InputStream;

public final class ModFonts {
    public static File customFontFile(Context c) { return null; }
    public static Typeface getCustomNickTypeface(Context c) { return null; }
    public static boolean hasCustomFont(Context c) { return false; }
    public static boolean importFontFromStream(Context c, InputStream is, boolean appFont) { return false; }
    public static void invalidateCache() {}
    public static String nickStyleName(int s) { return ""; }
    public static String presetName(int p) { return ""; }
    public static Typeface resolveTypeface(Context c, Typeface base, int weight) { return base; }
}
