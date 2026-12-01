/* Cloudflare Pages proxy for HerGram / HerStore public voucher & badge endpoints (works without VPN). */
const DATABASE = 'https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app';

const CODE_RE = /^[A-Z0-9_-]{4,64}$/;
const CID_RE = /^v_[a-z0-9]{4,32}$/;

function json(value, status = 200) {
  return new Response(JSON.stringify(value), {
    status,
    headers: {
      'Content-Type': 'application/json; charset=utf-8',
      'Cache-Control': 'no-store, private',
      'X-Content-Type-Options': 'nosniff',
      'Access-Control-Allow-Origin': '*',
    },
  });
}

async function fetchText(url, options = {}) {
  const resp = await fetch(url, { ...options, signal: AbortSignal.timeout(9000) });
  const text = await resp.text();
  return { status: resp.status, ok: resp.ok, text };
}

export async function onRequest({ request }) {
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
        const res = await fetchText(`${DATABASE}/hergram/version.json`, { cache: 'no-store' });
        if (!res.ok) return json({ ok: false, error: 'RTDB_UNAVAILABLE', status: res.status }, 503);
        const parsed = res.text && res.text.trim() !== 'null' ? JSON.parse(res.text) : null;
        return json({ ok: true, version: parsed });
      }

      if (action === 'bundle') {
        const [bRes, mRes, cRes] = await Promise.all([
          fetchText(`${DATABASE}/hergram/badges.json`, { cache: 'no-store' }),
          fetchText(`${DATABASE}/hergram/vmeta.json`, { cache: 'no-store' }),
          fetchText(`${DATABASE}/hergram/vclaims.json`, { cache: 'no-store' }),
        ]);
        if (!bRes.ok || !mRes.ok) {
          return json({ ok: false, error: 'RTDB_UNAVAILABLE' }, 503);
        }
        return json({
          ok: true,
          badges_raw: bRes.text || '[]',
          vmeta_raw: mRes.text || 'null',
          vclaims_raw: cRes.ok ? (cRes.text || 'null') : 'null',
        });
      }

      if (action === 'code') {
        const appRaw = (url.searchParams.get('app') || 'hergram').toLowerCase();
        const app = ['hergram', 'hermax', 'hertok'].includes(appRaw) ? appRaw : 'hergram';
        const code = String(url.searchParams.get('code') || '').trim().toUpperCase().replace(/[^A-Z0-9_-]/g, '');
        if (!CODE_RE.test(code)) {
          return json({ ok: false, error: 'INVALID_CODE' }, 400);
        }
        const docRes = await fetchText(`${DATABASE}/${app}/codes/${encodeURIComponent(code)}.json`, { cache: 'no-store' });
        if (!docRes.ok) {
          return json({ ok: false, error: 'RTDB_UNAVAILABLE', status: docRes.status }, 503);
        }
        const trimmed = (docRes.text || '').trim();
        if (!trimmed || trimmed === 'null') {
          return json({ ok: true, found: false, app, code });
        }
        const doc = JSON.parse(trimmed);
        let claims = null;
        if (doc && typeof doc.cid === 'string' && doc.cid) {
          try {
            const clRes = await fetchText(`${DATABASE}/${app}/vclaims/${encodeURIComponent(doc.cid)}/s.json`, { cache: 'no-store' });
            if (clRes.ok && clRes.text && clRes.text.trim() !== 'null') {
              claims = JSON.parse(clRes.text);
            }
          } catch (_) {}
        }
        return json({ ok: true, found: true, app, code, doc, claims });
      }

      return json({ ok: false, error: 'UNKNOWN_ACTION' }, 400);
    }

    if (request.method === 'POST') {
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
      const t = Number(body.t || Math.floor(Date.now() / 1000));

      if (!CID_RE.test(cid) || !Number.isInteger(slot) || slot < 0 || slot >= 5000 || token.length < 8) {
        return json({ ok: false, error: 'INVALID_SLOT_OR_TOKEN' }, 400);
      }
      if (!Number.isSafeInteger(p) || p === 0 || !Number.isSafeInteger(by) || by <= 0 || !Number.isFinite(t)) {
        return json({ ok: false, error: 'INVALID_PEER' }, 400);
      }

      const proofRes = await fetchText(`${DATABASE}/hergram/vproofs/${encodeURIComponent(cid)}/${slot}.json`, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json; charset=utf-8' },
        body: JSON.stringify(token),
      });
      if (!proofRes.ok) {
        return json({ ok: false, claimed: false, stage: 'proof', status: proofRes.status }, proofRes.status >= 500 ? 503 : 409);
      }

      const claimRes = await fetchText(`${DATABASE}/hergram/vclaims/${encodeURIComponent(cid)}/s/${slot}.json`, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json; charset=utf-8' },
        body: JSON.stringify({ p, by, t }),
      });
      return json(
        { ok: claimRes.ok, claimed: claimRes.ok, stage: 'claim', status: claimRes.status },
        claimRes.ok ? 200 : (claimRes.status >= 500 ? 503 : 409)
      );
    }

    return json({ ok: false, error: 'METHOD_NOT_ALLOWED' }, 405);
  } catch (err) {
    return json({ ok: false, error: 'PROXY_FAILURE' }, 503);
  }
}
