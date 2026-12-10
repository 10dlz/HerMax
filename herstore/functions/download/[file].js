/* Streaming edge proxy for HerGram & HerMax release APKs directly from herstore.pages.dev (bypasses GitHub/CDN blocks without VPN). */

const TARGETS = {
  'HerMax.apk': {
    url: 'https://github.com/10dlz/HerMax/releases/download/v2.5.0/HerMax.apk',
    filename: 'HerMax.apk',
  },
  'HerMax-arm64-v8a.apk': {
    url: 'https://github.com/10dlz/HerMax/releases/download/v2.5.0/HerMax-arm64-v8a.apk',
    filename: 'HerMax-arm64-v8a.apk',
  },
  'HerMax-armeabi-v7a.apk': {
    url: 'https://github.com/10dlz/HerMax/releases/download/v2.5.0/HerMax-armeabi-v7a.apk',
    filename: 'HerMax-armeabi-v7a.apk',
  },
  'HerGram.apk': {
    url: 'https://github.com/10dlz/HerGram/releases/download/v2.4/HerGram-2.4-universal.apk',
    filename: 'HerGram-2.4-universal.apk',
  },
  'HerGram-universal.apk': {
    url: 'https://github.com/10dlz/HerGram/releases/download/v2.4/HerGram-2.4-universal.apk',
    filename: 'HerGram-2.4-universal.apk',
  },
  'HerGram-2.4-universal.apk': {
    url: 'https://github.com/10dlz/HerGram/releases/download/v2.4/HerGram-2.4-universal.apk',
    filename: 'HerGram-2.4-universal.apk',
  },
  'HerGram-arm64.apk': {
    url: 'https://github.com/10dlz/HerGram/releases/download/v2.4/HerGram-2.4-arm64.apk',
    filename: 'HerGram-2.4-arm64.apk',
  },
  'HerGram-arm64-v8a.apk': {
    url: 'https://github.com/10dlz/HerGram/releases/download/v2.4/HerGram-2.4-arm64.apk',
    filename: 'HerGram-2.4-arm64.apk',
  },
  'HerGram-2.4-arm64.apk': {
    url: 'https://github.com/10dlz/HerGram/releases/download/v2.4/HerGram-2.4-arm64.apk',
    filename: 'HerGram-2.4-arm64.apk',
  },
  'HerGram-arm32.apk': {
    url: 'https://github.com/10dlz/HerGram/releases/download/v2.4/HerGram-2.4-arm32.apk',
    filename: 'HerGram-2.4-arm32.apk',
  },
  'HerGram-armeabi-v7a.apk': {
    url: 'https://github.com/10dlz/HerGram/releases/download/v2.4/HerGram-2.4-arm32.apk',
    filename: 'HerGram-2.4-arm32.apk',
  },
  'HerGram-2.4-arm32.apk': {
    url: 'https://github.com/10dlz/HerGram/releases/download/v2.4/HerGram-2.4-arm32.apk',
    filename: 'HerGram-2.4-arm32.apk',
  },
};

export async function onRequest({ request, params, next }) {
  const file = Array.isArray(params?.file) ? params.file[0] : params?.file;
  const target = file ? TARGETS[file] : null;
  if (!target) {
    return next();
  }

  const method = request.method.toUpperCase();
  if (method === 'OPTIONS') {
    return new Response(null, {
      status: 204,
      headers: {
        'Access-Control-Allow-Origin': '*',
        'Access-Control-Allow-Methods': 'GET, HEAD, OPTIONS',
        'Access-Control-Allow-Headers': 'Range',
      },
    });
  }
  if (method !== 'GET' && method !== 'HEAD') {
    return new Response('Method Not Allowed', { status: 405 });
  }

  try {
    const reqHeaders = new Headers({
      'User-Agent': 'Mozilla/5.0 (Linux; Android 14) HerStoreProxy/1.0',
      'Accept': '*/*',
    });
    const rangeHeader = request.headers.get('Range');
    if (rangeHeader) {
      reqHeaders.set('Range', rangeHeader);
    }
    const ifRange = request.headers.get('If-Range');
    if (ifRange) {
      reqHeaders.set('If-Range', ifRange);
    }

    let resolvedUrl = target.url;
    for (let i = 0; i < 4; i++) {
      const hop = await fetch(resolvedUrl, {
        method: 'HEAD',
        redirect: 'manual',
        headers: { 'User-Agent': 'Mozilla/5.0 (Linux; Android 14) HerStoreProxy/1.0' },
      });
      if (hop.status >= 300 && hop.status < 400) {
        const loc = hop.headers.get('Location');
        if (!loc) break;
        resolvedUrl = new URL(loc, resolvedUrl).toString();
        continue;
      }
      break;
    }

    const upstream = await fetch(resolvedUrl, {
      method,
      headers: reqHeaders,
      redirect: 'follow',
    });

    if (!upstream.ok && upstream.status !== 206) {
      return Response.redirect(target.url, 302);
    }

    const outHeaders = new Headers();
    outHeaders.set('Content-Type', 'application/vnd.android.package-archive');
    outHeaders.set('Content-Disposition', `attachment; filename="${target.filename}"`);
    outHeaders.set('X-Content-Type-Options', 'nosniff');
    outHeaders.set('Access-Control-Allow-Origin', '*');
    outHeaders.set('Cache-Control', 'public, max-age=3600');

    for (const h of ['content-length', 'content-range', 'accept-ranges', 'etag', 'last-modified']) {
      const val = upstream.headers.get(h);
      if (val) outHeaders.set(h, val);
    }
    if (!outHeaders.has('accept-ranges')) {
      outHeaders.set('Accept-Ranges', 'bytes');
    }

    return new Response(method === 'HEAD' ? null : upstream.body, {
      status: upstream.status,
      headers: outHeaders,
    });
  } catch (_) {
    return Response.redirect(target.url, 302);
  }
}
