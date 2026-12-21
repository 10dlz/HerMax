/* Free trial AI backend for HerLauncher's HerMax Cat assistant via Cloudflare Workers AI. */
import { ApiError, fail, json, hash, read, write } from './messages.js';

const TRIAL_MAX_REQUESTS = 30;
const TRIAL_WINDOW_MS = 7 * 24 * 60 * 60 * 1000;
const IP_DAILY_LIMIT = 120;
const DAY_MS = 24 * 60 * 60 * 1000;

const PRIMARY_MODEL = '@cf/qwen/qwen2.5-coder-32b-instruct';
const FALLBACK_MODEL = '@cf/qwen/qwen3.8-27b';

const CORS_HEADERS = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
  'Access-Control-Allow-Headers': 'Content-Type, X-Device-Id, X-HerLauncher-Version',
  'Access-Control-Max-Age': '86400',
};

function aiJson(value, status = 200) {
  return json(value, status, CORS_HEADERS);
}

function sanitizeApps(rawApps) {
  if (!Array.isArray(rawApps)) return [];
  const out = [];
  for (const item of rawApps.slice(0, 75)) {
    if (!item || typeof item !== 'object') continue;
    const label = String(item.label || item.name || '').replace(/[\r\n|]+/g, ' ').trim().slice(0, 48);
    const pkg = String(item.packageName || item.pkg || '').trim().slice(0, 96);
    if (!label || !pkg || !/^[A-Za-z0-9_.$:-]+$/.test(pkg)) continue;
    out.push({ label, pkg });
  }
  return out;
}

function sanitizeHistory(rawHistory) {
  if (!Array.isArray(rawHistory)) return [];
  const out = [];
  for (const item of rawHistory.slice(-8)) {
    if (!item || typeof item !== 'object') continue;
    const role = item.role === 'assistant' ? 'assistant' : 'user';
    const content = String(item.content || '').trim().slice(0, 600);
    if (!content) continue;
    out.push({ role, content });
  }
  return out;
}

const FACTS_BLOCK = `ПРАВДА О ПРОЕКТЕ (СТРОГО СОБЛЮДАЙ И НЕ ВЫДУМЫВАЙ ДРУГИХ ИМЁН):
- Тебя зовут Котик HerMax — ты встроенный ИИ-ассистент внутри Android-лаунчера HerLauncher.
- Единственный автор и создатель HerLauncher, HerMax, HerGram, HerTok, HerTube и HerStore — разработчик @dlz10 (Telegram-канал: @HerDlz10, сайт: herstore.pages.dev, GitHub: github.com/10dlz).
- КАТЕГОРИЧЕСКИ ЗАПРЕЩЕНО придумывать разработчику настоящие имя и фамилию (никаких «Денис», «Лозунский» и т.п.) и запрещено говорить «команда разработчиков». На вопрос «кто тебя создал / кто автор» всегда отвечай просто: меня создал разработчик @dlz10 (@HerDlz10).`;

function buildSystemPrompt(apps) {
  const appsBlock = apps.length
    ? apps.map((a) => `${a.label}|${a.pkg}`).join('\n')
    : '(список пуст)';

  return `Ты — Котик HerMax, дружелюбный и умный ИИ-ассистент внутри лаунчера HerLauncher на Android.
Отвечай кратко, живо и по-русски (1-3 предложения; если просят открыть приложение — скажи коротко и мило).
Понимаешь сленг и опечатки: "тг/телега"=Telegram, "макс/hermax"=MAX/HerMax, "херток"=HerTok, "херграм"=HerGram, "ютуб/ут"=YouTube, "вк"=VK, "ватсап/вацап"=WhatsApp, "камера"=Camera, "фонарик"=toggle_torch, "вайфай/интернет"=open_internet, "блютуз"=open_bluetooth, "звук/громкость"=open_volume, "настройки лаунчера"=open_settings.

${FACTS_BLOCK}

ДОСТУПНЫЕ ПРИЛОЖЕНИЯ (Название|packageName):
${appsBlock}

ВСЕГДА возвращай ТОЛЬКО валидный JSON без markdown и лишнего текста:
{"action":"open_app|toggle_torch|open_internet|open_bluetooth|open_volume|open_settings|none","packageName":"точный packageName из списка или пустая строка","appLabel":"название приложения или пустая строка","reply":"короткий ответ пользователю по-русски"}

Правила:
1. Если нужно открыть приложение — ОБЯЗАТЕЛЬНО ставь action="open_app" и копируй точный packageName из списка выше.
2. Если подходящего приложения в списке точно нет — ставь action="none", packageName="", и честно скажи, что не нашёл его.
3. Если это системное действие (фонарик, интернет/Wi-Fi, Bluetooth, громкость, настройки лаунчера) — используй соответствующий action и packageName="".
4. Для обычных вопросов, советов, перевода или болтовни ставь action="none" и дай полезный короткий ответ. Никогда не выдумывай факты или имена авторов.`;
}

export { FACTS_BLOCK, PRIMARY_MODEL, FALLBACK_MODEL, CORS_HEADERS, extractText, aiJson };

function extractText(aiRes) {
  if (!aiRes) return '';
  if (typeof aiRes.response === 'string') return aiRes.response;
  if (typeof aiRes.response === 'object' && aiRes.response !== null) {
    try { return JSON.stringify(aiRes.response); } catch (_) {}
  }
  const choice = aiRes?.choices?.[0]?.message;
  if (choice && typeof choice.content === 'string') return choice.content;
  if (typeof aiRes === 'string') return aiRes;
  return '';
}

function parseAssistantPayload(rawText) {
  const cleaned = String(rawText || '').trim();
  const candidates = [cleaned];
  const fence = cleaned.match(/```(?:json)?\s*([\s\S]*?)```/i);
  if (fence?.[1]) candidates.unshift(fence[1].trim());
  const firstBrace = cleaned.indexOf('{');
  const lastBrace = cleaned.lastIndexOf('}');
  if (firstBrace >= 0 && lastBrace > firstBrace) {
    candidates.push(cleaned.slice(firstBrace, lastBrace + 1));
  }
  for (const c of candidates) {
    try {
      const obj = JSON.parse(c);
      if (obj && typeof obj === 'object') {
        const allowed = new Set([
          'open_app', 'toggle_torch', 'open_internet', 'open_bluetooth', 'open_volume', 'open_settings', 'none',
        ]);
        const action = allowed.has(obj.action) ? obj.action : 'none';
        return {
          action,
          packageName: String(obj.packageName || '').trim(),
          appLabel: String(obj.appLabel || '').trim(),
          reply: String(obj.reply || obj.answer || obj.text || '').trim() || (action === 'open_app' ? 'Открываю!' : 'Мяу! Готово.'),
        };
      }
    } catch (_) {}
  }
  return {
    action: 'none',
    packageName: '',
    appLabel: '',
    reply: cleaned || 'Мяу! Повтори запрос чуть иначе.',
  };
}

async function readTrialState(env, deviceId, ip) {
  const now = Date.now();
  const devKey = deviceId ? `dev_${await hash(deviceId)}` : null;
  const ipKey = ip ? `ip_${await hash(ip)}` : null;
  try {
    const devRec = devKey ? await read(env, `herstorePrivate/aiTrial/${devKey}`) : null;
    const validDev = devRec && Number(devRec.expires || 0) > now
      ? devRec
      : { count: 0, startedAt: now, expires: now + TRIAL_WINDOW_MS };

    const ipRec = ipKey ? await read(env, `herstorePrivate/aiTrial/${ipKey}`) : null;
    const validIp = ipRec && Number(ipRec.expires || 0) > now
      ? ipRec
      : { count: 0, expires: now + DAY_MS };

    return {
      tracked: true,
      devKey,
      ipKey,
      dev: validDev,
      ip: validIp,
    };
  } catch (_) {
    return {
      tracked: false,
      devKey: null,
      ipKey: null,
      dev: { count: 0, startedAt: now, expires: now + TRIAL_WINDOW_MS },
      ip: { count: 0, expires: now + DAY_MS },
    };
  }
}

async function commitTrialUsage(env, state) {
  if (!state.tracked) return;
  try {
    const tasks = [];
    if (state.devKey) {
      tasks.push(write(env, `herstorePrivate/aiTrial/${state.devKey}`, {
        count: Number(state.dev.count || 0) + 1,
        startedAt: state.dev.startedAt,
        expires: state.dev.expires,
        updatedAt: Date.now(),
      }));
    }
    if (state.ipKey) {
      tasks.push(write(env, `herstorePrivate/aiTrial/${state.ipKey}`, {
        count: Number(state.ip.count || 0) + 1,
        expires: state.ip.expires,
      }));
    }
    await Promise.allSettled(tasks);
  } catch (_) {}
}

export async function onRequest({ request, env }) {
  try {
    if (request.method === 'OPTIONS') {
      return new Response(null, { status: 204, headers: CORS_HEADERS });
    }

    const deviceId = String(request.headers.get('X-Device-Id') || '').trim().slice(0, 96);
    const ip = String(request.headers.get('CF-Connecting-IP') || '').trim();

    if (request.method === 'GET') {
      const trial = await readTrialState(env, deviceId || `ip:${ip}`, ip);
      const used = Math.min(TRIAL_MAX_REQUESTS, Number(trial.dev.count || 0));
      return aiJson({
        ok: true,
        trial: {
          used,
          max: TRIAL_MAX_REQUESTS,
          remaining: Math.max(0, TRIAL_MAX_REQUESTS - used),
          resetsAtMs: Number(trial.dev.expires || Date.now() + TRIAL_WINDOW_MS),
        },
        model: PRIMARY_MODEL,
      });
    }

    if (request.method !== 'POST') fail(405, 'METHOD', 'Метод не поддерживается.');
    if (!env.AI) fail(503, 'AI_UNAVAILABLE', 'Сервис бесплатного ИИ ещё запускается. Попробуйте через минуту.');

    const raw = await request.text();
    if (raw.length > 32000) fail(413, 'SIZE', 'Запрос слишком большой.');
    let body;
    try { body = JSON.parse(raw); } catch (_) { fail(400, 'JSON', 'Некорректный формат запроса.'); }

    const prompt = String(body?.prompt || '').trim();
    if (!prompt) fail(400, 'PROMPT', 'Пустой запрос.');

    const effDeviceId = String(body?.deviceId || deviceId || '').trim().slice(0, 96);
    if (!effDeviceId && !ip) fail(400, 'DEVICE', 'Не удалось определить устройство для пробного периода.');

    const trial = await readTrialState(env, effDeviceId || `ip:${ip}`, ip);
    const usedBefore = Number(trial.dev.count || 0);
    if (usedBefore >= TRIAL_MAX_REQUESTS) {
      return aiJson({
        ok: false,
        code: 'TRIAL_EXHAUSTED',
        error: `Пробный период (${TRIAL_MAX_REQUESTS}/${TRIAL_MAX_REQUESTS} запросов) завершён. Добавьте свой API-ключ Qwen 3.5 в настройках котика HerMax.`,
        trial: {
          used: TRIAL_MAX_REQUESTS,
          max: TRIAL_MAX_REQUESTS,
          remaining: 0,
          resetsAtMs: Number(trial.dev.expires || 0),
        },
      }, 429);
    }

    if (Number(trial.ip.count || 0) >= IP_DAILY_LIMIT) {
      return aiJson({
        ok: false,
        code: 'RATE_LIMIT',
        error: 'Слишком много пробных запросов с этого адреса за сегодня. Используйте свой API-ключ Qwen 3.5.',
      }, 429);
    }

    const apps = sanitizeApps(body?.apps);
    const history = sanitizeHistory(body?.history);
    const messages = [
      { role: 'system', content: buildSystemPrompt(apps) },
      ...history,
      { role: 'user', content: prompt.slice(0, 1200) },
    ];

    let usedModel = PRIMARY_MODEL;
    let rawOutput = '';
    try {
      const res = await env.AI.run(PRIMARY_MODEL, {
        messages,
        max_tokens: 280,
        temperature: 0.35,
      });
      rawOutput = extractText(res);
    } catch (_) {
      usedModel = FALLBACK_MODEL;
      const res2 = await env.AI.run(FALLBACK_MODEL, {
        messages,
        max_tokens: 450,
        temperature: 0.35,
        chat_template_kwargs: { enable_thinking: false },
      });
      rawOutput = extractText(res2);
    }

    const parsed = parseAssistantPayload(rawOutput);
    await commitTrialUsage(env, trial);

    const usedAfter = Math.min(TRIAL_MAX_REQUESTS, usedBefore + 1);
    return aiJson({
      ok: true,
      action: parsed.action,
      packageName: parsed.packageName,
      appLabel: parsed.appLabel,
      reply: parsed.reply,
      model: usedModel,
      trial: {
        used: usedAfter,
        max: TRIAL_MAX_REQUESTS,
        remaining: Math.max(0, TRIAL_MAX_REQUESTS - usedAfter),
        resetsAtMs: Number(trial.dev.expires || 0),
      },
    });
  } catch (error) {
    return aiJson(
      {
        ok: false,
        code: error instanceof ApiError ? error.code : 'INTERNAL',
        error: error instanceof ApiError ? error.message : 'Не удалось связаться с бесплатным ИИ. Попробуйте ещё раз.',
      },
      error instanceof ApiError ? error.status : 500
    );
  }
}
