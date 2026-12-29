import catalog from '../../catalog.json' with { type: 'json' };
import { ApiError, fail, json, authenticate, verifyGoogleToken, database, read, write, publicUser, isAllowedOrigin } from './messages.js';

const BADGE_LABELS = {
  verified: 'Проверенный', owner: 'Создатель', dev: 'Разработчик', team: 'Команда HerMax',
  partner: 'Партнёр', supporter: 'Саппортер', vip: 'VIP', sponsor: 'Спонсор',
  donor: 'Меценат', booster: 'Бустер', early: 'Ранний доступ', hermax: 'HerMax',
  hergram: 'HerGram', hertok: 'HerTok', herstore: 'HerStore', friend: 'Друг @dlzher',
  kitty: 'Котик HerMax', heart: 'Любимчик', flame: 'Огонёк', music: 'Меломан',
  dj: 'Вайб / DJ', sound: 'Аудиофил', star: 'Звезда', gift: 'Подарочный',
  legend: 'Легенда', trophy: 'Чемпион', bug_hunter: 'Баг-хантер', beta: 'Бета-тестер',
  designer: 'Дизайнер', media: 'Контент-мейкер', night: 'AMOLED', ghost: 'Призрак',
  gamer: 'Геймер', chill: 'Чилл'
};

const MOD_CATEGORIES = ['messenger', 'media', 'system', 'other'];
const TRUST_LEVELS = ['official', 'community_verified', 'unverified'];
const VIRUSTOTAL_HOSTS = new Set(['virustotal.com', 'www.virustotal.com']);
const GH_RESERVED_OWNERS = new Set(['explore', 'topics', 'settings', 'login', 'signup', 'new', 'sponsors', 'about', 'features', 'marketplace', 'pricing', 'orgs', 'search', 'notifications', 'collections', 'events']);
const MIN_APK_BYTES = 50 * 1024;
const MAX_APK_BYTES = 600 * 1024 * 1024;
const APK_REJECT_CT = /^(text\/html|text\/plain|application\/json|application\/xml|image\/)/i;

function formatBytesMb(bytes) {
  if (!Number.isFinite(bytes) || bytes <= 0) return '';
  if (bytes < 1024 * 1024) return `${Math.max(1, Math.round(bytes / 1024))} КБ`;
  return `${(bytes / (1024 * 1024)).toFixed(1)} МБ`;
}

function parseGitHubReleaseUrl(urlStr) {
  try {
    const u = new URL(urlStr);
    const host = u.hostname.toLowerCase();
    if (host !== 'github.com' && host !== 'www.github.com') return null;
    const m = u.pathname.match(/^\/([A-Za-z0-9_.-]+)\/([A-Za-z0-9_.-]+)\/releases\/download\/([^/]+)\/([^/]+)$/);
    if (!m) return null;
    return {
      owner: m[1],
      repo: m[2].replace(/\.git$/i, ''),
      tag: decodeURIComponent(m[3]),
      filename: decodeURIComponent(m[4]),
      repoFull: `${m[1]}/${m[2].replace(/\.git$/i, '')}`
    };
  } catch (_) {
    return null;
  }
}

function parseGitHubRepoUrl(urlStr) {
  try {
    const u = new URL(urlStr);
    const host = u.hostname.toLowerCase();
    if (host !== 'github.com' && host !== 'www.github.com') return null;
    const parts = u.pathname.split('/').filter(Boolean);
    if (parts.length < 2) return null;
    const owner = parts[0];
    const repo = parts[1].replace(/\.git$/i, '');
    if (GH_RESERVED_OWNERS.has(owner.toLowerCase())) return null;
    if (!/^[A-Za-z0-9_.-]{1,100}$/.test(owner) || !/^[A-Za-z0-9_.-]{1,100}$/.test(repo)) return null;
    return { owner, repo, repoFull: `${owner}/${repo}` };
  } catch (_) {
    return null;
  }
}

function parseVirusTotalUrl(urlStr) {
  try {
    const u = new URL(urlStr);
    if (!VIRUSTOTAL_HOSTS.has(u.hostname.toLowerCase())) return { valid: false, reason: 'Разрешены только ссылки на virustotal.com.' };
    const fileMatch = u.pathname.match(/^\/gui\/file\/([a-fA-F0-9]{64})(?:\/|$)/);
    if (fileMatch) {
      return { valid: true, kind: 'file', hash: fileMatch[1].toLowerCase() };
    }
    const analysisMatch = u.pathname.match(/^\/gui\/file-analysis\/([A-Za-z0-9+/=_-]{16,128})(?:\/|$)/);
    if (analysisMatch) {
      return { valid: true, kind: 'analysis', hash: '' };
    }
    if (/^\/gui\/(url|domain|ip-address)\//i.test(u.pathname)) {
      return { valid: false, reason: 'Нужна проверка самого APK-файла (/gui/file/...), а не ссылка на сайт или домен.' };
    }
    return { valid: false, reason: 'Укажите прямую ссылку на отчёт файла VirusTotal: https://www.virustotal.com/gui/file/<SHA-256>' };
  } catch (_) {
    return { valid: false, reason: 'Некорректная ссылка VirusTotal.' };
  }
}

async function safeFetchNoSsrf(urlStr, init = {}, { sameHostOnly = null } = {}) {
  let current = urlStr;
  for (let hop = 0; hop < 5; hop++) {
    const validated = cleanModUrl(current, {
      required: true,
      fieldName: 'Ссылка',
      allowedHosts: sameHostOnly,
    });
    const resp = await fetch(validated, { ...init, redirect: 'manual' });
    if (resp.status >= 300 && resp.status < 400) {
      const loc = resp.headers.get('location');
      try { await resp.body?.cancel(); } catch (_) {}
      if (!loc) return resp;
      current = new URL(loc, validated).toString();
      continue;
    }
    return resp;
  }
  throw new Error('TOO_MANY_REDIRECTS');
}

async function probeDirectApk(apkUrl) {
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), 7000);
  try {
    const resp = await safeFetchNoSsrf(apkUrl, {
      method: 'GET',
      signal: controller.signal,
      headers: {
        'Range': 'bytes=0-3',
        'User-Agent': 'HerStore-Verifier/1.0'
      }
    });
    if (!resp.ok && resp.status !== 206 && resp.status !== 416) {
      return { status: 'fail', detail: `APK недоступен по ссылке (HTTP ${resp.status}).`, bytes: 0, isZip: false };
    }
    const ct = (resp.headers.get('content-type') || '').trim();
    if (APK_REJECT_CT.test(ct)) {
      controller.abort();
      return { status: 'fail', detail: `Ссылка ведёт не на APK, а на веб-страницу/файл (${ct.split(';')[0]}).`, bytes: 0, isZip: false };
    }
    let totalBytes = 0;
    const cr = resp.headers.get('content-range') || '';
    const crm = cr.match(/\/(\d+)$/);
    if (crm) totalBytes = Number(crm[1]);
    else {
      const cl = Number(resp.headers.get('content-length') || 0);
      if (resp.status === 200 && cl > 0) totalBytes = cl;
    }

    let first4 = new Uint8Array(0);
    if (resp.body) {
      const reader = resp.body.getReader();
      try {
        const chunks = [];
        let got = 0;
        while (got < 4) {
          const { done, value } = await reader.read();
          if (done || !value) break;
          chunks.push(value);
          got += value.length;
        }
        const merged = new Uint8Array(Math.min(4, got));
        let pos = 0;
        for (const ch of chunks) {
          const take = Math.min(ch.length, 4 - pos);
          if (take > 0) {
            merged.set(ch.subarray(0, take), pos);
            pos += take;
          }
        }
        first4 = merged;
      } finally {
        try { await reader.cancel(); } catch (_) {}
      }
    }
    const isZip = first4.length >= 4 && first4[0] === 0x50 && first4[1] === 0x4b && first4[2] === 0x03 && first4[3] === 0x04;
    if (first4.length >= 4 && !isZip) {
      return { status: 'fail', detail: 'Файл по ссылке не является APK/ZIP (нет сигнатуры PK\\x03\\x04).', bytes: totalBytes, isZip: false };
    }
    if (totalBytes > 0 && totalBytes < MIN_APK_BYTES) {
      return { status: 'fail', detail: `Файл слишком маленький (${formatBytesMb(totalBytes)}) — минимум 50 КБ.`, bytes: totalBytes, isZip };
    }
    if (totalBytes > MAX_APK_BYTES) {
      return { status: 'fail', detail: `Файл слишком большой (${formatBytesMb(totalBytes)}) — максимум 600 МБ.`, bytes: totalBytes, isZip };
    }
    const sizeText = totalBytes > 0 ? `, ${formatBytesMb(totalBytes)}` : '';
    return {
      status: 'ok',
      detail: isZip ? `APK подтверждён (ZIP/PK${sizeText})` : `Прямая загрузка доступна${sizeText}`,
      bytes: totalBytes,
      isZip
    };
  } catch (e) {
    return { status: 'warn', detail: 'Не удалось быстро проверить файл по сети (сервер не ответил за 7 сек).', bytes: 0, isZip: false };
  } finally {
    clearTimeout(timer);
  }
}

export async function verifyCommunityMod({ apkUrl, virusTotalUrl, sourceUrl, sha256 }, { env, isAdmin = false } = {}) {
  const checks = {};
  const blockingErrors = [];
  const detected = {
    sizeBytes: 0,
    sizeMb: '',
    sha256: '',
    isZip: false,
    apkSource: 'direct',
    repoFullName: '',
    repoStars: 0,
    releaseTag: '',
    vtHash: '',
    vtMalicious: null,
    vtTotal: null,
    checkedAt: Date.now()
  };

  const ghHeaders = {
    'User-Agent': 'HerStore-Verifier/1.0',
    'Accept': 'application/vnd.github+json'
  };

  // 1. APK verification (GitHub Releases API first, then direct ranged GET with PK magic check)
  const ghRel = parseGitHubReleaseUrl(apkUrl);
  if (ghRel) {
    detected.apkSource = 'github';
    detected.repoFullName = ghRel.repoFull;
    detected.releaseTag = ghRel.tag;
    if (!ghRel.filename.toLowerCase().endsWith('.apk')) {
      checks.apk = { status: 'fail', label: 'Файл APK', detail: `Ожидается файл .apk, а не «${ghRel.filename}».` };
      blockingErrors.push(checks.apk.detail);
    } else {
      try {
        const apiUrl = `https://api.github.com/repos/${encodeURIComponent(ghRel.owner)}/${encodeURIComponent(ghRel.repo)}/releases/tags/${encodeURIComponent(ghRel.tag)}`;
        const r = await fetch(apiUrl, { headers: ghHeaders, signal: AbortSignal.timeout(6500) });
        if (r.status === 404) {
          checks.apk = { status: 'fail', label: 'APK на GitHub', detail: `Релиз ${ghRel.repoFull}@${ghRel.tag} не найден (404).` };
          blockingErrors.push(checks.apk.detail);
        } else if (r.ok) {
          const rel = await r.json();
          const assets = Array.isArray(rel.assets) ? rel.assets : [];
          const asset = assets.find((a) => String(a.name || '').toLowerCase() === ghRel.filename.toLowerCase());
          if (!asset) {
            checks.apk = { status: 'fail', label: 'APK на GitHub', detail: `Файл «${ghRel.filename}» отсутствует в релизе ${ghRel.tag}.` };
            blockingErrors.push(checks.apk.detail);
          } else {
            const sz = Number(asset.size || 0);
            detected.sizeBytes = sz;
            detected.sizeMb = formatBytesMb(sz);
            if (sz > 0 && sz < MIN_APK_BYTES) {
              checks.apk = { status: 'fail', label: 'APK на GitHub', detail: `Файл слишком маленький (${detected.sizeMb}).` };
              blockingErrors.push(checks.apk.detail);
            } else if (sz > MAX_APK_BYTES) {
              checks.apk = { status: 'fail', label: 'APK на GitHub', detail: `Файл превышает лимит 600 МБ (${detected.sizeMb}).` };
              blockingErrors.push(checks.apk.detail);
            } else {
              if (typeof asset.digest === 'string' && /^sha256:[a-fA-F0-9]{64}$/.test(asset.digest)) {
                detected.sha256 = asset.digest.slice(7).toLowerCase();
              }
              detected.isZip = true;
              checks.apk = {
                status: 'ok',
                label: 'APK на GitHub',
                detail: `${ghRel.repoFull} · ${ghRel.tag} (${detected.sizeMb || 'OK'}${detected.sha256 ? ' · SHA-256 подтверждён' : ''})`
              };
            }
          }
        } else {
          const direct = await probeDirectApk(apkUrl);
          detected.sizeBytes = direct.bytes;
          detected.sizeMb = formatBytesMb(direct.bytes);
          detected.isZip = direct.isZip;
          checks.apk = { status: direct.status, label: 'Файл APK', detail: direct.detail };
          if (direct.status === 'fail') blockingErrors.push(direct.detail);
        }
      } catch (_) {
        const direct = await probeDirectApk(apkUrl);
        detected.sizeBytes = direct.bytes;
        detected.sizeMb = formatBytesMb(direct.bytes);
        detected.isZip = direct.isZip;
        checks.apk = { status: direct.status, label: 'Файл APK', detail: direct.detail };
        if (direct.status === 'fail') blockingErrors.push(direct.detail);
      }
    }
  } else {
    const direct = await probeDirectApk(apkUrl);
    detected.sizeBytes = direct.bytes;
    detected.sizeMb = formatBytesMb(direct.bytes);
    detected.isZip = direct.isZip;
    checks.apk = { status: direct.status, label: 'Файл APK', detail: direct.detail };
    if (direct.status === 'fail') blockingErrors.push(direct.detail);
  }

  // 2. Submitted SHA-256 vs GitHub asset digest
  const cleanSha = typeof sha256 === 'string' ? sha256.trim().toLowerCase() : '';
  if (cleanSha && detected.sha256 && cleanSha !== detected.sha256) {
    checks.sha256 = {
      status: 'fail',
      label: 'SHA-256',
      detail: 'Указанный SHA-256 не совпадает с файлом APK в GitHub Releases.'
    };
    blockingErrors.push(checks.sha256.detail);
  } else if (detected.sha256 && cleanSha && cleanSha === detected.sha256) {
    checks.sha256 = { status: 'ok', label: 'SHA-256', detail: 'Совпал с файлом APK в GitHub Releases.' };
  } else if (detected.sha256) {
    checks.sha256 = { status: 'ok', label: 'SHA-256', detail: 'Автоматически получен из GitHub Releases.' };
  } else if (cleanSha) {
    checks.sha256 = { status: 'ok', label: 'SHA-256', detail: 'Формат валиден (64 hex).' };
  } else {
    checks.sha256 = { status: 'warn', label: 'SHA-256', detail: 'Не указан (рекомендуется выбрать локальный .apk).' };
  }

  // 3. VirusTotal report verification (+ optional API v3 scan score when VIRUSTOTAL_API_KEY is set)
  const vtRaw = typeof virusTotalUrl === 'string' ? virusTotalUrl.trim() : '';
  if (!vtRaw) {
    if (!isAdmin) {
      checks.virustotal = {
        status: 'fail',
        label: 'VirusTotal',
        detail: 'Обязательно приложите ссылку на отчёт файла VirusTotal (/gui/file/<SHA-256>).'
      };
      blockingErrors.push(checks.virustotal.detail);
    } else {
      checks.virustotal = { status: 'warn', label: 'VirusTotal', detail: 'Не указан (администратор).' };
    }
  } else {
    const vtParsed = parseVirusTotalUrl(vtRaw);
    if (!vtParsed.valid) {
      checks.virustotal = { status: 'fail', label: 'VirusTotal', detail: vtParsed.reason };
      blockingErrors.push(vtParsed.reason);
    } else if (vtParsed.kind === 'file') {
      detected.vtHash = vtParsed.hash;
      const expectedSha = detected.sha256 || cleanSha;
      if (expectedSha && vtParsed.hash !== expectedSha) {
        checks.virustotal = {
          status: 'fail',
          label: 'VirusTotal',
          detail: 'SHA-256 в ссылке VirusTotal не совпадает с SHA-256 вашего APK!'
        };
        blockingErrors.push(checks.virustotal.detail);
      } else {
        if (!detected.sha256) detected.sha256 = vtParsed.hash;
        if (env?.VIRUSTOTAL_API_KEY) {
          try {
            const vtRes = await fetch(`https://www.virustotal.com/api/v3/files/${vtParsed.hash}`, {
              headers: { 'x-apikey': env.VIRUSTOTAL_API_KEY, 'User-Agent': 'HerStore-Verifier/1.0' },
              signal: AbortSignal.timeout(6500)
            });
            if (vtRes.status === 404) {
              checks.virustotal = { status: 'fail', label: 'VirusTotal', detail: 'Этот файл ещё не загружен в VirusTotal (404).' };
              blockingErrors.push(checks.virustotal.detail);
            } else if (vtRes.ok) {
              const vtData = await vtRes.json();
              const stats = vtData?.data?.attributes?.last_analysis_stats || {};
              const mal = Number(stats.malicious || 0);
              const sus = Number(stats.suspicious || 0);
              const total = mal + sus + Number(stats.harmless || 0) + Number(stats.undetected || 0);
              detected.vtMalicious = mal;
              detected.vtTotal = total;
              if (mal >= 3) {
                checks.virustotal = { status: 'fail', label: 'VirusTotal', detail: `Обнаружены угрозы: ${mal}/${total} антивирусов.` };
                blockingErrors.push(checks.virustotal.detail);
              } else if (mal > 0 || sus > 0) {
                checks.virustotal = { status: 'warn', label: 'VirusTotal', detail: `Срабатываний: ${mal}/${total} (подозрительных: ${sus}).` };
              } else {
                checks.virustotal = { status: 'ok', label: 'VirusTotal', detail: `Чисто: 0/${total} антивирусов.` };
              }
            } else {
              checks.virustotal = { status: 'ok', label: 'VirusTotal', detail: expectedSha ? 'Отчёт файла подтверждён (SHA-256 совпал).' : 'Валидный отчёт файла (SHA-256 извлечён).' };
            }
          } catch (_) {
            checks.virustotal = { status: 'ok', label: 'VirusTotal', detail: expectedSha ? 'Отчёт файла подтверждён (SHA-256 совпал).' : 'Валидный отчёт файла (SHA-256 извлечён).' };
          }
        } else {
          checks.virustotal = {
            status: 'ok',
            label: 'VirusTotal',
            detail: expectedSha ? 'Отчёт файла · SHA-256 совпал с APK' : 'Отчёт файла (SHA-256 извлечён из ссылки)'
          };
          if (checks.sha256.status === 'warn') {
            checks.sha256 = { status: 'ok', label: 'SHA-256', detail: 'Автоматически извлечён из VirusTotal.' };
          }
        }
      }
    } else {
      checks.virustotal = { status: 'warn', label: 'VirusTotal', detail: 'Ссылка на анализ (лучше использовать постоянную /gui/file/<SHA-256>).' };
    }
  }

  // 4. GitHub / Telegram source check
  const srcRaw = typeof sourceUrl === 'string' ? sourceUrl.trim() : '';
  if (!srcRaw) {
    checks.source = { status: 'warn', label: 'Источник', detail: 'GitHub или Telegram-канал не указаны.' };
  } else {
    let parsedSrc;
    try { parsedSrc = new URL(srcRaw); } catch (_) { parsedSrc = null; }
    const srcHost = parsedSrc ? parsedSrc.hostname.toLowerCase() : '';
    if (srcHost === 'github.com' || srcHost === 'www.github.com') {
      const ghRepo = parseGitHubRepoUrl(srcRaw);
      if (!ghRepo) {
        checks.source = { status: 'fail', label: 'GitHub', detail: 'Укажите ссылку на конкретный репозиторий (https://github.com/owner/repo).' };
        blockingErrors.push(checks.source.detail);
      } else {
        try {
          const rr = await fetch(`https://api.github.com/repos/${encodeURIComponent(ghRepo.owner)}/${encodeURIComponent(ghRepo.repo)}`, {
            headers: ghHeaders,
            signal: AbortSignal.timeout(6500)
          });
          if (rr.status === 404) {
            checks.source = { status: 'fail', label: 'GitHub', detail: `Репозиторий ${ghRepo.repoFull} не найден (404).` };
            blockingErrors.push(checks.source.detail);
          } else if (rr.ok) {
            const repo = await rr.json();
            const fullName = String(repo.full_name || ghRepo.repoFull);
            const stars = Number(repo.stargazers_count || 0);
            detected.repoFullName = detected.repoFullName || fullName;
            detected.repoStars = stars;
            const mismatch = ghRel && fullName.toLowerCase() !== ghRel.repoFull.toLowerCase();
            checks.source = mismatch
              ? { status: 'warn', label: 'GitHub', detail: `Репозиторий найден (${fullName} · ★${stars}), но APK загружен из ${ghRel.repoFull}.` }
              : { status: 'ok', label: 'GitHub', detail: `${fullName} найден (★ ${stars}${repo.archived ? ' · архив' : ''})` };
          } else {
            // Rate-limit fallback: HEAD on github.com HTML page still distinguishes 200 vs 404 reliably.
            const hr = await safeFetchNoSsrf(`https://github.com/${encodeURIComponent(ghRepo.owner)}/${encodeURIComponent(ghRepo.repo)}`, {
              method: 'HEAD',
              headers: { 'User-Agent': 'HerStore-Verifier/1.0' },
              signal: AbortSignal.timeout(5000)
            }, { sameHostOnly: new Set(['github.com', 'www.github.com']) });
            if (hr.status === 404) {
              checks.source = { status: 'fail', label: 'GitHub', detail: `Репозиторий ${ghRepo.repoFull} не найден (404).` };
              blockingErrors.push(checks.source.detail);
            } else if (hr.ok) {
              detected.repoFullName = detected.repoFullName || ghRepo.repoFull;
              checks.source = { status: 'ok', label: 'GitHub', detail: `${ghRepo.repoFull} существует (проверено по HTML)` };
            } else {
              checks.source = { status: 'warn', label: 'GitHub', detail: `${ghRepo.repoFull} (формат ОК, HTTP ${hr.status})` };
            }
          }
        } catch (_) {
          checks.source = { status: 'warn', label: 'GitHub', detail: `${ghRepo.repoFull} (таймаут GitHub API)` };
        }
      }
    } else if (srcHost === 't.me' || srcHost === 'telegram.me') {
      const p = parsedSrc.pathname;
      const validTg = /^\/(s\/)?[A-Za-z0-9_]{4,32}\/?$/.test(p) || /^\/(\+[A-Za-z0-9_-]{8,32}|joinchat\/[A-Za-z0-9_-]{8,32})\/?$/.test(p);
      if (!validTg) {
        checks.source = { status: 'fail', label: 'Telegram', detail: 'Укажите конкретный канал/чат Telegram (https://t.me/username).' };
        blockingErrors.push(checks.source.detail);
      } else {
        checks.source = { status: 'ok', label: 'Telegram', detail: `Канал ${p.replace(/^\/s\//, '/').replace(/\/+$/, '')}` };
      }
    } else {
      checks.source = { status: 'ok', label: 'Источник', detail: srcHost || 'HTTPS' };
    }
  }

  return {
    ok: blockingErrors.length === 0,
    blockingErrors,
    checks,
    detected
  };
}

let cachedReleases;
let cachedDirectory;
let cachedReviewMap;
let cachedCommunityMods;

export function clearStoreCaches() {
  cachedReleases = null;
  cachedDirectory = null;
  cachedReviewMap = null;
  cachedCommunityMods = null;
}

const isOfficialAppId = (id) => typeof id === 'string' && catalog.apps.some((a) => a.id === id);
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

export function cleanModUrl(raw, { required = false, fieldName = 'Ссылка', allowedHosts = null } = {}) {
  const value = typeof raw === 'string' ? raw.trim() : '';
  if (!value) {
    if (required) fail(400, 'URL_REQUIRED', `${fieldName}: укажите прямую ссылку HTTPS.`);
    return '';
  }
  if (value.length > 512) fail(400, 'URL_LENGTH', `${fieldName}: ссылка слишком длинная (максимум 512 символов).`);
  let parsed;
  try {
    parsed = new URL(value);
  } catch (_) {
    fail(400, 'URL_INVALID', `${fieldName}: некорректный формат URL.`);
  }
  if (parsed.protocol !== 'https:') {
    fail(400, 'URL_HTTPS', `${fieldName}: разрешены только защищённые ссылки https://.`);
  }
  const host = parsed.hostname.toLowerCase().replace(/\.+$/, '');
  if (
    !host ||
    !host.includes('.') ||
    host === 'localhost' ||
    host.endsWith('.localhost') ||
    host.endsWith('.local') ||
    host.endsWith('.internal') ||
    /^\d+$/.test(host) ||
    /^(0|10|127)\.\d{1,3}\.\d{1,3}\.\d{1,3}$/.test(host) ||
    /^169\.254\.\d{1,3}\.\d{1,3}$/.test(host) ||
    /^172\.(1[6-9]|2\d|3[0-1])\.\d{1,3}\.\d{1,3}$/.test(host) ||
    /^192\.168\.\d{1,3}\.\d{1,3}$/.test(host) ||
    /^100\.(6[4-9]|[7-9]\d|1[0-1]\d|12[0-7])\.\d{1,3}\.\d{1,3}$/.test(host) ||
    /^\d{1,3}(\.\d{1,3}){3}$/.test(host) ||
    host.startsWith('[')
  ) {
    fail(400, 'URL_HOST', `${fieldName}: укажите публичный домен HTTPS.`);
  }
  if (allowedHosts && !allowedHosts.has(host)) {
    fail(400, 'URL_VT', `${fieldName}: разрешены только ссылки на virustotal.com.`);
  }
  return parsed.toString();
}

function slugifyModId(name) {
  const base = String(name || '')
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .slice(0, 26);
  const bytes = new Uint8Array(4);
  crypto.getRandomValues(bytes);
  const rand = Array.from(bytes, (b) => b.toString(36).padStart(2, '0')).join('').slice(0, 6);
  return `mod-${base || 'custom'}-${rand}`;
}

function parseLines(raw, maxItems, maxLen) {
  const list = Array.isArray(raw)
    ? raw
    : typeof raw === 'string'
      ? raw.split(/\r?\n/)
      : [];
  return list
    .map((item) => String(item || '').trim().replace(/^[-*•]\s*/, ''))
    .filter(Boolean)
    .slice(0, maxItems)
    .map((item) => item.slice(0, maxLen));
}

export function normalizeModInput(body, { isEdit = false } = {}) {
  const name = typeof body.name === 'string' ? body.name.trim() : '';
  if (name.length < 2 || name.length > 48) fail(400, 'MOD_NAME', 'Название мода должно быть от 2 до 48 символов.');

  const category = typeof body.category === 'string' ? body.category.trim().toLowerCase() : 'other';
  if (!MOD_CATEGORIES.includes(category)) fail(400, 'MOD_CATEGORY', 'Выберите корректную категорию.');

  const base = typeof body.base === 'string' ? body.base.trim() : '';
  if (base.length < 2 || base.length > 48) fail(400, 'MOD_BASE', 'Укажите, на какой базе сделан мод (2–48 символов).');

  const baseVersion = typeof body.baseVersion === 'string' ? body.baseVersion.trim().slice(0, 32) : '';
  const version = typeof body.version === 'string' ? body.version.trim().replace(/^v/i, '') : '';
  if (!/^[A-Za-z0-9._+-]{1,24}$/.test(version)) {
    fail(400, 'MOD_VERSION', 'Версия: 1–24 символа (цифры, буквы, точки, дефис).');
  }

  const packageName = typeof body.packageName === 'string' ? body.packageName.trim() : '';
  if (packageName && !/^[a-zA-Z][a-zA-Z0-9_]*(\.[a-zA-Z0-9_]+)+$/.test(packageName)) {
    fail(400, 'MOD_PACKAGE', 'Package ID должен выглядеть как com.example.app.');
  }
  if (packageName.length > 80) fail(400, 'MOD_PACKAGE', 'Package ID не должен превышать 80 символов.');

  const minAndroid = (typeof body.minAndroid === 'string' ? body.minAndroid.trim().slice(0, 24) : '') || 'Android 8.0+';
  const sizeMb = (typeof body.sizeMb === 'string' ? body.sizeMb.trim().slice(0, 24) : '') || 'APK';

  const apkUrl = cleanModUrl(body.apkUrl, { required: true, fieldName: 'Ссылка на APK' });
  const sourceUrl = cleanModUrl(body.sourceUrl, { required: false, fieldName: 'Ссылка на исходники / Telegram' });
  const virusTotalUrl = cleanModUrl(body.virusTotalUrl, { required: false, fieldName: 'Ссылка на VirusTotal', allowedHosts: VIRUSTOTAL_HOSTS });
  const icon = cleanModUrl(body.icon, { required: false, fieldName: 'Ссылка на иконку' });

  const shaRaw = typeof body.sha256 === 'string' ? body.sha256.trim() : '';
  if (shaRaw && !/^[a-fA-F0-9]{64}$/.test(shaRaw)) {
    fail(400, 'MOD_SHA256', 'SHA-256 должен содержать ровно 64 hex-символа.');
  }
  const sha256 = shaRaw.toLowerCase();

  const shortDesc = typeof body.shortDesc === 'string' ? body.shortDesc.trim() : '';
  if (shortDesc.length < 10 || shortDesc.length > 320) {
    fail(400, 'MOD_DESC', 'Описание мода должно быть от 10 до 320 символов.');
  }

  let features = [];
  if (Array.isArray(body.features)) {
    features = body.features
      .slice(0, 5)
      .map((f) => {
        if (typeof f === 'string') {
          const text = f.trim().slice(0, 200);
          return text ? { title: 'Особенность', text } : null;
        }
        if (f && typeof f === 'object') {
          const title = String(f.title || 'Особенность').trim().slice(0, 60);
          const text = String(f.text || '').trim().slice(0, 220);
          return text ? { title: title || 'Особенность', text } : null;
        }
        return null;
      })
      .filter(Boolean);
  } else if (typeof body.featuresText === 'string' && body.featuresText.trim()) {
    features = parseLines(body.featuresText, 5, 200).map((line, idx) => ({
      title: `Особенность ${idx + 1}`,
      text: line
    }));
  }
  if (!features.length) {
    features = [{ title: 'Описание сборки', text: shortDesc.slice(0, 220) }];
  }

  const changelogItems = parseLines(body.changelogItems ?? body.changelogText, 8, 180);

  if (!isEdit && body.disclaimerAccepted !== true) {
    fail(400, 'MOD_DISCLAIMER', 'Подтвердите правила публикации сторонних модов.');
  }

  return {
    name,
    category,
    base,
    baseVersion: baseVersion || version,
    version,
    packageName: packageName || 'сторонний.пакет',
    minAndroid,
    sizeMb,
    apkUrl,
    sourceUrl,
    virusTotalUrl,
    icon,
    sha256,
    shortDesc,
    features,
    changelogItems
  };
}

async function allReviewsMap(env) {
  if (cachedReviewMap && cachedReviewMap.expires > Date.now()) return cachedReviewMap.data;
  const raw = (await read(env, 'herstore/reviews')) || {};
  cachedReviewMap = { data: raw, expires: Date.now() + 45000 };
  return raw;
}

async function allCommunityModsMap(env) {
  if (cachedCommunityMods && cachedCommunityMods.expires > Date.now()) return cachedCommunityMods.data;
  let raw = {};
  try {
    raw = (await read(env, 'herstorePrivate/communityMods')) || {};
  } catch (_) {
    return {};
  }
  cachedCommunityMods = { data: raw, expires: Date.now() + 30000 };
  return raw;
}

async function validAnyAppId(env, id) {
  if (typeof id !== 'string') return false;
  if (isOfficialAppId(id)) return true;
  if (!/^mod-[a-z0-9-]{3,60}$/.test(id)) return false;
  const mods = await allCommunityModsMap(env);
  return Boolean(mods[id]);
}

async function directory(env) {
  if (cachedDirectory && cachedDirectory.expires > Date.now()) return cachedDirectory.map;
  const [accounts, badges] = await Promise.all([
    read(env, 'herstore/accounts').catch(() => ({})),
    read(env, 'herstore/badges').catch(() => ({}))
  ]);
  const map = {};
  for (const [, acc] of Object.entries(accounts || {})) {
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
    let reply = null;
    if (r.reply && typeof r.reply === 'object' && r.reply.text) {
      const rHandle = String(r.reply.handle || '').toLowerCase();
      const rProfile = dirMap?.[rHandle];
      reply = {
        handle: rHandle,
        name: String(rProfile?.name || r.reply.name || rHandle || 'Автор').slice(0, 64),
        avatar: rProfile?.avatar || (typeof r.reply.avatar === 'string' ? r.reply.avatar : ''),
        role: rHandle === 'dlz10' ? 'owner' : 'author',
        text: String(r.reply.text).slice(0, 500),
        ts: Number(r.reply.ts || 0)
      };
    }
    items.push({
      key,
      author: String(profile?.name || r.author || handle || 'Пользователь').slice(0, 64),
      handle,
      rating,
      text: String(r.text).slice(0, 600),
      ts: Number(r.ts || 0),
      avatar: profile?.avatar || '',
      verified: Boolean(profile?.verified),
      badges: profile?.badges || [],
      ...(reply ? { reply } : {})
    });
  }
  items.sort((a, b) => (b.ts || 0) - (a.ts || 0));
  const count = items.length;
  const average = count ? Math.round((items.reduce((s, r) => s + r.rating, 0) / count) * 10) / 10 : null;
  return { count, average, reviews: items };
}

export async function canUserReplyToReviews(env, me, appId) {
  if (!me || typeof appId !== 'string') return false;
  if (me.handle === 'dlz10') return true;
  if (!/^mod-[a-z0-9-]{3,60}$/.test(appId)) return false;
  const mods = await allCommunityModsMap(env);
  const mod = mods[appId];
  if (!mod || typeof mod !== 'object') return false;
  return mod.ownerId === me.id || String(mod.authorHandle || '').toLowerCase() === me.handle;
}

export function presentCommunityMod(id, raw, { dirMap = null, reviewStats = null } = {}) {
  if (!raw || typeof raw !== 'object') return null;
  const handle = String(raw.authorHandle || '').toLowerCase();
  const profile = dirMap?.[handle];
  const trust = TRUST_LEVELS.includes(raw.trust) ? raw.trust : 'unverified';
  const official = trust === 'official';
  const publishedAt = raw.publishedAt || new Date(Number(raw.createdAt || Date.now())).toISOString().slice(0, 10);
  const changelog = Array.isArray(raw.changelog) && raw.changelog.length
    ? raw.changelog
    : [{
        tag: `v${raw.version || '1.0'}`,
        date: publishedAt,
        items: Array.isArray(raw.changelogItems) && raw.changelogItems.length
          ? raw.changelogItems
          : ['Публикация мода в HerStore']
      }];

  return {
    id,
    isCommunity: true,
    official,
    trust,
    category: MOD_CATEGORIES.includes(raw.category) ? raw.category : 'other',
    name: String(raw.name || id).slice(0, 48),
    base: String(raw.base || 'Android').slice(0, 48),
    baseVersion: String(raw.baseVersion || raw.version || '').slice(0, 32),
    version: String(raw.version || '1.0').slice(0, 24),
    packageName: String(raw.packageName || 'сторонний.пакет').slice(0, 80),
    minAndroid: String(raw.minAndroid || 'Android 8.0+').slice(0, 24),
    sizeMb: String(raw.sizeMb || 'APK').slice(0, 24),
    publishedAt,
    available: true,
    statusType: trust === 'unverified' ? 'unverified' : 'available',
    statusLabel: trust === 'official'
      ? `v${raw.version} · Официальный`
      : trust === 'community_verified'
        ? `v${raw.version} · Проверен`
        : `v${raw.version} · Не проверен`,
    icon: typeof raw.icon === 'string' ? raw.icon : '',
    apkUrl: String(raw.apkUrl || ''),
    repoUrl: String(raw.sourceUrl || ''),
    sourceUrl: String(raw.sourceUrl || ''),
    virusTotalUrl: String(raw.virusTotalUrl || ''),
    telegramUrl: typeof raw.sourceUrl === 'string' && raw.sourceUrl.startsWith('https://t.me/') ? raw.sourceUrl : '',
    sha256: String(raw.sha256 || ''),
    shortDesc: String(raw.shortDesc || '').slice(0, 320),
    tags: [raw.base, raw.sizeMb, raw.packageName].filter(Boolean).map((x) => String(x).slice(0, 48)),
    features: Array.isArray(raw.features) && raw.features.length ? raw.features : [{ title: 'Описание', text: String(raw.shortDesc || '') }],
    screens: [],
    changelog,
    installSteps: [
      'Проверьте статус доверия мода: неофициальные сборки создаются сторонними авторами.',
      raw.sha256
        ? `Сверьте контрольную сумму SHA-256 перед установкой: ${raw.sha256}.`
        : 'Перед установкой рекомендуется просканировать скачанный APK на VirusTotal.',
      'Установите APK на устройство только если доверяете автору и понимаете риски сторонних сборок.'
    ],
    authorHandle: handle,
    authorName: String(profile?.name || raw.authorName || handle).slice(0, 64),
    authorAvatar: profile?.avatar || '',
    authorVerified: Boolean(profile?.verified || handle === 'dlz10'),
    verification: raw.verification && typeof raw.verification === 'object' ? raw.verification : null,
    checkedBy: String(raw.checkedBy || ''),
    checkedAt: Number(raw.checkedAt || 0),
    safetyNote: String(raw.safetyNote || '').slice(0, 240),
    createdAt: Number(raw.createdAt || 0),
    updatedAt: Number(raw.updatedAt || raw.createdAt || 0),
    rating: reviewStats ? reviewStats.average : null,
    reviewCount: reviewStats ? reviewStats.count : 0
  };
}

async function listCommunityMods(env, reviewsMap = null, dirMap = null) {
  const [modsMap, resolvedReviews, resolvedDir] = await Promise.all([
    allCommunityModsMap(env),
    reviewsMap ? Promise.resolve(reviewsMap) : allReviewsMap(env).catch(() => ({})),
    dirMap ? Promise.resolve(dirMap) : directory(env).catch(() => ({}))
  ]);
  const list = [];
  for (const [id, raw] of Object.entries(modsMap || {})) {
    const stats = summarizeReviews(resolvedReviews[id], null);
    const item = presentCommunityMod(id, raw, { dirMap: resolvedDir, reviewStats: stats });
    if (item) list.push(item);
  }
  const rank = { official: 0, community_verified: 1, unverified: 2 };
  list.sort((a, b) => {
    const ra = rank[a.trust] ?? 9;
    const rb = rank[b.trust] ?? 9;
    if (ra !== rb) return ra - rb;
    return (b.updatedAt || 0) - (a.updatedAt || 0);
  });
  return list;
}

async function releases(env) {
  if (cachedReleases && cachedReleases.expires > Date.now()) return cachedReleases.data;
  const apps = structuredClone(catalog.apps).map((a) => ({
    ...a,
    official: true,
    trust: 'official',
    isCommunity: false,
    authorHandle: 'dlz10',
    authorName: 'dlz10',
    authorVerified: true
  }));
  let reviewsMap = {};
  let dirMap = {};
  const applyVersionManifest = (id, data) => {
    if (!data || typeof data !== 'object') return;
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
  };
  await Promise.all([
    (async () => {
      try {
        const response = await fetch('https://herstore.pages.dev/hermax/version.json', { signal: AbortSignal.timeout(4000) });
        if (response.ok) applyVersionManifest('hermax', await response.json());
      } catch (_) {}
    })(),
    (async () => {
      try {
        const hgVer = await read(env, 'hergram/version');
        if (hgVer) applyVersionManifest('hergram', hgVer);
      } catch (_) {}
    })(),
    (async () => {
      try {
        reviewsMap = await allReviewsMap(env);
        for (const app of apps) {
          const stats = summarizeReviews(reviewsMap[app.id], null);
          app.rating = stats.average;
          app.reviewCount = stats.count;
        }
      } catch (_) {}
    })(),
    (async () => {
      try {
        dirMap = await directory(env);
      } catch (_) {}
    })()
  ]);

  const communityMods = await listCommunityMods(env, reviewsMap, dirMap);
  const data = { apps, communityMods };
  cachedReleases = { data, expires: Date.now() + 30000 };
  return data;
}

export async function onRequest({ request, env }) {
  try {
    const url = new URL(request.url);
    if (request.method === 'GET' && url.searchParams.get('catalog') === '1') {
      const { apps, communityMods } = await releases(env);
      const trustCounts = {
        official: apps.length + communityMods.filter((m) => m.trust === 'official').length,
        communityVerified: communityMods.filter((m) => m.trust === 'community_verified').length,
        unverified: communityMods.filter((m) => m.trust === 'unverified').length
      };
      return json({
        ok: true,
        apps,
        communityMods,
        trustCounts,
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

    if (request.method === 'GET' && (url.searchParams.get('mods') === '1' || url.searchParams.get('community') === '1')) {
      const communityMods = await listCommunityMods(env);
      return json({
        ok: true,
        communityMods,
        trustCounts: {
          official: communityMods.filter((m) => m.trust === 'official').length,
          communityVerified: communityMods.filter((m) => m.trust === 'community_verified').length,
          unverified: communityMods.filter((m) => m.trust === 'unverified').length
        },
        generatedAt: Date.now()
      });
    }

    if (request.method === 'GET' && url.searchParams.has('mod')) {
      const modId = String(url.searchParams.get('mod') || '').trim();
      if (!/^mod-[a-z0-9-]{3,60}$/.test(modId)) fail(400, 'MOD', 'Некорректный идентификатор мода.');
      const [modsMap, reviewsMap, dirMap] = await Promise.all([
        allCommunityModsMap(env),
        allReviewsMap(env).catch(() => ({})),
        directory(env).catch(() => ({}))
      ]);
      const raw = modsMap[modId];
      if (!raw) fail(404, 'MOD_NOT_FOUND', 'Мод не найден.');
      const mod = presentCommunityMod(modId, raw, { dirMap, reviewStats: summarizeReviews(reviewsMap[modId], null) });
      return json({ ok: true, mod });
    }

    if (request.method === 'GET' && url.searchParams.has('reviews')) {
      const appId = url.searchParams.get('reviews');
      if (!(await validAnyAppId(env, appId))) fail(400, 'APP', 'Приложение не найдено.');
      const [reviewsMap, dirMap] = await Promise.all([allReviewsMap(env), directory(env)]);
      const summary = summarizeReviews(reviewsMap[appId], dirMap);
      return json({ ok: true, appId, ...summary });
    }

    if (request.method === 'GET' && url.searchParams.has('profile')) {
      const handle = cleanHandle(url.searchParams.get('profile'));
      const [acc, badgesRaw, reviewsMap, communityMods] = await Promise.all([
        read(env, `herstore/accounts/${handle}`),
        read(env, `herstore/badges/${handle}`).catch(() => ({})),
        allReviewsMap(env).catch(() => ({})),
        listCommunityMods(env).catch(() => [])
      ]);
      if (!acc || acc.handle !== handle) fail(404, 'NO_PROFILE', 'Профиль не найден.');
      const list = badgeList(badgesRaw, handle === 'dlz10');
      const allAppsIndex = new Map([
        ...catalog.apps.map((a) => [a.id, a.name]),
        ...communityMods.map((m) => [m.id, m.name])
      ]);
      const userReviews = [];
      for (const [appId, appName] of allAppsIndex.entries()) {
        for (const r of Object.values(reviewsMap[appId] || {})) {
          if (r && String(r.handle || '').toLowerCase() === handle) {
            userReviews.push({
              appId,
              appName,
              rating: Math.max(1, Math.min(5, Math.round(Number(r.rating) || 5))),
              text: String(r.text || '').slice(0, 600),
              ts: Number(r.ts || 0),
              ...(r.reply && typeof r.reply === 'object' && r.reply.text ? {
                reply: {
                  handle: String(r.reply.handle || '').toLowerCase(),
                  name: String(r.reply.name || r.reply.handle || 'Автор').slice(0, 64),
                  avatar: typeof r.reply.avatar === 'string' ? r.reply.avatar : '',
                  role: String(r.reply.handle || '').toLowerCase() === 'dlz10' ? 'owner' : 'author',
                  text: String(r.reply.text).slice(0, 500),
                  ts: Number(r.reply.ts || 0)
                }
              } : {})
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
        communityMods: communityMods.filter((m) => m.authorHandle === handle),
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

    if (request.method === 'POST') {
      const native = request.headers.get('Authorization')?.startsWith('Bearer HS1.');
      if ((!native && !request.headers.get('Origin')) || !isAllowedOrigin(request, url)) {
        fail(403, 'ORIGIN', 'Запрос с другого сайта запрещён.');
      }
      if (!request.headers.get('Content-Type')?.startsWith('application/json')) fail(415, 'JSON', 'Ожидается JSON.');
      const raw = await request.text();
      if (raw.length > 200000) fail(413, 'SIZE', 'Слишком большой запрос.');
      let body;
      try { body = JSON.parse(raw); } catch (_) { fail(400, 'JSON', 'Некорректный JSON.'); }
      if (!body || typeof body !== 'object' || Array.isArray(body)) fail(400, 'JSON', 'Некорректный запрос.');

      if (body.action === 'googleSession') {
        const authHdr = request.headers.get('Authorization') || '';
        if (!authHdr.startsWith('Bearer ')) fail(401, 'LOGIN', 'Войдите в аккаунт заново.');
        const verified = await verifyGoogleToken(authHdr.slice(7));
        const mapped = await read(env, `herstore/uidMap/${encodeURIComponent(verified.localId)}`);
        return json({ ok: true, uid: verified.localId, mapped: mapped || null });
      }

      if (body.action === 'claimGoogleProfile') {
        const authHdr = request.headers.get('Authorization') || '';
        if (!authHdr.startsWith('Bearer ')) fail(401, 'LOGIN', 'Войдите в аккаунт заново.');
        const verified = await verifyGoogleToken(authHdr.slice(7));
        const handle = cleanHandle(typeof body.handle === 'string' ? body.handle.trim().toLowerCase().replace(/^@+/, '') : '');
        if (!/^[a-z0-9_]{3,24}$/.test(handle)) fail(400, 'HANDLE', 'Юзернейм: 3–24 символа (латиница, цифры, _).');
        const name = (typeof body.name === 'string' ? body.name.trim() : '').slice(0, 40) || handle;
        const uidKey = encodeURIComponent(verified.localId);
        const existingMap = await read(env, `herstore/uidMap/${uidKey}`);
        if (existingMap && existingMap.handle) {
          const existingAcc = await read(env, `herstore/accounts/${existingMap.handle}`);
          return json({ ok: true, handle: existingMap.handle, account: existingAcc || existingMap });
        }
        const accPath = `herstore/accounts/${handle}`;
        const accCheck = await database(env, accPath, { headers: { 'X-Firebase-ETag': 'true' } });
        const accExisting = await accCheck.json();
        if (accExisting) fail(409, 'HANDLE_TAKEN', 'Этот юзернейм уже занят!');
        const candidate = {
          uid: verified.localId,
          handle,
          name,
          avatar: typeof verified.photoUrl === 'string' ? verified.photoUrl : '',
          createdAt: Date.now()
        };
        const saved = await write(env, accPath, candidate, { 'If-Match': accCheck.headers.get('ETag') });
        if (saved.status === 412) fail(409, 'HANDLE_TAKEN', 'Этот юзернейм уже занят!');
        await write(env, `herstore/uidMap/${uidKey}`, { handle, name });
        cachedDirectory = null;
        return json({ ok: true, handle, account: candidate });
      }

      const me = await authenticate(env, request);
      const path = `herstorePrivate/preferences/${me.id}`;
      let preferences = (await read(env, path)) || { messagePolicy: 'everyone', subscriptions: [] };

      if (body.action === 'verifyMod') {
        const apkUrl = cleanModUrl(body.apkUrl, { required: true, fieldName: 'Ссылка на APK' });
        const sourceUrl = cleanModUrl(body.sourceUrl, { required: false, fieldName: 'Ссылка на исходники / Telegram' });
        const virusTotalUrl = cleanModUrl(body.virusTotalUrl, { required: false, fieldName: 'Ссылка на VirusTotal', allowedHosts: VIRUSTOTAL_HOSTS });
        const shaRaw = typeof body.sha256 === 'string' ? body.sha256.trim() : '';
        if (shaRaw && !/^[a-fA-F0-9]{64}$/.test(shaRaw)) {
          fail(400, 'MOD_SHA256', 'SHA-256 должен содержать ровно 64 hex-символа.');
        }
        const now = Date.now();
        if (me.handle !== 'dlz10') {
          const vLim = await read(env, `herstorePrivate/verifyLimits/${me.id}`).catch(() => null);
          if (vLim && now - Number(vLim.lastAt || 0) < 2500) {
            fail(429, 'TOO_FAST', 'Подождите пару секунд перед повторной проверкой.');
          }
          await write(env, `herstorePrivate/verifyLimits/${me.id}`, { lastAt: now });
        }
        const report = await verifyCommunityMod(
          { apkUrl, virusTotalUrl, sourceUrl, sha256: shaRaw.toLowerCase() },
          { env, isAdmin: me.handle === 'dlz10' }
        );
        return json({ ok: true, report });
      }

      if (body.action === 'submitMod') {
        const input = normalizeModInput(body, { isEdit: false });
        const report = await verifyCommunityMod(
          { apkUrl: input.apkUrl, virusTotalUrl: input.virusTotalUrl, sourceUrl: input.sourceUrl, sha256: input.sha256 },
          { env, isAdmin: me.handle === 'dlz10' }
        );
        if (!report.ok) {
          fail(400, 'MOD_VERIFY_FAILED', report.blockingErrors[0] || 'Ссылки не прошли автоматическую проверку.');
        }
        if (!input.sha256 && report.detected.sha256) input.sha256 = report.detected.sha256;
        if ((!input.sizeMb || input.sizeMb === 'APK') && report.detected.sizeMb) input.sizeMb = report.detected.sizeMb;
        const now = Date.now();
        const existingMods = (await read(env, 'herstorePrivate/communityMods')) || {};
        if (me.handle !== 'dlz10') {
          const limit = await read(env, `herstorePrivate/modLimits/${me.id}`).catch(() => null);
          if (limit && now - Number(limit.lastSubmitAt || 0) < 30000) {
            fail(429, 'TOO_FAST', 'Подождите 30 секунд перед публикацией следующего мода.');
          }
          const mineCount = Object.values(existingMods).filter((m) => m && m.ownerId === me.id).length;
          if (mineCount >= 15) {
            fail(400, 'MOD_LIMIT', 'Достигнут лимит в 15 опубликованных модов для одного аккаунта.');
          }
        }

        let modId = slugifyModId(input.name);
        while (existingMods[modId] || isOfficialAppId(modId)) {
          modId = slugifyModId(input.name);
        }

        const requestedTrust = typeof body.trust === 'string' ? body.trust : '';
        // Only @dlz10 may assign non-unverified trust at creation time.
        const trust = me.handle === 'dlz10' && TRUST_LEVELS.includes(requestedTrust)
          ? requestedTrust
          : 'unverified';
        const publishedAt = new Date(now).toISOString().slice(0, 10);
        const modRecord = {
          ownerId: me.id,
          authorHandle: me.handle,
          authorName: me.name,
          trust,
          checkedBy: trust === 'unverified' ? '' : me.handle,
          checkedAt: trust === 'unverified' ? 0 : now,
          safetyNote: me.handle === 'dlz10' && typeof body.safetyNote === 'string' ? body.safetyNote.trim().slice(0, 240) : '',
          name: input.name,
          category: input.category,
          base: input.base,
          baseVersion: input.baseVersion,
          version: input.version,
          packageName: input.packageName,
          minAndroid: input.minAndroid,
          sizeMb: input.sizeMb,
          apkUrl: input.apkUrl,
          sourceUrl: input.sourceUrl,
          virusTotalUrl: input.virusTotalUrl,
          icon: input.icon,
          sha256: input.sha256,
          verification: {
            apk: report.checks.apk,
            sha256: report.checks.sha256,
            virustotal: report.checks.virustotal,
            source: report.checks.source,
            repoFullName: report.detected.repoFullName || '',
            repoStars: report.detected.repoStars || 0,
            releaseTag: report.detected.releaseTag || '',
            vtMalicious: report.detected.vtMalicious,
            vtTotal: report.detected.vtTotal,
            isZip: Boolean(report.detected.isZip),
            checkedAt: report.detected.checkedAt
          },
          shortDesc: input.shortDesc,
          features: input.features,
          changelog: [{
            tag: `v${input.version}`,
            date: publishedAt,
            items: input.changelogItems.length ? input.changelogItems : ['Первая публикация мода в HerStore']
          }],
          publishedAt,
          createdAt: now,
          updatedAt: now
        };

        await Promise.all([
          write(env, `herstorePrivate/communityMods/${modId}`, modRecord),
          write(env, `herstorePrivate/modLimits/${me.id}`, { lastSubmitAt: now })
        ]);
        cachedCommunityMods = null;
        cachedReleases = null;
        const dirMap = await directory(env).catch(() => ({}));
        return json({ ok: true, mod: presentCommunityMod(modId, modRecord, { dirMap }) }, 201);
      }

      if (body.action === 'editMod') {
        const modId = String(body.modId || '').trim();
        if (!/^mod-[a-z0-9-]{3,60}$/.test(modId)) fail(400, 'MOD', 'Мод не найден.');
        const existing = await read(env, `herstorePrivate/communityMods/${modId}`);
        if (!existing || typeof existing !== 'object') fail(404, 'MOD_NOT_FOUND', 'Мод не найден.');
        if (existing.ownerId !== me.id && me.handle !== 'dlz10') {
          fail(403, 'FORBIDDEN', 'Редактировать мод может только его автор или @dlz10.');
        }

        const input = normalizeModInput(body, { isEdit: true });
        const now = Date.now();
        const publishedAt = new Date(now).toISOString().slice(0, 10);
        const binaryChanged =
          input.apkUrl !== String(existing.apkUrl || '') ||
          input.sha256 !== String(existing.sha256 || '') ||
          input.version !== String(existing.version || '') ||
          input.packageName !== String(existing.packageName || '') ||
          input.virusTotalUrl !== String(existing.virusTotalUrl || '');

        let nextVerification = existing.verification || null;
        if (binaryChanged || input.sourceUrl !== String(existing.sourceUrl || '')) {
          const report = await verifyCommunityMod(
            { apkUrl: input.apkUrl, virusTotalUrl: input.virusTotalUrl, sourceUrl: input.sourceUrl, sha256: input.sha256 },
            { env, isAdmin: me.handle === 'dlz10' }
          );
          if (!report.ok) {
            fail(400, 'MOD_VERIFY_FAILED', report.blockingErrors[0] || 'Обновлённые ссылки не прошли проверку.');
          }
          if (!input.sha256 && report.detected.sha256) input.sha256 = report.detected.sha256;
          if ((!input.sizeMb || input.sizeMb === 'APK') && report.detected.sizeMb) input.sizeMb = report.detected.sizeMb;
          nextVerification = {
            apk: report.checks.apk,
            sha256: report.checks.sha256,
            virustotal: report.checks.virustotal,
            source: report.checks.source,
            repoFullName: report.detected.repoFullName || '',
            repoStars: report.detected.repoStars || 0,
            releaseTag: report.detected.releaseTag || '',
            vtMalicious: report.detected.vtMalicious,
            vtTotal: report.detected.vtTotal,
            isZip: Boolean(report.detected.isZip),
            checkedAt: report.detected.checkedAt
          };
        }

        let trust = TRUST_LEVELS.includes(existing.trust) ? existing.trust : 'unverified';
        let checkedBy = String(existing.checkedBy || '');
        let checkedAt = Number(existing.checkedAt || 0);
        let safetyNote = String(existing.safetyNote || '');

        if (me.handle === 'dlz10' && typeof body.trust === 'string' && TRUST_LEVELS.includes(body.trust)) {
          trust = body.trust;
          checkedBy = trust === 'unverified' ? '' : me.handle;
          checkedAt = trust === 'unverified' ? 0 : now;
          if (body.safetyNote !== undefined) safetyNote = String(body.safetyNote || '').trim().slice(0, 240);
        } else if (me.handle !== 'dlz10' && binaryChanged) {
          // Reset verification immediately if a third-party author swaps APK/SHA256/version.
          trust = 'unverified';
          checkedBy = '';
          checkedAt = 0;
          safetyNote = '';
        }

        const prevChangelog = Array.isArray(existing.changelog) ? existing.changelog : [];
        const versionTag = `v${input.version}`;
        const nextChangelog = (input.version !== existing.version || input.changelogItems.length)
          ? [
              {
                tag: versionTag,
                date: publishedAt,
                items: input.changelogItems.length ? input.changelogItems : [`Обновление сборки до v${input.version}`]
              },
              ...prevChangelog.filter((c) => c && c.tag !== versionTag)
            ].slice(0, 12)
          : prevChangelog;

        const updatedRecord = {
          ...existing,
          trust,
          checkedBy,
          checkedAt,
          safetyNote,
          name: input.name,
          category: input.category,
          base: input.base,
          baseVersion: input.baseVersion,
          version: input.version,
          packageName: input.packageName,
          minAndroid: input.minAndroid,
          sizeMb: input.sizeMb,
          apkUrl: input.apkUrl,
          sourceUrl: input.sourceUrl,
          virusTotalUrl: input.virusTotalUrl,
          icon: input.icon,
          sha256: input.sha256,
          verification: nextVerification,
          shortDesc: input.shortDesc,
          features: input.features,
          changelog: nextChangelog,
          publishedAt: binaryChanged ? publishedAt : (existing.publishedAt || publishedAt),
          updatedAt: now
        };

        await write(env, `herstorePrivate/communityMods/${modId}`, updatedRecord);
        cachedCommunityMods = null;
        cachedReleases = null;
        const [reviewsMap, dirMap] = await Promise.all([
          allReviewsMap(env).catch(() => ({})),
          directory(env).catch(() => ({}))
        ]);
        return json({ ok: true, mod: presentCommunityMod(modId, updatedRecord, { dirMap, reviewStats: summarizeReviews(reviewsMap[modId], null) }) });
      }

      if (body.action === 'moderateMod') {
        if (me.handle !== 'dlz10') fail(403, 'FORBIDDEN', 'Только @dlz10 может менять статус проверки модов.');
        const modId = String(body.modId || '').trim();
        if (!/^mod-[a-z0-9-]{3,60}$/.test(modId)) fail(400, 'MOD', 'Мод не найден.');
        const existing = await read(env, `herstorePrivate/communityMods/${modId}`);
        if (!existing || typeof existing !== 'object') fail(404, 'MOD_NOT_FOUND', 'Мод не найден.');
        const trust = typeof body.trust === 'string' ? body.trust : '';
        if (!TRUST_LEVELS.includes(trust)) fail(400, 'MOD_TRUST', 'Некорректный статус доверия.');
        const now = Date.now();
        const safetyNote = body.safetyNote !== undefined
          ? String(body.safetyNote || '').trim().slice(0, 240)
          : String(existing.safetyNote || '');
        const updatedRecord = {
          ...existing,
          trust,
          checkedBy: trust === 'unverified' ? '' : me.handle,
          checkedAt: trust === 'unverified' ? 0 : now,
          safetyNote: trust === 'unverified' && body.safetyNote === undefined ? '' : safetyNote,
          updatedAt: now
        };
        await write(env, `herstorePrivate/communityMods/${modId}`, updatedRecord);
        cachedCommunityMods = null;
        cachedReleases = null;
        const [reviewsMap, dirMap] = await Promise.all([
          allReviewsMap(env).catch(() => ({})),
          directory(env).catch(() => ({}))
        ]);
        return json({ ok: true, mod: presentCommunityMod(modId, updatedRecord, { dirMap, reviewStats: summarizeReviews(reviewsMap[modId], null) }) });
      }

      if (body.action === 'deleteMod') {
        const modId = String(body.modId || '').trim();
        if (!/^mod-[a-z0-9-]{3,60}$/.test(modId)) fail(400, 'MOD', 'Мод не найден.');
        const existing = await read(env, `herstorePrivate/communityMods/${modId}`);
        if (!existing || typeof existing !== 'object') fail(404, 'MOD_NOT_FOUND', 'Мод не найден.');
        if (existing.ownerId !== me.id && me.handle !== 'dlz10') {
          fail(403, 'FORBIDDEN', 'Удалить мод может только автор или @dlz10.');
        }
        await database(env, `herstorePrivate/communityMods/${modId}`, { method: 'DELETE' });
        await database(env, `herstore/reviews/${modId}`, { method: 'DELETE' }).catch(() => {});
        cachedCommunityMods = null;
        cachedReleases = null;
        cachedReviewMap = null;
        return json({ ok: true, modId });
      }

      if (body.action === 'review') {
        const appId = body.appId;
        if (!(await validAnyAppId(env, appId))) fail(400, 'APP', 'Приложение не найдено.');
        const rating = Number(body.rating);
        if (!Number.isInteger(rating) || rating < 1 || rating > 5) fail(400, 'RATING', 'Поставьте оценку от 1 до 5.');
        const text = typeof body.text === 'string' ? body.text.trim() : '';
        if (text.length < 2 || text.length > 600) fail(400, 'REVIEW', 'Напишите отзыв от 2 до 600 символов.');
        const existingRev = await read(env, `herstore/reviews/${appId}/${me.id}`).catch(() => null);
        const reviewPayload = {
          author: me.name,
          handle: me.handle,
          rating,
          text,
          ts: Date.now(),
          ...(existingRev?.reply ? { reply: existingRev.reply } : {})
        };
        await write(env, `herstore/reviews/${appId}/${me.id}`, reviewPayload);
        cachedReviewMap = null;
        cachedReleases = null;
        const [reviewsMap, dirMap] = await Promise.all([allReviewsMap(env), directory(env)]);
        return json({ ok: true, appId, reviewKey: me.id, review: reviewPayload, ...summarizeReviews(reviewsMap[appId], dirMap) });
      }

      if (body.action === 'replyReview') {
        const appId = body.appId;
        if (!(await validAnyAppId(env, appId))) fail(400, 'APP', 'Приложение не найдено.');
        const reviewKey = typeof body.reviewKey === 'string' ? body.reviewKey.trim() : '';
        if (!/^[A-Za-z0-9_-]{3,128}$/.test(reviewKey)) fail(400, 'REVIEW', 'Отзыв не найден.');
        if (!(await canUserReplyToReviews(env, me, appId))) {
          fail(403, 'FORBIDDEN', 'Отвечать на отзывы может только автор этого мода или @dlz10.');
        }
        const text = typeof body.text === 'string' ? body.text.trim() : '';
        if (text.length < 2 || text.length > 500) fail(400, 'REPLY', 'Ответ должен быть от 2 до 500 символов.');
        const review = await read(env, `herstore/reviews/${appId}/${reviewKey}`);
        if (!review || !review.text) fail(404, 'REVIEW_NOT_FOUND', 'Отзыв не найден.');
        const replyObj = {
          handle: me.handle,
          name: String(me.name || me.handle).slice(0, 64),
          avatar: typeof me.avatar === 'string' ? me.avatar : '',
          role: me.handle === 'dlz10' ? 'owner' : 'author',
          text,
          ts: Date.now()
        };
        await write(env, `herstore/reviews/${appId}/${reviewKey}/reply`, replyObj);
        cachedReviewMap = null;
        cachedReleases = null;
        const [reviewsMap, dirMap] = await Promise.all([allReviewsMap(env), directory(env)]);
        return json({ ok: true, appId, reviewKey, reply: replyObj, ...summarizeReviews(reviewsMap[appId], dirMap) });
      }

      if (body.action === 'deleteReviewReply') {
        const appId = body.appId;
        if (!(await validAnyAppId(env, appId))) fail(400, 'APP', 'Приложение не найдено.');
        const reviewKey = typeof body.reviewKey === 'string' ? body.reviewKey.trim() : '';
        if (!/^[A-Za-z0-9_-]{3,128}$/.test(reviewKey)) fail(400, 'REVIEW', 'Отзыв не найден.');
        const review = await read(env, `herstore/reviews/${appId}/${reviewKey}`);
        if (!review || !review.reply) fail(404, 'REPLY_NOT_FOUND', 'Ответ не найден.');
        const canDel = me.handle === 'dlz10' || String(review.reply.handle || '').toLowerCase() === me.handle || await canUserReplyToReviews(env, me, appId);
        if (!canDel) fail(403, 'FORBIDDEN', 'Удалить ответ может только автор мода или @dlz10.');
        await database(env, `herstore/reviews/${appId}/${reviewKey}/reply`, { method: 'DELETE' });
        cachedReviewMap = null;
        cachedReleases = null;
        return json({ ok: true, appId, reviewKey });
      }

      if (body.action === 'deleteReview') {
        const appId = body.appId;
        if (!(await validAnyAppId(env, appId))) fail(400, 'APP', 'Приложение не найдено.');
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
        cachedReleases = null;
        const acc = await read(env, `herstore/accounts/${me.handle}`);
        return json({ ok: true, user: publicUser(acc || { ...me, ...patch }) });
      }

      if (raw.length > 4000) fail(413, 'SIZE', 'Слишком большой запрос.');
      if (body.messagePolicy !== undefined && !['everyone', 'initiated', 'none'].includes(body.messagePolicy)) {
        fail(400, 'PRIVACY', 'Некорректная настройка.');
      }
      if (body.subscriptions !== undefined && (!Array.isArray(body.subscriptions) || body.subscriptions.length > 12 || body.subscriptions.some((id) => !isOfficialAppId(id)))) {
        fail(400, 'SUBSCRIPTIONS', 'Некорректная подписка.');
      }
      preferences = {
        messagePolicy: body.messagePolicy ?? preferences.messagePolicy ?? 'everyone',
        subscriptions: [...new Set(body.subscriptions ?? preferences.subscriptions ?? [])]
      };
      await write(env, path, preferences);
      return json({ ok: true, user: publicUser(me), preferences });
    }

    const me = await authenticate(env, request);
    const path = `herstorePrivate/preferences/${me.id}`;
    const preferences = (await read(env, path)) || { messagePolicy: 'everyone', subscriptions: [] };
    return json({ ok: true, user: publicUser(me), preferences });
  } catch (error) {
    return json(
      { ok: false, code: error instanceof ApiError ? error.code : 'INTERNAL', error: error instanceof ApiError ? error.message : 'Настройки недоступны.' },
      error instanceof ApiError ? error.status : 500
    );
  }
}
