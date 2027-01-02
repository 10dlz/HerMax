(() => {
  'use strict';

  const API = 'https://api.herstore.fun/api/economy';
  const ASSET_V = '15';
  const STORE_KEY = 'hm_market_session_v1';
  const CACHE_KEY = 'maxment_cache_v3';
  const THEME_KEY = 'maxment_theme';
  const WATCH_KEY = 'maxment_watch_v1';

  const RARITY_RU = {
    mythic: 'Мифический',
    legendary: 'Легендарный',
    epic: 'Эпический',
    rare: 'Редкий',
    common: 'Обычный',
  };
  const RARITY_RANK = { mythic: 5, legendary: 4, epic: 3, rare: 2, common: 1 };
  const RARITY_COLOR = {
    mythic: '#ec4899',
    legendary: '#f5b700',
    epic: '#818cf8',
    rare: '#38bdf8',
    common: '#94a3b8',
  };
  const QUICK_UN = ['max', 'vip', 'pro', 'top', 'cat', 'star', 'neon', 'king'];
  const EXPLORE_POOL = {
    3: ['zen', 'neo', 'lux', 'pro', 'vip', 'max', 'ace', 'fox', 'ray', 'sky'],
    4: ['vibe', 'aura', 'nova', 'apex', 'flux', 'byte', 'zero', 'echo', 'mint', 'core', 'void', 'wolf', 'lynx', 'kora'],
    5: ['spark', 'prism', 'orbit', 'frost', 'pulse', 'nexus', 'cloud', 'swift', 'ember', 'drift'],
    6: ['velvet', 'chrome', 'vector', 'quartz', 'zenith', 'cipher', 'cobalt', 'aurora'],
  };

  const SVG = {
    star: '<svg viewBox="0 0 24 24" width="13" height="13" aria-hidden="true"><path fill="#2998f2" d="M12 2.4l2.9 6 6.6.9-4.8 4.6 1.2 6.6L12 17.4l-5.9 3.1 1.2-6.6-4.8-4.6 6.6-.9z"/></svg>',
    starLg: '<svg viewBox="0 0 24 24" width="52" height="52" aria-hidden="true"><circle cx="5" cy="6" r="1.1" fill="#2998f2" opacity=".7"/><circle cx="19.5" cy="5.5" r="1.2" fill="#2998f2" opacity=".6"/><circle cx="20.5" cy="14.5" r="1" fill="#2998f2" opacity=".5"/><circle cx="4" cy="16" r="1" fill="#2998f2" opacity=".45"/><path fill="#2998f2" d="M12 3.2l2.6 5.5 6 .8-4.4 4.2 1.1 6L12 16.9l-5.3 2.8 1.1-6-4.4-4.2 6-.8z"/></svg>',
    boltLg: '<svg viewBox="0 0 24 24" width="52" height="52" aria-hidden="true"><circle cx="5.5" cy="6.5" r="1.1" fill="#2998f2" opacity=".7"/><circle cx="18.5" cy="6" r="1.2" fill="#2998f2" opacity=".6"/><circle cx="19.5" cy="15.5" r="1" fill="#2998f2" opacity=".5"/><path fill="#2998f2" d="M13.5 3L6.2 13h5.1l-.8 8 7.3-10h-5.1z"/></svg>',
    chev: '<svg viewBox="0 0 24 24" width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg>',
    chevDown: '<svg viewBox="0 0 24 24" width="13" height="13" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M6 9l6 6 6-6"/></svg>',
    coin: '<svg viewBox="0 0 24 24" width="13" height="13" aria-hidden="true"><circle cx="12" cy="12" r="9.5" fill="#f5b700" stroke="#9e5d00" stroke-width="1.8"/><path d="M9.2 8v8M14.8 8v8M9.2 12h5.6" stroke="#5b3300" stroke-width="2.1" stroke-linecap="round"/></svg>',
    search: '<svg viewBox="0 0 24 24" width="15" height="15" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="11" cy="11" r="7"/><path d="M20 20l-3.5-3.5"/></svg>',
    pin: '<svg viewBox="0 0 24 24" width="11" height="11" fill="currentColor"><path d="M16 3l5 5-2 2-3-1-4 4 1 5-2 2-4-4-5 5-1-1 5-5-4-4 2-2 5 1 4-4-1-3z"/></svg>',
    anon: '<svg viewBox="0 0 24 24" width="12" height="12" fill="currentColor"><path d="M12 4c-2.8 0-4.5 1.8-5.2 4H4v2h16V8h-2.8C16.5 5.8 14.8 4 12 4zM7.5 13a2.5 2.5 0 1 0 0 5 2.5 2.5 0 0 0 0-5zm9 0a2.5 2.5 0 1 0 0 5 2.5 2.5 0 0 0 0-5z"/></svg>',
    tag: '<svg viewBox="0 0 24 24" width="11" height="11" fill="currentColor"><path d="M20.6 11.4l-8-8A2 2 0 0 0 11.2 3H5a2 2 0 0 0-2 2v6.2a2 2 0 0 0 .6 1.4l8 8a2 2 0 0 0 2.8 0l6.2-6.2a2 2 0 0 0 0-2.8zM7.5 9A1.5 1.5 0 1 1 9 7.5 1.5 1.5 0 0 1 7.5 9z"/></svg>',
    x: '<svg viewBox="0 0 24 24" width="14" height="14" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><path d="M18 6L6 18M6 6l12 12"/></svg>',
    grid: '<svg viewBox="0 0 24 24" width="14" height="14" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="7" rx="1.5"/><rect x="14" y="3" width="7" height="7" rx="1.5"/><rect x="3" y="14" width="7" height="7" rx="1.5"/><rect x="14" y="14" width="7" height="7" rx="1.5"/></svg>',
    list: '<svg viewBox="0 0 24 24" width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M8 6h13M8 12h13M8 18h13M3 6h.01M3 12h.01M3 18h.01"/></svg>',
    check: '<svg viewBox="0 0 24 24" width="11" height="11" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12l5 5L20 7"/></svg>',
    share: '<svg viewBox="0 0 24 24" width="13" height="13" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M10 13a5 5 0 0 0 7.54.54l3-3a5 5 0 0 0-7.07-7.07l-1.72 1.71"/><path d="M14 11a5 5 0 0 0-7.54-.54l-3 3a5 5 0 0 0 7.07 7.07l1.71-1.71"/></svg>',
    sun: '<svg viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="4"/><path d="M12 2v2M12 20v2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M2 12h2M20 12h2M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4"/></svg>',
    moon: '<svg viewBox="0 0 24 24" width="15" height="15" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 12.8A9 9 0 1 1 11.2 3 7 7 0 0 0 21 12.8z"/></svg>',
    bookmark: '<svg viewBox="0 0 24 24" width="13" height="13" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 21l-7-5-7 5V5a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2z"/></svg>',
    bookmarkFill: '<svg viewBox="0 0 24 24" width="13" height="13" fill="currentColor"><path d="M19 21l-7-5-7 5V5a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2z"/></svg>',
    spark: '<svg viewBox="0 0 24 24" width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 3l2.2 6.2L20 11.5l-5.8 2.3L12 20l-2.2-6.2L4 11.5l5.8-2.3z"/></svg>',
    send: '<svg viewBox="0 0 24 24" width="13" height="13" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 2L11 13"/><path d="M22 2l-7 20-4-9-9-4 20-7z"/></svg>',
    filter: '<svg viewBox="0 0 24 24" width="13" height="13" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 6h18M6 12h12M10 18h4"/></svg>',
    edit: '<svg viewBox="0 0 24 24" width="13" height="13" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.12 2.12 0 1 1 3 3L7 19l-4 1 1-4 12.5-12.5z"/></svg>',
  };

  const cached = (() => { try { return JSON.parse(localStorage.getItem(CACHE_KEY) || 'null') || {}; } catch (_) { return {}; } })();
  const savedWatch = (() => {
    try {
      const arr = JSON.parse(localStorage.getItem(WATCH_KEY) || '[]');
      return new Set(Array.isArray(arr) ? arr : []);
    } catch (_) { return new Set(); }
  })();

  const state = {
    tab: 'market',
    theme: document.documentElement.getAttribute('data-theme') === 'light' ? 'light' : 'dark',
    session: (() => { try { const o = JSON.parse(localStorage.getItem(STORE_KEY) || 'null'); return o?.sessionToken && o?.uid ? o : null; } catch (_) { return null; } })(),
    wallet: null,
    catalog: Array.isArray(cached.catalog) ? cached.catalog : [],
    upgradeConfig: cached.upgradeConfig || null,
    activity: [],
    stats: cached.stats || null,
    rate: cached.rate || null,
    economyNotice: cached.economyNotice || null,
    starsPackages: cached.starsPackages || [25, 50, 100, 250, 500, 1000],
    botUsername: cached.botUsername || 'hermoderbot',
    market: Array.isArray(cached.market) ? cached.market : [],
    marketFeePct: Number(cached.marketFeePct || 8),
    lastSyncAt: 0,
    watch: savedWatch,
    // Sidebar accordion collapse map
    collapsed: { model: true, pattern: true, storeBd: false },
    mobFiltersMarket: false,
    mobFiltersStore: false,
    // Market (P2P user listings — default landing tab)
    p2pQuery: '',
    p2pKind: 'all',
    p2pCur: 'all',
    p2pBd: 'all',
    p2pModel: 'all',
    p2pPattern: 'all',
    p2pMin: '',
    p2pMax: '',
    p2pSort: 'new',
    p2pView: 'grid',
    actFilter: 'all',
    // Official Paid Limited Drops Store (strictly non-cat Stars NFTs)
    collFilter: 'all',
    collQuery: '',
    giftQuery: '',
    rarityFilter: 'all',
    storePreviewBd: 'none',
    giftSort: 'price_desc',
    giftView: 'grid',
    // Usernames
    unQuery: '',
    unCheck: null,
    unLoading: false,
    unPreviewLight: false,
    unLenFilter: 'all',
    unExplore: [],
    unExploring: false,
    // Stars
    starsCalc: 100,
    // Profile
    profileUid: '',
    profileData: null,
    profileSubTab: 'gifts',
    profileColl: 'all',
    profileQuery: '',
    profileSort: 'rare',
    txFilter: 'all',
    // Deep links pending initial data load
    pendingLot: '',
    pendingDrop: '',
  };

  let cdTimer = null;
  let unDebounce = null;

  const $ = (s, r = document) => r.querySelector(s);
  const esc = (s) => String(s ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
  const fmt = (n) => String(Math.round(Number(n) || 0)).replace(/\B(?=(\d{3})+(?!\d))/g, ' ');
  const rgba = (hex, a) => {
    const h = String(hex || '#2481cc').replace('#', '');
    const n = h.length === 6 ? parseInt(h, 16) : 0x2481cc;
    return `rgba(${(n >> 16) & 255}, ${(n >> 8) & 255}, ${n & 255}, ${a})`;
  };
  function withAssetV(url) {
    const u = String(url || '');
    if (!u || !u.includes('/files/gifts/')) return u;
    return u.includes('?') ? u : `${u}?v=${ASSET_V}`;
  }
  function giftImg(g) {
    if (!g) return '';
    return withAssetV(g.imgUrl || (g.giftId ? `https://api.herstore.fun/files/gifts/${g.giftId}.png` : ''));
  }
  function relTime(ts) {
    const t = Number(ts || 0);
    if (!t) return '';
    const diff = Math.max(0, Math.floor((Date.now() - t) / 1000));
    if (diff < 45) return 'только что';
    if (diff < 3600) return `${Math.floor(diff / 60)} мин назад`;
    if (diff < 86400) return `${Math.floor(diff / 3600)} ч назад`;
    const d = new Date(t);
    const months = ['янв', 'фев', 'мар', 'апр', 'мая', 'июн', 'июл', 'авг', 'сен', 'окт', 'ноя', 'дек'];
    return `${d.getDate()} ${months[d.getMonth()]}`;
  }
  function fmtCountdown(ms) {
    const s = Math.max(0, Math.ceil(ms / 1000));
    const m = Math.floor(s / 60);
    const r = s % 60;
    return `${String(m).padStart(2, '0')}:${String(r).padStart(2, '0')}`;
  }
  function nftPriceByLen(name) {
    const len = String(name || '').length;
    if (len <= 3) return 500;
    if (len === 4) return 200;
    if (len === 5) return 100;
    return 50;
  }

  function saveCache() {
    try {
      localStorage.setItem(CACHE_KEY, JSON.stringify({
        catalog: state.catalog, market: state.market, upgradeConfig: state.upgradeConfig,
        starsPackages: state.starsPackages, botUsername: state.botUsername,
        stats: state.stats, marketFeePct: state.marketFeePct,
      }));
    } catch (_) {}
  }
  function saveWatch() {
    try { localStorage.setItem(WATCH_KEY, JSON.stringify([...state.watch].slice(-120))); } catch (_) {}
  }
  function toggleWatch(key) {
    if (!key) return;
    if (state.watch.has(key)) {
      state.watch.delete(key);
      toast('Убрано из избранного', '');
    } else {
      state.watch.add(key);
      toast('Добавлено в избранное', 'ok');
    }
    saveWatch();
    renderActive();
  }
  function saveSession(o) {
    state.session = o;
    try { o ? localStorage.setItem(STORE_KEY, JSON.stringify(o)) : localStorage.removeItem(STORE_KEY); } catch (_) {}
  }
  function toast(msg, kind = '') {
    const root = $('#toastRoot');
    if (!root) return;
    const el = document.createElement('div');
    el.className = 'toast ' + kind;
    el.textContent = msg;
    root.appendChild(el);
    setTimeout(() => { el.style.opacity = '0'; el.style.transition = 'opacity .18s'; setTimeout(() => el.remove(), 200); }, 2500);
  }
  async function copyText(t, label = 'Скопировано') {
    try { await navigator.clipboard.writeText(t); toast(label, 'ok'); }
    catch (_) { toast(t, ''); }
  }

  function syncUrl(extra = {}) {
    try {
      const u = new URL(window.location.href);
      u.search = '';
      if (state.tab === 'profile' && state.profileUid) {
        u.searchParams.set('uid', state.profileUid);
      } else if (state.tab !== 'market') {
        u.searchParams.set('tab', state.tab);
      }
      for (const [k, v] of Object.entries(extra)) {
        if (v) u.searchParams.set(k, String(v));
      }
      window.history.replaceState(null, '', u.pathname + u.search);
    } catch (_) {}
  }

  function moveNavInd() {
    const nav = $('#mainNav');
    const ind = $('#navInd');
    if (!nav || !ind) return;
    const active = nav.querySelector('.ntab.is-active');
    if (!active || active.offsetWidth === 0) { ind.classList.remove('is-ready'); return; }
    const pad = 10;
    const left = active.offsetLeft + pad;
    const width = Math.max(20, active.offsetWidth - pad * 2);
    ind.style.width = width + 'px';
    ind.style.transform = `translateX(${left}px)`;
    ind.classList.add('is-ready');
  }

  function renderThemeBtn() {
    const b = $('#themeBtn');
    if (b) b.innerHTML = state.theme === 'dark' ? SVG.sun : SVG.moon;
    const m = document.querySelector('meta[name="theme-color"]');
    if (m) m.setAttribute('content', state.theme === 'light' ? '#ffffff' : '#1a2026');
  }
  function toggleTheme() {
    document.documentElement.classList.add('no-trans');
    state.theme = state.theme === 'dark' ? 'light' : 'dark';
    if (state.theme === 'light') document.documentElement.setAttribute('data-theme', 'light');
    else document.documentElement.removeAttribute('data-theme');
    try { localStorage.setItem(THEME_KEY, state.theme); } catch (_) {}
    renderThemeBtn();
    requestAnimationFrame(() => requestAnimationFrame(() => document.documentElement.classList.remove('no-trans')));
  }

  async function api(path, opts = {}) {
    const headers = { Accept: 'application/json', ...(opts.headers || {}) };
    if (opts.body && !headers['Content-Type']) headers['Content-Type'] = 'application/json';
    if (state.session?.sessionToken) headers['X-Her-Web-Session'] = state.session.sessionToken;
    const res = await fetch(API + path, { method: opts.method || 'GET', headers, body: opts.body ? JSON.stringify(opts.body) : undefined });
    const data = await res.json().catch(() => ({ ok: false, error: 'NETWORK' }));
    if (res.status === 401 && state.session && path !== '/link/verify') {
      saveSession(null); state.wallet = null; renderWallet();
    }
    return data;
  }

  function errMsg(res) {
    const m = {
      NOT_ENOUGH_STARS: 'Не хватает HerStars',
      NOT_ENOUGH_COINS: 'Не хватает HerCoins',
      SOLD_OUT: 'Тираж распродан',
      ALREADY_TAKEN: 'Юзернейм занят',
      RESERVED: 'Зарезервирован',
      CODE_EXPIRED_OR_INVALID: 'Код неверный или истёк',
      SESSION_INVALID: 'Сессия истекла — привяжите снова',
      STARS_ONLY: 'Только за HerStars',
      OWN_LISTING: 'Это ваш лот',
      RATE_LIMIT: 'Слишком часто — подождите',
      RECIPIENT_NOT_FOUND: 'Получатель не найден',
      INVALID_RECIPIENT: 'Укажите корректный @ник или ID другого игрока',
      UPGRADE_COOLDOWN: 'Кулдаун улучшения ещё не завершился',
      GIFT_IS_LISTED: 'Сначала снимите подарок с Маркета',
      ALREADY_NFT: 'Подарок уже улучшен в NFT',
      CANNOT_RESELL_NFT: 'NFT-подарок нельзя вернуть за HerCoins — выставите на Маркет',
      TOO_MANY_PENDING: 'Слишком много неоплаченных счетов — подождите',
      BAD_ID: 'Некорректный идентификатор',
      LISTING_GONE: 'Лот уже куплен или снят',
    };
    return m[res?.error] || ('Ошибка: ' + (res?.error || 'сеть'));
  }

  function setTab(tab, opts = {}) {
    if (tab === 'gifts') tab = 'store';
    if (tab === 'p2p') tab = 'market';
    state.tab = tab;
    document.querySelectorAll('.ntab, .mbtn').forEach((b) => b.classList.toggle('is-active', b.dataset.tab === tab));
    ['market', 'store', 'usernames', 'stars', 'profile'].forEach((t) => {
      const el = $('#view' + t[0].toUpperCase() + t.slice(1));
      if (el) el.classList.toggle('is-active', t === tab);
    });
    moveNavInd();
    if (!opts.noUrl) syncUrl();
    renderActive();
    if (tab === 'profile') {
      const uid = opts.uid || state.profileUid || state.session?.uid || '';
      if (uid && (String(uid) !== String(state.profileData?.uid) || opts.force)) loadProfile(uid);
    }
  }

  function renderWallet() {
    const area = $('#walletArea');
    if (state.session && state.wallet) {
      const w = state.wallet;
      const nick = w.activeNftUn ? `@${w.activeNftUn}` : (w.displayName || `ID ${state.session.uid}`);
      const init = (nick.replace(/^@/, '')[0] || 'M').toUpperCase();
      const avHtml = w.avatarUrl
        ? `<img src="${esc(w.avatarUrl)}" alt="" onerror="this.remove();" />`
        : esc(init);
      area.innerHTML = `
        <div class="acc-wrap">
          <button type="button" class="wallet" id="wBtn" title="Кошелёк MAXMENT">
            <span class="wb wb-coins mono" style="color:var(--gold-ink)">${SVG.coin}${fmt(w.coins)}</span>
            <span class="wsep"></span>
            <span class="wb mono" style="color:var(--link)">${SVG.star}${fmt(w.stars)}</span>
          </button>
          <button type="button" class="acc-btn" id="accBtn" title="${esc(nick)}">
            <span class="acc-av">${avHtml}</span>
            <span class="acc-nm">${esc(nick)}</span>
          </button>
        </div>`;
      $('#wBtn').onclick = () => openWalletModal();
      $('#accBtn').onclick = () => openWalletModal();
    } else {
      area.innerHTML = `<button type="button" class="btn" id="bindBtn">Привязать<span class="hide-m-txt">&nbsp;аккаунт</span></button>`;
      $('#bindBtn').onclick = () => openBindModal('bind');
    }
  }

  function openWalletModal() {
    if (!state.session || !state.wallet) return openBindModal('bind');
    const w = state.wallet;
    const nick = w.activeNftUn ? `@${w.activeNftUn}` : (w.displayName || `ID ${state.session.uid}`);
    const init = (nick.replace(/^@/, '')[0] || 'M').toUpperCase();
    const avHtml = w.avatarUrl ? `<img src="${esc(w.avatarUrl)}" alt="" onerror="this.remove();" />` : esc(init);
    const listedCnt = (w.gifts || []).filter((g) => g.listedId).length + (w.nfts || []).filter((n) => n.listedId).length;
    showModal(`
      <div class="mbody" style="padding-top:18px;">
        <div class="acc-head">
          <span class="acc-av">${avHtml}</span>
          <div style="flex:1;min-width:0;">
            <strong style="font-size:16px;color:var(--ink);display:block;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;">${esc(w.displayName || nick)}</strong>
            <span class="mono" style="font-size:12px;color:var(--link);">${esc(w.activeNftUn ? '@' + w.activeNftUn + ' · ' : '')}ID ${esc(state.session.uid)}</span>
          </div>
          <button type="button" class="mx" data-close style="position:static;">${SVG.x}</button>
        </div>
        <div class="wal-grid">
          <div class="wal-card">
            <span>HerStars (маркет и лимитки)</span>
            <strong class="mono" style="color:var(--link);">${SVG.star}${fmt(w.stars)}</strong>
          </div>
          <div class="wal-card">
            <span>HerCoins (кликер и апгрейд)</span>
            <strong class="mono" style="color:var(--gold-ink);">${SVG.coin}${fmt(w.coins)}</strong>
          </div>
        </div>
        <div class="kv">
          <div class="kvr"><span class="kvk">Подарков в коллекции</span><span class="kvv mono">${fmt((w.gifts || []).length)}</span></div>
          <div class="kvr"><span class="kvk">NFT-юзернеймов</span><span class="kvv mono">${fmt((w.nfts || []).length)}</span></div>
          <div class="kvr"><span class="kvk">Активных лотов на Маркете</span><span class="kvv mono">${fmt(listedCnt)}</span></div>
        </div>
        <button type="button" class="btn lg" id="wmTopUp">${SVG.star}Пополнить HerStars</button>
        <div class="mrow2">
          <button type="button" class="btn sec" id="wmProf">Мой профиль</button>
          <button type="button" class="btn sec" id="wmTx">Операции</button>
        </div>
        <button type="button" class="btn danger" id="wmOut">Отвязать аккаунт</button>
      </div>`);
    $('#wmTopUp').onclick = () => { closeModal(); setTab('stars'); };
    $('#wmProf').onclick = () => { closeModal(); state.profileSubTab = 'gifts'; state.profileUid = state.session.uid; setTab('profile', { uid: state.session.uid }); };
    $('#wmTx').onclick = () => { closeModal(); state.profileSubTab = 'tx'; state.profileUid = state.session.uid; setTab('profile', { uid: state.session.uid }); };
    $('#wmOut').onclick = async () => {
      await api('/link/revoke', { method: 'POST' });
      saveSession(null); state.wallet = null; closeModal(); renderWallet(); renderProfile();
      toast('Аккаунт отвязан', 'ok');
    };
  }

  function siteCatalog() {
    // Strictly paid non-cat Stars collectibles for the separate "Лимитки" store tab
    return state.catalog.filter((g) => g.siteVisible !== false && g.currency === 'stars');
  }
  function isBlackBg(g) {
    return Boolean(g && (g.blackBg || g.backdrop === 'black' || g.backdrop === 'onyx_black'));
  }
  function hasCustomBg(g) {
    return Boolean(g && !isBlackBg(g) && g.backdropBg1 && g.backdropBg2);
  }
  function patCls(g) {
    const p = String(g?.pattern || '').toLowerCase();
    const pn = String(g?.patternName || '').toLowerCase();
    if (p === 'crown' || pn.includes('корон')) return 'pat-crown';
    if (p === 'diamond' || pn.includes('ромб')) return 'pat-diamond';
    if (p === 'key' || pn.includes('ключ')) return 'pat-key';
    if (p === 'star' || pn.includes('звёзд') || pn.includes('звезд')) return 'pat-star';
    if (p === 'dot' || pn.includes('точк')) return 'pat-dot';
    return '';
  }
  function modelCls(g) {
    const m = String(g?.modelId || g?.modelName || '').toLowerCase();
    if (m.includes('holo')) return 'model-holo';
    if (m.includes('gold')) return 'model-gold';
    if (m.includes('neon')) return 'model-neon';
    return '';
  }
  function artCls(g) {
    const base = isBlackBg(g) ? 'is-black' : (hasCustomBg(g) ? 'is-custom' : 'is-tint');
    const pat = patCls(g);
    return pat ? `${base} ${pat}` : base;
  }
  function artStyle(g) {
    const acc = g?.accent || '#2481cc';
    if (isBlackBg(g)) return `--glow:${rgba(acc, 0.28)}`;
    if (hasCustomBg(g)) return `--c1:${esc(g.backdropBg1)};--c2:${esc(g.backdropBg2)};--glow:${rgba(acc, 0.24)}`;
    return `--tint-top:${rgba(acc, 0.44)};--tint-bot:${rgba(acc, 0.14)};--tint-top-l:${rgba(acc, 0.26)};--tint-bot-l:${rgba(acc, 0.06)}`;
  }
  function applyBackdropOverride(g, bdId) {
    if (!bdId || bdId === 'none') return g;
    const bd = (state.upgradeConfig?.backdrops || []).find((b) => b.id === bdId);
    if (!bd) return g;
    return {
      ...g,
      blackBg: bd.id === 'onyx_black',
      backdrop: bd.id,
      backdropName: bd.name,
      backdropBg1: bd.bg1,
      backdropBg2: bd.bg2,
      backdropPct: bd.pct,
    };
  }

  function pickDistinctOrbit(gifts, pinned) {
    // Respect explicitly pinned gifts first (up to 6, exact order & user choices)
    const explicit = [];
    const seenIds = new Set();
    for (const pool of [pinned, gifts]) {
      if (!Array.isArray(pool)) continue;
      for (const g of pool) {
        if (!g || !g.pinned || !g.id || seenIds.has(g.id)) continue;
        seenIds.add(g.id);
        explicit.push(g);
        if (explicit.length >= 6) return explicit;
      }
    }
    if (explicit.length > 0) return explicit;
    // Fallback when user hasn't manually pinned any gifts: up to 6 distinct gift types
    const out = [];
    const seenGids = new Set();
    for (const pool of [pinned, gifts]) {
      if (!Array.isArray(pool)) continue;
      for (const g of pool) {
        if (!g || !g.giftId || seenGids.has(g.giftId)) continue;
        seenGids.add(g.giftId);
        out.push(g);
        if (out.length >= 6) return out;
      }
    }
    return out;
  }

  function giftCard(g, opts = {}) {
    const ser = Number(g.serial || 0);
    const mx = Number(g.maxSupply || 0);
    const pin = Boolean(opts.pinned);
    const isNft = Boolean(g.upgraded || g.isNft);
    const isStars = (opts.currency || g.currency) === 'stars' || isNft;
    const price = opts.price ?? g.price ?? 0;
    const imgUrl = giftImg(g);
    const mCls = modelCls(g);
    const delay = Math.min(200, (Number(opts.stagger) || 0) * 18);

    if (opts.flush) {
      const ribText = mx > 0 ? (pin && ser > 0 ? `#${fmt(ser)}` : `1 из ${fmt(mx)}`) : (isNft && ser > 0 ? `#${fmt(ser)}` : '');
      const ribCls = pin ? 'pin' : (isNft && mx <= 0 ? 'upg' : (mx > 0 ? 'lim-tg' : ''));
      const lightPin = !isBlackBg(g) && !hasCustomBg(g);
      return `
        <button type="button" class="card flush ${mCls}" data-idx="${esc(opts.idx ?? '')}">
          <div class="art ${artCls(g)}" style="${artStyle(g)}">
            ${pin ? `<span class="pdot${lightPin ? ' dark' : ''}" title="На орбите">${SVG.pin}</span>` : (g.anonymous ? `<span class="pdot anon" title="Анонимно">${SVG.anon}</span>` : '')}
            ${g.listedId ? `<span class="pdot listed" title="На Маркете">${SVG.tag}</span>` : ''}
            ${ribText ? `<span class="rib ${esc(ribCls)}">${esc(ribText)}</span>` : ''}
            <img src="${esc(imgUrl)}" alt="${esc(g.title || '')}" loading="lazy" />
          </div>
        </button>`;
    }

    const favKey = opts.favKey || '';
    const isFav = favKey && state.watch.has(favKey);
    const mintedPct = mx > 0 ? Math.min(100, Math.max(4, Math.round(((mx - Math.max(0, Number(g.remaining ?? mx))) / mx) * 100))) : 0;
    const badge = opts.badgeText
      ? `<span class="badge ${opts.badgeCls || 'lim'}">${esc(opts.badgeText)}</span>`
      : (mx > 0
        ? (g.remaining === 0 ? `<span class="badge sold">Распродано</span>` : `<span class="badge lim mono">${fmt(g.remaining)}/${fmt(mx)}</span>`)
        : `<span class="badge">${esc(g.backdropName || RARITY_RU[g.rarity] || 'NFT')}</span>`);

    return `
      <div class="card ${mCls}" role="button" tabindex="0" data-idx="${esc(opts.idx ?? '')}" data-rarity="${esc(g.rarity || 'common')}" style="cursor:pointer;">
        <div class="art ${artCls(g)}" style="${artStyle(g)}">
          ${favKey ? `<button type="button" class="fav-btn ${isFav ? 'is-fav' : ''}" data-fav="${esc(favKey)}" title="${isFav ? 'Убрать из избранного' : 'В избранное'}" aria-label="Избранное">${isFav ? SVG.bookmarkFill : SVG.bookmark}</button>` : ''}
          ${imgUrl ? `<img src="${esc(imgUrl)}" alt="${esc(g.title || g.label || '')}" loading="lazy" />` : `<span style="font-size:38px;font-weight:800;color:var(--link)">@</span>`}
          ${mx > 0 ? `<div class="scarcity-bar" title="Выпущено ${mintedPct}%"><div class="scarcity-fill" style="width:${mintedPct}%"></div></div>` : ''}
        </div>
        <div class="cmeta">
          <div class="ctitle">${esc(g.title || g.label || g.giftId)}${ser > 0 && opts.showSerial ? ` #${fmt(ser)}` : ''}</div>
          <div class="csub">${esc(opts.sub || (mx > 0 ? `${RARITY_RU[g.rarity] || 'NFT'} · осталось ${fmt(g.remaining)} из ${fmt(mx)}` : RARITY_RU[g.rarity] || 'NFT'))}</div>
          <div class="cfoot">
            <span class="cprice mono">${isStars ? SVG.star : SVG.coin}${fmt(price)}</span>
            ${badge}
          </div>
        </div>
      </div>`;
  }

  function updateNavBadge() {
    const b = $('#mktBadge');
    if (!b) return;
    const n = state.market.filter((it) => it && (it.currency === 'stars' || it.isNft || it.kind === 'nft_username')).length;
    if (n > 0) { b.textContent = fmt(n); b.hidden = false; }
    else b.hidden = true;
  }

  function renderTelemetry(allP2p) {
    const floor = allP2p.length ? Math.min(...allP2p.map((x) => Number(x.price) || 999999)) : 0;
    const rem = state.stats?.totalRemaining ?? siteCatalog().reduce((s, g) => s + Math.max(0, Number(g.remaining || 0)), 0);
    const salesVol = state.activity.filter((e) => e.kind === 'sale' && e.price).reduce((s, e) => s + Number(e.price || 0), 0);
    const syncTxt = state.lastSyncAt ? relTime(state.lastSyncAt) : 'синхронизация...';
    return `
      <div class="telem">
        <div class="telem-items">
          <span class="telem-stat">Лоты <strong class="mono">${fmt(allP2p.length)}</strong></span>
          <span class="telem-sep"></span>
          <span class="telem-stat">Floor <strong class="mono">${floor ? `${SVG.star}${fmt(floor)}` : '—'}</strong></span>
          <span class="telem-sep"></span>
          <span class="telem-stat">Лимиток в наличии <strong class="mono">${fmt(rem)}</strong></span>
          ${salesVol > 0 ? `<span class="telem-sep"></span><span class="telem-stat">Оборот <strong class="mono">${SVG.star}${fmt(salesVol)}</strong></span>` : ''}
          <span class="telem-sep"></span>
          <span class="telem-stat">Комиссия P2P <strong class="mono">${state.marketFeePct}%</strong></span>
        </div>
        <span class="live-pill mono"><span class="live-dot"></span>Live · ${esc(syncTxt)}</span>
      </div>`;
  }

  function renderActivityBlock() {
    const allEv = state.activity;
    const filtered = state.actFilter === 'all' ? allEv : allEv.filter((e) => e.kind === state.actFilter);
    return `
      <div class="sec-h">
        <div style="display:flex;align-items:center;gap:8px;">
          <span>Последние события</span>
          <span class="mono" style="font-size:12px;color:var(--muted);font-weight:500;">${filtered.length}</span>
        </div>
        <div class="sec-tabs" role="tablist" aria-label="Фильтр событий">
          ${[['all', 'Все'], ['sale', 'Продажи'], ['upgrade', 'Улучшения'], ['mint', 'Минты']].map(([k, l]) =>
            `<button type="button" class="sec-tab ${state.actFilter === k ? 'is-active' : ''}" data-af="${k}">${l}</button>`
          ).join('')}
        </div>
      </div>
      <div class="tbl">
        ${filtered.length === 0 ? `<div class="act-empty">Событий в этой категории пока нет — минты, улучшения NFT и P2P-сделки появятся здесь в реальном времени.</div>` : `
          <div class="trow head"><span>Подарок</span><span class="hide-m">Событие</span><span class="hide-m">Фон</span><span class="hide-m">Игрок · Время</span><span>Цена / Статус</span></div>
          ${filtered.slice(0, 12).map((ev, idx) => {
            const verb = ev.kind === 'upgrade'
              ? `Улучшен #${fmt(ev.serial || 0)}`
              : (ev.kind === 'sale' ? `Продажа #${fmt(ev.serial || 0)}` : `Минт #${fmt(ev.serial || 0)}`);
            const img = withAssetV(ev.imgUrl);
            const subTraits = [ev.modelName, ev.patternName].filter(Boolean).join(' · ');
            const mobSub = [verb, ev.actor || 'Игрок', ev.ts ? relTime(ev.ts) : ''].filter(Boolean).join(' · ');
            return `<div class="trow is-click" data-aidx="${idx}">
              <div class="titem">
                ${img ? `<div class="tthumb"><img src="${esc(img)}" alt="" loading="lazy" /></div>` : ''}
                <div class="titem-txt">
                  <div class="titem-title">${esc(ev.title || ev.giftId)}</div>
                  ${subTraits ? `<div class="titem-sub hide-m">${esc(subTraits)}</div>` : ''}
                  <div class="m-sub-mob">${esc(mobSub)}</div>
                </div>
              </div>
              <span class="hide-m cell-muted">${esc(verb)}</span>
              <span class="hide-m cell-bd">${ev.backdropBg1 ? `<span class="odds-sw" style="background:linear-gradient(135deg,${esc(ev.backdropBg1)},${esc(ev.backdropBg2 || ev.backdropBg1)})"></span>` : ''}${esc(ev.backdropName || '—')}</span>
              <span class="hide-m cell-muted">${esc(ev.actor || 'Игрок')}${ev.ts ? ` · ${esc(relTime(ev.ts))}` : ''}</span>
              <span>${ev.price ? `<span class="cprice mono">${SVG.star}${fmt(ev.price)}</span>` : `<span class="badge lim">${esc(RARITY_RU[ev.rarity] || 'NFT')}</span>`}</span>
            </div>`;
          }).join('')}`}
      </div>`;
  }

  function bindActivityHandlers(container) {
    const filtered = state.actFilter === 'all' ? state.activity : state.activity.filter((e) => e.kind === state.actFilter);
    container.querySelectorAll('[data-af]').forEach((b) => {
      b.onclick = () => { state.actFilter = b.dataset.af; renderMarket(); };
    });
    container.querySelectorAll('[data-aidx]').forEach((row) => {
      row.onclick = () => {
        const ev = filtered[Number(row.dataset.aidx)];
        if (!ev) return;
        const liveLot = state.market.find((m) => m.giftId === ev.giftId && Number(m.serial || 0) === Number(ev.serial || 0));
        if (liveLot) return openMarketModal(liveLot);
        if (ev.kind === 'mint') {
          const drop = siteCatalog().find((g) => g.id === ev.giftId);
          if (drop) return openBuyModal(drop);
        }
        openActivityModal(ev);
      };
    });
  }

  function openActivityModal(ev) {
    const verb = ev.kind === 'upgrade' ? 'Улучшение в NFT' : (ev.kind === 'sale' ? 'P2P-продажа' : 'Первичный минт');
    const swBg = isBlackBg(ev) ? '#08080a' : (ev.backdropBg1 || '#2481cc');
    showModal(`
      <div class="mhero ${artCls(ev)}" style="${artStyle(ev)}">
        <button type="button" class="mx" data-close aria-label="Закрыть">${SVG.x}</button>
        ${ev.imgUrl ? `<img src="${esc(withAssetV(ev.imgUrl))}" alt="" />` : ''}
        <h2>${esc(ev.title || ev.giftId)}${ev.serial ? ` #${fmt(ev.serial)}` : ''}</h2>
        <p>${esc(verb)}${ev.ts ? ` · ${esc(relTime(ev.ts))}` : ''}</p>
      </div>
      <div class="mbody">
        <div class="kv">
          <div class="kvr"><span class="kvk">Игрок</span><span class="kvv">${esc(ev.actor || 'Игрок')}</span></div>
          ${ev.backdropName ? `<div class="kvr"><span class="kvk">Фон</span><span class="kvv"><span class="sw" style="background:${esc(swBg)}"></span>${esc(ev.backdropName)}${ev.backdropPct ? `<span class="kv-pct mono">${ev.backdropPct}%</span>` : ''}</span></div>` : ''}
          ${ev.modelName ? `<div class="kvr"><span class="kvk">Модель</span><span class="kvv">${esc(ev.modelName)}</span></div>` : ''}
          ${ev.patternName ? `<div class="kvr"><span class="kvk">Узор</span><span class="kvv">${esc(ev.patternName)}</span></div>` : ''}
          <div class="kvr"><span class="kvk">Редкость</span><span class="kvv" style="color:${RARITY_COLOR[ev.rarity] || 'var(--ink)'}">${esc(RARITY_RU[ev.rarity] || 'NFT')}</span></div>
          ${ev.price ? `<div class="kvr"><span class="kvk">Цена сделки</span><span class="kvv mono">${SVG.star}${fmt(ev.price)}</span></div>` : ''}
        </div>
        <button type="button" class="btn sec" data-close>Закрыть</button>
      </div>`);
  }

  function renderActive() {
    if (state.tab === 'market') renderMarket();
    else if (state.tab === 'store') renderStore();
    else if (state.tab === 'usernames') renderUsernames();
    else if (state.tab === 'stars') renderStars();
    else if (state.tab === 'profile') renderProfile();
  }

  /* =========================================================================
   * 1. DEFAULT TAB: МАРКЕТ (strictly player-listed P2P NFTs ONLY!)
   * ========================================================================= */
  function renderMarket() {
    const el = $('#viewMarket');
    const bds = state.upgradeConfig?.backdrops || [];
    const models = state.upgradeConfig?.models || [];
    const patterns = state.upgradeConfig?.patterns || [];
      const allP2p = state.market.filter((it) => Boolean(it));
    const q = (state.p2pQuery || '').trim().toLowerCase();
    const minP = state.p2pMin !== '' ? Math.max(0, Number(state.p2pMin) || 0) : null;
    const maxP = state.p2pMax !== '' ? Math.max(0, Number(state.p2pMax) || 0) : null;

    let items = allP2p.filter((it) => {
      if (state.p2pCur !== 'all' && it.currency !== state.p2pCur) return false;
      if (state.p2pKind === 'fav' && !state.watch.has('lot:' + it.id)) return false;
      if (state.p2pKind === 'black' && !isBlackBg(it)) return false;
      if ((state.p2pKind === 'gift' || state.p2pKind === 'nft_username') && it.kind !== state.p2pKind) return false;
      if (state.p2pBd !== 'all' && it.backdrop !== state.p2pBd) return false;
      if (state.p2pModel !== 'all' && String(it.modelName || '').toLowerCase() !== state.p2pModel.toLowerCase()) return false;
      if (state.p2pPattern !== 'all' && String(it.patternName || '').toLowerCase() !== state.p2pPattern.toLowerCase()) return false;
      if (minP !== null && Number(it.price || 0) < minP) return false;
      if (maxP !== null && maxP > 0 && Number(it.price || 0) > maxP) return false;
      if (q && !(`${it.label || ''} ${it.sellerName || ''} ${it.backdropName || ''} ${it.modelName || ''} ${it.patternName || ''} #${it.serial || ''}`.toLowerCase().includes(q))) return false;
      return true;
    });

    if (state.p2pSort === 'cheap') items = [...items].sort((a, b) => (a.price || 0) - (b.price || 0));
    else if (state.p2pSort === 'expensive') items = [...items].sort((a, b) => (b.price || 0) - (a.price || 0));
    else if (state.p2pSort === 'rare') items = [...items].sort((a, b) => (RARITY_RANK[b.rarity] || 0) - (RARITY_RANK[a.rarity] || 0) || (a.backdropPct || 99) - (b.backdropPct || 99));
    else if (state.p2pSort === 'serial') items = [...items].sort((a, b) => (a.serial || 999999) - (b.serial || 999999));

    const giftLots = allP2p.filter((x) => x.kind === 'gift');
    const unLots = allP2p.filter((x) => x.kind === 'nft_username');
    const blkLots = allP2p.filter((x) => isBlackBg(x));
    const giftCnt = giftLots.length;
    const unCnt = unLots.length;
    const blkCnt = blkLots.length;
    const favCnt = allP2p.filter((x) => state.watch.has('lot:' + x.id)).length;
    const minPriceOf = (arr) => arr.length ? Math.min(...arr.map((x) => Number(x.price) || 999999)) : 0;
    const floorGift = minPriceOf(giftLots);
    const floorUn = minPriceOf(unLots);
    const floorBlk = minPriceOf(blkLots);
    const floorAll = minPriceOf(allP2p);
    const isBootLoading = !state.lastSyncAt && allP2p.length === 0;

    const bdCounts = {};
    const mdCounts = {};
    const ptCounts = {};
    for (const x of allP2p) {
      if (x.backdrop) bdCounts[x.backdrop] = (bdCounts[x.backdrop] || 0) + 1;
      if (x.modelName) mdCounts[x.modelName.toLowerCase()] = (mdCounts[x.modelName.toLowerCase()] || 0) + 1;
      if (x.patternName) ptCounts[x.patternName.toLowerCase()] = (ptCounts[x.patternName.toLowerCase()] || 0) + 1;
    }

    const coinsCnt = allP2p.filter((x) => x.currency === 'coins').length;
    const starsCnt = allP2p.filter((x) => x.currency === 'stars').length;
    const chips = [];
    if (state.p2pCur !== 'all') {
      chips.push({ k: 'cur', label: state.p2pCur === 'coins' ? 'Валюта: HerCoins' : 'Валюта: HerStars' });
    }
    if (state.p2pKind !== 'all') {
      const kLbl = { gift: 'NFT-подарки', nft_username: 'NFT-ники', black: 'Onyx Black', fav: 'Избранное' }[state.p2pKind] || state.p2pKind;
      chips.push({ k: 'kind', label: kLbl });
    }
    if (state.p2pBd !== 'all') {
      const bdObj = bds.find((b) => b.id === state.p2pBd);
      chips.push({ k: 'bd', label: `Фон: ${bdObj?.name || state.p2pBd}` });
    }
    if (state.p2pModel !== 'all') chips.push({ k: 'model', label: `Модель: ${state.p2pModel}` });
    if (state.p2pPattern !== 'all') chips.push({ k: 'pattern', label: `Узор: ${state.p2pPattern}` });
    if (state.p2pMin !== '' || state.p2pMax !== '') {
      chips.push({ k: 'price', label: `Цена: ${state.p2pMin || '0'}–${state.p2pMax || '∞'} Stars` });
    }
    if (q) chips.push({ k: 'q', label: `Поиск: ${state.p2pQuery}` });

    el.innerHTML = `
      ${renderHerRateCard()}
      ${renderTelemetry(allP2p)}
      <div class="split">
        <aside class="side ${state.mobFiltersMarket ? '' : 'is-mob-hidden'}">
          <div class="side-search">
            ${SVG.search}
            <input id="pSearch" placeholder="Лот, продавец, фон, #номер..." value="${esc(state.p2pQuery)}" autocomplete="off" />
            ${state.p2pQuery ? `<button type="button" class="inp-clr" id="pSearchClr" aria-label="Очистить">${SVG.x}</button>` : ''}
          </div>

          <div class="sbox">
            <div class="sbox-h"><span>Валюта лотов</span><span class="cnt mono">${allP2p.length}</span></div>
            <div class="sbox-body">
              <div class="slist" style="max-height:none;">
                <button type="button" class="sitem ${state.p2pCur === 'all' ? 'is-active' : ''}" data-pcur="all"><span class="sname">Все валюты</span><span class="scnt mono">${allP2p.length}</span></button>
                <button type="button" class="sitem ${state.p2pCur === 'coins' ? 'is-active' : ''}" data-pcur="coins"><span class="sname">HerCoins (P2P)</span><span class="scnt mono">${coinsCnt}</span></button>
                <button type="button" class="sitem ${state.p2pCur === 'stars' ? 'is-active' : ''}" data-pcur="stars"><span class="sname">HerStars</span><span class="scnt mono">${starsCnt}</span></button>
              </div>
            </div>
          </div>

          <div class="sbox">
            <div class="sbox-h"><span>Лоты игроков</span><span class="cnt mono">${allP2p.length}</span></div>
            <div class="sbox-body">
              <div class="slist" style="max-height:none;">
                <button type="button" class="sitem ${state.p2pKind === 'all' ? 'is-active' : ''}" data-pk="all"><span class="sname">Все лоты</span><span class="sitem-r mono"><span class="scnt">${allP2p.length}</span>${floorAll ? `<span class="sitem-fl">от ${fmt(floorAll)}</span>` : ''}</span></button>
                <button type="button" class="sitem ${state.p2pKind === 'gift' ? 'is-active' : ''}" data-pk="gift"><span class="sname">NFT-подарки</span><span class="sitem-r mono"><span class="scnt">${giftCnt}</span>${floorGift ? `<span class="sitem-fl">от ${fmt(floorGift)}</span>` : ''}</span></button>
                <button type="button" class="sitem ${state.p2pKind === 'nft_username' ? 'is-active' : ''}" data-pk="nft_username"><span class="sname">NFT-ники</span><span class="sitem-r mono"><span class="scnt">${unCnt}</span>${floorUn ? `<span class="sitem-fl">от ${fmt(floorUn)}</span>` : ''}</span></button>
                <button type="button" class="sitem ${state.p2pKind === 'black' ? 'is-active' : ''}" data-pk="black"><span class="sname">Onyx Black</span><span class="sitem-r mono"><span class="scnt">${blkCnt}</span>${floorBlk ? `<span class="sitem-fl">от ${fmt(floorBlk)}</span>` : ''}</span></button>
                <button type="button" class="sitem ${state.p2pKind === 'fav' ? 'is-active' : ''}" data-pk="fav"><span class="sname">Избранное</span><span class="scnt mono">${favCnt}</span></button>
              </div>
            </div>
            ${floorAll ? `<div class="sbox-foot"><span>Мин. цена (Floor)</span><strong class="mono">${SVG.star}${fmt(floorAll)}</strong></div>` : ''}
          </div>

          <div class="sbox">
            <div class="sbox-h"><span>Цена (HerStars)</span><span class="cnt mono">${SVG.star}</span></div>
            <div class="price-box">
              <div class="price-row">
                <input id="pMin" class="mono" type="number" min="0" placeholder="От" value="${esc(state.p2pMin)}" />
                <span style="color:var(--dim);">—</span>
                <input id="pMax" class="mono" type="number" min="0" placeholder="До" value="${esc(state.p2pMax)}" />
              </div>
              <div class="price-presets">
                ${[100, 250, 500].map((v) =>
                  `<button type="button" class="pp-btn mono ${String(state.p2pMax) === String(v) && !state.p2pMin ? 'is-active' : ''}" data-pmax="${v}">≤ ${v}</button>`
                ).join('')}
              </div>
            </div>
          </div>

          ${bds.length ? `
          <div class="sbox ${state.collapsed.p2pBd ? 'is-collapsed' : ''}">
            <button type="button" class="sbox-h" data-acc="p2pBd">
              <span>Фон NFT</span>
              <span class="sbox-h-r"><span class="mono">${bds.length}</span><span class="sbox-chev">${SVG.chevDown}</span></span>
            </button>
            <div class="sbox-body">
              <div class="slist" style="max-height:248px;">
                <button type="button" class="sitem ${state.p2pBd === 'all' ? 'is-active' : ''}" data-pb="all"><span class="sname">Любой фон</span><span class="scnt mono">${allP2p.length}</span></button>
                ${bds.map((b) => `
                  <button type="button" class="sitem ${state.p2pBd === b.id ? 'is-active' : ''}" data-pb="${esc(b.id)}">
                    <span class="odds-sw" style="background:linear-gradient(135deg,${esc(b.bg1)},${esc(b.bg2)})"></span>
                    <span class="sname">${esc(b.name)}</span>
                    <span class="scnt mono">${bdCounts[b.id] ? `${bdCounts[b.id]} · ` : ''}${b.pct}%</span>
                  </button>`).join('')}
              </div>
            </div>
          </div>` : ''}

          ${models.length ? `
          <div class="sbox ${state.collapsed.model ? 'is-collapsed' : ''}">
            <button type="button" class="sbox-h" data-acc="model">
              <span>Модель NFT</span>
              <span class="sbox-h-r"><span class="mono">${models.length}</span><span class="sbox-chev">${SVG.chevDown}</span></span>
            </button>
            <div class="sbox-body">
              <div class="slist" style="max-height:200px;">
                <button type="button" class="sitem ${state.p2pModel === 'all' ? 'is-active' : ''}" data-pm="all"><span class="sname">Любая модель</span><span class="scnt mono">${allP2p.length}</span></button>
                ${models.map((m) => `
                  <button type="button" class="sitem ${state.p2pModel.toLowerCase() === m.name.toLowerCase() ? 'is-active' : ''}" data-pm="${esc(m.name)}">
                    <span class="sname">${esc(m.name)}</span>
                    <span class="scnt mono">${mdCounts[m.name.toLowerCase()] ? `${mdCounts[m.name.toLowerCase()]} · ` : ''}${m.pct}%</span>
                  </button>`).join('')}
              </div>
            </div>
          </div>` : ''}

          ${patterns.length ? `
          <div class="sbox ${state.collapsed.pattern ? 'is-collapsed' : ''}">
            <button type="button" class="sbox-h" data-acc="pattern">
              <span>Узор NFT</span>
              <span class="sbox-h-r"><span class="mono">${patterns.length}</span><span class="sbox-chev">${SVG.chevDown}</span></span>
            </button>
            <div class="sbox-body">
              <div class="slist" style="max-height:220px;">
                <button type="button" class="sitem ${state.p2pPattern === 'all' ? 'is-active' : ''}" data-pp="all"><span class="sname">Любой узор</span><span class="scnt mono">${allP2p.length}</span></button>
                ${patterns.map((p) => `
                  <button type="button" class="sitem ${state.p2pPattern.toLowerCase() === p.name.toLowerCase() ? 'is-active' : ''}" data-pp="${esc(p.name)}">
                    <span class="sname">${esc(p.name)}</span>
                    <span class="scnt mono">${ptCounts[p.name.toLowerCase()] ? `${ptCounts[p.name.toLowerCase()]} · ` : ''}${p.pct}%</span>
                  </button>`).join('')}
              </div>
            </div>
          </div>` : ''}
        </aside>

        <div style="min-width:0;">
          <div class="topbar-row">
            <div class="h1-wrap">
              <h1 class="h1">Маркет</h1>
              <span class="h1-meta mono">Показано <b>${items.length}</b> из ${allP2p.length}</span>
            </div>
            <div class="ctrls">
              <button type="button" class="mob-flt-btn ${state.mobFiltersMarket ? 'is-open' : ''}" id="pMobFlt">${SVG.filter}<span>Фильтры</span>${chips.length ? `<span class="mob-flt-cnt mono">${chips.length}</span>` : ''}</button>
              <select class="sel" id="pSort" aria-label="Сортировка">
                <option value="new" ${state.p2pSort === 'new' ? 'selected' : ''}>Сначала новые</option>
                <option value="cheap" ${state.p2pSort === 'cheap' ? 'selected' : ''}>Сначала дешёвые</option>
                <option value="expensive" ${state.p2pSort === 'expensive' ? 'selected' : ''}>Сначала дорогие</option>
                <option value="rare" ${state.p2pSort === 'rare' ? 'selected' : ''}>Сначала редкие</option>
                <option value="serial" ${state.p2pSort === 'serial' ? 'selected' : ''}>Номер # по возрастанию</option>
              </select>
              <div class="vtoggle" role="group" aria-label="Вид">
                <button type="button" class="${state.p2pView === 'list' ? 'is-active' : ''}" data-pv="list" title="Список">${SVG.list}</button>
                <button type="button" class="${state.p2pView === 'grid' ? 'is-active' : ''}" data-pv="grid" title="Сетка">${SVG.grid}</button>
              </div>
            </div>
          </div>

          ${chips.length ? `
            <div class="fchips">
              ${chips.map((c) => `<button type="button" class="fchip" data-rmchip="${esc(c.k)}"><span>${esc(c.label)}</span>${SVG.x}</button>`).join('')}
              <button type="button" class="fchip-clr" id="pResetAll">Сбросить все</button>
            </div>` : ''}

          ${isBootLoading ? `
            <div class="grid">${Array.from({ length: 8 }, () => `<div class="skel card-skel"></div>`).join('')}</div>` : items.length === 0 ? `
            <div class="empty">
              <h3>${allP2p.length === 0 ? 'Игроки пока не выставили лоты' : 'По выбранным фильтрам лотов нет'}</h3>
              <p>Здесь отображаются только NFT-подарки и юзернеймы, выставленные пользователями. Официальные платные дропы находятся в разделе «Лимитки».</p>
              <div class="empty-acts">
                ${chips.length ? `<button type="button" class="btn sec" id="pReset">Сбросить фильтры</button>` : ''}
                <button type="button" class="btn" id="pGoProf">${state.session ? 'Выставить мой NFT' : 'Привязать аккаунт'}</button>
                <button type="button" class="btn sec" id="pGoStore">Открыть лимитки</button>
              </div>
            </div>` : (
            state.p2pView === 'list' ? `
              <div class="tbl">
                <div class="trow head"><span>Лот</span><span class="hide-m">Фон</span><span class="hide-m">Продавец</span><span class="hide-m">Цена</span><span></span></div>
                ${items.map((it, i) => `
                  <div class="trow is-click" data-pidx="${i}">
                    <div class="titem">
                      ${it.imgUrl ? `<div class="tthumb"><img src="${esc(withAssetV(it.imgUrl))}" alt="" loading="lazy" /></div>` : `<div class="tthumb" style="color:var(--link);font-weight:800;">@</div>`}
                      <div class="titem-txt">
                        <div class="titem-title">${esc(it.label)}${it.serial > 0 ? ` #${fmt(it.serial)}` : ''}</div>
                        <div class="titem-sub">${esc([it.modelName, it.patternName].filter(Boolean).join(' · ') || RARITY_RU[it.rarity] || 'NFT')}</div>
                        <div class="m-sub-mob">${esc([it.backdropName, it.sellerName].filter(Boolean).join(' · '))}</div>
                      </div>
                    </div>
                    <span class="hide-m cell-bd">${it.backdropBg1 ? `<span class="odds-sw" style="background:linear-gradient(135deg,${esc(it.backdropBg1)},${esc(it.backdropBg2 || it.backdropBg1)})"></span>` : ''}${esc(it.backdropName || '—')}</span>
                    <span class="hide-m cell-muted">${esc(it.sellerName || '')}</span>
                    <span class="hide-m cell-price mono">${SVG.star}${fmt(it.price)}</span>
                    <span class="trow-end"><span class="m-price-pill mono">${SVG.star}${fmt(it.price)}</span><span class="chev">${SVG.chev}</span></span>
                  </div>`).join('')}
              </div>` : `
              <div class="grid">
                ${items.map((it, i) => giftCard({ ...it, title: it.label }, {
                  idx: i,
                  stagger: i,
                  favKey: 'lot:' + it.id,
                  price: it.price,
                  currency: 'stars',
                  showSerial: true,
                  sub: [it.backdropName || RARITY_RU[it.rarity] || 'NFT', it.modelName, it.sellerName ? `от ${it.sellerName}` : ''].filter(Boolean).join(' · '),
                  badgeText: isBlackBg(it) ? 'Onyx' : (it.backdropPct ? `${it.backdropPct}%` : (RARITY_RU[it.rarity] || 'NFT')),
                  badgeCls: isBlackBg(it) ? 'gold' : 'lim',
                })).join('')}
              </div>`
          )}

          ${renderActivityBlock()}
        </div>
      </div>`;

    el.querySelectorAll('[data-acc]').forEach((b) => {
      b.onclick = () => { state.collapsed[b.dataset.acc] = !state.collapsed[b.dataset.acc]; renderMarket(); };
    });
    el.querySelectorAll('[data-pcur]').forEach((b) => { b.onclick = () => { state.p2pCur = b.dataset.pcur; renderMarket(); }; });
    el.querySelectorAll('[data-pk]').forEach((b) => { b.onclick = () => { state.p2pKind = b.dataset.pk; renderMarket(); }; });
    el.querySelectorAll('[data-pb]').forEach((b) => { b.onclick = () => { state.p2pBd = b.dataset.pb; renderMarket(); }; });
    el.querySelectorAll('[data-pm]').forEach((b) => { b.onclick = () => { state.p2pModel = b.dataset.pm; renderMarket(); }; });
    el.querySelectorAll('[data-pp]').forEach((b) => { b.onclick = () => { state.p2pPattern = b.dataset.pp; renderMarket(); }; });
    el.querySelectorAll('[data-pv]').forEach((b) => { b.onclick = () => { state.p2pView = b.dataset.pv; renderMarket(); }; });
    el.querySelectorAll('[data-pmax]').forEach((b) => {
      b.onclick = () => {
        const val = b.dataset.pmax;
        if (String(state.p2pMax) === val && !state.p2pMin) state.p2pMax = '';
        else { state.p2pMin = ''; state.p2pMax = val; }
        renderMarket();
      };
    });
    const resetMarketFilters = () => {
      state.p2pKind = 'all'; state.p2pCur = 'all'; state.p2pBd = 'all'; state.p2pModel = 'all'; state.p2pPattern = 'all';
      state.p2pMin = ''; state.p2pMax = ''; state.p2pQuery = '';
      renderMarket();
    };
    el.querySelectorAll('[data-rmchip]').forEach((b) => {
      b.onclick = () => {
        const k = b.dataset.rmchip;
        if (k === 'cur') state.p2pCur = 'all';
      if (k === 'kind') state.p2pKind = 'all';
        else if (k === 'bd') state.p2pBd = 'all';
        else if (k === 'model') state.p2pModel = 'all';
        else if (k === 'pattern') state.p2pPattern = 'all';
        else if (k === 'price') { state.p2pMin = ''; state.p2pMax = ''; }
        else if (k === 'q') state.p2pQuery = '';
        renderMarket();
      };
    });
    const ps = $('#pSearch');
    if (ps) ps.oninput = (e) => { const pos = e.target.selectionStart || 0; state.p2pQuery = e.target.value; renderMarket(); const n = $('#pSearch'); if (n) { n.focus(); n.setSelectionRange(pos, pos); } };
    const psc = $('#pSearchClr'); if (psc) psc.onclick = () => { state.p2pQuery = ''; renderMarket(); };
    const pmin = $('#pMin');
    if (pmin) pmin.onchange = (e) => { state.p2pMin = e.target.value; renderMarket(); };
    const pmax = $('#pMax');
    if (pmax) pmax.onchange = (e) => { state.p2pMax = e.target.value; renderMarket(); };
    $('#pSort').onchange = (e) => { state.p2pSort = e.target.value; renderMarket(); };
    const pmf = $('#pMobFlt'); if (pmf) pmf.onclick = () => { state.mobFiltersMarket = !state.mobFiltersMarket; renderMarket(); };
    const pr = $('#pReset'); if (pr) pr.onclick = resetMarketFilters;
    const pra = $('#pResetAll'); if (pra) pra.onclick = resetMarketFilters;
    const pg = $('#pGoProf'); if (pg) pg.onclick = () => state.session ? setTab('profile', { uid: state.session.uid }) : openBindModal('bind');
    const pst = $('#pGoStore'); if (pst) pst.onclick = () => setTab('store');

    el.querySelectorAll('[data-fav]').forEach((b) => {
      b.onclick = (e) => { e.stopPropagation(); toggleWatch(b.dataset.fav); };
    });
    el.querySelectorAll('.card[data-idx]').forEach((c) => {
      const open = () => openMarketModal(items[Number(c.dataset.idx)]);
      c.onclick = open;
      c.onkeydown = (e) => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); open(); } };
    });
    el.querySelectorAll('[data-pidx]').forEach((r) => { r.onclick = () => openMarketModal(items[Number(r.dataset.pidx)]); });
    bindActivityHandlers(el);
  }

  /* =========================================================================
   * 2. SEPARATE TAB: ЛИМИТКИ (official paid non-cat 3D Stars drops ONLY!)
   * ========================================================================= */
  function renderStore() {
    const el = $('#viewStore');
    const cat = siteCatalog();
    if (!cat.length) {
      el.innerHTML = `<div class="grid store-grid">${Array.from({ length: 4 }, () => `<div class="skel" style="aspect-ratio:1/1.1;"></div>`).join('')}</div>`;
      return;
    }

    const q = (state.giftQuery || '').trim().toLowerCase();
    const cq = (state.collQuery || '').trim().toLowerCase();
    let list = cat.filter((g) => {
      if (state.collFilter !== 'all' && g.id !== state.collFilter) return false;
      if (state.rarityFilter !== 'all' && g.rarity !== state.rarityFilter) return false;
      if (q && !(`${g.title || ''} ${g.id || ''} ${g.desc || ''} ${RARITY_RU[g.rarity] || ''}`.toLowerCase().includes(q))) return false;
      return true;
    });
    if (state.giftSort === 'price_desc') list = [...list].sort((a, b) => b.price - a.price);
    else if (state.giftSort === 'price_asc') list = [...list].sort((a, b) => a.price - b.price);
    else if (state.giftSort === 'scarcity') list = [...list].sort((a, b) => (a.maxSupply > 0 ? a.remaining : 999999) - (b.maxSupply > 0 ? b.remaining : 999999));

    const sideColls = [...cat].sort((a, b) => b.price - a.price).filter((g) => !cq || String(g.title || '').toLowerCase().includes(cq));
    const totalRem = cat.reduce((s, g) => s + (g.maxSupply > 0 ? Math.max(0, g.remaining) : 0), 0);
    const totalMax = cat.reduce((s, g) => s + (g.maxSupply > 0 ? g.maxSupply : 0), 0);
    const floorStars = Math.min(...cat.map((g) => g.price || 999999));
    const rarityCounts = {};
    for (const g of cat) rarityCounts[g.rarity] = (rarityCounts[g.rarity] || 0) + 1;
    const bds = state.upgradeConfig?.backdrops || [];
    const activeTitle = state.collFilter === 'all' ? 'Лимитки MAXMENT' : (cat.find((x) => x.id === state.collFilter)?.title || 'Лимитки');
    const previewBdObj = bds.find((b) => b.id === state.storePreviewBd) || null;

    const storeFltCnt = (state.collFilter !== 'all' ? 1 : 0) + (state.rarityFilter !== 'all' ? 1 : 0) + (state.storePreviewBd !== 'none' ? 1 : 0) + (q ? 1 : 0);
    el.innerHTML = `
      <div class="split">
        <aside class="side ${state.mobFiltersStore ? '' : 'is-mob-hidden'}">
          <div class="side-search">
            ${SVG.search}
            <input id="gSearch" placeholder="Поиск лимитки..." value="${esc(state.giftQuery)}" autocomplete="off" />
            ${state.giftQuery ? `<button type="button" class="inp-clr" id="gSearchClr" aria-label="Очистить">${SVG.x}</button>` : ''}
          </div>

          <div class="sbox">
            <div class="sbox-h"><span>Коллекции</span><span class="cnt mono">${cat.length}</span></div>
            <div class="sbox-search">
              <input id="cSearch" placeholder="Поиск коллекции..." value="${esc(state.collQuery)}" autocomplete="off" />
            </div>
            <div class="slist">
              <button type="button" class="sitem ${state.collFilter === 'all' ? 'is-active' : ''}" data-cf="all">
                <span class="sname">Все коллекции</span>
                <span class="scnt mono">${fmt(totalRem)}</span>
              </button>
              ${sideColls.map((g) => `
                <button type="button" class="sitem ${state.collFilter === g.id ? 'is-active' : ''}" data-cf="${esc(g.id)}">
                  <img src="${esc(withAssetV(g.imgUrl))}" alt="" />
                  <span class="sname">${esc(g.title)}</span>
                  <span class="scnt mono">${g.maxSupply > 0 ? g.remaining : 'NFT'}</span>
                </button>`).join('')}
            </div>
          </div>

          <div class="sbox">
            <div class="sbox-h"><span>Редкость</span><span class="cnt mono">${Object.keys(rarityCounts).length}</span></div>
            <div class="slist" style="max-height:none;">
              <button type="button" class="sitem ${state.rarityFilter === 'all' ? 'is-active' : ''}" data-rf="all"><span class="sname">Любая</span><span class="scnt mono">${cat.length}</span></button>
              ${['mythic', 'legendary', 'epic'].map((rk) => `
                <button type="button" class="sitem ${state.rarityFilter === rk ? 'is-active' : ''}" data-rf="${rk}">
                  <span class="r-dot" style="background:${RARITY_COLOR[rk]}"></span>
                  <span class="sname">${RARITY_RU[rk]}</span>
                  <span class="scnt mono">${rarityCounts[rk] || 0}</span>
                </button>`).join('')}
            </div>
          </div>

          ${bds.length ? `
          <div class="sbox ${state.collapsed.storeBd ? 'is-collapsed' : ''}">
            <button type="button" class="sbox-h" data-sacc="storeBd">
              <span>Примерка фона NFT</span>
              <span class="sbox-h-r"><span class="mono">${bds.length}</span><span class="sbox-chev">${SVG.chevDown}</span></span>
            </button>
            <div class="sbox-body">
              <div class="slist" style="max-height:240px;">
                <button type="button" class="sitem ${state.storePreviewBd === 'none' ? 'is-active' : ''}" data-sbd="none">
                  <span class="sname">Оригинальный фон</span>
                  <span class="scnt mono">—</span>
                </button>
                ${bds.map((b) => `
                  <button type="button" class="sitem ${state.storePreviewBd === b.id ? 'is-active' : ''}" data-sbd="${esc(b.id)}">
                    <span class="odds-sw" style="background:linear-gradient(135deg,${esc(b.bg1)},${esc(b.bg2)})"></span>
                    <span class="sname">${esc(b.name)}</span>
                    <span class="scnt mono">${b.pct}%</span>
                  </button>`).join('')}
              </div>
            </div>
          </div>` : ''}
        </aside>

        <div style="min-width:0;">
          <div class="topbar-row">
            <div class="h1-wrap">
              <h1 class="h1">${esc(activeTitle)}</h1>
              <span class="h1-meta mono"><b>${fmt(totalRem)}</b> из ${fmt(totalMax)} · от <b>${fmt(floorStars)}</b> ${SVG.star} · первичная продажа</span>
            </div>
            <div class="ctrls">
              <button type="button" class="mob-flt-btn ${state.mobFiltersStore ? 'is-open' : ''}" id="sMobFlt">${SVG.filter}<span>Фильтры</span>${storeFltCnt ? `<span class="mob-flt-cnt mono">${storeFltCnt}</span>` : ''}</button>
              <select class="sel" id="gSort" aria-label="Сортировка">
                <option value="price_desc" ${state.giftSort === 'price_desc' ? 'selected' : ''}>Сначала дорогие</option>
                <option value="price_asc" ${state.giftSort === 'price_asc' ? 'selected' : ''}>Сначала дешёвые</option>
                <option value="scarcity" ${state.giftSort === 'scarcity' ? 'selected' : ''}>По остатку</option>
              </select>
              <div class="vtoggle" role="group" aria-label="Вид">
                <button type="button" class="${state.giftView === 'list' ? 'is-active' : ''}" data-vw="list" title="Список">${SVG.list}</button>
                <button type="button" class="${state.giftView === 'grid' ? 'is-active' : ''}" data-vw="grid" title="Сетка">${SVG.grid}</button>
              </div>
            </div>
          </div>

          ${previewBdObj ? `
            <div class="fchips">
              <button type="button" class="fchip" id="clrStoreBd"><span>Предпросмотр фона: ${esc(previewBdObj.name)} (${previewBdObj.pct}%)</span>${SVG.x}</button>
            </div>` : ''}

          ${list.length === 0 ? `<div class="empty"><h3>Ничего не найдено</h3><p>Сбросьте поиск или выбранные фильтры.</p><button type="button" class="btn sm" id="resetF">Сбросить</button></div>` : (
            state.giftView === 'list' ? `
              <div class="tbl">
                <div class="trow head"><span>Лимитка</span><span class="hide-m">Редкость</span><span class="hide-m">Остаток</span><span class="hide-m">Цена</span><span></span></div>
                ${list.map((g) => `
                  <div class="trow is-click" data-idx="${esc(g.id)}">
                    <div class="titem"><div class="tthumb"><img src="${esc(withAssetV(g.imgUrl))}" alt="" /></div><div class="titem-txt"><div class="titem-title">${esc(g.title)}</div><div class="titem-sub">${esc(g.desc || '')}</div><div class="m-sub-mob">${esc(RARITY_RU[g.rarity] || 'NFT')}${g.maxSupply > 0 ? ` · ${fmt(g.remaining)}/${fmt(g.maxSupply)}` : ''}</div></div></div>
                    <span class="hide-m" style="color:${RARITY_COLOR[g.rarity] || 'var(--muted)'};font-weight:600;font-size:12.4px;">${esc(RARITY_RU[g.rarity] || 'NFT')}</span>
                    <span class="hide-m cell-muted mono">${g.maxSupply > 0 ? `${fmt(g.remaining)}/${fmt(g.maxSupply)}` : 'NFT'}</span>
                    <span class="hide-m cell-price mono">${SVG.star}${fmt(g.price)}</span>
                    <span class="trow-end"><span class="m-price-pill mono">${SVG.star}${fmt(g.price)}</span><span class="chev">${SVG.chev}</span></span>
                  </div>`).join('')}
              </div>` : `
              <div class="grid store-grid">
                ${list.map((g, i) => giftCard(applyBackdropOverride(g, state.storePreviewBd), { idx: g.id, stagger: i, favKey: 'drop:' + g.id })).join('')}
              </div>`
          )}

          <div class="store-note">
            <span>Все <b>9 котиков</b> бесплатные за HerCoins в кликере HerMax — их можно улучшать через рулетку в NFT и выставлять на «Маркет».</span>
            <button type="button" class="btn sm sec" id="stToMkt">К лотам игроков</button>
          </div>
        </div>
      </div>`;

    el.querySelectorAll('[data-sacc]').forEach((b) => { b.onclick = () => { state.collapsed[b.dataset.sacc] = !state.collapsed[b.dataset.sacc]; renderStore(); }; });
    el.querySelectorAll('[data-cf]').forEach((b) => { b.onclick = () => { state.collFilter = b.dataset.cf; renderStore(); }; });
    el.querySelectorAll('[data-rf]').forEach((b) => { b.onclick = () => { state.rarityFilter = b.dataset.rf; renderStore(); }; });
    el.querySelectorAll('[data-sbd]').forEach((b) => { b.onclick = () => { state.storePreviewBd = b.dataset.sbd; renderStore(); }; });
    el.querySelectorAll('[data-vw]').forEach((b) => { b.onclick = () => { state.giftView = b.dataset.vw; renderStore(); }; });
    const csb = $('#clrStoreBd'); if (csb) csb.onclick = () => { state.storePreviewBd = 'none'; renderStore(); };
    const gs = $('#gSearch');
    if (gs) gs.oninput = (e) => { const pos = e.target.selectionStart || 0; state.giftQuery = e.target.value; renderStore(); const n = $('#gSearch'); if (n) { n.focus(); n.setSelectionRange(pos, pos); } };
    const gsc = $('#gSearchClr'); if (gsc) gsc.onclick = () => { state.giftQuery = ''; renderStore(); };
    const cs = $('#cSearch');
    if (cs) cs.oninput = (e) => { const pos = e.target.selectionStart || 0; state.collQuery = e.target.value; renderStore(); const n = $('#cSearch'); if (n) { n.focus(); n.setSelectionRange(pos, pos); } };
    const rf = $('#resetF'); if (rf) rf.onclick = () => { state.collFilter = 'all'; state.rarityFilter = 'all'; state.giftQuery = ''; state.collQuery = ''; state.storePreviewBd = 'none'; renderStore(); };
    $('#gSort').onchange = (e) => { state.giftSort = e.target.value; renderStore(); };
    const smf = $('#sMobFlt'); if (smf) smf.onclick = () => { state.mobFiltersStore = !state.mobFiltersStore; renderStore(); };
    const stm = $('#stToMkt'); if (stm) stm.onclick = () => setTab('market');
    el.querySelectorAll('[data-fav]').forEach((b) => { b.onclick = (e) => { e.stopPropagation(); toggleWatch(b.dataset.fav); }; });
    el.querySelectorAll('[data-idx]').forEach((c) => {
      const g = cat.find((x) => x.id === c.dataset.idx);
      if (!g) return;
      const open = () => openBuyModal(g, state.storePreviewBd);
      c.onclick = open;
      c.onkeydown = (e) => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); open(); } };
    });
  }

  /* =========================================================================
   * 3. USERNAMES (Fragment /usernames 1:1 Pro Upgrade)
   * ========================================================================= */
  async function runUsernameExplore() {
    if (state.unExploring) return;
    state.unExploring = true;
    renderUsernames();
    const pool = state.unLenFilter === 'all'
      ? [...EXPLORE_POOL[3].slice(0, 3), ...EXPLORE_POOL[4].slice(0, 4), ...EXPLORE_POOL[5].slice(0, 3), ...EXPLORE_POOL[6].slice(0, 2)]
      : (EXPLORE_POOL[Number(state.unLenFilter)] || EXPLORE_POOL[4]);
    const picked = [...pool].sort(() => Math.random() - 0.5).slice(0, 8);
    try {
      const results = await Promise.all(picked.map(async (name) => {
        const res = await api('/nft-username/check?q=' + encodeURIComponent(name));
        return { name, ...res };
      }));
      state.unExplore = results.filter((x) => x && x.valid);
    } finally {
      state.unExploring = false;
      if (state.tab === 'usernames') renderUsernames();
    }
  }

  function renderUsernames() {
    const el = $('#viewUsernames');
    const r = state.unCheck;
    const myNfts = state.wallet?.nfts || [];
    const p2pUns = state.market.filter((x) => x.kind === 'nft_username');
    const previewName = (r?.name || state.unQuery || 'maxment').replace(/^@+/, '').toLowerCase();
    const previewInit = (previewName[0] || 'M').toUpperCase();
    const listedLot = r?.listedId ? state.market.find((x) => x.id === r.listedId) : null;

    el.innerHTML = `
      <div class="un-wrap">
        <div class="un-hero">
          <h1>Коллекционные юзернеймы</h1>
          <p>Живая проверка доступности и предпросмотр @ника в профиле HerMax × MaxYou. Закрепление и P2P-торговля строго за HerStars.</p>
          <div class="un-box">
            ${SVG.search}
            <input id="unInp" class="mono" placeholder="Введите @юзернейм (от 3 символов)..." value="${esc(state.unQuery)}" autocomplete="off" />
            ${state.unLoading ? `<span class="un-spin" aria-label="Проверка"></span>` : ''}
            <button type="button" class="btn" id="unChkBtn">Проверить</button>
          </div>
          <div class="un-sugg">
            ${QUICK_UN.map((u) => `<button type="button" class="us-chip mono" data-qu="${u}">@${u}</button>`).join('')}
          </div>
        </div>

        ${r ? `<div class="un-preview">
          <div class="un-tg-mock ${state.unPreviewLight ? 'is-light' : ''}">
            <button type="button" class="un-mock-tgl" id="unMockTgl">${state.unPreviewLight ? 'Тёмная' : 'Светлая'}</button>
            <div class="un-tg-av">${esc(previewInit)}</div>
            <div class="un-tg-link">@${esc(previewName)} <span class="pvrf" style="width:15px;height:15px;">${SVG.check}</span></div>
            <div class="un-tg-sub mono">${esc(previewName)}.maxment</div>
          </div>
          <div style="display:flex;flex-direction:column;gap:8px;text-align:left;">
            <div style="display:flex;align-items:center;gap:8px;flex-wrap:wrap;">
              <strong style="font-size:18px;color:var(--ink);" class="mono">@${esc(previewName)}</strong>
              ${r.valid ? (r.available ? `<span class="badge ok">Свободен</span>` : (listedLot ? `<span class="badge lim">На Маркете</span>` : (r.reserved ? `<span class="badge gold">Резерв</span>` : `<span class="badge sold">Занят</span>`))) : `<span class="badge sold">Неверный формат</span>`}
            </div>
            <span style="font-size:12.8px;color:var(--muted);">
              ${!r.valid ? 'Минимум 3 символа: латиница a-z, цифры 0-9 или _, не может заканчиваться на _'
                : (r.available ? `Свободен — можно закрепить за профилем навсегда. Длина: ${previewName.length} симв.`
                : (listedLot ? `Владелец выставил @${r.name} на P2P Маркет за ${fmt(listedLot.price)} HerStars.`
                : (r.reserved ? 'Зарезервирован экосистемой MAXMENT.' : 'Этот юзернейм уже закреплён за другим аккаунтом.')))}
            </span>
            <div style="display:flex;align-items:center;gap:10px;margin-top:4px;flex-wrap:wrap;">
              ${r.available ? `
                <span class="cprice mono" style="font-size:16px;">${SVG.star}${fmt(r.priceStars)}</span>
                <button type="button" class="btn gold" id="unBuyBtn">Купить @${esc(r.name)}</button>
              ` : ''}
              ${listedLot ? `<button type="button" class="btn" id="unBuyLot">${SVG.star}Купить на Маркете за ${fmt(listedLot.price)}</button>` : ''}
              ${r.valid ? `<button type="button" class="btn sm sec" id="unCopyLink">${SVG.share}Ссылка</button>` : ''}
            </div>
          </div>
        </div>` : ''}

        ${p2pUns.length ? `
          <div class="topbar-row"><h2 class="h1" style="font-size:17px;">NFT-ники на Маркете <span class="mono" style="color:var(--muted);font-size:13px;">${p2pUns.length}</span></h2></div>
          <div class="tbl" style="margin-bottom:22px;">
            <div class="trow head un-cols"><span>Юзернейм</span><span class="hide-m">Цена P2P</span><span class="hide-m">Продавец</span><span></span></div>
            ${p2pUns.map((it, idx) => `
              <div class="trow un-cols is-click" data-p2pun="${idx}">
                <div><div class="un-name mono">${esc(it.label)}</div><div class="un-sub">${esc(String(it.itemId || ''))}.maxment</div></div>
                <div class="hide-m cell-price mono">${SVG.star}${fmt(it.price)}</div>
                <div class="hide-m cell-muted">${esc(it.sellerName || '')}</div>
                <span class="trow-end"><span class="m-price-pill mono">${SVG.star}${fmt(it.price)}</span><span class="chev">${SVG.chev}</span></span>
              </div>`).join('')}
          </div>` : ''}

        <div class="topbar-row" style="margin-top:8px;">
          <h2 class="h1" style="font-size:17px;">Подбор и тарифы</h2>
          <div class="ctrls">
            <div class="cpills">
              ${[['all', 'Все'], ['3', '3 симв.'], ['4', '4 симв.'], ['5', '5 симв.'], ['6', '6+']].map(([k, l]) =>
                `<button type="button" class="cpill ${state.unLenFilter === k ? 'is-active' : ''}" data-ulen="${k}">${l}</button>`
              ).join('')}
            </div>
            <button type="button" class="btn sm sec" id="unExploreBtn" ${state.unExploring ? 'disabled' : ''}>${state.unExploring ? 'Проверяем...' : 'Подобрать свободные'}</button>
          </div>
        </div>

        ${state.unExplore.length ? `
          <div class="tbl" style="margin-bottom:18px;">
            <div class="trow head un-cols"><span>Проверенный ник</span><span class="hide-m">Цена</span><span class="hide-m">Статус</span><span></span></div>
            ${state.unExplore.map((x) => `
              <div class="trow un-cols is-click" data-pickun="${esc(x.name)}">
                <div><div class="un-name mono">@${esc(x.name)}</div><div class="un-sub">${esc(x.name)}.maxment</div></div>
                <div class="hide-m cell-price mono">${SVG.star}${fmt(x.priceStars || nftPriceByLen(x.name))}</div>
                <div class="hide-m">${x.available ? `<span class="badge ok">Свободен</span>` : `<span class="badge sold">Занят</span>`}</div>
                <span class="trow-end"><span class="m-price-pill mono">${SVG.star}${fmt(x.priceStars || nftPriceByLen(x.name))}</span><span class="chev">${SVG.chev}</span></span>
              </div>`).join('')}
          </div>` : ''}

        <div class="tbl">
          <div class="trow head un-cols"><span>Категория</span><span class="hide-m">Минимальная цена</span><span class="hide-m">Длина</span><span></span></div>
          ${[['@xxx', 'xxx.maxment', '500', '3 символа', '3'], ['@xxxx', 'xxxx.maxment', '200', '4 символа', '4'], ['@xxxxx', 'xxxxx.maxment', '100', '5 символов', '5'], ['@xxxxxx', 'xxxxxx.maxment', '50', '6+ символов', '6']].map(([ex, sub, pr, len, lk]) => `
            <div class="trow un-cols is-click" data-tierlen="${lk}">
              <div><div class="un-name mono">${ex}</div><div class="un-sub">${sub}</div></div>
              <div class="hide-m cell-price mono">${SVG.star}${pr}</div>
              <div class="hide-m cell-muted">${len}</div>
              <span class="chev">${SVG.chev}</span>
            </div>`).join('')}
        </div>

        ${state.session && myNfts.length ? `
          <div class="topbar-row" style="margin-top:24px;"><h2 class="h1" style="font-size:17px;">Мои NFT-ники <span class="cnt mono" style="color:var(--muted);font-size:13px;">${myNfts.length}</span></h2></div>
          <div class="tbl">
            ${myNfts.map((n) => {
              const eq = n.name === (state.wallet?.activeNftUn || '').toLowerCase();
              return `
                <div class="trow two-cols">
                  <div>
                    <div class="un-name mono" style="color:${eq ? 'var(--link)' : 'var(--ink)'}">@${esc(n.displayName || n.name)}</div>
                    <div class="un-sub" style="color:var(--muted);">${eq ? 'Активен в профиле' : (n.listedId ? 'На маркете' : 'В наличии')}${n.noSearch ? ' · скрыт из поиска' : ''}</div>
                  </div>
                  <div style="display:flex;gap:6px;flex-wrap:wrap;justify-content:flex-end;">
                    ${!eq ? `<button type="button" class="btn sm sec" data-eq="${esc(n.name)}">Надеть</button>` : ''}
                    ${!n.listedId
                      ? `<button type="button" class="btn sm" data-lnft="${esc(n.name)}">Продать</button>`
                      : `<button type="button" class="btn sm danger" data-cnft="${esc(n.listedId)}">Снять</button>`}
                  </div>
                </div>`;
            }).join('')}
          </div>` : ''}
      </div>`;

    const doCheck = async (val, keepFocus = false) => {
      const q = String(val ?? $('#unInp')?.value ?? '').trim().replace(/^@+/, '');
      state.unQuery = q;
      if (!q) { state.unCheck = null; state.unLoading = false; renderUsernames(); return; }
      if (q.length < 3) { state.unCheck = { valid: false, available: false, name: q }; state.unLoading = false; renderUsernames(); return; }
      state.unLoading = true;
      const curPos = keepFocus ? ($('#unInp')?.selectionStart || q.length) : null;
      const res = await api('/nft-username/check?q=' + encodeURIComponent(q));
      if (state.unQuery !== q) return;
      state.unLoading = false;
      state.unCheck = res;
      renderUsernames();
      if (keepFocus) {
        const inp = $('#unInp');
        if (inp) { inp.focus(); inp.setSelectionRange(curPos, curPos); }
      }
    };

    const inp = $('#unInp');
    if (inp) {
      inp.oninput = (e) => {
        const val = e.target.value.trim().replace(/^@+/, '');
        state.unQuery = val;
        clearTimeout(unDebounce);
        if (val.length >= 3) {
          unDebounce = setTimeout(() => doCheck(val, true), 280);
        }
      };
      inp.onkeydown = (e) => { if (e.key === 'Enter') { clearTimeout(unDebounce); doCheck(); } };
    }
    $('#unChkBtn').onclick = () => { clearTimeout(unDebounce); doCheck(); };
    el.querySelectorAll('[data-qu]').forEach((b) => { b.onclick = () => doCheck(b.dataset.qu); });
    el.querySelectorAll('[data-pickun]').forEach((row) => { row.onclick = () => doCheck(row.dataset.pickun); });
    el.querySelectorAll('[data-p2pun]').forEach((row) => { row.onclick = () => openMarketModal(p2pUns[Number(row.dataset.p2pun)]); });
    el.querySelectorAll('[data-ulen]').forEach((b) => { b.onclick = () => { state.unLenFilter = b.dataset.ulen; runUsernameExplore(); }; });
    el.querySelectorAll('[data-tierlen]').forEach((row) => { row.onclick = () => { state.unLenFilter = row.dataset.tierlen; runUsernameExplore(); }; });
    const exBtn = $('#unExploreBtn'); if (exBtn) exBtn.onclick = runUsernameExplore;
    const tgl = $('#unMockTgl'); if (tgl) tgl.onclick = () => { state.unPreviewLight = !state.unPreviewLight; renderUsernames(); };
    const cpL = $('#unCopyLink'); if (cpL) cpL.onclick = () => copyText(`${location.origin}${location.pathname}?tab=usernames&un=${encodeURIComponent(previewName)}`, 'Ссылка на проверку скопирована');
    const bl = $('#unBuyLot'); if (bl && listedLot) bl.onclick = () => openMarketModal(listedLot);
    const bb = $('#unBuyBtn');
    if (bb && r?.available) bb.onclick = async () => {
      if (!state.session) return openBindModal('bind');
      const res = await api('/nft-username/buy', { method: 'POST', body: { uid: state.session.uid, name: r.name } });
      if (!res.ok) return toast(errMsg(res), 'err');
      toast(`@${r.name} закреплён за вашим аккаунтом!`, 'ok'); state.unCheck = null; await refreshWallet(); renderUsernames();
    };
    el.querySelectorAll('[data-eq]').forEach((b) => b.onclick = async () => {
      const res = await api('/nft-username/equip', { method: 'POST', body: { uid: state.session.uid, name: b.dataset.eq } });
      if (!res.ok) return toast(errMsg(res), 'err');
      toast(`Активирован @${b.dataset.eq}`, 'ok'); await refreshWallet(); renderUsernames();
    });
    el.querySelectorAll('[data-lnft]').forEach((b) => b.onclick = () => openListModal('nft_username', b.dataset.lnft, '@' + b.dataset.lnft, true));
    el.querySelectorAll('[data-cnft]').forEach((b) => b.onclick = async () => {
      const res = await api('/market/cancel', { method: 'POST', body: { uid: state.session.uid, listingId: b.dataset.cnft } });
      if (!res.ok) return toast(errMsg(res), 'err');
      toast('Лот снят с Маркета', 'ok'); await refreshAll();
    });
  }

  /* =========================================================================
   * 4. STARS (Fragment /stars 2-card centered layout + live clickable unlocks)
   * ========================================================================= */
  function buildUnlockHtml(budget) {
    const ug = siteCatalog().filter((g) => g.price <= budget).sort((a, c) => c.price - a.price).slice(0, 4);
    const um = state.market.filter((m) => m.currency === 'stars' && Number(m.price || 0) <= budget).sort((a, c) => c.price - a.price).slice(0, 2);
    const uu = budget >= 500 ? '3-симв. @xxx' : budget >= 200 ? '4-симв. @xxxx' : budget >= 100 ? '5-симв. @xxxxx' : budget >= 50 ? '6+ симв. @xxxxxx' : 'от 50 Stars для @ника';
    return `
      <button type="button" class="unlock-row" data-uact="un">
        <span style="width:28px;height:28px;border-radius:7px;background:var(--blue-soft);color:var(--link);display:grid;place-items:center;font-weight:800;flex-shrink:0;">@</span>
        <b>NFT-юзернейм: ${uu}</b>
        <span class="chev">${SVG.chev}</span>
      </button>
      ${um.map((m) => `
        <button type="button" class="unlock-row" data-ulot="${esc(m.id)}">
          ${m.imgUrl ? `<img src="${esc(withAssetV(m.imgUrl))}" alt="" />` : `<span style="width:28px;height:28px;border-radius:7px;background:var(--blue-soft);color:var(--link);display:grid;place-items:center;font-weight:800;">@</span>`}
          <b>${esc(m.label)}${m.serial ? ` #${fmt(m.serial)}` : ''} · Маркет</b>
          <span class="mono" style="color:var(--link);font-weight:700;">${fmt(m.price)}</span>
        </button>`).join('')}
      ${ug.length ? ug.map((g) => `
        <button type="button" class="unlock-row" data-ugift="${esc(g.id)}">
          <img src="${esc(withAssetV(g.imgUrl))}" alt="" />
          <b>${esc(g.title)} · Лимитка</b>
          <span class="mono" style="color:var(--link);font-weight:700;">${fmt(g.price)}</span>
        </button>`).join('') : `<div class="unlock-row"><b>Выберите от 50 Stars, чтобы открыть 3D-лимитки</b></div>`}`;
  }

  function renderStars() {
    const el = $('#viewStars');
    const budget = Number(state.starsCalc || 100);
    const curStars = state.wallet ? Number(state.wallet.stars || 0) : null;

    el.innerHTML = `
      <div class="stars-grid">
        <div class="st-card">
          <div class="st-ico">${SVG.starLg}</div>
          <h2>HerStars</h2>
          <p>Пополнение баланса для покупок на Маркете, 3D-лимиток и NFT-юзернеймов через официального бота @${esc(state.botUsername)}.</p>
          <div class="pkg-grid">
            ${state.starsPackages.map((n) => `
              <button type="button" class="pkg ${budget === n ? 'is-active' : ''}" data-pkg="${n}">
                <strong class="mono">${SVG.star}${fmt(n)}</strong>
                <span>Stars</span>
              </button>`).join('')}
          </div>
          <input type="range" min="25" max="1000" step="25" value="${budget}" class="calc-range" id="stRange" aria-label="Бюджет HerStars" />
          ${curStars !== null ? `
            <div class="st-bal mono" id="stBalBox">
              <span>После пополнения</span>
              <strong style="color:var(--link);">${fmt(curStars)} → ${fmt(curStars + budget)} Stars</strong>
            </div>` : ''}
          <button type="button" class="btn lg" style="width:100%;" id="stPayBtn">Купить ${fmt(budget)} HerStars</button>
        </div>

        <div class="st-card" style="justify-content:flex-start;">
          <div class="st-ico">${SVG.boltLg}</div>
          <h2 id="stTitle">Доступно за ${fmt(budget)} Stars</h2>
          <p>Нажмите на любой лот или лимитку ниже, чтобы перейти сразу к покупке.</p>
          <div class="unlock-list" id="stUnlockList">${buildUnlockHtml(budget)}</div>
        </div>
      </div>

      <div class="st-steps">
        <div class="st-step"><span class="st-step-n mono">01</span><strong>Выберите пакет</strong><span>От 25 до 1 000 HerStars на баланс аккаунта.</span></div>
        <div class="st-step"><span class="st-step-n mono">02</span><strong>Оплатите в @${esc(state.botUsername)}</strong><span>Официальный счёт Telegram Stars (XTR).</span></div>
        <div class="st-step"><span class="st-step-n mono">03</span><strong>Мгновенное зачисление</strong><span>Баланс обновится на сайте и в HerMax автоматически.</span></div>
      </div>`;

    const bindUnlockClicks = () => {
      const box = $('#stUnlockList');
      if (!box) return;
      box.querySelectorAll('[data-uact="un"]').forEach((b) => b.onclick = () => setTab('usernames'));
      box.querySelectorAll('[data-ugift]').forEach((b) => {
        const g = siteCatalog().find((x) => x.id === b.dataset.ugift);
        if (g) b.onclick = () => openBuyModal(g);
      });
      box.querySelectorAll('[data-ulot]').forEach((b) => {
        const m = state.market.find((x) => x.id === b.dataset.ulot);
        if (m) b.onclick = () => openMarketModal(m);
      });
    };

    const pay = async (amt) => {
      if (!state.session) return openBindModal('bind');
      // Snap to nearest valid server package if slider landed between packages
      const pkgs = state.starsPackages;
      const validPkg = pkgs.includes(Number(amt)) ? Number(amt) : pkgs.reduce((a, b) => Math.abs(b - amt) < Math.abs(a - amt) ? b : a, pkgs[0]);
      const res = await api('/stars/create-topup', { method: 'POST', body: { uid: state.session.uid, stars: validPkg } });
      if (!res.ok) return toast(errMsg(res), 'err');
      window.open(res.botUrl, '_blank', 'noopener,noreferrer');
      toast(`Счёт на ${fmt(validPkg)} Stars открыт в @${state.botUsername}`, 'ok');
    };

    const updateStarsDynamic = (val) => {
      const b = Number(val);
      state.starsCalc = b;
      el.querySelectorAll('[data-pkg]').forEach((p) => p.classList.toggle('is-active', Number(p.dataset.pkg) === b));
      const rng = $('#stRange'); if (rng && Number(rng.value) !== b) rng.value = String(b);
      const pkgs = state.starsPackages;
      const payAmt = pkgs.includes(b) ? b : pkgs.reduce((a, c) => Math.abs(c - b) < Math.abs(a - b) ? c : a, pkgs[0]);
      const payBtn = $('#stPayBtn'); if (payBtn) payBtn.textContent = `Купить ${fmt(payAmt)} HerStars`;
      const ttl = $('#stTitle'); if (ttl) ttl.textContent = `Доступно за ${fmt(b)} Stars`;
      const balBox = $('#stBalBox');
      if (balBox && curStars !== null) balBox.querySelector('strong').textContent = `${fmt(curStars)} → ${fmt(curStars + payAmt)} Stars`;
      const list = $('#stUnlockList');
      if (list) { list.innerHTML = buildUnlockHtml(b); bindUnlockClicks(); }
    };

    bindUnlockClicks();
    el.querySelectorAll('[data-pkg]').forEach((b) => { b.onclick = () => updateStarsDynamic(b.dataset.pkg); });
    $('#stRange').oninput = (e) => updateStarsDynamic(e.target.value);
    $('#stPayBtn').onclick = () => pay(state.starsCalc || budget);
  }

  /* =========================================================================
   * 5. PROFILE VAULT (Telegram @durov Orbital + Getgems Valuation & Manager)
   * ========================================================================= */
  function estimatePortfolioStars(gifts, nftNames) {
    const catMap = Object.fromEntries(state.catalog.map((c) => [c.id, c]));
    let total = 0;
    for (const g of gifts) {
      const def = catMap[g.giftId];
      if (def && def.currency === 'stars') total += Number(def.price || 0);
      else if (g.upgraded || g.isNft) {
        total += isBlackBg(g) ? 150 : (g.rarity === 'legendary' ? 80 : 35);
      }
    }
    for (const n of nftNames) total += nftPriceByLen(n);
    return total;
  }

  function renderProfile() {
    const el = $('#viewProfile');
    const isSelf = state.session && String(state.profileUid) === String(state.session.uid);
    const lookupBar = `
      <div class="prof-bar">
        <div class="prof-lookup">
          ${SVG.search}
          <input id="profIdInp" class="mono" inputmode="numeric" placeholder="Открыть витрину по ID..." value="" />
          <button type="button" class="btn xs" id="profIdGo">Открыть</button>
        </div>
        <div style="display:flex;gap:6px;flex-wrap:wrap;">
          ${state.session && !isSelf ? `<button type="button" class="btn sm sec" id="profMine">Мой профиль</button>` : ''}
          ${!state.session ? `<button type="button" class="btn sm" id="profBindTop">Привязать аккаунт</button>` : ''}
        </div>
      </div>`;

    const bindLookupBar = () => {
      const goLookup = () => {
        const uid = String($('#profIdInp')?.value || '').replace(/[^0-9-]/g, '');
        if (!uid) return toast('Введите числовой ID профиля', 'err');
        state.profileUid = uid;
        syncUrl();
        loadProfile(uid);
      };
      const gbtn = $('#profIdGo'); if (gbtn) gbtn.onclick = goLookup;
      const ginp = $('#profIdInp'); if (ginp) ginp.onkeydown = (e) => { if (e.key === 'Enter') goLookup(); };
      const pm = $('#profMine'); if (pm) pm.onclick = () => { state.profileUid = state.session.uid; syncUrl(); loadProfile(state.session.uid); };
      const pbt = $('#profBindTop'); if (pbt) pbt.onclick = () => openBindModal('bind');
    };

    if (!state.profileUid) {
      el.innerHTML = `
        ${lookupBar}
        <div class="empty" style="max-width:480px;margin:32px auto;">
          <h3>Профиль и витрина подарков</h3>
          <p>Привяжите аккаунт кодом из HerMax (или MaxYou), чтобы управлять орбитой, улучшать подарки в NFT и выставлять их на Маркет — либо откройте любую витрину по ID.</p>
          <div style="display:flex;gap:8px;justify-content:center;flex-wrap:wrap;">
            <button type="button" class="btn" id="pb1">Привязать аккаунт</button>
            <button type="button" class="btn sec" id="pb2">Открыть по ID</button>
          </div>
        </div>`;
      bindLookupBar();
      $('#pb1').onclick = () => openBindModal('bind');
      $('#pb2').onclick = () => openBindModal('view');
      return;
    }

    const d = state.profileData;
    if (!d) {
      el.innerHTML = `${lookupBar}<div class="skel" style="height:260px;margin-bottom:14px;"></div><div class="grid tight">${Array.from({ length: 12 }, () => `<div class="skel" style="aspect-ratio:1/1;"></div>`).join('')}</div>`;
      bindLookupBar();
      return;
    }

    const gifts = isSelf && state.wallet?.gifts?.length ? state.wallet.gifts : (d.gifts || []);
    const orbit = pickDistinctOrbit(gifts, d.pinnedGifts || gifts.filter((g) => g.pinned));
    const orbitInstIds = new Set((d.pinnedGifts || []).slice(0, 6).map((g) => g.id));
    const pq = (state.profileQuery || '').trim().toLowerCase();

    let shown = gifts.filter((g) => {
      if (state.profileColl === 'nft' && !(g.upgraded || g.isNft)) return false;
      if (state.profileColl === 'regular' && (g.upgraded || g.isNft)) return false;
      if (state.profileColl === 'black' && !isBlackBg(g)) return false;
      if (state.profileColl === 'limited' && !(Number(g.maxSupply || 0) > 0)) return false;
      if (state.profileColl === 'orbit' && !(orbitInstIds.has(g.id) || g.pinned)) return false;
      if (state.profileColl === 'listed' && !g.listedId) return false;
      if (pq && !(`${g.title || ''} ${g.backdropName || ''} ${g.modelName || ''} #${g.serial || ''}`.toLowerCase().includes(pq))) return false;
      return true;
    });
    if (state.profileSort === 'rare') {
      shown = [...shown].sort((a, b) => (RARITY_RANK[b.rarity] || 0) - (RARITY_RANK[a.rarity] || 0) || (a.serial || 9999) - (b.serial || 9999));
    } else if (state.profileSort === 'serial') {
      shown = [...shown].sort((a, b) => (a.serial || 999999) - (b.serial || 999999));
    }

    const blackCnt = d.blackCount ?? gifts.filter((g) => isBlackBg(g)).length;
    const allNftsList = (isSelf && state.wallet?.nfts?.length)
      ? state.wallet.nfts.map((n) => n.displayName || n.name)
      : [d.activeNftUn, ...(d.extraNfts || [])].filter(Boolean);
    const extraNfts = (isSelf && state.wallet?.nfts?.length)
      ? state.wallet.nfts.filter((n) => n.name !== (d.activeNftUn || '').toLowerCase()).map((n) => n.displayName || n.name)
      : (d.extraNfts || []);
    const userLots = state.market.filter((m) => String(m.sellerPublicId || '') === String(d.publicId || ''));
    const estVal = estimatePortfolioStars(gifts, allNftsList);
    const name = d.displayName || d.activeNftUn || (d.publicId || 'Участник MAXMENT');
    const initial = (name.replace(/^@/, '')[0] || 'M').toUpperCase();
    const wornImg = orbit[0] ? giftImg(orbit[0]) : '';
    const glow = orbit[0]?.accent ? rgba(orbit[0].accent, 0.30) : 'rgba(36,129,204,0.24)';
    const pavHtml = d.avatarUrl ? `<img src="${esc(d.avatarUrl)}" alt="" onerror="this.remove();" />` : esc(initial);

    const explicitPinCnt = gifts.filter((g) => g.pinned).length;
    el.innerHTML = `
      ${lookupBar}
      <div class="prof-hero" style="--p-glow:${glow}">
        <div class="orbit-box">
          <div class="pav">${pavHtml}</div>
          ${orbit.map((g, i) => `<button type="button" class="og og-${i}" data-o="${i}" title="${esc(g.title)}"><img src="${esc(giftImg(g))}" alt="" /></button>`).join('')}
        </div>
        <div class="pname-line">
          <h1 class="pname">${esc(name)}</h1>
          ${wornImg ? `<img class="pworn" src="${esc(wornImg)}" alt="" />` : ''}
          ${d.activeNftUn ? `<span class="pvrf" title="NFT-юзернейм">${SVG.check}</span>` : ''}
        </div>
        ${d.activeNftUn ? `
          <div class="pmeta-un">
            <button type="button" class="main-un" data-copy="@${esc(d.activeNftUn)}">@${esc(d.activeNftUn)}</button>
            ${extraNfts.length ? `<br />а также ${extraNfts.map((n) => `<button type="button" class="u" data-copy="@${esc(n)}">@${esc(n)}</button>`).join(', ')}` : ''}
          </div>` : ''}
        <div class="pstats mono">
          <span class="pstat"><span class="lvl-badge">${fmt(d.giftCount ?? gifts.length)}</span><span>${esc(d.publicId || 'MAXMENT')}</span></span>
          ${blackCnt > 0 ? `<span class="pstat">Onyx Black <strong>${fmt(blackCnt)}</strong></span>` : ''}
          <span class="pstat">NFT-ники <strong>${fmt(isSelf ? (state.wallet?.nfts?.length || 0) : (d.nftCount || 0))}</strong></span>
          ${estVal > 0 ? `<span class="pstat" title="Ориентировочная оценка по минимальным ценам лимиток и ников">Оценка <strong>${SVG.star}${fmt(estVal)}</strong></span>` : ''}
          ${isSelf && state.wallet ? `<span class="pstat">Баланс <strong style="color:var(--link);">${SVG.star}${fmt(state.wallet.stars)}</strong></span>` : ''}
        </div>
        <div class="pacts">
          ${isSelf ? `
            ${gifts.length ? `<button type="button" class="btn sec" id="pOrbitEdit">${SVG.edit}Орбита · ${Math.min(6, explicitPinCnt)}/6</button>` : ''}
            <button type="button" class="btn" id="pTopUp">${SVG.star}Пополнить Stars</button>
            <button type="button" class="btn sec" id="pShare">${SVG.share}Поделиться</button>
            <button type="button" class="btn sec" id="pOut">Отвязать</button>
          ` : `
            <button type="button" class="btn" id="pGift">Подарить</button>
            <button type="button" class="btn sec" id="pShare">${SVG.share}Поделиться</button>
          `}
        </div>
      </div>

      <div class="tg-tabs">
        <div class="tg-tabs-l">
          <button type="button" class="tgtab ${state.profileSubTab === 'gifts' ? 'is-active' : ''}" data-pt="gifts">Подарки ${fmt(d.giftCount ?? gifts.length)}</button>
          <button type="button" class="tgtab ${state.profileSubTab === 'nfts' ? 'is-active' : ''}" data-pt="nfts">NFT-ники ${fmt(allNftsList.length)}</button>
          <button type="button" class="tgtab ${state.profileSubTab === 'lots' ? 'is-active' : ''}" data-pt="lots">На продаже ${fmt(userLots.length)}</button>
          ${isSelf ? `<button type="button" class="tgtab ${state.profileSubTab === 'tx' ? 'is-active' : ''}" data-pt="tx">Операции</button>` : ''}
        </div>
        ${state.profileSubTab === 'gifts' && gifts.length ? `
          <div class="cpills">
            <input id="profSearch" class="sel" style="height:28px;width:144px;font-size:11.8px;" placeholder="Поиск подарка..." value="${esc(state.profileQuery)}" />
            ${[['all', 'Все'], ['nft', 'NFT'], ['regular', 'Обычные'], ...(blackCnt > 0 ? [['black', 'Onyx']] : []), ['limited', 'Лимитки'], ['orbit', 'Орбита']].map(([k, l]) =>
              `<button type="button" class="cpill ${state.profileColl === k ? 'is-active' : ''}" data-cp="${k}">${l}</button>`
            ).join('')}
            <select class="sel" id="profSort" style="height:28px;font-size:11.8px;padding:0 8px;">
              <option value="rare" ${state.profileSort === 'rare' ? 'selected' : ''}>Сначала редкие</option>
              <option value="new" ${state.profileSort === 'new' ? 'selected' : ''}>Сначала новые</option>
              <option value="serial" ${state.profileSort === 'serial' ? 'selected' : ''}>По номеру #</option>
            </select>
          </div>` : ''}
      </div>

      ${state.profileSubTab === 'tx' && isSelf ? renderTx()
        : state.profileSubTab === 'nfts' ? renderProfileNfts(isSelf, allNftsList, d.activeNftUn)
        : state.profileSubTab === 'lots' ? renderProfileLots(userLots)
        : (shown.length === 0 ? `<div class="empty"><h3>Подарков не найдено</h3><p>Попробуйте сбросить фильтр или выберите другую категорию.</p></div>` : `
          <div class="grid tight">${shown.map((g, i) => giftCard(g, { idx: i, stagger: i, flush: true, pinned: orbitInstIds.has(g.id) || Boolean(g.pinned) })).join('')}</div>`)}
    `;

    bindLookupBar();
    el.querySelectorAll('[data-copy]').forEach((b) => { b.onclick = () => copyText(b.dataset.copy, `Скопировано: ${b.dataset.copy}`); });
    el.querySelectorAll('[data-o]').forEach((b) => { b.onclick = () => openGiftModal(orbit[Number(b.dataset.o)], isSelf, d.activeNftUn, d.uid); });
    el.querySelectorAll('[data-pt]').forEach((b) => { b.onclick = () => { state.profileSubTab = b.dataset.pt; renderProfile(); }; });
    el.querySelectorAll('[data-cp]').forEach((b) => { b.onclick = () => { state.profileColl = b.dataset.cp; renderProfile(); }; });
    el.querySelectorAll('[data-txf]').forEach((b) => { b.onclick = () => { state.txFilter = b.dataset.txf; renderProfile(); }; });
    const prq = $('#profSearch');
    if (prq) prq.oninput = (e) => { const pos = e.target.selectionStart || 0; state.profileQuery = e.target.value; renderProfile(); const n = $('#profSearch'); if (n) { n.focus(); n.setSelectionRange(pos, pos); } };
    const ps = $('#profSort'); if (ps) ps.onchange = (e) => { state.profileSort = e.target.value; renderProfile(); };
    el.querySelectorAll('.card[data-idx]').forEach((c) => { c.onclick = () => openGiftModal(shown[Number(c.dataset.idx)], isSelf, d.activeNftUn, d.uid); });
    el.querySelectorAll('[data-plot]').forEach((r) => { r.onclick = () => openMarketModal(userLots[Number(r.dataset.plot)]); });
    el.querySelectorAll('[data-peq]').forEach((b) => b.onclick = async () => {
      const res = await api('/nft-username/equip', { method: 'POST', body: { uid: state.session.uid, name: b.dataset.peq } });
      if (!res.ok) return toast(errMsg(res), 'err');
      toast(`Активирован @${b.dataset.peq}`, 'ok'); await refreshWallet(); await loadProfile(state.session.uid);
    });
    el.querySelectorAll('[data-psell]').forEach((b) => b.onclick = () => openListModal('nft_username', b.dataset.psell, '@' + b.dataset.psell, true));
    const oe = $('#pOrbitEdit'); if (oe) oe.onclick = () => openOrbitEditorModal(gifts, d);
    const sh = $('#pShare'); if (sh) sh.onclick = () => copyText(`${location.origin}${location.pathname}?uid=${d.uid}`, 'Ссылка на профиль скопирована');
    const tu = $('#pTopUp'); if (tu) tu.onclick = () => setTab('stars');
    const lo = $('#pOut'); if (lo) lo.onclick = async () => { await api('/link/revoke', { method: 'POST' }); saveSession(null); state.wallet = null; renderWallet(); renderProfile(); toast('Аккаунт отвязан', 'ok'); };
    const pg = $('#pGift'); if (pg) pg.onclick = () => setTab('store');
  }

  function renderProfileNfts(isSelf, names, activeUn) {
    if (!names.length) return `<div class="empty"><h3>NFT-юзернеймов пока нет</h3><p>Короткие коллекционные @ники можно закрепить в разделе «Юзернеймы».</p></div>`;
    const walletNfts = isSelf ? (state.wallet?.nfts || []) : [];
    const activeLower = String(activeUn || '').toLowerCase();
    return `<div class="tbl">${names.map((dn) => {
      const clean = String(dn || '').toLowerCase();
      const rec = walletNfts.find((x) => x.name === clean);
      const eq = clean === activeLower;
      return `
        <div class="trow two-cols">
          <div>
            <div class="un-name mono" style="color:${eq ? 'var(--link)' : 'var(--ink)'}">@${esc(dn)}</div>
            <div class="un-sub" style="color:var(--muted);">${eq ? 'Активен в профиле' : (rec?.listedId ? 'На Маркете' : `Оценка ${fmt(nftPriceByLen(dn))} Stars`)}</div>
          </div>
          <div style="display:flex;gap:6px;flex-wrap:wrap;justify-content:flex-end;">
            <button type="button" class="btn sm sec" data-copy="@${esc(dn)}">Копировать</button>
            ${isSelf && rec && !eq ? `<button type="button" class="btn sm sec" data-peq="${esc(rec.name)}">Надеть</button>` : ''}
            ${isSelf && rec && !rec.listedId ? `<button type="button" class="btn sm" data-psell="${esc(rec.name)}">Продать</button>` : ''}
          </div>
        </div>`;
    }).join('')}</div>`;
  }

  function renderProfileLots(lots) {
    if (!lots.length) return `<div class="empty"><h3>Активных лотов нет</h3><p>Выставленные на P2P Маркет NFT-подарки и юзернеймы отображаются здесь.</p></div>`;
    return `<div class="tbl">
      <div class="trow head"><span>Лот</span><span class="hide-m">Фон</span><span class="hide-m">Редкость</span><span class="hide-m">Цена</span><span></span></div>
      ${lots.map((it, i) => `
        <div class="trow is-click" data-plot="${i}">
          <div class="titem">${it.imgUrl ? `<div class="tthumb"><img src="${esc(withAssetV(it.imgUrl))}" alt="" /></div>` : `<div class="tthumb" style="color:var(--link);font-weight:800;">@</div>`}<div class="titem-txt"><div class="titem-title">${esc(it.label)}${it.serial ? ` #${fmt(it.serial)}` : ''}</div><div class="m-sub-mob">${esc(it.backdropName || RARITY_RU[it.rarity] || 'NFT')}</div></div></div>
          <span class="hide-m cell-bd">${it.backdropBg1 ? `<span class="odds-sw" style="background:linear-gradient(135deg,${esc(it.backdropBg1)},${esc(it.backdropBg2 || it.backdropBg1)})"></span>` : ''}${esc(it.backdropName || '—')}</span>
          <span class="hide-m cell-muted">${esc(RARITY_RU[it.rarity] || 'NFT')}</span>
          <span class="hide-m cell-price mono">${SVG.star}${fmt(it.price)}</span>
          <span class="trow-end"><span class="m-price-pill mono">${SVG.star}${fmt(it.price)}</span><span class="chev">${SVG.chev}</span></span>
        </div>`).join('')}
    </div>`;
  }

  function renderTx() {
    const allTx = state.wallet?.tx || [];
    const tx = state.txFilter === 'all' ? allTx : allTx.filter((t) => t.currency === state.txFilter);
    return `
      <div style="display:flex;gap:6px;margin-bottom:10px;">
        ${[['all', 'Все'], ['stars', 'HerStars'], ['coins', 'HerCoins']].map(([k, l]) =>
          `<button type="button" class="cpill ${state.txFilter === k ? 'is-active' : ''}" data-txf="${k}">${l}</button>`
        ).join('')}
      </div>
      ${!tx.length ? `<div class="empty"><p>Операций в этой категории пока нет.</p></div>` : `
        <div class="tbl">${tx.map((t) => {
          const st = t.currency === 'stars';
          const amt = Number(t.amount || 0);
          return `<div class="trow two-cols">
            <div>
              <div style="font-weight:500;color:var(--ink);">${esc(t.note || t.type)}</div>
              ${t.ts ? `<div style="font-size:11.2px;color:var(--muted);">${esc(relTime(t.ts))}</div>` : ''}
            </div>
            <span class="cell-price mono" style="color:${amt > 0 ? 'var(--green)' : (st ? 'var(--link)' : 'var(--gold-ink)')}">${amt > 0 ? '+' : ''}${fmt(amt)}${st ? SVG.star : SVG.coin}</span>
          </div>`;
        }).join('')}</div>`}`;
  }

  /* =========================================================================
   * COMMAND PALETTE (Keyboard Up/Down/Enter/Esc + Quick Actions)
   * ========================================================================= */
  function openCmdk() {
    const root = $('#cmdkRoot');
    root.hidden = false;
    root.innerHTML = `
      <div class="cmdk">
        <div class="cmdk-in">
          ${SVG.search}
          <input id="cmdkInp" placeholder="Лот, лимитка, @юзернейм, ID профиля или раздел..." autocomplete="off" />
          <button type="button" class="icon-btn" style="width:28px;height:28px;" data-cmdk-close>${SVG.x}</button>
        </div>
        <div class="cmdk-list" id="cmdkList"></div>
        <div class="cmdk-foot mono"><span>↑↓ навигация · Enter открыть</span><span>Esc закрыть</span></div>
      </div>`;
    const inp = $('#cmdkInp');
    const list = $('#cmdkList');
    let selIdx = 0;
    let actions = [];

    const renderList = () => {
      const q = (inp.value || '').trim().toLowerCase();
      actions = [];
      const rows = [];
      const addRow = (html, fn) => {
        const idx = actions.length;
        actions.push(fn);
        rows.push(`<button type="button" class="cmdk-row ${idx === selIdx ? 'is-sel' : ''}" data-cidx="${idx}">${html}</button>`);
      };

      if (/^\d{4,20}$/.test(q)) {
        addRow(`${SVG.search}<b>Открыть профиль ID ${esc(q)}</b><span class="sub">Витрина</span>`, () => {
          closeCmdk(); state.profileUid = q; setTab('profile', { uid: q, force: true });
        });
      }
      if (/^@?[a-z0-9_]{3,24}$/i.test(q)) {
        const clean = q.replace(/^@/, '');
        addRow(`<strong style="color:var(--link);width:26px;text-align:center;">@</strong><b>Проверить @${esc(clean)}</b><span class="sub">NFT-ник</span>`, async () => {
          closeCmdk(); state.unQuery = clean; state.unCheck = await api('/nft-username/check?q=' + encodeURIComponent(clean)); setTab('usernames');
        });
      }
      const p2pMatches = state.market.filter((it) => it.currency === 'stars' && (!q || `${it.label || ''} ${it.backdropName || ''} ${it.sellerName || ''}`.toLowerCase().includes(q))).slice(0, 5);
      for (const it of p2pMatches) {
        addRow(`${it.imgUrl ? `<img src="${esc(withAssetV(it.imgUrl))}" alt="" />` : `<strong style="color:var(--link);width:26px;text-align:center;">@</strong>`}<b>${esc(it.label)}${it.serial > 0 ? ` #${fmt(it.serial)}` : ''}</b><span class="sub mono">${fmt(it.price)} Stars · Маркет</span>`, () => {
          closeCmdk(); openMarketModal(it);
        });
      }
      const matched = siteCatalog().filter((g) => !q || `${g.title || ''} ${g.id || ''}`.toLowerCase().includes(q)).slice(0, 4);
      for (const g of matched) {
        addRow(`<img src="${esc(withAssetV(g.imgUrl))}" alt="" /><b>${esc(g.title)}</b><span class="sub mono">${fmt(g.price)} Stars · Лимитка</span>`, () => {
          closeCmdk(); openBuyModal(g);
        });
      }
      const quickCmds = [
        { k: 'маркет p2p', title: 'Перейти в Маркет (лоты игроков)', sub: 'Раздел', fn: () => { closeCmdk(); setTab('market'); } },
        { k: 'лимитки дропы', title: 'Перейти в Лимитки', sub: 'Раздел', fn: () => { closeCmdk(); setTab('store'); } },
        { k: 'юзернеймы ники @', title: 'Перейти в Юзернеймы', sub: 'Раздел', fn: () => { closeCmdk(); setTab('usernames'); } },
        { k: 'звёзды звезды stars пополнить', title: 'Пополнить HerStars', sub: 'Раздел', fn: () => { closeCmdk(); setTab('stars'); } },
        { k: 'тема светлая тёмная theme', title: `Переключить тему (${state.theme === 'dark' ? 'Светлая' : 'Тёмная'})`, sub: 'Настройка', fn: () => { closeCmdk(); toggleTheme(); } },
      ];
      for (const qc of quickCmds) {
        if (!q || qc.k.includes(q) || qc.title.toLowerCase().includes(q)) {
          addRow(`<span style="width:26px;display:grid;place-items:center;color:var(--muted);">${SVG.chev}</span><b>${esc(qc.title)}</b><span class="sub">${qc.sub}</span>`, qc.fn);
        }
      }

      if (selIdx >= actions.length) selIdx = 0;
      list.innerHTML = rows.join('') || `<div style="padding:18px;text-align:center;color:var(--muted);">Ничего не найдено</div>`;
      list.querySelectorAll('[data-cidx]').forEach((b) => {
        b.onclick = () => actions[Number(b.dataset.cidx)]?.();
      });
    };

    const syncHighlight = () => {
      list.querySelectorAll('[data-cidx]').forEach((b, i) => {
        b.classList.toggle('is-sel', i === selIdx);
        if (i === selIdx) b.scrollIntoView({ block: 'nearest' });
      });
    };

    renderList();
    inp.oninput = () => { selIdx = 0; renderList(); };
    inp.onkeydown = (e) => {
      if (e.key === 'ArrowDown') { e.preventDefault(); if (actions.length) { selIdx = (selIdx + 1) % actions.length; syncHighlight(); } }
      else if (e.key === 'ArrowUp') { e.preventDefault(); if (actions.length) { selIdx = (selIdx - 1 + actions.length) % actions.length; syncHighlight(); } }
      else if (e.key === 'Enter') { e.preventDefault(); actions[selIdx]?.(); }
    };
    setTimeout(() => inp.focus(), 20);
    root.onclick = (e) => { if (e.target === root || e.target.closest('[data-cmdk-close]')) closeCmdk(); };
  }
  function closeCmdk() { const r = $('#cmdkRoot'); if (r) { r.hidden = true; r.innerHTML = ''; } }

  function showModal(html) {
    clearInterval(cdTimer); cdTimer = null;
    const r = $('#modalRoot'); r.innerHTML = `<div class="modal">${html}</div>`; r.hidden = false;
    r.onclick = (e) => { if (e.target === r) closeModal(); };
    r.querySelectorAll('[data-close]').forEach((x) => { x.onclick = closeModal; });
  }
  function closeModal() {
    clearInterval(cdTimer); cdTimer = null;
    const r = $('#modalRoot'); r.hidden = true; r.innerHTML = '';
  }

  /* =========================================================================
   * MODALS: Gift Inspector (+ Real Web Upgrade Roulette / Transfer / Resell),
   * Limited Drop Buy (+ Live Backdrop Studio), P2P Market Lot, List, Bind
   * ========================================================================= */
  function openOrbitEditorModal(allGifts, profData) {
    if (!state.session) return openBindModal('bind');
    const items = Array.isArray(allGifts) ? allGifts.map((g) => ({ ...g })) : [];
    const pinned = [];
    const seen = new Set();
    for (const pool of [profData?.pinnedGifts || [], items]) {
      for (const g of pool) {
        if (!g || !g.pinned || !g.id || seen.has(g.id)) continue;
        const ref = items.find((x) => x.id === g.id) || g;
        seen.add(g.id);
        pinned.push(ref);
        if (pinned.length >= 6) break;
      }
      if (pinned.length >= 6) break;
    }
    let filt = 'all';
    let dirty = false;

    const toggleItem = async (g) => {
      if (!g || !g.id) return;
      const idx = pinned.findIndex((x) => x.id === g.id);
      const nowPin = idx < 0;
      if (nowPin) {
        if (pinned.length >= 6) {
          const old = pinned.pop();
          if (old) old.pinned = false;
        }
        g.pinned = true;
        pinned.unshift(g);
      } else {
        pinned.splice(idx, 1);
        g.pinned = false;
      }
      dirty = true;
      render();
      const res = await api('/gifts/pin', { method: 'POST', body: { uid: state.session.uid, instId: g.id, pinned: nowPin } });
      if (!res.ok) toast(errMsg(res), 'err');
    };

    const render = () => {
      const lead = pinned[0] || items[0];
      const glow = lead?.accent ? rgba(lead.accent, 0.30) : 'rgba(36,129,204,0.24)';
      const pavHtml = profData?.avatarUrl ? `<img src="${esc(profData.avatarUrl)}" alt="" onerror="this.remove();" />` : esc((profData?.displayName || 'M')[0].toUpperCase());
      const slotMap = new Map(pinned.map((g, i) => [g.id, i + 1]));
      const blkCnt = items.filter((g) => isBlackBg(g)).length;
      const nftCnt = items.filter((g) => g.upgraded || g.isNft).length;
      const list = items.filter((g) => {
        if (filt === 'pinned') return slotMap.has(g.id);
        if (filt === 'black') return isBlackBg(g);
        if (filt === 'nft') return Boolean(g.upgraded || g.isNft);
        return true;
      });
      showModal(`
        <div class="mbody" style="padding-top:16px;">
          <div style="display:flex;align-items:center;justify-content:space-between;gap:8px;">
            <div style="display:flex;align-items:center;gap:8px;">
              <strong style="font-size:16.5px;">Орбита профиля</strong>
              <span class="orb-cnt mono">${pinned.length} / 6</span>
            </div>
            <button type="button" class="mx" id="orbCloseX" style="position:static;" aria-label="Закрыть">${SVG.x}</button>
          </div>
          <div class="orb-stage" style="--p-glow:${glow}">
            <div class="orbit-box orb-mini">
              <div class="pav">${pavHtml}</div>
              ${Array.from({ length: 6 }, (_, i) => {
                const pg = pinned[i];
                if (pg) {
                  return `<button type="button" class="og og-${i} orb-slot-filled" data-oslot="${i}" title="Убрать ${esc(pg.title)}"><img src="${esc(giftImg(pg))}" alt="" /><span class="orb-rm">${SVG.x}</span></button>`;
                }
                return `<div class="og og-${i} orb-slot-empty mono">${i + 1}</div>`;
              }).join('')}
            </div>
            <div class="orb-hint">${pinned.length ? 'Нажмите на подарок на орбите, чтобы снять · #1 задаёт фон' : 'Авто-режим · выберите до 6 подарков ниже'}</div>
          </div>
          <div style="display:flex;align-items:center;justify-content:space-between;gap:6px;flex-wrap:wrap;">
            <div style="display:flex;gap:5px;flex-wrap:wrap;">
              ${[['all', `Все (${items.length})`], ['pinned', `Орбита (${pinned.length})`], ...(blkCnt ? [['black', 'Onyx']] : []), ...(nftCnt ? [['nft', `NFT (${nftCnt})`]] : [])].map(([k, l]) =>
                `<button type="button" class="cpill ${filt === k ? 'is-active' : ''}" data-of="${k}">${l}</button>`
              ).join('')}
            </div>
            ${pinned.length ? `<button type="button" class="cpill orb-clr" id="orbClear">Сбросить</button>` : ''}
          </div>
          <div class="orb-grid">
            ${list.length ? list.map((g, i) => {
              const sNum = slotMap.get(g.id);
              return `
                <button type="button" class="orb-cell ${sNum ? 'is-sel' : ''}" data-ogi="${i}">
                  <div class="art ${artCls(g)}" style="${artStyle(g)}">
                    ${sNum ? `<span class="orb-num mono">${sNum}</span>` : `<span class="orb-dot"></span>`}
                    <img src="${esc(giftImg(g))}" alt="${esc(g.title)}" loading="lazy" />
                    ${g.serial > 0 ? `<span class="orb-ser mono">#${fmt(g.serial)}</span>` : ''}
                  </div>
                </button>`;
            }).join('') : `<div style="grid-column:1/-1;text-align:center;color:var(--muted);padding:20px 0;font-size:12.5px;">Пусто</div>`}
          </div>
          <button type="button" class="btn lg" id="orbDone">Готово</button>
        </div>`);

      const finish = async () => {
        closeModal();
        if (dirty) {
          await refreshWallet();
          await loadProfile(state.session.uid);
        }
      };
      $('#orbCloseX').onclick = finish;
      $('#orbDone').onclick = finish;
      const r = $('#modalRoot');
      r.onclick = (e) => { if (e.target === r) finish(); };
      r.querySelectorAll('[data-of]').forEach((b) => { b.onclick = () => { filt = b.dataset.of; render(); }; });
      r.querySelectorAll('[data-oslot]').forEach((b) => { b.onclick = () => toggleItem(pinned[Number(b.dataset.oslot)]); });
      r.querySelectorAll('[data-ogi]').forEach((b) => { b.onclick = () => toggleItem(list[Number(b.dataset.ogi)]); });
      const clr = $('#orbClear');
      if (clr) clr.onclick = async () => {
        const ids = pinned.map((x) => x.id);
        pinned.forEach((x) => { x.pinned = false; });
        pinned.length = 0;
        dirty = true;
        render();
        for (const instId of ids) {
          await api('/gifts/pin', { method: 'POST', body: { uid: state.session.uid, instId, pinned: false } });
        }
      };
    };
    render();
  }

  function openGiftModal(g, isOwner, ownerUn, ownerUid, meta = {}) {
    if (!g) return;
    const black = isBlackBg(g);
    const ser = Number(g.serial || 0);
    const mx = Number(g.maxSupply || 0);
    const isNft = Boolean(g.upgraded || g.isNft || g.currency === 'stars');
    const isVerified = Boolean(meta.verified || ownerUid);
    const bdLabel = g.backdropName
      ? g.backdropName
      : (black ? 'Onyx Black' : 'Классический');
    const swBg = black ? '#08080a' : (g.backdropBg1 || g.accent || '#2481cc');
    const readyMs = Math.max(0, Number(g.upgradeReadyAt || 0) - Date.now());
    const upCost = Number(g.upgradeCostCoins || 1500);
    const canUp = isOwner && state.session && Boolean(g.canUpgrade) && !isNft && !g.listedId;

    showModal(`
      <div class="mhero ${artCls(g)}" style="${artStyle(g)}">
        <div class="mtop-l">
          ${isVerified ? `<span class="mtop-pill is-ok">${SVG.check}Подтверждён</span>` : ''}
          ${g.pinned ? `<span class="mtop-pill">${SVG.pin}На орбите</span>` : ''}
          ${g.listedId ? `<span class="mtop-pill">${SVG.tag}На Маркете</span>` : ''}
        </div>
        <button type="button" class="mx" data-close aria-label="Закрыть">${SVG.x}</button>
        <img src="${esc(giftImg(g))}" alt="" />
        <h2>${esc(g.title)}${ser > 0 ? ` #${fmt(ser)}` : ''}</h2>
        <p>${mx > 0 ? `Коллекционный · #${fmt(ser)} из ${fmt(mx)}` : (isNft && ser > 0 ? `Коллекционный NFT · #${fmt(ser)}` : 'Подарок HerCoins · можно улучшить в NFT')}</p>
      </div>
      <div class="mbody">
        <div class="kv">
          <div class="kvr"><span class="kvk">Владелец</span>${ownerUid ? `<button type="button" class="kv-link" id="mOwner">${esc(ownerUn ? '@' + ownerUn : 'ID ' + ownerUid)}${SVG.chev}</button>` : `<span class="kvv">—</span>`}</div>
          <div class="kvr"><span class="kvk">Статус</span><span class="kvv"><span class="vrf-pill ${isVerified ? '' : 'is-unv'}">${isVerified ? `${SVG.check}Подтверждён сервером` : 'Не подтверждён'}</span></span></div>
          <div class="kvr"><span class="kvk">Отправитель</span><span class="kvv">${esc(g.fromName || 'MAXMENT')}</span></div>
          <div class="kvr"><span class="kvk">Фон</span><span class="kvv"><span class="sw" style="background:${esc(swBg)}"></span>${esc(bdLabel)}${g.backdropPct ? `<span class="kv-pct mono">${g.backdropPct}%</span>` : ''}</span></div>
          ${g.modelName ? `<div class="kvr"><span class="kvk">Модель</span><span class="kvv">${esc(g.modelName)}${g.modelPct ? `<span class="kv-pct mono">${g.modelPct}%</span>` : ''}</span></div>` : ''}
          ${g.patternName ? `<div class="kvr"><span class="kvk">Узор</span><span class="kvv">${esc(g.patternName)}${g.patternPct ? `<span class="kv-pct mono">${g.patternPct}%</span>` : ''}</span></div>` : ''}
          <div class="kvr"><span class="kvk">Редкость</span><span class="kvv" style="color:${RARITY_COLOR[g.rarity] || 'var(--ink)'}">${esc(RARITY_RU[g.rarity] || 'NFT')}</span></div>
          ${mx > 0 ? `<div class="kvr"><span class="kvk">Тираж</span><span class="kvv mono">${fmt(ser)} из ${fmt(mx)}</span></div>` : (isNft && ser > 0 ? `<div class="kvr"><span class="kvk">Номер NFT</span><span class="kvv mono">#${fmt(ser)}</span></div>` : '')}
          ${g.message ? `<div class="kvr"><span class="kvk">Сообщение</span><span class="kvv">${esc(g.message)}</span></div>` : ''}
        </div>
        ${canUp ? `
          <button type="button" class="btn lg gold" id="mUpgrade" ${readyMs > 0 ? 'disabled' : ''}>
            ${SVG.spark}<span id="mUpTxt">${readyMs > 0 ? `Улучшение через ${fmtCountdown(readyMs)}` : `Улучшить в NFT за ${fmt(upCost)} Coins`}</span>
          </button>` : ''}
        ${isOwner && state.session ? `
          <div class="mrow2">
            <button type="button" class="btn sec" id="mPin">${g.pinned ? 'Снять с орбиты' : 'На орбиту'}</button>
            ${!g.listedId
              ? (isNft ? `<button type="button" class="btn" id="mList">На Маркет</button>` : `<button type="button" class="btn sec" id="mSend">${SVG.send}Передать</button>`)
              : `<button type="button" class="btn danger" id="mCan">Снять лот</button>`}
          </div>
          <div class="mrow2">
            <button type="button" class="btn sm sec" id="mCp">${SVG.share}Поделиться</button>
            ${isNft && !g.listedId
              ? `<button type="button" class="btn sm sec" id="mSend">${SVG.send}Передать другу</button>`
              : (g.canResellCoins && g.resellPrice > 0 ? `<button type="button" class="btn sm danger" id="mResell">Вернуть (${fmt(g.resellPrice)} Coins)</button>` : `<button type="button" class="btn sm sec" data-close>Закрыть</button>`)}
          </div>
        ` : `<div class="mrow2"><button type="button" class="btn sec" id="mCp">${SVG.share}Поделиться</button><button type="button" class="btn" id="mGo">К лимиткам</button></div>`}
        ${g.id && isVerified ? `<a class="btn sm sec" href="hmgift://${encodeURIComponent(g.id)}" style="width:100%;">Открыть в приложении HerMax</a>` : ''}
      </div>`);

    if (canUp && readyMs > 0) {
      cdTimer = setInterval(() => {
        const left = Number(g.upgradeReadyAt || 0) - Date.now();
        const btn = $('#mUpgrade');
        const txt = $('#mUpTxt');
        if (!btn || !txt) { clearInterval(cdTimer); return; }
        if (left <= 0) {
          clearInterval(cdTimer);
          btn.disabled = false;
          txt.textContent = `Улучшить в NFT за ${fmt(upCost)} Coins`;
        } else {
          txt.textContent = `Улучшение через ${fmtCountdown(left)}`;
        }
      }, 1000);
    }

    const up = $('#mUpgrade'); if (up) up.onclick = () => openUpgradeRouletteModal(g);
    const p = $('#mPin'); if (p) p.onclick = async () => {
      const res = await api('/gifts/pin', { method: 'POST', body: { uid: state.session.uid, instId: g.id, pinned: !g.pinned } });
      if (!res.ok) return toast(errMsg(res), 'err');
      closeModal(); toast(g.pinned ? 'Снято с орбиты' : 'Закреплено на орбите', 'ok');
      await refreshWallet(); await loadProfile(state.session.uid);
    };
    const l = $('#mList'); if (l) l.onclick = () => openListModal('gift', g.id, g.title, true);
    const c = $('#mCan'); if (c) c.onclick = async () => {
      const res = await api('/market/cancel', { method: 'POST', body: { uid: state.session.uid, listingId: g.listedId } });
      if (!res.ok) return toast(errMsg(res), 'err');
      closeModal(); toast('Лот снят с Маркета', 'ok'); await refreshAll();
    };
    const sd = $('#mSend'); if (sd) sd.onclick = () => openTransferModal(g);
    const rs = $('#mResell');
    if (rs) {
      let armed = false;
      rs.onclick = async () => {
        if (!armed) { armed = true; rs.textContent = `Подтвердить +${fmt(g.resellPrice)} Coins`; return; }
        const res = await api('/gifts/resell', { method: 'POST', body: { uid: state.session.uid, instId: g.id } });
        if (!res.ok) return toast(errMsg(res), 'err');
        closeModal(); toast(`Возвращено +${fmt(res.refund)} HerCoins`, 'ok');
        await refreshWallet(); await loadProfile(state.session.uid);
      };
    }
    const ow = $('#mOwner'); if (ow && ownerUid) ow.onclick = () => { closeModal(); state.profileUid = String(ownerUid); setTab('profile', { uid: String(ownerUid), force: true }); };
    const cp = $('#mCp'); if (cp) cp.onclick = () => copyText(`${location.origin}${location.pathname}?gift=${encodeURIComponent(g.id)}`, 'Ссылка на подарок скопирована');
    const m = $('#mGo'); if (m) m.onclick = () => { closeModal(); setTab('store'); };
  }

  function openUpgradeRouletteModal(g) {
    const img = giftImg(g);
    const cost = Number(g.upgradeCostCoins || 1500);
    const bds = state.upgradeConfig?.backdrops || [];
    showModal(`
      <div class="mbody" style="padding-top:18px;">
        <div style="display:flex;justify-content:space-between;align-items:center;">
          <strong style="font-size:16px;">Улучшение в NFT · ${esc(g.title)}</strong>
          <button type="button" class="mx" data-close style="position:static;">${SVG.x}</button>
        </div>
        <span style="font-size:12.4px;color:var(--muted);">Сервер случайно выберет фон, модель, узор и уникальный номер #NFT. После улучшения подарок можно продавать за HerStars.</span>
        <div class="reel-wrap">
          <div class="reel-ptr"></div>
          <div class="reel-track" id="reelTrack">
            ${bds.concat(bds).slice(0, 12).map((b) => `
              <div class="reel-card" style="background:linear-gradient(160deg,${esc(b.bg1)},${esc(b.bg2)})">
                <img src="${esc(img)}" alt="" />
                <span>${esc(b.name)}</span>
              </div>`).join('')}
          </div>
        </div>
        <div id="reelResult"></div>
        <button type="button" class="btn lg gold" id="reelGo">${SVG.spark}Крутить за ${fmt(cost)} HerCoins</button>
      </div>`);

    const btn = $('#reelGo');
    btn.onclick = async () => {
      btn.disabled = true;
      btn.textContent = 'Улучшаем...';
      const res = await api('/gifts/upgrade', { method: 'POST', body: { uid: state.session.uid, instId: g.id } });
      if (!res.ok) {
        btn.disabled = false;
        btn.innerHTML = `${SVG.spark}Крутить за ${fmt(cost)} HerCoins`;
        return toast(errMsg(res), 'err');
      }
      const pool = res.pools?.backdrops?.length ? res.pools.backdrops : bds;
      const winBd = res.roll?.backdrop || pool[0];
      const track = $('#reelTrack');
      const totalCards = 34;
      const winIdx = 26;
      const cards = [];
      for (let i = 0; i < totalCards; i++) {
        const b = i === winIdx ? winBd : pool[Math.floor(Math.random() * pool.length)];
        cards.push(`<div class="reel-card" style="background:linear-gradient(160deg,${esc(b.bg1)},${esc(b.bg2)})"><img src="${esc(img)}" alt="" /><span>${esc(b.name)}</span></div>`);
      }
      track.style.transition = 'none';
      track.style.transform = 'translateX(0px)';
      track.innerHTML = cards.join('');
      const cardStep = 90; // 82px + 8px gap
      const targetX = -(winIdx * cardStep + 41);
      requestAnimationFrame(() => requestAnimationFrame(() => {
        track.style.transition = 'transform 2.6s cubic-bezier(0.12, 0.85, 0.16, 1)';
        track.style.transform = `translateX(${targetX}px)`;
      }));

      setTimeout(async () => {
        const ug = res.gift;
        $('#reelResult').innerHTML = `
          <div class="kv">
            <div class="kvr"><span class="kvk">Номер NFT</span><span class="kvv mono">#${fmt(res.roll?.serial || ug?.serial)}</span></div>
            <div class="kvr"><span class="kvk">Фон</span><span class="kvv"><span class="sw" style="background:${esc(winBd.bg1)}"></span>${esc(winBd.name)}<span class="kv-pct mono">${winBd.pct}%</span></span></div>
            <div class="kvr"><span class="kvk">Модель</span><span class="kvv">${esc(res.roll?.model?.name || '')}<span class="kv-pct mono">${res.roll?.model?.pct || ''}%</span></span></div>
            <div class="kvr"><span class="kvk">Узор</span><span class="kvv">${esc(res.roll?.pattern?.name || '')}<span class="kv-pct mono">${res.roll?.pattern?.pct || ''}%</span></span></div>
          </div>`;
        btn.disabled = false;
        btn.className = 'btn lg';
        btn.textContent = 'Готово — открыть карточку NFT';
        btn.onclick = () => { closeModal(); if (ug) openGiftModal(ug, true, state.wallet?.activeNftUn, state.session.uid); };
        toast(`Выпал ${winBd.name} #${fmt(res.roll?.serial || 1)}!`, 'ok');
        await refreshAll();
        if (state.profileUid === state.session.uid) await loadProfile(state.session.uid);
      }, 2700);
    };
  }

  function openTransferModal(g) {
    showModal(`
      <div class="mbody" style="padding-top:18px;">
        <div style="display:flex;justify-content:space-between;align-items:center;">
          <strong style="font-size:16px;">Передать: ${esc(g.title)}</strong>
          <button type="button" class="mx" data-close style="position:static;">${SVG.x}</button>
        </div>
        <span style="font-size:12.4px;color:var(--muted);">Подарок мгновенно перейдёт на витрину получателя в HerMax и MAXMENT.</span>
        <input id="trTo" class="inp" placeholder="Кому: @юзернейм или ID профиля" autocomplete="off" />
        <input id="trMsg" class="inp" placeholder="Подпись (необязательно)" maxlength="120" />
        <label class="chk"><input id="trAnon" type="checkbox" /> Отправить анонимно</label>
        <button type="button" class="btn lg" id="trGo">${SVG.send}Передать подарок</button>
      </div>`);
    $('#trGo').onclick = async () => {
      const to = ($('#trTo').value || '').trim();
      if (!to) return toast('Укажите @ник или ID получателя', 'err');
      const res = await api('/gifts/transfer', {
        method: 'POST',
        body: { uid: state.session.uid, instId: g.id, to, message: ($('#trMsg').value || '').trim(), anonymous: Boolean($('#trAnon').checked) },
      });
      if (!res.ok) return toast(errMsg(res), 'err');
      closeModal(); toast('Подарок передан!', 'ok');
      await refreshWallet(); await loadProfile(state.session.uid);
    };
  }

  function openBuyModal(g, initialBd = 'none') {
    const st = g.currency === 'stars';
    const bds = state.upgradeConfig?.backdrops || [];
    let curBd = initialBd || 'none';
    let sendMode = 'self';
    const curBal = state.wallet ? (st ? Number(state.wallet.stars || 0) : Number(state.wallet.coins || 0)) : null;
    const lack = curBal !== null && curBal < Number(g.price || 0);

    const renderModal = () => {
      const previewG = applyBackdropOverride(g, curBd);
      const bdObj = bds.find((b) => b.id === curBd);
      const soldOut = g.maxSupply > 0 && Number(g.remaining) <= 0;
      const remPct = g.maxSupply > 0 ? Math.round((Math.max(0, Number(g.remaining)) / g.maxSupply) * 100) : 100;
      showModal(`
        <div class="mhero ${artCls(previewG)}" style="${artStyle(previewG)}" id="buyHero">
          <div class="mtop-l">
            ${g.maxSupply > 0 ? `<span class="mtop-pill mono">${fmt(g.remaining)}/${fmt(g.maxSupply)} · ${remPct}%</span>` : ''}
          </div>
          <button type="button" class="mx" data-close aria-label="Закрыть">${SVG.x}</button>
          <img src="${esc(withAssetV(g.imgUrl))}" alt="" />
          <h2>${esc(g.title)}</h2>
          <p>${esc(bdObj ? `Примерка: ${bdObj.name} (${bdObj.pct}%)` : (g.desc || RARITY_RU[g.rarity] || ''))}</p>
        </div>
        ${bds.length ? `
          <div class="tryon-strip" title="Примерка официальных фонов">
            <span class="tryon-lbl">Фон:</span>
            <button type="button" class="sw-btn ${curBd === 'none' ? 'is-active' : ''}" data-try="none" style="background:linear-gradient(135deg,${esc(g.accent || '#2481cc')},#162230)" title="Оригинал"></button>
            ${bds.map((b) => `<button type="button" class="sw-btn ${curBd === b.id ? 'is-active' : ''}" data-try="${esc(b.id)}" style="background:linear-gradient(135deg,${esc(b.bg1)},${esc(b.bg2)})" title="${esc(b.name)} (${b.pct}%)"></button>`).join('')}
          </div>` : ''}
        <div class="mbody">
          <div class="seg">
            <button type="button" class="${sendMode === 'self' ? 'is-active' : ''}" data-sm="self">Купить себе</button>
            <button type="button" class="${sendMode === 'gift' ? 'is-active' : ''}" data-sm="gift">Подарить другу</button>
          </div>
          ${sendMode === 'gift' ? `
            <input id="bTo" class="inp" placeholder="Кому: @юзернейм или ID профиля" />
            <input id="bMsg" class="inp" placeholder="Подпись (необязательно)" maxlength="120" />
            <label class="chk"><input id="bAnon" type="checkbox" /> Отправить анонимно</label>
          ` : ''}
          <div class="kv">
            <div class="kvr"><span class="kvk">Редкость</span><span class="kvv" style="color:${RARITY_COLOR[g.rarity] || 'var(--ink)'}">${esc(RARITY_RU[g.rarity] || 'NFT')}</span></div>
            <div class="kvr"><span class="kvk">Цена</span><span class="kvv mono">${st ? SVG.star : SVG.coin}${fmt(g.price)}</span></div>
            ${curBal !== null ? `<div class="kvr"><span class="kvk">Ваш баланс</span><span class="kvv mono" style="color:${lack ? 'var(--red)' : 'var(--green)'}">${fmt(curBal)} ${st ? 'Stars' : 'Coins'}</span></div>` : ''}
          </div>
          ${lack && st ? `
            <div class="mrow2">
              <button type="button" class="btn lg" id="bTopUp">${SVG.star}Пополнить Stars</button>
              <button type="button" class="btn lg sec" id="bShare">${SVG.share}Ссылка</button>
            </div>
          ` : `
            <div style="display:flex;gap:8px;">
              <button type="button" class="btn lg ${st ? '' : 'gold'}" style="flex:1;" id="bGo" ${soldOut ? 'disabled' : ''}>${soldOut ? 'Тираж распродан' : `${st ? SVG.star : SVG.coin}Купить за ${fmt(g.price)}`}</button>
              <button type="button" class="btn lg sec" id="bShare" title="Скопировать ссылку">${SVG.share}</button>
            </div>`}
        </div>`);

      $('#modalRoot').querySelectorAll('[data-try]').forEach((b) => { b.onclick = () => { curBd = b.dataset.try; renderModal(); }; });
      $('#modalRoot').querySelectorAll('[data-sm]').forEach((b) => { b.onclick = () => { sendMode = b.dataset.sm; renderModal(); }; });
      const tu = $('#bTopUp'); if (tu) tu.onclick = () => { closeModal(); setTab('stars'); };
      const sh = $('#bShare'); if (sh) sh.onclick = () => copyText(`${location.origin}${location.pathname}?tab=store&drop=${encodeURIComponent(g.id)}`, 'Ссылка на лимитку скопирована');
      const go = $('#bGo');
      if (go) go.onclick = async () => {
        if (!state.session) return openBindModal('bind');
        const toUid = sendMode === 'gift' ? ($('#bTo')?.value || '').trim() : '';
        if (sendMode === 'gift' && !toUid) return toast('Укажите @ник или ID получателя', 'err');
        const res = await api('/gifts/buy', {
          method: 'POST',
          body: {
            uid: state.session.uid,
            giftId: g.id,
            toUid,
            message: sendMode === 'gift' ? ($('#bMsg')?.value || '').trim() : '',
            anonymous: sendMode === 'gift' ? Boolean($('#bAnon')?.checked) : false,
          },
        });
        if (!res.ok) return toast(errMsg(res), 'err');
        closeModal(); toast('Лимитка успешно куплена!', 'ok'); await refreshAll();
      };
    };
    renderModal();
  }

  function openMarketModal(it) {
    if (!it) return;
    const mine = state.session && it.sellerPublicId && state.wallet?.publicId ? it.sellerPublicId === state.wallet.publicId : (state.session && String(it.sellerUid || '') === String(state.session.uid));
    const st = it.currency === 'stars';
    const bdLabel = it.backdropName || (isBlackBg(it) ? 'Onyx Black' : '');
    const swBg = isBlackBg(it) ? '#08080a' : (it.backdropBg1 || it.accent || '#2481cc');
    const favKey = 'lot:' + it.id;
    const isFav = state.watch.has(favKey);
    const curBal = state.wallet ? (st ? Number(state.wallet.stars || 0) : Number(state.wallet.coins || 0)) : null;
    const lack = !mine && curBal !== null && curBal < Number(it.price || 0);

    showModal(`
      <div class="mhero ${artCls(it)}" style="${artStyle(it)}">
        <div class="mtop-l">
          <button type="button" class="mtop-pill" id="mkFav">${isFav ? SVG.bookmarkFill : SVG.bookmark}${isFav ? 'В избранном' : 'Сохранить'}</button>
        </div>
        <button type="button" class="mx" data-close aria-label="Закрыть">${SVG.x}</button>
        ${it.imgUrl ? `<img src="${esc(withAssetV(it.imgUrl))}" alt="" />` : `<div style="font-size:60px;font-weight:800;color:#fff">@</div>`}
        <h2>${esc(it.label)}${it.serial > 0 ? ` #${fmt(it.serial)}` : ''}</h2>
        <p>${esc(RARITY_RU[it.rarity] || 'NFT')} · от ${esc(it.sellerName || '')}</p>
      </div>
      <div class="mbody">
        <div class="kv">
          <div class="kvr"><span class="kvk">Продавец</span><span class="kvv" id="mkSeller" style="color:var(--ink);">${esc(it.sellerName || it.sellerPublicId || 'Игрок')}${it.sellerPublicId ? ` <span class="kv-pct mono">${esc(it.sellerPublicId)}</span>` : ''}</span></div>
          ${bdLabel ? `<div class="kvr"><span class="kvk">Фон</span><span class="kvv"><span class="sw" style="background:${esc(swBg)}"></span>${esc(bdLabel)}${it.backdropPct ? `<span class="kv-pct mono">${it.backdropPct}%</span>` : ''}</span></div>` : ''}
          ${it.modelName ? `<div class="kvr"><span class="kvk">Модель</span><span class="kvv">${esc(it.modelName)}${it.modelPct ? `<span class="kv-pct mono">${it.modelPct}%</span>` : ''}</span></div>` : ''}
          ${it.patternName ? `<div class="kvr"><span class="kvk">Узор</span><span class="kvv">${esc(it.patternName)}${it.patternPct ? `<span class="kv-pct mono">${it.patternPct}%</span>` : ''}</span></div>` : ''}
          <div class="kvr"><span class="kvk">Цена лота</span><span class="kvv mono">${st ? SVG.star : SVG.coin}${fmt(it.price)}</span></div>
          <div class="kvr"><span class="kvk">Комиссия P2P</span><span class="kvv mono">${state.marketFeePct}% (платит продавец)</span></div>
          ${curBal !== null && !mine ? `<div class="kvr"><span class="kvk">Ваш баланс</span><span class="kvv mono" style="color:${lack ? 'var(--red)' : 'var(--green)'}">${fmt(curBal)} ${st ? 'Stars' : 'Coins'}</span></div>` : ''}
        </div>
        <div style="display:flex;gap:8px;">
          ${mine
            ? `<button type="button" class="btn lg danger" style="flex:1;" id="mkC">Снять лот с продажи</button>`
            : (lack && st
              ? `<button type="button" class="btn lg" style="flex:1;" id="mkTopUp">${SVG.star}Пополнить HerStars</button>`
              : `<button type="button" class="btn lg ${st ? '' : 'gold'}" style="flex:1;" id="mkB">${st ? SVG.star : SVG.coin}Купить за ${fmt(it.price)}</button>`)}
          <button type="button" class="btn lg sec" id="mkShare" title="Скопировать ссылку">${SVG.share}</button>
        </div>
      </div>`);

    const mf = $('#mkFav'); if (mf) mf.onclick = () => { toggleWatch(favKey); openMarketModal(it); };
    const ms = $('#mkSeller'); if (ms && it.sellerUid) ms.onclick = () => { closeModal(); state.profileUid = String(it.sellerUid); setTab('profile', { uid: String(it.sellerUid), force: true }); };
    const sh = $('#mkShare'); if (sh) sh.onclick = () => copyText(`${location.origin}${location.pathname}?lot=${encodeURIComponent(it.id)}`, 'Ссылка на лот скопирована');
    const tu = $('#mkTopUp'); if (tu) tu.onclick = () => { closeModal(); setTab('stars'); };
    const c = $('#mkC'); if (c) c.onclick = async () => {
      const res = await api('/market/cancel', { method: 'POST', body: { uid: state.session.uid, listingId: it.id } });
      if (!res.ok) return toast(errMsg(res), 'err');
      closeModal(); toast('Лот снят', 'ok'); await refreshAll();
    };
    const b = $('#mkB'); if (b) b.onclick = async () => {
      if (!state.session) return openBindModal('bind');
      const res = await api('/market/buy', { method: 'POST', body: { uid: state.session.uid, listingId: it.id } });
      if (!res.ok) return toast(errMsg(res), 'err');
      closeModal(); toast('Лот успешно куплен!', 'ok'); await refreshAll();
    };
  }

  function renderEconBanner() {
    const box = $('#econBanner');
    if (!box) return;
    const n = state.economyNotice || state.rate?.notice || state.stats?.economyNotice;
    if (!n || !n.active) { box.hidden = true; return; }
    box.hidden = false;
    box.innerHTML = `
      <div class="econ-banner-ico">${SVG.spark}</div>
      <div class="econ-banner-body">
        <div class="econ-banner-top">
          <span class="econ-banner-title">${esc(n.title || 'Экономика 2.0')}</span>
          <span class="econ-ver-pill mono">v${esc(n.version || '2.0')}</span>
        </div>
        <p class="econ-banner-txt">${esc(n.text || '')}</p>
      </div>`;
  }

  function renderHerRateCard() {
    const r = state.rate || state.stats?.rate;
    if (!r || !r.herPer1kStars) return '';
    const hist = Array.isArray(r.history) && r.history.length >= 2 ? r.history : [{ r: r.herPer1kStars }, { r: r.herPer1kStars }];
    const vals = hist.map((p) => Number(p.r) || r.herPer1kStars);
    const minV = Math.min(...vals);
    const maxV = Math.max(...vals);
    const span = Math.max(0.4, maxV - minV);
    const W = 360;
    const H = 96;
    const pts = vals.map((v, i) => {
      const x = (i / Math.max(1, vals.length - 1)) * W;
      const y = H - 8 - ((v - minV) / span) * (H - 18);
      return `${x.toFixed(1)},${y.toFixed(1)}`;
    });
    const linePath = `M${pts.join(' L')}`;
    const areaPath = `${linePath} L${W},${H} L0,${H} Z`;
    const chg = Number(r.change24hPct || 0);
    const isDown = chg < 0;
    const strokeCol = isDown ? '#f06565' : '#38c976';
    const lastPt = pts[pts.length - 1].split(',');
    return `
      <div class="rate-card">
        <div class="rate-l">
          <div class="rate-head">
            <span class="rate-k">Курс Her · 1 000 HC</span>
            <span class="rate-pill mono ${isDown ? 'is-down' : ''}">${chg >= 0 ? '+' : ''}${chg.toFixed(1)}%</span>
          </div>
          <div class="rate-val-row">
            <span class="rate-val mono">${SVG.star}${Number(r.herPer1kStars).toFixed(2)} HS</span>
            <span class="rate-rub mono">≈ ${Number(r.rubPer1k).toFixed(2)} ₽</span>
          </div>
          <div class="rate-meta">
            <div class="rate-stat"><span>В обороте</span><strong class="mono">${fmt(r.circulatingCoins)} HC</strong></div>
            <div class="rate-stat"><span>Сожжено</span><strong class="mono">${fmt(r.burnedCoins)} HC</strong></div>
            <div class="rate-stat"><span>Лотов HC</span><strong class="mono">${fmt(r.activeCoinsLots)}</strong></div>
            <div class="rate-stat"><span>Кликер</span><strong class="mono">${r.maxCps || 8} CPS · ${fmt(r.dailyFarmCap || 5000)}/д</strong></div>
          </div>
        </div>
        <div class="rate-chart-wrap">
          <svg class="rate-svg" viewBox="0 0 ${W} ${H}" preserveAspectRatio="none" aria-label="График курса Her">
            <defs>
              <linearGradient id="herRateGrad" x1="0" y1="0" x2="0" y2="1">
                <stop offset="0%" stop-color="${strokeCol}" stop-opacity="0.32" />
                <stop offset="100%" stop-color="${strokeCol}" stop-opacity="0.02" />
              </linearGradient>
            </defs>
            <path d="${areaPath}" fill="url(#herRateGrad)" />
            <path d="${linePath}" fill="none" stroke="${strokeCol}" stroke-width="2.4" stroke-linejoin="round" stroke-linecap="round" />
            <circle cx="${lastPt[0]}" cy="${lastPt[1]}" r="4" fill="${strokeCol}" stroke="var(--card)" stroke-width="2" />
          </svg>
          <div class="rate-note">Игровой индекс (зависит от оборота, сжигания и сделок P2P) · без вывода в реал</div>
        </div>
      </div>`;
  }

  function openListModal(kind, itemId, label, starsOnly) {
    let cur = starsOnly ? 'stars' : 'coins';
    const feeRate = state.marketFeePct / 100;
    const renderList = () => {
      const floor = state.market.filter((x) => x.currency === cur).reduce((m, x) => Math.min(m, Number(x.price || 999999)), 999999);
      const curLbl = cur === 'stars' ? 'Stars' : 'HerCoins';
      showModal(`
        <div class="mbody" style="padding-top:18px;">
          <div style="display:flex;justify-content:space-between;align-items:center;"><strong style="font-size:16px;">Выставить: ${esc(label)}</strong><button type="button" class="mx" data-close style="position:static;">${SVG.x}</button></div>
          ${starsOnly ? '' : `
            <div class="cur-toggle">
              <button type="button" class="cur-opt is-coin ${cur === 'coins' ? 'is-active' : ''}" id="lcCoins">${SVG.coin}За HerCoins</button>
              <button type="button" class="cur-opt ${cur === 'stars' ? 'is-active' : ''}" id="lcStars">${SVG.star}За HerStars</button>
            </div>`}
          <span style="font-size:12.4px;color:var(--muted);">Валюта: ${curLbl} · комиссия ${state.marketFeePct}% (сжигается)${floor < 999999 ? ` · floor ${fmt(floor)} ${curLbl}` : ''}</span>
          <input id="lPr" class="inp mono" type="number" min="5" max="10000000" placeholder="Цена (5 – 10 000 000)" />
          <div class="payout-box mono" id="lCalc">
            <div class="payout-row"><span>Комиссия Маркета (${state.marketFeePct}%)</span><strong id="lFee">0</strong></div>
            <div class="payout-row"><span>Вы получите на руки</span><strong id="lNet" style="color:var(--green);">0 ${curLbl}</strong></div>
          </div>
          <button type="button" class="btn lg ${cur === 'coins' ? 'gold' : ''}" id="lGo">Выставить за ${curLbl}</button>
        </div>`);
      const cBtn = $('#lcCoins'); if (cBtn) cBtn.onclick = () => { cur = 'coins'; renderList(); };
      const sBtn = $('#lcStars'); if (sBtn) sBtn.onclick = () => { cur = 'stars'; renderList(); };
      const inp = $('#lPr');
      const updCalc = () => {
        const p = Math.max(0, Math.floor(Number(inp.value) || 0));
        const bad = p > 10000000;
        inp.classList.toggle('inp-err', bad);
        const clamped = bad ? 10000000 : p;
        const net = clamped >= 5 ? Math.max(1, Math.floor(clamped * (1 - feeRate))) : 0;
        const fee = clamped >= 5 ? (clamped - net) : 0;
        $('#lFee').textContent = `-${fmt(fee)}`;
        $('#lNet').textContent = `${fmt(net)} ${curLbl}`;
      };
      inp.oninput = updCalc;
      setTimeout(() => inp.focus(), 30);
      $('#lGo').onclick = async () => {
        const price = Math.floor(Number(inp.value) || 0);
        if (price < 5) return toast('Минимальная цена — 5', 'err');
        if (price > 10000000) return toast('Максимальная цена — 10 000 000', 'err');
        const res = await api('/market/list', { method: 'POST', body: { uid: state.session.uid, kind, itemId, currency: cur, price } });
        if (!res.ok) return toast(errMsg(res), 'err');
        closeModal(); toast('Выставлено на Маркет!', 'ok'); await refreshAll();
      };
    };
    renderList();
  }

  function openBindModal(mode = 'bind') {
    showModal(`
      <div class="mbody" style="padding-top:18px;">
        <div style="display:flex;justify-content:space-between;align-items:center;"><strong style="font-size:16px;">Привязка MAXMENT</strong><button type="button" class="mx" data-close style="position:static;">${SVG.x}</button></div>
        <div class="seg">
          <button type="button" class="${mode === 'bind' ? 'is-active' : ''}" id="sbBind">Код из приложения</button>
          <button type="button" class="${mode === 'view' ? 'is-active' : ''}" id="sbView">Открыть по ID</button>
        </div>
        ${mode === 'bind' ? `
          <span style="font-size:12.5px;color:var(--muted);line-height:1.48;">Откройте <strong>Настройки → MAXMENT → иконка ссылки</strong> в HerMax (или MaxYou) и введите 6 цифр.</span>
          <input id="bc" class="code-inp mono" inputmode="numeric" maxlength="6" placeholder="000000" />
          <button type="button" class="btn lg" id="bcGo">Привязать аккаунт</button>
        ` : `
          <input id="vu" class="inp mono" inputmode="numeric" placeholder="ID профиля (напр. 130431202)" value="${esc(state.profileUid || '')}" />
          <button type="button" class="btn lg" id="vuGo">Открыть витрину</button>
        `}
      </div>`);
    $('#sbBind').onclick = () => openBindModal('bind');
    $('#sbView').onclick = () => openBindModal('view');
    if (mode === 'bind') {
      const i = $('#bc'); setTimeout(() => i?.focus(), 40);
      const go = async () => {
        const code = (i.value || '').replace(/\D+/g, '').slice(0, 6);
        if (code.length !== 6) return toast('Введите 6 цифр', 'err');
        const res = await api('/link/verify', { method: 'POST', body: { code } });
        if (!res.ok) return toast(errMsg(res), 'err');
        saveSession({ sessionToken: res.sessionToken, uid: res.uid });
        state.profileUid = res.uid; closeModal(); toast('Аккаунт привязан!', 'ok');
        await refreshWallet(); setTab('profile', { uid: res.uid, force: true });
      };
      $('#bcGo').onclick = go; i.onkeydown = (e) => { if (e.key === 'Enter') go(); };
    } else {
      const i = $('#vu'); setTimeout(() => i?.focus(), 40);
      const go = () => {
        const uid = (i.value || '').replace(/[^0-9-]/g, '');
        if (!uid) return toast('Неверный ID', 'err');
        state.profileUid = uid; closeModal(); setTab('profile', { uid, force: true });
      };
      $('#vuGo').onclick = go; i.onkeydown = (e) => { if (e.key === 'Enter') go(); };
    }
  }

  /* =========================================================================
   * TACTILE 3D SPECULAR SHEEN & SUBTLE TILT (Desktop fine pointer only)
   * ========================================================================= */
  function setupTiltEffects() {
    if (!window.matchMedia('(hover: hover) and (pointer: fine)').matches) return;
    if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
    let activeTarget = null;
    document.addEventListener('pointermove', (e) => {
      const box = e.target?.closest?.('.card .art, .mhero');
      if (activeTarget && activeTarget !== box) {
        activeTarget.style.transform = '';
        activeTarget = null;
      }
      if (!box) return;
      activeTarget = box;
      const r = box.getBoundingClientRect();
      if (!r.width || !r.height) return;
      const px = Math.max(0, Math.min(1, (e.clientX - r.left) / r.width));
      const py = Math.max(0, Math.min(1, (e.clientY - r.top) / r.height));
      box.style.setProperty('--gx', `${(px * 100).toFixed(1)}%`);
      box.style.setProperty('--gy', `${(py * 100).toFixed(1)}%`);
      if (box.classList.contains('art')) {
        const rx = (0.5 - py) * 5.5;
        const ry = (px - 0.5) * 5.5;
        box.style.transform = `perspective(680px) rotateX(${rx.toFixed(2)}deg) rotateY(${ry.toFixed(2)}deg)`;
      } else if (box.classList.contains('mhero')) {
        const img = box.querySelector('img');
        if (img) {
          const rx = (0.5 - py) * 9;
          const ry = (px - 0.5) * 9;
          img.style.transform = `perspective(620px) rotateX(${rx.toFixed(2)}deg) rotateY(${ry.toFixed(2)}deg) scale(1.04)`;
        }
      }
    }, { passive: true });
    document.addEventListener('pointerout', (e) => {
      const box = e.target?.closest?.('.card .art, .mhero');
      if (!box || box.contains(e.relatedTarget)) return;
      box.style.transform = '';
      const img = box.classList.contains('mhero') ? box.querySelector('img') : null;
      if (img) img.style.transform = '';
      if (activeTarget === box) activeTarget = null;
    }, { passive: true });
  }

  /* =========================================================================
   * DATA LOADING & BOOT
   * ========================================================================= */
  async function loadProfile(uid, openGiftId = '') {
    state.profileUid = String(uid);
    state.profileData = null;
    if (state.tab === 'profile') renderProfile();
    const res = await api('/profile?uid=' + encodeURIComponent(uid) + '&limit=120');
    if (res?.ok) {
      state.profileData = res;
      if (state.tab === 'profile') renderProfile();
      if (openGiftId) {
        const g = (res.gifts || []).find((x) => x.id === openGiftId);
        if (g) openGiftModal(g, state.session && String(uid) === String(state.session.uid), res.activeNftUn, res.uid);
      }
    } else {
      toast('Не удалось загрузить профиль', 'err');
    }
  }
  async function refreshWallet() {
    if (!state.session) return;
    const st = await api('/state?uid=' + encodeURIComponent(state.session.uid));
    if (st?.ok) {
      state.wallet = st;
      renderWallet();
      if (state.tab === 'profile' && String(state.profileUid) === String(state.session.uid)) renderProfile();
    }
  }
  async function refreshAll(manual = false) {
    const rb = $('#refreshBtn');
    if (rb) rb.classList.add('is-spin');
    try {
      const [cat, mkt, act, st, rt] = await Promise.all([
        api('/catalog'),
        api('/market/list?sort=new'),
        api('/activity'),
        api('/stats'),
        api('/rate'),
      ]);
      if (cat?.ok) {
        state.catalog = cat.gifts || [];
        if (cat.upgradeConfig) state.upgradeConfig = cat.upgradeConfig;
        if (cat.starsPackages) state.starsPackages = cat.starsPackages;
        if (cat.botUsername) state.botUsername = cat.botUsername;
        if (cat.marketFeePct) state.marketFeePct = Number(cat.marketFeePct);
        if (cat.economyNotice) state.economyNotice = cat.economyNotice;
      }
      if (mkt?.ok) state.market = mkt.items || [];
      if (act?.ok) state.activity = act.items || [];
      if (st?.ok) state.stats = st;
      if (rt?.ok) {
        state.rate = rt;
        if (rt.notice) state.economyNotice = rt.notice;
      }
      state.lastSyncAt = Date.now();
      saveCache();
      renderEconBanner();
      updateNavBadge();
      await refreshWallet();
      renderActive();
      if (state.pendingLot) {
        const found = state.market.find((x) => x.id === state.pendingLot);
        state.pendingLot = '';
        if (found) openMarketModal(found);
      }
      if (state.pendingDrop) {
        const found = siteCatalog().find((x) => x.id === state.pendingDrop);
        state.pendingDrop = '';
        if (found) openBuyModal(found);
      }
      if (manual) toast('Данные обновлены', 'ok');
    } finally {
      if (rb) setTimeout(() => rb.classList.remove('is-spin'), 260);
    }
  }

  document.querySelectorAll('.ntab, .mbtn').forEach((b) => { b.onclick = () => setTab(b.dataset.tab); });
  $('#logoBtn').onclick = (e) => { e.preventDefault(); setTab('market'); };
  $('#themeBtn').onclick = toggleTheme;
  $('#cmdkTrigger').onclick = openCmdk;
  const refBtn = $('#refreshBtn'); if (refBtn) refBtn.onclick = () => refreshAll(true);
  window.addEventListener('resize', moveNavInd, { passive: true });
  document.addEventListener('keydown', (e) => {
    if ((e.key === '/' || ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'k')) && !/INPUT|TEXTAREA|SELECT/.test((document.activeElement?.tagName || ''))) {
      e.preventDefault(); openCmdk();
    } else if (e.key === 'Escape') { closeCmdk(); closeModal(); }
  });

  setupTiltEffects();
  renderThemeBtn();
  renderWallet();
  updateNavBadge();
  renderMarket();
  requestAnimationFrame(moveNavInd);
  if (document.fonts && document.fonts.ready) document.fonts.ready.then(() => requestAnimationFrame(moveNavInd));
  if (typeof ResizeObserver !== 'undefined' && $('#mainNav')) {
    new ResizeObserver(() => moveNavInd()).observe($('#mainNav'));
  }

  const params = new URLSearchParams(window.location.search);
  const qUid = params.get('uid');
  const qTab = params.get('tab');
  const qGift = params.get('gift') || '';
  const qLot = params.get('lot') || '';
  const qDrop = params.get('drop') || '';
  const qUn = params.get('un') || '';

  if (qLot) state.pendingLot = qLot;
  if (qDrop) state.pendingDrop = qDrop;

  if (qUid && /^\d{1,20}$/.test(qUid)) {
    state.profileUid = qUid;
    setTab('profile', { uid: qUid, noUrl: true });
    loadProfile(qUid, qGift);
  } else if (qGift && /^[A-Za-z0-9_-]{3,64}$/.test(qGift)) {
    api('/gifts/info?id=' + encodeURIComponent(qGift)).then((r) => {
      if (r?.ok && r.exists && r.gift) {
        const g = r.gift;
        const isOwner = Boolean(state.session && String(g.ownerUid) === String(state.session.uid));
        openGiftModal(g, isOwner, r.ownerNftUn || '', g.ownerUid || '', { verified: true });
      } else {
        toast('Подарок по ссылке не найден или не подтверждён сервером', 'err');
      }
    });
  } else if (qUn) {
    state.unQuery = qUn.replace(/^@+/, '');
    setTab('usernames', { noUrl: true });
    api('/nft-username/check?q=' + encodeURIComponent(state.unQuery)).then((r) => {
      state.unCheck = r;
      if (state.tab === 'usernames') renderUsernames();
    });
  } else if (qTab && ['market', 'store', 'gifts', 'p2p', 'usernames', 'stars', 'profile'].includes(qTab)) {
    setTab(qTab, { noUrl: true });
  }
  refreshAll();
})();
