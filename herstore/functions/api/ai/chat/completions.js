/* Unlimited owner endpoint (OpenAI-compatible) for @dlz10 via Bearer HER_AI_OWNER_KEY. */
import { ApiError, fail } from '../../messages.js';
import { FACTS_BLOCK, PRIMARY_MODEL, FALLBACK_MODEL, CORS_HEADERS, extractText, aiJson } from '../../ai.js';

function constantEqual(a, b) {
  if (!a || !b || a.length !== b.length) return false;
  let diff = 0;
  for (let i = 0; i < a.length; i++) diff |= a.charCodeAt(i) ^ b.charCodeAt(i);
  return diff === 0;
}

export async function onRequest({ request, env }) {
  try {
    if (request.method === 'OPTIONS') {
      return new Response(null, {
        status: 204,
        headers: {
          ...CORS_HEADERS,
          'Access-Control-Allow-Headers': 'Content-Type, Authorization, X-Device-Id, X-HerLauncher-Version',
        },
      });
    }
    if (request.method !== 'POST') fail(405, 'METHOD', 'Метод не поддерживается.');
    if (!env.AI) fail(503, 'AI_UNAVAILABLE', 'Сервис ИИ временно недоступен.');

    const ownerSecret = String(env.HER_AI_OWNER_KEY || '').trim();
    const authHeader = String(request.headers.get('Authorization') || '').trim();
    const provided = authHeader.toLowerCase().startsWith('bearer ') ? authHeader.slice(7).trim() : '';

    if (!ownerSecret || !constantEqual(provided, ownerSecret)) {
      return aiJson({ error: { message: 'Неверный ключ владельца для безлимитного режима HerLauncher.' } }, 401);
    }

    const raw = await request.text();
    if (raw.length > 48000) fail(413, 'SIZE', 'Запрос слишком большой.');
    let body;
    try { body = JSON.parse(raw); } catch (_) { fail(400, 'JSON', 'Некорректный JSON.'); }

    const incoming = Array.isArray(body?.messages) ? body.messages : [];
    if (!incoming.length) fail(400, 'MESSAGES', 'Пустой список сообщений.');

    const sanitized = incoming
      .filter((m) => m && typeof m.content === 'string')
      .slice(-12)
      .map((m, idx) => {
        const role = m.role === 'system' || m.role === 'assistant' ? m.role : 'user';
        let content = m.content.trim().slice(0, role === 'system' ? 6000 : 1800);
        if (role === 'system' && idx === 0 && !content.includes('ПРАВДА О ПРОЕКТЕ')) {
          content = `${content}\n\n${FACTS_BLOCK}`;
        }
        return { role, content };
      });

    if (sanitized[0]?.role !== 'system') {
      sanitized.unshift({ role: 'system', content: FACTS_BLOCK });
    }

    let usedModel = PRIMARY_MODEL;
    let content = '';
    try {
      const res = await env.AI.run(PRIMARY_MODEL, {
        messages: sanitized,
        max_tokens: 450,
        temperature: 0.35,
      });
      content = extractText(res);
    } catch (_) {
      usedModel = FALLBACK_MODEL;
      const res2 = await env.AI.run(FALLBACK_MODEL, {
        messages: sanitized,
        max_tokens: 550,
        temperature: 0.35,
        chat_template_kwargs: { enable_thinking: false },
      });
      content = extractText(res2);
    }

    return new Response(
      JSON.stringify({
        id: `hermax-owner-${Date.now()}`,
        object: 'chat.completion',
        model: usedModel,
        choices: [
          {
            index: 0,
            message: { role: 'assistant', content },
            finish_reason: 'stop',
          },
        ],
      }),
      {
        status: 200,
        headers: {
          'Content-Type': 'application/json; charset=utf-8',
          'Cache-Control': 'no-store, private',
          ...CORS_HEADERS,
        },
      }
    );
  } catch (error) {
    return aiJson(
      { error: { message: error instanceof ApiError ? error.message : 'Внутренняя ошибка сервера ИИ.' } },
      error instanceof ApiError ? error.status : 500
    );
  }
}
