/* Real Google Gemini TTS endpoint for HerAi (HerLauncher). Cascades Gemini 3.8 / 3.1 / 2.5 models and returns 24kHz WAV. */
import { ApiError, fail, hash, read, write } from './messages.js';

const TTS_MODEL_CHAIN = [
  'gemini-3.8-flash-lite-tts',
  'gemini-3.8-flash-tts',
  'gemini-3.1-flash-tts-preview',
  'gemini-2.5-flash-preview-tts',
];
const ALLOWED_VOICES = new Set(['Kore', 'Aoede', 'Zephyr', 'Puck', 'Charon', 'Fenrir']);
const DEFAULT_VOICE = 'Kore';
const IP_DAILY_TTS_LIMIT = 400;
const DAY_MS = 24 * 60 * 60 * 1000;

const CORS_HEADERS = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
  'Access-Control-Allow-Headers': 'Content-Type, X-Device-Id, X-HerLauncher-Version',
  'Access-Control-Max-Age': '86400',
};

function jsonErr(message, code, status) {
  return new Response(JSON.stringify({ ok: false, code, error: message }), {
    status,
    headers: {
      'Content-Type': 'application/json; charset=utf-8',
      'Cache-Control': 'no-store',
      ...CORS_HEADERS,
    },
  });
}

function base64ToUint8Array(b64) {
  const bin = atob(b64);
  const bytes = new Uint8Array(bin.length);
  for (let i = 0; i < bin.length; i++) {
    bytes[i] = bin.charCodeAt(i);
  }
  return bytes;
}

function parseSampleRate(mimeType) {
  const match = String(mimeType || '').match(/rate=(\d+)/i);
  const rate = match ? parseInt(match[1], 10) : 24000;
  return rate >= 8000 && rate <= 96000 ? rate : 24000;
}

function isRiffWav(bytes) {
  return bytes.byteLength >= 12 &&
    bytes[0] === 0x52 &&
    bytes[1] === 0x49 &&
    bytes[2] === 0x46 &&
    bytes[3] === 0x46 &&
    bytes[8] === 0x57 &&
    bytes[9] === 0x41 &&
    bytes[10] === 0x56 &&
    bytes[11] === 0x45;
}

function wrapPcm16AsWav(pcmBytes, sampleRate = 24000, channels = 1, bitsPerSample = 16) {
  const dataLen = pcmBytes.byteLength;
  const wav = new Uint8Array(44 + dataLen);
  const view = new DataView(wav.buffer);
  const writeStr = (offset, str) => {
    for (let i = 0; i < str.length; i++) view.setUint8(offset + i, str.charCodeAt(i));
  };

  const byteRate = sampleRate * channels * (bitsPerSample / 8);
  const blockAlign = channels * (bitsPerSample / 8);

  writeStr(0, 'RIFF');
  view.setUint32(4, 36 + dataLen, true);
  writeStr(8, 'WAVE');
  writeStr(12, 'fmt ');
  view.setUint32(16, 16, true);
  view.setUint16(20, 1, true);
  view.setUint16(22, channels, true);
  view.setUint32(24, sampleRate, true);
  view.setUint32(28, byteRate, true);
  view.setUint16(32, blockAlign, true);
  view.setUint16(34, bitsPerSample, true);
  writeStr(36, 'data');
  view.setUint32(40, dataLen, true);
  wav.set(pcmBytes, 44);
  return wav;
}

async function checkAndBumpIpLimit(env, ip) {
  if (!ip) return true;
  try {
    const now = Date.now();
    const ipKey = `tts_ip_${await hash(ip)}`;
    const rec = await read(env, `herstorePrivate/ttsLimit/${ipKey}`);
    const valid = rec && Number(rec.expires || 0) > now
      ? rec
      : { count: 0, expires: now + DAY_MS };
    if (Number(valid.count || 0) >= IP_DAILY_TTS_LIMIT) {
      return false;
    }
    await write(env, `herstorePrivate/ttsLimit/${ipKey}`, {
      count: Number(valid.count || 0) + 1,
      expires: valid.expires,
    });
    return true;
  } catch (_) {
    return true;
  }
}

async function callGeminiTtsModel(apiKey, model, voiceName, promptText) {
  const endpoint = `https://generativelanguage.googleapis.com/v1beta/models/${model}:generateContent`;
  const res = await fetch(endpoint, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      'x-goog-api-key': apiKey,
    },
    body: JSON.stringify({
      contents: [
        {
          role: 'user',
          parts: [{ text: promptText }],
        },
      ],
      generationConfig: {
        responseModalities: ['AUDIO'],
        speechConfig: {
          voiceConfig: {
            prebuiltVoiceConfig: {
              voiceName,
            },
          },
        },
      },
    }),
  });
  if (!res.ok) {
    return { ok: false, status: res.status };
  }
  const data = await res.json();
  const parts = data?.candidates?.[0]?.content?.parts || [];
  const audioPart = parts.find((p) => p?.inlineData?.data);
  if (!audioPart?.inlineData?.data) {
    return { ok: false, status: 502, noAudio: true };
  }
  return { ok: true, audioPart };
}

export async function onRequest({ request, env }) {
  try {
    if (request.method === 'OPTIONS') {
      return new Response(null, { status: 204, headers: CORS_HEADERS });
    }
    if (request.method !== 'POST') {
      fail(405, 'METHOD', 'Метод не поддерживается.');
    }

    const keys = [env.GEMINI_API_KEY, env.GEMINI_API_KEY_2, env.GEMINI_API_KEY_3]
      .map((k) => String(k || '').trim())
      .filter(Boolean);
    if (!keys.length) {
      fail(503, 'TTS_NOT_CONFIGURED', 'Озвучка Gemini временно не настроена на сервере.');
    }

    const raw = await request.text();
    if (raw.length > 8000) fail(413, 'SIZE', 'Текст слишком длинный.');
    let body;
    try {
      body = JSON.parse(raw);
    } catch (_) {
      fail(400, 'JSON', 'Некорректный JSON.');
    }

    const text = String(body?.text || '').replace(/\s+/g, ' ').trim().slice(0, 1200);
    if (!text) fail(400, 'EMPTY', 'Пустой текст для озвучки.');

    const rawVoice = String(body?.voice || DEFAULT_VOICE).trim();
    const voiceName = ALLOWED_VOICES.has(rawVoice) ? rawVoice : DEFAULT_VOICE;

    const cacheKeyUrl = `https://tts-cache.herstore.invalid/v2/${await hash(`${voiceName}:${text}`)}`;
    const cacheReq = new Request(cacheKeyUrl, { method: 'GET' });
    try {
      const cached = await caches.default.match(cacheReq);
      if (cached) {
        return new Response(cached.body, {
          status: 200,
          headers: {
            'Content-Type': cached.headers.get('Content-Type') || 'audio/wav',
            'Cache-Control': 'public, max-age=86400',
            'X-HerAi-Voice': voiceName,
            'X-HerAi-Model': cached.headers.get('X-HerAi-Model') || TTS_MODEL_CHAIN[0],
            'X-HerAi-Cache': 'HIT',
            ...CORS_HEADERS,
          },
        });
      }
    } catch (_) {}

    const ip = String(request.headers.get('CF-Connecting-IP') || '').trim();
    const allowed = await checkAndBumpIpLimit(env, ip);
    if (!allowed) {
      return jsonErr('Достигнут дневной лимит озвучки Gemini.', 'RATE_LIMIT', 429);
    }

    let winner = null;
    let lastStatus = 502;
    const promptPrimary = `Say aloud:\n${text}`;
    const promptRetry = `Read aloud verbatim, word for word:\n${text}`;

    outer: for (const model of TTS_MODEL_CHAIN) {
      for (const apiKey of keys) {
        let attempt = await callGeminiTtsModel(apiKey, model, voiceName, promptPrimary);
        if (!attempt.ok && attempt.noAudio) {
          attempt = await callGeminiTtsModel(apiKey, model, voiceName, promptRetry);
        }
        if (attempt.ok) {
          winner = { model, audioPart: attempt.audioPart };
          break outer;
        }
        lastStatus = attempt.status || 502;
        if (lastStatus !== 429 && lastStatus !== 500 && lastStatus !== 503 && !attempt.noAudio) {
          // Non-transient client error (e.g. 400 on specific model) -> try next model
          break;
        }
      }
    }

    if (!winner) {
      return jsonErr(
        lastStatus === 429
          ? 'Квота озвучки Gemini временно исчерпана — попробуйте чуть позже.'
          : `Не удалось синтезировать речь (${lastStatus}).`,
        lastStatus === 429 ? 'UPSTREAM_RATE_LIMIT' : 'UPSTREAM_ERROR',
        lastStatus === 429 ? 429 : 502
      );
    }

    const mimeType = String(winner.audioPart.inlineData.mimeType || 'audio/wav');
    const audioBytes = base64ToUint8Array(winner.audioPart.inlineData.data);
    const outBytes = isRiffWav(audioBytes)
      ? audioBytes
      : wrapPcm16AsWav(audioBytes, parseSampleRate(mimeType), 1, 16);

    try {
      await caches.default.put(
        cacheReq,
        new Response(outBytes, {
          status: 200,
          headers: {
            'Content-Type': 'audio/wav',
            'Cache-Control': 'public, max-age=604800',
            'X-HerAi-Model': winner.model,
          },
        })
      );
    } catch (_) {}

    return new Response(outBytes, {
      status: 200,
      headers: {
        'Content-Type': 'audio/wav',
        'Content-Length': String(outBytes.byteLength),
        'Cache-Control': 'public, max-age=86400',
        'X-HerAi-Voice': voiceName,
        'X-HerAi-Model': winner.model,
        'X-HerAi-Cache': 'MISS',
        ...CORS_HEADERS,
      },
    });
  } catch (error) {
    return jsonErr(
      error instanceof ApiError ? error.message : 'Ошибка синтеза речи Gemini.',
      error instanceof ApiError ? error.code : 'INTERNAL',
      error instanceof ApiError ? error.status : 500
    );
  }
}
