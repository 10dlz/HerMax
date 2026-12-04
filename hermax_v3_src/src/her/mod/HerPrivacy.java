package her.mod;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.Typeface;
import android.hardware.biometrics.BiometricPrompt;
import android.os.Build;
import android.os.CancellationSignal;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;

/**
 * HerMax 2.5 Privacy+:
 * 1) Per-chat Ghost Whitelist ("Доверенные чаты"): keeps global Ghost / No-Read & Hide-Typing active
 *    everywhere EXCEPT trusted friends.
 * 2) Biometric + M3 Scalloped PIN Hidden Chats Vault: hides chosen chats from ChatsListWidget and
 *    unlocks them via system BiometricPrompt or salted SHA-256 4-digit PIN pad.
 */
public final class HerPrivacy {
    private static final String PREF_WHITELIST = "ghost_whitelist_csv";
    private static final String PREF_HIDDEN = "hidden_chats_csv";
    private static final String PREF_HIDDEN_META = "hidden_chats_meta_json";
    private static final String PREF_VAULT_PIN_HASH = "vault_pin_sha256";
    private static final String PIN_SALT = "HerMaxVault_v25_Salt!";

    private static final Set<Long> WHITELIST = Collections.newSetFromMap(new ConcurrentHashMap<Long, Boolean>());
    private static final Set<Long> HIDDEN_CHATS = Collections.newSetFromMap(new ConcurrentHashMap<Long, Boolean>());
    private static final ConcurrentHashMap<Long, HiddenChatSummary> HIDDEN_SUMMARIES = new ConcurrentHashMap<>();
    private static volatile boolean loaded = false;

    public static final class HiddenChatSummary {
        public final long chatId;
        public String title;
        public String subtitle;
        public int unread;

        public HiddenChatSummary(long chatId, String title, String subtitle, int unread) {
            this.chatId = chatId;
            this.title = title == null ? ("Чат " + chatId) : title;
            this.subtitle = subtitle == null ? "" : subtitle;
            this.unread = unread;
        }
    }

    private HerPrivacy() {}

    public static void ensureLoaded(Context ctx) {
        if (loaded) return;
        ctx = ModPrefs.ctx(ctx);
        if (ctx == null) return;
        synchronized (HerPrivacy.class) {
            if (loaded) return;
            parseCsvInto(ModPrefs.getStr(ctx, PREF_WHITELIST, ""), WHITELIST);
            parseCsvInto(ModPrefs.getStr(ctx, PREF_HIDDEN, ""), HIDDEN_CHATS);
            loadHiddenMeta(ctx);
            loaded = true;
        }
    }

    // =========================================================================
    // 1. NETWORK GHOST HOOKS (kb3.smali Read Marks & sdd.smali Typing)
    // =========================================================================

    /** Hooked into kb3.m() (CHAT_MARK read receipt packet). */
    public static boolean shouldBlockReadMark(long chatId) {
        try {
            Context ctx = ModPrefs.ctx(null);
            if (ctx == null) return false;
            ensureLoaded(ctx);
            boolean globalNoRead = ModPrefs.getBool(ctx, "noread", false) || readLegacyModsFlag(ctx, "noread");
            if (!globalNoRead) return false;
            if (chatId != 0L && WHITELIST.contains(chatId)) {
                return false; // Trusted chat -> allow normal read receipt!
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /** Hooked into sdd.e(JLy70;) and sdd.g(JJLy70;) (typing / action status packets). */
    public static boolean shouldBlockTyping(long chatId) {
        try {
            Context ctx = ModPrefs.ctx(null);
            if (ctx == null) return false;
            ensureLoaded(ctx);
            boolean globalHideTyping = ModPrefs.getBool(ctx, "hide_typing", false) || readLegacyModsFlag(ctx, "notyping");
            if (!globalHideTyping) return false;
            if (chatId != 0L && WHITELIST.contains(chatId)) {
                return false; // Trusted chat -> allow live typing indicator!
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean readLegacyModsFlag(Context ctx, String key) {
        try {
            SharedPreferences sp = ctx.getSharedPreferences("mods", Context.MODE_PRIVATE);
            return sp != null && sp.getBoolean(key, false);
        } catch (Throwable t) {
            return false;
        }
    }

    public static void setGlobalNoRead(Context ctx, boolean enabled) {
        ctx = ModPrefs.ctx(ctx);
        if (ctx == null) return;
        ModPrefs.putBool(ctx, "noread", enabled);
        try {
            ctx.getSharedPreferences("mods", Context.MODE_PRIVATE).edit().putBoolean("noread", enabled).apply();
        } catch (Throwable ignored) {}
    }

    public static boolean isGlobalNoRead(Context ctx) {
        ctx = ModPrefs.ctx(ctx);
        if (ctx == null) return false;
        return ModPrefs.getBool(ctx, "noread", false) || readLegacyModsFlag(ctx, "noread");
    }

    // =========================================================================
    // 2. WHITELIST & HIDDEN CHATS STATE MANAGEMENT
    // =========================================================================

    public static boolean isWhitelisted(Context ctx, long chatId) {
        ensureLoaded(ctx);
        return chatId != 0L && WHITELIST.contains(chatId);
    }

    public static void toggleWhitelist(Context ctx, long chatId, String optTitle) {
        ctx = ModPrefs.ctx(ctx);
        if (ctx == null || chatId == 0L) return;
        ensureLoaded(ctx);
        if (WHITELIST.contains(chatId)) WHITELIST.remove(chatId);
        else {
            WHITELIST.add(chatId);
            if (optTitle != null && !optTitle.isEmpty()) {
                HIDDEN_SUMMARIES.put(chatId, new HiddenChatSummary(chatId, optTitle, "", 0));
                saveHiddenMeta(ctx);
            }
        }
        ModPrefs.putStr(ctx, PREF_WHITELIST, toCsv(WHITELIST));
    }

    public static List<Long> getWhitelistedIds(Context ctx) {
        ensureLoaded(ctx);
        return new ArrayList<>(WHITELIST);
    }

    public static boolean isChatHidden(Context ctx, long chatId) {
        ensureLoaded(ctx);
        return chatId != 0L && HIDDEN_CHATS.contains(chatId);
    }

    public static int getHiddenCount(Context ctx) {
        ensureLoaded(ctx);
        return HIDDEN_CHATS.size();
    }

    public static void setChatHidden(Context ctx, long chatId, boolean hidden, String title, String sub) {
        ctx = ModPrefs.ctx(ctx);
        if (ctx == null || chatId == 0L) return;
        ensureLoaded(ctx);
        if (hidden) {
            HIDDEN_CHATS.add(chatId);
            if (title != null && !title.isEmpty()) {
                HIDDEN_SUMMARIES.put(chatId, new HiddenChatSummary(chatId, title, sub, 0));
            }
        } else {
            HIDDEN_CHATS.remove(chatId);
        }
        ModPrefs.putStr(ctx, PREF_HIDDEN, toCsv(HIDDEN_CHATS));
        saveHiddenMeta(ctx);
        HerChatsHeader.requestRefreshActiveList();
    }

    public static void updateChatSummaryFromQh3(Context ctx, Object qh3) {
        long cid = HerCoreV3.getQh3ChatId(qh3);
        if (cid == 0L) return;
        String title = HerCoreV3.getQh3Title(qh3);
        String sub = HerCoreV3.getQh3Subtitle(qh3);
        int unread = HerCoreV3.getQh3Unread(qh3);
        HIDDEN_SUMMARIES.put(cid, new HiddenChatSummary(cid, title, sub, unread));
    }

    public static HiddenChatSummary getChatSummary(long chatId) {
        HiddenChatSummary s = HIDDEN_SUMMARIES.get(chatId);
        return s != null ? s : new HiddenChatSummary(chatId, "Чат " + chatId, "", 0);
    }

    public static List<HiddenChatSummary> getAllKnownChatSummaries() {
        return new ArrayList<>(HIDDEN_SUMMARIES.values());
    }

    // =========================================================================
    // 3. BIOMETRIC + M3 SCALLOPED PIN VAULT UI
    // =========================================================================

    public static boolean hasVaultPin(Context ctx) {
        String h = ModPrefs.getStr(ModPrefs.ctx(ctx), PREF_VAULT_PIN_HASH, "");
        return h != null && !h.isEmpty();
    }

    public static void unlockAndOpenVault(final Activity act, final Object chatsListWidget) {
        if (act == null || act.isFinishing()) return;
        ensureLoaded(act);
        if (!hasVaultPin(act)) {
            showPinSetupOrVerifySheet(act, true, new Runnable() {
                @Override
                public void run() {
                    showHiddenVaultSheet(act, chatsListWidget);
                }
            });
            return;
        }

        if (Build.VERSION.SDK_INT >= 28 && ModPrefs.getBool(act, "vault_use_biometric", true)) {
            try {
                BiometricPrompt prompt = new BiometricPrompt.Builder(act)
                        .setTitle("Сейф чатов HerMax")
                        .setSubtitle("Подтвердите личность для доступа к скрытым перепискам")
                        .setNegativeButton("Ввести PIN", act.getMainExecutor(),
                                new android.content.DialogInterface.OnClickListener() {
                                    @Override
                                    public void onClick(android.content.DialogInterface dialog, int which) {
                                        showPinSetupOrVerifySheet(act, false, new Runnable() {
                                            @Override
                                            public void run() {
                                                showHiddenVaultSheet(act, chatsListWidget);
                                            }
                                        });
                                    }
                                })
                        .build();
                prompt.authenticate(new CancellationSignal(), act.getMainExecutor(),
                        new BiometricPrompt.AuthenticationCallback() {
                            @Override
                            public void onAuthenticationSucceeded(BiometricPrompt.AuthenticationResult result) {
                                showHiddenVaultSheet(act, chatsListWidget);
                            }

                            @Override
                            public void onAuthenticationError(int errorCode, CharSequence errString) {
                                if (errorCode != BiometricPrompt.BIOMETRIC_ERROR_USER_CANCELED) {
                                    showPinSetupOrVerifySheet(act, false, new Runnable() {
                                        @Override
                                        public void run() {
                                            showHiddenVaultSheet(act, chatsListWidget);
                                        }
                                    });
                                }
                            }
                        });
                return;
            } catch (Throwable ignored) {}
        }

        showPinSetupOrVerifySheet(act, false, new Runnable() {
            @Override
            public void run() {
                showHiddenVaultSheet(act, chatsListWidget);
            }
        });
    }

    public static void showPinSetupOrVerifySheet(final Activity act, final boolean setupMode, final Runnable onUnlocked) {
        if (act == null || act.isFinishing()) return;
        final HerTheme theme = HerTheme.resolve(act);
        final float d = act.getResources().getDisplayMetrics().density;
        final android.app.Dialog dlg = HerSheet.createDialog(act, true);
        LinearLayout sheet = HerSheet.makeSheetSurface(act, theme, true);

        HerSheet.addHeader(sheet, theme,
                setupMode ? "Создайте PIN-код Сейфа" : "Введите PIN-код Сейфа",
                setupMode ? "4 цифры для защиты скрытых диалогов (+ отпечаток пальца)" : "Доступ к скрытым чатам HerMax");

        final LinearLayout dotsRow = new LinearLayout(act);
        dotsRow.setOrientation(LinearLayout.HORIZONTAL);
        dotsRow.setGravity(Gravity.CENTER);
        dotsRow.setPadding(0, Math.round(10 * d), 0, Math.round(18 * d));
        final View[] dots = new View[4];
        for (int i = 0; i < 4; i++) {
            View dot = new View(act);
            dot.setBackground(HerShapes.oval(theme.surfaceElevated, theme.strokeSubtle, Math.max(2, Math.round(d))));
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(Math.round(16 * d), Math.round(16 * d));
            dlp.leftMargin = Math.round(8 * d);
            dlp.rightMargin = Math.round(8 * d);
            dots[i] = dot;
            dotsRow.addView(dot, dlp);
        }
        sheet.addView(dotsRow);

        final StringBuilder entered = new StringBuilder();
        final Runnable refreshDots = new Runnable() {
            @Override
            public void run() {
                for (int i = 0; i < 4; i++) {
                    boolean filled = i < entered.length();
                    dots[i].setBackground(HerShapes.oval(
                            filled ? theme.primaryAccent : theme.surfaceElevated,
                            filled ? 0 : theme.strokeSubtle, Math.max(2, Math.round(d))));
                }
            }
        };

        String[][] rows = new String[][]{
                {"1", "2", "3"},
                {"4", "5", "6"},
                {"7", "8", "9"},
                {"", "0", "⌫"}
        };
        for (String[] r : rows) {
            LinearLayout line = new LinearLayout(act);
            line.setOrientation(LinearLayout.HORIZONTAL);
            line.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            llp.bottomMargin = Math.round(8 * d);
            for (final String key : r) {
                if (key.isEmpty()) {
                    line.addView(new View(act), new LinearLayout.LayoutParams(Math.round(74 * d), Math.round(58 * d)));
                    continue;
                }
                TextView keyBtn = new TextView(act);
                keyBtn.setText(key);
                keyBtn.setGravity(Gravity.CENTER);
                keyBtn.setTextSize(20f);
                keyBtn.setTextColor(theme.textPrimary);
                keyBtn.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
                keyBtn.setBackground(HerShapes.rippleSquircle(
                        theme.surfaceElevated, theme.primaryContainer, theme.strokeSubtle, Math.max(2, Math.round(d)), 20f * d));
                HerMotion.touch(keyBtn);
                keyBtn.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        HerMotion.hapticConfirm(v);
                        if ("⌫".equals(key)) {
                            if (entered.length() > 0) entered.deleteCharAt(entered.length() - 1);
                            refreshDots.run();
                            return;
                        }
                        if (entered.length() >= 4) return;
                        entered.append(key);
                        refreshDots.run();
                        if (entered.length() == 4) {
                            String h = sha256(entered.toString());
                            if (setupMode) {
                                ModPrefs.putStr(act, PREF_VAULT_PIN_HASH, h);
                                Toast.makeText(act, "PIN-код Сейфа сохранён", Toast.LENGTH_SHORT).show();
                                dlg.dismiss();
                                if (onUnlocked != null) onUnlocked.run();
                            } else {
                                String expected = ModPrefs.getStr(act, PREF_VAULT_PIN_HASH, "");
                                if (h.equals(expected)) {
                                    dlg.dismiss();
                                    if (onUnlocked != null) onUnlocked.run();
                                } else {
                                    entered.setLength(0);
                                    refreshDots.run();
                                    Toast.makeText(act, "Неверный PIN-код", Toast.LENGTH_SHORT).show();
                                }
                            }
                        }
                    }
                });
                LinearLayout.LayoutParams klp = new LinearLayout.LayoutParams(Math.round(80 * d), Math.round(58 * d));
                klp.leftMargin = Math.round(6 * d);
                klp.rightMargin = Math.round(6 * d);
                line.addView(keyBtn, klp);
            }
            sheet.addView(line, llp);
        }

        HerMotion.rise(sheet);
        HerSheet.present(dlg, sheet, true);
    }

    public static void showHiddenVaultSheet(final Activity act, final Object optChatsWidget) {
        if (act == null || act.isFinishing()) return;
        ensureLoaded(act);
        final HerTheme theme = HerTheme.resolve(act);
        final float d = act.getResources().getDisplayMetrics().density;
        int hairline = Math.max(2, Math.round(d));

        final android.app.Dialog dlg = HerSheet.createDialog(act, true);
        LinearLayout sheet = HerSheet.makeSheetSurface(act, theme, true);
        HerSheet.addHeader(sheet, theme, "Сейф скрытых чатов",
                "Скрыто диалогов: " + HIDDEN_CHATS.size() + " · нажмите для открытия, удерживайте для возврата");

        LinearLayout list = new LinearLayout(act);
        list.setOrientation(LinearLayout.VERTICAL);

        List<Long> ids = new ArrayList<>(HIDDEN_CHATS);
        if (ids.isEmpty()) {
            TextView empty = new TextView(act);
            empty.setText("Скрытых чатов пока нет. Нажмите «Добавить чат в Сейф» ниже, чтобы спрятать переписку из общего списка.");
            empty.setTextColor(theme.textSecondary);
            empty.setTextSize(13.5f);
            empty.setPadding(Math.round(14 * d), Math.round(16 * d), Math.round(14 * d), Math.round(16 * d));
            empty.setBackground(HerShapes.squircleCard(theme.surfaceElevated, theme.strokeSubtle, hairline, 18f * d));
            list.addView(empty);
        } else {
            int n = ids.size();
            for (int i = 0; i < n; i++) {
                final long cid = ids.get(i);
                final HiddenChatSummary sum = getChatSummary(cid);
                LinearLayout row = new LinearLayout(act);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setGravity(Gravity.CENTER_VERTICAL);
                row.setPadding(Math.round(14 * d), Math.round(12 * d), Math.round(14 * d), Math.round(12 * d));
                row.setClickable(true);
                HerShapes.applyExpressiveIslandRow(row, theme.surfaceElevated, theme.primaryContainer,
                        theme.strokeSubtle, hairline, i, n, 22f * d, 6f * d);

                FrameLayout ic = new FrameLayout(act);
                ic.setBackground(new HerShapes.SoftEmblemDrawable(theme.primaryContainer, 0, true));
                ImageView iv = new ImageView(act);
                iv.setImageDrawable(new HerShapes.GlyphDrawable(HerShapes.GlyphDrawable.ICON_LOCK, theme.primaryAccent));
                ic.addView(iv, new FrameLayout.LayoutParams(Math.round(18 * d), Math.round(18 * d), Gravity.CENTER));
                row.addView(ic, new LinearLayout.LayoutParams(Math.round(38 * d), Math.round(38 * d)));

                LinearLayout col = new LinearLayout(act);
                col.setOrientation(LinearLayout.VERTICAL);
                LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                clp.leftMargin = Math.round(12 * d);

                TextView t = new TextView(act);
                t.setText(sum.title);
                t.setTextColor(theme.textPrimary);
                t.setTextSize(15f);
                t.setSingleLine(true);
                t.setEllipsize(TextUtils.TruncateAt.END);
                t.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
                col.addView(t);

                if (!sum.subtitle.isEmpty()) {
                    TextView s = new TextView(act);
                    s.setText(sum.subtitle);
                    s.setTextColor(theme.textSecondary);
                    s.setTextSize(12.5f);
                    s.setSingleLine(true);
                    s.setEllipsize(TextUtils.TruncateAt.END);
                    col.addView(s);
                }
                row.addView(col, clp);

                if (sum.unread > 0) {
                    TextView badge = new TextView(act);
                    badge.setText(String.valueOf(sum.unread));
                    badge.setTextSize(11.5f);
                    badge.setTextColor(theme.onPrimaryAccent);
                    badge.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
                    badge.setPadding(Math.round(8 * d), Math.round(3 * d), Math.round(8 * d), Math.round(3 * d));
                    badge.setBackground(HerShapes.squircleCard(theme.primaryAccent, 0, 0, 999 * d));
                    row.addView(badge);
                }

                row.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        HerMotion.hapticTick(v);
                        dlg.dismiss();
                        HerChatsHeader.openChatById(act, optChatsWidget, cid);
                    }
                });
                row.setOnLongClickListener(new View.OnLongClickListener() {
                    @Override
                    public boolean onLongClick(View v) {
                        HerMotion.hapticConfirm(v);
                        setChatHidden(act, cid, false, null, null);
                        Toast.makeText(act, "Чат возвращён в общий список", Toast.LENGTH_SHORT).show();
                        dlg.dismiss();
                        showHiddenVaultSheet(act, optChatsWidget);
                        return true;
                    }
                });

                LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                rlp.bottomMargin = Math.round(2.5f * d);
                list.addView(row, rlp);
            }
        }

        LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        llp.bottomMargin = Math.round(14 * d);
        sheet.addView(list, llp);

        LinearLayout actions = new LinearLayout(act);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        TextView addBtn = HerSheet.makePillBtn(act, theme, "Добавить чат в Сейф", 1, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                dlg.dismiss();
                showChatPickerSheet(act, true, new Runnable() {
                    @Override
                    public void run() {
                        showHiddenVaultSheet(act, optChatsWidget);
                    }
                });
            }
        });
        actions.addView(addBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        sheet.addView(actions);

        HerMotion.rise(sheet);
        HerSheet.present(dlg, sheet, true);
    }

    /** Picker sheet used for both adding chats to Hidden Vault (forVault=true) and Ghost Whitelist (forVault=false). */
    public static void showChatPickerSheet(final Activity act, final boolean forVault, final Runnable onChanged) {
        if (act == null || act.isFinishing()) return;
        ensureLoaded(act);
        final HerTheme theme = HerTheme.resolve(act);
        List<HiddenChatSummary> known = getAllKnownChatSummaries();
        if (known.isEmpty()) {
            Toast.makeText(act, "Откройте вкладку «Чаты», чтобы загрузить список диалогов", Toast.LENGTH_SHORT).show();
            return;
        }
        String[] labels = new String[known.size()];
        final long[] ids = new long[known.size()];
        final String[] titles = new String[known.size()];
        int curSel = -1;
        for (int i = 0; i < known.size(); i++) {
            HiddenChatSummary s = known.get(i);
            ids[i] = s.chatId;
            titles[i] = s.title;
            boolean active = forVault ? isChatHidden(act, s.chatId) : isWhitelisted(act, s.chatId);
            labels[i] = (active ? "✓ " : "") + s.title + "  (ID " + s.chatId + ")";
        }
        HerSheet.showBottomListSheet(act, theme,
                forVault ? "Выберите чат для Сейфа" : "Доверенные чаты (Ghost-исключения)",
                forVault ? "Отмеченные диалоги будут скрыты из списка" : "Для отмеченных контактов видны прочтение и печать",
                null, labels, null, curSel, new HerSheet.OnPickListener() {
                    @Override
                    public void onPick(int idx) {
                        long cid = ids[idx];
                        if (forVault) {
                            boolean next = !isChatHidden(act, cid);
                            setChatHidden(act, cid, next, titles[idx], "");
                            Toast.makeText(act, next ? "Чат скрыт в Сейф" : "Чат возвращён из Сейфа", Toast.LENGTH_SHORT).show();
                        } else {
                            toggleWhitelist(act, cid, titles[idx]);
                            boolean now = isWhitelisted(act, cid);
                            Toast.makeText(act, now ? "Добавлен в белый список Ghost" : "Убран из белого списка", Toast.LENGTH_SHORT).show();
                        }
                        if (onChanged != null) onChanged.run();
                    }
                });
    }

    // =========================================================================
    // STORAGE HELPERS
    // =========================================================================

    private static String sha256(String raw) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] d = md.digest((PIN_SALT + raw).getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : d) sb.append(String.format("%02x", b & 0xFF));
            return sb.toString();
        } catch (Throwable t) {
            return String.valueOf(raw.hashCode());
        }
    }

    private static void parseCsvInto(String csv, Set<Long> out) {
        out.clear();
        if (csv == null || csv.trim().isEmpty()) return;
        for (String part : csv.split(",")) {
            try {
                long v = Long.parseLong(part.trim());
                if (v != 0L) out.add(v);
            } catch (Throwable ignored) {}
        }
    }

    private static String toCsv(Set<Long> set) {
        Set<Long> snap = new LinkedHashSet<>(set);
        StringBuilder sb = new StringBuilder();
        for (Long v : snap) {
            if (sb.length() > 0) sb.append(',');
            sb.append(v);
        }
        return sb.toString();
    }

    private static void saveHiddenMeta(Context ctx) {
        try {
            JSONArray arr = new JSONArray();
            for (Long id : HIDDEN_CHATS) {
                HiddenChatSummary s = HIDDEN_SUMMARIES.get(id);
                if (s == null) continue;
                JSONObject o = new JSONObject();
                o.put("c", s.chatId);
                o.put("t", s.title);
                o.put("s", s.subtitle);
                arr.put(o);
            }
            ModPrefs.putStr(ctx, PREF_HIDDEN_META, arr.toString());
        } catch (Throwable ignored) {}
    }

    private static void loadHiddenMeta(Context ctx) {
        try {
            String raw = ModPrefs.getStr(ctx, PREF_HIDDEN_META, "");
            if (raw == null || raw.isEmpty()) return;
            JSONArray arr = new JSONArray(raw);
            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.optJSONObject(i);
                if (o == null) continue;
                long cid = o.optLong("c");
                if (cid != 0L) {
                    HIDDEN_SUMMARIES.put(cid, new HiddenChatSummary(cid, o.optString("t"), o.optString("s"), 0));
                }
            }
        } catch (Throwable ignored) {}
    }
}
