/* 24/7 Telegram bot webhook (@herpostbot) on Cloudflare Pages Functions.
 * Accepts bug reports, feature ideas, post suggestions & questions split by app,
 * forwards them to the admin with 1-reply support, and provides admin channel posting.
 */
import { json, read, write } from './messages.js';

const APPS = [
  { id: 'hermax', label: 'HerMax' },
  { id: 'hergram', label: 'HerGram' },
  { id: 'hertok', label: 'HerTok' },
  { id: 'hertube', label: 'HerTube' },
  { id: 'herlauncher', label: 'HerLauncher' },
  { id: 'herstore', label: 'HerStore' },
];

const KINDS = [
  { id: 'bug', label: 'Баг / ошибка' },
  { id: 'idea', label: 'Идея / фича' },
  { id: 'post', label: 'Предложить пост' },
  { id: 'question', label: 'Вопрос' },
];

const APP_MAP = Object.fromEntries(APPS.map((a) => [a.id, a.label]));
const KIND_MAP = Object.fromEntries(KINDS.map((k) => [k.id, k.label]));

const CUSTOM_EMOJI_MAP = {
  hermax: ['5213329856204418124', '💜'],
  hergram: ['5213132283413837068', '✈️'],
  herstore: ['5213035212857981386', '🛍️'],
  rocket: ['5213305525214688565', '🚀'],
  sparkles: ['5213372896071691812', '✨'],
  flame: ['5213151194154842077', '🔥'],
  shield: ['5212933220269599624', '🛡️'],
  download: ['5213341078953964365', '⬇️'],
  check: ['5212986194396230541', '✅'],
  bug: ['5212936746437753002', '🐞'],
  bolt: ['5213310464427077385', '⚡'],
  crown: ['5213143145386127324', '👑'],
  heart: ['5213325922014376056', '💜'],
  kitty: ['5213366195922710262', '🐱'],
  music: ['5213440408662616766', '🎵'],
  star: ['5213257249782278479', '⭐'],
  code: ['5213329276383835527', '💻'],
  bell: ['5213399975840494252', '🔔'],
  thumb_up: ['5213295092739126558', '👍'],
};

function formatPostHtml(raw) {
  let out = esc(raw);
  out = out.replace(/\*\*([^*\n]+)\*\*/g, '<b>$1</b>');
  out = out.replace(/`([^`\n]+)`/g, '<code>$1</code>');
  out = out.replace(/:([a-z_]+):/gi, (m, key) => {
    const entry = CUSTOM_EMOJI_MAP[String(key).toLowerCase()];
    if (!entry) return m;
    return `<tg-emoji emoji-id="${entry[0]}">${entry[1]}</tg-emoji>`;
  });
  return out;
}

const STATE_ROOT = 'herstorePrivate/herpostbot';

function esc(str) {
  return String(str || '')
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;');
}

function appKeyboard() {
  const rows = [];
  for (let i = 0; i < APPS.length; i += 2) {
    const row = [{ text: APPS[i].label, callback_data: `app:${APPS[i].id}` }];
    if (APPS[i + 1]) row.push({ text: APPS[i + 1].label, callback_data: `app:${APPS[i + 1].id}` });
    rows.push(row);
  }
  return { inline_keyboard: rows };
}

function kindKeyboard(appId) {
  return {
    inline_keyboard: [
      [
        { text: 'Баг / ошибка', callback_data: `kind:${appId}:bug` },
        { text: 'Идея / фича', callback_data: `kind:${appId}:idea` },
      ],
      [
        { text: 'Предложить пост', callback_data: `kind:${appId}:post` },
        { text: 'Вопрос', callback_data: `kind:${appId}:question` },
      ],
      [{ text: '« Другое приложение', callback_data: 'back:apps' }],
    ],
  };
}

async function tg(env, method, payload) {
  const res = await fetch(`https://api.telegram.org/bot${env.HERPOSTBOT_TOKEN}/${method}`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(payload),
    signal: AbortSignal.timeout(9000),
  });
  const data = await res.json().catch(() => null);
  return data || { ok: false, status: res.status };
}

async function sendText(env, chatId, text, extra = {}) {
  return tg(env, 'sendMessage', {
    chat_id: chatId,
    text,
    parse_mode: 'HTML',
    disable_web_page_preview: true,
    ...extra,
  });
}

async function getUserState(env, userId) {
  const data = await read(env, `${STATE_ROOT}/users/${userId}`);
  return data && typeof data === 'object' ? data : {};
}

async function saveUserState(env, userId, state) {
  await write(env, `${STATE_ROOT}/users/${userId}`, state);
}

async function getSettings(env) {
  const data = await read(env, `${STATE_ROOT}/settings`);
  return data && typeof data === 'object' ? data : {};
}

async function saveSettings(env, settings) {
  await write(env, `${STATE_ROOT}/settings`, settings);
}

function getAdminId(env) {
  const n = Number(env.HERPOSTBOT_ADMIN_ID);
  return Number.isSafeInteger(n) && n > 0 ? n : 0;
}

function formatSender(from) {
  const name = esc([from?.first_name, from?.last_name].filter(Boolean).join(' ') || 'Пользователь');
  const uname = from?.username ? ` (@${esc(from.username)})` : '';
  return `${name}${uname} · <code>${from?.id || 0}</code>`;
}

async function showStart(env, chatId, isAdmin) {
  const adminHint = isAdmin ? '\n\nРежим админа активен: /panel — постинг в канал.' : '';
  await sendText(
    env,
    chatId,
    `<b>HerStore Обратная связь</b>\n\nВыбери приложение, по которому хочешь отправить баг, идею, вопрос или пост для канала:${adminHint}`,
    { reply_markup: appKeyboard() },
  );
}

async function handleAdminMessage(env, msg, adminId) {
  const text = (msg.text || '').trim();
  const chatId = msg.chat.id;

  if (text === '/start' || text === '/panel') {
    const cfg = await getSettings(env);
    const ch = cfg.channel || '@HerMaxs';
    await sendText(
      env,
      chatId,
      `<b>Панель @herpostbot</b>\n\nКанал для публикаций: <code>${esc(ch)}</code>\n\nКоманды:\n• <code>/post текст</code> — подготовить пост в канал (можно фото/видео с подписью <code>/post ...</code>)\n• <code>/channel @username</code> — сменить целевой канал\n• <code>/ban ID</code> и <code>/unban ID</code> — бан/разбан пользователя\n• Ответь (Reply) на любое пересланное сообщение пользователя, чтобы ответить ему от имени команды.\n\nРежим обратной связи тоже работает ниже:`,
      { reply_markup: appKeyboard() },
    );
    return;
  }

  if (text.startsWith('/channel')) {
    const ch = text.replace(/^\/channel\s*/i, '').trim();
    if (!ch) {
      const cfg = await getSettings(env);
      await sendText(env, chatId, `Текущий канал: <code>${esc(cfg.channel || '@HerMaxs')}</code>\nПример: <code>/channel @HerMaxs</code>`);
      return;
    }
    const cfg = await getSettings(env);
    cfg.channel = ch;
    await saveSettings(env, cfg);
    await sendText(env, chatId, `Целевой канал обновлён: <code>${esc(ch)}</code>`);
    return;
  }

  if (text.startsWith('/ban ')) {
    const uid = text.slice(5).trim().replace(/[^0-9-]/g, '');
    if (uid) {
      await write(env, `${STATE_ROOT}/banned/${uid}`, true);
      await sendText(env, chatId, `Пользователь <code>${uid}</code> заблокирован.`);
    }
    return;
  }

  if (text.startsWith('/unban ')) {
    const uid = text.slice(7).trim().replace(/[^0-9-]/g, '');
    if (uid) {
      await write(env, `${STATE_ROOT}/banned/${uid}`, null);
      await sendText(env, chatId, `Пользователь <code>${uid}</code> разблокирован.`);
    }
    return;
  }

  // Reply to a forwarded user ticket -> send admin's reply back to that user
  if (msg.reply_to_message && msg.reply_to_message.message_id) {
    const refId = msg.reply_to_message.message_id;
    const ticket = await read(env, `${STATE_ROOT}/tickets/${refId}`);
    if (ticket && ticket.chatId) {
      const appLabel = APP_MAP[ticket.app] || 'HerStore';
      if (text) {
        const res = await sendText(
          env,
          ticket.chatId,
          `<b>Ответ от команды ${esc(appLabel)}:</b>\n\n${esc(text)}`,
          ticket.userMsgId ? { reply_to_message_id: ticket.userMsgId } : {},
        );
        await sendText(env, chatId, res.ok ? `Ответ отправлен пользователю <code>${ticket.chatId}</code>.` : `Не удалось отправить ответ: ${esc(res.description || 'ошибка')}`);
      } else {
        await sendText(env, ticket.chatId, `<b>Ответ от команды ${esc(appLabel)}:</b>`);
        const cp = await tg(env, 'copyMessage', {
          chat_id: ticket.chatId,
          from_chat_id: chatId,
          message_id: msg.message_id,
        });
        await sendText(env, chatId, cp.ok ? `Ответ (медиа) отправлен пользователю <code>${ticket.chatId}</code>.` : `Не удалось отправить ответ: ${esc(cp.description || 'ошибка')}`);
      }
      return;
    }
  }

  // Admin /post draft -> preview before publishing
  const caption = (msg.caption || '').trim();
  const isPostCmd = text === '/post' || text.startsWith('/post ') || caption.startsWith('/post');
  const st = await getUserState(env, adminId);

  if (text === '/post') {
    st.mode = 'await_post';
    await saveUserState(env, adminId, st);
    await sendText(env, chatId, 'Отправь текст, фото или видео следующим сообщением — я покажу предпросмотр перед публикацией в канал.');
    return;
  }

  if (isPostCmd || st.mode === 'await_post') {
    st.mode = null;
    await saveUserState(env, adminId, st);

    const cfg = await getSettings(env);
    const channel = cfg.channel || '@HerMaxs';
    const draftId = `d_${msg.message_id}_${Date.now().toString(36)}`;
    const cleanText = text.startsWith('/post ') ? formatPostHtml(text.slice(6).trim()) : (st.mode === null && !hasMedia && text && !isPostCmd ? formatPostHtml(text) : '');
    const cleanCaption = caption.startsWith('/post ') ? formatPostHtml(caption.slice(6).trim()) : (caption === '/post' ? '' : (caption ? formatPostHtml(caption) : ''));

    await write(env, `${STATE_ROOT}/drafts/${draftId}`, {
      fromChatId: chatId,
      messageId: msg.message_id,
      cleanText,
      cleanCaption,
      hasMedia: Boolean(msg.photo || msg.video || msg.document || msg.animation),
      channel,
    });

    const preview = cleanText || cleanCaption || 'Медиа-пост';
    await sendText(
      env,
      chatId,
      `<b>Предпросмотр поста:</b>\n\n${preview}`,
      {
        reply_markup: {
          inline_keyboard: [
            [
              { text: `В @HerMaxs`, callback_data: `pubch:${draftId}:@HerMaxs` },
              { text: `В @HerDlz10`, callback_data: `pubch:${draftId}:@HerDlz10` },
            ],
            [
              { text: `В ${channel}`, callback_data: `pub:${draftId}` },
              { text: 'Отмена', callback_data: `pubcancel:${draftId}` },
            ],
          ],
        },
      },
    );
    return;
  }

  if (text === '/bug' || text === '/idea') {
    await saveUserState(env, adminId, { app: null, kind: text.slice(1), lastAt: Date.now() });
    await sendText(env, chatId, 'Выбери приложение (тест формы обратной связи):', { reply_markup: appKeyboard() });
    return;
  }

  if (st.app && APP_MAP[st.app] && st.kind && KIND_MAP[st.kind] && !text.startsWith('/')) {
    await handleUserMessage(env, msg, adminId);
    return;
  }

  await showStart(env, chatId, true);
}

async function handleUserMessage(env, msg, adminId) {
  const userId = msg.from?.id;
  const chatId = msg.chat?.id;
  if (!userId || !chatId) return;

  const isBanned = await read(env, `${STATE_ROOT}/banned/${userId}`);
  if (isBanned) return;

  const text = (msg.text || '').trim();
  if (text === '/start' || text === '/menu' || text === '/new') {
    await saveUserState(env, userId, { app: null, kind: null, lastAt: Date.now() });
    await showStart(env, chatId, false);
    return;
  }

  if (text === '/bug' || text === '/idea' || text === '/post') {
    await saveUserState(env, userId, { app: null, kind: text.slice(1), lastAt: Date.now() });
    await sendText(env, chatId, 'Выбери приложение, к которому относится обращение:', {
      reply_markup: appKeyboard(),
    });
    return;
  }

  const st = await getUserState(env, userId);
  if (!st.app || !APP_MAP[st.app]) {
    await sendText(env, chatId, 'Сначала выбери приложение, по которому пишешь:', {
      reply_markup: appKeyboard(),
    });
    return;
  }
  if (!st.kind || !KIND_MAP[st.kind]) {
    await sendText(env, chatId, `Приложение: <b>${esc(APP_MAP[st.app])}</b>\nТеперь выбери тему обращения:`, {
      reply_markup: kindKeyboard(st.app),
    });
    return;
  }

  const now = Date.now();
  if (st.lastSubmitAt && now - st.lastSubmitAt < 3000) {
    await sendText(env, chatId, 'Не так быстро, подожди пару секунд перед следующей отправкой.');
    return;
  }

  if (!adminId) {
    await sendText(env, chatId, 'Бот временно не привязан к администратору.');
    return;
  }

  const appLabel = APP_MAP[st.app];
  const kindLabel = KIND_MAP[st.kind];
  const hasMedia = Boolean(msg.photo || msg.video || msg.document || msg.voice || msg.video_note || msg.animation || msg.audio);
  const header = `<b>[${esc(appLabel)} · ${esc(kindLabel)}]</b>\nОт: ${formatSender(msg.from)}`;

  let ticketIds = [];
  if (!hasMedia && text) {
    const sent = await sendText(
      env,
      adminId,
      `${header}\n\n${esc(text)}`,
      st.kind === 'post'
        ? {
            reply_markup: {
              inline_keyboard: [[{ text: 'Опубликовать как пост', callback_data: `fwdpub:${chatId}:${msg.message_id}` }]],
            },
          }
        : {},
    );
    if (sent.ok && sent.result?.message_id) ticketIds.push(sent.result.message_id);
  } else {
    const head = await sendText(env, adminId, header);
    if (head.ok && head.result?.message_id) ticketIds.push(head.result.message_id);
    const copied = await tg(env, 'copyMessage', {
      chat_id: adminId,
      from_chat_id: chatId,
      message_id: msg.message_id,
      ...(head.ok && head.result?.message_id ? { reply_to_message_id: head.result.message_id } : {}),
    });
    if (copied.ok && copied.result?.message_id) ticketIds.push(copied.result.message_id);
  }

  const ticketData = {
    chatId,
    userMsgId: msg.message_id,
    app: st.app,
    kind: st.kind,
    ts: now,
  };
  for (const tid of ticketIds) {
    await write(env, `${STATE_ROOT}/tickets/${tid}`, ticketData);
  }

  st.lastSubmitAt = now;
  await saveUserState(env, userId, st);

  await sendText(
    env,
    chatId,
    `Принято! Сообщение для <b>${esc(appLabel)}</b> (${esc(kindLabel)}) передано @HerDlz10.\n\nМожешь дописать детали или приложить ещё скриншоты, либо сменить раздел:`,
    {
      reply_markup: {
        inline_keyboard: [[{ text: 'Выбрать другое приложение', callback_data: 'back:apps' }]],
      },
    },
  );
}

async function handleCallback(env, cq, adminId) {
  const data = cq.data || '';
  const fromId = cq.from?.id;
  const chatId = cq.message?.chat?.id;
  const msgId = cq.message?.message_id;
  if (!fromId || !chatId) return;

  await tg(env, 'answerCallbackQuery', { callback_query_id: cq.id });

  if (data === 'back:apps') {
    const st = await getUserState(env, fromId);
    st.app = null;
    st.kind = null;
    await saveUserState(env, fromId, st);
    await tg(env, 'editMessageText', {
      chat_id: chatId,
      message_id: msgId,
      text: '<b>HerStore Обратная связь</b>\n\nВыбери приложение:',
      parse_mode: 'HTML',
      reply_markup: appKeyboard(),
    });
    return;
  }

  if (data.startsWith('app:')) {
    const appId = data.slice(4);
    if (!APP_MAP[appId]) return;
    const st = await getUserState(env, fromId);
    st.app = appId;
    if (st.kind && KIND_MAP[st.kind]) {
      await saveUserState(env, fromId, st);
      await tg(env, 'editMessageText', {
        chat_id: chatId,
        message_id: msgId,
        text: `Выбрано: <b>${esc(APP_MAP[appId])} · ${esc(KIND_MAP[st.kind])}</b>\n\nОтправь описание, скриншот, видео или файл (укажи модель телефона и версию Android, если это баг).`,
        parse_mode: 'HTML',
        reply_markup: { inline_keyboard: [[{ text: '« Сменить раздел', callback_data: `appchg:${appId}` }]] },
      });
      return;
    }
    st.kind = null;
    await saveUserState(env, fromId, st);
    await tg(env, 'editMessageText', {
      chat_id: chatId,
      message_id: msgId,
      text: `Приложение: <b>${esc(APP_MAP[appId])}</b>\nЧто хочешь отправить?`,
      parse_mode: 'HTML',
      reply_markup: kindKeyboard(appId),
    });
    return;
  }

  if (data.startsWith('appchg:')) {
    const appId = data.slice(7);
    if (!APP_MAP[appId]) return;
    const st = await getUserState(env, fromId);
    st.app = appId;
    st.kind = null;
    await saveUserState(env, fromId, st);
    await tg(env, 'editMessageText', {
      chat_id: chatId,
      message_id: msgId,
      text: `Приложение: <b>${esc(APP_MAP[appId])}</b>\nЧто хочешь отправить?`,
      parse_mode: 'HTML',
      reply_markup: kindKeyboard(appId),
    });
    return;
  }

  if (data.startsWith('kind:')) {
    const [, appId, kindId] = data.split(':');
    if (!APP_MAP[appId] || !KIND_MAP[kindId]) return;
    const st = await getUserState(env, fromId);
    st.app = appId;
    st.kind = kindId;
    await saveUserState(env, fromId, st);
    const hint = kindId === 'bug'
      ? 'Опиши проблему: что случилось, какая версия приложения, модель телефона и Android. Можно прикрепить скриншот или видео.'
      : kindId === 'post'
        ? 'Отправь готовый текст (и медиа при желании), который хочешь предложить в канал.'
        : 'Напиши подробно свою идею или вопрос (можно со скриншотом).';
    await tg(env, 'editMessageText', {
      chat_id: chatId,
      message_id: msgId,
      text: `Выбрано: <b>${esc(APP_MAP[appId])} · ${esc(KIND_MAP[kindId])}</b>\n\n${hint}`,
      parse_mode: 'HTML',
      reply_markup: { inline_keyboard: [[{ text: '« Назад', callback_data: `appchg:${appId}` }]] },
    });
    return;
  }

  // Admin-only callbacks
  if (fromId !== adminId) return;

  if (data.startsWith('pub:') || data.startsWith('pubch:')) {
    const parts = data.split(':');
    const draftId = parts[1];
    const overrideChannel = parts[2] || '';
    const draft = await read(env, `${STATE_ROOT}/drafts/${draftId}`);
    if (!draft) {
      await tg(env, 'editMessageText', { chat_id: chatId, message_id: msgId, text: 'Черновик уже использован или удалён.' });
      return;
    }
    const targetChannel = overrideChannel || draft.channel;
    let pubRes;
    if (!draft.hasMedia && draft.cleanText) {
      pubRes = await sendText(env, targetChannel, draft.cleanText);
    } else {
      const cpPayload = {
        chat_id: targetChannel,
        from_chat_id: draft.fromChatId,
        message_id: draft.messageId,
      };
      if (draft.cleanCaption) {
        cpPayload.caption = draft.cleanCaption;
        cpPayload.parse_mode = 'HTML';
      }
      pubRes = await tg(env, 'copyMessage', cpPayload);
    }
    await write(env, `${STATE_ROOT}/drafts/${draftId}`, null);
    await tg(env, 'editMessageText', {
      chat_id: chatId,
      message_id: msgId,
      text: pubRes.ok
        ? `Опубликовано в <code>${esc(targetChannel)}</code>!`
        : `Ошибка публикации в <code>${esc(targetChannel)}</code>: ${esc(pubRes.description || 'нет прав администратора в канале')}`,
      parse_mode: 'HTML',
    });
    return;
  }

  if (data.startsWith('pubcancel:')) {
    const draftId = data.slice(10);
    await write(env, `${STATE_ROOT}/drafts/${draftId}`, null);
    await tg(env, 'editMessageText', { chat_id: chatId, message_id: msgId, text: 'Публикация отменена.' });
    return;
  }

  if (data.startsWith('fwdpub:')) {
    const [, srcChat, srcMsg] = data.split(':');
    const cfg = await getSettings(env);
    const channel = cfg.channel || '@HerMaxs';
    const cp = await tg(env, 'copyMessage', {
      chat_id: channel,
      from_chat_id: Number(srcChat),
      message_id: Number(srcMsg),
    });
    await sendText(
      env,
      chatId,
      cp.ok
        ? `Предложка опубликована в <code>${esc(channel)}</code>!`
        : `Не удалось опубликовать в <code>${esc(channel)}</code>: ${esc(cp.description || 'добавьте бота админом в канал')}`,
    );
  }
}

function constantEqual(a, b) {
  if (!a || !b || a.length !== b.length) return false;
  let diff = 0;
  for (let i = 0; i < a.length; i++) diff |= a.charCodeAt(i) ^ b.charCodeAt(i);
  return diff === 0;
}

export async function onRequest({ request, env }) {
  try {
    if (request.method === 'GET') {
      return json({ ok: true, bot: 'herpostbot', apps: APPS.map((a) => a.label) });
    }
    if (request.method !== 'POST') {
      return json({ ok: false, error: 'METHOD_NOT_ALLOWED' }, 405);
    }
    if (!env.HERPOSTBOT_TOKEN) {
      return json({ ok: false, error: 'BOT_NOT_CONFIGURED' }, 503);
    }
    const expectedSecret = String(env.HERPOSTBOT_WEBHOOK_SECRET || '');
    if (!expectedSecret) {
      return json({ ok: false, error: 'WEBHOOK_SECRET_REQUIRED' }, 503);
    }
    const hdr = String(request.headers.get('X-Telegram-Bot-Api-Secret-Token') || '');
    if (!constantEqual(hdr, expectedSecret)) {
      return json({ ok: false, error: 'FORBIDDEN' }, 403);
    }

    const update = await request.json().catch(() => null);
    if (!update || typeof update !== 'object') {
      return json({ ok: true });
    }

    const adminId = getAdminId(env);
    if (update.callback_query) {
      await handleCallback(env, update.callback_query, adminId);
    } else if (update.message && update.message.chat?.type === 'private') {
      if (adminId && update.message.from?.id === adminId) {
        await handleAdminMessage(env, update.message, adminId);
      } else {
        await handleUserMessage(env, update.message, adminId);
      }
    }
    return json({ ok: true });
  } catch (err) {
    console.error('herpostbot error:', err);
    return json({ ok: true });
  }
}
