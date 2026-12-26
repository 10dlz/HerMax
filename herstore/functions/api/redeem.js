/* Server-side badge code redemption for HerMax (uses Firebase backend UID, zero secrets in APK). */
import { ApiError, fail, json, hash, database, read, write } from './messages.js';

const CODE_RE = /^[A-Z0-9_-]{4,64}$/;
const LEGACY_MASK = { hermax: 1, verified: 2, friend: 4 };

async function cas(env, path, mutate) {
  for (let i = 0; i < 7; i++) {
    const response = await database(env, path, { headers: { 'X-Firebase-ETag': 'true' } });
    const next = await mutate(await response.json());
    const saved = await write(env, path, next, { 'If-Match': response.headers.get('ETag') });
    if (saved.status !== 412) return next;
  }
  fail(409, 'CONFLICT', 'Повторите попытку.');
}

async function bumpRateLimit(env, request, limit = 15, bucketPrefix = 'redeemRate') {
  const ip = request.headers.get('CF-Connecting-IP');
  if (!ip) return;
  const path = `herstorePrivate/${bucketPrefix}/${await hash(ip)}`;
  await cas(env, path, (record) => {
    const now = Date.now();
    const cur = record && record.expires > now ? record : { count: 0, expires: now + 300000 };
    if (cur.count >= limit) fail(429, 'RATE', 'Слишком много попыток. Подождите 5 минут.');
    return { ...cur, count: cur.count + 1 };
  });
}

function countClaims(claimsObj) {
  if (!claimsObj) return 0;
  if (Array.isArray(claimsObj)) return claimsObj.filter(Boolean).length;
  if (typeof claimsObj === 'object') return Object.keys(claimsObj).length;
  return 0;
}

function hasClaim(claimsObj, peerKey) {
  if (!claimsObj || typeof claimsObj !== 'object') return false;
  if (!Array.isArray(claimsObj) && claimsObj[peerKey]) return true;
  const vals = Array.isArray(claimsObj) ? claimsObj : Object.values(claimsObj);
  return vals.some((x) => x && String(x.p) === peerKey);
}

export async function onRequest({ request, env }) {
  try {
    const url = new URL(request.url);
    if (request.method === 'GET') {
      const code = String(url.searchParams.get('code') || '').trim().toUpperCase().replace(/[^A-Z0-9_-]/g, '');
      if (!CODE_RE.test(code)) fail(400, 'CODE', 'Некорректный формат кода.');
      const doc = await read(env, `hermax/codes/${code}`);
      if (!doc || !doc.cid || doc.revoked) fail(404, 'NOT_FOUND', 'Код не найден или отозван.');
      const claims = await read(env, `hermax/vclaims/${doc.cid}/s`);
      const used = countClaims(claims);
      const max = Math.max(1, Number(doc.max || 1));
      return json({
        ok: true,
        code,
        cid: doc.cid,
        presets: String(doc.presets || doc.preset || 'supporter'),
        title_ru: doc.title_ru || doc.title || 'Значок HerMax',
        about_ru: doc.about_ru || doc.about || '',
        color: doc.color || 'FFD8E4',
        allow_chats: doc.allow_chats !== 0,
        used,
        max,
        remaining: Math.max(0, max - used),
      });
    }

    if (request.method !== 'POST') fail(405, 'METHOD', 'Метод не поддерживается.');
    if (!request.headers.get('Content-Type')?.startsWith('application/json')) fail(415, 'JSON', 'Ожидается JSON.');
    const raw = await request.text();
    if (raw.length > 2000) fail(413, 'SIZE', 'Слишком большой запрос.');
    let body;
    try { body = JSON.parse(raw); } catch (_) { fail(400, 'JSON', 'Некорректный JSON.'); }

    await bumpRateLimit(env, request, 45, 'redeemBurst');

    const code = String(body?.code || '').trim().toUpperCase().replace(/[^A-Z0-9_-]/g, '');
    if (!CODE_RE.test(code)) {
      await bumpRateLimit(env, request);
      fail(400, 'CODE', 'Введите корректный код активации.');
    }

    const peerNum = Number(body?.peerId);
    if (!Number.isSafeInteger(peerNum) || peerNum === 0) fail(400, 'PEER', 'Некорректный ID пользователя, группы или канала.');
    const peerKey = String(peerNum);

    const doc = await read(env, `hermax/codes/${code}`);
    if (!doc || !doc.cid || doc.revoked) {
      await bumpRateLimit(env, request);
      fail(404, 'NOT_FOUND', 'Код не найден или отозван разработчиком.');
    }
    if (doc.allow_chats === 0 && peerNum < 0) {
      fail(403, 'CHATS_DISABLED', 'Этот код можно активировать только на личный профиль.');
    }

    const max = Math.max(1, Number(doc.max || 1));
    let already = false;
    await cas(env, `hermax/vclaims/${doc.cid}/s`, (cur) => {
      const map = cur && typeof cur === 'object' && !Array.isArray(cur) ? { ...cur } : {};
      if (hasClaim(cur, peerKey)) {
        already = true;
        return cur;
      }
      const used = countClaims(map);
      if (used >= max) fail(410, 'EXHAUSTED', 'Лимит активаций этого кода уже исчерпан.');
      map[peerKey] = { p: peerNum, t: Date.now() };
      return map;
    });

    const presets = String(doc.presets || doc.preset || 'supporter')
      .split(/[,\s]+/)
      .map((s) => s.trim().toLowerCase())
      .filter(Boolean);

    await cas(env, `hermax/cloudBadges/${peerKey}`, (cur) => {
      const existing = Array.isArray(cur?.badges) ? cur.badges : [];
      const merged = [...existing];
      for (const p of presets) {
        const idx = merged.findIndex((b) => b && b.preset === p);
        const entry = {
          preset: p,
          title_ru: doc.title_ru || '',
          about_ru: doc.about_ru || '',
          color: doc.color || '',
          ts: Date.now(),
          cid: doc.cid,
        };
        if (idx >= 0) merged[idx] = entry;
        else merged.push(entry);
      }
      return { peer: peerNum, badges: merged, updatedAt: Date.now() };
    });

    let bitMask = 0;
    for (const p of presets) bitMask |= LEGACY_MASK[p] || 0;
    if (bitMask > 0 && peerNum > 0) {
      const curGrant = await read(env, `hermax/grants/${peerKey}`);
      const nextMask = Number(curGrant?.m || 0) | bitMask;
      await write(env, `hermax/grants/${peerKey}`, {
        ...(curGrant && typeof curGrant === 'object' ? curGrant : {}),
        m: nextMask,
        by: 130431202,
        t: Date.now(),
        tok: String(curGrant?.tok || `CLOUD_${doc.cid}`),
      });
    }

    return json({
      ok: true,
      already,
      code,
      peerId: peerNum,
      presets,
      title_ru: doc.title_ru || doc.title || 'Значок HerMax',
    });
  } catch (error) {
    return json(
      { ok: false, code: error instanceof ApiError ? error.code : 'INTERNAL', error: error instanceof ApiError ? error.message : 'Не удалось активировать код.' },
      error instanceof ApiError ? error.status : 500
    );
  }
}
