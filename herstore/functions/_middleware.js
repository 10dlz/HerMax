export async function onRequest(context) {
  const { request, env, next } = context;
  const url = new URL(request.url);
  const host = url.hostname.toLowerCase();

  if (host !== "store.hercraft.fun" && host !== "max.hercraft.fun") {
    if (url.pathname === "/hermax-site" || url.pathname.startsWith("/hermax-site/")) {
      return new Response("Not Found", { status: 404 });
    }
    return next();
  }

  if (url.pathname.startsWith("/download/") || url.pathname === "/download" || url.pathname.startsWith("/api/")) {
    return next();
  }

  if (url.pathname === "/hermax" || url.pathname === "/hermax/") {
    return Response.redirect(new URL("/", url).toString(), 302);
  }

  let mappedPath = url.pathname;
  if (mappedPath === "/" || mappedPath === "/index.html") {
    mappedPath = "/hermax-site/index.html";
  } else if (!mappedPath.startsWith("/hermax-site/")) {
    mappedPath = `/hermax-site${mappedPath}`;
  }

  const assetUrl = new URL(mappedPath + url.search, url);
  const assetRes = await env.ASSETS.fetch(new Request(assetUrl.toString(), request));

  if (assetRes.status === 404 && !mappedPath.includes(".")) {
    const fallbackUrl = new URL("/hermax-site/index.html", url);
    return env.ASSETS.fetch(new Request(fallbackUrl.toString(), request));
  }

  const headers = new Headers(assetRes.headers);
  if (/\.(html|js|css|json)$/i.test(mappedPath)) {
    headers.set("Cache-Control", "no-cache, must-revalidate");
  }
  return new Response(assetRes.body, {
    status: assetRes.status,
    statusText: assetRes.statusText,
    headers,
  });
}
