/* Unlimited owner endpoint (OpenAI-compatible) for HerAi (@dlz10) via Bearer HER_AI_OWNER_KEY. */
import { ApiError, fail } from '../../messages.js';
import { FACTS_BLOCK, selectEcosystemKnowledge, CORS_HEADERS, runSmartModel, aiJson } from '../../ai.js';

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
    if (!env.AI && !env.GEMINI_API_KEY) fail(503, 'AI_UNAVAILABLE', 'Сервис ИИ временно недоступен.');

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

    const nonSystemHistory = incoming
      .filter((m) => m && typeof m.content === 'string' && m.role !== 'system')
      .slice(-8)
      .map((m) => ({ role: m.role === 'assistant' ? 'assistant' : 'user', content: m.content.trim().slice(0, 1800) }));
    const latestUserPrompt = [...nonSystemHistory].reverse().find((m) => m.role === 'user')?.content || '';
    const ecosystemKb = selectEcosystemKnowledge(latestUserPrompt, nonSystemHistory);

    const sanitized = incoming
      .filter((m) => m && typeof m.content === 'string')
      .slice(-16)
      .map((m, idx) => {
        const role = m.role === 'system' || m.role === 'assistant' ? m.role : 'user';
        let content = m.content.trim().slice(0, role === 'system' ? 14000 : 2400);
        if (role === 'system' && idx === 0) {
          if (!content.includes('ПРАВДА О ПРОЕКТЕ')) {
            content = `${content}\n\n${FACTS_BLOCK}`;
          }
          if (!content.includes('БАЗА ЗНАНИЙ ПРИЛОЖЕНИЙ HER')) {
            content = `${content}\n\nБАЗА ЗНАНИЙ ПРИЛОЖЕНИЙ HER (РЕАЛЬНЫЕ НАСТРОЙКИ БЕЗ ЗАГЛУШЕК):\n${ecosystemKb}`;
          }
        }
        return { role, content };
      });

    if (sanitized[0]?.role !== 'system') {
      sanitized.unshift({
        role: 'system',
        content: `${FACTS_BLOCK}\n\nБАЗА ЗНАНИЙ ПРИЛОЖЕНИЙ HER (РЕАЛЬНЫЕ НАСТРОЙКИ БЕЗ ЗАГЛУШЕК):\n${ecosystemKb}`,
      });
    }

    const { model: usedModel, text: content } = await runSmartModel(env, sanitized, 2048);

    return new Response(
      JSON.stringify({
        id: `herai-owner-${Date.now()}`,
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
