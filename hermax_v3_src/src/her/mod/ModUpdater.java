package her.mod;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.lang.reflect.Method;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * Clean Material You 3 OTA Updater for HerMax using HerSheet (zero white AlertDialogs).
 * Checks HerStore catalog / version.json and GitHub Releases API, downloads & verifies SHA-256.
 */
public final class ModUpdater {
    public static final String BASE_APP_VERSION = "26.34.1";
    public static final int MOD_VERSION_CODE = 260;
    public static final String MOD_VERSION_NAME = "2.6.0";

    public static final String MANIFEST_URL = "https://herstore.pages.dev/hermax/version.json";
    public static final String CATALOG_URL = "https://herstore.pages.dev/catalog.json";
    public static final String GITHUB_API_URL = "https://api.github.com/repos/10dlz/HerMax/releases/latest";
    public static final String DEFAULT_APK_URL = "https://github.com/10dlz/HerMax/releases/latest/download/HerMax.apk";
    public static final String SITE_URL = "https://herstore.pages.dev/#app=hermax";
    public static final String TELEGRAM_URL = "https://t.me/HerDlz10";

    public static final class UpdateInfo {
        public String abiLabel = "";
        public String apkUrl = "";
        public String baseVersion = BASE_APP_VERSION;
        public final List<String> changelog = new ArrayList<>();
        public boolean force;
        public int minSupportedCode;
        public String mirrorUrl = "";
        public int modVersionCode;
        public String modVersionName = "";
        public String pageUrl = SITE_URL;
        public String publishedAt = "";
        public String sha256 = "";
        public String sizeMb = "";
        public String subtitle = "";
        public String telegramUrl = TELEGRAM_URL;
        public String title = "";
    }

    public static String getDevicePrimaryAbi() {
        try {
            if (Build.VERSION.SDK_INT >= 21 && Build.SUPPORTED_ABIS != null) {
                for (String abi : Build.SUPPORTED_ABIS) {
                    if ("arm64-v8a".equalsIgnoreCase(abi)) return "arm64-v8a";
                    if ("armeabi-v7a".equalsIgnoreCase(abi)) return "armeabi-v7a";
                }
            }
            @SuppressWarnings("deprecation")
            String cpuAbi = Build.CPU_ABI;
            if ("arm64-v8a".equalsIgnoreCase(cpuAbi)) return "arm64-v8a";
            if ("armeabi-v7a".equalsIgnoreCase(cpuAbi) || "armeabi".equalsIgnoreCase(cpuAbi)) return "armeabi-v7a";
        } catch (Throwable ignored) {}
        return "universal";
    }

    private static void applyBestVariant(JSONObject root, UpdateInfo info) {
        if (root == null || info == null) return;
        String rootMirror = root.optString("mirrorUrl", "").trim();
        if (!rootMirror.isEmpty()) info.mirrorUrl = rootMirror;
        String abi = getDevicePrimaryAbi();
        info.abiLabel = "universal";

        JSONObject vObj = null;
        JSONObject variantsObj = root.optJSONObject("variants");
        if (variantsObj != null) {
            vObj = variantsObj.optJSONObject(abi);
            if (vObj == null && !"universal".equals(abi)) {
                vObj = variantsObj.optJSONObject("universal");
            }
        }
        if (vObj == null) {
            JSONArray variantsArr = root.optJSONArray("variants");
            if (variantsArr != null) {
                for (int i = 0; i < variantsArr.length(); i++) {
                    JSONObject item = variantsArr.optJSONObject(i);
                    if (item != null && abi.equalsIgnoreCase(item.optString("abi", "").trim())) {
                        vObj = item;
                        break;
                    }
                }
            }
        }

        if (vObj != null) {
            String vUrl = vObj.optString("apkUrl", vObj.optString("url", "")).trim();
            if (!vUrl.isEmpty()) {
                if (!vUrl.equals(info.apkUrl) && info.mirrorUrl.isEmpty() && !info.apkUrl.isEmpty()) {
                    info.mirrorUrl = info.apkUrl;
                }
                info.apkUrl = vUrl;
                info.abiLabel = vObj.optString("abi", abi).trim();
                String vSha = vObj.optString("sha256", "").trim();
                info.sha256 = vSha.length() == 64 ? vSha : "";
                String vSize = vObj.optString("sizeMb", "").trim();
                if (!vSize.isEmpty()) info.sizeMb = vSize;
                else {
                    long bytes = vObj.optLong("size", 0L);
                    if (bytes > 0L) info.sizeMb = String.format(Locale.US, "%.1f МБ", bytes / 1048576.0f);
                }
            }
            String vm = vObj.optString("mirrorUrl", "").trim();
            if (!vm.isEmpty()) info.mirrorUrl = vm;
        }
    }

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService POOL = Executors.newSingleThreadExecutor();
    private static final AtomicBoolean CHECK_IN_FLIGHT = new AtomicBoolean(false);
    private static volatile boolean dialogShowing = false;
    private static volatile UpdateInfo pendingInstallInfo = null;

    private ModUpdater() {}

    public static void maybeAutoCheck(final Activity act) {
        if (act == null || act.isFinishing()) return;
        Context ctx = ModPrefs.ctx(act);
        if (ctx == null || !ModPrefs.getBool(ctx, "auto_update", true)) return;
        long last = ModPrefs.getLong(ctx, "update_last_check_ts", 0L);
        if (last > 0L && (System.currentTimeMillis() - last) < 6 * 3600_000L) return;
        runCheckAsync(act, false);
    }

    public static void checkManual(Activity act) {
        if (act == null || act.isFinishing()) return;
        Toast.makeText(act, "Проверяем обновления...", Toast.LENGTH_SHORT).show();
        runCheckAsync(act, true);
    }

    public static void onActivityResumed(Activity act) {
        if (act == null || act.isFinishing()) return;
        if (act instanceof SettingsActivity || act instanceof RedeemActivity) return;
        UpdateInfo pending = pendingInstallInfo;
        if (pending != null && Build.VERSION.SDK_INT >= 26) {
            try {
                if (act.getPackageManager().canRequestPackageInstalls()) {
                    pendingInstallInfo = null;
                    File f = new File(updatesDir(act), "HerMax-update.apk");
                    if (f.exists()) {
                        launchApkInstaller(act, f);
                        return;
                    }
                }
            } catch (Throwable ignored) {}
        }
        maybeAutoCheck(act);
    }

    public static void cleanUpdatesDir(Context ctx) {
        try {
            File dir = updatesDir(ctx);
            if (dir != null && dir.exists()) {
                File[] files = dir.listFiles();
                if (files != null) {
                    for (File f : files) {
                        if (f != null && f.isFile()) f.delete();
                    }
                }
            }
        } catch (Throwable ignored) {}
    }

    public static void openUrl(Context ctx, String url) {
        if (ctx == null || url == null || url.trim().isEmpty()) return;
        try {
            Intent i = new Intent(Intent.ACTION_VIEW, Uri.parse(url.trim()));
            if (!(ctx instanceof Activity)) i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(i);
        } catch (Throwable t) {
            Toast.makeText(ctx, "Не удалось открыть ссылку", Toast.LENGTH_SHORT).show();
        }
    }

    private static void runCheckAsync(final Activity act, final boolean manual) {
        if (!CHECK_IN_FLIGHT.compareAndSet(false, true)) return;
        final Context ctx = ModPrefs.ctx(act);
        POOL.execute(new Runnable() {
            @Override
            public void run() {
                UpdateInfo info = null;
                try {
                    info = fetchBestUpdateInfo();
                    if (ctx != null && info != null) {
                        ModPrefs.putLong(ctx, "update_last_check_ts", System.currentTimeMillis());
                    }
                } catch (Throwable ignored) {}
                final UpdateInfo result = info;
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        CHECK_IN_FLIGHT.set(false);
                        if (act.isFinishing() || act.isDestroyed()) return;
                        if (result == null) {
                            if (manual) Toast.makeText(act, "Не удалось получить версию с HerStore", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        if (result.modVersionCode <= MOD_VERSION_CODE && compareSemver(result.modVersionName, MOD_VERSION_NAME) <= 0) {
                            if (manual) Toast.makeText(act, "У вас актуальная версия HerMax " + MOD_VERSION_NAME, Toast.LENGTH_SHORT).show();
                            return;
                        }
                        if (!manual && !result.force) {
                            int disCode = ModPrefs.getInt(ctx, "update_dismissed_code", 0);
                            long disTs = ModPrefs.getLong(ctx, "update_dismissed_ts", 0L);
                            if (disCode == result.modVersionCode && (System.currentTimeMillis() - disTs) < 24 * 3600_000L) {
                                return;
                            }
                        }
                        showUpdateModal(act, result, manual);
                    }
                });
            }
        });
    }

    private static UpdateInfo fetchBestUpdateInfo() {
        // 1. Try HerStore catalog.json (primary single source of truth)
        String catRaw = httpGet(CATALOG_URL);
        if (catRaw != null && !catRaw.isEmpty()) {
            UpdateInfo info = parseCatalogHerMax(catRaw);
            if (info != null && (!info.modVersionName.isEmpty() || info.modVersionCode > 0)) return info;
        }
        // 2. Fallback hermax/version.json
        String verRaw = httpGet(MANIFEST_URL);
        if (verRaw != null && !verRaw.isEmpty()) {
            UpdateInfo info = parseManifest(verRaw);
            if (info != null) return info;
        }
        // 3. Fallback GitHub Releases latest
        String ghRaw = httpGet(GITHUB_API_URL);
        if (ghRaw != null && !ghRaw.isEmpty()) {
            return parseGithubRelease(ghRaw);
        }
        return null;
    }

    private static UpdateInfo parseCatalogHerMax(String raw) {
        try {
            JSONObject root = new JSONObject(raw);
            JSONArray apps = root.optJSONArray("apps");
            if (apps == null) return null;
            for (int i = 0; i < apps.length(); i++) {
                JSONObject a = apps.optJSONObject(i);
                if (a != null && "hermax".equalsIgnoreCase(a.optString("id", ""))) {
                    UpdateInfo info = new UpdateInfo();
                    info.modVersionName = a.optString("version", "").trim();
                    info.modVersionCode = versionNameToCode(info.modVersionName);
                    info.baseVersion = a.optString("baseVersion", BASE_APP_VERSION);
                    info.apkUrl = a.optString("apkUrl", DEFAULT_APK_URL);
                    info.sha256 = a.optString("sha256", "");
                    info.sizeMb = a.optString("sizeMb", "");
                    applyBestVariant(a, info);
                    info.title = "Доступен HerMax " + info.modVersionName;
                    info.subtitle = "База " + info.baseVersion + " · " + a.optString("publishedAt", "");
                    JSONArray ch = a.optJSONArray("changelog");
                    if (ch != null && ch.length() > 0) {
                        JSONObject latest = ch.optJSONObject(0);
                        if (latest != null) {
                            JSONArray items = latest.optJSONArray("items");
                            if (items != null) {
                                for (int k = 0; k < items.length(); k++) {
                                    String line = items.optString(k, "").trim();
                                    if (!line.isEmpty()) info.changelog.add(line);
                                }
                            }
                        }
                    }
                    return info;
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static UpdateInfo parseManifest(String raw) {
        try {
            JSONObject obj = new JSONObject(raw);
            UpdateInfo info = new UpdateInfo();
            info.modVersionName = obj.optString("modVersionName", obj.optString("version", "")).trim();
            info.modVersionCode = obj.optInt("modVersionCode", versionNameToCode(info.modVersionName));
            info.baseVersion = obj.optString("baseVersion", BASE_APP_VERSION);
            info.apkUrl = obj.optString("apkUrl", obj.optString("url", DEFAULT_APK_URL));
            info.sha256 = obj.optString("sha256", "");
            info.sizeMb = obj.optString("sizeMb", "");
            applyBestVariant(obj, info);
            info.force = obj.optBoolean("force", false);
            info.title = obj.optString("title", "HerMax " + info.modVersionName);
            info.subtitle = obj.optString("subtitle", "Сборка от HerStore");
            JSONArray arr = obj.optJSONArray("changelog");
            if (arr != null) {
                for (int i = 0; i < arr.length(); i++) {
                    String s = arr.optString(i, "").trim();
                    if (!s.isEmpty()) info.changelog.add(s);
                }
            }
            return info;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static UpdateInfo parseGithubRelease(String raw) {
        try {
            JSONObject obj = new JSONObject(raw);
            String tag = obj.optString("tag_name", "").replaceAll("[^0-9.]", "");
            if (tag.isEmpty()) return null;
            UpdateInfo info = new UpdateInfo();
            info.modVersionName = tag;
            info.modVersionCode = versionNameToCode(tag);
            info.title = "Доступен HerMax " + tag;
            info.subtitle = "Релиз GitHub";
            String targetAbi = getDevicePrimaryAbi();
            info.abiLabel = "universal";
            info.apkUrl = DEFAULT_APK_URL;
            JSONArray assets = obj.optJSONArray("assets");
            if (assets != null) {
                String fallbackUrl = "";
                String fallbackSize = "";
                for (int i = 0; i < assets.length(); i++) {
                    JSONObject as = assets.optJSONObject(i);
                    if (as == null) continue;
                    String aname = as.optString("name", "");
                    if (!aname.endsWith(".apk")) continue;
                    String aurl = as.optString("browser_download_url", "");
                    long sz = as.optLong("size", 0L);
                    String szStr = sz > 0L ? String.format(Locale.US, "%.1f МБ", sz / 1048576.0f) : "";
                    if (!"universal".equals(targetAbi) && aname.contains(targetAbi) && !aurl.isEmpty()) {
                        info.apkUrl = aurl;
                        info.abiLabel = targetAbi;
                        if (!szStr.isEmpty()) info.sizeMb = szStr;
                    } else if (!aname.contains("arm64-v8a") && !aname.contains("armeabi-v7a") && fallbackUrl.isEmpty() && !aurl.isEmpty()) {
                        fallbackUrl = aurl;
                        fallbackSize = szStr;
                    } else if (fallbackUrl.isEmpty() && !aurl.isEmpty()) {
                        fallbackUrl = aurl;
                        fallbackSize = szStr;
                    }
                }
                if ("universal".equals(info.abiLabel) && !fallbackUrl.isEmpty()) {
                    info.apkUrl = fallbackUrl;
                    if (info.sizeMb.isEmpty()) info.sizeMb = fallbackSize;
                } else if (!fallbackUrl.isEmpty() && !fallbackUrl.equals(info.apkUrl)) {
                    info.mirrorUrl = fallbackUrl;
                }
            }
            String body = obj.optString("body", "");
            if (!body.isEmpty()) {
                for (String ln : body.split("\n")) {
                    String clean = ln.replaceFirst("^[-*•\\s]+", "").trim();
                    if (!clean.isEmpty()) info.changelog.add(clean);
                    if (info.changelog.size() >= 6) break;
                }
            }
            return info;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static void showUpdateModal(final Activity act, final UpdateInfo info, boolean manual) {
        if (dialogShowing) return;
        dialogShowing = true;
        final HerTheme theme = HerTheme.resolve(act);
        float d = act.getResources().getDisplayMetrics().density;

        final Dialog dlg = HerSheet.createDialog(act, true);
        dlg.setOnDismissListener(new android.content.DialogInterface.OnDismissListener() {
            @Override
            public void onDismiss(android.content.DialogInterface dialog) {
                dialogShowing = false;
                if (!info.force) {
                    ModPrefs.putInt(act, "update_dismissed_code", info.modVersionCode);
                    ModPrefs.putLong(act, "update_dismissed_ts", System.currentTimeMillis());
                }
            }
        });

        LinearLayout sheet = HerSheet.makeSheetSurface(act, theme, true);
        String metaLine = (!info.subtitle.isEmpty() ? info.subtitle + " · " : "")
                + (!info.abiLabel.isEmpty() ? info.abiLabel + " · " : "")
                + (!info.sizeMb.isEmpty() ? info.sizeMb : "APK");
        HerSheet.addHeader(sheet, theme,
                !info.title.isEmpty() ? info.title : ("Доступен HerMax " + info.modVersionName),
                metaLine);

        if (!info.changelog.isEmpty()) {
            StringBuilder sb = new StringBuilder();
            for (String s : info.changelog) sb.append("• ").append(HerDialogs.cleanVibeText(s)).append("\n");
            TextView logTv = new TextView(act);
            logTv.setText(sb.toString().trim());
            logTv.setTextColor(theme.textPrimary);
            logTv.setTextSize(13f);
            logTv.setLineSpacing(0f, 1.3f);
            logTv.setPadding(Math.round(13 * d), Math.round(11 * d), Math.round(13 * d), Math.round(11 * d));
            logTv.setBackground(HerShapes.squircleCard(theme.surfaceElevated, theme.strokeSubtle, Math.max(2, Math.round(1f * d)), 16 * d));
            LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            llp.bottomMargin = Math.round(12 * d);
            sheet.addView(logTv, llp);
        }

        final ProgressBar pb = new ProgressBar(act, null, android.R.attr.progressBarStyleHorizontal);
        pb.setMax(100);
        pb.setVisibility(View.GONE);
        LinearLayout.LayoutParams pblp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        pblp.bottomMargin = Math.round(6 * d);
        sheet.addView(pb, pblp);

        final TextView progTv = new TextView(act);
        progTv.setTextColor(theme.textSecondary);
        progTv.setTextSize(12.5f);
        progTv.setVisibility(View.GONE);
        LinearLayout.LayoutParams ptlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ptlp.bottomMargin = Math.round(10 * d);
        sheet.addView(progTv, ptlp);

        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        TextView siteBtn = HerSheet.makePillBtn(act, theme, "HerStore", 0, new View.OnClickListener() {
            @Override public void onClick(View v) { openUrl(act, info.pageUrl); }
        });
        LinearLayout.LayoutParams sb1 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        sb1.rightMargin = Math.round(8 * d);
        row.addView(siteBtn, sb1);

        final TextView installBtn = HerSheet.makePillBtn(act, theme, "Обновить сейчас", 1, null);
        final AtomicBoolean downloading = new AtomicBoolean(false);
        installBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (!downloading.compareAndSet(false, true)) return;
                installBtn.setEnabled(false);
                pb.setVisibility(View.VISIBLE);
                progTv.setVisibility(View.VISIBLE);
                progTv.setText("Подготовка загрузки...");
                downloadAndInstall(act, info, pb, progTv, downloading, dlg, installBtn);
            }
        });
        row.addView(installBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.4f));
        sheet.addView(row);

        HerMotion.rise(sheet);
        HerSheet.present(dlg, sheet, true);
    }

    private static void downloadAndInstall(
            final Activity act,
            final UpdateInfo info,
            final ProgressBar pb,
            final TextView statusTv,
            final AtomicBoolean downloading,
            final Dialog dlg,
            final TextView btn) {
        final Context ctx = ModPrefs.ctx(act);
        Executors.newSingleThreadExecutor().execute(new Runnable() {
            @Override
            public void run() {
                File dir = updatesDir(ctx);
                if (dir == null) dir = act.getCacheDir();
                if (!dir.exists()) dir.mkdirs();
                String abiTag = (info.abiLabel == null || info.abiLabel.isEmpty()) ? "uni" : info.abiLabel.replaceAll("[^a-zA-Z0-9_-]", "");
                String tmpName = "HerMax-" + info.modVersionCode + "-" + abiTag + ".apk.tmp";
                File[] oldFiles = dir.listFiles();
                if (oldFiles != null) {
                    for (File old : oldFiles) {
                        if (old != null && old.getName().endsWith(".apk.tmp") && !old.getName().equals(tmpName)) {
                            old.delete();
                        }
                    }
                }
                File tmp = new File(dir, tmpName);
                final File out = new File(dir, "HerMax-update.apk");

                List<String> urls = new ArrayList<>();
                if (info.apkUrl != null && !info.apkUrl.trim().isEmpty()) urls.add(info.apkUrl.trim());
                if (info.mirrorUrl != null && !info.mirrorUrl.trim().isEmpty() && !urls.contains(info.mirrorUrl.trim())) {
                    urls.add(info.mirrorUrl.trim());
                }
                if (!urls.contains(DEFAULT_APK_URL)) urls.add(DEFAULT_APK_URL);

                Throwable lastErr = null;
                boolean ok = false;
                for (int uIdx = 0; uIdx < urls.size() && !ok; uIdx++) {
                    String targetUrl = urls.get(uIdx);
                    boolean checkSha = (uIdx == 0 && info.sha256 != null && info.sha256.length() == 64);
                    HttpURLConnection conn = null;
                    try {
                        long existing = tmp.exists() ? tmp.length() : 0L;
                        conn = (HttpURLConnection) new URL(targetUrl).openConnection();
                        conn.setConnectTimeout(12000);
                        conn.setReadTimeout(25000);
                        conn.setInstanceFollowRedirects(true);
                        conn.setRequestProperty("User-Agent", "HerMax-Updater/" + MOD_VERSION_NAME);
                        if (existing > 0L) {
                            conn.setRequestProperty("Range", "bytes=" + existing + "-");
                        }
                        int code = conn.getResponseCode();
                        if (code == 416 && existing > 0L) {
                            conn.disconnect();
                            tmp.delete();
                            existing = 0L;
                            conn = (HttpURLConnection) new URL(targetUrl).openConnection();
                            conn.setConnectTimeout(12000);
                            conn.setReadTimeout(25000);
                            conn.setInstanceFollowRedirects(true);
                            conn.setRequestProperty("User-Agent", "HerMax-Updater/" + MOD_VERSION_NAME);
                            code = conn.getResponseCode();
                        }
                        if (code >= 400) throw new IllegalStateException("HTTP " + code);

                        boolean append = (code == HttpURLConnection.HTTP_PARTIAL && existing > 0L);
                        long baseRead = append ? existing : 0L;
                        long totalGuess = -1L;
                        if (append) {
                            String cr = conn.getHeaderField("Content-Range");
                            if (cr != null) {
                                int slash = cr.lastIndexOf('/');
                                if (slash > 0 && slash + 1 < cr.length()) {
                                    try { totalGuess = Long.parseLong(cr.substring(slash + 1).trim()); } catch (Throwable ignored) {}
                                }
                            }
                        }
                        if (totalGuess <= 0L) {
                            long contentLen = conn.getContentLengthLong();
                            if (contentLen > 0L) totalGuess = baseRead + contentLen;
                        }
                        final long total = totalGuess;

                        try (InputStream is = conn.getInputStream(); FileOutputStream fos = new FileOutputStream(tmp, append)) {
                            byte[] buf = new byte[32768];
                            long read = baseRead;
                            long lastUi = 0L;
                            int n;
                            while ((n = is.read(buf)) != -1) {
                                fos.write(buf, 0, n);
                                read += n;
                                long now = System.currentTimeMillis();
                                if (now - lastUi > 120L) {
                                    lastUi = now;
                                    final long rNow = read;
                                    MAIN.post(new Runnable() {
                                        @Override
                                        public void run() {
                                            if (total > 0L) {
                                                int pct = (int) Math.min(100L, (rNow * 100L) / total);
                                                pb.setIndeterminate(false);
                                                pb.setProgress(pct);
                                                statusTv.setText(String.format(Locale.US, "Скачано %.1f / %.1f МБ (%d%%)",
                                                        rNow / 1048576.0f, total / 1048576.0f, pct));
                                            } else {
                                                pb.setIndeterminate(true);
                                                statusTv.setText(String.format(Locale.US, "Скачано %.1f МБ", rNow / 1048576.0f));
                                            }
                                        }
                                    });
                                }
                            }
                        }

                        if (checkSha) {
                            String got = sha256File(tmp);
                            if (!info.sha256.equalsIgnoreCase(got)) {
                                tmp.delete();
                                throw new SecurityException("SHA-256 mismatch");
                            }
                        }
                        if (out.exists()) out.delete();
                        if (!tmp.renameTo(out)) throw new IllegalStateException("Rename failed");
                        ok = true;

                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                downloading.set(false);
                                pb.setProgress(100);
                                statusTv.setText("Загрузка завершена, запускаем установку...");
                                if (dlg != null && dlg.isShowing()) dlg.dismiss();
                                launchApkInstaller(act, out);
                            }
                        });
                    } catch (Throwable t) {
                        lastErr = t;
                        if (uIdx + 1 < urls.size()) {
                            // Keep partial only for same URL; reset tmp when switching mirrors
                            tmp.delete();
                            MAIN.post(new Runnable() {
                                @Override
                                public void run() {
                                    statusTv.setText("Переключаемся на резервное зеркало...");
                                }
                            });
                        }
                    } finally {
                        if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
                    }
                }
                if (!ok) {
                    final Throwable finalErr = lastErr;
                    MAIN.post(new Runnable() {
                        @Override
                        public void run() {
                            downloading.set(false);
                            btn.setEnabled(true);
                            btn.setText("Повторить");
                            statusTv.setText("Ошибка загрузки: " + (finalErr != null ? finalErr.getMessage() : "неизвестно") + ". Можно скачать в HerStore.");
                        }
                    });
                }
            }
        });
    }

    private static boolean launchApkInstaller(Activity act, File apkFile) {
        if (act == null || apkFile == null || !apkFile.exists()) return false;
        if (Build.VERSION.SDK_INT >= 26) {
            try {
                if (!act.getPackageManager().canRequestPackageInstalls()) {
                    pendingInstallInfo = new UpdateInfo();
                    Intent perm = new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                            Uri.parse("package:" + act.getPackageName()));
                    act.startActivity(perm);
                    Toast.makeText(act, "Разрешите установку из HerMax — после возврата продолжится", Toast.LENGTH_LONG).show();
                    return false;
                }
            } catch (Throwable ignored) {}
        }
        try {
            Class<?> fp = Class.forName("androidx.core.content.FileProvider");
            Method m = fp.getMethod("getUriForFile", Context.class, String.class, File.class);
            Uri uri = (Uri) m.invoke(null, act, act.getPackageName() + ".provider", apkFile);
            Intent i = new Intent(Intent.ACTION_VIEW);
            i.setDataAndType(uri, "application/vnd.android.package-archive");
            i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_ACTIVITY_NEW_TASK);
            act.startActivity(i);
            return true;
        } catch (Throwable t) {
            openUrl(act, SITE_URL);
            return false;
        }
    }

    private static File updatesDir(Context ctx) {
        return ctx == null ? null : new File(ctx.getCacheDir(), "updates");
    }

    private static String sha256File(File f) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        try (FileInputStream fis = new FileInputStream(f)) {
            byte[] buf = new byte[16384];
            int n;
            while ((n = fis.read(buf)) != -1) md.update(buf, 0, n);
        }
        byte[] d = md.digest();
        StringBuilder sb = new StringBuilder(64);
        for (byte b : d) sb.append(String.format(Locale.US, "%02x", b & 0xFF));
        return sb.toString();
    }

    private static String httpGet(String urlStr) {
        HttpURLConnection conn = null;
        try {
            conn = (HttpURLConnection) new URL(urlStr).openConnection();
            conn.setConnectTimeout(6000);
            conn.setReadTimeout(7500);
            conn.setInstanceFollowRedirects(true);
            conn.setRequestProperty("User-Agent", "HerMax-Updater/2.4");
            if (conn.getResponseCode() >= 400) return null;
            try (InputStream is = conn.getInputStream()) {
                ByteArrayOutputStream bos = new ByteArrayOutputStream();
                byte[] buf = new byte[4096];
                int n;
                while ((n = is.read(buf)) != -1) bos.write(buf, 0, n);
                return new String(bos.toByteArray(), StandardCharsets.UTF_8);
            }
        } catch (Throwable ignored) {
            return null;
        } finally {
            if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
        }
    }

    private static int versionNameToCode(String ver) {
        if (ver == null || ver.isEmpty()) return 0;
        String[] parts = ver.replaceAll("[^0-9.]", "").split("\\.");
        int maj = parts.length > 0 && !parts[0].isEmpty() ? Integer.parseInt(parts[0]) : 0;
        int min = parts.length > 1 && !parts[1].isEmpty() ? Integer.parseInt(parts[1]) : 0;
        int pat = parts.length > 2 && !parts[2].isEmpty() ? Integer.parseInt(parts[2]) : 0;
        return maj * 100 + min * 10 + pat;
    }

    private static int compareSemver(String a, String b) {
        return Integer.compare(versionNameToCode(a), versionNameToCode(b));
    }
}
