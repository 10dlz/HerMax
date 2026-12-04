package her.mod;

import android.content.Context;
import android.view.View;
import android.widget.FrameLayout;

public final class ModFrames {
    public static void bindAvatarViewUid(View v, long uid) {}
    public static void invalidateCache() {}
    public static FrameLayout makeFramePreviewView(Context c, int style, int sizeDp) { return new FrameLayout(c); }
    public static String styleName(int style) { return ""; }
}
