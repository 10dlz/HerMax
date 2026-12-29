const CORS_HEADERS = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Methods": "GET, HEAD, OPTIONS",
  "Access-Control-Allow-Headers": "Range, If-Range",
  "Access-Control-Expose-Headers": "Content-Length, Content-Range, Accept-Ranges",
};

const ALLOWED_FILES = new Set([
  "HerMax.apk",
  "HerMax-arm64-v8a.apk",
  "HerMax-armeabi-v7a.apk",
  "HerMax-PC-v2.8.0-Setup.exe",
  "HerMax-PC-v2.7.0-Setup.exe",
  "HerMax-PC.exe",
  "HerGram.apk",
  "HerGram-universal.apk",
  "HerGram-2.4.2-universal.apk",
  "HerGram-arm64.apk",
  "HerGram-arm64-v8a.apk",
  "HerGram-2.4.2-arm64.apk",
  "HerGram-arm32.apk",
  "HerGram-armeabi-v7a.apk",
  "HerGram-2.4.2-arm32.apk",
  "HerTube.apk",
  "HerTube-2.2.0.apk",
  "HerTok.apk",
  "HerLauncher.apk",
  "HerStore.apk",
  "HerStore.ipa",
]);

export async function onRequest(context) {
  const { request, params } = context;
  const name = Array.isArray(params.name) ? params.name[0] : params.name;

  if (!name || !ALLOWED_FILES.has(name)) {
    return context.next();
  }

  if (request.method === "OPTIONS") {
    return new Response(null, { status: 204, headers: CORS_HEADERS });
  }

  if (request.method !== "GET" && request.method !== "HEAD") {
    return new Response("Method Not Allowed", { status: 405, headers: CORS_HEADERS });
  }

  const mirrorTarget = `https://api.herstore.fun/dl/${encodeURIComponent(name)}`;
  return new Response(null, {
    status: 302,
    headers: {
      ...CORS_HEADERS,
      Location: mirrorTarget,
      "Cache-Control": "no-store",
    },
  });
}
