package her.mod;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.DialogInterface;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.List;

public final class HerBadgesUI {

    private HerBadgesUI() {}

    public static View buildProfileBadgesStrip(final Context ctx, long peerId, boolean isSelf) {
        if (ctx == null || (peerId == 0L && !isSelf)) return null;
        final List<String> ids = HerBadgesV3.getOrderedBadgeIds(ctx, peerId, isSelf, 0);
        if (ids.isEmpty()) return null;

        final ModPrefs.Palette pal = ModPrefs.palette(ctx);
        HorizontalScrollView hsv = new HorizontalScrollView(ctx);
        hsv.setHorizontalScrollBarEnabled(false);

        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);

        for (int i = 0; i < ids.size(); i++) {
            final HerBadgesCatalog.BadgeDef def = HerBadgesCatalog.get(ids.get(i));
            if (def == null) continue;
            if (row.getChildCount() > 0) {
                row.addView(DuotoneUI.spacer(ctx, 6, 1));
            }
            LinearLayout chip = makeBadgeChipPill(ctx, pal, def, false);
            chip.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showBadgeDetailDialog(ctx, def);
                }
            });
            row.addView(chip);
        }

        if (row.getChildCount() == 0) return null;
        hsv.addView(row);
        return hsv;
    }

    private static LinearLayout makeBadgeChipPill(Context ctx, ModPrefs.Palette pal,
                                                HerBadgesCatalog.BadgeDef def, boolean compact) {
        LinearLayout chip = new LinearLayout(ctx);
        chip.setOrientation(LinearLayout.HORIZONTAL);
        chip.setGravity(Gravity.CENTER_VERTICAL);
        int bgColor = ModPrefs.applyAlpha(pal.surfaceAlt, Math.max(185, ModPrefs.getCardAlpha(ctx)));
        chip.setBackground(DuotoneUI.pill(ctx, bgColor));
        int hPad = DuotoneUI.dp(ctx, compact ? 9f : 11f);
        int vPad = DuotoneUI.dp(ctx, compact ? 5f : 6f);
        chip.setPadding(hPad, vPad, DuotoneUI.dp(ctx, 11f), vPad);
        DuotoneUI.attachPressSpring(chip);

        ImageView iv = new ImageView(ctx);
        int iconSz = DuotoneUI.dp(ctx, compact ? 16f : 18f);
        Drawable d = HerBadgesV3.getBadgeDrawable(ctx, def.id, iconSz);
        iv.setImageDrawable(d);
        chip.addView(iv, new LinearLayout.LayoutParams(iconSz, iconSz));
        chip.addView(DuotoneUI.spacer(ctx, 6, 1));

        TextView tv = new TextView(ctx);
        tv.setText(def.nameRu);
        tv.setTextColor(pal.ink);
        tv.setTextSize(compact ? 11.5f : 12.5f);
        tv.setTypeface(Typeface.DEFAULT_BOLD);
        tv.setSingleLine(true);
        chip.addView(tv);
        return chip;
    }

    private static Activity findActivity(Context ctx) {
        while (ctx instanceof ContextWrapper) {
            if (ctx instanceof Activity) return (Activity) ctx;
            ctx = ((ContextWrapper) ctx).getBaseContext();
        }
        return null;
    }

    public static void showBadgeDetailDialog(Context ctx, HerBadgesCatalog.BadgeDef def) {
        if (ctx == null || def == null) return;
        Activity act = findActivity(ctx);
        if (act == null || act.isFinishing()) {
            Toast.makeText(ctx, def.nameRu + " — " + def.descRu, Toast.LENGTH_LONG).show();
            return;
        }
        ctx = act;
        ModPrefs.Palette pal = ModPrefs.palette(ctx);

        LinearLayout box = new LinearLayout(ctx);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setBackground(DuotoneUI.flatRect(ctx, pal.surface, 22f));
        int p = DuotoneUI.dp(ctx, 20f);
        box.setPadding(p, p, p, p);

        LinearLayout hdr = new LinearLayout(ctx);
        hdr.setOrientation(LinearLayout.HORIZONTAL);
        hdr.setGravity(Gravity.CENTER_VERTICAL);

        int iconSz = DuotoneUI.dp(ctx, 42f);
        ImageView iv = new ImageView(ctx);
        iv.setImageDrawable(HerBadgesV3.getBadgeDrawable(ctx, def.id, iconSz));
        hdr.addView(iv, new LinearLayout.LayoutParams(iconSz, iconSz));
        hdr.addView(DuotoneUI.spacer(ctx, 14, 1));

        LinearLayout col = new LinearLayout(ctx);
        col.setOrientation(LinearLayout.VERTICAL);

        TextView title = new TextView(ctx);
        title.setText(def.nameRu);
        title.setTextColor(pal.ink);
        title.setTextSize(18f);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        col.addView(title);

        TextView cat = new TextView(ctx);
        cat.setText(def.category + "  •  #" + def.id);
        cat.setTextColor(pal.accent);
        cat.setTextSize(12f);
        cat.setTypeface(Typeface.DEFAULT_BOLD);
        col.addView(cat);

        hdr.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        box.addView(hdr);
        box.addView(DuotoneUI.spacer(ctx, 1, 14));

        TextView desc = new TextView(ctx);
        desc.setText(def.descRu);
        desc.setTextColor(pal.inkMuted);
        desc.setTextSize(13.5f);
        desc.setLineSpacing(DuotoneUI.dpf(ctx, 2f), 1.0f);
        box.addView(desc);
        box.addView(DuotoneUI.spacer(ctx, 1, 18));

        final AlertDialog dlg = new AlertDialog.Builder(ctx).setView(box).create();
        TextView closeBtn = makePillButton(ctx, "Понятно", pal.accent, pal.onAccent);
        closeBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                dlg.dismiss();
            }
        });
        box.addView(closeBtn);
        dlg.show();
        if (dlg.getWindow() != null) {
            dlg.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        }
    }

    public static void appendSettingsBadgesSection(final Activity act, LinearLayout card, final ModPrefs.Palette pal) {
        if (act == null || card == null || pal == null) return;
        final long selfId = ModBadges.getSelfUserId(act);
        final List<String> myBadges = HerBadgesV3.getOrderedBadgeIds(act, selfId, true, 0);

        card.addView(DuotoneUI.spacer(act, 1, 12));

        TextView myTitle = new TextView(act);
        myTitle.setText("Активные значки (" + myBadges.size() + " из " + HerBadgesCatalog.BADGES.size() + ")");
        myTitle.setTextColor(pal.ink);
        myTitle.setTextSize(13.5f);
        myTitle.setTypeface(Typeface.DEFAULT_BOLD);
        card.addView(myTitle);
        card.addView(DuotoneUI.spacer(act, 1, 8));

        HorizontalScrollView myHsv = new HorizontalScrollView(act);
        myHsv.setHorizontalScrollBarEnabled(false);
        LinearLayout myRow = new LinearLayout(act);
        myRow.setOrientation(LinearLayout.HORIZONTAL);
        for (String id : myBadges) {
            final HerBadgesCatalog.BadgeDef def = HerBadgesCatalog.get(id);
            if (def == null) continue;
            if (myRow.getChildCount() > 0) myRow.addView(DuotoneUI.spacer(act, 6, 1));
            LinearLayout chip = makeBadgeChipPill(act, pal, def, false);
            chip.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showBadgeDetailDialog(act, def);
                }
            });
            myRow.addView(chip);
        }
        myHsv.addView(myRow);
        card.addView(myHsv);

        card.addView(DuotoneUI.spacer(act, 1, 14));

        // Code / Link activation block (supports personal + groups/channels + legacy HMX1-)
        LinearLayout codeBox = new LinearLayout(act);
        codeBox.setOrientation(LinearLayout.VERTICAL);
        codeBox.setBackground(DuotoneUI.flatRect(act, pal.surfaceAlt, 18f));
        int cp = DuotoneUI.dp(act, 12f);
        codeBox.setPadding(cp, cp, cp, cp);

        TextView codeHdr = new TextView(act);
        codeHdr.setText("Активация кода или ссылки (профиль, группа, канал)");
        codeHdr.setTextColor(pal.ink);
        codeHdr.setTextSize(13.5f);
        codeHdr.setTypeface(Typeface.DEFAULT_BOLD);
        codeBox.addView(codeHdr);

        TextView codeSub = new TextView(act);
        codeSub.setText("Вставьте код формата ABCD_123FHG456, ссылку herstore.pages.dev/#hermax-code=... или старый HMX1-токен.");
        codeSub.setTextColor(pal.inkMuted);
        codeSub.setTextSize(11.8f);
        codeBox.addView(codeSub);
        codeBox.addView(DuotoneUI.spacer(act, 1, 8));

        final EditText codeInput = makeInput(act, pal, "Код: ABCD_123FHG456", "");
        codeBox.addView(codeInput);
        codeBox.addView(DuotoneUI.spacer(act, 1, 8));

        final boolean[] targetChat = new boolean[]{false};
        final EditText chatIdInput = makeInput(act, pal, "ID группы/канала (напр. -70123456789)", "");
        chatIdInput.setInputType(InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_SIGNED);
        final long lastChatId = HerBadgesV3.getLastViewedChatId(act);
        if (lastChatId != 0L) {
            chatIdInput.setText(String.valueOf(lastChatId));
        }

        final LinearLayout chatRow = new LinearLayout(act);
        chatRow.setOrientation(LinearLayout.VERTICAL);
        chatRow.setVisibility(View.GONE);
        chatRow.addView(chatIdInput);
        if (lastChatId != 0L) {
            chatRow.addView(DuotoneUI.spacer(act, 1, 6));
            TextView fillLast = makePillButton(act, "Подставить открытый чат (" + lastChatId + ")", pal.surface, pal.accent);
            fillLast.setTextSize(12f);
            fillLast.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    chatIdInput.setText(String.valueOf(lastChatId));
                }
            });
            chatRow.addView(fillLast);
        }

        LinearLayout toggleRow = new LinearLayout(act);
        toggleRow.setOrientation(LinearLayout.HORIZONTAL);
        final TextView btnSelf = makePillButton(act, "Мой профиль", pal.accent, pal.onAccent);
        final TextView btnChat = makePillButton(act, "Группа / Канал", pal.surface, pal.ink);
        btnSelf.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        btnChat.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        View.OnClickListener updateTargetMode = new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                targetChat[0] = (v == btnChat);
                stylePill(act, btnSelf, targetChat[0] ? pal.surface : pal.accent, targetChat[0] ? pal.ink : pal.onAccent);
                stylePill(act, btnChat, targetChat[0] ? pal.accent : pal.surface, targetChat[0] ? pal.onAccent : pal.ink);
                chatRow.setVisibility(targetChat[0] ? View.VISIBLE : View.GONE);
            }
        };
        btnSelf.setOnClickListener(updateTargetMode);
        btnChat.setOnClickListener(updateTargetMode);

        toggleRow.addView(btnSelf);
        toggleRow.addView(DuotoneUI.spacer(act, 8, 1));
        toggleRow.addView(btnChat);
        codeBox.addView(toggleRow);
        codeBox.addView(DuotoneUI.spacer(act, 1, 6));
        codeBox.addView(chatRow);
        codeBox.addView(DuotoneUI.spacer(act, 1, 8));

        final TextView statusLabel = new TextView(act);
        statusLabel.setTextColor(pal.inkMuted);
        statusLabel.setTextSize(12f);
        statusLabel.setVisibility(View.GONE);
        codeBox.addView(statusLabel);

        final TextView activateBtn = makePillButton(act, "Активировать значок", pal.accent, pal.onAccent);
        activateBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                String raw = codeInput.getText() != null ? codeInput.getText().toString().trim() : "";
                if (raw.isEmpty()) {
                    Toast.makeText(act, "Введите код или ссылку значка", Toast.LENGTH_SHORT).show();
                    return;
                }
                long peer = selfId;
                if (targetChat[0]) {
                    String pidStr = chatIdInput.getText() != null ? chatIdInput.getText().toString().trim() : "";
                    try {
                        peer = Long.parseLong(pidStr);
                    } catch (Throwable ignored) {
                        peer = 0L;
                    }
                    if (peer == 0L) {
                        Toast.makeText(act, "Укажите числовой ID группы или канала (напр. -70...)", Toast.LENGTH_LONG).show();
                        return;
                    }
                }
                activateBtn.setEnabled(false);
                activateBtn.setText("Активация...");
                statusLabel.setVisibility(View.GONE);
                HerBadgesV3.redeemCodeAsync(act, raw, peer, new HerBadgesV3.RedeemCallback() {
                    @Override
                    public void onResult(HerBadgesV3.RedeemResult res) {
                        activateBtn.setEnabled(true);
                        activateBtn.setText("Активировать значок");
                        if (res.ok) {
                            codeInput.setText("");
                            String msg = res.already
                                    ? "Значки уже были активированы на этом ID (" + res.peerId + ")"
                                    : "Значки активированы! Выдано: " + res.presets.size();
                            statusLabel.setText(msg);
                            statusLabel.setTextColor(pal.accent);
                            statusLabel.setVisibility(View.VISIBLE);
                            Toast.makeText(act, msg, Toast.LENGTH_LONG).show();
                            rebuildSettingsIfPossible(act);
                        } else {
                            String err = !res.message.isEmpty() ? res.message : "Ошибка активации";
                            statusLabel.setText(err);
                            statusLabel.setTextColor(0xFFFF6B6B);
                            statusLabel.setVisibility(View.VISIBLE);
                            Toast.makeText(act, err, Toast.LENGTH_LONG).show();
                        }
                    }
                });
            }
        });
        codeBox.addView(activateBtn);
        card.addView(codeBox);

        card.addView(DuotoneUI.spacer(act, 1, 10));

        LinearLayout bottomRow = new LinearLayout(act);
        bottomRow.setOrientation(LinearLayout.HORIZONTAL);
        final TextView allBtn = makePillButton(act, "Все 34 значка", pal.accentSoft, pal.accent);
        allBtn.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        allBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showAllBadgesDialog(act);
            }
        });

        final TextView syncBtn = makePillButton(
                act,
                "Облако (" + HerBadgesV3.getLoadedCloudPeerCount(act) + ")",
                pal.surfaceAlt,
                pal.ink
        );
        syncBtn.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        syncBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                syncBtn.setEnabled(false);
                syncBtn.setText("Синхр...");
                ModCloud.fetchKnownPeersAsync(act);
                HerBadgesV3.syncAllAsync(act, true, new Runnable() {
                    @Override
                    public void run() {
                        syncBtn.setEnabled(true);
                        syncBtn.setText("Облако (" + HerBadgesV3.getLoadedCloudPeerCount(act) + ")");
                        Toast.makeText(act, "Облачные значки обновлены", Toast.LENGTH_SHORT).show();
                        rebuildSettingsIfPossible(act);
                    }
                });
            }
        });

        bottomRow.addView(allBtn);
        bottomRow.addView(DuotoneUI.spacer(act, 8, 1));
        bottomRow.addView(syncBtn);
        card.addView(bottomRow);
    }

    public static void showAllBadgesDialog(Context ctx) {
        if (ctx == null) return;
        Activity act = findActivity(ctx);
        if (act == null || act.isFinishing()) return;
        ctx = act;
        final Context fCtx = ctx;
        ModPrefs.Palette pal = ModPrefs.palette(ctx);

        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackground(DuotoneUI.flatRect(ctx, pal.surface, 22f));
        int pad = DuotoneUI.dp(ctx, 18f);
        root.setPadding(pad, pad, pad, pad);

        TextView title = new TextView(ctx);
        title.setText("Каталог значков HerMax (" + HerBadgesCatalog.BADGES.size() + ")");
        title.setTextColor(pal.ink);
        title.setTextSize(17.5f);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        root.addView(title);

        TextView sub = new TextView(ctx);
        sub.setText("Стиль Material You 3 Duotone • Нажмите на значок для описания");
        sub.setTextColor(pal.inkMuted);
        sub.setTextSize(12f);
        root.addView(sub);
        root.addView(DuotoneUI.spacer(ctx, 1, 10));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout list = new LinearLayout(ctx);
        list.setOrientation(LinearLayout.VERTICAL);

        for (final HerBadgesCatalog.BadgeDef def : HerBadgesCatalog.BADGES.values()) {
            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setBackground(DuotoneUI.flatRect(ctx, pal.surfaceAlt, 14f));
            int rp = DuotoneUI.dp(ctx, 10f);
            row.setPadding(rp, rp, rp, rp);
            DuotoneUI.attachPressSpring(row);

            int iconSz = DuotoneUI.dp(ctx, 28f);
            ImageView iv = new ImageView(ctx);
            iv.setImageDrawable(HerBadgesV3.getBadgeDrawable(ctx, def.id, iconSz));
            row.addView(iv, new LinearLayout.LayoutParams(iconSz, iconSz));
            row.addView(DuotoneUI.spacer(ctx, 10, 1));

            LinearLayout col = new LinearLayout(ctx);
            col.setOrientation(LinearLayout.VERTICAL);
            TextView t = new TextView(ctx);
            t.setText(def.nameRu + "  (" + def.category + ")");
            t.setTextColor(pal.ink);
            t.setTextSize(13.5f);
            t.setTypeface(Typeface.DEFAULT_BOLD);
            col.addView(t);

            TextView d = new TextView(ctx);
            d.setText(def.descRu);
            d.setTextColor(pal.inkMuted);
            d.setTextSize(11.8f);
            col.addView(d);

            row.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showBadgeDetailDialog(fCtx, def);
                }
            });
            list.addView(row);
            list.addView(DuotoneUI.spacer(ctx, 1, 6));
        }

        sv.addView(list);
        LinearLayout.LayoutParams svLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                DuotoneUI.dp(ctx, 360f));
        root.addView(sv, svLp);
        root.addView(DuotoneUI.spacer(ctx, 1, 12));

        final AlertDialog dlg = new AlertDialog.Builder(ctx).setView(root).create();
        TextView close = makePillButton(ctx, "Закрыть", pal.accent, pal.onAccent);
        close.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                dlg.dismiss();
            }
        });
        root.addView(close);
        dlg.show();
        if (dlg.getWindow() != null) {
            dlg.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        }
    }

    public static void showRedeemModal(final Activity act, final String prefillCode,
                                       final long prefillPeerId, final Runnable onDismissed) {
        if (act == null || act.isFinishing()) return;
        final ModPrefs.Palette pal = ModPrefs.palette(act);
        final long selfId = ModBadges.getSelfUserId(act);

        LinearLayout box = new LinearLayout(act);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setBackground(DuotoneUI.flatRect(act, pal.surface, 22f));
        int p = DuotoneUI.dp(act, 18f);
        box.setPadding(p, p, p, p);

        LinearLayout hdr = new LinearLayout(act);
        hdr.setOrientation(LinearLayout.HORIZONTAL);
        hdr.setGravity(Gravity.CENTER_VERTICAL);

        final ImageView previewIcon = new ImageView(act);
        int heroSz = DuotoneUI.dp(act, 40f);
        previewIcon.setImageDrawable(HerBadgesV3.getBadgeDrawable(act, "supporter", heroSz));
        hdr.addView(previewIcon, new LinearLayout.LayoutParams(heroSz, heroSz));
        hdr.addView(DuotoneUI.spacer(act, 12, 1));

        LinearLayout titleCol = new LinearLayout(act);
        titleCol.setOrientation(LinearLayout.VERTICAL);
        final TextView titleTv = new TextView(act);
        titleTv.setText("Активация кода HerMax");
        titleTv.setTextColor(pal.ink);
        titleTv.setTextSize(17f);
        titleTv.setTypeface(Typeface.DEFAULT_BOLD);
        titleCol.addView(titleTv);

        final TextView infoTv = new TextView(act);
        infoTv.setText("Проверяем код...");
        infoTv.setTextColor(pal.inkMuted);
        infoTv.setTextSize(12.2f);
        titleCol.addView(infoTv);
        hdr.addView(titleCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        box.addView(hdr);

        final LinearLayout previewBadgesRow = new LinearLayout(act);
        previewBadgesRow.setOrientation(LinearLayout.HORIZONTAL);
        previewBadgesRow.setVisibility(View.GONE);
        box.addView(DuotoneUI.spacer(act, 1, 10));
        box.addView(previewBadgesRow);

        box.addView(DuotoneUI.spacer(act, 1, 10));
        final EditText codeEt = makeInput(act, pal, "ABCD_123FHG456", prefillCode != null ? prefillCode : "");
        box.addView(codeEt);
        box.addView(DuotoneUI.spacer(act, 1, 8));

        final boolean initialChat = prefillPeerId < 0L;
        final boolean[] targetChat = new boolean[]{initialChat};
        long suggestChat = prefillPeerId < 0L ? prefillPeerId : HerBadgesV3.getLastViewedChatId(act);
        final EditText chatEt = makeInput(act, pal, "ID группы/канала (напр. -70...)", suggestChat != 0L ? String.valueOf(suggestChat) : "");
        chatEt.setInputType(InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_SIGNED);
        chatEt.setVisibility(initialChat ? View.VISIBLE : View.GONE);

        LinearLayout modeRow = new LinearLayout(act);
        modeRow.setOrientation(LinearLayout.HORIZONTAL);
        final TextView mSelf = makePillButton(act, "Мой профиль", initialChat ? pal.surfaceAlt : pal.accent, initialChat ? pal.ink : pal.onAccent);
        final TextView mChat = makePillButton(act, "Группа / Канал", initialChat ? pal.accent : pal.surfaceAlt, initialChat ? pal.onAccent : pal.ink);
        mSelf.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        mChat.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        View.OnClickListener modeClick = new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                targetChat[0] = (v == mChat);
                stylePill(act, mSelf, targetChat[0] ? pal.surfaceAlt : pal.accent, targetChat[0] ? pal.ink : pal.onAccent);
                stylePill(act, mChat, targetChat[0] ? pal.accent : pal.surfaceAlt, targetChat[0] ? pal.onAccent : pal.ink);
                chatEt.setVisibility(targetChat[0] ? View.VISIBLE : View.GONE);
            }
        };
        mSelf.setOnClickListener(modeClick);
        mChat.setOnClickListener(modeClick);
        modeRow.addView(mSelf);
        modeRow.addView(DuotoneUI.spacer(act, 8, 1));
        modeRow.addView(mChat);
        box.addView(modeRow);
        box.addView(DuotoneUI.spacer(act, 1, 8));
        box.addView(chatEt);
        box.addView(DuotoneUI.spacer(act, 1, 12));

        final AlertDialog dlg = new AlertDialog.Builder(act).setView(box).create();
        if (onDismissed != null) {
            dlg.setOnDismissListener(new DialogInterface.OnDismissListener() {
                @Override
                public void onDismiss(DialogInterface dialog) {
                    onDismissed.run();
                }
            });
        }

        LinearLayout actions = new LinearLayout(act);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        final TextView activateBtn = makePillButton(act, "Активировать", pal.accent, pal.onAccent);
        final TextView cancelBtn = makePillButton(act, "Закрыть", pal.surfaceAlt, pal.ink);
        activateBtn.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.4f));
        cancelBtn.setLayoutParams(new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        cancelBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                dlg.dismiss();
            }
        });

        activateBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                String c = codeEt.getText() != null ? codeEt.getText().toString().trim() : "";
                if (c.isEmpty()) {
                    Toast.makeText(act, "Введите код", Toast.LENGTH_SHORT).show();
                    return;
                }
                long peer = prefillPeerId != 0L && !targetChat[0] ? prefillPeerId : selfId;
                if (targetChat[0]) {
                    try {
                        peer = Long.parseLong(chatEt.getText().toString().trim());
                    } catch (Throwable ignored) {
                        peer = 0L;
                    }
                    if (peer == 0L) {
                        Toast.makeText(act, "Укажите ID группы или канала", Toast.LENGTH_SHORT).show();
                        return;
                    }
                }
                activateBtn.setEnabled(false);
                activateBtn.setText("Активация...");
                HerBadgesV3.redeemCodeAsync(act, c, peer, new HerBadgesV3.RedeemCallback() {
                    @Override
                    public void onResult(HerBadgesV3.RedeemResult res) {
                        activateBtn.setEnabled(true);
                        activateBtn.setText("Активировать");
                        if (res.ok) {
                            Toast.makeText(act, "Значки активированы для ID " + res.peerId + "!", Toast.LENGTH_LONG).show();
                            dlg.dismiss();
                        } else {
                            infoTv.setText(!res.message.isEmpty() ? res.message : "Ошибка активации");
                            infoTv.setTextColor(0xFFFF6B6B);
                        }
                    }
                });
            }
        });

        actions.addView(cancelBtn);
        actions.addView(DuotoneUI.spacer(act, 8, 1));
        actions.addView(activateBtn);
        box.addView(actions);

        dlg.show();
        if (dlg.getWindow() != null) {
            dlg.getWindow().setBackgroundDrawableResource(android.R.color.transparent);
        }

        String cInit = prefillCode != null ? prefillCode.trim() : "";
        if (!cInit.isEmpty() && !cInit.toUpperCase().startsWith("HMX1-")) {
            HerBadgesV3.inspectCodeAsync(cInit, null, new HerBadgesV3.InspectCallback() {
                @Override
                public void onResult(HerBadgesV3.CodeInfo info) {
                    if (info.ok) {
                        if (!info.titleRu.isEmpty()) titleTv.setText(info.titleRu);
                        String meta = "Осталось активаций: " + info.remaining + " из " + info.max
                                + (info.allowChats ? " • Можно для групп/каналов" : " • Только профиль");
                        infoTv.setText(meta);
                        previewBadgesRow.removeAllViews();
                        for (int i = 0; i < info.presets.size(); i++) {
                            HerBadgesCatalog.BadgeDef def = HerBadgesCatalog.get(info.presets.get(i));
                            if (def == null) continue;
                            if (i == 0) previewIcon.setImageDrawable(HerBadgesV3.getBadgeDrawable(act, def.id, DuotoneUI.dp(act, 40f)));
                            if (previewBadgesRow.getChildCount() > 0) previewBadgesRow.addView(DuotoneUI.spacer(act, 6, 1));
                            previewBadgesRow.addView(makeBadgeChipPill(act, pal, def, true));
                        }
                        if (previewBadgesRow.getChildCount() > 0) previewBadgesRow.setVisibility(View.VISIBLE);
                    } else {
                        infoTv.setText(!info.message.isEmpty() ? info.message : "Проверьте код перед активацией");
                    }
                }
            });
        } else {
            infoTv.setText("Введите или вставьте код активации");
        }
    }

    private static EditText makeInput(Context ctx, ModPrefs.Palette pal, String hint, String value) {
        EditText et = new EditText(ctx);
        et.setHint(hint);
        et.setHintTextColor(pal.inkMuted);
        et.setTextColor(pal.ink);
        et.setTextSize(13.5f);
        et.setSingleLine(true);
        et.setText(value);
        et.setBackground(DuotoneUI.flatRect(ctx, pal.surface, 14f));
        int hp = DuotoneUI.dp(ctx, 12f);
        int vp = DuotoneUI.dp(ctx, 10f);
        et.setPadding(hp, vp, hp, vp);
        return et;
    }

    private static TextView makePillButton(Context ctx, String text, int bg, int fg) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setGravity(Gravity.CENTER);
        tv.setTextSize(13.5f);
        tv.setTypeface(Typeface.DEFAULT_BOLD);
        stylePill(ctx, tv, bg, fg);
        int hp = DuotoneUI.dp(ctx, 14f);
        int vp = DuotoneUI.dp(ctx, 10f);
        tv.setPadding(hp, vp, hp, vp);
        DuotoneUI.attachPressSpring(tv);
        return tv;
    }

    private static void stylePill(Context ctx, TextView tv, int bg, int fg) {
        tv.setTextColor(fg);
        tv.setBackground(DuotoneUI.pill(ctx, bg));
    }

    private static void rebuildSettingsIfPossible(Activity act) {
        try {
            if (act != null && act.getClass().getName().equals("her.mod.SettingsActivity")) {
                java.lang.reflect.Method m = act.getClass().getDeclaredMethod("buildScreen");
                m.setAccessible(true);
                m.invoke(act);
            }
        } catch (Throwable ignored) {}
    }
}
