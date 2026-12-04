package her.mod;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.view.View;
import android.view.Window;

public class RedeemActivity extends Activity {
    private boolean launchedModal = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        try { requestWindowFeature(Window.FEATURE_NO_TITLE); } catch (Throwable ignored) {}
        super.onCreate(savedInstanceState);
        try {
            if (getActionBar() != null) getActionBar().hide();
        } catch (Throwable ignored) {}
        try {
            Window w = getWindow();
            if (w != null) {
                w.setBackgroundDrawable(new ColorDrawable(0x880B0C0E));
                w.setStatusBarColor(Color.TRANSPARENT);
                w.setNavigationBarColor(Color.TRANSPARENT);
            }
        } catch (Throwable ignored) {}
        View bg = new View(this);
        bg.setBackgroundColor(Color.TRANSPARENT);
        setContentView(bg);
        handleIntent(getIntent());
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        launchedModal = false;
        handleIntent(intent);
    }

    private void handleIntent(Intent intent) {
        if (launchedModal) return;
        launchedModal = true;
        String rawCode = "";
        long targetPeer = 0L;
        if (intent != null && intent.getData() != null) {
            Uri uri = intent.getData();
            String host = uri.getHost() == null ? "" : uri.getHost().toLowerCase();
            if ("theme".equals(host) || uri.getQueryParameter("d") != null) {
                HerThemeShare.showImportThemeSheet(this, uri.toString(), new Runnable() {
                    @Override
                    public void run() {
                        if (!isFinishing()) finish();
                    }
                });
                return;
            }
            rawCode = HerBadgesV3.extractCodeFromInput(uri.toString());
            try {
                String p = uri.getQueryParameter("peer");
                if (p != null && !p.trim().isEmpty()) {
                    targetPeer = Long.parseLong(p.trim());
                }
            } catch (Throwable ignored) {}
        }
        if (rawCode.isEmpty() && intent != null) {
            String extra = intent.getStringExtra("code");
            if (extra != null) rawCode = HerBadgesV3.extractCodeFromInput(extra);
        }
        HerBadgesUI.showRedeemModal(this, rawCode, targetPeer, new Runnable() {
            @Override
            public void run() {
                if (!isFinishing()) finish();
            }
        });
    }
}
