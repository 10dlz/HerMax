/* HerGram / HerStore public voucher & badge endpoints (backed by local VPS database, zero Firebase dependency). */
import { database, hash, read, write } from './messages.js';

const CODE_RE = /^[A-Z0-9_-]{4,64}$/;
const CID_RE = /^v_[a-z0-9]{4,32}$/;
const TOKEN_RE = /^[A-Za-z0-9_-]{8,128}$/;

// Lightweight per-isolate rate limiter (works on both Cloudflare Pages & VPS Node server)
const memRateBuckets = new Map();

function getClientIp(request) {
  return (
    request.headers.get('CF-Connecting-IP') ||
    request.headers.get('X-Real-IP') ||
    (request.headers.get('X-Forwarded-For') || '').split(',')[0].trim() ||
    ''
  );
}

function checkMemRate(key, limit, windowMs) {
  const now = Date.now();
  if (memRateBuckets.size > 4000) {
    for (const [k, v] of memRateBuckets) {
      if (v.expires <= now) memRateBuckets.delete(k);
    }
  }
  const cur = memRateBuckets.get(key);
  if (!cur || cur.expires <= now) {
    memRateBuckets.set(key, { count: 1, expires: now + windowMs });
    return true;
  }
  if (cur.count >= limit) return false;
  cur.count += 1;
  return true;
}

async function checkPersistentRate(env, request, bucket, limit, windowMs = 300000) {
  const ip = getClientIp(request);
  if (!ip) return true;
  const memKey = `${bucket}:${ip}`;
  if (!checkMemRate(memKey, limit, windowMs)) return false;
  try {
    const ipHash = await hash(ip);
    const path = `herstorePrivate/${bucket}/${ipHash}`;
    const res = await database(env, path, { headers: { 'X-Firebase-ETag': 'true' } });
    const record = await res.json().catch(() => null);
    const now = Date.now();
    const cur = record && typeof record === 'object' && record.expires > now
      ? record
      : { count: 0, expires: now + windowMs };
    if (cur.count >= limit) return false;
    await write(env, path, { count: cur.count + 1, expires: cur.expires }, {
      'If-Match': res.headers.get('ETag') || '*',
    }).catch(() => {});
  } catch (_) {
    // Fall back to in-memory limiter if DB CAS is busy
  }
  return true;
}

function timingSafeEqualStr(a, b) {
  if (typeof a !== 'string' || typeof b !== 'string' || a.length !== b.length) return false;
  let diff = 0;
  for (let i = 0; i < a.length; i++) {
    diff |= a.charCodeAt(i) ^ b.charCodeAt(i);
  }
  return diff === 0;
}

function hasPeerClaim(claims, peerId) {
  if (!claims || typeof claims !== 'object') return false;
  const vals = Array.isArray(claims) ? claims : Object.values(claims);
  return vals.some((entry) => entry && typeof entry === 'object' && Number(entry.p) === peerId);
}

function json(value, status = 200) {
  return new Response(JSON.stringify(value), {
    status,
    headers: {
      'Content-Type': 'application/json; charset=utf-8',
      'Cache-Control': 'no-store, private',
      'X-Content-Type-Options': 'nosniff',
      'X-Frame-Options': 'DENY',
      'Referrer-Policy': 'no-referrer',
      'Access-Control-Allow-Origin': '*',
    },
  });
}

export async function onRequest({ request, env }) {
  try {
    const url = new URL(request.url);
    if (request.method === 'OPTIONS') {
      return new Response(null, {
        status: 204,
        headers: {
          'Access-Control-Allow-Origin': '*',
          'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
          'Access-Control-Allow-Headers': 'Content-Type',
        },
      });
    }

    if (request.method === 'GET') {
      const action = (url.searchParams.get('action') || 'bundle').toLowerCase();

      if (action === 'version') {
        const parsed = await read(env, 'hergram/version');
        return json({ ok: true, version: parsed ?? null });
      }

      if (action === 'bundle') {
        const [badgesVal, vmetaVal, vclaimsVal] = await Promise.all([
          read(env, 'hergram/badges'),
          read(env, 'hergram/vmeta'),
          read(env, 'hergram/vclaims').catch(() => null),
        ]);
        return json({
          ok: true,
          badges_raw: JSON.stringify(badgesVal ?? []),
          vmeta_raw: JSON.stringify(vmetaVal ?? null),
          vclaims_raw: JSON.stringify(vclaimsVal ?? null),
        });
      }

      if (action === 'code') {
        const allowed = await checkPersistentRate(env, request, 'hgCodeRate', 30, 300000);
        if (!allowed) return json({ ok: false, error: 'RATE_LIMITED' }, 429);
        const appRaw = (url.searchParams.get('app') || 'hergram').toLowerCase();
        const app = ['hergram', 'hermax', 'hertok'].includes(appRaw) ? appRaw : 'hergram';
        const code = String(url.searchParams.get('code') || '').trim().toUpperCase().replace(/[^A-Z0-9_-]/g, '');
        if (!CODE_RE.test(code)) {
          return json({ ok: false, error: 'INVALID_CODE' }, 400);
        }
        const doc = await read(env, `${app}/codes/${encodeURIComponent(code)}`);
        if (!doc || typeof doc !== 'object') {
          return json({ ok: true, found: false, app, code });
        }
        let used = 0;
        if (typeof doc.cid === 'string' && doc.cid) {
          const claims = await read(env, `${app}/vclaims/${encodeURIComponent(doc.cid)}/s`).catch(() => null);
          if (Array.isArray(claims)) used = claims.filter(Boolean).length;
          else if (claims && typeof claims === 'object') used = Object.keys(claims).length;
        }
        const max = Math.max(1, Number(doc.max || 1));
        const expiresAt = Number(doc.expiresAt || 0) || null;
        const expired = Boolean(expiresAt && Date.now() >= expiresAt);
        const safeDoc = {
          cid: doc.cid || '',
          presets: doc.presets || doc.preset || '',
          title_ru: doc.title_ru || doc.title || '',
          about_ru: doc.about_ru || doc.about || '',
          color: doc.color || '',
          allow_chats: doc.allow_chats !== 0,
          revoked: Boolean(doc.revoked),
          expired,
          expiresAt,
          max,
          used,
          remaining: doc.revoked || expired ? 0 : Math.max(0, max - used),
        };
        return json({ ok: true, found: true, app, code, doc: safeDoc, used });
      }

      return json({ ok: false, error: 'UNKNOWN_ACTION' }, 400);
    }

    if (request.method === 'POST') {
      const allowed = await checkPersistentRate(env, request, 'hgClaimRate', 12, 300000);
      if (!allowed) {
        return json({ ok: false, claimed: false, error: 'RATE_LIMITED', status: 429 }, 429);
      }
      const raw = await request.text();
      if (raw.length > 2048) return json({ ok: false, error: 'BODY_TOO_LARGE' }, 413);
      let body;
      try {
        body = JSON.parse(raw);
      } catch (_) {
        return json({ ok: false, error: 'INVALID_JSON' }, 400);
      }
      if (!body || body.action !== 'claim_slot') {
        return json({ ok: false, error: 'UNKNOWN_ACTION' }, 400);
      }

      const cid = String(body.cid || '').trim();
      const slot = Number(body.slot);
      const token = String(body.token || '').trim();
      const p = Number(body.p);
      const by = Number(body.by);
      const serverTime = Math.floor(Date.now() / 1000);

      if (!CID_RE.test(cid) || !Number.isInteger(slot) || slot < 0 || slot >= 5000 || !TOKEN_RE.test(token)) {
        return json({ ok: false, error: 'INVALID_SLOT_OR_TOKEN' }, 400);
      }
      if (!Number.isSafeInteger(p) || p === 0 || !Number.isSafeInteger(by) || by <= 0) {
        return json({ ok: false, error: 'INVALID_PEER' }, 400);
      }

      const [vmeta, gateVal, existingClaims] = await Promise.all([
        read(env, `hergram/vmeta/${encodeURIComponent(cid)}`).catch(() => null),
        read(env, `hergram/vgates/${encodeURIComponent(cid)}/s/${slot}`).catch(() => null),
        read(env, `hergram/vclaims/${encodeURIComponent(cid)}/s`).catch(() => null),
      ]);
      const expiresAt = Number(vmeta?.expiresAt || 0);
      if (
        !vmeta ||
        typeof vmeta !== 'object' ||
        vmeta.revoked ||
        (expiresAt > 0 && Date.now() >= expiresAt) ||
        slot >= Math.max(1, Number(vmeta.max || 1))
      ) {
        return json({ ok: false, claimed: false, stage: 'meta', status: 403 }, 403);
      }
      if (p < 0 && vmeta.allow_chats === 0) {
        return json({ ok: false, claimed: false, stage: 'peer', status: 403 }, 403);
      }
      if (typeof gateVal !== 'string' || !timingSafeEqualStr(gateVal, token)) {
        return json({ ok: false, claimed: false, stage: 'gate', status: 403 }, 403);
      }
      if (hasPeerClaim(existingClaims, p)) {
        return json({ ok: false, claimed: false, stage: 'duplicate', status: 409 }, 409);
      }

      const proofPath = `hergram/vproofs/${encodeURIComponent(cid)}/${slot}`;
      const proofSave = await write(env, proofPath, token, { 'If-Match': 'null_etag' });
      if (proofSave.status === 412) {
        return json({ ok: false, claimed: false, stage: 'proof', status: 409 }, 409);
      }
      if (!proofSave.ok) {
        return json({ ok: false, claimed: false, stage: 'proof', status: proofSave.status }, 503);
      }

      const claimPath = `hergram/vclaims/${encodeURIComponent(cid)}/s/${slot}`;
      const claimSave = await write(env, claimPath, { p, by, t: serverTime }, { 'If-Match': 'null_etag' });
      if (claimSave.status === 412) {
        return json({ ok: false, claimed: false, stage: 'claim', status: 409 }, 409);
      }
      return json(
        { ok: claimSave.ok, claimed: claimSave.ok, stage: 'claim', status: claimSave.status },
        claimSave.ok ? 200 : 503
      );
    }

    return json({ ok: false, error: 'METHOD_NOT_ALLOWED' }, 405);
  } catch (err) {
    return json({ ok: false, error: 'PROXY_FAILURE' }, 503);
  }
}
