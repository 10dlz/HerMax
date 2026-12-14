import catalog from '../../catalog.json' with { type: 'json' };
import { ApiError, fail, json, authenticate, database, read, write, publicUser } from './messages.js';

const BADGE_LABELS = {
  verified: 'Проверенный', owner: 'Создатель', dev: 'Разработчик', team: 'Команда HerMax',
  partner: 'Партнёр', supporter: 'Саппортер', vip: 'VIP', sponsor: 'Спонсор',
  donor: 'Меценат', booster: 'Бустер', early: 'Ранний доступ', hermax: 'HerMax',
  hergram: 'HerGram', hertok: 'HerTok', herstore: 'HerStore', friend: 'Друг @HerDlz',
  kitty: 'Котик HerMax', heart: 'Любимчик', flame: 'Огонёк', music: 'Меломан',
  dj: 'Вайб / DJ', sound: 'Аудиофил', star: 'Звезда', gift: 'Подарочный',
  legend: 'Легенда', trophy: 'Чемпион', bug_hunter: 'Баг-хантер', beta: 'Бета-тестер',
  designer: 'Дизайнер', media: 'Контент-мейкер', night: 'AMOLED', ghost: 'Призрак',
  gamer: 'Геймер', chill: 'Чилл'
};

let cachedReleases;
let cachedDirectory;
let cachedReviewMap;

const validAppId = (id) => typeof id === 'string' && catalog.apps.some((a) => a.id === id);
const cleanHandle = (v) => {
  const h = String(v || '').trim().replace(/^@+/, '').toLowerCase();
  if (!/^[a-z0-9_]{3,64}$/.test(h)) fail(400, 'HANDLE', 'Укажите корректный @юзернейм.');
  return h;
};

function badgeList(badgeMap, isOwner) {
  const map = { ...(badgeMap && typeof badgeMap === 'object' ? badgeMap : {}) };
  if (isOwner) {
    map.verified = true;
    map.owner = true;
  }
  return Object.entries(map)
    .filter(([, enabled]) => Boolean(enabled))
    .map(([id]) => ({ id, label: BADGE_LABELS[id] || id }));
}

async function allReviewsMap(env) {
  if (cachedReviewMap && cachedReviewMap.expires > Date.now()) return cachedReviewMap.data;
  const raw = (await read(env, 'herstore/reviews')) || {};
  cachedReviewMap = { data: raw, expires: Date.now() + 45000 };
  return raw;
}

async function directory(env) {
  if (cachedDirectory && cachedDirectory.expires > Date.now()) return cachedDirectory.map;
  const [accounts, badges] = await Promise.all([
    read(env, 'herstore/accounts').catch(() => ({})),
    read(env, 'herstore/badges').catch(() => ({}))
  ]);
  const map = {};
  for (const [key, acc] of Object.entries(accounts || {})) {
    if (!acc || typeof acc !== 'object' || !acc.handle) continue;
    const h = String(acc.handle).toLowerCase();
    const list = badgeList(badges?.[h], h === 'dlz10');
    map[h] = {
      handle: h,
      name: String(acc.name || h).slice(0, 64),
      avatar: typeof acc.avatar === 'string' ? acc.avatar : '',
      createdAt: Number(acc.createdAt || 0),
      verified: h === 'dlz10' || list.some((b) => b.id === 'verified'),
      badges: list
    };
  }
  cachedDirectory = { map, expires: Date.now() + 60000 };
  return map;
}

function summarizeReviews(rawAppReviews, dirMap) {
  const items = [];
  for (const [key, r] of Object.entries(rawAppReviews || {})) {
    if (!r || typeof r !== 'object' || !r.text) continue;
    const rating = Math.max(1, Math.min(5, Math.round(Number(r.rating) || 5)));
    const handle = String(r.handle || '').toLowerCase();
    const profile = dirMap?.[handle];
    items.push({
      key,
      author: String(profile?.name || r.author || handle || 'Пользователь').slice(0, 64),
      handle,
      rating,
      text: String(r.text).slice(0, 600),
      ts: Number(r.ts || 0),
      avatar: profile?.avatar || '',
      verified: Boolean(profile?.verified),
      badges: profile?.badges || []
    });
  }
  items.sort((a, b) => (b.ts || 0) - (a.ts || 0));
  const count = items.length;
  const average = count ? Math.round((items.reduce((s, r) => s + r.rating, 0) / count) * 10) / 10 : null;
  return { count, average, reviews: items };
}

async function releases(env) {
  if (cachedReleases && cachedReleases.expires > Date.now()) return cachedReleases.apps;
  const apps = structuredClone(catalog.apps);
  const sources = [
    ['hermax', 'https://herstore.pages.dev/hermax/version.json'],
    ['hergram', 'https://hermax-app-default-rtdb.europe-west1.firebasedatabase.app/hergram/version.json']
  ];
  await Promise.all([
    ...sources.map(async ([id, url]) => {
      try {
        const response = await fetch(url, { signal: AbortSignal.timeout(4000) });
        if (!response.ok) return;
        const data = await response.json();
        const app = apps.find((a) => a.id === id);
        const version = data.modVersionName || data.version;
        if (!app || typeof version !== 'string' || version.length > 40) return;
        const changed = app.version !== version;
        app.version = version;
        const apk = data.apkUrl || data.apk || data.url;
        if (typeof apk === 'string' && /^https:\/\//.test(apk)) app.apkUrl = apk;
        if (typeof data.sha256 === 'string' && /^[a-fA-F0-9]{64}$/.test(data.sha256)) app.sha256 = data.sha256.toLowerCase();
        else if (changed) app.sha256 = '';
        if (data.sizeMb) app.sizeMb = String(data.sizeMb).slice(0, 40);
        if (data.publishedAt) app.publishedAt = String(data.publishedAt).slice(0, 40);
        if (Array.isArray(data.changelog) && data.changelog.every((x) => typeof x === 'string')) {
          app.changelog = [{ tag: 'v' + version, date: app.publishedAt, items: data.changelog.slice(0, 50) }, ...app.changelog.filter((x) => x.tag !== 'v' + version)];
        }
      } catch (_) {}
    }),
    (async () => {
      try {
        const reviewsMap = await allReviewsMap(env);
        for (const app of apps) {
          const stats = summarizeReviews(reviewsMap[app.id], null);
          app.rating = stats.average;
          app.reviewCount = stats.count;
        }
      } catch (_) {}
    })()
  ]);
  cachedReleases = { apps, expires: Date.now() + 60000 };
  return apps;
}

export async function onRequest({ request, env }) {
  try {
    const url = new URL(request.url);
    if (request.method === 'GET' && url.searchParams.get('catalog') === '1') {
      return json({
        ok: true,
        apps: await releases(env),
        generatedAt: Date.now(),
        native: {
          version: '2.1.1',
          android: '/download/HerStore.apk',
          sha256: '250c4a21f8ad712b04a936f1d5fa982546fae7e14abb91d2cd5ae6bc42c8ea8f',
          iosReady: true,
          ios: 'https://github.com/10dlz/HerStore/releases/download/v2.1.1/HerStore.ipa',
          iosSha256: '38ce4a7131e19b6db4206c6eb6b8f45925034f82f4e3f9e0cba4a8fc6ecef069'
        }
      });
    }

    if (request.method === 'GET' && url.searchParams.has('reviews')) {
      const appId = url.searchParams.get('reviews');
      if (!validAppId(appId)) fail(400, 'APP', 'Приложение не найдено.');
      const [reviewsMap, dirMap] = await Promise.all([allReviewsMap(env), directory(env)]);
      const summary = summarizeReviews(reviewsMap[appId], dirMap);
      return json({ ok: true, appId, ...summary });
    }

    if (request.method === 'GET' && url.searchParams.has('profile')) {
      const handle = cleanHandle(url.searchParams.get('profile'));
      const [acc, badgesRaw, reviewsMap] = await Promise.all([
        read(env, `herstore/accounts/${handle}`),
        read(env, `herstore/badges/${handle}`).catch(() => ({})),
        allReviewsMap(env).catch(() => ({}))
      ]);
      if (!acc || acc.handle !== handle) fail(404, 'NO_PROFILE', 'Профиль не найден.');
      const list = badgeList(badgesRaw, handle === 'dlz10');
      const userReviews = [];
      for (const app of catalog.apps) {
        for (const r of Object.values(reviewsMap[app.id] || {})) {
          if (r && String(r.handle || '').toLowerCase() === handle) {
            userReviews.push({
              appId: app.id,
              appName: app.name,
              rating: Math.max(1, Math.min(5, Math.round(Number(r.rating) || 5))),
              text: String(r.text || '').slice(0, 600),
              ts: Number(r.ts || 0)
            });
          }
        }
      }
      userReviews.sort((a, b) => b.ts - a.ts);
      return json({
        ok: true,
        profile: {
          handle,
          name: String(acc.name || handle).slice(0, 64),
          avatar: typeof acc.avatar === 'string' ? acc.avatar : '',
          createdAt: Number(acc.createdAt || 0),
          verified: handle === 'dlz10' || list.some((b) => b.id === 'verified'),
          badges: list
        },
        reviews: userReviews
      });
    }

    if (request.method === 'GET' && url.searchParams.has('people')) {
      const q = String(url.searchParams.get('people') || '').trim().replace(/^@+/, '').toLowerCase();
      const dirMap = await directory(env);
      const users = Object.values(dirMap)
        .filter((u) => !q || u.handle.includes(q) || u.name.toLowerCase().includes(q))
        .sort((a, b) => {
          if (a.handle === 'dlz10') return -1;
          if (b.handle === 'dlz10') return 1;
          if (a.verified !== b.verified) return a.verified ? -1 : 1;
          if (a.badges.length !== b.badges.length) return b.badges.length - a.badges.length;
          return (b.createdAt || 0) - (a.createdAt || 0);
        })
        .slice(0, 30);
      return json({ ok: true, users });
    }

    if (!['GET', 'POST'].includes(request.method)) fail(405, 'METHOD', 'Метод не поддерживается.');
    const me = await authenticate(env, request);
    const path = `herstorePrivate/preferences/${me.id}`;
    let preferences = (await read(env, path)) || { messagePolicy: 'everyone', subscriptions: [] };

    if (request.method === 'POST') {
      const native = request.headers.get('Authorization')?.startsWith('Bearer HS1.');
      if ((!native && request.headers.get('Origin') !== url.origin) || (request.headers.get('Origin') && request.headers.get('Origin') !== url.origin)) {
        fail(403, 'ORIGIN', 'Запрос с другого сайта запрещён.');
      }
      if (!request.headers.get('Content-Type')?.startsWith('application/json')) fail(415, 'JSON', 'Ожидается JSON.');
      const raw = await request.text();
      if (raw.length > 200000) fail(413, 'SIZE', 'Слишком большой запрос.');
      let body;
      try { body = JSON.parse(raw); } catch (_) { fail(400, 'JSON', 'Некорректный JSON.'); }
      if (!body || typeof body !== 'object' || Array.isArray(body)) fail(400, 'JSON', 'Некорректный запрос.');

      if (body.action === 'review') {
        const appId = body.appId;
        if (!validAppId(appId)) fail(400, 'APP', 'Приложение не найдено.');
        const rating = Number(body.rating);
        if (!Number.isInteger(rating) || rating < 1 || rating > 5) fail(400, 'RATING', 'Поставьте оценку от 1 до 5.');
        const text = typeof body.text === 'string' ? body.text.trim() : '';
        if (text.length < 2 || text.length > 600) fail(400, 'REVIEW', 'Напишите отзыв от 2 до 600 символов.');
        await write(env, `herstore/reviews/${appId}/${me.id}`, {
          author: me.name,
          handle: me.handle,
          rating,
          text,
          ts: Date.now()
        });
        cachedReviewMap = null;
        cachedReleases = null;
        const [reviewsMap, dirMap] = await Promise.all([allReviewsMap(env), directory(env)]);
        return json({ ok: true, appId, ...summarizeReviews(reviewsMap[appId], dirMap) });
      }

      if (body.action === 'deleteReview') {
        const appId = body.appId;
        if (!validAppId(appId)) fail(400, 'APP', 'Приложение не найдено.');
        const targetKey = me.handle === 'dlz10' && typeof body.key === 'string' && /^[A-Za-z0-9_-]{3,128}$/.test(body.key)
          ? body.key
          : me.id;
        await database(env, `herstore/reviews/${appId}/${targetKey}`, { method: 'DELETE' });
        cachedReviewMap = null;
        cachedReleases = null;
        const [reviewsMap, dirMap] = await Promise.all([allReviewsMap(env), directory(env)]);
        return json({ ok: true, appId, ...summarizeReviews(reviewsMap[appId], dirMap) });
      }

      if (body.action === 'profile') {
        const patch = {};
        if (body.name !== undefined) {
          const name = typeof body.name === 'string' ? body.name.trim() : '';
          if (name.length < 2 || name.length > 40) fail(400, 'NAME', 'Имя должно быть от 2 до 40 символов.');
          patch.name = name;
        }
        if (body.avatar !== undefined) {
          const av = typeof body.avatar === 'string' ? body.avatar.trim() : '';
          if (av !== '' && !/^(assets\/cats\/[a-z_]+\.webp|data:image\/(webp|png|jpeg);base64,[A-Za-z0-9+/=]+)$/.test(av)) {
            fail(400, 'AVATAR', 'Некорректное изображение аватара.');
          }
          if (av.length > 180000) fail(400, 'AVATAR', 'Аватар слишком большой.');
          patch.avatar = av;
        }
        if (!Object.keys(patch).length) fail(400, 'PROFILE', 'Нечего обновлять.');
        await database(env, `herstore/accounts/${me.handle}`, { method: 'PATCH', body: JSON.stringify(patch) });
        cachedDirectory = null;
        const acc = await read(env, `herstore/accounts/${me.handle}`);
        return json({ ok: true, user: publicUser(acc || { ...me, ...patch }) });
      }

      if (raw.length > 4000) fail(413, 'SIZE', 'Слишком большой запрос.');
      if (body.messagePolicy !== undefined && !['everyone', 'initiated', 'none'].includes(body.messagePolicy)) {
        fail(400, 'PRIVACY', 'Некорректная настройка.');
      }
      if (body.subscriptions !== undefined && (!Array.isArray(body.subscriptions) || body.subscriptions.length > 4 || body.subscriptions.some((id) => !validAppId(id)))) {
        fail(400, 'SUBSCRIPTIONS', 'Некорректная подписка.');
      }
      preferences = {
        messagePolicy: body.messagePolicy ?? preferences.messagePolicy ?? 'everyone',
        subscriptions: [...new Set(body.subscriptions ?? preferences.subscriptions ?? [])]
      };
      await write(env, path, preferences);
    }

    return json({ ok: true, user: publicUser(me), preferences });
  } catch (error) {
    return json(
      { ok: false, code: error instanceof ApiError ? error.code : 'INTERNAL', error: error instanceof ApiError ? error.message : 'Настройки недоступны.' },
      error instanceof ApiError ? error.status : 500
    );
  }
}
