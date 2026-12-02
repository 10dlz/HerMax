package her.mod;

import android.content.Context;
import android.widget.FrameLayout;

public final class ModFramesV2 {
    public static String colorName(int idx) { return ""; }
    public static FrameLayout makeFramePreviewView(Context c, int style, int sizeDp) { return new FrameLayout(c); }
    public static int resolveFrameColor(ModPrefs.Palette p, int colorIdx) { return 0; }
    public static String styleName(int style) { return ""; }
}
