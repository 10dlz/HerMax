package her.mod;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.widget.Toast;

public class RedeemActivity extends Activity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        handleIntent(getIntent());
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        handleIntent(intent);
    }

    private void handleIntent(Intent intent) {
        ModBadges.ensureLoaded(this);
        HerBadgesV3.ensureLoaded(this);

        Uri data = intent != null ? intent.getData() : null;
        String code = "";
        long peer = 0L;
        if (data != null) {
            String q = data.getQueryParameter("code");
            if (q != null) code = q.trim();
            String p = data.getQueryParameter("peer");
            if (p != null && !p.trim().isEmpty()) {
                try {
                    peer = Long.parseLong(p.trim());
                } catch (Throwable ignored) {}
            }
        }
        if (code.isEmpty() && intent != null) {
            String ex = intent.getStringExtra("code");
            if (ex != null) code = ex.trim();
        }
        if (code.isEmpty()) {
            Toast.makeText(this, "Не найден код активации в ссылке", Toast.LENGTH_SHORT).show();
            finish();
            return;
        }
        HerBadgesUI.showRedeemModal(this, code, peer, new Runnable() {
            @Override
            public void run() {
                if (!isFinishing()) {
                    finish();
                }
            }
        });
    }
}
