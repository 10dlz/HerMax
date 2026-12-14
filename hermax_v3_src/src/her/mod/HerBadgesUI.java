package her.mod;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * Pure Material You 3 Badge Catalog, Redeem Code Sheet, Profile Badge Strip,
 * and Creator Panel for HerMax (zero AlertDialogs, zero emojis/PUA).
 */
public final class HerBadgesUI {

    private HerBadgesUI() {}

    /** Builds the compact badge + copy ID pill strip attached to MAX native profiles/chats/channels. */
    public static View buildProfileBadgesStrip(final Context ctx, final long entityId, final boolean isSelf) {
        if (ctx == null || (entityId == 0L && !isSelf)) return null;
        final HerTheme theme = HerTheme.resolve(ctx);
        final long resolvedId = (entityId == 0L && isSelf) ? ModBadges.getSelfUserId(ctx) : entityId;
        if (resolvedId == 0L) return null;

        List<String> ids = HerBadgesV3.getOrderedBadgeIds(ctx, resolvedId, isSelf, 0);
        boolean showIds = HerBadgesV3.isShowBadgesEnabled(ctx);
        boolean isGroup = resolvedId < 0L;

        LinearLayout card = new LinearLayout(ctx);
        card.setOrientation(LinearLayout.VERTICAL);
        int padH = HerShapes.dp(ctx, 14);
        int padV = HerShapes.dp(ctx, 11);
        card.setPadding(padH, padV, padH, padV);
        card.setBackground(HerShapes.squircleCard(theme.surfaceCard, theme.strokeSubtle, HerShapes.dpf(ctx, 20)));

        LinearLayout topRow = new LinearLayout(ctx);
        topRow.setOrientation(LinearLayout.HORIZONTAL);
        topRow.setGravity(Gravity.CENTER_VERTICAL);

        TextView idChip = new TextView(ctx);
        idChip.setText((isGroup ? "ID чата: " : "MAX ID: ") + resolvedId);
        idChip.setTextColor(theme.primaryAccent);
        idChip.setTextSize(12.5f);
        idChip.setTypeface(Typeface.MONOSPACE, Typeface.BOLD);
        idChip.setPadding(HerShapes.dp(ctx, 10), HerShapes.dp(ctx, 5), HerShapes.dp(ctx, 10), HerShapes.dp(ctx, 5));
        idChip.setBackground(HerShapes.rippleSquircle(theme.primaryContainer, theme.primaryAccent, theme.strokeSubtle, Math.max(2, HerShapes.dp(ctx, 1)), HerShapes.dpf(ctx, 12)));
        HerMotion.touch(idChip);
        idChip.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                ModCore.copyToClipboard(ctx, "MAX ID", String.valueOf(resolvedId), "MAX ID скопирован");
            }
        });
        topRow.addView(idChip);

        View flex = new View(ctx);
        topRow.addView(flex, new LinearLayout.LayoutParams(0, 1, 1f));

        final Activity hostAct = HerDialogs.findActivity(ctx);
        if (hostAct != null) {
            TextView actBtn = new TextView(ctx);
            actBtn.setText(isGroup ? "Выдать кодом" : (ids.isEmpty() ? "Значки" : ("Всего: " + ids.size())));
            actBtn.setTextColor(theme.textSecondary);
            actBtn.setTextSize(12f);
            actBtn.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            actBtn.setPadding(HerShapes.dp(ctx, 8), HerShapes.dp(ctx, 5), HerShapes.dp(ctx, 8), HerShapes.dp(ctx, 5));
            actBtn.setBackground(HerShapes.rippleSquircle(theme.surfaceElevated, theme.primaryContainer, 0, HerShapes.dpf(ctx, 12)));
            HerMotion.touch(actBtn);
            actBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    HerMotion.hapticTick(v);
                    if (isGroup || ids.isEmpty()) {
                        showRedeemModal(hostAct, "", resolvedId, null);
                    } else {
                        showHolderSheet(hostAct, resolvedId, isGroup ? ("Чат " + resolvedId) : ("Профиль " + resolvedId), ids.get(0));
                    }
                }
            });
            topRow.addView(actBtn);
        }
        card.addView(topRow);

        if (showIds && !ids.isEmpty()) {
            HorizontalScrollView hsv = new HorizontalScrollView(ctx);
            hsv.setHorizontalScrollBarEnabled(false);
            LinearLayout strip = new LinearLayout(ctx);
            strip.setOrientation(LinearLayout.HORIZONTAL);
            strip.setGravity(Gravity.CENTER_VERTICAL);
            strip.setPadding(0, HerShapes.dp(ctx, 9), 0, 0);

            int count = Math.min(ids.size(), 10);
            for (int i = 0; i < count; i++) {
                final String bId = ids.get(i);
                HerBadgesCatalog.BadgeDef def = HerBadgesCatalog.get(bId);
                if (def == null) continue;

                LinearLayout pill = new LinearLayout(ctx);
                pill.setOrientation(LinearLayout.HORIZONTAL);
                pill.setGravity(Gravity.CENTER_VERTICAL);
                pill.setPadding(HerShapes.dp(ctx, 8), HerShapes.dp(ctx, 5), HerShapes.dp(ctx, 10), HerShapes.dp(ctx, 5));
                pill.setBackground(HerShapes.rippleSquircle(theme.surfaceElevated, theme.primaryContainer, theme.strokeSubtle, Math.max(2, HerShapes.dp(ctx, 1)), HerShapes.dpf(ctx, 14)));

                ImageView iv = new ImageView(ctx);
                int bSz = HerShapes.dp(ctx, 18);
                iv.setImageDrawable(HerBadgesV3.createBadgeDrawable(bId, bSz));
                pill.addView(iv, new LinearLayout.LayoutParams(bSz, bSz));

                TextView nm = new TextView(ctx);
                nm.setText(def.nameRu);
                nm.setTextColor(theme.textPrimary);
                nm.setTextSize(12f);
                nm.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
                nm.setPadding(HerShapes.dp(ctx, 6), 0, 0, 0);
                pill.addView(nm);

                LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                plp.rightMargin = HerShapes.dp(ctx, 6);
                if (hostAct != null) {
                    HerMotion.touch(pill);
                    pill.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            HerMotion.hapticTick(v);
                            showHolderSheet(hostAct, resolvedId, isGroup ? ("Чат " + resolvedId) : ("MAX " + resolvedId), bId);
                        }
                    });
                }
                strip.addView(pill, plp);
            }
            hsv.addView(strip);
            card.addView(hsv);
        }
        return card;
    }

    /** Legacy settings bridge preserved for any external callers. */
    public static void appendSettingsBadgesSection(final Activity act, final LinearLayout parent, ModPrefs.Palette unused) {
        if (act == null || parent == null) return;
        HerTheme theme = HerTheme.resolve(act);
        TextView hint = new TextView(act);
        hint.setText("Облачные значки HerMax 2.4 управляются в разделе «Профиль и значки».");
        hint.setTextColor(theme.textSecondary);
        hint.setTextSize(13f);
        parent.addView(hint);
    }

    /** Shows Material You 3 Holder Details sheet for a user, group, or channel badge set. */
    public static void showHolderSheet(final Activity act, final long peerId, final String title, final String focusBadgeId) {
        if (act == null || act.isFinishing()) return;
        final HerTheme theme = HerTheme.resolve(act);
        final float d = act.getResources().getDisplayMetrics().density;

        HerBadgesCatalog.BadgeDef initFocus = HerBadgesCatalog.get(focusBadgeId);
        List<String> owned = HerBadgesV3.getOrderedBadgeIds(act, peerId, peerId == ModBadges.getSelfUserId(act), 0);
        if (initFocus == null && owned != null && !owned.isEmpty()) {
            initFocus = HerBadgesCatalog.get(owned.get(0));
        }
        final HerBadgesCatalog.BadgeDef[] activeFocus = new HerBadgesCatalog.BadgeDef[]{initFocus};

        LinearLayout body = new LinearLayout(act);
        body.setOrientation(LinearLayout.VERTICAL);

        final TextView[] tierPillRef = new TextView[1];
        final ImageView[] iconRef = new ImageView[1];
        final TextView[] titleRef = new TextView[1];
        final TextView[] descRef = new TextView[1];
        final Drawable[] holoBgRef = new Drawable[1];
        final LinearLayout[] heroRef = new LinearLayout[1];
        final int heroIconSz = Math.round(68 * d);
        final int hairline = Math.max(2, Math.round(1f * d));

        if (activeFocus[0] != null) {
            final float[] shimmerXY = new float[]{0f, 0f};
            final FrameLayout tiltWrap = new FrameLayout(act);
            tiltWrap.setClipChildren(false);
            tiltWrap.setClipToPadding(false);

            final LinearLayout hero = new LinearLayout(act);
            hero.setOrientation(LinearLayout.VERTICAL);
            hero.setGravity(Gravity.CENTER_HORIZONTAL);
            hero.setPadding(Math.round(18 * d), Math.round(18 * d), Math.round(18 * d), Math.round(16 * d));
            final Drawable holoBg = new Drawable() {
                private final android.graphics.Paint bgP = new android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG);
                private final android.graphics.Paint glowP = new android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG);
                private final android.graphics.Paint rimP = new android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG);
                private final android.graphics.RectF rect = new android.graphics.RectF();
                @Override
                public void draw(android.graphics.Canvas c) {
                    HerBadgesCatalog.BadgeDef focus = activeFocus[0];
                    if (focus == null) return;
                    android.graphics.Rect b = getBounds();
                    if (b.width() <= 0 || b.height() <= 0) return;
                    rect.set(b.left + hairline, b.top + hairline, b.right - hairline, b.bottom - hairline);
                    float r = 24f * d;
                    int endTone = HerTheme.blend(theme.surfaceElevated, focus.bg, theme.isDark ? 0.24f : 0.16f);
                    bgP.setStyle(android.graphics.Paint.Style.FILL);
                    bgP.setShader(new android.graphics.LinearGradient(
                            rect.left, rect.top, rect.right, rect.bottom,
                            theme.surfaceCard, endTone, android.graphics.Shader.TileMode.CLAMP));
                    c.drawRoundRect(rect, r, r, bgP);

                    float gx = rect.centerX() + shimmerXY[0] * rect.width() * 0.36f;
                    float gy = rect.centerY() + shimmerXY[1] * rect.height() * 0.34f;
                    float gr = Math.max(rect.width(), rect.height()) * 0.62f;
                    glowP.setStyle(android.graphics.Paint.Style.FILL);
                    glowP.setShader(new android.graphics.RadialGradient(
                            gx, gy, gr,
                            (focus.bg & 0x00FFFFFF) | 0x36000000, 0x00000000,
                            android.graphics.Shader.TileMode.CLAMP));
                    int sv = c.save();
                    android.graphics.Path cp = new android.graphics.Path();
                    cp.addRoundRect(rect, r, r, android.graphics.Path.Direction.CW);
                    c.clipPath(cp);
                    c.drawCircle(gx, gy, gr, glowP);
                    c.restoreToCount(sv);

                    rimP.setStyle(android.graphics.Paint.Style.STROKE);
                    rimP.setStrokeWidth(hairline);
                    rimP.setColor(theme.strokeSubtle);
                    c.drawRoundRect(rect, r, r, rimP);
                }
                @Override public void setAlpha(int a) {}
                @Override public void setColorFilter(android.graphics.ColorFilter cf) {}
                @Override public int getOpacity() { return android.graphics.PixelFormat.TRANSLUCENT; }
            };
            hero.setBackground(holoBg);

            TextView tierPill = new TextView(act);
            tierPill.setText(activeFocus[0].tierLabelRu() + " · " + activeFocus[0].category);
            tierPill.setTextColor(theme.primaryAccent);
            tierPill.setTextSize(11f);
            tierPill.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            tierPill.setPadding(Math.round(10 * d), Math.round(4 * d), Math.round(10 * d), Math.round(4 * d));
            tierPill.setBackground(HerShapes.squircleCard(theme.primaryContainer, 0, 0, 999 * d));
            hero.addView(tierPill, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            ImageView iv = new ImageView(act);
            iv.setImageDrawable(HerBadgesV3.createBadgeDrawable(activeFocus[0].id, heroIconSz));
            LinearLayout.LayoutParams ivLp = new LinearLayout.LayoutParams(heroIconSz, heroIconSz);
            ivLp.topMargin = Math.round(12 * d);
            ivLp.bottomMargin = Math.round(10 * d);
            hero.addView(iv, ivLp);

            TextView t = new TextView(act);
            t.setText(activeFocus[0].nameRu);
            t.setTextColor(theme.textPrimary);
            t.setTextSize(18f);
            t.setGravity(Gravity.CENTER);
            t.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            hero.addView(t);

            TextView cat = new TextView(act);
            cat.setText(activeFocus[0].descRu);
            cat.setTextColor(theme.textSecondary);
            cat.setTextSize(13f);
            cat.setGravity(Gravity.CENTER);
            cat.setPadding(Math.round(8 * d), Math.round(4 * d), Math.round(8 * d), 0);
            hero.addView(cat);

            tierPillRef[0] = tierPill;
            iconRef[0] = iv;
            titleRef[0] = t;
            descRef[0] = cat;
            holoBgRef[0] = holoBg;
            heroRef[0] = hero;

            HerMotion.attach3DTilt(hero, new HerMotion.TiltListener() {
                @Override
                public void onTilt(float normX, float normY, boolean active) {
                    shimmerXY[0] = normX;
                    shimmerXY[1] = normY;
                    holoBg.invalidateSelf();
                }
            });

            tiltWrap.addView(hero, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            hlp.bottomMargin = Math.round(12 * d);
            body.addView(tiltWrap, hlp);
        }

        if (owned != null && !owned.isEmpty()) {
            TextView lbl = new TextView(act);
            lbl.setText(owned.size() > 1
                    ? ("Все значки профиля (" + owned.size() + ") · нажмите для обзора")
                    : ("Все значки профиля (" + owned.size() + ")"));
            lbl.setTextColor(theme.primaryAccent);
            lbl.setTextSize(12.5f);
            lbl.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
            lbl.setPadding(0, Math.round(2 * d), 0, Math.round(6 * d));
            body.addView(lbl);

            HorizontalScrollView hsv = new HorizontalScrollView(act);
            hsv.setHorizontalScrollBarEnabled(false);
            LinearLayout row = new LinearLayout(act);
            row.setOrientation(LinearLayout.HORIZONTAL);
            final List<LinearLayout> chipViews = new ArrayList<>();
            final List<TextView> chipTexts = new ArrayList<>();
            final List<String> chipIds = new ArrayList<>();

            final Runnable syncChips = new Runnable() {
                @Override
                public void run() {
                    String curId = activeFocus[0] != null ? activeFocus[0].id : "";
                    for (int i = 0; i < chipViews.size(); i++) {
                        boolean sel = chipIds.get(i).equals(curId);
                        chipViews.get(i).setBackground(HerShapes.rippleSquircle(
                                sel ? theme.primaryContainer : theme.surfaceElevated,
                                theme.primaryContainer,
                                sel ? theme.primaryAccent : theme.strokeSubtle,
                                hairline, 14 * d));
                        chipTexts.get(i).setTextColor(sel ? theme.primaryAccent : theme.textPrimary);
                    }
                }
            };

            for (String bid : owned) {
                final HerBadgesCatalog.BadgeDef def = HerBadgesCatalog.get(bid);
                if (def == null) continue;
                LinearLayout chip = new LinearLayout(act);
                chip.setOrientation(LinearLayout.HORIZONTAL);
                chip.setGravity(Gravity.CENTER_VERTICAL);
                chip.setPadding(Math.round(9 * d), Math.round(6 * d), Math.round(10 * d), Math.round(6 * d));
                ImageView biv = new ImageView(act);
                int bsz = Math.round(18 * d);
                biv.setImageDrawable(HerBadgesV3.createBadgeDrawable(bid, bsz));
                chip.addView(biv, new LinearLayout.LayoutParams(bsz, bsz));
                TextView bn = new TextView(act);
                bn.setText(def.nameRu);
                bn.setTextColor(theme.textPrimary);
                bn.setTextSize(12f);
                bn.setPadding(Math.round(6 * d), 0, 0, 0);
                chip.addView(bn);
                HerMotion.touch(chip);
                chip.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        HerMotion.hapticTick(v);
                        activeFocus[0] = def;
                        if (tierPillRef[0] != null) tierPillRef[0].setText(def.tierLabelRu() + " · " + def.category);
                        if (iconRef[0] != null) iconRef[0].setImageDrawable(HerBadgesV3.createBadgeDrawable(def.id, heroIconSz));
                        if (titleRef[0] != null) titleRef[0].setText(def.nameRu);
                        if (descRef[0] != null) descRef[0].setText(def.descRu);
                        if (holoBgRef[0] != null) holoBgRef[0].invalidateSelf();
                        if (heroRef[0] != null) HerMotion.pop(heroRef[0]);
                        syncChips.run();
                    }
                });
                chipViews.add(chip);
                chipTexts.add(bn);
                chipIds.add(def.id);
                LinearLayout.LayoutParams chlp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                chlp.rightMargin = Math.round(6 * d);
                row.addView(chip, chlp);
            }
            syncChips.run();
            hsv.addView(row);
            body.addView(hsv);
        }

        String head = (title != null && !title.isEmpty()) ? title : ("MAX ID " + peerId);
        HerSheet.showBottomSheet(
                act, theme, head, "ID: " + peerId, body,
                "Активировать код", new View.OnClickListener() {
                    @Override public void onClick(View v) { showRedeemModal(act, "", peerId, null); }
                },
                "Копировать ID", new View.OnClickListener() {
                    @Override public void onClick(View v) { ModCore.copyToClipboard(act, "MAX ID", String.valueOf(peerId), "MAX ID скопирован"); }
                });
    }

    /** Clean Material You 3 Redeem Code Sheet compatible with new HerStore /api/redeem + RTDB badges[]. */
    public static void showRedeemModal(final Activity act, String prefillCode, final long initialPeerId, final Runnable onDismiss) {
        if (act == null || act.isFinishing()) return;
        final HerTheme theme = HerTheme.resolve(act);
        final float d = act.getResources().getDisplayMetrics().density;

        final Dialog dlg = HerSheet.createDialog(act, true);
        if (onDismiss != null) {
            dlg.setOnDismissListener(new android.content.DialogInterface.OnDismissListener() {
                @Override
                public void onDismiss(android.content.DialogInterface dialog) {
                    onDismiss.run();
                }
            });
        }

        LinearLayout sheet = HerSheet.makeSheetSurface(act, theme, true);
        HerSheet.addHeader(sheet, theme, "Активация кода",
                "Введите код от @HerDlz или ссылку из HerStore (поддерживаются профили, группы и каналы)");

        String cleanPrefill = prefillCode == null ? "" : HerBadgesV3.extractCodeFromInput(prefillCode);
        if (prefillCode != null && prefillCode.trim().toUpperCase(Locale.ROOT).startsWith("HMX1-")) {
            cleanPrefill = prefillCode.trim().toUpperCase(Locale.ROOT);
        }
        final EditText codeInput = HerSheet.makeMaterialInput(act, theme, "Код (например HER_VIP2026) или ссылка", cleanPrefill);
        LinearLayout.LayoutParams cilp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cilp.bottomMargin = Math.round(10 * d);
        sheet.addView(codeInput, cilp);

        // Target selector: Own Profile vs Last Viewed Chat/Channel/Group vs Manual ID
        final long selfId = ModBadges.getSelfUserId(act);
        final long lastChatId = HerBadgesV3.getLastViewedChatId(act);
        final long[] targetIdHolder = new long[]{initialPeerId != 0L ? initialPeerId : selfId};

        final LinearLayout targetRow = new LinearLayout(act);
        targetRow.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams trlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        trlp.bottomMargin = Math.round(10 * d);

        final TextView targetChipSelf = new TextView(act);
        final TextView targetChipChat = new TextView(act);
        final EditText peerIdInput = HerSheet.makeMaterialInput(act, theme, "ID получателя (профиль или -ID чата)",
                targetIdHolder[0] != 0L ? String.valueOf(targetIdHolder[0]) : "");

        final Runnable refreshTargetChips = new Runnable() {
            @Override
            public void run() {
                boolean isChatTarget = targetIdHolder[0] != 0L && targetIdHolder[0] == lastChatId && lastChatId != selfId;
                targetChipSelf.setText(selfId != 0L ? ("Мой профиль (" + selfId + ")") : "Мой профиль");
                targetChipSelf.setTextColor(!isChatTarget ? theme.onPrimaryAccent : theme.textSecondary);
                targetChipSelf.setBackground(HerShapes.rippleSquircle(
                        !isChatTarget ? theme.primaryAccent : theme.surfaceElevated, theme.primaryContainer, 0, 14 * d));
                if (lastChatId != 0L && lastChatId != selfId) {
                    targetChipChat.setVisibility(View.VISIBLE);
                    targetChipChat.setText("Чат (" + lastChatId + ")");
                    targetChipChat.setTextColor(isChatTarget ? theme.onPrimaryAccent : theme.textSecondary);
                    targetChipChat.setBackground(HerShapes.rippleSquircle(
                            isChatTarget ? theme.primaryAccent : theme.surfaceElevated, theme.primaryContainer, 0, 14 * d));
                } else {
                    targetChipChat.setVisibility(View.GONE);
                }
            }
        };

        targetChipSelf.setTextSize(12.5f);
        targetChipSelf.setGravity(Gravity.CENTER);
        targetChipSelf.setSingleLine(true);
        targetChipSelf.setEllipsize(TextUtils.TruncateAt.END);
        targetChipSelf.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        targetChipSelf.setPadding(Math.round(12 * d), Math.round(9 * d), Math.round(12 * d), Math.round(9 * d));
        HerMotion.touch(targetChipSelf);
        targetChipSelf.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                targetIdHolder[0] = selfId;
                if (selfId != 0L) peerIdInput.setText(String.valueOf(selfId));
                refreshTargetChips.run();
            }
        });
        LinearLayout.LayoutParams sclp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        targetRow.addView(targetChipSelf, sclp);

        targetChipChat.setTextSize(12.5f);
        targetChipChat.setGravity(Gravity.CENTER);
        targetChipChat.setSingleLine(true);
        targetChipChat.setEllipsize(TextUtils.TruncateAt.END);
        targetChipChat.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        targetChipChat.setPadding(Math.round(12 * d), Math.round(9 * d), Math.round(12 * d), Math.round(9 * d));
        HerMotion.touch(targetChipChat);
        targetChipChat.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                targetIdHolder[0] = lastChatId;
                peerIdInput.setText(String.valueOf(lastChatId));
                refreshTargetChips.run();
            }
        });
        LinearLayout.LayoutParams cclp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        cclp.leftMargin = Math.round(8 * d);
        targetRow.addView(targetChipChat, cclp);

        refreshTargetChips.run();
        sheet.addView(targetRow, trlp);

        LinearLayout.LayoutParams pilp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        pilp.bottomMargin = Math.round(10 * d);
        sheet.addView(peerIdInput, pilp);

        // Live preview card container
        final LinearLayout previewBox = new LinearLayout(act);
        previewBox.setOrientation(LinearLayout.VERTICAL);
        previewBox.setPadding(Math.round(14 * d), Math.round(12 * d), Math.round(14 * d), Math.round(12 * d));
        previewBox.setBackground(HerShapes.squircleCard(theme.surfaceElevated, 0, 18 * d));
        previewBox.setVisibility(View.GONE);
        LinearLayout.LayoutParams pblp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        pblp.bottomMargin = Math.round(12 * d);
        sheet.addView(previewBox, pblp);

        // Action row: Check & Activate
        LinearLayout btnRow = new LinearLayout(act);
        btnRow.setOrientation(LinearLayout.HORIZONTAL);

        final TextView checkBtn = HerSheet.makePillBtn(act, theme, "Проверить", 0, null);
        final TextView redeemBtn = HerSheet.makePillBtn(act, theme, "Активировать", 1, null);

        checkBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                String raw = codeInput.getText() == null ? "" : codeInput.getText().toString().trim();
                previewBox.setVisibility(View.VISIBLE);
                renderInspectLoading(act, previewBox, theme, "Проверяем код в HerStore...");
                HerBadgesV3.inspectCodeAsync(raw, null, new HerBadgesV3.InspectCallback() {
                    @Override
                    public void onResult(HerBadgesV3.CodeInfo info) {
                        renderCodePreview(act, previewBox, theme, info);
                    }
                });
            }
        });

        redeemBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                HerMotion.hapticTick(v);
                String raw = codeInput.getText() == null ? "" : codeInput.getText().toString().trim();
                long pid = targetIdHolder[0];
                try {
                    String pidTxt = peerIdInput.getText() == null ? "" : peerIdInput.getText().toString().trim();
                    if (!pidTxt.isEmpty()) pid = Long.parseLong(pidTxt);
                } catch (Throwable ignored) {}
                String kind = pid < 0L ? "chat" : "user";

                previewBox.setVisibility(View.VISIBLE);
                renderInspectLoading(act, previewBox, theme, "Активируем код...");
                redeemBtn.setEnabled(false);
                HerBadgesV3.redeemCodeAsync(act, raw, pid, kind, new HerBadgesV3.RedeemCallback() {
                    @Override
                    public void onResult(HerBadgesV3.RedeemResult res) {
                        redeemBtn.setEnabled(true);
                        if (res.ok) {
                            Toast.makeText(act, res.already ? "Код уже активирован" : "Значок активирован!", Toast.LENGTH_SHORT).show();
                            dlg.dismiss();
                        } else {
                            renderInspectError(act, previewBox, theme, res.message);
                        }
                    }
                });
            }
        });

        LinearLayout.LayoutParams blp1 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        blp1.rightMargin = Math.round(8 * d);
        btnRow.addView(checkBtn, blp1);
        btnRow.addView(redeemBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.25f));
        sheet.addView(btnRow);

        if (!cleanPrefill.isEmpty()) {
            checkBtn.performClick();
        }

        HerMotion.rise(sheet);
        HerSheet.present(dlg, sheet, true);
    }

    private static void renderInspectLoading(Context ctx, LinearLayout box, HerTheme theme, String text) {
        box.removeAllViews();
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextColor(theme.textSecondary);
        tv.setTextSize(13f);
        box.addView(tv);
    }

    private static void renderInspectError(Context ctx, LinearLayout box, HerTheme theme, String msg) {
        box.removeAllViews();
        TextView tv = new TextView(ctx);
        tv.setText(msg != null && !msg.isEmpty() ? msg : "Не удалось проверить код");
        tv.setTextColor(theme.isDark ? 0xFFFF8A80 : 0xFFC62828);
        tv.setTextSize(13f);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        box.addView(tv);
    }

    private static void renderCodePreview(Context ctx, LinearLayout box, HerTheme theme, HerBadgesV3.CodeInfo info) {
        box.removeAllViews();
        if (info == null || !info.ok) {
            renderInspectError(ctx, box, theme, info == null ? "Код не найден" : info.message);
            return;
        }
        float d = ctx.getResources().getDisplayMetrics().density;

        LinearLayout iconsRow = new LinearLayout(ctx);
        iconsRow.setOrientation(LinearLayout.HORIZONTAL);
        iconsRow.setGravity(Gravity.CENTER_VERTICAL);
        if (info.presets != null) {
            for (String preset : info.presets) {
                HerBadgesCatalog.BadgeDef def = HerBadgesCatalog.get(preset);
                if (def == null) continue;
                LinearLayout pill = new LinearLayout(ctx);
                pill.setOrientation(LinearLayout.HORIZONTAL);
                pill.setGravity(Gravity.CENTER_VERTICAL);
                pill.setPadding(Math.round(8 * d), Math.round(5 * d), Math.round(10 * d), Math.round(5 * d));
                pill.setBackground(HerShapes.squircleCard(theme.primaryContainer, 0, 14 * d));
                ImageView iv = new ImageView(ctx);
                int sz = Math.round(20 * d);
                iv.setImageDrawable(HerBadgesV3.createBadgeDrawable(def.id, sz));
                pill.addView(iv, new LinearLayout.LayoutParams(sz, sz));
                TextView nm = new TextView(ctx);
                nm.setText(def.nameRu);
                nm.setTextColor(theme.textPrimary);
                nm.setTextSize(12.5f);
                nm.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
                nm.setPadding(Math.round(6 * d), 0, 0, 0);
                pill.addView(nm);
                LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                plp.rightMargin = Math.round(6 * d);
                iconsRow.addView(pill, plp);
            }
        }
        box.addView(iconsRow);

        String titleText = (info.titleRu != null && !info.titleRu.isEmpty()) ? info.titleRu : ("Код " + info.code);
        TextView tTv = new TextView(ctx);
        tTv.setText(titleText);
        tTv.setTextColor(theme.textPrimary);
        tTv.setTextSize(14.5f);
        tTv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        tTv.setPadding(0, Math.round(8 * d), 0, 0);
        box.addView(tTv);

        TextView meta = new TextView(ctx);
        String scope = info.allowChats ? "Профили, группы и каналы" : "Только личные профили";
        String rem = info.max > 0 ? ("Осталось " + info.remaining + " из " + info.max) : "Активен";
        meta.setText(scope + " · " + rem);
        meta.setTextColor(theme.textSecondary);
        meta.setTextSize(12f);
        meta.setPadding(0, Math.round(3 * d), 0, 0);
        box.addView(meta);
    }

    /** Full scrollable 34-badge Material You 3 catalog sheet. */
    public static void showCatalogSheet(final Activity act) {
        if (act == null || act.isFinishing()) return;
        final HerTheme theme = HerTheme.resolve(act);
        final float d = act.getResources().getDisplayMetrics().density;

        final Dialog dlg = HerSheet.createDialog(act, true);
        LinearLayout sheet = HerSheet.makeSheetSurface(act, theme, true);
        HerSheet.addHeader(sheet, theme, "Каталог значков",
                "34 векторных бейджа Material You 3 для профилей, групп и каналов");

        final String[] cats = new String[]{"Все", "Официальные", "Поддержка", "Экосистема", "Комьюнити", "Редкие", "Стиль"};
        final String[] activeCat = new String[]{"Все"};

        HorizontalScrollView catScroll = new HorizontalScrollView(act);
        catScroll.setHorizontalScrollBarEnabled(false);
        final LinearLayout catRow = new LinearLayout(act);
        catRow.setOrientation(LinearLayout.HORIZONTAL);

        final ScrollView sv = new ScrollView(act);
        sv.setVerticalScrollBarEnabled(false);
        final LinearLayout list = new LinearLayout(act);
        list.setOrientation(LinearLayout.VERTICAL);
        sv.addView(list);

        final Runnable rebuildList = new Runnable() {
            @Override
            public void run() {
                catRow.removeAllViews();
                for (final String c : cats) {
                    boolean sel = c.equals(activeCat[0]);
                    TextView pill = new TextView(act);
                    pill.setText(c);
                    pill.setTextSize(12.5f);
                    pill.setSingleLine(true);
                    pill.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
                    pill.setTextColor(sel ? theme.onPrimaryAccent : theme.textSecondary);
                    pill.setPadding(Math.round(13 * d), Math.round(7 * d), Math.round(13 * d), Math.round(7 * d));
                    pill.setBackground(HerShapes.rippleSquircle(
                            sel ? theme.primaryAccent : theme.surfaceElevated, theme.primaryContainer, 0, 16 * d));
                    HerMotion.touch(pill);
                    final Runnable self = this;
                    pill.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            HerMotion.hapticTick(v);
                            activeCat[0] = c;
                            self.run();
                        }
                    });
                    LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(
                            ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                    plp.rightMargin = Math.round(7 * d);
                    catRow.addView(pill, plp);
                }

                list.removeAllViews();
                for (Map.Entry<String, HerBadgesCatalog.BadgeDef> e : HerBadgesCatalog.BADGES.entrySet()) {
                    final HerBadgesCatalog.BadgeDef def = e.getValue();
                    if (!"Все".equals(activeCat[0]) && !activeCat[0].equals(def.category)) continue;

                    LinearLayout row = new LinearLayout(act);
                    row.setOrientation(LinearLayout.HORIZONTAL);
                    row.setGravity(Gravity.CENTER_VERTICAL);
                    row.setPadding(Math.round(12 * d), Math.round(10 * d), Math.round(12 * d), Math.round(10 * d));
                    row.setBackground(HerShapes.rippleSquircle(theme.surfaceElevated, theme.primaryContainer, theme.strokeSubtle, Math.max(2, Math.round(1f * d)), 18 * d));

                    ImageView iv = new ImageView(act);
                    int bSz = Math.round(36 * d);
                    iv.setImageDrawable(HerBadgesV3.createBadgeDrawable(def.id, bSz));
                    row.addView(iv, new LinearLayout.LayoutParams(bSz, bSz));

                    LinearLayout col = new LinearLayout(act);
                    col.setOrientation(LinearLayout.VERTICAL);
                    LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                    clp.leftMargin = Math.round(12 * d);

                    TextView nm = new TextView(act);
                    nm.setText(def.nameRu + " (" + def.id + ")");
                    nm.setTextColor(theme.textPrimary);
                    nm.setTextSize(14f);
                    nm.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
                    col.addView(nm);

                    TextView ds = new TextView(act);
                    ds.setText(def.category + " · " + def.descRu);
                    ds.setTextColor(theme.textSecondary);
                    ds.setTextSize(12f);
                    col.addView(ds);

                    row.addView(col, clp);

                    LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                    rlp.bottomMargin = Math.round(7 * d);
                    HerMotion.touch(row);
                    row.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            HerMotion.hapticTick(v);
                            dlg.dismiss();
                            showRedeemModal(act, "", 0L, null);
                        }
                    });
                    list.addView(row, rlp);
                }
            }
        };

        catScroll.addView(catRow);
        LinearLayout.LayoutParams cslp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cslp.bottomMargin = Math.round(10 * d);
        sheet.addView(catScroll, cslp);

        rebuildList.run();

        LinearLayout.LayoutParams svlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.round(act.getResources().getDisplayMetrics().heightPixels * 0.50f));
        svlp.bottomMargin = Math.round(12 * d);
        sheet.addView(sv, svlp);

        LinearLayout actions = new LinearLayout(act);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        TextView closeBtn = HerSheet.makePillBtn(act, theme, "Закрыть", 0, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        LinearLayout.LayoutParams ab1 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        ab1.rightMargin = Math.round(8 * d);
        actions.addView(closeBtn, ab1);

        TextView codeBtn = HerSheet.makePillBtn(act, theme, "Ввести код", 1, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                dlg.dismiss();
                showRedeemModal(act, "", 0L, null);
            }
        });
        actions.addView(codeBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.2f));
        sheet.addView(actions);

        HerMotion.rise(sheet);
        HerSheet.present(dlg, sheet, true);
    }

    /** Creator panel (unlocked only when self MAX ID == 130431202). */
    public static void showCreatorGrantSheet(final Activity act, final Runnable onDone) {
        if (act == null || act.isFinishing()) return;
        final HerTheme theme = HerTheme.resolve(act);
        final float d = act.getResources().getDisplayMetrics().density;

        final Dialog dlg = HerSheet.createDialog(act, true);
        LinearLayout sheet = HerSheet.makeSheetSurface(act, theme, true);
        HerSheet.addHeader(sheet, theme, "Панель создателя",
                "Быстрая выдача облачного статуса пользователю или чату по MAX ID");

        final EditText idInput = HerSheet.makeMaterialInput(act, theme, "MAX ID (или -ID чата)",
                String.valueOf(ModBadges.getSelfUserId(act)));
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ilp.bottomMargin = Math.round(10 * d);
        sheet.addView(idInput, ilp);

        final int[] masks = new int[]{2, 4, 1, 7, 0};
        final String[] titles = new String[]{"Галочка", "Друг", "HerMax", "Все", "Снять"};
        final int[] selIdx = new int[]{0};

        HorizontalScrollView hsv = new HorizontalScrollView(act);
        hsv.setHorizontalScrollBarEnabled(false);
        final LinearLayout chipsRow = new LinearLayout(act);
        chipsRow.setOrientation(LinearLayout.HORIZONTAL);
        final Runnable renderChips = new Runnable() {
            @Override
            public void run() {
                chipsRow.removeAllViews();
                for (int i = 0; i < titles.length; i++) {
                    final int idx = i;
                    boolean sel = idx == selIdx[0];
                    TextView pill = new TextView(act);
                    pill.setText(titles[i]);
                    pill.setTextSize(12.5f);
                    pill.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
                    pill.setTextColor(sel ? theme.onPrimaryAccent : theme.textPrimary);
                    pill.setPadding(Math.round(13 * d), Math.round(8 * d), Math.round(13 * d), Math.round(8 * d));
                    pill.setBackground(HerShapes.rippleSquircle(
                            sel ? theme.primaryAccent : theme.surfaceElevated, theme.primaryContainer, 0, 14 * d));
                    final Runnable self = this;
                    pill.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            HerMotion.hapticTick(v);
                            selIdx[0] = idx;
                            self.run();
                        }
                    });
                    LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                            ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                    lp.rightMargin = Math.round(6 * d);
                    chipsRow.addView(pill, lp);
                }
            }
        };
        renderChips.run();
        hsv.addView(chipsRow);
        LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        hlp.bottomMargin = Math.round(14 * d);
        sheet.addView(hsv, hlp);

        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        TextView closeBtn = HerSheet.makePillBtn(act, theme, "Закрыть", 0, new View.OnClickListener() {
            @Override public void onClick(View v) { dlg.dismiss(); }
        });
        LinearLayout.LayoutParams b1 = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        b1.rightMargin = Math.round(8 * d);
        row.addView(closeBtn, b1);

        TextView sendBtn = HerSheet.makePillBtn(act, theme, "Применить", 1, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    long target = Long.parseLong(idInput.getText().toString().trim());
                    ModCloud.pushOwnerGrantAsync(act, target, masks[selIdx[0]], new Runnable() {
                        @Override
                        public void run() {
                            HerBadgesV3.syncAllAsync(act, true, onDone);
                        }
                    });
                    dlg.dismiss();
                } catch (Throwable t) {
                    Toast.makeText(act, "Введите корректный MAX ID", Toast.LENGTH_SHORT).show();
                }
            }
        });
        row.addView(sendBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.2f));
        sheet.addView(row);

        HerMotion.rise(sheet);
        HerSheet.present(dlg, sheet, true);
    }
}
