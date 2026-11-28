export async function onRequestPost(context) {
  try {
    const body = await context.request.json();
    const token = body && body.token ? String(body.token) : "";
    const secret = context.env.TURNSTILE_SECRET || "";
    if (!token || !secret) {
      return new Response(JSON.stringify({ ok: false }), {
        status: 400,
        headers: { "Content-Type": "application/json" }
      });
    }
    const form = new FormData();
    form.append("secret", secret);
    form.append("response", token);
    const ip = context.request.headers.get("CF-Connecting-IP");
    if (ip) form.append("remoteip", ip);

    const res = await fetch("https://challenges.cloudflare.com/turnstile/v0/siteverify", {
      method: "POST",
      body: form
    });
    const data = await res.json();
    return new Response(JSON.stringify({ ok: Boolean(data && data.success) }), {
      status: data && data.success ? 200 : 403,
      headers: { "Content-Type": "application/json" }
    });
  } catch (_) {
    return new Response(JSON.stringify({ ok: false }), {
      status: 500,
      headers: { "Content-Type": "application/json" }
    });
  }
}
