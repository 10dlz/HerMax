const ALLOWED_ORIGINS = new Set([
  'https://herstore.fun',
  'https://www.herstore.fun',
  'https://herstore-app.web.app',
  'https://hermax-app.web.app',
  'https://herstore.pages.dev',
]);

const PRIMARY_ORIGIN = 'https://herstore.fun';
const STATIC_EXT_RE = /\.(json|apk|exe|ipa|mobileconfig|xml|txt|webmanifest|js|css|svg|png|jpe?g|webp|ico|woff2?|map)$/i;
const BAD_BOT_UA_RE = /\b(sqlmap|nikto|nuclei|masscan|zgrab|dirbuster|gobuster|wpscan|acunetix|nmap|hydra)\b/i;

function corsHeaders(origin) {
  const headers = new Headers();
  if (origin && ALLOWED_ORIGINS.has(origin)) {
    headers.set('Access-Control-Allow-Origin', origin);
    headers.set('Access-Control-Allow-Credentials', 'true');
    headers.set('Access-Control-Allow-Methods', 'GET, POST, OPTIONS');
    headers.set('Access-Control-Allow-Headers', 'Content-Type, Authorization, X-Device-Id, X-HerLauncher-Version');
    headers.set('Access-Control-Max-Age', '86400');
    headers.set('Vary', 'Origin');
  }
  return headers;
}

export async function onRequest(context) {
  const { request } = context;
  const url = new URL(request.url);
  const origin = request.headers.get('Origin') || '';
  const ua = request.headers.get('User-Agent') || '';

  // Block known vulnerability scanners / flood tools at the edge
  if (BAD_BOT_UA_RE.test(ua)) {
    return new Response('Forbidden', { status: 403 });
  }

  // Handle cross-origin API calls from herstore.fun / herstore-app.web.app
  if (url.pathname.startsWith('/api/')) {
    if (request.method === 'OPTIONS') {
      return new Response(null, { status: 204, headers: corsHeaders(origin) });
    }
    if (!['GET', 'POST'].includes(request.method)) {
      return new Response(JSON.stringify({ ok: false, code: 'METHOD', error: 'Method Not Allowed' }), {
        status: 405,
        headers: { 'Content-Type': 'application/json', Allow: 'GET, POST, OPTIONS' },
      });
    }
    const contentLen = Number(request.headers.get('Content-Length') || 0);
    if (contentLen > 300000) {
      return new Response(JSON.stringify({ ok: false, code: 'SIZE', error: 'Payload too large' }), {
        status: 413,
        headers: { 'Content-Type': 'application/json' },
      });
    }
    const resp = await context.next();
    if (origin && ALLOWED_ORIGINS.has(origin)) {
      const out = new Response(resp.body, resp);
      corsHeaders(origin).forEach((v, k) => out.headers.set(k, v));
      return out;
    }
    return resp;
  }

  // Never redirect downloads, assets, manifest, robots, or JSON files used by Android clients
  if (
    (request.method !== 'GET' && request.method !== 'HEAD')
    || url.pathname.startsWith('/download/')
    || url.pathname.startsWith('/assets/')
    || STATIC_EXT_RE.test(url.pathname)
    || url.searchParams.has('noredirect')
  ) {
    return context.next();
  }

  // Immediate 301 redirect from old herstore.pages.dev to connected herstore.fun
  if (url.hostname === 'herstore.pages.dev' || url.hostname.endsWith('.herstore.pages.dev')) {
    const target = `${PRIMARY_ORIGIN}${url.pathname}${url.search}`;
    return new Response(null, {
      status: 301,
      headers: {
        Location: target,
        'Cache-Control': 'public, max-age=300',
      },
    });
  }

  return context.next();
}
