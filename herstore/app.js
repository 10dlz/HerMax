(function () {
  const html = document.documentElement;
  const catalogView = document.getElementById("catalogView");
  const detailView = document.getElementById("detailView");
  const settingsView = document.getElementById("settingsView");
  const accountView = document.getElementById("accountView");
  const VPS_API_ORIGIN = "https://api.herstore.fun";
  const IS_PAGES_ORIGIN = /\.pages\.dev$/i.test(window.location.hostname || "") || /^(?:herstore\.fun|www\.herstore\.fun)$/i.test(window.location.hostname || "");
  async function apiJsonFetch(pathAndQuery, options = {}) {
    const urls = IS_PAGES_ORIGIN ? [`${VPS_API_ORIGIN}${pathAndQuery}`, pathAndQuery] : [`${VPS_API_ORIGIN}${pathAndQuery}`];
    let lastErr = null;
    for (const u of urls) {
      try {
        const res = await fetchWithTimeout(u, { cache: "no-store", ...options });
        if (res.ok) return res;
        lastErr = res;
        if (res.status >= 400 && res.status < 500) return res;
      } catch (e) {
        lastErr = e;
      }
    }
    if (lastErr instanceof Response) return lastErr;
    throw lastErr || new Error("API unavailable");
  }
  const IS_MIRROR_HOST = !/\.pages\.dev$/i.test(window.location.hostname || "") && !/^(localhost|127\.0\.0\.1)$/i.test(window.location.hostname || "");
  function mirrorizeUrl(url) {
    if (!IS_MIRROR_HOST || typeof url !== "string") return url;
    return url.replace(/^https:\/\/(?:herstore\.pages\.dev|herstore\.fun)\/download\//i, "/download/")
              .replace(/^https:\/\/(?:herstore\.pages\.dev|herstore\.fun)\/hertok\/plugins\//i, "/hertok/plugins/");
  }
  const reviewsCache = {};
  const reviewErrors = {};
  const reviewDrafts = {};
  let fbAuth = null;
  let fbUser = null;
  let resolveAuthReady = null;
  const authReady = new Promise((resolve) => {
    resolveAuthReady = resolve;
    setTimeout(resolve, 2500);
  });
  if (typeof firebase !== "undefined") {
    try {
      if (!firebase.apps.length) {
        firebase.initializeApp({
          apiKey: "AIzaSyCNgBSYNdVmwewbW-8yybKvpxweZZjLhsY",
          authDomain: "hermax-app.firebaseapp.com",
          projectId: "hermax-app",
          appId: "1:526126871825:web:e91072e8c0f77e177548b0"
        });
      }
      fbAuth = firebase.auth();
      fbAuth.onAuthStateChanged(async (u) => {
        const prevUid = fbUser ? fbUser.uid : null;
        const hadUser = Boolean(getUser());
        fbUser = u || null;
        if (fbUser) {
          try {
            const tok = await fbUser.getIdToken();
            const res = await apiJsonFetch("/api/store", {
              method: "POST",
              headers: { "Content-Type": "application/json", "Authorization": "Bearer " + tok },
              body: JSON.stringify({ action: "googleSession" })
            });
            const payload = res.ok ? await res.json() : null;
            const mapped = payload && payload.ok ? payload.mapped : null;
            if (mapped && mapped.handle) {
              const previous = getUser();
              localStorage.setItem("herstore_user", JSON.stringify({
                uid: fbUser.uid,
                handle: mapped.handle,
                name: mapped.name || fbUser.displayName || mapped.handle,
                avatar: previous && previous.uid === fbUser.uid ? previous.avatar || fbUser.photoURL || "" : fbUser.photoURL || ""
              }));
            } else {
              localStorage.removeItem("herstore_user");
            }
          } catch (_) {}
        } else {
          const curLocal = getUser();
          if (!curLocal || !curLocal.tgId) localStorage.removeItem("herstore_user");
        }
        if (resolveAuthReady) { resolveAuthReady(); resolveAuthReady = null; }
        const h = window.location.hash || "";
        const inMessages = h === "#messages" || h.startsWith("#chat=");
        const curUser = getUser();
        if (fbUser || curUser) {
          if (inMessages) {
            if (!hadUser || !window.HSMessages?.isOpen() || (fbUser ? fbUser.uid : null) !== prevUid) {
              handleRoute();
            }
          } else if (h === "#account" || h.startsWith("#app=")) {
            handleRoute();
          }
        } else if (inMessages) {
          if (window.HSMessages) window.HSMessages.clear();
          handleRoute();
        }
      });
    } catch (_) {
      if (resolveAuthReady) { resolveAuthReady(); resolveAuthReady = null; }
    }
  } else if (resolveAuthReady) {
    resolveAuthReady();
    resolveAuthReady = null;
  }
  const VERIFIED_BADGE = `<span class="verified-badge" title="Подтверждённый разработчик"><svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M12 2 14.9 4.2l3.6-.3 1.1 3.4 3 2-1.1 3.4 1.1 3.4-3 2-1.1 3.4-3.6-.3L12 22l-2.9-2.2-3.6.3-1.1-3.4-3-2 1.1-3.4-1.1-3.4 3-2 1.1-3.4 3.6.3L12 2zm-1.2 13.3 5.5-5.5-1.4-1.4-4.1 4.1-1.9-1.9-1.4 1.4 3.3 3.3z"/></svg></span>`;
  function avatarInnerHtml(avatar, label) {
    const source = typeof avatar === "string" ? avatar : "";
    if (/^https?:\/\//i.test(source) || source.startsWith("data:image/") || source.startsWith("assets/")) {
      return `<img src="${escapeHtml(source)}" alt="" loading="lazy" />`;
    }
    return escapeHtml(String(label || "H").charAt(0).toUpperCase());
  }
  function authorHtml(handle, name, avatar, showBadge) {
    const h = String(handle || "").toLowerCase();
    const isDev = h === "dlz10" && showBadge !== false;
    const av = name ? `<span class="mini-avatar">${avatarInnerHtml(avatar, name)}</span>` : "";
    const label = name ? `${av}${escapeHtml(name)} <span class="review-meta">@${escapeHtml(h)}</span>` : `@${escapeHtml(h)}`;
    return `<a href="#u=${encodeURIComponent(h)}" data-stop-card style="color:inherit;text-decoration:none;display:inline-flex;align-items:center;gap:6px;">${label}${isDev ? VERIFIED_BADGE : ""}</a>`;
  }
  const BADGE_DEFS = {
    verified:   { label: "Проверенный",    icon: "assets/icons/badge_verified.svg" },
    owner:      { label: "Создатель",      icon: "assets/icons/badge_owner.svg" },
    dev:        { label: "Разработчик",    icon: "assets/icons/badge_dev.svg" },
    team:       { label: "Команда HerMax", icon: "assets/icons/badge_team.svg" },
    partner:    { label: "Партнёр / Канал",icon: "assets/icons/badge_partner.svg" },
    supporter:  { label: "Саппортер",      icon: "assets/icons/badge_supporter.svg" },
    vip:        { label: "VIP",            icon: "assets/icons/badge_vip.svg" },
    sponsor:    { label: "Спонсор",        icon: "assets/icons/badge_sponsor.svg" },
    donor:      { label: "Меценат",        icon: "assets/icons/badge_donor.svg" },
    booster:    { label: "Бустер",         icon: "assets/icons/badge_booster.svg" },
    early:      { label: "Ранний доступ",  icon: "assets/icons/badge_early.svg" },
    hermax:     { label: "HerMax",         icon: "assets/icons/badge_hermax.svg" },
    hergram:    { label: "HerGram",        icon: "assets/icons/badge_hergram.svg" },
    hertok:     { label: "HerTok",         icon: "assets/icons/badge_hertok.svg" },
    herstore:   { label: "HerStore",       icon: "assets/icons/badge_herstore.svg" },
    friend:     { label: "Друг @dlzher",   icon: "assets/icons/badge_friend.svg" },
    kitty:      { label: "Котик HerMax",   icon: "assets/icons/badge_kitty.svg" },
    heart:      { label: "Любимчик",       icon: "assets/icons/badge_heart.svg" },
    flame:      { label: "Огонёк",        icon: "assets/icons/badge_flame.svg" },
    music:      { label: "Меломан",        icon: "assets/icons/badge_music.svg" },
    dj:         { label: "Вайб / DJ",      icon: "assets/icons/badge_dj.svg" },
    sound:      { label: "Аудиофил",       icon: "assets/icons/badge_sound.svg" },
    star:       { label: "Звезда",         icon: "assets/icons/badge_star.svg" },
    gift:       { label: "Подарочный",     icon: "assets/icons/badge_gift.svg" },
    legend:     { label: "Легенда",        icon: "assets/icons/badge_legend.svg" },
    trophy:     { label: "Чемпион",        icon: "assets/icons/badge_trophy.svg" },
    bug_hunter: { label: "Баг-хантер",     icon: "assets/icons/badge_bug_hunter.svg" },
    beta:       { label: "Бета-тестер",    icon: "assets/icons/badge_beta.svg" },
    designer:   { label: "Дизайнер",       icon: "assets/icons/badge_designer.svg" },
    media:      { label: "Контент-мейкер", icon: "assets/icons/badge_media.svg" },
    night:      { label: "AMOLED",         icon: "assets/icons/badge_night.svg" },
    ghost:      { label: "Призрак",        icon: "assets/icons/badge_ghost.svg" },
    gamer:      { label: "Геймер",         icon: "assets/icons/badge_gamer.svg" },
    chill:      { label: "Чилл",           icon: "assets/icons/badge_chill.svg" }
  };
  const BADGE_ALIASES = {
    creator: "owner", patron: "donor", official: "partner", mod: "team",
    og: "early", fire: "flame", lightning: "booster", sparkles: "legend",
    rocket: "early", moon: "night", coffee: "chill", headphones: "dj",
    donor_gold: "donor", donor_cat: "kitty", paw: "kitty", h: "hermax",
    channel: "partner", bot: "verified", creator_media: "media", spark: "legend"
  };
  function resolveBadgeDef(key) {
    const clean = String(key || "").toLowerCase().trim();
    return BADGE_DEFS[clean] || BADGE_DEFS[BADGE_ALIASES[clean]] || null;
  }
  function renderBadgesHtml(badgeMapOrArr, isDev) {
    const map = {};
    if (Array.isArray(badgeMapOrArr)) {
      badgeMapOrArr.forEach((b) => { if (b && b.id) map[b.id] = true; });
    } else if (badgeMapOrArr && typeof badgeMapOrArr === "object") {
      Object.assign(map, badgeMapOrArr);
    }
    if (isDev) { map.owner = true; map.dev = true; map.verified = true; map.hermax = true; map.flame = true; }
    const keys = Object.keys(map).filter((k) => map[k] && resolveBadgeDef(k));
    if (!keys.length) return "";
    return `<div class="profile-badges-row">${keys.map((k, i) => {
      const def = resolveBadgeDef(k);
      return `<span class="profile-badge-pill" style="--i:${i}"><img src="${def.icon}" alt="" /><span>${escapeHtml(def.label)}</span></span>`;
    }).join("")}</div>`;
  }
  function censorText(str) {
    let out = String(str || "").replace(/https?:\/\/\S+|t\.me\/\S+/gi, "[ссылка удалена]");
    const bad = /(ху[йяеёи]|пизд|бля[дт]?|еба[тлн]|ёб|сук[аи]|муд[аио]|пидор|шлюх|гандон|fuck|bitch|shit|whore)/gi;
    return out.replace(bad, "***");
  }
  const appsGrid = document.getElementById("appsGrid");
  const emptySearch = document.getElementById("emptySearch");
  const searchInput = document.getElementById("searchInput");
  const resetSearchBtn = document.getElementById("resetSearchBtn");
  const snackbar = document.getElementById("snackbar");
  const lightboxDialog = document.getElementById("lightboxDialog");
  const lightboxImg = document.getElementById("lightboxImg");
  const lightboxCaption = document.getElementById("lightboxCaption");
  const lightboxClose = document.getElementById("lightboxClose");
  const themeColorMeta = document.querySelector('meta[name="theme-color"]');

  const THEME_COLORS = {
    violet: { light: "#f8f5fc", dark: "#131118" },
    ocean: { light: "#f4f8fc", dark: "#0f1419" },
    sage: { light: "#f4f8f3", dark: "#101511" },
    mono: { light: "#f6f6f7", dark: "#111114" }
  };

  const APPS = {
    hermax: {
      id: "hermax",
      official: true,
      trust: "official",
      isCommunity: false,
      authorHandle: "dlz10",
      category: "messenger",
      name: "HerMax",
      base: "MAX 26.46.1",
      baseVersion: "26.46.1",
      version: "2.8.0",
      packageName: "ru.oneme.app",
      minAndroid: "Android 8.0+",
      sizeMb: "112.7 МБ",
      publishedAt: "2026-12-27",
      available: true,
      statusType: "available",
      statusLabel: "v2.8.0 · Скачать",
      icon: "assets/icons/icon_hermax.svg",
      apkUrl: "https://herstore.fun/download/HerMax.apk?v=280r4",
      mirrorUrl: "https://github.com/10dlz/HerMax/releases/download/v2.8.0/HerMax.apk",
      repoUrl: "https://github.com/10dlz/HerMax",
      telegramUrl: "https://t.me/HerMaxs",
      telegramLabel: "@HerMaxs",
      sha256: "0e56ee894748953064f3d842c0e8766a29b0a1ed353cb6f13bb38710a70efed6",
      variants: [
        { label: "64-bit (arm64-v8a) · 43.0 МБ", apkUrl: "https://herstore.fun/download/HerMax-arm64-v8a.apk?v=280r4" },
        { label: "32-bit (armeabi-v7a) · 37.9 МБ", apkUrl: "https://herstore.fun/download/HerMax-armeabi-v7a.apk?v=280r4" }
      ],
      shortDesc: "Мод MAX 26.46.1 на собственном сервере в Москве (без Firebase и VPN): M3 Expressive и Bubble Studio, музыка во всех профилях, удалённые сообщения, сейф и виджет огоньков.",
      tags: ["MAX 26.46.1", "64+32 bit", "112.7 МБ", "ru.oneme.app"],
      features: [
        { title: "M3 Expressive, Liquid Glass и Bubble Studio", text: "Пружинные анимации 120 Гц, стеклянная капсула ввода, 4 шейдера пузырей с живым превью, 8 палитр + RGB, каталог тем и .ttf шрифтов прямо в настройках и ссылки hermax://theme." },
        { title: "Профили, музыка и 3D-значки", text: "Свайп вниз в профиле плавно раскрывает аватарку на весь экран как в Telegram, музыка и 34 значка стабильно отображаются во всех профилях, группах и каналах." },
        { title: "Анти-удаление в чате, сейф и огоньки", text: "Удалённые сообщения остаются в диалоге полупрозрачными с плашкой «удалено», медиа-сейф сохраняет фото, ГС и кружки, плюс скрытые чаты по отпечатку/PIN, фильтры диалогов и виджет огоньков." }
      ],
      screens: [
        { src: "assets/screens/mockup_chats_streaks_1080x1920.png?v=251", title: "Liquid Glass iOS 26 и чаты" },
        { src: "assets/screens/mockup_profile_music_badges_1080x1920.png?v=251", title: "Профиль, музыка и значки" },
        { src: "assets/screens/mockup_settings_studio_1080x1920.png?v=251", title: "HerMax Studio 2.5" },
        { src: "assets/screens/hermax_privacy_1080x1920.png?v=251", title: "Анти-удаление Pro и приватка" },
        { src: "assets/screens/mockup_welcome_banner_1080x1920.png?v=251", title: "Огоньки 1-на-1 и фильтры" }
      ],
      changelog: [
        {
          tag: "v2.8.0",
          date: "2026-12-27",
          items: [
            "Хотфикс v2.8.0 (r4): пересобраны все три APK (Universal, arm64-v8a и armeabi-v7a) с единой проверкой подлинности клиента — полностью исправлен вход по SMS/коду для 64-bit и 32-bit устройств",
            "Фикс v2.8.0 (r3): исправлена загрузка сообщений в чатах и сессия в MAX 26.46.1, 100% синхронизация и активация промокодов значков, Анти-редактирование и Анти-удаление на уровне БД",
            "Приватность: закрыты публичные дампы ID на сервере и в моде, точечная загрузка значков, теги/публикация стиля по умолчанию отключены, убраны нерабочие заглушки в настройках",
            "Музыка в профиле: полные версии треков (без ограничения 30 сек) и почти все русские и зарубежные артисты с автоподбором треков в профилях",
            "Переезд на свежую базу MAX 26.46.1 + собственный московский собственный сервер в Москве без Firebase и без VPN (ставится поверх HerMax 2.7.x / 2.8.0)"
          ]
        },
        {
          tag: "v2.7.2",
          date: "2026-12-26",
          items: [
            "Приватность облака: убрана автоотправка ID при запуске мода — профиль передаётся только при настроенной музыке с треком, вайбе или цветах, добавлен тумблер «Облачная синхронизация стиля»",
            "Без VPN в РФ: коды, облако и загрузки работают через собственный сервер в Москве",
            "Устанавливается поверх HerMax 2.7.0 / 2.7.1 без удаления (до удаления официального MAX обязательно поставьте пароль для входа)"
          ]
        },
        {
          tag: "v2.7.1",
          date: "2026-12-25",
          items: [
            "100% без VPN в РФ: активация кодов значков и синхронизация облачных значков переведены на московский сервер с автоматическим резервом",
            "OTA-обновления, каталог дополнений и ссылки внутри приложения переведены на herstore.fun и быстрое московское зеркало загрузок",
            "Устанавливается поверх HerMax 2.7.0 без потери данных (официальный MAX перед первой установкой нужно удалить)"
          ]
        },
        {
          tag: "v2.7.0",
          date: "2026-12-14",
          items: [
            "Умный OTA-обновлятор с ABI и докачкой: автоматически подбирает лёгкий APK под процессор устройства (arm64-v8a ~39.0 МБ / armeabi-v7a ~38.0 МБ), проверяет SHA-256 и поддерживает докачку по HTTP Range",
            "Интерактивный 3D-обзор значков в профилях: нажимайте на любой значок в ленте «Все значки профиля» для мгновенного переключения 3D-карточки, свечения и описания прямо в шторке",
            "Быстрый «Обзор непрочитанных» без прочтения: долгое нажатие на чип «Непрочитанные» открывает превью всех непрочитанных диалогов с копированием текста и переходом без отправки отметки прочтения + живой счётчик на чипе «Огоньки»",
            "Очистка Сейфа медиа и полный бэкап настроек: удаление старых вложений (>14 дн.) или полная очистка Сейфа прямо в Анти-удалении Pro, а экспорт/импорт JSON теперь сохраняет все параметры тем, пузырей, шрифтов и приватности"
          ]
        },
        {
          tag: "v2.5.0",
          date: "2026-12-04",
          items: [
            "Интерфейс Material 3 Expressive: пружинная физика 60–120 Гц, сцепленные карточки настроек, 3D-осмотр значков и плавный скролл чатов без фризов",
            "Профили без багов: музыка и значки работают при любом открытии профиля, а свайп вниз раскрывает полноразмерную аватарку прямо в шапке как в Telegram",
            "Анти-удаление прямо в переписке: удалённые сообщения остаются полупрозрачными с пометкой «удалено», добавлены полная история правок и сейф удалённых фото, ГС и кружков",
            "Liquid Glass 2.0 и Bubble Studio: парящая капсула ввода, 4 стиля пузырей сообщений с живым превью и быстрые фильтры диалогов над списком чатов",
            "Скрытый сейф чатов по отпечатку/PIN, белый список невидимки, виджет огоньков на рабочий стол, ссылки тем hermax://theme и встроенный каталог шрифтов и тем HerStore"
          ]
        },
        {
          tag: "v2.4.0",
          date: "2026-12-02",
          items: [
            "Полный редизайн Material You 3 + Google Pixel Settings: 8 палитр (Pixel Lime, Blossom, Ocean, Sage, Lavender, Violet, Gold, Mono), свой RGB-акцент, 38 векторных иконок без эмодзи, единый Top App Bar и поиск по настройкам",
            "Восстановлены гудки и звук голоса в звонках: отключено сжатие аудиоресурсов звонков и исправлено определение сети в WebRTC",
            "Обновлена активация кодов и облачных значков под актуальную схему HerStore (профили, группы, каналы и ссылки hermax://redeem)",
            "BottomSheet-диалоги вместо белых системных окон, M3-переключатели и обновлённый «Архив удалённых и правок»"
          ]
        },
        {
          tag: "v2.3.1",
          date: "2026-12-01",
          items: [
            "Исправлен вылет при открытии «Настроек MAX / HerMax Studio» (VerifyError) и профилей пользователей/чатов",
            "34 векторных значка Material You 3 Duotone (Саппортер, VIP, Спонсор, Меценат, Бустер, Котик HerMax, Легенда и др.)",
            "Значки и копирование ID работают в личных чатах, группах и каналах + активация кодов и ссылок hermax://redeem"
          ]
        },
        {
          tag: "v2.3.1",
          date: "2026-12-05",
          items: [
            "Новая 3-проходная оптическая капля Liquid Glass на нижней панели: выпуклая линза выпирает за границы дока, в реальном времени увеличивает (до 1.28×) и преломляет контент прямо внутри контура капли, с глянцевым куполом, нижней каустикой и хрустальным бликом",
            "Исправлены все баги нижней панели: починена пружинная анимация при тапе (selectTab -> onHerTabSelected), убран аппаратный обрез капли (LAYER_TYPE_HARDWARE), починен скраббинг пальцем и синхронизация с ViewPager"
          ]
        },
        {
          tag: "v2.3",
          date: "2026-12-01",
          items: [
            "34 векторных значка Material You 3 Duotone (Саппортер за донат, VIP, Спонсор, Меценат, Бустер, Котик HerMax, Легенда и др.)",
            "Значки и копирование ID работают не только в личных чатах, но и в группах и каналах (шапка, список чатов, профиль)",
            "Активация сложных кодов (ABCD_123FHG456) и глубоких ссылок hermax://redeem прямо внутри приложения и в Настройках"
          ]
        },
        {
          tag: "v2.2",
          date: "2026-11-27",
          items: [
            "Добавлена подсказка и кнопка «Обновить профили» в разделе значков для быстрой синхронизации с облаком",
            "Обновлён интерфейс раздела значков и облачной синхронизации в едином стиле без эмодзи"
          ]
        },
        {
          tag: "v2.1",
          date: "2026-11-26",
          items: [
            "Облачная синхронизация значков, выдачи от владельца, 30-сек превью музыки, вайбов и цветов",
            "Исправлена форма «Волна» + новые рамки (Сквиркл, Соты, Неон): аватар обрезается под форму рамки",
            "Стеклянная нижняя панель Liquid Glass с анимированной капсулой и скрытием лишних вкладок",
            "UI Zoom (85%–130%) и выбор собственного цвета акцента Monet прямо в настройках",
            "Полный AyuGram: реальное анти-удаление и анти-редактирование, Архив, без прослушки ГС, фото 98%",
            "Видимая плашка «Огоньки в HerMax» в списке чатов, прогресс с 0/3 и заморозка на 24ч"
          ]
        },
        {
          tag: "v2.0",
          date: "База 26.34.1",
          items: [
            "Новый интерфейс настроек Material You 3 с крутилкой и категориями",
            "Обход детекта VPN для сообщений и звонков",
            "Подтверждение звонка и маскировка номера телефона",
            "Очистка кэша MAX и безопасный откат настроек мода"
          ]
        }
      ],
      installSteps: [
        "ВАЖНО (ДО удаления оригинального MAX!): зайдите в официальный MAX → Настройки → Безопасность → Пароль для входа и обязательно поставьте пароль (и по возможности войдите в web.max.ru). Если удалить MAX без пароля, сервер самого MAX потом потребует подтверждение через Госуслуги даже в обычном MAX! Мы не несём ответственности за ваши аккаунты при несоблюдении инструкции.",
        "После создания пароля полностью удалите оригинальный MAX (подписи пакетов различаются). Проверьте «Клонирование / Двойные приложения» и «Второе пространство», чтобы не осталось дубликата.",
        "Скачайте HerMax.apk с HerStore (без VPN через московский сервер) и разрешите установку. Если уже стоит HerMax 2.7.x — просто ставьте 2.8.0 поверх без удаления.",
        "Последующие обновления приходят автоматически при запуске или через HerMax Studio → Система."
      ]
    },
    "hermax-pc": {
      id: "hermax-pc",
      official: true,
      trust: "official",
      isCommunity: false,
      authorHandle: "dlz10",
      category: "messenger",
      name: "HerMax PC",
      base: "Windows 10/11 · x64",
      baseVersion: "MAX Desktop Native",
      version: "2.8.0",
      packageName: "HerMax-PC-v2.8.0-Setup.exe",
      minAndroid: "Windows 10/11 (x64)",
      sizeMb: "208.6 МБ",
      publishedAt: "2026-12-26",
      available: true,
      statusType: "available",
      statusLabel: "v2.8.0 · PC",
      icon: "assets/icons/icon_hermax_pc.svg",
      apkUrl: "https://herstore.fun/download/HerMax-PC-v2.8.0-Setup.exe",
      mirrorUrl: "https://github.com/10dlz/HerMax/releases/download/v2.8.0/HerMax-PC-v2.8.0-Setup.exe",
      repoUrl: "https://github.com/10dlz/HerMax/releases/tag/v2.8.0",
      telegramUrl: "https://t.me/HerMaxs",
      telegramLabel: "@HerMaxs",
      sha256: "2e6968007b54617df1748c081ea356766f3aaa6efd133db78ee69194cc626dad",
      shortDesc: "Нативный HerMax v2.8.0 для Windows PC на собственном сервере в Москве (без Firebase и VPN): обои чатов, гирлянда, снег и угольки, Котики Her 2.0, 7 форм аватарок + 9 рамок, островок музыки, свои шрифты .ttf, Призрак и Сейф по PIN.",
      tags: ["Windows 10/11", "x64 Native", "208.6 МБ", "Setup.exe"],
      features: [
        { title: "Нативный C++ / Qt 6 · Без Electron и браузера", text: "Встроен прямо в официальный ПК-клиент MAX: нативные звонки, стикеры, кэш, мгновенный запуск и отдельная вкладка «HerMax PC» в настройках с полным переносом функций v2.8.0 с телефона." },
        { title: "Котики Her 2.0, обои, гирлянда и M3 Expressive", text: "9 оригинальных спрайтов котиков Her, гирлянда Эдисон, снег/иней/угольки, 7 форм аватарок с 9 рамками по контуру, островок музыки, свой шрифт .ttf, масштаб интерфейса и наборы HMX2:." },
        { title: "Призрак, Анти-удаление и Сейф чатов по PIN", text: "Отключение отчётов прочтения и набора, доверенные чаты, сохранение удалённых сообщений и истории правок, подтверждение звонка, скрытый Сейф по PIN и облачные значки без Firebase." }
      ],
      screens: [],
      changelog: [
        {
          tag: "v2.8.0",
          date: "2026-12-26",
          items: [
            "Полный уход от Firebase RTDB на собственный московский сервер: облачные значки, профили музыки и вайба, активация кодов и проверка обновлений работают в РФ без VPN",
            "Приватность: убрана отправка ID при пустых параметрах — профиль передаётся только при реально включённой музыке с треком или статусе вайба, общие списки пользователей закрыты",
            "Свежие иконки и ресурсы RCC, обновлённые ссылки на herstore.fun и диалог «Что нового в HerMax v2.8.0»"
          ]
        },
        {
          tag: "v2.7.0",
          date: "2026-12-23",
          items: [
            "Полный перенос функций HerMax v2.7.0 на Windows 10/11 x64: обои чатов, гирлянда Эдисон, снег/угольки/иней, островок музыки, Eco-режим и пресеты HMX2:",
            "7 форм аватарок и 9 рамок по контуру, кастомные шрифты (.ttf) и масштаб текста, редактор раскладки, чипы фильтров чатов и серии огоньков (Streaks)",
            "Котики Her 2.0 на наших спрайтах, Призрак + исключения, Анти-удаление в чатах, Сейф по PIN, облачные значки и профиль без перезапуска",
            "Исправлена ошибка загрузки настроек PIN-кода, из-за которой главное окно могло не открываться при старте"
          ]
        }
      ],
      installSteps: [
        "Скачайте установщик HerMax-PC-v2.8.0-Setup.exe (208.6 МБ) с HerStore (быстрое зеркало без VPN) или GitHub Releases.",
        "Если Windows SmartScreen покажет предупреждение «Неизвестный издатель» — нажмите «Подробнее» → «Выполнить в любом случае» и дождитесь распаковки.",
        "Запустите HerMax с ярлыка на рабочем столе; настройки мода открываются в Настройки → HerMax PC."
      ]
    },
    hergram: {
      id: "hergram",
      official: true,
      trust: "official",
      isCommunity: false,
      authorHandle: "dlz10",
      category: "messenger",
      name: "HerGram",
      base: "Telegram Android",
      baseVersion: "13.1.1",
      version: "2.4.1",
      packageName: "xyz.dlz10.hergram",
      minAndroid: "Android 6.0+ · 32 & 64-bit",
      sizeMb: "67.8 МБ",
      publishedAt: "2026-12-14",
      available: true,
      statusType: "available",
      statusLabel: "v2.4.1 · Скачать",
      icon: "assets/icons/icon_hergram.svg",
      apkUrl: "https://herstore.fun/download/HerGram-2.4.1-universal.apk",
      variants: [
        { label: "64-bit (arm64-v8a) · 38.0 МБ", apkUrl: "https://herstore.fun/download/HerGram-2.4.1-arm64.apk" },
        { label: "32-bit (armeabi-v7a) · 36.8 МБ", apkUrl: "https://herstore.fun/download/HerGram-2.4.1-arm32.apk" }
      ],
      mirrorUrl: "https://github.com/10dlz/HerGram/releases/download/v2.4.1/HerGram-2.4.1-universal.apk",
      repoUrl: "https://github.com/10dlz/HerGram",
      telegramUrl: "https://t.me/HerGramMod",
      telegramLabel: "@HerGramMod",
      sha256: "e2be99d16182aa3cafa3c089aedbf57f3760b2856eaea248662c35c528ae8dbd",
      shortDesc: "Мод Telegram 13.1.1 (xyz.dlz10.hergram): система плагинов (8 модулей + свои правила/макросы + HERPLUGIN:), блокировка рекламы в каналах, полный режим Призрака, Material You 3 Expressive, iOS 26 Liquid Glass и сборки 32-bit, 64-bit и Universal.",
      tags: ["Telegram", "32 & 64-bit", "Плагины", "xyz.dlz10.hergram"],
      features: [
        { title: "Система плагинов HerPlugins и макросы", text: "8 встроенных модулей (/calc, /b64 /rot13 /hex, макросы ;;shrug и %date%/%rand%, эффекты /mock /vapor /zalgo, 8 Unicode-шрифтов, Чистые ссылки+), конструктор своих плагинов без кода и обмен кодами HERPLUGIN:." },
        { title: "Уникальные фишки + Полный режим Призрака", text: "Блокировка рекламы в каналах (Sponsored Telegram), анти-датчик приближения ГС, выбор двойного тапа (Реакция / Ответ / Копия), HD-фото 95%, тихая отправка, в начало чата, инспектор шифров и режим Призрака (+ истории)." },
        { title: "Material You 3 Expressive + iOS 26 Liquid Glass", text: "Настоящий Material You 3 (Авто/Белая/Тёмная/AMOLED, 14 палитр, 360° HSV-спектр, 12 форм аватарок), 3-проходная оптическая капля iOS 26 на панели, AyuGram 2.1, 28 значков и сборки 32-bit / 64-bit / Universal." }
      ],
      screens: [
        { src: "assets/screens/hergram_plugins.png?v=5", title: "Плагины и макросы v2.4" },
        { src: "assets/screens/hergram_plugins_chat.png?v=5", title: "Плагины в чате" },
        { src: "assets/screens/hergram_plugins_builder.png?v=5", title: "Конструктор плагинов" },
        { src: "assets/screens/hergram_plugins_inspector.png?v=5", title: "Декодер и Призрак" },
        { src: "assets/screens/hergram_glass_tabs.png?v=4", title: "HerGram Studio" },
        { src: "assets/screens/hergram_themes_shapes.png?v=4", title: "Темы и живое превью" },
        { src: "assets/screens/hergram_badges_codes.png?v=4", title: "Спектр и 12 форм аватарок" },
        { src: "assets/screens/hergram_nav_glass.png?v=4", title: "Панель iPhone Glass" },
        { src: "assets/screens/hergram_ayugram.png?v=4", title: "Чаты и AyuGram 2.1" }
      ],
      changelog: [
        {
          tag: "v2.4.1",
          date: "2026-12-14",
          items: [
            "Стеклянные кнопки в Профиле и Настройках (вместо ярких белых прямоугольников): полупрозрачное дымчатое стекло с тонким 1dp ободком и белыми иконками",
            "Исправлена светло-серая шапка Настроек (белый текст больше не сливается с фоном), улучшен дымчато-графитовый стиль для моно/светлого акцента и читаемость счётчика вкладок (52) + нижней полосы навигации",
            "Исправлен контакт разработчика на актуальный @HerDlz (вместо старого @dlz10)"
          ]
        },
        {
          tag: "v2.4",
          date: "2026-12-07",
          items: [
            "Полная система плагинов HerPlugins (8 встроенных модулей + конструктор своих правил/regex//команд и редактор макросов ;;ключ) с кодами HERPLUGIN:, ссылками hergram://plugin и быстрой кнопкой в чате",
            "Мульти-архитектурный релиз для всех Android-устройств: Universal (64+32 bit + x86), 64-bit (arm64-v8a) и 32-bit (armeabi-v7a) с автоопределением CPU в HerUpdater",
            "Блокировка рекламы в каналах и ботах, защита датчика приближения (ГС/кружки), выбор двойного тапа (Реакция / Ответ / Копия), HD-фото 95% и тихая отправка по умолчанию",
            "Полный режим Призрака в 1 тап (+ скрытный просмотр историй), инспектор сообщений с декодером шифров, прыжок в начало чата, аналитика Studio, тост при удалении и полный бэкап профиля HERBACKUP:"
          ]
        },
        {
          tag: "v2.3.1",
          date: "2026-12-05",
          items: [
            "Новая 3-проходная оптическая капля Liquid Glass на нижней панели и личный ключ подписи @dlz10",
            "Исправлены все баги нижней панели и синхронизация с ViewPager"
          ]
        },
        {
          tag: "v2.3",
          date: "2026-12-04",
          items: [
            "Настоящий Google Material You 3 Expressive: переписаны все 6 экранов HerGram Studio без эмодзи, белых системных диалогов и нижней плашки (пружинные переключатели, сегменты, слайдеры и 360° спектр)",
            "Режимы Авто / Белая / Тёмная / AMOLED (#000000), 14 палитр + выбор любого цвета спектра + HEX + Monet + живое превью (морфинг аватарок, пузыри, рабочий мини-док) и экспорт/импорт тем HGTHEME",
            "Нижняя панель iPhone iOS 26 Liquid Glass 1-в-1: чистая капсула в покое, физическая капля с зумом 1.125× и параллаксом при свайпе и драге, починены все баги переключения (двойной клик, ViewPager), 4 стиля панели и компактные вкладки",
            "12 форм аватарок Material You 3 (Волна 12, Клевер 4, Печенье 7, Цветок 9, Арка M3, Всплеск и др.) с починенной обрезкой по всему приложению (AvatarDrawable + ImageReceiver)",
            "Исправлены фризы серий переписки (асинхронная очередь БД), убран мёртвый тумблер и спам-баннер; добавлены «Скрыть истории», «Отключить следующий канал» и «Секунды в сообщениях»"
          ]
        },
        {
          tag: "v2.2",
          date: "2026-12-03",
          items: [
            "iOS 26 Liquid Glass вкладки (HerGlassLens): плавающая матовая капсула с пружинной физикой, выпуклым расширением капли при перетаскивании (160 мс), зумом 1.075× и призматической рамкой (3 уровня)",
            "Живая интерактивная превью-карточка в «Оформлении и иконках» + диалог обновлений HerUpdater с changelog",
            "Невидимка и Нечиталка: отключение readHistory, скрытие «печатает…» и прослушивания ГС/кружков, подтверждение стикеров + быстрый тумблер в меню чатов",
            "AyuGram 2.1: полноценный «Архив удалённых (N)» до 500 сообщений с отправителем, временем и копированием + счётчик правок «История изменений (N)»",
            "ПК-админка badge_admin.py --post и пункт [8] для автодропа кодов значков прямо в @HerGramMod"
          ]
        },
        {
          tag: "v2.1",
          date: "2026-12-01",
          items: [
            "28 векторных облачных значков (4 формы герба, градиенты, до 3 значков рядом), включая Саппортер / Патрон / Донат-Котик",
            "Активация сложных кодов (ABCD_123FHG456) и ссылок в приложении и на сайте + прокси /api/hergram-badges без VPN и полная поддержка групп и каналов",
            "AyuGram 2.0: удалённые сообщения становятся приглушённо-серыми с пометкой «удалено», плавные изменения (420 мс) + анимированный diff правок",
            "10 палитр + свой HEX-цвет, скругление пузырей (4–22 dp), размер шрифта, 8 форм аватарок, подтверждение звонка и копирование Telegram ID в профиле"
          ]
        },
        {
          tag: "v2.0",
          date: "2026-11-28",
          items: [
            "Полностью переписанная clean-room архитектура xyz.dlz10.hergram (код и патч хуков открыты на GitHub)",
            "Фирменная тема Material You 3 Violet, облачные бейджи и профиль через Firebase RTDB",
            "Исправлена вечная загрузка при входе (реальные API ключи, таймауты, 15-сек watchdog и выбор прокси)"
          ]
        }
      ],
      installSteps: [
        "У HerGram отдельный пакет xyz.dlz10.hergram — удалять официальный Telegram не нужно, оба клиента работают параллельно.",
        "Выберите сборку: Universal (подходит для всех Android — 64-bit, 32-bit и эмуляторов), 64-bit (arm64-v8a) для современных телефонов или 32-bit (armeabi-v7a) для старых устройств.",
        "Откройте Настройки → HerGram Studio → Плагины и макросы, чтобы включить модули или создать свои правила."
      ]
    },
    hertok: {
      id: "hertok",
      official: true,
      trust: "official",
      isCommunity: false,
      authorHandle: "dlz10",
      category: "media",
      name: "HerTok",
      base: "TikTok 48.0.3",
      baseVersion: "48.0.3",
      version: "3.1.2",
      packageName: "com.zhiliaoapp.musically",
      minAndroid: "Android 6.0+ · arm64",
      sizeMb: "487.7 МБ",
      publishedAt: "2026-12-27",
      available: true,
      statusType: "available",
      statusLabel: "v3.1.2 · Скачать",
      icon: "assets/icons/icon_hertok.svg",
      apkUrl: "https://herstore.fun/download/HerTok.apk",
      mirrorUrl: "https://github.com/10dlz/HerTok/releases/download/v3.1.2/HerTok.apk",
      repoUrl: "https://github.com/10dlz/HerTok",
      telegramUrl: "https://t.me/HerT0k",
      telegramLabel: "@HerT0k",
      sha256: "7de7771ca49ec5dba48c195ebb93661e6ae0d99a856efddc78b26802eceebdf6",
      shortDesc: "TikTok 48.0.3 с настоящим живым iOS 26 Liquid Glass (RU/EN и любой язык TikTok, оптическая капля вкладки, 6 зон без нагрева, ползунки радуги/преломления/блюра), плагинами HerPlugin, Pixel Material You и 8 иконками.",
      tags: ["TikTok 48.0.3", "487.7 МБ", "Liquid Glass", "Auto RU/EN", "com.zhiliaoapp.musically"],
      features: [
        { title: "Живой iOS 26 Liquid Glass (AGSL + RenderNode)", text: "Под панелью вживую преломляется настоящий контент ленты, чатов и сетки профиля без полос и лагов; оптическая капля вкладки, радуга по краям, слипание капель, 6 тумблеров «Где использовать liquid glass» (без нагрева) и ползунки радуги, преломления и блюра." },
        { title: "Платформа плагинов HerPlugin (.htp / .htjs / .htui)", text: "Компилируемые DEX-плагины (.htp), скрипты прямо на телефоне (.htjs), пакеты стилей (.htui), онлайн-каталог и 7 рабочих встроенных модулей: обход запрета скриншотов, массовое скачивание профиля, сохранение медиа/ГС ЛС, Motion Blur, чистый экран, стиль удалённых ЛС и фиксер 48.0.3." },
        { title: "Pixel Material You, 8 иконок и мгновенный профиль", text: "Статичный скруглённый док Monet Material You, сброс «Как оригинальный TikTok» в 1 клик, 8 вариаций иконки в Studio, мгновенный профиль, «Безопасный вход» и надёжные удалённые ЛС (серый + корзинка)." }
      ],
      screens: [
        { src: "assets/screens/hertok_studio.png?v=3", title: "HerTok Studio v2.4 и Bento 2×2" },
        { src: "assets/screens/hertok_streaks.png?v=3", title: "Расписание Авто-огоньков и dlz10.xyz" },
        { src: "assets/screens/hertok_timepicker.png?v=3", title: "Выбор времени HH:MM и пресеты" },
        { src: "assets/screens/hertok_themes.png?v=3", title: "Material You 3, спектр и аватары" },
        { src: "assets/screens/hertok_dock.png?v=3", title: "Нижняя панель iPhone Liquid Glass" }
      ],
      changelog: [
        {
          "tag": "v3.1.2",
          "date": "2026-12-27",
          "items": [
            "Исправлена работа Liquid Glass на английском и глобальном TikTok (Redmi Note 15 Pro и др.): распознавание вкладок на любом языке, 5-слотный fallback и повторная привязка после холодного старта",
            "Добавлен автоперевод интерфейса HerTok (Auto RU/EN) и быстрый переключатель [RU]/[EN] в HerTok Studio и настройках (Dock, меню и HerPlugin)",
            "Исправлено падение ника и описания видео под нижнюю панель и на полосу перемотки при сдвиге ленты — позиция инфо жёстко фиксируется без провалов и скачков",
            "Увеличен чистый зазор между описанием видео и бегунком перемотки (замер реальной нижней границы текста desc/title)",
            "Исправлено залипание даты публикации при переиспользовании карточек видео в ленте"
          ]
        },
        {
          "tag": "v3.1.1",
          "date": "2026-12-22",
          "items": [
            "Исправлено дёргание/растягивание значка и капли в нижней панели при движении видео — капля теперь реагирует только на тапы и свайпы по самой панели",
            "Исправлено проваливание информации видео (ник, дата, описание) под панель при свайпе и добавлена плавная анимация возврата над полосой перемотки",
            "Добавлена автопроверка обновлений при запуске с предложением обновиться в 1 тап (с проверкой SHA-256 и кнопкой «Пропустить»)"
          ]
        },
        {
          "tag": "v3.1.0",
          "date": "2026-12-22",
          "items": [
            "Живой GPU Liquid Glass (RenderNode + AGSL): под панелью вживую виден, отражается и преломляется настоящий контент экрана (лента, чаты «Входящих», сетка профиля) — полностью убраны вертикальные полосы и зависший старый кадр, исправлен светлый/тёмный адаптивный контраст",
            "Оптическая капля активной вкладки: плавно перетекает при нажатии и свайпе по панели, увеличивает и преломляет иконки/бейджи под собой, сохранены радужная дисперсия по краям, блики и smooth-min слипание капель",
            "Раздел «Где использовать liquid glass» (6 переключателей: Лента, Друзья, Входящие, Профиль, Комментарии и всплывающие окна, Капля активной вкладки): где выключено — обычная непрозрачная панель и полная остановка захвата фона, чтобы телефон не грелся",
            "Отдельные ползунки оптики в HerTok Studio с живым превью и мгновенным применением без перезапуска: «Сила радуги» (0 = выкл), «Сила преломления» и «Блюр»"
          ]
        },
        {
          "tag": "v3.0.0",
          "date": "2026-12-21",
          "items": [
            "Clean-room платформа плагинов HerPlugin (0% чужого кода): форматы .htp (DexClassLoader + CLI SDK), .htjs (скрипты с редактором прямо в приложении) и .htui (пакеты стилей), изоляция сбоев, живой журнал и онлайн-каталог herstore.fun/hertok/plugins.json",
            "7 рабочих встроенных модулей: обход запрета скриншотов, массовое скачивание профиля, сохранение медиа и голосовых из ЛС, Motion Blur ленты, чистый экран и шрифты, стиль удалённых ЛС (серый + корзинка) и фиксер TikTok 48.0.3",
            "Настоящий iOS 26 Liquid Glass (асинхронный PixelCopy для SurfaceView и перелив капсулы при скролле) vs статичный скруглённый Pixel Material You (Monet от обоев Android 12+) + кнопка «Как оригинальный TikTok» в 1 клик",
            "Обновлённая основная иконка и 8 вариаций в Studio (Classic Violet, Liquid Sapphire, Titanium Matte, Crimson Velvet, Sunset Bronze, Arctic Ceramic, Cyber Azure, Obsidian Gold)",
            "Мгновенное открытие профиля (асинхронная индексация, быстрый путь значков и ограниченный обход акцента), защита входа в Google/аккаунт («Безопасный вход» с автопаузой региона) и надёжные удалённые ЛС (перехват LX/0owE;->LIZJ с чтением реального текста из IM-базы)"
          ]
        },
        {
          "tag": "v2.4.8",
          "date": "2026-12-14",
          "items": [
            "Исправлено ложное окрашивание нелайкнутого сердца цветом акцента: выделенное состояние обёрнуто в AccentHeartDrawable, при StateListDrawable / .json Lottie / !liked фильтр на ImageView очищается перед кадром (OnPreDrawListener), а syncDiggHeartAweme читает Aweme.getUserDigg() в первую очередь"
          ]
        },
        {
          "tag": "v2.4.7",
          "date": "2026-12-14",
          "items": [
            "Точные даты видео в ленте: убран приоритет устаревшего аргумента p2 и offscreen-хуки T1/Kr в VideoDescAssem, VideoDescAssem.f4 передаёт актуальный Aweme (v5) первым, добавлен TextWatcher на tv_post_time против сброса LX/08VF, ограничен поиск корня ячейки и исправлено чтение cellProxy",
            "Двойной тап для лайка в ленте снова работает по умолчанию (зоны перемотки по краям выключены по умолчанию)",
            "Нижний док (HerNavStyler) учитывает системные WindowInsets и панели навигации, не перекрывая системные кнопки",
            "Исправлены наложения в ленте (HerSeekBar), убран двойной заголовок во встроенных настройках TikTok -> HerTok, добавлены системные отступы в HerTokStudioActivity и шторках HerMaxSheet, выровнен контур карточек (HerMaxShapes)"
          ]
        },
        {
          "tag": "v2.4.6",
          "date": "2026-12-08",
          "items": [
            "Точные даты на видео и X-Ray: прямая передача VideoItemParams/Aweme из хуков VideoAuthorInfoRelationAssem (T1/Kr/a7/s4) и VideoDescAssem.f4, синхронная привязка без гонки MAIN.post и CELL_BY_AID, очистка старых тегов при переиспользовании ViewHolder, прямой доступ к tv_post_time (LLJLL), резерв Snowflake из aid и запрет fallback на getLatest() в X-Ray",
            "Флагманский UI в 3 стилях (Material You / iOS 26 / Минимал): новые векторные иконки (0 эмодзи), живой статус-баннер с прогрессом (HerMaxSheet), интерактивный OTA-центр обновлений с проверкой SHA-256 и обновлённые стрики (StreakChatPreview)",
            "Профиль и значки: новые рамки аватара (neon, prism, crown) и цвета (rose, emerald, ice), наложение рамки на профиль, живой предпросмотр профиля в Studio, поиск/группировка в диалогах значков и каталог всех 24 значков",
            "Плеер, лента и история: удержание скорости текущего ролика (HerSpeedControl), живой двусторонний ambilight (HerTokPlayer + HerGlassEngine), история до 350 роликов с обложками, фильтрами (Все/Сегодня/Фото/>30с) и быстрым HD-скачиванием, 7-дневный график экранного времени и скрытые настройки ленты/плеера",
            "Живые коты (HerCatPlayground): правильный разворот, поглаживание с мурлыканьем и свечением, сон (zZz), сальто по двойному тапу и кормление рыбкой"
          ]
        },
        {
          "tag": "v2.4.3",
          "date": "2026-12-06",
          "items": [
            "Лента и дата публикации: убран дубль даты и обрезка ника автора (поиск tv_post_time от корня ячейки, удаление fallback-плашки из f4l), скорректирован отступ полоски плейлиста",
            "Двойной тап 10 сек и акцент Material You: перехват двойного тапа в DiggPanelComponent и LX/1NGR с резервным чтением длительности/позиции в HerSpeedControl, а также динамическое тонирование Lottie-анимаций Follow+ и лайкнутого сердца (#FE2C55)",
            "Облачные значки (badges): частичный сетевой таймаут RTDB больше не сбрасывает кэш значков, добавлены 3 попытки загрузки и 2-сек повтор при пустом кэше, поддержаны 1-символьные ники, расширены хуки IM-контактов (IMUser/BaseContact) и профиля (LJLI, LX/0Oyk, AccountUserNameProtocol), обновлён экран Профиля в Studio",
            "Звонки, голосовые и группы для всех регионов: новый переключатель в «Приватность и регион» и обход клиентских ограничений (AB/Settings-флаги dm_voice_call_private_chat / force_disable_voice_call_android / im_group_chat_config, IMPrivacySettingsImpl, IMUserBizInfo, 0GEh, 0GTj, 0IA4)"
          ]
        },
        {
          "tag": "v2.4.2",
          "date": "2026-12-06",
          "items": [
            "Облачные значки (badges): подключены ProfileInfoNicknameProtocol и ProfileInfoOtherNicknameProtocol, привязка UID в ленте и комментариях, мгновенный запуск синхронизации без 28-секундной блокировки при сетевом таймауте и рендер без маркеров",
            "Дата публикации видео: обновлён ID tv_post_time (0x7f0a9592) под TikTok 48.0.3, добавлены хуки VideoAuthorInfoRelationAssem (T1/Kr/es) и резервный вывод даты на ConstraintLayout",
            "Двойной тап на 10 секунд и акцент: перехват двойного тапа в левой и правой 28% зонах до нативного лайка, приподнятая полоса плейлиста (lkj/f4n) над HerSeekBar и глубокий акцент Material You (02xP, TuxIconDrawable, TuxTag, сердце 08uT)"
          ]
        },
        {
          "tag": "v2.4.1",
          "date": "2026-12-05",
          "items": [
            "Исправлена нижняя панель HerNavStyler: устранено проступание стандартных вкладок TikTok, текста и бейджа «30» при возврате с «Профиля»/«Входящих», скрыта разделительная линия cv1",
            "Исправлен чёрный экран на вкладках «Входящие» и «Профиль» и убран остаток ползунка перемотки на не-видео экранах",
            "Нижняя полоса прогресса и перемотки видео (HerSeekBar) поднята над плавающим доком, видна и перетаскивается на всех видео; блок подписей, музыки и диска сдвинут выше полоски без наезда"
          ]
        },
        {
          tag: "v2.4.0",
          date: "2026-12-04",
          items: [
            "Точное расписание отправки Авто-огоньков: плавное 24-часовое колесо выбора HH:MM + пресеты (09:00, 13:00, 19:00, 21:00, 23:30), выбор дней недели Пн–Вс, 3 режима (По времени / До сгорания / Оба), порог 2–12 ч., естественная задержка (+1–3 мин) и тихие уведомления",
            "Фоновый движок AlarmManager (HerStreakAlarmReceiver + автовосстановление после перезагрузки), живой обратный отсчёт до запуска, режим «Каждый день» / «Старт 3 дня» для каждого друга и кнопка мгновенной отправки в 1 тап",
            "Флагманский редизайн Material You 3 Expressive: быстрая смена Светлая/Тёмная/AMOLED в шапке, Hero-карточка с радиальным свечением и 3 статус-плитками, Bento-сетка 2×2, слайдеры Android 16 ExpressiveSlider и фильтры стикеров по источникам"
          ]
        },
        {
          tag: "v2.3.3",
          date: "2026-12-04",
          items: [
            "Починена загрузка твоих стикеров на TikTok 48.0.3: подключён единый репозиторий X.0Ais.LLLLZIL() (X.0Hff/X.0Hfe) + X.0Hfd.LJI() + встроенный BasicStickerRepository (X.18X8) + недавние X.0fvg",
            "Починены превью и отправка стикеров: сбор всех URL с декодированием WebP/HEIC через ImageDecoder, фильтрация заглушки X.18Xi и резервная отправка через X.18Y6 с проверкой доставки X.0E6W",
            "Полировка интерфейса: живая синхронизация цветов вкладки «TikTok | Настройки HerTok» и статус-бара при смене темы, подгрузка аватара в карточках тем и исправленная кнопка сброса цвета"
          ]
        },
        {
          tag: "v2.3.2",
          date: "2026-12-04",
          items: [
            "Починена загрузка твоих стикеров для Авто-огонька: чтение избранных (LJIIJ) и наборов (StateFlow в LJIIL) + автоматическая подгрузка refreshFavouriteStickers и refreshAddedStickerSets",
            "Починена реальная отправка Авто-огоньков стикером (исправлен NPE в LX/18Y6.LJIJ/LJIIJ) и текстом (исправлен X.0NYQ.LIZ(X.0NYQ)) + поддержка групповых чатов с огоньками",
            "Устранён дубль профиля в нижней панели iPhone Liquid Glass: починена вкладка «Друзья» и добавлена жёсткая дедупликация слотов"
          ]
        },
        {
          tag: "v2.3.1",
          date: "2026-12-04",
          items: [
            "Устранён краш (SIGSEGV / StackOverflow) и долгая загрузка / ANR при старте: исправлена бесконечная рекурсия HerTokDownloader ↔ Video.getPlayAddr*, холодный старт ~0.9 сек",
            "Полностью починен ввод в чате: панель iPhone Liquid Glass строго ограничена главным экраном, никогда не перехватывает EditText и мгновенно скрывается при открытии чата и клавиатуры",
            "Максимальная плавность и оптимизация: кэш HerTokTheme, O(1) быстрый фильтр флагов, 0 аллокаций в onDraw() дока, аппаратный SurfaceView по умолчанию, исправлен байткод PlayerSettingService",
            "Починена иконка «Друзья» на нижней панели iPhone Liquid Glass, добавлена реальная аватарка в шапку настроек и превью 10 форм Material You Expressive, убраны все эмодзи из UI"
          ]
        },
        {
          tag: "v2.3.0",
          date: "2026-12-04",
          items: [
            "Настоящий Google Material You 3 Expressive: сегментированные карточки Android 16 Pixel без лишних рамок, 14 палитр + System You + интерактивный выбор любого цвета спектра (Светлая / Тёмная / AMOLED / Авто), плавные пружинные анимации и живое превью",
            "Новая нижняя панель iPhone iOS 26 Liquid Glass (+ iPhone Split с отдельной круглой кнопкой «+», Material You 3 и Компакт): чистый стеклянный блик, скраббинг пальцем, исправлены все баги и отскоки переключения вкладок, гибкая настройка и живое превью",
            "Отдельная встроенная вкладка «Настройки HerTok» прямо в Настройках TikTok — нижняя плавающая плашка полностью убрана",
            "Починена доставка Авто-огоньков: реальная отправка твоих стикеров через IMStickerApi и MessageSender TikTok 48.0.3 с проверкой доставки, выбор из своих стикеров и живое превью чата dlz10.xyz («АГАНЕК!!»)",
            "10 форм аватарок Material You Expressive (Волны 8/12, Клевер, Цветок, Вспышка, Сквиркл, Арка, Гексагон, Звезда), редактор экрана v3 (прозрачность, масштаб, сдвиг X/Y, Undo) и починка всех хуков TikTok 48.0.3"
          ]
        },
        {
          tag: "v2.2.3",
          date: "2026-12-03",
          items: [
            "Обновление базы на TikTok 48.0.3 и полная починка скачивания без водяного знака: вырезан клиентский водяной знак (AwemeVideoDownloadConfiguration.LJFF) и подключены чистые потоки getRawBitRate()",
            "Новое модальное окно скачивания: выбор разрешения видео (1080p Full HD, 720p HD, 540p, HEVC), Только звук (MP3), Слайдшоу фото, Чистый кадр (PNG) и штатный экспорт без знака",
            "Исправлена ошибка «Пакет повреждён» при OTA-обновлениях: системная установка через PackageInstaller.Session, проверка ZIP-сигнатуры, полноты потока и максимальное сжатие APK",
            "Редизайн HerTok Studio, Hero-карточки (с 4-колоночной статистикой и радиальным свечением) и модальных окон в фирменном стиле сайта HerStore"
          ]
        },
        {
          tag: "v2.2.2",
          date: "2026-12-03",
          items: [
            "Нижняя панель в стиле iOS 26 Liquid Glass: морфинг-капсула надувается и выплывает за пределы дока при тапе/удержании, а в покое аккуратно усаживается",
            "Интерактивный скраббинг пальцем по вкладкам дока с мягким откликом, оптическим увеличением 1.24x и мениск-преломлением (drawBitmapMesh)",
            "Хроматическая дисперсионная кромка (Cyan / Amber) и блик Френеля при движении, плюс встроенный фикс выхода из Live-стримов и 24 значка Material You 3"
          ]
        },
        {
          tag: "v2.2.1",
          date: "2026-12-02",
          items: [
            "Полностью переделаны 24 значка в чистый Google Material You 3 (убраны скучные, добавлены Какашка, Клоун, Череп, Токсик, Бот и Бомба)",
            "Устранены лаги при просмотре прямых эфиров и выходе из стрима обратно в ленту (фоновый I/O вместо QueuedWork и аппаратный SurfaceView в Live)",
            "Отключены тяжёлые getBitmap()-readback и лишние обходы View-иерархии в стримах, оптимизирована отрисовка нижней панели и дебаунс редактора"
          ]
        },
        {
          tag: "v2.2.0",
          date: "2026-12-02",
          items: [
            "32 перерисованных векторных значка Material You 3 и актуальный контакт Telegram @HerDlz",
            "Темы System You из обоев Android 12+ (API 31+), режимы тонального контраста (Мягкий / Стандарт / Контраст) и живое мини-превью",
            "Быстрые профили настроек в 3 слота и обмен конфигурацией через deep-link hertok://preset?data=...",
            "Визуальный редактор UI v2: хлебные крошки контейнеров, подсветка скрытых элементов пунктиром и быстрые пресеты чистоты",
            "Умный плеер: защита от случайных свайпов (18% верх / 15% низ), двойной тап перемотки, ночной лимитер громкости + fade-in и Pocket Lock",
            "Цифровое благополучие с 7-дневным графиком и таймером перерывов, умные загрузки Video/Audio/Slides и встроенный OTA с SHA-256"
          ]
        },
        {
          tag: "v2.1.0",
          date: "2026-12-01",
          items: [
            "Обновлённый HerTok Studio 2.1: чистый Material You 3 без эмодзи, единый экран настроек без системного ActionBar, 7 разделов с поиском и 5-шаговый гайд",
            "Темы Material You 3: 8 палитр (Pixel Lime, Blossom, Ocean, Sage, Lavender, Violet, Amber, Mono), свои RGB/HEX-цвета, AMOLED, LiveGlass и Ambilight",
            "Фирменные Material You диалоги и BottomSheet вместо системных окон, стабильная нижняя панель на всех вкладках и обновлённый визуальный редактор элементов",
            "Плеер и загрузки: опциональные жесты яркости/громкости (отключены по умолчанию), скраббер HerSeekBar, пропуск сегментов, X-Ray и сохранение MP4/MP3/слайдов",
            "Лента и приватность: Zen-режим, дата публикаций, анти-повтор, очистка ссылок HerTokShareCleaner, центр огоньков «Авто 3 дня» и режим Призрака"
          ]
        },
        {
          tag: "v2.0.0",
          date: "2026-11-28",
          items: [
            "Запуск модульной архитектуры HerTok Studio 2.0 для TikTok 47.2.41 с открытым исходным кодом на GitHub",
            "Material You 3 Duotone (Violet / Ocean / Lavender / Mono), акцент по всему TikTok и плавающая панель навигации",
            "Блокировка рекламы, фильтр по свежести и чёрный список слов, скорость до 4x и загрузка без водяного знака",
            "60+ регионов и SIM-спуфинг, режим Призрак, огоньки и экспорт/импорт настроек в JSON"
          ]
        }
      ],
      installSteps: [
        "У HerTok сохранён пакет com.zhiliaoapp.musically (arm64, без root). Перед установкой полностью удалите официальный TikTok.",
        "Скачайте HerTok.apk (v2.4.8) с GitHub Releases и разрешите установку из этого источника. Для входа в Google-аккаунт включён браузерный OAuth-обход.",
        "Откройте настройки TikTok и переключитесь на встроенную вкладку «Настройки HerTok»."
      ]
    },
    hertube: {
      id: "hertube",
      official: true,
      trust: "official",
      isCommunity: false,
      authorHandle: "dlz10",
      category: "media",
      name: "HerTube",
      base: "YouTube Натив · Media3",
      baseVersion: "Native Compose + Media3",
      version: "2.1.0",
      packageName: "xyz.dlz10.hertube",
      minAndroid: "Android 7.0+",
      sizeMb: "44.8 МБ",
      publishedAt: "2026-12-15",
      available: true,
      statusType: "available",
      statusLabel: "v2.1.0 · Скачать",
      icon: "assets/icons/icon_hertube.svg",
      apkUrl: "https://herstore.fun/download/HerTube.apk",
      mirrorUrl: "https://github.com/10dlz/HerTube/releases/download/v2.1.0/HerTube-2.1.0.apk",
      repoUrl: "https://github.com/10dlz/HerTube",
      telegramUrl: "https://t.me/HerTube",
      telegramLabel: "@HerTube",
      sha256: "b26667c3d4ce464eda5fb917532cece3b2fdd1b381ab4faa7e1125b3b3a4cc3a",
      shortDesc: "100% нативный YouTube на Compose + Media3 с 120 Гц AGSL Liquid Glass, Ambilight и сверхстабильным обходом без VPN (ByeDPI авто-сортировка, Tor, VLESS, CF Worker, Smart DoH), входом в Google, таймером сна, котиками HerTok и Плеером+.",
      tags: ["Liquid Glass 120Hz", "Без VPN", "44.8 МБ", "xyz.dlz10.hertube"],
      features: [
        { title: "Без VPN — 5 встроенных движков обхода", text: "Встроенный нативный ByeDPI (libciadpi.so под все 4 ABI), встроенный Tor с поддержкой obfs4/webtunnel мостов, туннель VLESS/Trojan, персональный Cloudflare Worker и Smart DoH DNS с живой диагностикой задержек." },
        { title: "Нативный UI, вход в Google и регион ленты", text: "Чистый Jetpack Compose + Media3 без тормозов WebView, быстрый вход в аккаунт Google прямо с главной, автоподбор региона (РФ по умолчанию) и ручной выбор страны (RU/BY/KZ/UA/DE/NL/US) без чужих подборок." },
        { title: "Material You 3, котики HerTok и Плеер+", text: "8 палитр + 360° HSV-спектр + AMOLED и Glass Dock, опциональные котики HerTok (не мешают скроллу), SponsorBlock, дизлайки RYD, тексты LRCLIB, таймкод-заметки, AudioFX EQ + Bass Boost и бэкап HTBACKUP:." }
      ],
      screens: [
        { src: "assets/screens/hertube_home.png?v=1", title: "Главная, регион РФ и Glass Dock" },
        { src: "assets/screens/hertube_novpn.png?v=1", title: "HerTube Studio · Без VPN" },
        { src: "assets/screens/hertube_themes_cats.png?v=1", title: "Material You 3 и котики HerTok" },
        { src: "assets/screens/hertube_player_plus.png?v=1", title: "Плеер+, тексты LRCLIB и AudioFX" }
      ],
      changelog: [
        {
          tag: "v2.1.0",
          date: "2026-12-15",
          items: [
            "Настоящий 120 Гц AGSL Liquid Glass: оптическая линза с преломлением, хроматическим бликом и скольжением пальцем по вкладкам дока (Android 13+ AGSL + кристаллический фоллбэк на Android 7–12), стеклянные карточки Studio, стеклянные кнопки Плеера+ и настройка силы оптики",
            "Ambilight под видеоплеером, Таймер сна (10–90 мин с обратным отсчётом), быстрая скорость 0.75×–3× и встроенная проверка обновлений HerStore OTA",
            "Исправлены перебои сети и обрывы: в ByeDPI включены авто-сортировка (-L s,o) и кэш рабочей стратегии на 30 мин (-u 1800), буфер 64 КБ, lock-free прокси без задержек, DoH singleflight + фоновое обновление и мгновенный сброс мёртвых сокетов при переключении Wi-Fi ↔ 4G/5G",
            "Убраны все микрофризы и баги: Focus Stats больше не рекомпозирует весь UI каждую секунду, AudioFX подключается лениво без щелчков, скриншот кадра сохраняется в фоне, починен сброс отчёта самодиагностики в Studio"
          ]
        },
        {
          tag: "v2.0.0",
          date: "2026-12-14",
          items: [
            "Полностью нативный клиент YouTube на Jetpack Compose и Media3 в отдельном пакете xyz.dlz10.hertube — работает параллельно с официальным клиентом",
            "5 встроенных движков обхода блокировок без VPN: нативный ByeDPI (libciadpi.so, авто-каскад RU), встроенный Tor + мосты, VLESS (WS+TLS) & Trojan, персональный Cloudflare Worker и Smart DoH DNS",
            "Умный регион ленты и быстрый вход: автоопределение локали (RU по умолчанию), переключатель региона в Studio и кнопка «Войти» прямо в шапке главной",
            "Опциональные котики как в HerTok: выключены по умолчанию, включаются в Studio → Котики, с изолированными хитбоксами без перехвата скролла экрана",
            "Material You 3 Expressive (8 палитр, 360° HSV, AMOLED, Glass Dock) и Плеер+ (тексты LRCLIB, заметки к таймкодам, AudioFX EQ/Bass Boost, SponsorBlock, RYD и Focus Stats)"
          ]
        }
      ],
      installSteps: [
        "У HerTube собственный пакет xyz.dlz10.hertube (Android 7.0+) — удалять официальный YouTube не требуется.",
        "Скачайте HerTube.apk (44.8 МБ) с HerStore или GitHub Releases и разрешите установку из этого источника.",
        "Откройте HerTube и при необходимости нажмите «Studio» в шапке для проверки ByeDPI / выбора региона / входа в Google."
      ]
    },
    herlauncher: {
      id: "herlauncher",
      official: true,
      trust: "official",
      isCommunity: false,
      authorHandle: "dlz10",
      category: "system",
      name: "HerLauncher",
      base: "Pixel Style · Android 13",
      baseVersion: "Android 13",
      version: "1.5.0",
      packageName: "com.herlauncher.app",
      minAndroid: "Android 8.0+",
      sizeMb: "2.09 МБ",
      publishedAt: "2026-12-22",
      available: true,
      statusType: "available",
      statusLabel: "v1.5.0 · Скачать",
      icon: "assets/icons/icon_herlauncher.svg",
      apkUrl: "https://herstore.fun/download/HerLauncher.apk",
      mirrorUrl: "",
      repoUrl: "https://github.com/10dlz/HerLauncher",
      telegramUrl: "https://t.me/HerDlz10",
      telegramLabel: "@HerDlz10",
      sha256: "416d2675bc71e0f22dabff4089ed473fa28fc0bb4fb32d878943fa8cfc9219f9",
      shortDesc: "Лаунчер Apple Liquid Glass 3.0 + Material 3 Expressive: режим «Два стекла», оптическое преломление живых обоев (AGSL), Котик HerMax ИИ (Qwen 3.5), сегментированные настройки и форма «Лепесток».",
      tags: ["Android 13", "2.09 МБ", "com.herlauncher.app"],
      features: [
        { title: "Жидкое стекло 3.0 и «Два стекла» (AGSL)", text: "Настоящее оптическое преломление живых обоев с RGB-хроматической дисперсией, направленным бликом Apple, режимом «Два стекла» для рабочего стола и док-капсулы и физикой слияния капель." },
        { title: "ИИ-ассистент Котик HerMax (Qwen 3.5)", text: "Воздушный оверлей на фоне размытых обоев с кристальными пузырями, голосом, открытием приложений по сленгу, пробным периодом и вставкой своего API-ключа." },
        { title: "Material 3 Expressive и смарт-инструменты", text: "Сегментированные карточки настроек Android 16, форма значков «Лепесток», 120 Гц параллакс и анимации запуска, меню с биометрией и OTA-обновления с SHA-256." }
      ],
      screens: [],
      changelog: [
        {
          tag: "v1.5.0",
          date: "2026-12-22",
          items: [
            "Жидкое стекло 3.0 (AGSL): экспоненциальный мениск преломления живых обоев, настройка RGB-хроматической дисперсии, направленный блик Френеля и метаболл-слияние строки поиска с кнопкой Котика HerMax",
            "Режим «Два стекла»: верхняя кристальная стеклянная панель рабочего стола над док-капсулой, обновлённый живой предпросмотр и бегунки в разделе «Обои и стиль»",
            "Эстетика Apple и Material 3 Expressive: убран весь лишний визуальный шум в доке и шапке At A Glance, добавлена 12-лепестковая форма значков «Лепесток»",
            "Размытый App Drawer с кристальным полем поиска и пилюлей категорий на основе живых обоев",
            "Оверлей ИИ Котик HerMax без тяжёлых рамок-заглушек с кристальными пузырями поверх обоев + сегментированные настройки в стиле Android 16"
          ]
        },
        {
          tag: "v1.4.0",
          date: "2026-12-21",
          items: [
            "ИИ-ассистент Котик HerMax: фирменный котик над стеклянной капсулой ввода, светящаяся Liquid Glass рамка экрана, реакции котика на голос/ожидание/открытие, звук «Мяу!» и пузыри сообщений с копированием, озвучкой TTS и разворачиванием",
            "Запуск приложений и инструментов: понимает русский сленг и падежи («открой телегу», «открой хермакс», «открой камеру»), включает фонарик, панели Wi-Fi/Bluetooth/громкости и работает в офлайн-фоллбэке",
            "Qwen 3.5 по умолчанию и свой API-ключ: пресеты Qwen 3.5 Flash / Plus / 35B / 27B / 9B для OpenRouter, Alibaba DashScope и своего OpenAI Base URL",
            "Пробный период из коробки: 30 бесплатных запросов к Qwen через защищённый бэкенд HerStore без ввода ключа, плюс голосовой ввод речи (ru-RU) прямо внутри оверлея и быстрый свайп-триггер"
          ]
        },
        {
          tag: "v1.3.0",
          date: "2026-12-10",
          items: [
            "Кастомная глава рабочего стола: 4 стиля Material You (Pixel, Expressive, Медиа, Компактный) и встроенный мини-плеер",
            "Левая смарт-страница (свайп влево): активный плеер с обложкой, тумблер фонарика, панели Wi-Fi/Bluetooth/звука, телеметрия батареи/ОЗУ/памяти, частые приложения и быстрая заметка",
            "Умный поиск и приватность: категории приложений, биометрия или PIN на скрытых, скрытие вкладки по кодовому слову, контакты, настройки Android, калькулятор, конвертер и запуск по Enter",
            "Liquid Glass 2.0 для виджетов и папок, GPU-параллакс обоев, выбор главной страницы, удаление пустых страниц, блокировка сетки, свайп вверх по иконке и закреплённые ярлыки (PinShortcut)",
            "Тёмная тема по расписанию, полный экспорт/импорт в файл .json и встроенный загрузчик обновлений с проверкой SHA-256"
          ]
        },
        {
          tag: "v1.2.0",
          date: "2026-12-04",
          items: [
            "Liquid Glass на AGSL-шейдере Android 13: оптическая линза с преломлением и хроматической кромкой в доке и плавающих капсулах",
            "Плавные прерываемые 120 Гц GPU-анимации открытия и возврата приложений с настройкой стиля, скорости и зума обоев",
            "Системные виджеты Android (AppWidgetHost) с изменением размера (Ш×В) на рабочем столе",
            "Точки уведомлений на значках и папках + превью последнего уведомления при удержании",
            "Папки в нижнем доке, изменение порядка внутри папок, стиль «Обложка», блокировка двойным касанием, пресеты и проверка обновлений HerStore"
          ]
        },
        {
          tag: "v1.1.0",
          date: "2026-12-02",
          items: [
            "Настоящее перетаскивание пальцем по рабочему столу, в док, из открытой папки и из меню приложений с автоперелистыванием страниц",
            "Обновлённые папки Pixel: создание перетаскиванием иконки на иконку, кольцо предпросмотра, редактирование названия и поиск при добавлении",
            "Пружинные анимации 120 Гц для сетки, нажатий, док-слотов и переходов в настройках Pixel + верхняя панель «Убрать / О приложении / Удалить»",
            "Шторки действий Material You 3 (ModalBottomSheet) вместо системных диалогов"
          ]
        },
        {
          tag: "v1.0.0",
          date: "2026-12-02",
          items: [
            "Первый релиз HerLauncher: рабочий стол, док, меню приложений и экран настроек в стиле Pixel Android 13",
            "Нативные тематические значки Android 13 + принудительная перекраска всех иконок в Material You + поддержка Icon Packs",
            "Настраиваемая стеклянная нижняя панель (плотность, размытие, скругление, оттенок, блик контура) с кэшированным фоновым размытием",
            "Встроенные виджеты Material You (цифровые и волнистые часы, календарь, батарея, заметка), папки и экспорт/импорт раскладки в JSON"
          ]
        }
      ],
      installSteps: [
        "Скачайте HerLauncher.apk (2.09 МБ) с HerStore и разрешите установку из этого источника.",
        "Откройте HerLauncher и в настройках лаунчера нажмите на верхний баннер «Завершите настройку», чтобы выбрать HerLauncher главным экраном по умолчанию.",
        "Нажмите на котика HerMax или микрофон в нижней панели — ассистент сразу готов в пробном режиме (Qwen 3.5 / свой ключ настраиваются в разделе «Котик HerMax · ИИ»)."
      ]
    }
  };

  let currentFilter = "all";
  let currentQuery = "";
  let currentDetailTab = "overview";
  let snackbarTimer = null;

  async function copyText(text) {
    if (navigator.clipboard && navigator.clipboard.writeText) {
      try { await navigator.clipboard.writeText(text); return; } catch (_) {}
    }
    const field = document.createElement("textarea");
    const previous = document.activeElement;
    field.value = text;
    field.setAttribute("readonly", "");
    field.style.cssText = "position:fixed;opacity:0;left:0;top:0";
    document.body.appendChild(field);
    field.select();
    try {
      if (!document.execCommand("copy")) throw new Error("copy failed");
    } finally {
      field.remove();
      if (previous && previous.isConnected) previous.focus({ preventScroll: true });
    }
  }

  async function fetchWithTimeout(url, options = {}) {
    const controller = new AbortController();
    const timer = setTimeout(() => controller.abort(), 10000);
    try { return await fetch(url, { ...options, signal: controller.signal }); }
    finally { clearTimeout(timer); }
  }

  function showSnackbar(msg) {
    if (!snackbar) return;
    snackbar.textContent = msg;
    snackbar.classList.add("show");
    clearTimeout(snackbarTimer);
    snackbarTimer = setTimeout(() => snackbar.classList.remove("show"), Math.min(5200, 2000 + String(msg).length * 28));
  }

  function escapeHtml(str) {
    return String(str)
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;")
      .replace(/'/g, "&#39;");
  }

  function applyTheme(seed, mode, persist) {
    const safeSeed = THEME_COLORS[seed] ? seed : "mono";
    const safeMode = mode === "dark" ? "dark" : "light";
    html.setAttribute("data-seed", safeSeed);
    html.setAttribute("data-mode", safeMode);

    document.querySelectorAll(".seed-btn").forEach((btn) => {
      btn.classList.toggle("active", btn.getAttribute("data-seed") === safeSeed);
      btn.setAttribute("aria-pressed", String(btn.getAttribute("data-seed") === safeSeed));
    });
    const modeButton = document.getElementById("modeBtn");
    if (modeButton) modeButton.setAttribute("aria-label", safeMode === "dark" ? "Включить светлую тему" : "Включить тёмную тему");

    if (themeColorMeta) {
      themeColorMeta.setAttribute("content", THEME_COLORS[safeSeed][safeMode]);
    }

    if (persist === false) return;
    try {
      localStorage.setItem("herstore_seed", safeSeed);
      if (persist !== "seed") localStorage.setItem("herstore_mode", safeMode);
    } catch (_) {}
  }

  function systemMode() {
    return window.matchMedia && window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light";
  }

  function themeSwap(ev, update) {
    const ui = window.HSUI;
    if (!ui) {
      update();
      return;
    }
    const el = ev && ev.currentTarget && ev.currentTarget.getBoundingClientRect ? ev.currentTarget : null;
    const r = el ? el.getBoundingClientRect() : null;
    ui.themeTransition(update, r ? r.left + r.width / 2 : undefined, r ? r.top + r.height / 2 : undefined);
  }

  function initTheme() {
    let savedSeed = "mono";
    let savedMode = systemMode();
    try {
      savedSeed = localStorage.getItem("herstore_seed") || "mono";
      savedMode = localStorage.getItem("herstore_mode") || systemMode();
      if (localStorage.getItem("herstore_compact") === "1") document.body.classList.add("compact-cards");
    } catch (_) {}
    applyTheme(savedSeed, savedMode, false);

    if (window.matchMedia) {
      const mq = window.matchMedia("(prefers-color-scheme: dark)");
      const onSystemChange = () => {
        let saved = null;
        try { saved = localStorage.getItem("herstore_mode"); } catch (_) {}
        if (!saved) applyTheme(html.getAttribute("data-seed"), systemMode(), false);
      };
      if (mq.addEventListener) mq.addEventListener("change", onSystemChange);
    }

    document.querySelectorAll(".seed-btn").forEach((btn) => {
      btn.addEventListener("click", (ev) => {
        themeSwap(ev, () => applyTheme(btn.getAttribute("data-seed"), html.getAttribute("data-mode"), "seed"));
      });
    });

    const modeBtn = document.getElementById("modeBtn");
    if (modeBtn) {
      modeBtn.addEventListener("click", (ev) => {
        const nextMode = html.getAttribute("data-mode") === "dark" ? "light" : "dark";
        themeSwap(ev, () => applyTheme(html.getAttribute("data-seed"), nextMode));
      });
    }
  }

  const OFFICIAL_IDS = new Set(["hermax", "hermax-pc", "hergram", "hertok", "hertube", "herlauncher"]);
  let communityLoaded = false;
  let communityLoading = true;
  let pendingOpenModId = "";

  function showUnverifiedMods() {
    try { return localStorage.getItem("herstore_show_unverified") === "1"; } catch (_) { return false; }
  }
  function setShowUnverifiedMods(enabled) {
    try { localStorage.setItem("herstore_show_unverified", enabled ? "1" : "0"); } catch (_) {}
  }

  function communityMonogramHtml(app) {
    const ch = escapeHtml(String((app && app.name) || "M").trim().charAt(0).toUpperCase() || "M");
    return `<span class="community-icon-fallback" aria-hidden="true">${ch}</span>`;
  }

  function appIconHtml(app, cls, size) {
    const ui = window.HSUI;
    const isBuiltIn = app && OFFICIAL_IDS.has(app.id) && !app.isCommunity;
    if (isBuiltIn && ui && ui.iconSvg) {
      return `<span class="${cls} hs-icon" role="img" aria-label="${escapeHtml(app.name)}" style="view-transition-name: icon-${escapeHtml(app.id)}">${ui.iconSvg(app.id)}</span>`;
    }
    const safeSrc = app && typeof app.icon === "string" && (/^(assets\/|https:\/\/)/i.test(app.icon)) ? app.icon : "";
    const inner = safeSrc
      ? `${communityMonogramHtml(app)}<img src="${escapeHtml(safeSrc)}" alt="" width="${size}" height="${size}" data-fallback-icon />`
      : communityMonogramHtml(app);
    return `<span class="${cls} hs-icon hs-icon-community" role="img" aria-label="${escapeHtml((app && app.name) || "Мод")}" style="position:relative;overflow:hidden;">${inner}</span>`;
  }

  let lastCatalogIds = "";
  let lastCatalogSig = "";
  const APP_PRESENTATION = {
    hermax: { category: 'Мессенджер', caption: 'MAX 26.46.1 · Темы, значки и AyuGram', motif: 'spark' },
    "hermax-pc": { category: 'Windows PC', caption: 'Windows 10/11 x64 · Нативный клиент v2.8.0', motif: 'spark' },
    hergram: { category: 'Мессенджер', caption: 'Telegram 13.1.1 · Отдельный пакет', motif: 'send' },
    hertok: { category: 'Видео', caption: 'TikTok 48.0.3 · Выбор качества и HerStore UI', motif: 'play' },
    hertube: { category: 'Видео', caption: 'YouTube Натив · Liquid Glass и Без VPN', motif: 'play' },
    herlauncher: { category: 'Система', caption: 'Лаунчер Pixel · Monet и Icon Packs', motif: 'home' }
  };

  function getAppPresentation(app) {
    if (app && APP_PRESENTATION[app.id]) return APP_PRESENTATION[app.id];
    const cats = {
      messenger: { category: "Мессенджер", motif: "send" },
      media: { category: "Медиа", motif: "play" },
      system: { category: "Система", motif: "home" },
      other: { category: "От автора", motif: "spark" }
    };
    const c = (app && cats[app.category]) || cats.other;
    const handle = (app && app.authorHandle) ? `@${app.authorHandle}` : "автор";
    return {
      category: c.category,
      caption: `${(app && app.base) || "Android"} · От ${handle}`,
      motif: c.motif
    };
  }

  function trustPillHtml(app) {
    const trust = (app && app.trust) || (app && !app.isCommunity ? "official" : "unverified");
    if (trust === "official") {
      return `<span class="trust-pill is-official" title="Официальная сборка">${svgIcon("verifiedCheck", 14)}<span>Официальный</span></span>`;
    }
    if (trust === "community_verified") {
      return `<span class="trust-pill is-community-verified" title="Сторонний мод проверен без вирусов">${svgIcon("shieldCheck", 13)}<span>Неофициальный · без вирусов</span></span>`;
    }
    return `<span class="trust-pill is-unverified" title="Не проверен — возможны вирусы">${svgIcon("alertTriangle", 13)}<span>Не проверен · риск вирусов</span></span>`;
  }

  function allCatalogItems() {
    const rank = { official: 0, community_verified: 1, unverified: 2 };
    return Object.values(APPS).sort((a, b) => {
      const aOff = a.trust === "official" && OFFICIAL_IDS.has(a.id) ? 0 : 1;
      const bOff = b.trust === "official" && OFFICIAL_IDS.has(b.id) ? 0 : 1;
      if (aOff !== bOff) return aOff - bOff;
      const ra = rank[a.trust] ?? 9;
      const rb = rank[b.trust] ?? 9;
      if (ra !== rb) return ra - rb;
      if (a.isCommunity && b.isCommunity) return (b.updatedAt || 0) - (a.updatedAt || 0);
      return 0;
    });
  }

  function bindFallbackIcons(root) {
    if (!root) return;
    root.querySelectorAll("img[data-fallback-icon]").forEach((img) => {
      img.style.position = "relative";
      img.style.zIndex = "1";
      img.addEventListener("error", () => { img.remove(); }, { once: true });
    });
  }

  function syncCommunityBanner(allApps, showUnverified) {
    const banner = document.getElementById("communityBanner");
    if (!banner) return;
    const unverifiedCount = allApps.filter((a) => a.trust === "unverified").length;
    const communityCount = allApps.filter((a) => a.isCommunity || a.trust !== "official").length;

    if (showUnverified) {
      banner.className = "community-banner is-warning";
      banner.innerHTML = `
        <div class="community-banner-copy">
          ${svgIcon("alertTriangle", 20)}
          <div>
            <div class="community-banner-title">Включён показ непроверенных модов сторонних авторов (${unverifiedCount})</div>
            <div class="community-banner-sub">Эти APK не проверялись — в них могут быть вирусы или вредоносный код. Проверяйте файлы перед установкой.</div>
          </div>
        </div>
        <div class="community-banner-actions">
          <button type="button" class="m3-btn m3-btn-tonal" id="bannerHideUnverifiedBtn">Скрыть непроверенные</button>
          <a class="m3-btn m3-btn-outlined" href="#settings">Настройки</a>
        </div>
      `;
      banner.classList.remove("hidden");
      banner.querySelector("#bannerHideUnverifiedBtn")?.addEventListener("click", () => {
        setShowUnverifiedMods(false);
        renderCatalog();
        showSnackbar("Непроверенные моды скрыты");
      });
      return;
    }

    if (unverifiedCount > 0 || currentFilter === "community" || communityCount > 0) {
      const subText = unverifiedCount > 0
        ? `Скрыто непроверенных модов от других авторов: ${unverifiedCount} (могут содержать вирусы). Включите их в Настройках, если доверяете источнику.`
        : `В каталоге есть официальные сборки с галочкой @dlz10 и моды сообщества: проверенные без вирусов и непроверенные (скрыты до включения в Настройках).`;
      banner.className = "community-banner";
      banner.innerHTML = `
        <div class="community-banner-copy">
          ${svgIcon("shieldCheck", 20)}
          <div>
            <div class="community-banner-title">Моды сторонних авторов и защита</div>
            <div class="community-banner-sub">${escapeHtml(subText)}</div>
          </div>
        </div>
        <div class="community-banner-actions">
          <a class="m3-btn m3-btn-tonal" href="#settings">Настройки показа</a>
          <button type="button" class="m3-btn m3-btn-outlined" id="bannerAddModBtn">+ Добавить свой мод</button>
        </div>
      `;
      banner.classList.remove("hidden");
      banner.querySelector("#bannerAddModBtn")?.addEventListener("click", () => openModFormDialog());
      return;
    }

    banner.classList.add("hidden");
    banner.innerHTML = "";
  }

  function renderCatalog() {
    document.querySelectorAll('[data-release-label]').forEach(label=>{
      const app=APPS[label.dataset.releaseLabel];
      if(app)label.textContent='v'+app.version;
    });
    const showUnverified = showUnverifiedMods();
    const allApps = allCatalogItems();
    const visibleUniverse = allApps.filter((app) => app.trust !== "unverified" || showUnverified);

    const filterCounts = {
      all: visibleUniverse.length,
      official: visibleUniverse.filter((a) => a.trust === "official" || (!a.isCommunity && a.official !== false)).length,
      community: visibleUniverse.filter((a) => Boolean(a.isCommunity || a.trust !== "official")).length,
      messenger: visibleUniverse.filter((a) => a.category === "messenger").length,
      media: visibleUniverse.filter((a) => a.category === "media").length,
      system: visibleUniverse.filter((a) => a.category === "system").length
    };
    document.querySelectorAll("[data-filter]").forEach((btn) => {
      const f = btn.getAttribute("data-filter");
      const cnt = btn.querySelector(".chip-count");
      if (cnt && Object.prototype.hasOwnProperty.call(filterCounts, f)) {
        cnt.textContent = String(filterCounts[f]);
      }
    });

    syncCommunityBanner(allApps, showUnverified);

    const list = visibleUniverse.filter((app) => {
      if (currentFilter === "official") {
        if (!(app.trust === "official" || (!app.isCommunity && app.official !== false))) return false;
      } else if (currentFilter === "community") {
        if (!(app.isCommunity || app.trust !== "official")) return false;
      } else if (currentFilter !== "all" && app.category !== currentFilter) {
        return false;
      }
      if (currentQuery) {
        const hay = `${app.name} ${app.base} ${app.packageName} ${app.shortDesc} ${app.authorHandle || ""}`.toLowerCase();
        if (!hay.includes(currentQuery)) return false;
      }
      return true;
    });

    emptySearch.classList.toggle("hidden", list.length > 0);
    if (list.length === 0 && emptySearch) {
      const titleEl = emptySearch.querySelector(".empty-title");
      const subEl = emptySearch.querySelector(".empty-sub");
      const hiddenUnverified = allApps.filter((a) => a.trust === "unverified").length;
      if (currentFilter === "community" && !currentQuery) {
        if (titleEl) titleEl.textContent = "Пока нет видимых модов от авторов";
        if (subEl) subEl.textContent = hiddenUnverified > 0 && !showUnverified
          ? `Непроверенные моды (${hiddenUnverified}) сейчас скрыты — включите их отображение в Настройках или добавьте свой мод.`
          : "Станьте первым автором — нажмите «Добавить мод», чтобы опубликовать сборку.";
      } else {
        if (titleEl) titleEl.textContent = "Ничего не нашлось";
        if (subEl) subEl.textContent = "Попробуйте другой запрос или сбросьте фильтр.";
      }
    }

    const resultCount = document.getElementById("catalogResultCount");
    if (resultCount) resultCount.textContent = `${list.length} ${plural(list.length, ["приложение", "приложения", "приложений"])}`;
    const clearButton = document.getElementById("clearSearchBtn");
    if (clearButton) clearButton.hidden = !currentQuery;

    const ids = list.map((a) => a.id).join("|");
    const sig = list.map((a) => [a.id, a.version, a.trust, a.statusLabel, a.apkUrl, a.shortDesc, a.sizeMb, a.authorHandle, a.checkedAt, (a.tags || []).join(",")].join("~")).join("|") + `::u=${showUnverified ? 1 : 0}`;
    if (ids === lastCatalogIds && sig === lastCatalogSig && appsGrid.childElementCount === list.length) return;
    const sameSet = ids === lastCatalogIds && appsGrid.childElementCount === list.length;
    lastCatalogIds = ids;
    lastCatalogSig = sig;

    appsGrid.innerHTML = "";

    list.forEach((app, index) => {
      const card = document.createElement("article");
      const trust = app.trust || (app.isCommunity ? "unverified" : "official");
      card.className = `surface-card app-card ${app.apkUrl ? "is-available" : ""} ${trust === "unverified" ? "is-unverified" : ""} clickable${sameSet ? " no-enter" : ""}`;
      card.setAttribute("data-app-card", app.id);
      card.setAttribute("data-trust", trust);
      card.setAttribute("data-motion-scene", "");
      card.style.setProperty("--i", String(index));

      const presentation = getAppPresentation(app);
      const metaPills = [app.minAndroid, app.sizeMb]
        .filter(Boolean)
        .map((tag) => `<span class="meta-pill">${escapeHtml(tag)}</span>`)
        .join("");

      const isPcApp = app.id === "hermax-pc" || /\.exe(\?|$)/i.test(app.apkUrl || "");
      const repoLabel = isPcApp ? "Релиз GitHub" : (app.id === "hermax" ? "Аудит (.smali)" : "Открытый код");
      const repoButton = app.repoUrl
        ? `
          <a class="m3-btn m3-btn-outlined m3-btn-source" href="${escapeHtml(app.repoUrl)}" target="_blank" rel="noopener noreferrer" data-stop-card>
            <svg viewBox="0 0 24 24" width="15" height="15" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m8 18-6-6 6-6" /><path d="m16 6 6 6-6 6" /></svg>
            <span>${repoLabel}</span>
          </a>
        `
        : "";

      const actionButtons = app.apkUrl
        ? (trust === "unverified"
            ? `
              <a class="m3-btn m3-btn-tonal grow" href="#app=${escapeHtml(app.id)}" data-stop-card>Подробнее и риск</a>
              <a class="m3-btn m3-btn-outlined" href="${escapeHtml(app.apkUrl)}" target="_blank" rel="noopener noreferrer" download data-stop-card>APK (риск)</a>
              ${repoButton}
            `
            : `
              <a class="m3-btn m3-btn-filled grow" href="${escapeHtml(app.apkUrl)}" download data-stop-card>
                <svg viewBox="0 0 24 24" width="17" height="17" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 4v11" /><path d="m7 10 5 5 5-5" /><path d="M5 20h14" /></svg>
                <span>${isPcApp ? "Скачать Setup.exe" : "Скачать APK"}</span>
              </a>
              <a class="m3-btn m3-btn-tonal" href="#app=${escapeHtml(app.id)}" data-stop-card>Подробнее</a>
              ${repoButton}
            `)
        : `
          <button class="m3-btn m3-btn-tonal grow" type="button" data-open-app="${escapeHtml(app.id)}">Подробнее · ${escapeHtml(app.sizeMb)}</button>
          <a class="m3-btn m3-btn-outlined" href="${escapeHtml(app.telegramUrl || "#")}" target="_blank" rel="noopener noreferrer" data-stop-card>${escapeHtml(app.telegramLabel || "Telegram")}</a>
          ${repoButton}
        `;

      const authorHandle = app.authorHandle || (app.isCommunity ? "unknown" : "dlz10");
      const showAuthorBadge = trust !== "official";
      const authorBlock = app.isCommunity
        ? authorHtml(authorHandle, app.authorName, app.authorAvatar, showAuthorBadge)
        : authorHtml("dlz10", "", "", showAuthorBadge);

      const riskStrip = trust === "unverified"
        ? `<div class="card-risk-note">${svgIcon("alertTriangle", 14)}<span>Не проверен · сторонний APK может содержать вирусы</span></div>`
        : "";

      card.innerHTML = `
        <div class="app-card-top">
          <span class="app-cover-category">${escapeHtml(presentation.category)}</span>
          ${appIconHtml(app, "app-icon", 64)}
          <span class="status-badge ${escapeHtml(app.statusType || "available")}">${escapeHtml(app.statusLabel || ("v" + app.version))}</span>
          <span class="app-cover-motif" aria-hidden="true">${svgIcon(presentation.motif,100)}</span>
          <span class="card-art" aria-hidden="true"><span></span><span></span><span></span></span>
        </div>

        <div class="app-card-content">
        <div class="app-title-wrap">
          <h3 class="app-name"><a href="#app=${escapeHtml(app.id)}" data-stop-card>${escapeHtml(app.name)}</a></h3>
          <div class="app-caption">${escapeHtml(presentation.caption)}</div>
          <div class="app-base">${escapeHtml(app.base)} · ${authorBlock}</div>
          ${trustPillHtml(app)}
        </div>

        ${riskStrip}

        <p class="app-desc">${escapeHtml(app.shortDesc)}</p>

        <div class="app-meta-row card-tags">${metaPills}</div>

        <div class="app-actions">${actionButtons}</div>
        </div>
      `;

      card.addEventListener("click", (ev) => {
        if (ev.target.closest("[data-stop-card]")) return;
        openApp(app.id);
      });

      appsGrid.appendChild(card);
    });
    bindFallbackIcons(appsGrid);
  }

  const ICON_PATHS = {
    version: '<path d="M20.6 13.4 13.4 20.6a2 2 0 0 1-2.8 0L3 13V3h10l7.6 7.6a2 2 0 0 1 0 2.8z" /><circle cx="7.5" cy="7.5" r="1.5" />',
    base: '<rect x="6" y="2.5" width="12" height="19" rx="3" /><path d="M11 18.5h2" />',
    size: '<path d="M21 8 12 3 3 8v8l9 5 9-5V8z" /><path d="m3 8 9 5 9-5" /><path d="M12 13v8" />',
    date: '<rect x="3.5" y="5" width="17" height="15.5" rx="3" /><path d="M8 3v4M16 3v4M3.5 10.5h17" />',
    back: '<path d="M19 12H5" /><path d="m11 18-6-6 6-6" />',
    download: '<path d="M12 4v11" /><path d="m7 10 5 5 5-5" /><path d="M5 20h14" />',
    copy: '<rect x="9" y="9" width="11" height="11" rx="2.5" /><path d="M5 15V6a2 2 0 0 1 2-2h9" />',
    check: '<path d="m5 12.5 4.5 4.5L19 7.5" />',
    star: '<path d="m12 3 2.8 5.7 6.3.9-4.6 4.4 1.1 6.3-5.6-3-5.6 3 1.1-6.3L3 9.6l6.2-.9Z"/>',
    paw: '<ellipse cx="12" cy="16" rx="6" ry="4.5"/><ellipse cx="5" cy="8" rx="2" ry="3"/><ellipse cx="10" cy="5.5" rx="2" ry="3"/><ellipse cx="15" cy="5.5" rx="2" ry="3"/><ellipse cx="20" cy="8" rx="2" ry="3"/>',
    heart: '<path d="M20.8 4.6a5.5 5.5 0 0 0-7.8 0L12 5.7l-1.1-1.1a5.5 5.5 0 0 0-7.8 7.8L12 21l8.8-8.6a5.5 5.5 0 0 0 0-7.8Z"/>',
    spark: '<path d="m12 2 2.5 7.5L22 12l-7.5 2.5L12 22l-2.5-7.5L2 12l7.5-2.5Z"/>',
    send: '<path d="m22 2-7 20-4-9-9-4 20-7ZM22 2 11 13"/>',
    play: '<rect x="3" y="3" width="18" height="18" rx="6"/><path d="m10 8 6 4-6 4V8Z"/>',
    home: '<path d="M3 10.5 12 3l9 7.5V20a1 1 0 0 1-1 1h-5.5v-6h-5v6H4a1 1 0 0 1-1-1z"/>',
    share: '<path d="M12 16V3m-4 4 4-4 4 4M5 12v7a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2v-7"/>',
    verifiedCheck: '<path d="M12 2 14.9 4.2l3.6-.3 1.1 3.4 3 2-1.1 3.4 1.1 3.4-3 2-1.1 3.4-3.6-.3L12 22l-2.9-2.2-3.6.3-1.1-3.4-3-2 1.1-3.4-1.1-3.4 3-2 1.1-3.4 3.6.3L12 2Z" fill="currentColor" stroke="none"/><path d="m8.8 12.2 2.2 2.2 4.4-4.4" stroke="var(--md-on-primary)" stroke-width="2.2"/>',
    shieldCheck: '<path d="M12 3 4.5 6v5.5c0 4.6 3.1 8.4 7.5 9.5 4.4-1.1 7.5-4.9 7.5-9.5V6L12 3z"/><path d="m9 12 2.2 2.2L15.5 10"/>',
    alertTriangle: '<path d="M10.3 3.9 1.8 18.5a2 2 0 0 0 1.7 3h17a2 2 0 0 0 1.7-3L13.7 3.9a2 2 0 0 0-3.4 0z"/><path d="M12 9v4"/><circle cx="12" cy="17" r="0.8" fill="currentColor"/>',
    plus: '<path d="M12 5v14M5 12h14"/>',
    edit: '<path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z"/>',
    trash: '<path d="M3 6h18"/><path d="M8 6V4h8v2"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6"/>'
  };

  function svgIcon(name, size) {
    const s = size || 20;
    return `<svg viewBox="0 0 24 24" width="${s}" height="${s}" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">${ICON_PATHS[name] || ""}</svg>`;
  }

  function clampRating(v) {
    return Math.max(0, Math.min(5, Math.round(Number(v) || 0)));
  }

  function starsText(v) {
    const n = clampRating(v);
    return [1,2,3,4,5].map(i=>`<span class="rating-star${i<=n?' is-filled':''}">${svgIcon('star',18)}</span>`).join('');
  }

  function renderDetail(appId) {
    const app = APPS[appId];
    if (!app) {
      if (communityLoading && /^mod-/i.test(String(appId || ""))) {
        pendingOpenModId = appId;
        catalogView.classList.add("hidden");
        detailView.classList.remove("hidden");
        detailView.innerHTML = `
          <div class="back-row"><button class="m3-btn m3-btn-text back-btn" type="button" id="backToCatalogLoading">${svgIcon("back", 18)}<span>Назад в каталог</span></button></div>
          <div class="surface-card detail-hero-card" aria-busy="true">
            <span class="skeleton skeleton-line w-40"></span>
            <span class="skeleton skeleton-line w-70"></span>
            <span class="skeleton skeleton-line w-70"></span>
          </div>
        `;
        document.getElementById("backToCatalogLoading")?.addEventListener("click", () => { window.location.hash = "#/"; });
        return;
      }
      showCatalog();
      return;
    }

    const isRerender = !detailView.classList.contains("hidden") && detailView.getAttribute("data-rendered") === appId;
    const focusedElement = detailView.contains(document.activeElement) ? document.activeElement : null;
    const focusedId = focusedElement && focusedElement.id;
    const focusedSelection = focusedElement && typeof focusedElement.selectionStart === "number" ? [focusedElement.selectionStart, focusedElement.selectionEnd] : null;
    const isSamePanel = isRerender && detailView.getAttribute("data-tab") === currentDetailTab;
    detailView.setAttribute("data-tab", currentDetailTab);
    catalogView.classList.add("hidden");
    detailView.classList.remove("hidden");
    detailView.setAttribute("data-rendered", appId);

    const tabs = [
      { id: "overview", label: "Обзор" },
      ...(app.screens && app.screens.length > 0 ? [{ id: "screens", label: "Скриншоты" }] : []),
      { id: "changelog", label: "Изменения" },
      { id: "reviews", label: "Отзывы" },
      { id: "install", label: "Установка и SHA-256" }
    ];

    if (!tabs.some((t) => t.id === currentDetailTab)) {
      currentDetailTab = tabs[0].id;
    }
    detailView.setAttribute("data-tab", currentDetailTab);

    const isPcApp = app.id === "hermax-pc" || /\.exe(\?|$)/i.test(app.apkUrl || "");
    const repoBtnHtml = app.repoUrl
      ? `<a class="m3-btn m3-btn-outlined m3-btn-source" href="${escapeHtml(app.repoUrl)}" target="_blank" rel="noopener noreferrer"><svg viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m8 18-6-6 6-6" /><path d="m16 6 6 6-6 6" /></svg><span>${isPcApp ? "Релиз GitHub" : (app.id === "hermax" ? "Аудит (.smali)" : "Код на GitHub")}</span></a>`
      : "";
    const variantsHtml = Array.isArray(app.variants)
      ? app.variants.map((v) => `<a class="m3-btn m3-btn-tonal" href="${escapeHtml(v.apkUrl)}" download>${svgIcon("download", 16)}<span>${escapeHtml(v.label)}</span></a>`).join("\n        ")
      : "";
    const pcCrossLinkHtml = app.id === "hermax"
      ? `<a class="m3-btn m3-btn-tonal m3-btn-wide" href="#app=hermax-pc">${svgIcon("download", 16)}<span>Также для Windows PC · 208.5 МБ →</span></a>`
      : (app.id === "hermax-pc"
          ? `<a class="m3-btn m3-btn-tonal m3-btn-wide" href="#app=hermax"><span>Версия для Android (APK) →</span></a>`
          : "");
    const mirrorLabel = (app.mirrorUrl || "").includes("github.com") ? "Зеркало GitHub" : "Зеркало Firebase";
    const downloadPrimaryLabel = isPcApp
      ? `Скачать Setup.exe (Windows x64 · ${escapeHtml(app.sizeMb)})`
      : (app.isCommunity
          ? (app.trust === "unverified"
              ? `Скачать APK на свой риск (${escapeHtml(app.sizeMb)})`
              : `Скачать APK · ${escapeHtml(app.sizeMb)}`)
          : `Скачать APK — для всех (64+32 bit · ${escapeHtml(app.sizeMb)})`);
    const vtButtonHtml = app.virusTotalUrl
      ? `<a class="m3-btn m3-btn-outlined" href="${escapeHtml(app.virusTotalUrl)}" target="_blank" rel="noopener noreferrer">Отчёт VirusTotal</a>`
      : "";
    const actionsHtml = app.apkUrl
      ? `
        <a class="m3-btn ${app.trust === "unverified" ? "m3-btn-danger" : "m3-btn-filled"} m3-btn-lg" href="${escapeHtml(app.apkUrl)}" ${app.isCommunity ? 'target="_blank" rel="noopener noreferrer"' : ""} download>${svgIcon("download", 18)}<span>${downloadPrimaryLabel}</span></a>
        ${variantsHtml}
        ${pcCrossLinkHtml}
        ${(app.id === "hergram" || app.id === "hertok") ? `<a class="m3-btn m3-btn-tonal m3-btn-wide" href="#${escapeHtml(app.id)}-badges">Активировать код значка</a>` : ""}
        ${app.mirrorUrl ? `<a class="m3-btn m3-btn-tonal" href="${escapeHtml(app.mirrorUrl)}" target="_blank" rel="noopener noreferrer" download>${mirrorLabel}</a>` : ""}
        ${vtButtonHtml}
        ${repoBtnHtml}
        ${app.telegramUrl ? `<a class="m3-btn m3-btn-outlined m3-btn-wide" href="${escapeHtml(app.telegramUrl)}" target="_blank" rel="noopener noreferrer">Telegram ${escapeHtml(app.telegramLabel || "")}</a>` : ""}
      `
      : `
        <button class="m3-btn m3-btn-tonal" type="button" disabled>Ожидает загрузки APK (${escapeHtml(app.sizeMb)})</button>
        ${vtButtonHtml}
        ${repoBtnHtml}
        ${app.telegramUrl ? `<a class="m3-btn m3-btn-outlined" href="${escapeHtml(app.telegramUrl)}" target="_blank" rel="noopener noreferrer">Канал ${escapeHtml(app.telegramLabel || "")}</a>` : ""}
      `;

    const stats = [
      { icon: "version", label: "Версия мода", val: app.version },
      { icon: "base", label: "База клиента", val: app.baseVersion },
      { icon: "size", label: isPcApp ? "Размер Setup" : "Размер APK", val: app.sizeMb },
      { icon: "date", label: "Собран", val: app.publishedAt }
    ];
    const statsHtml = stats.map((st, i) => `
      <div class="stat-item" style="--i:${i}">
        <span class="stat-icon">${svgIcon(st.icon, 19)}</span>
        <span class="stat-text"><span class="stat-label">${escapeHtml(st.label)}</span><span class="stat-val">${escapeHtml(st.val)}</span></span>
      </div>
    `).join("");

    const tabsHtml = tabs
      .map((t) => `<button id="tab-${t.id}" class="m3-chip ${t.id === currentDetailTab ? "active" : ""}" type="button" role="tab" tabindex="${t.id === currentDetailTab ? "0" : "-1"}" aria-controls="detailPanel" aria-selected="${t.id === currentDetailTab ? "true" : "false"}" data-detail-tab="${escapeHtml(t.id)}">${escapeHtml(t.label)}</button>`)
      .join("");

    let panelHtml = "";
    if (currentDetailTab === "overview") {
      panelHtml = `
        ${app.uploadNotice && !app.apkUrl ? `<div class="sha-box" style="margin-top:0;margin-bottom:16px;"><div class="info-text">${escapeHtml(app.uploadNotice)}</div></div>` : ""}
        <h3>Основные возможности</h3>
        <div class="feature-grid">
          ${app.features.map((f, i) => `
            <article class="feature-tile" style="--i:${i}">
              <span class="feature-num" aria-hidden="true">${i + 1}</span>
              <h4>${escapeHtml(f.title)}</h4>
              <p>${escapeHtml(f.text)}</p>
            </article>
          `).join("")}
        </div>
      `;
    } else if (currentDetailTab === "screens") {
      panelHtml = `
        <h3>Экраны приложения</h3>
        <div class="screens-rail">
          ${app.screens
            .map(
              (s, i) => `
                <button class="screen-thumb" type="button" style="--i:${i}" data-zoom-src="${escapeHtml(s.src)}" data-zoom-title="${escapeHtml(s.title)}">
                  <img src="${escapeHtml(s.src)}" alt="${escapeHtml(s.title)}" loading="lazy" decoding="async" />
                  <span>${escapeHtml(s.title)}</span>
                </button>
              `
            )
            .join("")}
        </div>
      `;
    } else if (currentDetailTab === "changelog") {
      panelHtml = `
        <h3>История версий</h3>
        <ol class="timeline">
          ${app.changelog
            .map(
              (rel, i) => `
                <li class="timeline-item ${i === 0 ? "is-latest" : ""}" style="--i:${i}">
                  <div class="timeline-head">
                    <span class="version-chip">${escapeHtml(rel.tag)}</span>
                    <span class="release-date">${escapeHtml(rel.date)}</span>
                    ${i === 0 ? `<span class="badge-pill">Последняя</span>` : ""}
                  </div>
                  <ul class="plain-list">
                    ${rel.items.map((item) => `<li>${escapeHtml(item)}</li>`).join("")}
                  </ul>
                </li>
              `
            )
            .join("")}
        </ol>
      `;
    } else if (currentDetailTab === "install") {
      const shaBlock = app.sha256
        ? `
          <div class="sha-box">
            <div>
              <div class="stat-label">Контрольная сумма SHA-256 (<code>${escapeHtml(app.packageName)}</code>)</div>
              <div class="sha-value mono">${escapeHtml(app.sha256)}</div>
            </div>
            <button class="m3-btn m3-btn-tonal" type="button" id="copyDetailShaBtn">${svgIcon("copy", 17)}<span>Копировать SHA-256</span></button>
          </div>
        `
        : `
          <div class="sha-box">
            <div>
              <div class="stat-label">Контрольная сумма SHA-256</div>
              <div class="info-text" style="margin:4px 0 0;">Автор не указал SHA-256 для этой сборки — перед установкой обязательно проверьте скачанный APK на вирусы.</div>
            </div>
            ${app.virusTotalUrl ? `<a class="m3-btn m3-btn-tonal" href="${escapeHtml(app.virusTotalUrl)}" target="_blank" rel="noopener noreferrer">Открыть VirusTotal</a>` : ""}
          </div>
        `;
      panelHtml = `
        <h3>Установка</h3>
        <ol class="plain-list">
          ${(app.installSteps || []).map((step) => `<li>${escapeHtml(step)}</li>`).join("")}
        </ol>
        ${shaBlock}
      `;
    } else if (currentDetailTab === "reviews") {
      panelHtml = reviewsPanelHtml(app);
    }

    const prevTabs = detailView.querySelector(".detail-tabs");
    const prevTabsScroll = isRerender && prevTabs ? prevTabs.scrollLeft : 0;
    const presentation = getAppPresentation(app);
    const authorHandle = app.authorHandle || (app.isCommunity ? "unknown" : "dlz10");
    const showDetailAuthorBadge = (app.trust || (app.isCommunity ? "unverified" : "official")) !== "official";
    const authorBlock = app.isCommunity
      ? authorHtml(authorHandle, app.authorName, app.authorAvatar, showDetailAuthorBadge)
      : authorHtml("dlz10", "", "", showDetailAuthorBadge);
    const me = getUser();
    const isAdminUser = Boolean(me && me.handle === "dlz10");
    const isOwnerUser = Boolean(me && app.isCommunity && me.handle === authorHandle);

    let calloutHtml = "";
    if (app.id === "hermax") {
      calloutHtml = `
        <div class="trust-callout is-unverified">
          <div class="trust-callout-head">${svgIcon("alertTriangle", 19)}<span>ВАЖНО перед установкой HerMax — сначала поставьте пароль в MAX!</span></div>
          <div class="trust-callout-text">
            <strong>ДО удаления оригинального MAX</strong> обязательно зайдите в нём в <strong>Настройки → Безопасность → Пароль для входа</strong> и придумайте пароль (и желательно зайдите в <code>web.max.ru</code> на ПК/браузере).<br />
            Если удалить официальный MAX без пароля, <strong>сервер самого MAX</strong> заблокирует повторный вход и потребует <strong>Госуслуги</strong> даже в обычном MAX (а кнопка «Нет доступа к устройству» требует отключить VPN / Частный DNS и включить мобильный интернет с SIM-карты).<br />
            <em>Если уже стоит HerMax 2.7.x — удалять ничего не нужно, обновляйтесь прямо поверх.</em><br />
            <strong>Мы не несём ответственности за потерю доступа к вашим аккаунтам при несоблюдении этой инструкции.</strong>
          </div>
        </div>
      `;
    }
    if (app.isCommunity || app.trust !== "official") {
      const v = app.verification && typeof app.verification === "object" ? app.verification : null;
      const verifyChips = v ? [
        v.apk && v.apk.status === "ok" ? `<span class="verify-chip is-ok">${svgIcon("check", 13)}<span>${v.isZip ? "APK · ZIP/PK" : "APK проверен"}</span></span>` : "",
        v.sha256 && v.sha256.status === "ok" ? `<span class="verify-chip is-ok">${svgIcon("check", 13)}<span>SHA-256 подтверждён</span></span>` : "",
        v.virustotal && v.virustotal.status === "ok" ? `<span class="verify-chip is-ok">${svgIcon("shieldCheck", 13)}<span>${v.vtTotal ? `VT 0/${v.vtTotal}` : "VT отчёт файла"}</span></span>` : "",
        v.virustotal && v.virustotal.status === "warn" && v.vtTotal ? `<span class="verify-chip is-warn">${svgIcon("alertTriangle", 13)}<span>VT ${v.vtMalicious}/${v.vtTotal}</span></span>` : "",
        v.repoFullName ? `<span class="verify-chip is-ok">${svgIcon("check", 13)}<span>GitHub ${escapeHtml(v.repoFullName)}${v.repoStars ? ` · ★${v.repoStars}` : ""}</span></span>` : (v.source && v.source.status === "ok" ? `<span class="verify-chip is-ok">${svgIcon("check", 13)}<span>${escapeHtml(v.source.label)}</span></span>` : "")
      ].filter(Boolean).join("") : "";
      const verifyChipsHtml = verifyChips ? `<div class="verify-chips-row">${verifyChips}</div>` : "";
      if (app.trust === "unverified") {
        calloutHtml = `
          <div class="trust-callout is-unverified">
            <div class="trust-callout-head">${svgIcon("alertTriangle", 19)}<span>Непроверенный мод стороннего автора — возможны вирусы!</span></div>
            <div class="trust-callout-text">Эта сборка добавлена пользователем <strong>@${escapeHtml(authorHandle)}</strong> и ещё не проходила ручную проверку администратора. Автопроверка подтверждает только формат ссылок, но не гарантирует отсутствие вредоносного кода — устанавливайте на свой риск.</div>
            ${verifyChipsHtml}
            ${app.virusTotalUrl ? `<div class="trust-callout-meta"><a class="m3-btn m3-btn-outlined" href="${escapeHtml(app.virusTotalUrl)}" target="_blank" rel="noopener noreferrer">Проверить отчёт VirusTotal</a></div>` : ""}
          </div>
        `;
      } else {
        const checkedStr = app.checkedAt ? ` · дата проверки: ${new Date(app.checkedAt).toLocaleDateString("ru")}` : "";
        calloutHtml = `
          <div class="trust-callout is-community-verified">
            <div class="trust-callout-head">${svgIcon("shieldCheck", 19)}<span>Неофициальный мод · Проверен без вирусов</span></div>
            <div class="trust-callout-text">Сборка от стороннего автора <strong>@${escapeHtml(authorHandle)}</strong>${app.checkedBy ? ` проверена модератором @${escapeHtml(app.checkedBy)}` : ""}${checkedStr}. Это не официальная сборка @dlz10 — рекомендуется сверять SHA-256.${app.safetyNote ? `<br /><strong>Комментарий проверки:</strong> ${escapeHtml(app.safetyNote)}` : ""}</div>
            ${verifyChipsHtml}
            ${app.virusTotalUrl ? `<div class="trust-callout-meta"><a class="m3-btn m3-btn-outlined" href="${escapeHtml(app.virusTotalUrl)}" target="_blank" rel="noopener noreferrer">Отчёт VirusTotal</a></div>` : ""}
          </div>
        `;
      }
    }

    let moderationHtml = "";
    if (app.isCommunity && (isAdminUser || isOwnerUser)) {
      moderationHtml = `
        <div class="moderation-box" id="modManageBox">
          <h4>${isAdminUser ? "Модерация сборки (@dlz10)" : "Управление вашим модом"}</h4>
          ${isAdminUser ? `
            <input id="modSafetyNoteInput" class="m3-input" type="text" maxlength="240" value="${escapeHtml(app.safetyNote || "")}" placeholder="Комментарий проверки (напр. VirusTotal 0/64, подпись проверена)" style="margin-bottom:0;" />
          ` : `<div class="info-text" style="margin:0;font-size:12px;">Если изменить ссылку на APK, версию или SHA-256, статус проверки автоматически сбросится на «Не проверен».</div>`}
          <div class="moderation-actions">
            ${isAdminUser ? `
              <button type="button" class="m3-btn m3-btn-filled" data-mod-trust="community_verified">${svgIcon("shieldCheck", 16)}<span>Проверен без вирусов</span></button>
              <button type="button" class="m3-btn m3-btn-tonal" data-mod-trust="official">${svgIcon("verifiedCheck", 16)}<span>Выдать галочку (Официальный)</span></button>
              <button type="button" class="m3-btn m3-btn-outlined" data-mod-trust="unverified">${svgIcon("alertTriangle", 16)}<span>Снять проверку</span></button>
            ` : ""}
            <button type="button" class="m3-btn m3-btn-tonal" id="editModBtn">${svgIcon("edit", 15)}<span>Редактировать</span></button>
            <button type="button" class="m3-btn m3-btn-danger" id="deleteModBtn">${svgIcon("trash", 15)}<span>Удалить</span></button>
          </div>
        </div>
      `;
    }

    const dockIcon = app.isCommunity
      ? appIconHtml(app, "dock-icon-el hs-icon", 42)
      : `<span class="hs-icon" data-icon="${escapeHtml(app.id)}" aria-hidden="true"></span>`;

    detailView.innerHTML = `
      <div class="back-row">
        <button class="m3-btn m3-btn-text back-btn" type="button" id="backToCatalogBtn">${svgIcon("back", 18)}<span>Назад в каталог</span></button>
        <button class="m3-btn m3-btn-tonal share-app-btn" type="button" data-share-app>${svgIcon('share',17)}<span>Поделиться</span></button>
      </div>

      <article class="surface-card detail-hero-card ${isRerender ? "no-enter" : ""}" data-app-theme="${escapeHtml(app.id)}" data-trust="${escapeHtml(app.trust || "official")}">
        <div class="detail-hero">
          <div class="detail-identity">
            ${appIconHtml(app, "detail-icon", 96)}
            <div>
              <span class="section-eyebrow">${escapeHtml(presentation.category)} · ${app.isCommunity ? "МОД СООБЩЕСТВА" : "HERSTORE"}</span>
              <div class="detail-title-row">
                <h1 class="detail-title">${escapeHtml(app.name)}</h1>
                <span class="status-badge ${escapeHtml(app.statusType || "available")}">${escapeHtml(app.statusLabel || ("v" + app.version))}</span>
                ${trustPillHtml(app)}
              </div>
              <p class="detail-sub">${escapeHtml(app.base)} · ${escapeHtml(app.minAndroid)} · ${escapeHtml(app.packageName)} · Автор: ${authorBlock}</p>
            </div>
          </div>

          <p class="detail-summary">${escapeHtml(app.shortDesc)}</p>
          <div class="detail-actions">${actionsHtml}</div>
        </div>

        ${calloutHtml}
        ${moderationHtml}

        <div class="detail-stats">${statsHtml}</div>
      </article>

      <div class="detail-tabs" role="tablist" aria-label="Разделы приложения" data-indicator-group="detail"${isRerender ? "" : " data-indicator-reset"}>${tabsHtml}</div>

      <section id="detailPanel" class="surface-card detail-panel ${isSamePanel ? "no-enter" : ""}" role="tabpanel" aria-labelledby="tab-${currentDetailTab}" tabindex="0">${panelHtml}</section>
      ${app.apkUrl?`<aside class="download-dock" aria-label="Скачать ${escapeHtml(app.name)}" inert>
        ${dockIcon}
        <span class="download-dock-copy"><strong>${escapeHtml(app.name)}</strong><small>v${escapeHtml(app.version)} · ${escapeHtml(app.sizeMb)}</small></span>
        <a href="${escapeHtml(app.apkUrl)}" ${app.isCommunity ? 'target="_blank" rel="noopener noreferrer"' : ""} download class="m3-btn ${app.trust === "unverified" ? "m3-btn-danger" : "m3-btn-filled"}">${svgIcon('download',18)}<span>${isPcApp ? "Скачать Setup.exe" : (app.trust === "unverified" ? "APK (риск)" : "Скачать APK")}</span></a>
      </aside>`:''}
    `;
    bindFallbackIcons(detailView);
    if(window.HSUI?.syncDownload)window.HSUI.syncDownload();

    const tabsRow = detailView.querySelector(".detail-tabs");
    const activeTab = tabsRow && tabsRow.querySelector(".m3-chip.active");
    if (tabsRow && activeTab && tabsRow.scrollWidth > tabsRow.clientWidth) {
      tabsRow.scrollLeft = prevTabsScroll;
      const target = activeTab.offsetLeft - (tabsRow.clientWidth - activeTab.offsetWidth) / 2;
      const reduced = window.HSUI && window.HSUI.isReduced();
      tabsRow.scrollTo({ left: Math.max(0, target), behavior: reduced ? "auto" : "smooth" });
    }

    wireDetail(app, appId);
    if (focusedId) {
      const replacement = document.getElementById(focusedId);
      if (replacement) {
        replacement.focus({ preventScroll: true });
        if (focusedSelection && replacement.setSelectionRange) replacement.setSelectionRange(...focusedSelection);
      }
    }
  }

  function plural(n, forms) {
    const m10 = n % 10;
    const m100 = n % 100;
    if (m10 === 1 && m100 !== 11) return forms[0];
    if (m10 >= 2 && m10 <= 4 && (m100 < 12 || m100 > 14)) return forms[1];
    return forms[2];
  }

  function renderReviewReplyHtml(rep, fallbackHandle = "") {
    if (!rep || typeof rep !== "object" || !rep.text) return "";
    const rHandle = String(rep.handle || fallbackHandle || "").toLowerCase();
    const repRole = (rep.role === "owner" || rHandle === "dlz10") ? "Создатель · @dlz10" : "Ответ автора";
    const repDate = rep.ts ? new Date(rep.ts).toLocaleDateString("ru") : "";
    return `
      <div class="review-reply">
        <div class="review-reply-head">
          <span class="review-reply-who">${authorHtml(rHandle, rep.name || rHandle, rep.avatar)}</span>
          <span class="review-reply-badge">${escapeHtml(repRole)}</span>
          ${repDate ? `<span class="review-meta">${escapeHtml(repDate)}</span>` : ""}
        </div>
        <div class="review-reply-text">${escapeHtml(censorText(rep.text))}</div>
      </div>
    `;
  }

  function reviewsPanelHtml(app) {
    const user = getUser();
    const userHandle = user ? String(user.handle || "").toLowerCase() : "";
    const draft = reviewDrafts[app.id] || { text: "", rating: 5 };
    const items = reviewsCache[app.id] || null;
    const authorHandle = String(app.authorHandle || (app.isCommunity ? "unknown" : "dlz10")).toLowerCase();
    const canReply = Boolean(userHandle && (userHandle === "dlz10" || (app.isCommunity && userHandle === authorHandle)));
    const ratings = items ? items.map((r) => clampRating(r.rating)) : [];
    const avgNum = ratings.length ? ratings.reduce((sum, n) => sum + n, 0) / ratings.length : 0;
    const summary = ratings.length ? `
      <div class="rating-summary">
        <div class="rating-big">
          <strong>${avgNum.toFixed(1)}</strong>
          <span class="review-stars" aria-hidden="true">${starsText(avgNum)}</span>
          <span>${ratings.length} ${plural(ratings.length, ["отзыв", "отзыва", "отзывов"])}</span>
        </div>
        <div class="rating-bars">
          ${[5, 4, 3, 2, 1].map((n, i) => {
            const c = ratings.filter((x) => x === n).length;
            return `<div class="rating-bar" style="--i:${i}"><span>${n}</span><span class="bar"><i style="--w:${Math.round((c / ratings.length) * 100)}%"></i></span><span>${c}</span></div>`;
          }).join("")}
        </div>
      </div>
    ` : "";

    const formHtml = user ? `
      <form id="reviewForm" class="review-form">
        <div class="stars-row" id="starsPicker" role="group" aria-label="Оценка">
          ${[1, 2, 3, 4, 5].map((n) => `<button type="button" class="star-btn ${n <= draft.rating ? "filled" : ""} ${n === draft.rating ? "active" : ""}" data-star="${n}" aria-label="${n} из 5" aria-pressed="${n === draft.rating ? "true" : "false"}">${svgIcon('star',26)}</button>`).join("")}
        </div>
        <textarea class="m3-input" id="reviewText" aria-label="Ваш отзыв о ${escapeHtml(app.name)}" maxlength="600" placeholder="Напишите ваш отзыв о ${escapeHtml(app.name)}..." required>${escapeHtml(draft.text)}</textarea>
        <input type="text" id="reviewHp" tabindex="-1" autocomplete="off" style="position:absolute;left:-9999px;opacity:0;height:0;width:0;" aria-hidden="true" />
        <button class="m3-btn m3-btn-filled" type="submit">Опубликовать от имени @${escapeHtml(user.handle)}</button>
      </form>
    ` : `
      <div class="sha-box" style="margin-top:0;">
        <div class="info-text">Войдите или зарегистрируйтесь, чтобы оставить отзыв и оценку.</div>
        <a class="m3-btn m3-btn-tonal" href="#account">Войти в аккаунт</a>
      </div>
    `;

    const listHtml = reviewErrors[app.id]
      ? `<div class="review-load-error"><p class="info-text">Не удалось загрузить отзывы. Проверьте соединение и попробуйте ещё раз.</p><button class="m3-btn m3-btn-tonal" type="button" id="retryReviewsBtn">Повторить загрузку</button></div>`
      : items === null
      ? [0, 1, 2].map((i) => `<div class="review-item" style="--i:${i}" aria-hidden="true"><span class="skeleton skeleton-line w-40"></span><span class="skeleton skeleton-line w-90"></span><span class="skeleton skeleton-line w-70"></span></div>`).join("")
      : items.length === 0
        ? `<p class="info-text">Отзывов пока нет.</p>`
        : items.map((r, i) => {
          const rep = r.reply && typeof r.reply === "object" && r.reply.text ? r.reply : null;
          const replyBlock = renderReviewReplyHtml(rep, authorHandle);
          const replyControls = canReply && r._key ? `
            <div class="review-owner-actions">
              <button type="button" class="review-reply-btn" data-toggle-reply="${escapeHtml(r._key)}">${rep ? "Изменить ответ" : "Ответить"}</button>
              ${rep ? `<button type="button" class="review-del-btn" data-del-reply="${escapeHtml(r._key)}">Удалить ответ</button>` : ""}
            </div>
            <form class="review-reply-form hidden" data-reply-form="${escapeHtml(r._key)}">
              <textarea class="m3-input" maxlength="500" rows="2" placeholder="Напишите ответ на отзыв от имени @${escapeHtml(user.handle)}..." required>${rep ? escapeHtml(rep.text) : ""}</textarea>
              <div class="review-reply-form-actions">
                <button type="button" class="m3-btn m3-btn-tonal" data-cancel-reply="${escapeHtml(r._key)}">Отмена</button>
                <button type="submit" class="m3-btn m3-btn-filled">${rep ? "Сохранить ответ" : "Отправить ответ"}</button>
              </div>
            </form>
          ` : "";
          return `
          <div class="review-item" style="--i:${Math.min(i, 8)}">
            <div class="review-head">
              <span class="review-author">${authorHtml(r.handle, r.author, r.avatar)}</span>
              <div style="display:flex;align-items:center;gap:8px;">
                <span class="review-stars" aria-label="Оценка ${clampRating(r.rating)} из 5">${starsText(r.rating)}</span>
                ${(userHandle === "dlz10" && r._key) ? `<button type="button" class="review-del-btn" data-del-review="${escapeHtml(r._key)}">Удалить</button>` : ""}
              </div>
            </div>
            <div class="info-text" style="margin:0;">${escapeHtml(censorText(r.text))}</div>
            ${replyBlock}
            ${replyControls}
          </div>
        `;
        }).join("");

    return `
      <h3>Отзывы</h3>
      ${summary}
      ${formHtml}
      <div class="review-list" id="reviewsList">${listHtml}</div>
    `;
  }

  function wireDetail(app, appId) {
    detailView.querySelector('[data-share-app]')?.addEventListener('click',async()=>{
      const url='https://herstore.fun/#app='+appId;
      try {
        if(navigator.share)await navigator.share({title:app.name+' — HerStore',url});
        else {await copyText(url);showSnackbar('Ссылка на '+app.name+' скопирована');}
      }catch(error){if(error.name!=='AbortError')showSnackbar('Не удалось поделиться ссылкой. Попробуйте ещё раз.');}
    });
    const backBtn = document.getElementById("backToCatalogBtn");
    if (backBtn) {
      backBtn.addEventListener("click", () => {
        window.location.hash = "#/";
      });
    }

    detailView.querySelectorAll("[data-detail-tab]").forEach((btn) => {
      btn.addEventListener("click", () => {
        const next = btn.getAttribute("data-detail-tab") || "overview";
        if (next === currentDetailTab) return;
        currentDetailTab = next;
        renderDetail(appId);
        detailView.querySelector(`[data-detail-tab="${next}"]`).focus({ preventScroll: true });
      });
    });

    detailView.querySelectorAll("[data-zoom-src]").forEach((btn) => {
      btn.addEventListener("click", () => {
        openLightbox(btn.getAttribute("data-zoom-src"), btn.getAttribute("data-zoom-title"));
      });
    });

    const copySha = document.getElementById("copyDetailShaBtn");
    if (copySha && app.sha256) {
      copySha.addEventListener("click", async () => {
        try {
          await copyText(app.sha256);
          showSnackbar("SHA-256 скопирован");
          copySha.classList.add("is-done");
          copySha.innerHTML = `${svgIcon("check", 17)}<span>Скопировано</span>`;
          setTimeout(() => {
            if (!copySha.isConnected) return;
            copySha.classList.remove("is-done");
            copySha.innerHTML = `${svgIcon("copy", 17)}<span>Копировать SHA-256</span>`;
          }, 1800);
        } catch (_) {
          showSnackbar(app.sha256);
        }
      });
    }

    if (app.isCommunity) {
      detailView.querySelectorAll("[data-mod-trust]").forEach((btn) => {
        btn.addEventListener("click", async () => {
          const nextTrust = btn.getAttribute("data-mod-trust");
          const safetyInput = document.getElementById("modSafetyNoteInput");
          const safetyNote = safetyInput ? safetyInput.value.trim() : "";
          btn.disabled = true;
          try {
            const res = await storeApiRequest({ action: "moderateMod", modId: app.id, trust: nextTrust, safetyNote });
            if (res && res.mod) {
              APPS[app.id] = res.mod;
              showSnackbar(nextTrust === "community_verified"
                ? "Мод отмечен как проверенный без вирусов"
                : nextTrust === "official"
                  ? "Мод отмечен как официальный ✓"
                  : "Статус проверки снят (не проверен)");
              renderCatalog();
              renderDetail(app.id);
            }
          } catch (err) {
            btn.disabled = false;
            showSnackbar((err && err.message) || "Не удалось обновить статус");
          }
        });
      });

      const editBtn = document.getElementById("editModBtn");
      if (editBtn) {
        editBtn.addEventListener("click", () => openModFormDialog(app));
      }

      const delBtn = document.getElementById("deleteModBtn");
      if (delBtn) {
        delBtn.addEventListener("click", async () => {
          if (!confirm(`Удалить мод «${app.name}» из HerStore? Это действие необратимо.`)) return;
          delBtn.disabled = true;
          try {
            await storeApiRequest({ action: "deleteMod", modId: app.id });
            delete APPS[app.id];
            delete reviewsCache[app.id];
            showSnackbar("Мод удалён");
            window.location.hash = "#/";
            renderCatalog();
          } catch (err) {
            delBtn.disabled = false;
            showSnackbar((err && err.message) || "Не удалось удалить мод");
          }
        });
      }
    }

    if (currentDetailTab !== "reviews") return;

    if (reviewsCache[app.id] === undefined && !reviewErrors[app.id]) {
      loadReviews(app.id);
    }
    const retryReviews = document.getElementById("retryReviewsBtn");
    if (retryReviews) retryReviews.addEventListener("click", () => {
      delete reviewErrors[app.id];
      delete reviewsCache[app.id];
      renderDetail(appId);
    });
    let chosenStar = (reviewDrafts[app.id] || {}).rating || 5;
    const reviewText = document.getElementById("reviewText");
    const saveDraft = () => { reviewDrafts[app.id] = { text: reviewText ? reviewText.value : "", rating: chosenStar }; };
    if (reviewText) reviewText.addEventListener("input", saveDraft);
    detailView.querySelectorAll("[data-star]").forEach((b) => {
      b.addEventListener("click", () => {
        chosenStar = Number(b.getAttribute("data-star")) || 5;
        saveDraft();
        detailView.querySelectorAll("[data-star]").forEach((x) => {
          const n = Number(x.getAttribute("data-star"));
          x.classList.toggle("filled", n <= chosenStar);
          x.classList.toggle("active", n === chosenStar);
          x.setAttribute("aria-pressed", n === chosenStar ? "true" : "false");
        });
      });
    });
    const rForm = document.getElementById("reviewForm");
    if (rForm) {
      rForm.addEventListener("submit", async (ev) => {
        ev.preventDefault();
        const hp = document.getElementById("reviewHp");
        if (hp && hp.value) return;
        const now = Date.now();
        let lastAt = 0;
        try { lastAt = Number(sessionStorage.getItem("hs_last_rev") || 0); } catch (_) {}
        if (now - lastAt < 10000) { showSnackbar("Подождите 10 секунд перед следующей отправкой"); return; }
        const u = getUser();
        const txtEl = document.getElementById("reviewText");
        const text = censorText(txtEl ? txtEl.value.trim() : "");
        if (!u || (!fbUser && !u.tgId) || text.length < 2) {
          rForm.classList.remove("is-shaking");
          void rForm.offsetWidth;
          rForm.classList.add("is-shaking");
          showSnackbar("Войдите и введите минимум 2 символа");
          return;
        }
        const submitBtn = rForm.querySelector("button[type='submit']");
        if (submitBtn) submitBtn.disabled = true;
        try {
          const res = await storeApiRequest({ action: "review", appId: app.id, rating: chosenStar, text });
          const rKey = (res && res.reviewKey) || (fbUser ? fbUser.uid : `tg_${u.tgId}`);
          const entry = (res && res.review) ? { ...res.review, _key: rKey } : { author: u.name, handle: u.handle, rating: chosenStar, text, ts: Date.now(), _key: rKey };
          try { sessionStorage.setItem("hs_last_rev", String(now)); } catch (_) {}
          delete reviewDrafts[app.id];
          reviewsCache[app.id] = [entry, ...(reviewsCache[app.id] || []).filter((x) => x._key !== rKey)];
          showSnackbar("Отзыв опубликован!");
          if (window.location.hash.toLowerCase() === `#app=${appId}` && currentDetailTab === "reviews") renderDetail(appId);
        } catch (err) {
          if (submitBtn) submitBtn.disabled = false;
          if (err && err.code === "LOGIN" && u.tgId && !fbUser) {
            showSnackbar("Для отзывов подтвердите вход через Telegram в разделе «Аккаунт»");
          } else {
            showSnackbar((err && err.message) || "Ошибка отправки отзыва");
          }
        }
      });
    }
    detailView.querySelectorAll("[data-toggle-reply]").forEach((btn) => {
      btn.addEventListener("click", () => {
        const key = btn.getAttribute("data-toggle-reply");
        const formEl = detailView.querySelector(`[data-reply-form="${CSS.escape(key)}"]`);
        if (!formEl) return;
        formEl.classList.toggle("hidden");
        if (!formEl.classList.contains("hidden")) {
          formEl.querySelector("textarea")?.focus();
        }
      });
    });
    detailView.querySelectorAll("[data-cancel-reply]").forEach((btn) => {
      btn.addEventListener("click", () => {
        const key = btn.getAttribute("data-cancel-reply");
        detailView.querySelector(`[data-reply-form="${CSS.escape(key)}"]`)?.classList.add("hidden");
      });
    });
    detailView.querySelectorAll("[data-reply-form]").forEach((formEl) => {
      formEl.addEventListener("submit", async (ev) => {
        ev.preventDefault();
        const rKey = formEl.getAttribute("data-reply-form");
        const ta = formEl.querySelector("textarea");
        const text = ta ? ta.value.trim() : "";
        if (text.length < 2) {
          showSnackbar("Введите минимум 2 символа");
          return;
        }
        const subBtn = formEl.querySelector("button[type='submit']");
        if (subBtn) subBtn.disabled = true;
        try {
          const res = await storeApiRequest({ action: "replyReview", appId: app.id, reviewKey: rKey, text });
          reviewsCache[app.id] = (reviewsCache[app.id] || []).map((x) =>
            x._key === rKey ? { ...x, reply: res.reply || { handle: (getUser() || {}).handle || "", name: (getUser() || {}).name || "", text, ts: Date.now() } } : x
          );
          showSnackbar("Ответ опубликован!");
          renderDetail(appId);
        } catch (err) {
          if (subBtn) subBtn.disabled = false;
          showSnackbar((err && err.message) || "Не удалось отправить ответ");
        }
      });
    });
    detailView.querySelectorAll("[data-del-reply]").forEach((btn) => {
      btn.addEventListener("click", async () => {
        const rKey = btn.getAttribute("data-del-reply");
        if (!rKey) return;
        btn.disabled = true;
        try {
          await storeApiRequest({ action: "deleteReviewReply", appId: app.id, reviewKey: rKey });
          reviewsCache[app.id] = (reviewsCache[app.id] || []).map((x) => {
            if (x._key !== rKey) return x;
            const copy = { ...x };
            delete copy.reply;
            return copy;
          });
          showSnackbar("Ответ удалён");
          renderDetail(appId);
        } catch (err) {
          btn.disabled = false;
          showSnackbar((err && err.message) || "Не удалось удалить ответ");
        }
      });
    });
    detailView.querySelectorAll("[data-del-review]").forEach((btn) => {
      btn.addEventListener("click", async () => {
        const rKey = btn.getAttribute("data-del-review");
        if (!rKey) return;
        try {
          await storeApiRequest({ action: "deleteReview", appId: app.id, key: rKey });
          reviewsCache[app.id] = (reviewsCache[app.id] || []).filter((x) => x._key !== rKey);
          showSnackbar("Отзыв удалён");
          renderDetail(appId);
        } catch (_) {
          showSnackbar("Нет прав на удаление");
        }
      });
    });
  }

  function getUser() {
    try {
      const raw = localStorage.getItem("herstore_user");
      const user = raw ? JSON.parse(raw) : null;
      return user && typeof user === "object" && typeof user.handle === "string" && /^[a-z0-9_]{3,64}$/i.test(user.handle) ? user : null;
    } catch (_) { return null; }
  }

  async function sha256Hex(str) {
    const buf = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(str));
    return Array.from(new Uint8Array(buf)).map((b) => b.toString(16).padStart(2, "0")).join("");
  }

  async function loadReviews(appId) {
    try {
      const res = await apiJsonFetch(`/api/store?reviews=${encodeURIComponent(appId)}`);
      if (!res.ok) throw new Error("reviews unavailable");
      const data = await res.json();
      const arr = data && Array.isArray(data.reviews)
        ? data.reviews.map((x) => ({ ...x, _key: x.key || x._key || "" })).sort((a, b) => (b.ts || 0) - (a.ts || 0))
        : [];
      reviewsCache[appId] = arr;
    } catch (_) {
      reviewErrors[appId] = true;
    }
    if (window.location.hash.toLowerCase() === `#app=${appId}` && currentDetailTab === "reviews") {
      renderDetail(appId);
    }
  }

  function showCatalog() {
    if (settingsView) settingsView.classList.add("hidden");
    if (accountView) accountView.classList.add("hidden");
    detailView.classList.add("hidden");
    detailView.removeAttribute("data-rendered");
    catalogView.classList.remove("hidden");
    renderCatalog();
  }

  function openApp(appId) {
    currentDetailTab = "overview";
    window.location.hash = `#app=${appId}`;
  }

  function renderSettings() {
    if (!settingsView) return;
    const isRerender = !settingsView.classList.contains("hidden");
    catalogView.classList.add("hidden");
    detailView.classList.add("hidden");
    settingsView.classList.remove("hidden");

    const curSeed = html.getAttribute("data-seed") || "violet";
    let compact = false;
    let savedMode = null;
    let reducedMotion = false;
    try {
      compact = localStorage.getItem("herstore_compact") === "1";
      savedMode = localStorage.getItem("herstore_mode");
      reducedMotion = localStorage.getItem("herstore_motion") === "reduced";
    } catch (_) {}
    const showUnverified = showUnverifiedMods();
    const unverifiedCount = allCatalogItems().filter((a) => a.trust === "unverified").length;
    const modeChoice = savedMode === "light" || savedMode === "dark" ? savedMode : "system";

    const seeds = [
      { id: "violet", label: "Фиолет" },
      { id: "ocean", label: "Океан" },
      { id: "sage", label: "Шалфей" },
      { id: "mono", label: "Моно" }
    ];
    const modes = [
      { id: "light", label: "Светлая" },
      { id: "dark", label: "Тёмная" },
      { id: "system", label: "Как в системе" }
    ];
    let i = 0;
    const n = () => i++;

    settingsView.innerHTML = `
      <div class="settings-page ${isRerender ? "no-enter" : ""}">
        <div class="settings-head">
          <a class="m3-btn m3-btn-tonal" href="#/">← Назад</a>
          <h1>Настройки</h1>
        </div>

        <div class="settings-group-title">Внешний вид</div>
        <div class="settings-stack">
          <div class="settings-card" style="--i:${n()}">
            <div class="settings-label">Тема оформления</div>
            <div class="settings-pills">
              ${modes.map((m) => `<button class="settings-pill ${modeChoice === m.id ? "active" : ""}" data-set-mode="${m.id}" type="button" aria-pressed="${modeChoice === m.id ? "true" : "false"}">${m.label}</button>`).join("")}
            </div>
          </div>
          <div class="settings-card" style="--i:${n()}">
            <div class="settings-label">Палитра Material You 3</div>
            <div class="settings-pills">
              ${seeds.map((sd) => `<button class="settings-pill ${curSeed === sd.id ? "active" : ""}" data-set-seed="${sd.id}" type="button" aria-pressed="${curSeed === sd.id ? "true" : "false"}"><span class="pill-swatch" data-seed-swatch="${sd.id}"></span>${sd.label}</button>`).join("")}
            </div>
          </div>
          <div class="settings-card settings-row" style="--i:${n()}">
            <div>
              <div class="settings-label" style="margin-bottom:2px">Уменьшить анимацию</div>
              <div class="settings-sub">Отключает пружинные переходы, параллакс и вращение фигур</div>
            </div>
            <button id="motionSwitch" class="m3-switch" type="button" role="switch" aria-checked="${reducedMotion ? "true" : "false"}" aria-label="Уменьшить анимацию"></button>
          </div>
        </div>

        <div class="settings-group-title">Каталог и безопасность</div>
        <div class="settings-stack">
          <div class="settings-card settings-row ${showUnverified ? "is-warn-active" : ""}" style="--i:${n()}">
            <div>
              <div class="settings-label" style="margin-bottom:2px">Показывать непроверенные моды</div>
              <div class="settings-sub">Сторонние сборки без проверки администратора могут содержать вирусы. По умолчанию скрыты в каталоге.</div>
              <span class="settings-status-tag ${showUnverified ? "is-on" : ""}">${showUnverified ? `Включено · на ваш риск (${unverifiedCount})` : `Скрыто · безопасно (${unverifiedCount})`}</span>
            </div>
            <button id="unverifiedSwitch" class="m3-switch" type="button" role="switch" aria-checked="${showUnverified ? "true" : "false"}" aria-label="Показывать непроверенные моды"></button>
          </div>
          <div class="settings-card settings-row" style="--i:${n()}">
            <div>
              <div class="settings-label" style="margin-bottom:2px">Компактные карточки</div>
              <div class="settings-sub">Скрывать описание и теги версии и пакета на главной странице</div>
            </div>
            <button id="compactSwitch" class="m3-switch" type="button" role="switch" aria-checked="${compact ? "true" : "false"}" aria-label="Компактные карточки"></button>
          </div>
        </div>

        <div class="settings-group-title">О магазине HerStore</div>
        <div class="settings-stack">
          <a class="settings-card settings-link-row" style="--i:${n()}" href="download/HerStore.apk" download>
            <div>
              <div class="settings-label" style="margin-bottom:2px">HerStore APK (Android)</div>
              <div class="settings-sub">v2.1.1 · Android 7.0+</div>
            </div>
            <span class="settings-chev">›</span>
          </a>
          <a class="settings-card settings-link-row" style="--i:${n()}" href="https://github.com/10dlz/HerStore/releases/download/v2.1.1/HerStore.ipa">
            <div>
              <div class="settings-label" style="margin-bottom:2px">HerStore IPA (iPhone)</div>
              <div class="settings-sub">v2.1.1 · iOS 15.0+ · AltStore / SideStore</div>
            </div>
            <span class="settings-chev">›</span>
          </a>
          <a class="settings-card settings-link-row" style="--i:${n()}" href="https://t.me/HerDlz10" target="_blank" rel="noopener noreferrer">
            <div>
              <div class="settings-label" style="margin-bottom:2px">Канал @HerDlz10</div>
              <div class="settings-sub">Релизы и списки изменений</div>
            </div>
            <span class="settings-chev">›</span>
          </a>
          <a class="settings-card settings-link-row" style="--i:${n()}" href="https://t.me/dlzher" target="_blank" rel="noopener noreferrer">
            <div>
              <div class="settings-label" style="margin-bottom:2px">Автор @dlzher</div>
              <div class="settings-sub">Вопросы, баги и значки</div>
            </div>
            <span class="settings-chev">›</span>
          </a>
          <div class="settings-card" style="--i:${n()}">
            <div class="settings-label" style="margin-bottom:2px">Исходный код</div>
            <div class="settings-sub">github.com/10dlz · Открытые модули HerStore.</div>
          </div>
        </div>
      </div>
    `;

    settingsView.querySelectorAll("[data-set-mode]").forEach((b) => {
      b.addEventListener("click", (ev) => {
        const choice = b.getAttribute("data-set-mode");
        themeSwap(ev, () => {
          if (choice === "system") {
            try { localStorage.removeItem("herstore_mode"); } catch (_) {}
            applyTheme(html.getAttribute("data-seed"), systemMode(), "seed");
          } else {
            applyTheme(html.getAttribute("data-seed"), choice);
          }
          renderSettings();
        });
      });
    });
    settingsView.querySelectorAll("[data-set-seed]").forEach((b) => {
      b.addEventListener("click", (ev) => {
        themeSwap(ev, () => {
          applyTheme(b.getAttribute("data-set-seed"), html.getAttribute("data-mode"), "seed");
          renderSettings();
        });
      });
    });
    const motionSw = document.getElementById("motionSwitch");
    if (motionSw) {
      motionSw.addEventListener("click", () => {
        const next = motionSw.getAttribute("aria-checked") !== "true";
        motionSw.setAttribute("aria-checked", next ? "true" : "false");
        html.classList.toggle("reduce-motion", next);
        try { localStorage.setItem("herstore_motion", next ? "reduced" : "full"); } catch (_) {}
        showSnackbar(next ? "Анимации уменьшены" : "Анимации включены");
      });
    }
    const unverifiedSw = document.getElementById("unverifiedSwitch");
    if (unverifiedSw) {
      unverifiedSw.addEventListener("click", () => {
        if (showUnverifiedMods()) {
          setShowUnverifiedMods(false);
          renderSettings();
          renderCatalog();
          showSnackbar("Непроверенные моды скрыты");
          return;
        }
        openUnverifiedConfirmDialog(() => {
          setShowUnverifiedMods(true);
          renderSettings();
          renderCatalog();
          showSnackbar("Показ непроверенных модов включён — будьте осторожны");
        });
      });
    }
    const sw = document.getElementById("compactSwitch");
    if (sw) {
      sw.addEventListener("click", () => {
        const next = sw.getAttribute("aria-checked") !== "true";
        sw.setAttribute("aria-checked", next ? "true" : "false");
        document.body.classList.toggle("compact-cards", next);
        try { localStorage.setItem("herstore_compact", next ? "1" : "0"); } catch (_) {}
      });
    }
  }

  function renderAccount(forceLogin = false) {
    if (!accountView) return;
    catalogView.classList.add("hidden");
    detailView.classList.add("hidden");
    if (settingsView) settingsView.classList.add("hidden");
    accountView.classList.remove("hidden");

    const user = getUser();
    if (!forceLogin && ((fbUser && user) || (user && user.tgId))) {
      accountView.innerHTML = `
        <div class="settings-page auth-box">
          <div class="settings-head">
            <a class="m3-btn m3-btn-tonal" href="#/">← В каталог</a>
            <h1>Аккаунт</h1>
          </div>
          <div class="surface-card profile-card">
            <div class="auth-avatar">${avatarInnerHtml(user.avatar, user.name || user.handle)}</div>
            <h2 style="margin:4px 0 2px;">${escapeHtml(user.name)} ${user.handle === "dlz10" ? VERIFIED_BADGE : ""}</h2>
            <p class="info-text" style="margin:0 0 12px;">@${escapeHtml(user.handle)} · Вход выполнен</p>
            <div data-account-badges>${renderBadgesHtml({}, user.handle === "dlz10")}</div>
            <div class="avatar-presets">
              ${["assets/cats/kitty_h_lavender.webp", "assets/cats/kitty_send_purple.webp", "assets/cats/kitty_music_purple.webp", "assets/cats/kitty_h_dark.webp"].map((p) => `<button type="button" class="avatar-preset-btn" data-set-avatar="${p}" title="Поставить котика"><img src="${p}" alt="" /></button>`).join("")}
            </div>
            <div class="profile-actions">
              <a class="m3-btn m3-btn-filled" href="#messages">Сообщения</a>
              ${user.tgId ? '<button class="m3-btn m3-btn-tonal" id="verifyTelegramBtn" type="button">Подтвердить вход для ЛС</button>' : ''}
              <label class="m3-btn m3-btn-tonal" style="cursor:pointer;">Загрузить фото<input id="avatarFileInput" type="file" accept="image/*" hidden /></label>
              <a class="m3-btn m3-btn-tonal" href="#u=${escapeHtml(user.handle)}">Мой профиль</a>
              <button class="m3-btn m3-btn-outlined" id="logoutBtn" type="button">Выйти</button>
            </div>
          </div>
        </div>
      `;
      if(window.HSAccount)window.HSAccount.mountAccount(accountView);
      apiJsonFetch(`/api/store?profile=${encodeURIComponent(user.handle)}`)
        .then((r) => (r.ok ? r.json() : null))
        .then((pData) => {
          const box = accountView && accountView.querySelector("[data-account-badges]");
          if (box && pData && pData.ok && pData.profile && Array.isArray(pData.profile.badges)) {
            box.innerHTML = renderBadgesHtml(pData.profile.badges, user.handle === "dlz10");
          }
        })
        .catch(() => {});
      const saveNewAvatar = async (avVal) => {
        try {
          if (user.tgId) {
            await window.HSMessages.request({action:"avatar",avatar:avVal});
            user.avatar=avVal;
            localStorage.setItem("herstore_user",JSON.stringify(user));
            showSnackbar("Аватарка обновлена!");
            if(window.location.hash==="#account") renderAccount();
            return;
          }
          await storeApiRequest({ action: "profile", avatar: avVal });
          user.avatar = avVal;
          localStorage.setItem("herstore_user", JSON.stringify(user));
          showSnackbar("Аватарка обновлена!");
          if (window.location.hash === "#account") renderAccount();
        } catch (_) {
          showSnackbar("Ошибка сохранения аватарки");
        }
      };
      const verifyTelegram=document.getElementById("verifyTelegramBtn");
      if(verifyTelegram) verifyTelegram.addEventListener("click",()=>renderAccount(true));
      accountView.querySelectorAll("[data-set-avatar]").forEach((b) => {
        b.addEventListener("click", () => saveNewAvatar(b.getAttribute("data-set-avatar")));
      });
      const avFile = document.getElementById("avatarFileInput");
      if (avFile) {
        avFile.addEventListener("change", () => {
          const file = avFile.files && avFile.files[0];
          if (!file) return;
          const reader = new FileReader();
          reader.onload = () => {
            const img = new Image();
            img.onload = () => {
              const canvas = document.createElement("canvas");
              canvas.width = 144;
              canvas.height = 144;
              const ctx = canvas.getContext("2d");
              const min = Math.min(img.width, img.height);
              ctx.drawImage(img, (img.width - min) / 2, (img.height - min) / 2, min, min, 0, 0, 144, 144);
              saveNewAvatar(canvas.toDataURL("image/webp", 0.82));
            };
            img.src = reader.result;
          };
          reader.readAsDataURL(file);
        });
      }
      const lo = document.getElementById("logoutBtn");
      if (lo) {
        lo.addEventListener("click", async () => {
          if (window.HSMessages) {
            await window.HSMessages.request({action:"logout"}).catch(()=>{});
            window.HSMessages.clear();
            window.HSAccount?.clear();
          }
          localStorage.removeItem("herstore_user");
          if (fbAuth) await fbAuth.signOut();
          showSnackbar("Вы вышли из аккаунта");
          renderAccount();
        });
      }
      return;
    }

    if (fbUser && !user) {
      accountView.innerHTML = `
        <div class="settings-page auth-box">
          <div class="settings-head">
            <a class="m3-btn m3-btn-tonal" href="#/">← В каталог</a>
            <h1>Выберите @юз</h1>
          </div>
          <div class="surface-card">
            <p class="info-text" style="margin-top:0;">Выберите юзернейм и имя для вашего профиля HerStore.</p>
            <div id="claimHandleForm">
              <input class="m3-input" id="claimHandle" type="text" maxlength="25" placeholder="Ваш юзернейм" />
              <input class="m3-input" id="claimName" type="text" maxlength="32" value="${escapeHtml(fbUser.displayName || "")}" placeholder="Отображаемое имя" />
              <button class="m3-btn m3-btn-filled" id="claimSubmitBtn" type="button" style="width:100%;justify-content:center;">Сохранить профиль</button>
              <p id="claimStatus" class="info-text" style="margin:10px 0 0;min-height:18px;"></p>
            </div>
          </div>
        </div>
      `;
      const cBtn = document.getElementById("claimSubmitBtn");
      const cStat = document.getElementById("claimStatus");
      if (cBtn) {
        cBtn.addEventListener("click", async () => {
          const handle = (document.getElementById("claimHandle").value || "").trim().toLowerCase().replace(/^@+/, "");
          const name = (document.getElementById("claimName").value || "").trim() || handle;
          if (!/^[a-z0-9_]{3,24}$/.test(handle)) {
            const msg = "Юзернейм: 3–24 символа (латиница, цифры, _)";
            if (cStat) cStat.textContent = msg;
            showSnackbar(msg);
            return;
          }
          cBtn.disabled = true;
          cBtn.textContent = "Сохранение...";
          if (cStat) cStat.textContent = "Сохранение профиля на сервер HerStore...";
          try {
            const tok = await fbUser.getIdToken(true);
            const accRes = await apiJsonFetch("/api/store", {
              method: "POST",
              headers: { "Content-Type": "application/json", "Authorization": "Bearer " + tok },
              body: JSON.stringify({ action: "claimGoogleProfile", handle, name })
            });
            const accPayload = await accRes.json().catch(() => null);
            if (!accRes.ok || !accPayload || !accPayload.ok) {
              const errMsg = (accPayload && accPayload.error) ? accPayload.error : `account ${accRes.status}`;
              if (accRes.status === 409) {
                if (cStat) cStat.textContent = errMsg;
                showSnackbar(errMsg);
                cBtn.disabled = false;
                cBtn.textContent = "Сохранить профиль";
                return;
              }
              throw new Error(errMsg);
            }
            const realHandle = accPayload.handle || handle;
            localStorage.setItem("herstore_user", JSON.stringify({ uid: fbUser.uid, handle: realHandle, name }));
            showSnackbar(`Профиль @${realHandle} создан!`);
            if (window.location.hash === "#account") renderAccount();
          } catch (e) {
            const msg = "Ошибка регистрации: " + ((e && e.message) ? e.message : "проверьте соединение");
            if (cStat) cStat.textContent = msg;
            showSnackbar(msg);
            cBtn.disabled = false;
            cBtn.textContent = "Сохранить профиль";
          }
        });
      }
      return;
    }

    accountView.innerHTML = `
      <div class="settings-page auth-box">
        <div class="settings-head">
          <a class="m3-btn m3-btn-tonal" href="#/">← В каталог</a>
          <h1>Аккаунт HerStore</h1>
        </div>
        <div class="surface-card profile-card">
          <div class="auth-avatar">H</div>
          <h2 style="margin:4px 0 6px;">Вход в HerStore</h2>
          <p class="info-text" style="margin:0 0 18px;">Войдите через Google или Telegram, чтобы оставлять отзывы и создать свой профиль.</p>
          <div class="login-stack">
          <button class="m3-btn m3-btn-filled m3-btn-lg" id="googleLoginBtn" type="button" style="width:100%;">Войти через Google</button>
          <div class="tg-login-box" role="button" aria-label="Войти через Telegram">
            <svg viewBox="0 0 24 24" width="18" height="18" fill="currentColor" aria-hidden="true"><path d="M9.78 18.65 10.06 14l8.48-7.66c.37-.33-.08-.5-.57-.19L7.48 12.74 2.95 11.3c-.98-.3-.99-.97.22-1.45L20.86 3c.82-.3 1.54.2 1.27 1.45l-3.01 14.18c-.21.99-.81 1.23-1.64.77l-4.54-3.35-2.19 2.11c-.24.24-.45.45-.97.49Z"/></svg>
            <span>Войти через Telegram</span>
            <div id="tgLoginWrap" class="tg-widget-overlay"></div>
          </div>
          </div>
        </div>
      </div>
    `;
    const gBtn = document.getElementById("googleLoginBtn");
    if (gBtn) {
      gBtn.addEventListener("click", async () => {
        if (!fbAuth) { showSnackbar("Firebase Auth не загружен"); return; }
        try {
          await fbAuth.signInWithPopup(new firebase.auth.GoogleAuthProvider());
        } catch (err) {
          if (err && (err.code === "auth/popup-blocked" || err.code === "auth/cancelled-popup-request")) {
            await fbAuth.signInWithRedirect(new firebase.auth.GoogleAuthProvider());
          } else {
            showSnackbar((err && err.message) ? err.message : "Вход через Google отменён");
          }
        }
      });
    }
    const tgWrap = document.getElementById("tgLoginWrap");
    if (tgWrap) {
      window.onTelegramAuth = async (tgUser) => {
        if (!tgUser || !tgUser.id) return;
        try {
          const verified=await window.HSMessages.request({action:"telegram-login",user:tgUser});
          localStorage.setItem("herstore_user",JSON.stringify({...verified.user,uid:verified.uid,tgId:verified.tgId}));
          if(fbAuth && fbUser) await fbAuth.signOut();
          showSnackbar(`Вход через Telegram: ${verified.user.name}`);
          if (window.location.hash === "#account") renderAccount();
        } catch (error) {
          showSnackbar(error.message || "Ошибка входа через Telegram");
        }
      };
      const s = document.createElement("script");
      s.async = true;
      s.src = "https://telegram.org/js/telegram-widget.js?22";
      s.setAttribute("data-telegram-login", "herstorebot");
      s.setAttribute("data-size", "large");
      s.setAttribute("data-radius", "14");
      s.setAttribute("data-onauth", "onTelegramAuth(user)");
      s.setAttribute("data-request-access", "write");
      tgWrap.appendChild(s);
    }
  }

  let profileRequest = 0;
  async function renderProfile(handle) {
    if (!accountView) return;
    const requestId = ++profileRequest;
    const clean = String(handle || "").trim().toLowerCase().replace(/^@/, "");
    const profileRoute = window.location.hash.toLowerCase();
    catalogView.classList.add("hidden");
    detailView.classList.add("hidden");
    if (settingsView) settingsView.classList.add("hidden");
    accountView.classList.remove("hidden");

    if (routeChanged) accountView.innerHTML = `<div class="settings-page"><div class="settings-head"><a class="m3-btn m3-btn-tonal" href="#/">← В каталог</a><h1>Профиль</h1></div><div class="surface-card profile-card" aria-busy="true"><span class="skeleton skeleton-avatar"></span><span class="skeleton skeleton-line w-40" style="margin:16px auto 0;height:20px;"></span><span class="skeleton skeleton-line w-70" style="margin:12px auto 0;"></span><p class="sr-only">Загрузка профиля @${escapeHtml(clean)}...</p></div></div>`;

    let acc = null;
    let badges = {};
    const userReviews = [];
    try {
      const r = await apiJsonFetch(`/api/store?profile=${encodeURIComponent(clean)}`);
      if (r.ok) {
        const pData = await r.json();
        if (pData && pData.ok && pData.profile) {
          acc = pData.profile;
          if (Array.isArray(pData.profile.badges)) {
            pData.profile.badges.forEach((b) => { if (b && b.id) badges[b.id] = true; });
          }
        }
        if (pData && Array.isArray(pData.reviews)) {
          userReviews.push(...pData.reviews);
          userReviews.sort((a, b) => (b.ts || 0) - (a.ts || 0));
        }
      }
    } catch (_) {}

    const isDev = clean === "dlz10";
    const displayName = (acc && acc.name) ? acc.name : (isDev ? "dlz10" : clean);

    const showUnverified = showUnverifiedMods();
    const authorApps = allCatalogItems().filter((a) => {
      const aHandle = a.authorHandle || (OFFICIAL_IDS.has(a.id) ? "dlz10" : "");
      if (aHandle !== clean) return false;
      if (a.trust !== "unverified") return true;
      return showUnverified || (me && (me.handle === clean || me.handle === "dlz10"));
    });
    const hiddenAuthorUnverified = allCatalogItems().filter((a) => {
      const aHandle = a.authorHandle || "";
      return aHandle === clean && a.trust === "unverified";
    }).length;
    const appsBlock = authorApps.length ? `
      <div class="settings-group-title">${isDev ? "Приложения разработчика" : "Моды автора"}</div>
      <div class="settings-stack">
        ${authorApps.map((a) => `
          <a class="settings-card settings-link-row" href="#app=${escapeHtml(a.id)}">
            <div>
              <div class="settings-label" style="margin-bottom:2px;display:flex;align-items:center;gap:8px;flex-wrap:wrap;"><span>${escapeHtml(a.name)} · v${escapeHtml(a.version)}</span>${trustPillHtml(a)}</div>
              <div class="settings-sub">${escapeHtml(a.base)} · ${escapeHtml(a.sizeMb)}</div>
            </div>
            <span class="settings-chev">›</span>
          </a>
        `).join("")}
      </div>
    ` : (!showUnverified && hiddenAuthorUnverified > 0 ? `<div class="surface-card" style="margin-bottom:14px;"><div class="info-text" style="margin:0;">У @${escapeHtml(clean)} есть непроверенные моды (${hiddenAuthorUnverified}). <a href="#settings" style="color:var(--md-primary);">Включите отображение в Настройках</a>, чтобы увидеть их.</div></div>` : "");

    if (requestId !== profileRequest || window.location.hash.toLowerCase() !== profileRoute) return;
    const me = getUser();
    const hasVerified = isDev || Boolean(badges.verified) || Boolean(acc && acc.verified);

    accountView.innerHTML = `
      <div class="settings-page no-enter">
        <div class="settings-head">
          <a class="m3-btn m3-btn-tonal" href="#/">← В каталог</a>
          <h1>Профиль</h1>
        </div>
        <div class="surface-card profile-card">
          <div class="auth-avatar">${avatarInnerHtml(acc && acc.avatar, displayName)}</div>
          <h2 style="margin:4px 0 2px;">${escapeHtml(displayName)} ${hasVerified ? VERIFIED_BADGE : ""}</h2>
          <p class="info-text" style="margin:0;">@${escapeHtml(clean)} · ${isDev ? "Официальный разработчик" : (acc ? "Участник HerStore" : "Профиль")}</p>
          ${renderBadgesHtml(badges, isDev)}
          ${acc && (!me || me.handle!==clean) ? `<div class="profile-actions"><a class="m3-btn m3-btn-filled" href="#chat=${escapeHtml(clean)}">Написать сообщение</a></div>` : acc ? '<div class="profile-actions"><a class="m3-btn m3-btn-filled" href="#messages">Мои сообщения</a></div>' : ''}
        </div>
        ${appsBlock}
        <div class="settings-group-title">Отзывы пользователя (${userReviews.length})</div>
        <div class="review-list">
          ${userReviews.length === 0
            ? `<div class="surface-card"><p class="info-text" style="margin:0;">Пока нет отзывов.</p></div>`
            : userReviews.map((r) => `
              <div class="review-item">
                <div class="review-head">
                  <a href="#app=${escapeHtml(r.appId)}" class="review-author" style="color:inherit;text-decoration:none;">${escapeHtml((APPS[r.appId] && APPS[r.appId].name) || r.appId)}</a>
                  <span class="review-stars">${starsText(r.rating)}</span>
                </div>
                <div class="info-text" style="margin:0;">${escapeHtml(censorText(r.text))}</div>
                ${renderReviewReplyHtml(r.reply, (APPS[r.appId] && APPS[r.appId].authorHandle) || "dlz10")}
              </div>
            `).join("")}
        </div>
      </div>
    `;
  }

  function playPurr() {
    try {
      const Ctx = window.AudioContext || window.webkitAudioContext;
      if (!Ctx) return;
      const ctx = new Ctx();
      const osc = ctx.createOscillator();
      const lfo = ctx.createOscillator();
      const lfoGain = ctx.createGain();
      const gain = ctx.createGain();
      osc.type = "triangle";
      osc.frequency.value = 68;
      lfo.frequency.value = 26;
      lfoGain.gain.value = 18;
      lfo.connect(lfoGain);
      lfoGain.connect(osc.frequency);
      gain.gain.setValueAtTime(0.001, ctx.currentTime);
      gain.gain.exponentialRampToValueAtTime(0.11, ctx.currentTime + 0.08);
      gain.gain.exponentialRampToValueAtTime(0.001, ctx.currentTime + 0.55);
      osc.connect(gain);
      gain.connect(ctx.destination);
      osc.start();
      lfo.start();
      osc.stop(ctx.currentTime + 0.58);
      lfo.stop(ctx.currentTime + 0.58);
      osc.onended = () => { ctx.close().catch(() => {}); };
    } catch (_) {}
  }

  function spawnPaws(x, y) {
    const icons = ["paw", "heart", "spark", "star"];
    const cx = x || window.innerWidth / 2;
    const cy = y || window.innerHeight / 2;
    const count = window.HSUI && window.HSUI.isReduced() ? 2 : 7;
    for (let i = 0; i < count; i++) {
      const el = document.createElement("span");
      el.className = "paw-particle";
      el.innerHTML = svgIcon(icons[Math.floor(Math.random() * icons.length)],22);
      const angle = -Math.PI / 2 + (Math.random() - 0.5) * 1.9;
      const dist = 50 + Math.random() * 60;
      el.style.setProperty("--x", `${cx - 10}px`);
      el.style.setProperty("--y", `${cy - 12}px`);
      el.style.setProperty("--dx", `${Math.cos(angle) * dist}px`);
      el.style.setProperty("--dy", `${Math.sin(angle) * dist}px`);
      el.style.setProperty("--r", `${(Math.random() - 0.5) * 70}deg`);
      el.style.animationDelay = `${i * 25}ms`;
      document.body.appendChild(el);
      setTimeout(() => el.remove(), 1100 + i * 25);
    }
  }

  function renderKittyVault() {
    if (!accountView) return;
    catalogView.classList.add("hidden");
    detailView.classList.add("hidden");
    if (settingsView) settingsView.classList.add("hidden");
    accountView.classList.remove("hidden");

    let pets = 0;
    try { pets = Number(localStorage.getItem("herstore_kitty_pets") || 0); } catch (_) {}

    const kitties = [
      { img: "assets/cats/kitty_h_lavender.webp", title: "Лавандовый Котик", sub: "Талисман HerStore и HerMax" },
      { img: "assets/cats/kitty_send_purple.webp", title: "Котик-Почтальон", sub: "Доставляет сообщения в HerGram" },
      { img: "assets/cats/kitty_music_purple.webp", title: "Котик-Меломан", sub: "Слушает треки и ищет тексты" },
      { img: "assets/cats/kitty_h_dark.webp", title: "Ночной Котик", sub: "Хранитель тёмной темы AMOLED" }
    ];

    accountView.innerHTML = `
      <div class="settings-page">
        <div class="settings-head">
          <a class="m3-btn m3-btn-tonal" href="#/">← В каталог</a>
          <h1>Кошачий тайник</h1>
        </div>
        <div class="surface-card">
          <p class="info-text" style="margin-top:0;">Нажми на любого котика, чтобы погладить его (со звуком мурлыканья!). Всего поглаживаний: <strong id="kittyPetsCount" class="pet-counter">${pets}</strong></p>
          <div class="kitty-vault-grid">
            ${kitties.map((k, i) => `
              <div class="kitty-card" style="--i:${i}" data-pet-kitty>
                <img src="${k.img}" alt="${escapeHtml(k.title)}" />
                <div class="kitty-card-title">${escapeHtml(k.title)}</div>
                <div class="kitty-card-sub">${escapeHtml(k.sub)}</div>
              </div>
            `).join("")}
          </div>
        </div>
      </div>
    `;
    accountView.querySelectorAll("[data-pet-kitty]").forEach((card) => {
      card.addEventListener("click", (ev) => {
        pets += 1;
        try { localStorage.setItem("herstore_kitty_pets", String(pets)); } catch (_) {}
        const cnt = document.getElementById("kittyPetsCount");
        if (cnt) {
          cnt.textContent = String(pets);
          cnt.classList.remove("bump");
          void cnt.offsetWidth;
          cnt.classList.add("bump");
        }
        card.classList.remove("is-petted");
        void card.offsetWidth;
        card.classList.add("is-petted");
        playPurr();
        spawnPaws(ev.clientX, ev.clientY);
        showSnackbar("Муррр~");
      });
    });
  }

  function renderAppBadgePage(appHint, initialCode) {
    if (!accountView) return;
    catalogView.classList.add("hidden");
    detailView.classList.add("hidden");
    if (settingsView) settingsView.classList.add("hidden");
    accountView.classList.remove("hidden");

    const appId = ["hermax", "hergram", "hertok"].includes(appHint) ? appHint : "hermax";
    const appMeta = {
      hermax:  { name: "HerMax",  back: "#app=hermax",  scheme: (c) => `hermax://redeem?code=${encodeURIComponent(c)}`, hint: "HerMax Studio → Значки → Активировать код" },
      hergram: { name: "HerGram", back: "#app=hergram", scheme: (c) => `tg://hergram?badge=${encodeURIComponent(c)}`,     hint: "Настройки → HerGram Studio → Активировать код значка" },
      hertok:  { name: "HerTok",  back: "#app=hertok",  scheme: (c) => `hertok://redeem?code=${encodeURIComponent(c)}`,  hint: "HerTok Studio → Значки → Активировать код" }
    }[appId];

    const cleanCode = String(initialCode || "").trim().toUpperCase().replace(/[^A-Z0-9_-]/g, "");
    accountView.innerHTML = `
      <div class="settings-page">
        <div class="settings-head">
          <a class="m3-btn m3-btn-tonal" href="${appMeta.back}">← К ${appMeta.name}</a>
          <h1>Значки ${appMeta.name}</h1>
        </div>
        <div class="surface-card" style="margin-bottom:14px;">
          <div style="display:flex;align-items:center;gap:14px;margin-bottom:12px;">
            <span class="hs-icon" data-icon="${appId}" style="width:52px;height:52px;border-radius:16px;"></span>
            <div>
              <h2 style="margin:0;font-size:19px;">Активация кода и Саппортер</h2>
              <div class="info-text" style="margin:2px 0 0;">Выдаётся в приложении ${appMeta.name} (для профиля, групп и каналов)</div>
            </div>
          </div>
          <form id="appCodeForm" style="display:flex;flex-wrap:wrap;gap:10px;align-items:center;">
            <input id="appCodeInput" class="m3-input" type="text" placeholder="Код, напр. ABCD_123FHG456" value="${escapeHtml(cleanCode)}" style="flex:1;min-width:210px;font-family:'JetBrains Mono',monospace;text-transform:uppercase;min-height:44px;resize:none;" />
            <button type="submit" class="m3-btn m3-btn-filled">Проверить код</button>
          </form>
          <div id="appCodeResult" style="margin-top:14px;"></div>
        </div>
        <div class="surface-card">
          <h3 style="margin-top:0;">Значок Саппортера за поддержку проекта</h3>
          <p class="info-text" style="margin-top:0;">Поддержите развитие проекта и получите от <strong>@dlzher</strong> персональный код или прямую ссылку на значок <strong>Саппортер</strong> для приложения.</p>
          <div style="display:flex;flex-wrap:wrap;gap:10px;">
            <a class="m3-btn m3-btn-filled" href="https://t.me/dlzher" target="_blank" rel="noopener noreferrer">Написать @dlzher</a>
            <a class="m3-btn m3-btn-tonal" href="https://t.me/HerDlz10" target="_blank" rel="noopener noreferrer">Канал @HerDlz10</a>
            <a class="m3-btn m3-btn-outlined" href="${appMeta.back}">Скачать ${appMeta.name}</a>
          </div>
        </div>
      </div>
    `;

    const resEl = document.getElementById("appCodeResult");
    const inputEl = document.getElementById("appCodeInput");
    const formEl = document.getElementById("appCodeForm");

    async function lookupCodeForApp(candidateApp, codeStr) {
      let hadNetworkError = false;
      try {
        const badgeApiBase = /\.pages\.dev$/i.test(window.location.hostname || "") ? "" : "https://api.herstore.fun";
        const pResp = await fetchWithTimeout(`${badgeApiBase}/api/hergram-badges?action=code&app=${encodeURIComponent(candidateApp)}&code=${encodeURIComponent(codeStr)}`, { cache: "no-store" });
        if (pResp.ok) {
          const payload = await pResp.json();
          if (payload && payload.ok) {
            if (payload.found && payload.doc) {
              return { candidateApp, doc: payload.doc, claims: payload.claims || null, networkError: false };
            }
            return { candidateApp, doc: null, claims: null, networkError: false };
          }
        }
        hadNetworkError = true;
      } catch (_) {
        hadNetworkError = true;
      }
      return { candidateApp, doc: null, claims: null, networkError: hadNetworkError };
    }

    async function lookupAcrossApps(codeStr) {
      const allApps = ["hergram", "hermax", "hertok"];
      const order = appHint ? [appId, ...allApps.filter((x) => x !== appId)] : ["hermax", "hergram", "hertok"];
      let allFailed = true;
      for (const candidateApp of order) {
        const res = await lookupCodeForApp(candidateApp, codeStr);
        if (!res.networkError) allFailed = false;
        if (res.doc) return { ...res, allFailed: false };
      }
      return { doc: null, allFailed };
    }

    async function inspectCode(codeVal) {
      const c = String(codeVal || "").trim().toUpperCase().replace(/[^A-Z0-9_-]/g, "");
      if (!c) {
        resEl.innerHTML = `<p class="info-text">Введите сложный код от @dlzher (например <code>ABCD_123FHG456</code>), чтобы проверить его статус и открыть активацию в приложении.</p>`;
        return;
      }
      resEl.innerHTML = `<p class="info-text">Проверяю код <code>${escapeHtml(c)}</code>...</p>`;
      try {
        const hit = await lookupAcrossApps(c);
        if (!hit || !hit.doc) {
          const msg = hit && hit.allFailed
            ? `Ошибка сети при проверке кода <code>${escapeHtml(c)}</code>. Попробуйте ещё раз.`
            : `Код <code>${escapeHtml(c)}</code> не найден или отозван.`;
          resEl.innerHTML = `<div class="sha-box" style="margin:0;"><div class="info-text" style="margin:0;">${msg}</div></div>`;
          return;
        }
        const targetApp = hit.candidateApp;
        const doc = hit.doc;
        const targetMeta = {
          hermax: { name: "HerMax", scheme: (x) => `hermax://redeem?code=${encodeURIComponent(x)}`, hint: "HerMax Studio → Значки → Активировать код" },
          hergram: { name: "HerGram", scheme: (x) => `tg://hergram?badge=${encodeURIComponent(x)}`, hint: "Настройки → HerGram Studio → Активировать код значка" },
          hertok: { name: "HerTok", scheme: (x) => `hertok://redeem?code=${encodeURIComponent(x)}`, hint: "HerTok Studio → Значки → Активировать код" }
        }[targetApp];

        let used = 0;
        if (hit.claims !== null && hit.claims !== undefined) {
          const cData = hit.claims;
          if (Array.isArray(cData)) used = cData.filter(Boolean).length;
          else if (cData && typeof cData === "object") used = Object.keys(cData).length;
        }
        const max = Math.max(1, Number(doc.max || 1));
        const expiresAt = Number(doc.expiresAt || 0);
        const isExpired = Boolean(doc.expired || (expiresAt > 0 && Date.now() >= expiresAt));
        const isRevoked = Boolean(doc.revoked);
        const isUnlimited = max >= 10000;
        const left = isRevoked || isExpired ? 0 : Math.max(0, max - used);
        const limitLabel = isRevoked
          ? "Отозван"
          : (isExpired
            ? "Срок истёк"
            : (isUnlimited
              ? `Безлимит (активировали: ${used})`
              : (left > 0 ? `Осталось ${left} из ${max}` : `Исчерпан (${used}/${max})`)));
        const expiresLabel = expiresAt > 0 && !isExpired && !isRevoked
          ? new Date(expiresAt).toLocaleString("ru-RU", { day: "2-digit", month: "2-digit", hour: "2-digit", minute: "2-digit" })
          : "";
        const rawPresets = String(doc.presets || doc.preset || "supporter").split(/[,\s]+/).filter(Boolean);
        const badgePills = rawPresets.map((p) => {
          const def = resolveBadgeDef(p);
          return def
            ? `<span class="profile-badge-pill"><img src="${def.icon}" alt="" /><span>${escapeHtml(def.label)}</span></span>`
            : `<span class="badge-pill">${escapeHtml(p)}</span>`;
        }).join("");
        const title = doc.title_ru || doc.title || `Значок ${targetMeta.name}`;
        const about = doc.about_ru || doc.about || "Выдан разработчиком @dlzher";
        const allowChats = doc.allow_chats !== 0;
        const deepUrl = targetMeta.scheme(c);
        const directRedeemHtml = (targetApp === "hermax" && left > 0) ? `
          <form id="appRedeemDirectForm" style="width:100%;display:flex;flex-direction:column;gap:8px;padding-top:10px;border-top:1px solid var(--md-outline-variant);">
            <div style="font-size:13px;font-weight:600;color:var(--md-on-surface);">Активировать прямо на сайте (работает в РФ без VPN)</div>
            <div style="display:flex;flex-wrap:wrap;gap:8px;align-items:center;">
              <input id="appPeerIdInput" class="m3-input" type="text" inputmode="text" placeholder="${allowChats ? "Ваш MAX ID профиля или -ID чата" : "Ваш MAX ID профиля (цифры)"}" style="flex:1;min-width:190px;font-family:'JetBrains Mono',monospace;min-height:42px;resize:none;" />
              <button type="submit" id="appRedeemDirectBtn" class="m3-btn m3-btn-filled">Активировать на сайте</button>
            </div>
            <div class="info-text" style="margin:0;font-size:12px;">MAX ID можно скопировать в <strong>HerMax Studio → Профиль → Активация кода</strong> (поле под кнопкой «Мой профиль»).</div>
            <div id="appRedeemStatus" style="font-size:13px;"></div>
          </form>
        ` : "";
        resEl.innerHTML = `
          <div class="sha-box" style="margin:0;flex-direction:column;align-items:flex-start;gap:10px;">
            <div style="display:flex;align-items:center;gap:8px;flex-wrap:wrap;">
              ${badgePills}
              <span class="badge-pill">${escapeHtml(title)}</span>
              <span class="badge-pill" id="appCodeRemainingPill">${limitLabel}</span>
              ${expiresLabel ? `<span class="badge-pill">До ${escapeHtml(expiresLabel)}</span>` : ""}
              ${targetApp !== "hertok" ? `<span class="badge-pill">${allowChats ? "Профиль / Группа / Канал" : "Только профиль"}</span>` : ""}
            </div>
            <div class="info-text" style="margin:0;">${escapeHtml(about)}</div>
            ${directRedeemHtml}
            <div style="display:flex;flex-wrap:wrap;gap:8px;margin-top:4px;">
              ${left > 0 ? `<a class="m3-btn m3-btn-tonal" href="${escapeHtml(deepUrl)}">Открыть в ${targetMeta.name}</a>` : ""}
              <button type="button" class="m3-btn m3-btn-outlined" id="appCopyCodeBtn">Скопировать код (${escapeHtml(c)})</button>
            </div>
            <div class="info-text" style="margin:0;font-size:12px;">В приложении: <strong>${escapeHtml(targetMeta.hint)}</strong></div>
          </div>
        `;
        document.getElementById("appCopyCodeBtn")?.addEventListener("click", async () => {
          await copyText(c);
          showSnackbar("Код скопирован: " + c);
        });
        const directForm = document.getElementById("appRedeemDirectForm");
        if (directForm) {
          directForm.addEventListener("submit", async (ev) => {
            ev.preventDefault();
            const peerEl = document.getElementById("appPeerIdInput");
            const btnEl = document.getElementById("appRedeemDirectBtn");
            const stEl = document.getElementById("appRedeemStatus");
            const rawPeer = String(peerEl ? peerEl.value : "").trim().replace(/\s+/g, "");
            const peerNum = Number(rawPeer);
            if (!rawPeer || !/^-?\d+$/.test(rawPeer) || !Number.isSafeInteger(peerNum) || peerNum === 0) {
              if (stEl) stEl.innerHTML = `<span style="color:var(--md-error,#b3261e);font-weight:600;">Введите корректный числовой MAX ID (например 663097158).</span>`;
              return;
            }
            if (!allowChats && peerNum < 0) {
              if (stEl) stEl.innerHTML = `<span style="color:var(--md-error,#b3261e);font-weight:600;">Этот код можно активировать только на личный профиль.</span>`;
              return;
            }
            if (btnEl) { btnEl.disabled = true; btnEl.textContent = "Активируем…"; }
            if (stEl) stEl.innerHTML = `<span class="info-text">Связываемся с сервером активации…</span>`;
            const endpoints = /\.pages\.dev$/i.test(window.location.hostname || "")
              ? ["/api/redeem", "https://api.herstore.fun/api/redeem"]
              : ["https://api.herstore.fun/api/redeem", "https://herstore.pages.dev/api/redeem"];
            let payload = null;
            for (const ep of endpoints) {
              try {
                const resp = await fetchWithTimeout(ep, {
                  method: "POST",
                  headers: { "Content-Type": "application/json" },
                  body: JSON.stringify({ code: c, peerId: peerNum, kind: peerNum < 0 ? "chat" : "user" }),
                });
                const data = await resp.json().catch(() => null);
                if (data && typeof data.ok === "boolean") {
                  payload = data;
                  break;
                }
              } catch (_) {}
            }
            if (btnEl) { btnEl.disabled = false; btnEl.textContent = "Активировать на сайте"; }
            if (!payload) {
              if (stEl) stEl.innerHTML = `<span style="color:var(--md-error,#b3261e);font-weight:600;">Не удалось связаться с сервером активации. Попробуйте ещё раз.</span>`;
              return;
            }
            if (payload.ok) {
              const label = escapeHtml(payload.title_ru || title);
              const note = payload.already
                ? `Значок «${label}» уже был активирован для ID ${peerNum}.`
                : `Значок «${label}» активирован для ID ${peerNum}! Откройте HerMax → Значки → «Обновить профили» (или перезапустите приложение).`;
              if (stEl) stEl.innerHTML = `<span style="color:#2e7d32;font-weight:600;">${note}</span>`;
              showSnackbar(payload.already ? "Код уже активирован" : "Значок активирован!");
              if (!payload.already) {
                const pill = document.getElementById("appCodeRemainingPill");
                const nextLeft = Math.max(0, left - 1);
                if (pill) {
                  pill.textContent = isUnlimited
                    ? `Безлимит (активировали: ${used + 1})`
                    : (nextLeft > 0 ? `Осталось ${nextLeft} из ${max}` : `Исчерпан (${max}/${max})`);
                }
              }
            } else {
              const errMsg = escapeHtml(payload.error || payload.message || "Не удалось активировать код.");
              if (stEl) stEl.innerHTML = `<span style="color:var(--md-error,#b3261e);font-weight:600;">${errMsg}</span>`;
            }
          });
        }
      } catch (_) {
        resEl.innerHTML = `<div class="sha-box" style="margin:0;"><div class="info-text" style="margin:0;">Ошибка сети при проверке кода.</div></div>`;
      }
    }

    if (formEl) {
      formEl.addEventListener("submit", (e) => {
        e.preventDefault();
        const val = (inputEl ? inputEl.value : "").trim().toUpperCase().replace(/[^A-Z0-9_-]/g, "");
        if (val) window.location.hash = `#${appId}-code=${val}`;
        else inspectCode("");
      });
    }
    inspectCode(cleanCode);
  }

  function renderLegal(type) {
    if (!accountView) return;
    catalogView.classList.add("hidden");
    detailView.classList.add("hidden");
    if (settingsView) settingsView.classList.add("hidden");
    accountView.classList.remove("hidden");
    const isPrivacy = type === "privacy";
    accountView.innerHTML = `
      <div class="settings-page">
        <div class="settings-head">
          <a class="m3-btn m3-btn-tonal" href="#/">← В каталог</a>
          <h1>${isPrivacy ? "Конфиденциальность" : "Пользовательское соглашение"}</h1>
        </div>
        <div class="surface-card">
          ${isPrivacy ? `
            <p class="info-text" style="margin-top:0;"><strong>Какие данные хранит HerStore:</strong></p>
            <ul class="plain-list">
              <li>При входе через Google или Telegram сохраняются ваш <code>@юз</code>, отображаемое имя, выбранная фотография и идентификатор для привязки профиля, отзывов и личных сообщений.</li>
              <li>Личные сообщения, время отправки, отметки о прочтении и блокировки хранятся в Firebase. Доступ к переписке через сайт разрешён только её участникам; сквозное шифрование не используется. Блокировка запрещает новые сообщения в обе стороны, но не удаляет историю.</li>
              <li>Для подтверждённого входа через Telegram используется защищённый <code>HttpOnly</code>-cookie сроком до 7 дней. При выходе из аккаунта этот cookie удаляется.</li>
              <li>Фотографии в ЛС хранятся отдельно от текста и выдаются только участникам диалога. Статус «печатает» автоматически исчезает через несколько секунд. Настройки входящих сообщений и подписки на обновления сохраняются в профиле.</li>
              <li>При входе мобильного приложения используется одноразовый код с проверкой PKCE. Сеансы приложения можно отключить в аккаунте; токены не передаются в ссылках возврата.</li>
              <li>Настройки оформления (тема, акцент, компактный режим) и счётчик поглаживаний котиков хранятся локально в вашем браузере (<code>localStorage</code>).</li>
              <li>Мы не продаём данные и не используем рекламные трекеры.</li>
            </ul>
          ` : `
            <p class="info-text" style="margin-top:0;"><strong>Условия использования HerStore и сборок @dlzher:</strong></p>
            <ul class="plain-list">
              <li>Исходный код фирменных модулей <strong>HerMax</strong>, <strong>HerGram</strong>, <strong>HerTok</strong>, <strong>HerTube</strong> и <strong>HerLauncher</strong> открыт для просмотра и аудита безопасности в репозиториях <a href="https://github.com/10dlz" target="_blank" rel="noopener noreferrer">github.com/10dlz</a> (All Rights Reserved — View &amp; Audit Only).</li>
              <li><strong>Официальные сборки с галочкой @dlzher</strong> публикуются непосредственно разработчиком. <strong>Неофициальные моды</strong> добавляются сторонними авторами: проверенные отмечаются без вирусов, а непроверенные скрыты по умолчанию и могут содержать вредоносный код — установка таких APK выполняется пользователем на свой риск.</li>
              <li>При использовании или публикации сборок на основе открытого кода сохраняйте ссылку на первоисточник <code>@dlzher</code> и оригинальный репозиторий.</li>
              <li><strong>Перед первой установкой HerMax</strong> пользователь обязан заранее включить «Пароль для входа» в оригинальном MAX (Настройки → Безопасность → Пароль для входа) до его удаления. Мы не несём ответственности за потерю доступа или блокировку аккаунтов со стороны серверов MAX при несоблюдении инструкции.</li>
              <li>Отзывы должны быть корректными; спам и автоматическая накрутка блокируются.</li>
            </ul>
          `}
        </div>
      </div>
    `;
  }

  let lastRoutedHash = null;
  let routeChanged = true;
  let catalogScrollY = 0;

  function scrollTopOnRoute() {
    if (routeChanged) window.scrollTo({ top: 0, behavior: "instant" });
  }

  function handleRoute() {
    let hash = window.location.hash || "";
    const isFirstRoute = lastRoutedHash === null;
    if (!hash && isFirstRoute) {
      const pathMatch = window.location.pathname.match(/^\/(hermax|hergram|hertok|hertube|herlauncher)\/?$/i);
      const codeParam = new URLSearchParams(window.location.search).get("code");
      if (pathMatch) {
        const appId = pathMatch[1].toLowerCase();
        hash = codeParam
          ? `#${appId}-code=${encodeURIComponent(codeParam)}`
          : `#app=${appId}`;
        try {
          window.history.replaceState(null, "", "/" + hash);
        } catch (_) {}
      } else if (codeParam) {
        hash = `#redeem=${encodeURIComponent(codeParam)}`;
        try {
          window.history.replaceState(null, "", "/" + hash);
        } catch (_) {}
      }
    }
    if(window.HSMessages) window.HSMessages.stop();
    profileRequest += 1;
    routeChanged = hash !== lastRoutedHash;
    if (routeChanged && !isFirstRoute && !catalogView.classList.contains("hidden")) {
      catalogScrollY = window.scrollY || 0;
    }
    lastRoutedHash = hash;
    const loginMatch=hash.match(/^#app-login=([A-Za-z0-9_-]{32})$/);
    if(loginMatch&&window.HSAccount){catalogView.classList.add('hidden');detailView.classList.add('hidden');settingsView?.classList.add('hidden');accountView.classList.remove('hidden');window.HSAccount.mountLogin(accountView,loginMatch[1]);scrollTopOnRoute();return;}
    const chatMatch=hash.match(/^#chat=([a-z0-9_]{3,64})$/i);
    if(hash==="#messages" || chatMatch) {
      catalogView.classList.add("hidden");
      detailView.classList.add("hidden");
      if(settingsView) settingsView.classList.add("hidden");
      if(accountView) {
        accountView.classList.remove("hidden");
        window.HSMessages.mount(accountView,chatMatch?chatMatch[1].toLowerCase():null);
      }
      scrollTopOnRoute();
      return;
    }
    if (accountView) accountView.classList.toggle("is-static", !routeChanged);
    if (hash === "#download") {
      if (accountView) {
        catalogView.classList.add("hidden");
        detailView.classList.add("hidden");
        if (settingsView) settingsView.classList.add("hidden");
        accountView.classList.remove("hidden");
        accountView.innerHTML = `
          <div class="settings-page">
            <div class="settings-head">
              <a class="m3-btn m3-btn-tonal" href="#/">← В каталог</a>
              <h1>Скачать HerStore</h1>
            </div>
            <div class="surface-card app-promo-banner" style="margin-bottom:16px;">
              <div class="app-promo-left">
                <span class="app-promo-icon hs-icon" data-icon="herstore" role="img" aria-label="HerStore" style="width:56px;height:56px;"></span>
                <div>
                  <h2 style="margin:0 0 4px;font-size:20px;">HerStore</h2>
                  <div class="app-promo-sub">Для Android 7+ и iPhone (iOS 15+)</div>
                </div>
              </div>
              <div class="app-promo-actions">
                <a class="m3-btn m3-btn-filled" href="download/HerStore.apk" download>Android · 2.1.1 · APK</a>
                <a class="m3-btn m3-btn-outlined" href="https://github.com/10dlz/HerStore/releases/download/v2.1.1/HerStore.ipa">iPhone · 2.1.1 · IPA</a>
              </div>
            </div>
            <div class="surface-card" style="margin-bottom:12px;">
              <h3 style="margin-top:0;">Как поставить на Android</h3>
              <ol class="plain-list">
                <li>Скачайте <code>HerStore.apk</code> (v2.1.1) и откройте файл.</li>
                <li>Если система спросит, разрешите установку из этого источника.</li>
                <li>Каталог, коды значков, отзывы и темы Material You работают сразу после запуска.</li>
                <li>Для личных сообщений и отзывов нажмите «Войти» — браузер безопасно вернёт вас в приложение.</li>
              </ol>
            </div>
            <div class="surface-card">
              <h3 style="margin-top:0;">Как поставить на iPhone</h3>
              <ol class="plain-list">
                <li>Скачайте <code>HerStore.ipa</code> (v2.1.1).</li>
                <li>Подпишите и установите IPA через AltStore или SideStore с вашей учётной записью Apple. Сборка не распространяется через App Store и требует собственной подписи.</li>
                <li>Откройте приложение: каталог, темы и проверка кодов работают сразу, а для сообщений и профиля войдите через браузер.</li>
                <li>Если приложение устанавливать не хотите, можно <a href="#ios-install" style="color:var(--md-primary);">добавить сайт на экран «Домой»</a>. Это ярлык сайта, не нативная IPA.</li>
              </ol>
            </div>
          </div>
        `;
      }
      scrollTopOnRoute();
      return;
    }
    if (hash === "#ios-install") {
      if (accountView) {
        catalogView.classList.add("hidden");
        detailView.classList.add("hidden");
        if (settingsView) settingsView.classList.add("hidden");
        accountView.classList.remove("hidden");
        accountView.innerHTML = `
          <div class="settings-page">
            <div class="settings-head">
              <a class="m3-btn m3-btn-tonal" href="#/">← В каталог</a>
              <h1>HerStore для iPhone</h1>
            </div>
            <div class="surface-card">
              <div style="display:flex;align-items:center;gap:12px;margin-bottom:14px;">
                <span class="hs-icon" data-icon="herstore" role="img" aria-label="HerStore" style="width:52px;height:52px;border-radius:15px;"></span>
                <div>
                  <h2 style="margin:0;font-size:18px;">Ярлык сайта на iOS (Safari)</h2>
                  <div class="info-text" style="margin:2px 0 0;">Открывает сайт с экрана «Домой». Нативная версия доступна отдельно в <a href="#download">IPA</a>.</div>
                </div>
              </div>
              <ol class="plain-list">
                <li>Откройте <strong>herstore.fun</strong> в браузере <strong>Safari</strong> на iPhone или iPad.</li>
                <li>Нажмите кнопку <strong>«Поделиться»</strong> (квадрат со стрелкой вверх внизу экрана).</li>
                <li>Пролистайте вниз и выберите <strong>«На экран «Домой»»</strong> (Add to Home Screen).</li>
                <li>Нажмите <strong>«Добавить»</strong> — иконка HerStore появится на рабочем столе!</li>
              </ol>
            </div>
          </div>
        `;
      }
      scrollTopOnRoute();
      return;
    }
    if (hash === "#privacy" || hash === "#terms") {
      renderLegal(hash.slice(1));
      scrollTopOnRoute();
      return;
    }
    if (hash === "#kitties") {
      renderKittyVault();
      scrollTopOnRoute();
      return;
    }
    const appBadgePage = hash.match(/^#(hermax|hergram|hertok)-badges$/i);
    if (appBadgePage) {
      renderAppBadgePage(appBadgePage[1].toLowerCase(), "");
      scrollTopOnRoute();
      return;
    }
    const appCodeMatch = hash.match(/^#(hermax|hergram|hertok)-code=([A-Za-z0-9_-]{4,64})$/i);
    if (appCodeMatch) {
      renderAppBadgePage(appCodeMatch[1].toLowerCase(), appCodeMatch[2]);
      scrollTopOnRoute();
      return;
    }
    const redeemMatch = hash.match(/^#redeem=([A-Za-z0-9_-]{4,64})$/i);
    if (redeemMatch) {
      renderAppBadgePage("", redeemMatch[1]);
      scrollTopOnRoute();
      return;
    }
    if (hash === "#settings") {
      if (accountView) accountView.classList.add("hidden");
      renderSettings();
      scrollTopOnRoute();
      return;
    }
    if (hash === "#account") {
      renderAccount();
      scrollTopOnRoute();
      return;
    }
    const uMatch = hash.match(/^#u=([a-z0-9_]+)$/i);
    if (uMatch) {
      renderProfile(uMatch[1]);
      scrollTopOnRoute();
      return;
    }
    const match = hash.match(/^#app=([a-z0-9_-]{2,64})$/i);
    if (match) {
      const appId = match[1].toLowerCase();
      if (detailView.getAttribute("data-rendered") !== appId) currentDetailTab = "overview";
      if (settingsView) settingsView.classList.add("hidden");
      if (accountView) accountView.classList.add("hidden");
      renderDetail(appId);
      scrollTopOnRoute();
    } else {
      showCatalog();
      if (routeChanged && !isFirstRoute) window.scrollTo({ top: catalogScrollY, behavior: "instant" });
    }
  }

  function openLightbox(src, title) {
    if (!lightboxDialog || !lightboxImg) return;
    lightboxImg.src = src || "";
    lightboxImg.alt = title || "";
    if (lightboxCaption) lightboxCaption.textContent = title || "";
    if (typeof lightboxDialog.showModal === "function") {
      lightboxDialog.showModal();
      document.documentElement.classList.add("lightbox-open");
    }
  }

  function initControls() {
    const applyLayout=layout=>{
      const next=layout==='list'?'list':'grid';
      appsGrid.dataset.layout=next;
      document.querySelectorAll('[data-catalog-layout]').forEach(button=>button.setAttribute('aria-pressed',String(button.dataset.catalogLayout===next)));
    };
    try{applyLayout(localStorage.getItem('herstore_catalog_layout'));}catch(_){applyLayout('grid');}
    document.querySelectorAll('[data-catalog-layout]').forEach(button=>button.addEventListener('click',()=>{
      applyLayout(button.dataset.catalogLayout);
      try{localStorage.setItem('herstore_catalog_layout',appsGrid.dataset.layout);}catch(_){}
    }));
    document.querySelectorAll("[data-filter]").forEach((btn) => {
      btn.addEventListener("click", () => {
        currentFilter = btn.getAttribute("data-filter") || "all";
        document.querySelectorAll("[data-filter]").forEach((b) => b.classList.remove("active"));
        btn.classList.add("active");
        renderCatalog();
      });
    });

    const addModBtn = document.getElementById("openSubmitModBtn");
    if (addModBtn) {
      addModBtn.addEventListener("click", () => openModFormDialog());
    }

    if (searchInput) {
      const clearSearch = document.getElementById("clearSearchBtn");
      if (clearSearch) clearSearch.addEventListener("click", () => {
        searchInput.value = "";
        searchInput.dispatchEvent(new Event("input", { bubbles: true }));
        searchInput.focus();
      });
      searchInput.addEventListener("input", () => {
        currentQuery = searchInput.value.trim().toLowerCase();
        if (clearSearch) clearSearch.hidden = !currentQuery;
        if (!catalogView.classList.contains("hidden")) {
          renderCatalog();
        } else if (currentQuery) {
          window.location.hash = "#/";
        }
      });
    }

    if (resetSearchBtn) {
      resetSearchBtn.addEventListener("click", () => {
        currentFilter = "all";
        currentQuery = "";
        if (searchInput) searchInput.value = "";
        document.querySelectorAll("[data-filter]").forEach((b) => {
          b.classList.toggle("active", b.getAttribute("data-filter") === "all");
        });
        renderCatalog();
      });
    }

    if (lightboxClose && lightboxDialog) {
      lightboxDialog.addEventListener("close", () => html.classList.remove("lightbox-open"));
      lightboxClose.addEventListener("click", () => lightboxDialog.close());
      lightboxDialog.addEventListener("click", (ev) => {
        if (ev.target === lightboxDialog) lightboxDialog.close();
      });
    }

    window.addEventListener("hashchange", () => {
      if (lightboxDialog && lightboxDialog.open) lightboxDialog.close();
      if (window.HSUI) window.HSUI.transition(handleRoute);
      else handleRoute();
    });
  }

  function refreshAppData(appId) {
    renderCatalog();
    if (window.location.hash.toLowerCase() !== `#app=${appId}`) return;
    // A background release check must not replace a review being written.
    if (currentDetailTab === "reviews" || (lightboxDialog && lightboxDialog.open)) return;
    renderDetail(appId);
  }

  async function syncHerMaxManifest() {
    const endpoints = [
      "/hermax/version.json",
      "https://hermax-app.web.app/version.json"
    ];

    for (const url of endpoints) {
      try {
        const res = await fetchWithTimeout(url, { cache: "no-store" });
        if (!res.ok) continue;
        const data = await res.json();
        if (!data || !data.modVersionName) continue;

        const hm = APPS.hermax;
        hm.version = data.modVersionName;
        if (data.baseVersion) {
          hm.baseVersion = data.baseVersion;
          hm.base = `MAX ${data.baseVersion}`;
        }
        if (data.sizeMb) hm.sizeMb = data.sizeMb;
        if (data.apkUrl && /^https?:\/\//i.test(data.apkUrl)) hm.apkUrl = mirrorizeUrl(data.apkUrl);
        if (data.mirrorUrl && /^https?:\/\//i.test(data.mirrorUrl)) hm.mirrorUrl = data.mirrorUrl;
        if (Array.isArray(data.variants)) {
          const splitVars = data.variants.filter((v) => v && v.id !== "universal" && /^https?:\/\//i.test(v.apkUrl || ""));
          if (splitVars.length) {
            const pcVars = Array.isArray(hm.variants) ? hm.variants.filter((v) => v && /\.exe(\?|$)/i.test(v.apkUrl || "")) : [];
            hm.variants = [
              ...splitVars.map((v) => ({ label: `${v.label}${v.sizeMb ? " · " + v.sizeMb : ""}`, apkUrl: mirrorizeUrl(v.apkUrl) })),
              ...pcVars
            ];
          }
        }
        if (data.sha256) hm.sha256 = data.sha256;
        if (data.publishedAt) hm.publishedAt = data.publishedAt;
        if (data.telegramUrl) hm.telegramUrl = data.telegramUrl;

        hm.statusLabel = `v${hm.version} · Скачать`;
        hm.tags = [hm.base, hm.sizeMb, hm.packageName];

        if (Array.isArray(data.changelog) && data.changelog.length > 0) {
          hm.changelog[0] = {
            tag: `v${hm.version}`,
            date: hm.publishedAt,
            items: data.changelog
          };
        }

        refreshAppData("hermax");
        return;
      } catch (_) {}
    }
  }

  async function syncHerGramManifest() {
    let data = null;
    try {
      const badgeApiBase = /\.pages\.dev$/i.test(window.location.hostname || "") ? "" : "https://api.herstore.fun";
      const pRes = await fetchWithTimeout(`${badgeApiBase}/api/hergram-badges?action=version`, { cache: "no-store" });
      if (pRes.ok) {
        const wrap = await pRes.json();
        if (wrap && wrap.ok && wrap.version) data = wrap.version;
      }
    } catch (_) {}

    const hg = APPS.hergram;
    if (data && typeof data === "object") {
      if (data.version) hg.version = String(data.version);
      if (data.about_ru) hg.shortDesc = String(data.about_ru);
      if (data.sizeMb) hg.sizeMb = String(data.sizeMb);
      if (data.sha256) hg.sha256 = String(data.sha256);
      if (data.publishedAt) hg.publishedAt = String(data.publishedAt);
      if (data.telegramUrl) hg.telegramUrl = String(data.telegramUrl);
      if (data.telegramLabel) hg.telegramLabel = String(data.telegramLabel);
      const liveApk = data.apkUniversal || data.apk || data.url || data.apkUrl || "";
      if (liveApk || hg.apkUrl) {
        if (typeof liveApk === "string" && /^https?:\/\//i.test(liveApk)) hg.apkUrl = mirrorizeUrl(liveApk);
        const vList = [];
        if (data.apkArm64 && /^https?:\/\//i.test(data.apkArm64)) {
          vList.push({ label: `64-bit (arm64-v8a)${data.sizeArm64Mb ? " · " + data.sizeArm64Mb : ""}`, apkUrl: mirrorizeUrl(data.apkArm64) });
        }
        if (data.apkArm32 && /^https?:\/\//i.test(data.apkArm32)) {
          vList.push({ label: `32-bit (armeabi-v7a)${data.sizeArm32Mb ? " · " + data.sizeArm32Mb : ""}`, apkUrl: mirrorizeUrl(data.apkArm32) });
        }
        if (vList.length) hg.variants = vList;
        if (data.mirrorUrl && /^https?:\/\//i.test(data.mirrorUrl)) hg.mirrorUrl = data.mirrorUrl;
        hg.statusType = "available";
        hg.statusLabel = `v${hg.version} · Скачать`;
        hg.uploadNotice = "";
      } else {
        hg.statusLabel = `v${hg.version} · Собран`;
      }
      hg.tags = [hg.base, hg.sizeMb, hg.packageName];
      if (Array.isArray(data.changelog) && data.changelog.length > 0) {
        hg.changelog[0] = {
          tag: `v${hg.version}`,
          date: hg.publishedAt || "",
          items: data.changelog
        };
      }
      refreshAppData("hergram");
      return;
    }

    try {
      const ghRes = await fetchWithTimeout("https://api.github.com/repos/10dlz/HerGram/releases/latest", { cache: "no-store" });
      if (!ghRes.ok) return;
      const rel = await ghRes.json();
      const tag = String(rel.tag_name || "").replace(/^v/i, "");
      if (!tag) return;
      hg.version = tag;
      const apks = (rel.assets || []).filter((a) => String(a.name || "").toLowerCase().endsWith(".apk"));
      const apkAsset = apks.find((a) => a.name.toLowerCase().includes("universal")) || apks[0];
      if (apkAsset) {
        hg.apkUrl = apkAsset.browser_download_url || hg.apkUrl;
        if (apkAsset.size) hg.sizeMb = `${(apkAsset.size / (1024 * 1024)).toFixed(1)} МБ`;
        if (typeof apkAsset.digest === "string" && apkAsset.digest.startsWith("sha256:")) {
          hg.sha256 = apkAsset.digest.split(":", 2)[1];
        }
      }
      if (rel.published_at) hg.publishedAt = String(rel.published_at).slice(0, 10);
      hg.statusType = "available";
      hg.statusLabel = `v${hg.version} · Скачать`;
      hg.tags = [hg.base, hg.sizeMb, hg.packageName];
      refreshAppData("hergram");
    } catch (_) {}
  }

  async function syncHerTokManifest() {
    try {
      const res = await fetchWithTimeout("/hertok/version.json", { cache: "no-store" });
      if (!res.ok) return;
      const data = await res.json();
      if (!data || !data.version) return;

      const ht = APPS.hertok;
      ht.version = data.version;
      if (data.baseVersion) {
        ht.baseVersion = data.baseVersion;
        ht.base = `TikTok ${data.baseVersion}`;
      }
      if (data.sizeMb) ht.sizeMb = data.sizeMb;
      if (data.publishedAt) ht.publishedAt = data.publishedAt;
      if (data.sha256) ht.sha256 = data.sha256;
      const liveApk = data.apkUrl || data.url || "";
      if (typeof liveApk === "string" && /^https?:\/\//i.test(liveApk)) ht.apkUrl = mirrorizeUrl(liveApk);
      if (typeof data.repoUrl === "string" && /^https?:\/\//i.test(data.repoUrl)) ht.repoUrl = data.repoUrl;
      ht.statusType = "available";
      ht.statusLabel = `v${ht.version} · Скачать`;
      ht.tags = [ht.base, ht.sizeMb, ht.packageName];
      refreshAppData("hertok");
    } catch (_) {}
  }

  async function syncHerLauncherManifest() {
    try {
      const res = await fetchWithTimeout("/herlauncher/version.json", { cache: "no-store" });
      if (!res.ok) return;
      const data = await res.json();
      if (!data || !data.version) return;

      const hl = APPS.herlauncher;
      hl.version = data.version;
      if (data.sizeMb) hl.sizeMb = data.sizeMb;
      if (data.publishedAt) hl.publishedAt = data.publishedAt;
      if (data.sha256) hl.sha256 = data.sha256;
      const liveApk = data.apkUrl || data.url || "";
      if (typeof liveApk === "string" && /^https?:\/\//i.test(liveApk)) hl.apkUrl = mirrorizeUrl(liveApk);
      if (typeof data.repoUrl === "string" && /^https?:\/\//i.test(data.repoUrl)) hl.repoUrl = data.repoUrl;
      hl.statusType = "available";
      hl.statusLabel = `v${hl.version} · Скачать`;
      hl.tags = [hl.baseVersion, hl.sizeMb, hl.packageName];
      refreshAppData("herlauncher");
    } catch (_) {}
  }

  async function syncHerTubeManifest() {
    try {
      const res = await fetchWithTimeout("/hertube/version.json", { cache: "no-store" });
      if (!res.ok) return;
      const data = await res.json();
      if (!data || !data.version) return;

      const ht = APPS.hertube;
      ht.version = data.version;
      if (data.sizeMb) ht.sizeMb = data.sizeMb;
      if (data.publishedAt) ht.publishedAt = data.publishedAt;
      if (data.sha256) ht.sha256 = data.sha256;
      const liveApk = data.apkUrl || data.url || "";
      if (typeof liveApk === "string" && /^https?:\/\//i.test(liveApk)) ht.apkUrl = mirrorizeUrl(liveApk);
      if (typeof data.repoUrl === "string" && /^https?:\/\//i.test(data.repoUrl)) ht.repoUrl = data.repoUrl;
      ht.statusType = "available";
      ht.statusLabel = `v${ht.version} · Скачать`;
      ht.tags = ["YouTube Натив", "Без VPN", ht.sizeMb, ht.packageName];
      refreshAppData("hertube");
    } catch (_) {}
  }

  function initKittyEasterEggs() {
    const peek = document.createElement("button");
    peek.className = "kitty-peek";
    peek.type = "button";
    peek.title = "Мяу? Нажми!";
    peek.setAttribute("aria-label", "Секретный котик HerStore");
    peek.innerHTML = `<img src="assets/cats/kitty_h_lavender.webp" alt="Котик HerStore" />`;
    peek.addEventListener("click", (ev) => {
      playPurr();
      spawnPaws(ev.clientX, ev.clientY);
      window.location.hash = "#kitties";
    });
    document.body.appendChild(peek);

    const brand = document.getElementById("brandHomeLink");
    let taps = 0;
    let tapTimer = null;
    if (brand) {
      brand.addEventListener("click", (ev) => {
        taps += 1;
        clearTimeout(tapTimer);
        tapTimer = setTimeout(() => { taps = 0; }, 1400);
        if (taps >= 5) {
          ev.preventDefault();
          taps = 0;
          playPurr();
          spawnPaws(ev.clientX, ev.clientY);
          window.location.hash = "#kitties";
        }
      });
    }

    if (searchInput) {
      searchInput.addEventListener("input", () => {
        const v = searchInput.value.trim().toLowerCase();
        if (v === "мяу" || v === "meow" || v === "kitty" || v === "кот") {
          playPurr();
          window.location.hash = "#kitties";
        }
      });
    }
  }

  async function storeApiRequest(body, query = "") {
    if (window.HSMessages && typeof window.HSMessages.request === "function") {
      return window.HSMessages.request(body, query, undefined, "store");
    }
    await authReady;
    const token = fbUser ? await fbUser.getIdToken() : null;
    const headers = token ? { Authorization: "Bearer " + token } : {};
    if (body) headers["Content-Type"] = "application/json";
    const isPages = /\.pages\.dev$/i.test(window.location.hostname || "");
    const storeUrl = (isPages ? "" : "https://api.herstore.fun") + `/api/store${query}`;
    const res = await fetchWithTimeout(storeUrl, {
      method: body ? "POST" : "GET",
      headers,
      body: body ? JSON.stringify(body) : undefined,
      credentials: isPages ? "same-origin" : "include",
      cache: "no-store"
    });
    const data = await res.json();
    if (!res.ok || !data.ok) {
      const err = new Error(data.error || "Ошибка запроса");
      err.code = data.code;
      throw err;
    }
    return data;
  }

  function openUnverifiedConfirmDialog(onConfirm) {
    const dlg = document.getElementById("unverifiedConfirmDialog");
    const wrap = document.getElementById("unverifiedConfirmContainer");
    if (!dlg || !wrap) {
      if (window.confirm("Непроверенные моды от сторонних авторов могут содержать вирусы. Включить отображение на свой риск?")) onConfirm();
      return;
    }
    wrap.innerHTML = `
      <div class="hs-dialog-head">
        <h2 id="unverifiedConfirmTitle" style="display:flex;align-items:center;gap:8px;color:var(--md-error);">${svgIcon("alertTriangle", 22)}<span>Внимание: возможны вирусы</span></h2>
        <button type="button" class="icon-btn" id="unverifiedCloseBtn" aria-label="Закрыть"><svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><path d="M18 6 6 18M6 6l12 12"/></svg></button>
      </div>
      <div class="hs-dialog-body">
        <p class="info-text" style="margin:0;">Непроверенные моды загружаются сторонними авторами и <strong>не проходили проверку администрацией</strong>.</p>
        <p class="info-text" style="margin:0;">В таких APK могут присутствовать вирусы, трояны или модифицированный код. Перед установкой проверяйте файлы (например, через VirusTotal) и доверяйте только проверенным авторам.</p>
      </div>
      <div class="hs-dialog-foot">
        <button type="button" class="m3-btn m3-btn-tonal" id="unverifiedCancelBtn">Оставить скрытыми</button>
        <button type="button" class="m3-btn m3-btn-danger" id="unverifiedConfirmBtn">Показать на свой риск</button>
      </div>
    `;
    const close = () => { if (dlg.open) dlg.close(); };
    wrap.querySelector("#unverifiedCloseBtn")?.addEventListener("click", close);
    wrap.querySelector("#unverifiedCancelBtn")?.addEventListener("click", close);
    wrap.querySelector("#unverifiedConfirmBtn")?.addEventListener("click", () => {
      close();
      onConfirm();
    });
    if (!dlg.dataset.boundClose) {
      dlg.dataset.boundClose = "1";
      dlg.addEventListener("click", (ev) => { if (ev.target === dlg) dlg.close(); });
    }
    dlg.showModal();
  }

  function openModFormDialog(existingMod = null) {
    const dlg = document.getElementById("modFormDialog");
    const wrap = document.getElementById("modFormContainer");
    if (!dlg || !wrap) return;
    const user = getUser();
    const isEdit = Boolean(existingMod && existingMod.id);
    const isAdminUser = Boolean(user && user.handle === "dlz10");

    if (!user || (!fbUser && !user.tgId)) {
      wrap.innerHTML = `
        <div class="hs-dialog-head">
          <h2 id="modFormTitle">Добавить свой мод</h2>
          <button type="button" class="icon-btn" id="modDlgCloseBtn" aria-label="Закрыть"><svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><path d="M18 6 6 18M6 6l12 12"/></svg></button>
        </div>
        <div class="hs-dialog-body">
          <div class="trust-callout is-unverified" style="margin-top:0;">
            <div class="trust-callout-head">${svgIcon("alertTriangle", 18)}<span>Требуется профиль HerStore</span></div>
            <div class="trust-callout-text">Чтобы опубликовать сторонний мод от своего @юзернейма, сначала войдите через Google или Telegram в разделе «Аккаунт». Все сторонние моды изначально помечаются как непроверенные и могут содержать предупреждение о безопасности для пользователей.</div>
          </div>
        </div>
        <div class="hs-dialog-foot">
          <button type="button" class="m3-btn m3-btn-tonal" id="modDlgCancelBtn">Закрыть</button>
          <a class="m3-btn m3-btn-filled" href="#account" id="modDlgLoginLink">Войти в аккаунт</a>
        </div>
      `;
      wrap.querySelector("#modDlgCloseBtn")?.addEventListener("click", () => dlg.close());
      wrap.querySelector("#modDlgCancelBtn")?.addEventListener("click", () => dlg.close());
      wrap.querySelector("#modDlgLoginLink")?.addEventListener("click", () => dlg.close());
      if (!dlg.dataset.boundClose) {
        dlg.dataset.boundClose = "1";
        dlg.addEventListener("click", (ev) => { if (ev.target === dlg) dlg.close(); });
      }
      dlg.showModal();
      return;
    }

    const v = existingMod || {};
    const featuresVal = Array.isArray(v.features) && v.features.length
      ? v.features.map((f) => f.text).filter(Boolean).join("\n")
      : "";
    const changelogVal = Array.isArray(v.changelog) && v.changelog[0] && Array.isArray(v.changelog[0].items)
      ? v.changelog[0].items.join("\n")
      : "";

    wrap.innerHTML = `
      <div class="hs-dialog-head">
        <h2 id="modFormTitle">${isEdit ? `Редактировать «${escapeHtml(v.name)}»` : "Добавить сторонний мод"}</h2>
        <button type="button" class="icon-btn" id="modDlgCloseBtn" aria-label="Закрыть"><svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><path d="M18 6 6 18M6 6l12 12"/></svg></button>
      </div>
      <form id="modSubmitForm" style="display:flex;flex-direction:column;min-height:0;overflow:hidden;">
        <div class="hs-dialog-body">
          <div class="trust-callout is-unverified" style="margin-top:0;">
            <div class="trust-callout-head">${svgIcon("alertTriangle", 17)}<span>Моды от сторонних авторов проходят проверку</span></div>
            <div class="trust-callout-text">После публикации новый мод получает статус <strong>«Не проверен · риск вирусов»</strong> и скрыт по умолчанию, пока пользователь не включит показ непроверенных в Настройках или пока @dlz10 не проверит файл.</div>
          </div>

          <div class="hs-form-grid">
            <div class="hs-field">
              <label for="modNameInput">Название мода *</label>
              <input id="modNameInput" name="name" class="m3-input" required maxlength="48" value="${escapeHtml(v.name || "")}" placeholder="Напр. MaxPlus Mod" />
            </div>
            <div class="hs-field">
              <label for="modCatInput">Категория *</label>
              <select id="modCatInput" name="category" class="m3-input">
                <option value="messenger"${v.category === "messenger" ? " selected" : ""}>Мессенджер</option>
                <option value="media"${v.category === "media" ? " selected" : ""}>Медиа</option>
                <option value="system"${v.category === "system" ? " selected" : ""}>Утилита / Система</option>
                <option value="other"${!v.category || v.category === "other" ? " selected" : ""}>Другое</option>
              </select>
            </div>
            <div class="hs-field">
              <label for="modBaseInput">На базе приложения *</label>
              <input id="modBaseInput" name="base" class="m3-input" required maxlength="48" value="${escapeHtml(v.base || "")}" placeholder="MAX 26.34.1 / Telegram" />
            </div>
            <div class="hs-field">
              <label for="modVersionInput">Версия мода *</label>
              <input id="modVersionInput" name="version" class="m3-input" required maxlength="24" value="${escapeHtml(v.version || "")}" placeholder="1.0.0" />
            </div>
            <div class="hs-field">
              <label for="modPackageInput">Package ID (необязательно)</label>
              <input id="modPackageInput" name="packageName" class="m3-input" maxlength="80" value="${escapeHtml(v.packageName && v.packageName !== "сторонний.пакет" ? v.packageName : "")}" placeholder="com.example.mod" />
            </div>
            <div class="hs-field">
              <label for="modSizeInput">Размер и Android</label>
              <input id="modSizeInput" name="sizeMb" class="m3-input" maxlength="24" value="${escapeHtml(v.sizeMb || "")}" placeholder="45.2 МБ" />
            </div>
            <div class="hs-field is-full">
              <div class="hs-apk-helper">
                <div class="hs-apk-helper-copy">
                  <strong>Загрузка APK на сервер HerStore или автопроверка</strong>
                  <span>Выберите .apk — можно посчитать SHA-256 локально или сразу загрузить на сервер HerStore (до 500 МБ, 1 APK на IP, прямая ссылка без VPN).</span>
                </div>
                <div class="hs-apk-helper-actions">
                  <label class="m3-btn m3-btn-tonal hs-file-btn">
                    <input type="file" id="modLocalApkFile" accept=".apk,application/vnd.android.package-archive" hidden />
                    <span>Выбрать .apk</span>
                  </label>
                  <button type="button" class="m3-btn m3-btn-filled" id="modUploadApkBtn" disabled>Загрузить APK на сервер</button>
                  <a class="m3-btn m3-btn-outlined" href="https://www.virustotal.com/gui/home/upload" target="_blank" rel="noopener noreferrer">VirusTotal ↗</a>
                </div>
                <div id="modLocalApkStatus" class="hs-local-apk-status"></div>
              </div>
            </div>
            <div class="hs-field is-full">
              <label for="modApkInput">Прямая HTTPS-ссылка на APK * (лучше GitHub Releases)</label>
              <input id="modApkInput" name="apkUrl" type="url" class="m3-input" required maxlength="512" value="${escapeHtml(v.apkUrl || "")}" placeholder="https://github.com/user/repo/releases/download/v1.0/mod.apk" />
            </div>
            <div class="hs-field">
              <label for="modVtInput">Отчёт файла VirusTotal ${isAdminUser ? "(необязательно)" : "*"}</label>
              <input id="modVtInput" name="virusTotalUrl" type="url" class="m3-input" ${isAdminUser ? "" : "required"} maxlength="512" value="${escapeHtml(v.virusTotalUrl || "")}" placeholder="https://www.virustotal.com/gui/file/..." />
            </div>
            <div class="hs-field">
              <label for="modSourceInput">GitHub-репозиторий или Telegram-канал</label>
              <input id="modSourceInput" name="sourceUrl" type="url" class="m3-input" maxlength="512" value="${escapeHtml(v.sourceUrl || "")}" placeholder="https://github.com/user/repo или https://t.me/..." />
            </div>
            <div class="hs-field is-full">
              <label for="modShaInput">SHA-256 файла (64 hex — заполнится сам из .apk / GitHub / VirusTotal)</label>
              <input id="modShaInput" name="sha256" class="m3-input mono" maxlength="64" value="${escapeHtml(v.sha256 || "")}" placeholder="Контрольная сумма SHA-256 APK" />
            </div>
            <div class="hs-field is-full">
              <div id="modVerifyBox" class="hs-verify-box" aria-live="polite"></div>
            </div>
            <div class="hs-field is-full">
              <label for="modDescInput">Краткое описание * (10–320 символов)</label>
              <textarea id="modDescInput" name="shortDesc" class="m3-input" required minlength="10" maxlength="320" placeholder="Что изменено в моде и для кого он сделан">${escapeHtml(v.shortDesc || "")}</textarea>
            </div>
            <div class="hs-field is-full">
              <label for="modFeaturesInput">Особенности (по одной на строке, необязательно)</label>
              <textarea id="modFeaturesInput" name="featuresText" class="m3-input" style="min-height:74px;" placeholder="Убрана реклама&#10;Встроенный переводчик&#10;Кастомная тема">${escapeHtml(featuresVal)}</textarea>
            </div>
            <div class="hs-field is-full">
              <label for="modChangelogInput">Что нового в этой версии (необязательно)</label>
              <textarea id="modChangelogInput" name="changelogText" class="m3-input" style="min-height:68px;" placeholder="Первый релиз для сообщества">${escapeHtml(changelogVal)}</textarea>
            </div>
            ${isAdminUser ? `
              <div class="hs-field is-full">
                <label for="modTrustSelect">Статус доверия (@dlz10)</label>
                <select id="modTrustSelect" name="trust" class="m3-input">
                  <option value="unverified"${v.trust === "unverified" ? " selected" : ""}>Не проверен (скрыт по умолчанию)</option>
                  <option value="community_verified"${!isEdit || v.trust === "community_verified" ? " selected" : ""}>Неофициальный · Проверен без вирусов</option>
                  <option value="official"${v.trust === "official" ? " selected" : ""}>Официальный · С галочкой ✓</option>
                </select>
              </div>
            ` : ""}
          </div>

          ${!isEdit ? `
            <label class="hs-check-row">
              <input type="checkbox" id="modDisclaimerCheck" required />
              <span>Подтверждаю, что файл не содержит вирусов и принадлежит мне или имеет разрешение на публикацию. Я понимаю, что до проверки @dlz10 мод будет скрыт под фильтром непроверенных с предупреждением о рисках.</span>
            </label>
          ` : ""}
          <div id="modFormError" class="hs-form-error" role="alert"></div>
        </div>
        <div class="hs-dialog-foot">
          <span class="info-text" style="margin:0 auto 0 0;font-size:12px;">От имени <strong>@${escapeHtml(user.handle)}</strong></span>
          <button type="button" class="m3-btn m3-btn-tonal" id="modVerifyLinksBtn">${svgIcon("shieldCheck", 16)}<span>Проверить ссылки</span></button>
          <button type="button" class="m3-btn m3-btn-outlined" id="modDlgCancelBtn">Отмена</button>
          <button type="submit" class="m3-btn m3-btn-filled" id="modSubmitBtn">${isEdit ? "Сохранить" : "Опубликовать мод"}</button>
        </div>
      </form>
    `;

    const close = () => { if (dlg.open) dlg.close(); };
    wrap.querySelector("#modDlgCloseBtn")?.addEventListener("click", close);
    wrap.querySelector("#modDlgCancelBtn")?.addEventListener("click", close);
    if (!dlg.dataset.boundClose) {
      dlg.dataset.boundClose = "1";
      dlg.addEventListener("click", (ev) => { if (ev.target === dlg) dlg.close(); });
    }

    const form = wrap.querySelector("#modSubmitForm");
    const errBox = wrap.querySelector("#modFormError");
    const subBtn = wrap.querySelector("#modSubmitBtn");
    const verifyBtn = wrap.querySelector("#modVerifyLinksBtn");
    const verifyBox = wrap.querySelector("#modVerifyBox");
    const localApkInput = wrap.querySelector("#modLocalApkFile");
    const localApkStatus = wrap.querySelector("#modLocalApkStatus");
    const uploadApkBtn = wrap.querySelector("#modUploadApkBtn");
    let selectedLocalApk = null;

    function renderVerifyReport(report) {
      if (!verifyBox || !report || !report.checks) return;
      const rows = ["apk", "sha256", "virustotal", "source"]
        .map((k) => report.checks[k])
        .filter(Boolean)
        .map((c) => {
          const mark = c.status === "ok" ? "✓" : c.status === "warn" ? "!" : "✕";
          return `<div class="hs-verify-row is-${escapeHtml(c.status)}"><span class="hs-verify-mark">${mark}</span><div><strong>${escapeHtml(c.label)}:</strong> ${escapeHtml(c.detail)}</div></div>`;
        }).join("");
      verifyBox.innerHTML = rows;
    }

    localApkInput?.addEventListener("change", async () => {
      const file = localApkInput.files && localApkInput.files[0];
      if (!file || !localApkStatus) return;
      localApkStatus.className = "hs-local-apk-status";
      if (!file.name.toLowerCase().endsWith(".apk")) {
        localApkStatus.classList.add("is-fail");
        localApkStatus.textContent = "Выберите именно файл с расширением .apk.";
        return;
      }
      if (file.size < 50 * 1024) {
        localApkStatus.classList.add("is-fail");
        localApkStatus.textContent = "Файл слишком маленький (<50 КБ) — не похоже на рабочий APK.";
        return;
      }
      localApkStatus.textContent = "Читаю заголовок и считаю SHA-256...";
      try {
        const headBytes = new Uint8Array(await file.slice(0, 4).arrayBuffer());
        const isZip = headBytes.length >= 4 && headBytes[0] === 0x50 && headBytes[1] === 0x4b && headBytes[2] === 0x03 && headBytes[3] === 0x04;
        if (!isZip) {
          localApkStatus.classList.add("is-fail");
          localApkStatus.textContent = "Это не APK (нет ZIP/PK-сигнатуры). Возможно файл повреждён или переименован.";
          return;
        }
        const digestBuf = await crypto.subtle.digest("SHA-256", await file.arrayBuffer());
        const hex = Array.from(new Uint8Array(digestBuf)).map((b) => b.toString(16).padStart(2, "0")).join("");
        const shaEl = wrap.querySelector("#modShaInput");
        const sizeEl = wrap.querySelector("#modSizeInput");
        if (shaEl) shaEl.value = hex;
        if (sizeEl && !sizeEl.value.trim()) sizeEl.value = `${(file.size / (1024 * 1024)).toFixed(1)} МБ`;
        selectedLocalApk = file;
        if (uploadApkBtn) uploadApkBtn.disabled = file.size > 500 * 1024 * 1024;
        localApkStatus.classList.add("is-ok");
        localApkStatus.textContent = file.size > 500 * 1024 * 1024
          ? `✓ ${file.name} · ${(file.size / (1024 * 1024)).toFixed(1)} МБ · SHA-256 подставлен (файл > 500 МБ — используйте GitHub Releases)`
          : `✓ ${file.name} · ${(file.size / (1024 * 1024)).toFixed(1)} МБ · ZIP/PK · SHA-256 подставлен — можно загрузить на сервер`;
      } catch (_) {
        selectedLocalApk = null;
        if (uploadApkBtn) uploadApkBtn.disabled = true;
        localApkStatus.classList.add("is-fail");
        localApkStatus.textContent = "Не удалось прочитать файл в браузере.";
      }
    });

    uploadApkBtn?.addEventListener("click", async () => {
      if (!selectedLocalApk || !localApkStatus) return;
      if (selectedLocalApk.size > 500 * 1024 * 1024) {
        localApkStatus.className = "hs-local-apk-status is-fail";
        localApkStatus.textContent = "Файл превышает лимит 500 МБ.";
        return;
      }
      uploadApkBtn.disabled = true;
      localApkStatus.className = "hs-local-apk-status";
      localApkStatus.textContent = "Загружаю APK на сервер HerStore: 0%…";
      const fbToken = fbUser ? await fbUser.getIdToken().catch(() => null) : null;
      const xhr = new XMLHttpRequest();
      xhr.open("POST", "https://api.herstore.fun/api/upload", true);
      xhr.withCredentials = true;
      if (fbToken) xhr.setRequestHeader("Authorization", "Bearer " + fbToken);
      xhr.setRequestHeader("X-HerStore-Filename", selectedLocalApk.name);
      xhr.upload.onprogress = (ev) => {
        if (ev.lengthComputable) {
          const pct = Math.min(99, Math.round((ev.loaded / ev.total) * 100));
          localApkStatus.textContent = `Загружаю APK на сервер HerStore: ${pct}%…`;
        }
      };
      xhr.onerror = () => {
        uploadApkBtn.disabled = false;
        localApkStatus.className = "hs-local-apk-status is-fail";
        localApkStatus.textContent = "Ошибка сети при загрузке APK на сервер.";
      };
      xhr.onload = () => {
        uploadApkBtn.disabled = false;
        let data = null;
        try { data = JSON.parse(xhr.responseText || "{}"); } catch (_) {}
        if (xhr.status >= 200 && xhr.status < 300 && data && data.ok && data.url) {
          const apkEl = wrap.querySelector("#modApkInput");
          const shaEl = wrap.querySelector("#modShaInput");
          const sizeEl = wrap.querySelector("#modSizeInput");
          if (apkEl) apkEl.value = data.url;
          if (shaEl && data.sha256) shaEl.value = data.sha256;
          if (sizeEl && data.sizeMb) sizeEl.value = data.sizeMb;
          localApkStatus.className = "hs-local-apk-status is-ok";
          localApkStatus.textContent = `✓ Загружено на сервер (${data.sizeMb}) — прямая ссылка подставлена!`;
        } else {
          localApkStatus.className = "hs-local-apk-status is-fail";
          localApkStatus.textContent = (data && data.message) || `Ошибка загрузки (HTTP ${xhr.status}).`;
        }
      };
      xhr.send(selectedLocalApk);
    });

    verifyBtn?.addEventListener("click", async () => {
      if (!form || !verifyBox) return;
      if (errBox) errBox.textContent = "";
      const fd = new FormData(form);
      const apkUrl = String(fd.get("apkUrl") || "").trim();
      const virusTotalUrl = String(fd.get("virusTotalUrl") || "").trim();
      const sourceUrl = String(fd.get("sourceUrl") || "").trim();
      const sha256 = String(fd.get("sha256") || "").trim();
      if (!apkUrl) {
        if (errBox) errBox.textContent = "Сначала вставьте прямую ссылку на APK.";
        return;
      }
      verifyBtn.disabled = true;
      verifyBox.innerHTML = `<div class="hs-verify-row"><span class="hs-verify-mark">…</span><div>Проверяю APK, SHA-256, VirusTotal и GitHub…</div></div>`;
      try {
        const res = await storeApiRequest({ action: "verifyMod", apkUrl, virusTotalUrl, sourceUrl, sha256 });
        if (res && res.report) {
          renderVerifyReport(res.report);
          const det = res.report.detected || {};
          const shaEl = wrap.querySelector("#modShaInput");
          const sizeEl = wrap.querySelector("#modSizeInput");
          if (shaEl && !shaEl.value.trim() && det.sha256) shaEl.value = det.sha256;
          if (sizeEl && !sizeEl.value.trim() && det.sizeMb) sizeEl.value = det.sizeMb;
        }
      } catch (err) {
        verifyBox.innerHTML = "";
        if (errBox) errBox.textContent = (err && err.message) || "Не удалось проверить ссылки.";
      } finally {
        verifyBtn.disabled = false;
      }
    });

    form?.addEventListener("submit", async (ev) => {
      ev.preventDefault();
      if (errBox) errBox.textContent = "";
      const fd = new FormData(form);
      const payload = {
        action: isEdit ? "editMod" : "submitMod",
        ...(isEdit ? { modId: existingMod.id } : {}),
        name: String(fd.get("name") || "").trim(),
        category: String(fd.get("category") || "other"),
        base: String(fd.get("base") || "").trim(),
        version: String(fd.get("version") || "").trim(),
        packageName: String(fd.get("packageName") || "").trim(),
        sizeMb: String(fd.get("sizeMb") || "").trim(),
        apkUrl: String(fd.get("apkUrl") || "").trim(),
        virusTotalUrl: String(fd.get("virusTotalUrl") || "").trim(),
        sourceUrl: String(fd.get("sourceUrl") || "").trim(),
        sha256: String(fd.get("sha256") || "").trim(),
        shortDesc: String(fd.get("shortDesc") || "").trim(),
        featuresText: String(fd.get("featuresText") || ""),
        changelogText: String(fd.get("changelogText") || "")
      };
      if (!isEdit) {
        payload.disclaimerAccepted = Boolean(wrap.querySelector("#modDisclaimerCheck")?.checked);
      }
      if (isAdminUser && fd.get("trust")) {
        payload.trust = String(fd.get("trust"));
      }
      if (subBtn) subBtn.disabled = true;
      try {
        const res = await storeApiRequest(payload);
        if (res && res.mod) {
          APPS[res.mod.id] = res.mod;
          close();
          renderCatalog();
          if (res.mod.trust === "unverified" && !showUnverifiedMods()) {
            showSnackbar("Мод опубликован как «Не проверен». Он скрыт у других до проверки.");
          } else {
            showSnackbar(isEdit ? "Мод обновлён!" : "Мод опубликован!");
          }
          window.location.hash = `#app=${res.mod.id}`;
        }
      } catch (err) {
        if (errBox) errBox.textContent = (err && err.message) || "Не удалось сохранить мод.";
        if (err && (err.code === "LOGIN" || err.code === "PROFILE_REQUIRED") && errBox) {
          errBox.innerHTML += ` <a href="#account" style="color:inherit;text-decoration:underline;">Перейти в аккаунт</a>`;
        }
      } finally {
        if (subBtn) subBtn.disabled = false;
      }
    });

    dlg.showModal();
  }

  async function syncCommunityCatalog() {
    communityLoading = true;
    try {
      let data = null;
      const isPages = /\.pages\.dev$/i.test(window.location.hostname || "");
      const urls = isPages
        ? ["/api/store?catalog=1", "https://api.herstore.fun/api/store?catalog=1"]
        : ["https://api.herstore.fun/api/store?catalog=1", "https://herstore.pages.dev/api/store?catalog=1"];
      for (const u of urls) {
        const res = await fetchWithTimeout(u, { cache: "no-store" }).catch(() => null);
        if (res && res.ok && (res.headers.get("content-type") || "").toLowerCase().includes("application/json")) {
          const parsed = await res.json();
          if (parsed && parsed.ok) { data = parsed; break; }
        }
      }
      if (!data || !data.ok) return;
      const list = Array.isArray(data.communityMods) ? data.communityMods : [];
      Object.keys(APPS).forEach((k) => {
        if (APPS[k] && APPS[k].isCommunity) delete APPS[k];
      });
      list.forEach((mod) => {
        if (mod && mod.id) APPS[mod.id] = mod;
      });
      communityLoaded = true;
    } catch (_) {
    } finally {
      communityLoading = false;
      renderCatalog();
      if (settingsView && !settingsView.classList.contains("hidden")) {
        renderSettings();
      }
      if (pendingOpenModId && window.location.hash.toLowerCase() === `#app=${pendingOpenModId.toLowerCase()}`) {
        pendingOpenModId = "";
        handleRoute();
      } else if (/^#u=[a-z0-9_]+$/i.test(window.location.hash || "")) {
        handleRoute();
      }
    }
  }

  if (IS_MIRROR_HOST) {
    Object.values(APPS).forEach((a) => {
      if (!a) return;
      if (a.apkUrl) a.apkUrl = mirrorizeUrl(a.apkUrl);
      if (Array.isArray(a.variants)) {
        a.variants.forEach((v) => { if (v && v.apkUrl) v.apkUrl = mirrorizeUrl(v.apkUrl); });
      }
    });
  }
  if(window.HSMessages) window.HSMessages.configure({getUser,waitAuth:()=>authReady,getToken:async()=>{await authReady;return fbUser?fbUser.getIdToken():null;},notify:showSnackbar});
  if(window.HSAccount) window.HSAccount.configure({getUser,notify:showSnackbar});
  initTheme();
  initControls();
  initKittyEasterEggs();
  handleRoute();
  syncCommunityCatalog();
  syncHerMaxManifest();
  syncHerGramManifest();
  syncHerTokManifest();
  syncHerTubeManifest();
  syncHerLauncherManifest();

  // Lightweight live presence ping for HerStore online counter
  (function initLivePing() {
    const ping = () => {
      if (document.hidden) return;
      try {
        fetch("https://api.herstore.fun/api/ping", {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ source: "web", page: (window.location.pathname + window.location.hash).slice(0, 60) }),
          keepalive: true,
        }).catch(() => {});
      } catch (_) {}
    };
    ping();
    setInterval(ping, 40000);
    document.addEventListener("visibilitychange", () => { if (!document.hidden) ping(); });
  })();
})();
